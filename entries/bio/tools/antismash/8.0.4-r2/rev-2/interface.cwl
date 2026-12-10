{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "repository": "https://github.com/taffish/antismash",
    "name": "antismash",
    "version": "8.0.4-r2",
    "command": "taf-antismash"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "Native program inventory: Two public upstream console_scripts from fixed setup.py: antismash and download-antismash-databases. The main parser has 81 actions (110 flag spellings and one sequence positional), plus one modeled @argument-file input. The helper has two actions. Generic command-mode access to separately versioned dependencies does not make those dependencies antiSMASH public entrypoints. No claim to model every executable in the image. The source/parser inventory is not a complete packaged-runtime help execution. The graph also includes the TAFFISH launcher help, package version and compile-only query for 8.0.4-r2.",
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Predict biosynthetic gene clusters",
      "doc": "Choose annotated bacterial or fungal DNA, bacterial FASTA with gene prediction, DNA plus matching GFF3, or a compatible previous antiSMASH JSON. Predictions identify candidate biosynthetic regions and similarities; they do not prove metabolite identity, production, antibiotic activity or absence. No CWL defaults are inserted. Unless explicitly overridden, native defaults below can be changed by ~/.antismash8.cfg and the installed instance.cfg (user file, then instance file, then supplied arguments; later values win). Examples assume those files contain no conflicting task/input settings. An explicit settings_arg is expanded before the other modeled arguments. Form rules cannot inspect these files or infer their effective values. Boolean options with positive and negative spellings are nullable enums of switch names without the leading --; standard prefix binding adds -- without a separator. Omit to preserve configuration, or select exactly one flag name; do not pass the word false to a native switch. A negative enable flag does not turn off a normally enabled module unless minimal mode is also active. Use the explicit executable after taf-antismash: antismash for prediction or download-antismash-databases for resource preparation. Wrapper --help/--version describe the TAFFISH package. A bare filename in command mode is not an unambiguous default-tool call. Paths are backend-visible strings with no CWL file staging. Prefix leading-dash paths with ./ or use absolute paths. The fixed Core word encoder preserves ordinary spaces/apostrophes but rejects unsupported shell transport text and NUL/CR/LF; it does not fix downstream tool quoting. CWL captures stdout in reserved report.txt; choose distinct explicit outputs and preserve original inputs. Result cards do not automatically collect files. This package pins the official standalone image for linux/amd64; Docker/Podman on ARM use emulation. Packaging documents include databases at /local/databases, but the actual image layers and complete scientific runtime were not inspected or run in this catalog task. Evidence here is fixed-source review, isolated parser/function probes, static validation and binding checks as recorded externally; it is not container, GUI or scientific acceptance. Resource checks can also prepare assets beside installed modules; a writable external database root alone does not guarantee preparation succeeds. Shared read-only use needs both the software tree and data already prepared. Resource and dependency licenses are separate from the AGPL-3.0-or-later software license. No installation or download is performed by viewing this description.",
      "baseCommand": [
        "taf-antismash",
        "antismash"
      ],
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read basic upstream help",
          "doc": "Purpose: List commonly used main-command arguments without analyzing data.\nValue: Switch --help (alias -h), with no value.\nIf omitted: Continue the selected task.\nConditions: Detected in the raw argv before config loading, including when other arguments are present. Use alone for a clear query.\nExample: Enable --help.",
          "inputBinding": {
            "position": 10,
            "prefix": "--help"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "help_showall",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read all upstream parameters",
          "doc": "Purpose: List the full main-command option surface, including module-specific and negative switches.\nValue: Switch --help-showall, with no value.\nIf omitted: Basic help is not printed automatically.\nConditions: Like basic help, this raw-argv query precedes config loading. The helper has its own help entry.\nExample: Enable --help-showall.",
          "inputBinding": {
            "position": 11,
            "prefix": "--help-showall"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--help-showall"
          }
        },
        {
          "id": "taxon",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "bacteria",
                "fungi"
              ]
            }
          ],
          "label": "Input kingdom",
          "doc": "Purpose: Choose bacterial or fungal processing and rendering assumptions.\nValue: bacteria for bacterial inputs; fungi for fungal inputs.\nIf omitted: Native bacteria, subject to config.\nConditions: Fungal input must have CDS annotations (GenBank/EMBL or matching GFF3); Prodigal modes are rejected for fungi. Reused JSON restores its stored taxon after option checks; do not use this to reinterpret a bacterial archive as fungal.\nExample: fungi for a curated fungal genome.",
          "inputBinding": {
            "position": 12,
            "prefix": "--taxon"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxon",
            "short": "-t"
          }
        },
        {
          "id": "cpus",
          "type": [
            "null",
            "long"
          ],
          "label": "Parallel CPU count",
          "doc": "Purpose: Set available worker parallelism for searches and eligible processing.\nValue: Positive integer CPU count for the described analysis usages.\nIf omitted: CPU count detected in the running environment, subject to config; the host probe value is not a universal default.\nConditions: The parser accepts integers without a positivity check; this form uses positive counts for runnable usages. Profiling disables multiprocessing for relevant Python work, not every external search.\nExample: 2.",
          "inputBinding": {
            "position": 13,
            "prefix": "--cpus"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpus",
            "short": "-c"
          }
        },
        {
          "id": "database_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Prepared database root",
          "doc": "Purpose: Select the root containing compatible antiSMASH resource families.\nValue: Readable backend-visible directory, not an individual Pfam file or a single version member.\nIf omitted: Source default is the installed antismash/databases directory; package documentation says its standalone configuration uses /local/databases. User/instance configuration can override it.\nConditions: Include the versions required by enabled modules and executable indices. Prerequisite checks may prepare missing indices and need writes. A path/version directory alone is insufficient. For persistent preparation use the separate downloader entry and --database-dir.\nExample: resources/antismash, containing pfam/35.0 and the other selected resource families.",
          "inputBinding": {
            "position": 14,
            "prefix": "--databases",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "directory-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--databases"
          }
        },
        {
          "id": "output_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Analysis result directory",
          "doc": "Purpose: Put JSON, optional GenBank/HTML/ZIP and module artifacts into this directory.\nValue: Writable directory path; its parent must already exist.\nIf omitted: An absolute directory under the current directory named from the input basename (or explicit output-basename); reuse uses the JSON path for choosing that directory.\nConditions: For ordinary inputs existing visible files cause rejection except the input subdirectory and exact logfile; hidden files are not counted. Reuse relaxation depends on lowercase .json suffix, not just --reuse-results. Existing *.region???.gbk files are removed, and HTML asset directories may be replaced. Use a new separate directory; no atomic output guarantee.\nExample: work/isolate-antismash with existing work/.",
          "inputBinding": {
            "position": 15,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "output-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir"
          }
        },
        {
          "id": "output_basename",
          "type": [
            "null",
            "string"
          ],
          "label": "Common result basename",
          "doc": "Purpose: Choose the stem for aggregate JSON, GenBank and ZIP filenames within output-dir.\nValue: Filename stem only, without / on the packaged Linux platform; not a directory path.\nIf omitted: Derived and cached during output-directory preparation from the fresh sequence path or the reuse-results archive path. One extension is stripped, plus one more for .gz/.bz/.xz.\nConditions: Reuse of previous/renamed.json therefore gives renamed.json/renamed.gbk/renamed.zip in output-dir, even with an explicit output-dir and a different stored input_file. The .bz2 suffix receives only one strip, so renamed.json.bz2 gives the stem renamed.json. Avoid path separators and input/log collisions. Per-region GenBank names and index.html are separate; without output-dir this stem also chooses the default directory.\nExample: isolateA.",
          "inputBinding": {
            "position": 16,
            "prefix": "--output-basename",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-basename"
          }
        },
        {
          "id": "reuse_results",
          "type": [
            "null",
            "string"
          ],
          "label": "Previous prediction JSON",
          "doc": "Purpose: Load prior records/module results to regenerate outputs and run applicable additional analyses.\nValue: Readable antiSMASH result JSON path; the serialiser also supports .bz2 but that suffix does not receive the nonempty-directory reuse exception.\nIf omitted: A new sequence file is required for analysis.\nConditions: Do not also supply sequence. Schema must be supported (current 4; source accepts 1-3 too), and individual modules may reject incompatible results. Stored taxon wins; start/end/GFF parsing is bypassed. HMM strictness can be ignored for cached results, rule-set changes or fungal multipliers can invalidate them. A changed parameter is not proof of recomputation; use original DNA for a fresh analysis.\nExample: previous/isolateA.json with a new work/reused directory.",
          "inputBinding": {
            "position": 17,
            "prefix": "--reuse-results",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--reuse-results"
          }
        },
        {
          "id": "limit",
          "type": [
            "null",
            "long"
          ],
          "label": "Maximum analyzed records",
          "doc": "Purpose: Keep at most this many largest meaningful records after filtering; ties preserve original order.\nValue: Integer count; -1 disables this count limit. Use a positive count in the selected limited-record usage.\nIf omitted: Native -1: no count limit.\nConditions: This is not a limit on biosynthetic regions. Zero/other negatives parse but can skip every record; the described usages reject those values. Check per-record skip reasons, not the input file count alone.\nExample: 5, or -1 to remove the count limit.",
          "inputBinding": {
            "position": 18,
            "prefix": "--limit"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit"
          }
        },
        {
          "id": "abort_on_invalid_records",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "abort-on-invalid-records",
                "no-abort-on-invalid-records"
              ]
            }
          ],
          "label": "Invalid annotation handling",
          "doc": "Purpose: Abort conversion on invalid records, or skip eligible conversion failures.\nValue: Select --abort-on-invalid-records to enable or --no-abort-on-invalid-records to disable; each is a no-value switch. Machine values are abort-on-invalid-records, no-abort-on-invalid-records; binding adds the leading --.\nIf omitted: Native true (abort). Configuration can override this; omission sends neither switch.\nConditions: The negative switch affects supported record-to-secmet conversion failures; it does not make malformed FASTA/GenBank parseable or skip every possible input error. Review skipped records.\nExample: Select --abort-on-invalid-records. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 19,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--abort-on-invalid-records"
          }
        },
        {
          "id": "minlength",
          "type": [
            "null",
            "long"
          ],
          "label": "Minimum input sequence length",
          "doc": "Purpose: Exclude DNA records shorter than this threshold before analysis.\nValue: Length in nucleotides; records equal to the threshold are retained.\nIf omitted: Native 1000 nt, subject to config.\nConditions: The native parser accepts nonpositive values, which do not impose a useful positive length filter. The described usages use >=1. If every record is excluded the run fails. For reuse, preprocessing still applies this length filter.\nExample: 1000.",
          "inputBinding": {
            "position": 20,
            "prefix": "--minlength"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--minlength"
          }
        },
        {
          "id": "start",
          "type": [
            "null",
            "long"
          ],
          "label": "Trim start coordinate",
          "doc": "Purpose: Analyze a suffix or bounded interval of a single retained fresh input record.\nValue: Zero-based inclusive start coordinate; -1 means unspecified.\nIf omitted: Native -1: leave this boundary unspecified.\nConditions: Fresh inputs only; ignored when loading reused JSON. Exactly one length-retained record is required before limit-to-record/count filtering. Use 0 <= start < end <= sequence length for the trimmed usage. Cross-origin circular trimming is rejected. The caller can clip an oversized end; validate against the actual sequence rather than relying on clipping.\nExample: 0.",
          "inputBinding": {
            "position": 21,
            "prefix": "--start"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--start"
          }
        },
        {
          "id": "end",
          "type": [
            "null",
            "long"
          ],
          "label": "Trim end coordinate",
          "doc": "Purpose: Limit the analyzed interval of a single retained fresh input record.\nValue: Zero-based exclusive end coordinate; -1 means unspecified/end of record.\nIf omitted: Native -1: leave this boundary unspecified.\nConditions: Fresh inputs only; ignored when loading reused JSON. Exactly one length-retained record is required before limit-to-record/count filtering. Use 0 <= start < end <= sequence length for the trimmed usage. Cross-origin circular trimming is rejected. The caller can clip an oversized end; validate against the actual sequence rather than relying on clipping.\nExample: 5000 for a record of at least 5000 nt.",
          "inputBinding": {
            "position": 22,
            "prefix": "--end"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--end"
          }
        },
        {
          "id": "write_config_file",
          "type": [
            "null",
            "string"
          ],
          "label": "Write a configuration template",
          "doc": "Purpose: Export parsed settings to a file and return before version/input/analysis checks.\nValue: Writable file path; existing content is replaced, parent must exist.\nIf omitted: No template is written.\nConditions: Generated files require manual review: in this release a true BooleanOptionalAction is written with an extra True word, negative false settings can disappear, and whitespace values are not safely quoted. Do not assume the exported file can reproduce the invocation. This operation does not perform analysis.\nExample: work/review-settings.cfg.",
          "inputBinding": {
            "position": 23,
            "prefix": "--write-config-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "output-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--write-config-file"
          }
        },
        {
          "id": "fimo",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fimo",
                "no-fimo"
              ]
            }
          ],
          "label": "Optional FIMO analysis",
          "doc": "Purpose: Use FIMO-backed motif scoring in enabled lanthipeptide/lassopeptide analyses.\nValue: Select --fimo to enable or --no-fimo to disable; each is a no-value switch. Machine values are fimo, no-fimo; binding adds the leading --.\nIf omitted: Native false. Configuration can override this; omission sends neither switch.\nConditions: Requires the MEME-suite FIMO executable and the relevant enabled module. CASSIS has its own MEME/FIMO prerequisite regardless of this toggle.\nExample: Select --fimo. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 24,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--fimo"
          }
        },
        {
          "id": "executables",
          "type": [
            "null",
            "string"
          ],
          "label": "External executable overrides",
          "doc": "Purpose: Choose named dependency executables instead of the normal PATH selections.\nValue: One comma-separated NAME=PATH string. Keys: diamond, hmmpfam2, fasttree, hmmsearch, hmmpress, hmmscan, meme, fimo, prodigal, blastp, makeblastdb.\nIf omitted: Resolve supported executable names/known alternatives on PATH, subject to config.\nConditions: Paths containing / are made absolute and must exist; bare names must resolve on PATH. Conflicting duplicate names are rejected. Commas and = cannot be embedded in paths; this is not shell syntax or RFC CSV. Existence alone does not prove compatibility/executability.\nExample: diamond=tools/diamond,prodigal=tools/prodigal after provisioning those binaries.",
          "inputBinding": {
            "position": 25,
            "prefix": "--executable-paths",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--executable-paths"
          }
        },
        {
          "id": "allow_long_headers",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "allow-long-headers",
                "no-allow-long-headers"
              ]
            }
          ],
          "label": "Long sequence identifiers",
          "doc": "Purpose: Allow record identifiers over 16 characters instead of applying the short-ID naming policy.\nValue: Select --allow-long-headers to enable or --no-allow-long-headers to disable; each is a no-value switch. Machine values are allow-long-headers, no-allow-long-headers; binding adds the leading --.\nIf omitted: Native true. Configuration can override this; omission sends neither switch.\nConditions: Sanitization and filesystem filename limits still apply. IDs may change for duplicates/invalid characters; check original_id versus final IDs before sideloading or filtering.\nExample: Select --allow-long-headers. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 26,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--allow-long-headers"
          }
        },
        {
          "id": "remove_existing_annotations",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "remove-existing-annotations",
                "no-remove-existing-annotations"
              ]
            }
          ],
          "label": "Remove imported annotation features",
          "doc": "Purpose: Clear all existing input features before adding GFF3 annotations or attempting gene finding.\nValue: Select --remove-existing-annotations to enable or --no-remove-existing-annotations to disable; each is a no-value switch. Machine values are remove-existing-annotations, no-remove-existing-annotations; binding adds the leading --.\nIf omitted: Native false. Configuration can override this; omission sends neither switch.\nConditions: This clears CDS as well as other features in fresh annotation inputs. Supply matching GFF3 or a valid bacterial gene finder; do not combine with fungal annotation-only/default-error analysis and expect CDS to survive. Reuse bypasses this fresh parsing path.\nExample: Select --remove-existing-annotations. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 27,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove-existing-annotations"
          }
        },
        {
          "id": "verbose",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "verbose",
                "no-verbose"
              ]
            }
          ],
          "label": "Verbose status",
          "doc": "Purpose: Include INFO-level progress logging on stderr.\nValue: Select --verbose to enable or --no-verbose to disable; each is a no-value switch. Machine values are verbose, no-verbose; binding adds the leading --.\nIf omitted: Native false: WARNING-level console logging. Configuration can override this; omission sends neither switch.\nConditions: Debug takes priority. A configured logfile already receives at least INFO; stdout is not guaranteed empty.\nExample: Select --verbose. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 28,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "debug",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "debug",
                "no-debug"
              ]
            }
          ],
          "label": "Debug status",
          "doc": "Purpose: Include DEBUG-level diagnostic logging and module runtime details.\nValue: Select --debug to enable or --no-debug to disable; each is a no-value switch. Machine values are debug, no-debug; binding adds the leading --.\nIf omitted: Native false. Configuration can override this; omission sends neither switch.\nConditions: Takes priority over verbose. This is not a dry-run or a guarantee of retaining all temporary files.\nExample: Select --debug. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 29,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          }
        },
        {
          "id": "logfile",
          "type": [
            "null",
            "string"
          ],
          "label": "Append analysis log",
          "doc": "Purpose: Write at least INFO-level logging to an additional file during run_antismash.\nValue: Writable file path, appended; missing parent directories are created.\nIf omitted: Logging uses stderr and no additional file.\nConditions: Help/version/config-export return before this logging context. Separate the log from data/outputs; it can contain paths and diagnostics. A logfile inside output-dir is an allowed existing file for the directory check.\nExample: work/logs/isolateA.log.",
          "inputBinding": {
            "position": 30,
            "prefix": "--logfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "output-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--logfile"
          }
        },
        {
          "id": "list_plugins",
          "type": [
            "null",
            "boolean"
          ],
          "label": "List detection and analysis modules",
          "doc": "Purpose: Print available module names and descriptions.\nValue: Switch --list-plugins, with no value.\nIf omitted: Do not print a module list.\nConditions: Needs no sequence and returns before prerequisite checking, but config/CLI parsing still occurs. Listed availability does not prove resource readiness.\nExample: Enable --list-plugins alone.",
          "inputBinding": {
            "position": 31,
            "prefix": "--list-plugins"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--list-plugins"
          }
        },
        {
          "id": "check_prereqs_only",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Check and prepare all module prerequisites",
          "doc": "Purpose: Check external executables and resource files for all modules, preparing derived data where possible.\nValue: Switch --check-prereqs; --prepare-data is the same parser action, not a different task.\nIf omitted: Analysis checks enabled modules rather than all modules.\nConditions: No sequence required. Can write pressed/indexed databases and prepared module assets; use a prepared writable root or a complete compatible read-only root. It does not download all missing resources and is not a read-only query or dry-run.\nExample: Enable --check-prereqs with --databases resources/antismash.",
          "inputBinding": {
            "position": 32,
            "prefix": "--check-prereqs"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--check-prereqs"
          }
        },
        {
          "id": "limit_to_record",
          "type": [
            "null",
            "string"
          ],
          "label": "Exact record identifier",
          "doc": "Purpose: Restrict analysis to the record whose sanitized ID exactly matches this value.\nValue: Case-sensitive record ID, not filename, ordinal, substring or list.\nIf omitted: Do not filter by record ID.\nConditions: Filtering occurs after ID sanitization and length checks; no match raises an input error. Duplicate/long IDs may be renamed. It cannot make a multi-record input acceptable for earlier start/end trimming.\nExample: contigA for an input whose retained ID is contigA.",
          "inputBinding": {
            "position": 33,
            "prefix": "--limit-to-record",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--limit-to-record"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read antiSMASH version",
          "doc": "Purpose: Print the upstream software version, which is distinct from the packaging revision.\nValue: Switch --version (alias -V), with no value.\nIf omitted: Continue the selected task.\nConditions: Config is parsed first; a write-config request takes precedence. This source release is 8.0.4, with a possible git suffix. No sequence/database analysis is performed.\nExample: Enable --version alone.",
          "inputBinding": {
            "position": 34,
            "prefix": "--version"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        },
        {
          "id": "profile",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "profiling",
                "no-profiling"
              ]
            }
          ],
          "label": "Python profiling",
          "doc": "Purpose: Collect Python profiling statistics and disable relevant multiprocessing while measuring.\nValue: Select --profiling to enable or --no-profiling to disable; each is a no-value switch. Machine values are profiling, no-profiling; binding adds the leading --.\nIf omitted: Native false. Configuration can override this; omission sends neither switch.\nConditions: Writes profiling_results and profiling_results.bin in output-dir after normal analysis outputs. These files are not included in the ZIP made earlier. Profiling is not a scientific quality metric.\nExample: Select --profiling. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 35,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--profiling"
          }
        },
        {
          "id": "skip_sanitisation",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "skip-sanitisation",
                "no-skip-sanitisation"
              ]
            }
          ],
          "label": "Skip input sanitization",
          "doc": "Purpose: Bypass selected record-ID/sequence sanitation work on fresh inputs.\nValue: Select --skip-sanitisation to enable or --no-skip-sanitisation to disable; each is a no-value switch. Machine values are skip-sanitisation, no-skip-sanitisation; binding adds the leading --.\nIf omitted: Native false; reuse already bypasses that sanitation step. Configuration can override this; omission sends neither switch.\nConditions: Use only previously validated records. It bypasses ID/sequence sanitation and ensure_cds_info, including missing-CDS gene finding/skip handling. Fresh parsing and Record conversion checks plus length filtering still occur. It can leave unsafe/ambiguous identifiers or missing genes; this is not a useful shortcut for unannotated FASTA.\nExample: Select --skip-sanitisation. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 36,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-sanitisation"
          }
        },
        {
          "id": "zip_output",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "zip-output",
                "no-zip-output"
              ]
            }
          ],
          "label": "Archive the result directory",
          "doc": "Purpose: Create or suppress the aggregate ZIP archive.\nValue: Select --zip-output to enable or --no-zip-output to disable; each is a no-value switch. Machine values are zip-output, no-zip-output; binding adds the leading --.\nIf omitted: Native true. Configuration can override this; omission sends neither switch.\nConditions: Both switch choices first delete an existing same-basename ZIP in output-dir during write_outputs. Disabling ZIP does not preserve an old archive. An enabled ZIP snapshots the directory at that stage, including unrelated retained files but excluding later profiling output.\nExample: Select --no-zip-output. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 37,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--zip-output"
          }
        },
        {
          "id": "summary_gbk",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "summary-gbk",
                "no-summary-gbk"
              ]
            }
          ],
          "label": "Aggregate GenBank output",
          "doc": "Purpose: Write or suppress the annotated multi-record GenBank summary.\nValue: Select --summary-gbk to enable or --no-summary-gbk to disable; each is a no-value switch. Machine values are summary-gbk, no-summary-gbk; binding adds the leading --.\nIf omitted: Native true. Configuration can override this; omission sends neither switch.\nConditions: Output is <basename>.gbk in output-dir. The negative switch does not remove an old summary left in a reused directory; distinguish stale files from current outputs.\nExample: Select --no-summary-gbk. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 38,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--summary-gbk"
          }
        },
        {
          "id": "region_gbks",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "region-gbks",
                "no-region-gbks"
              ]
            }
          ],
          "label": "Per-region GenBank output",
          "doc": "Purpose: Write or suppress one GenBank file per predicted region.\nValue: Select --region-gbks to enable or --no-region-gbks to disable; each is a no-value switch. Machine values are region-gbks, no-region-gbks; binding adds the leading --.\nIf omitted: Native true. Configuration can override this; omission sends neither switch.\nConditions: No regions means no new region files. Existing *.region???.gbk files are removed during directory preparation even when region output is disabled; names use final record IDs and padded region numbers.\nExample: Select --no-region-gbks. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 39,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--region-gbks"
          }
        },
        {
          "id": "minimal",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "minimal",
                "no-minimal"
              ]
            }
          ],
          "label": "Core detection mode",
          "doc": "Purpose: Disable normally enabled optional analysis/output modules unless explicitly enabled again.\nValue: Select --minimal to enable or --no-minimal to disable; each is a no-value switch. Machine values are minimal, no-minimal; binding adds the leading --.\nIf omitted: Native false: normal default modules, including HTML, are enabled. Configuration can override this; omission sends neither switch.\nConditions: Core cluster detection remains. Explicit optional switches such as --cb-knownclusters can still add analyses; re-enable HTML with --enable-html if desired. JSON and default GenBank/ZIP flags remain independently controlled.\nExample: Select --minimal. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 40,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--minimal"
          }
        },
        {
          "id": "genefunctions_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-genefunctions",
                "no-enable-genefunctions"
              ]
            }
          ],
          "label": "Gene function annotation",
          "doc": "Purpose: Annotate detected gene functions using the configured function tools, including MITE.\nValue: Select --enable-genefunctions or --no-enable-genefunctions; neither takes a value. Machine values are enable-genefunctions, no-enable-genefunctions; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-genefunctions with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 41,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-genefunctions"
          }
        },
        {
          "id": "lanthipeptides_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-lanthipeptides",
                "no-enable-lanthipeptides"
              ]
            }
          ],
          "label": "Lanthipeptide analysis",
          "doc": "Purpose: Predict lanthipeptide precursors and modifications in relevant regions.\nValue: Select --enable-lanthipeptides or --no-enable-lanthipeptides; neither takes a value. Machine values are enable-lanthipeptides, no-enable-lanthipeptides; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-lanthipeptides with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 42,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-lanthipeptides"
          }
        },
        {
          "id": "lassopeptides_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-lassopeptides",
                "no-enable-lassopeptides"
              ]
            }
          ],
          "label": "Lassopeptide analysis",
          "doc": "Purpose: Predict lassopeptide precursors in relevant regions.\nValue: Select --enable-lassopeptides or --no-enable-lassopeptides; neither takes a value. Machine values are enable-lassopeptides, no-enable-lassopeptides; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-lassopeptides with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 43,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-lassopeptides"
          }
        },
        {
          "id": "nrps_pks_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-nrps-pks",
                "no-enable-nrps-pks"
              ]
            }
          ],
          "label": "NRPS and PKS analysis",
          "doc": "Purpose: Analyze NRPS/PKS domains and related biosynthetic predictions.\nValue: Select --enable-nrps-pks or --no-enable-nrps-pks; neither takes a value. Machine values are enable-nrps-pks, no-enable-nrps-pks; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-nrps-pks with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 44,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-nrps-pks"
          }
        },
        {
          "id": "sactipeptides_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-sactipeptides",
                "no-enable-sactipeptides"
              ]
            }
          ],
          "label": "Sactipeptide analysis",
          "doc": "Purpose: Predict sactipeptide-related precursors in relevant regions.\nValue: Select --enable-sactipeptides or --no-enable-sactipeptides; neither takes a value. Machine values are enable-sactipeptides, no-enable-sactipeptides; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-sactipeptides with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 45,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-sactipeptides"
          }
        },
        {
          "id": "t2pks_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-t2pks",
                "no-enable-t2pks"
              ]
            }
          ],
          "label": "Type II PKS analysis",
          "doc": "Purpose: Analyze type II polyketide synthase candidates.\nValue: Select --enable-t2pks or --no-enable-t2pks; neither takes a value. Machine values are enable-t2pks, no-enable-t2pks; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-t2pks with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 46,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-t2pks"
          }
        },
        {
          "id": "terpene_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-terpene",
                "no-enable-terpene"
              ]
            }
          ],
          "label": "Terpene analysis",
          "doc": "Purpose: Analyze terpene biosynthetic candidates.\nValue: Select --enable-terpene or --no-enable-terpene; neither takes a value. Machine values are enable-terpene, no-enable-terpene; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-terpene with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 47,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-terpene"
          }
        },
        {
          "id": "thiopeptides_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-thiopeptides",
                "no-enable-thiopeptides"
              ]
            }
          ],
          "label": "Thiopeptide analysis",
          "doc": "Purpose: Analyze thiopeptide candidates and precursors.\nValue: Select --enable-thiopeptides or --no-enable-thiopeptides; neither takes a value. Machine values are enable-thiopeptides, no-enable-thiopeptides; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-thiopeptides with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 48,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-thiopeptides"
          }
        },
        {
          "id": "tta_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-tta",
                "no-enable-tta"
              ]
            }
          ],
          "label": "TTA codon annotation",
          "doc": "Purpose: Annotate TTA codons subject to the record GC threshold.\nValue: Select --enable-tta or --no-enable-tta; neither takes a value. Machine values are enable-tta, no-enable-tta; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-tta with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 49,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-tta"
          }
        },
        {
          "id": "html_enabled",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "enable-html",
                "no-enable-html"
              ]
            }
          ],
          "label": "HTML result generation",
          "doc": "Purpose: Generate index.html and companion assets for browsing predictions.\nValue: Select --enable-html or --no-enable-html; neither takes a value. Machine values are enable-html, no-enable-html; binding adds the leading --.\nIf omitted: The flag default is false, but the module is enabled whenever minimal is false. Under minimal it is off unless positively enabled.\nConditions: Module activation is (not minimal) OR this flag. A negative enable flag alone does not disable a normal default module. Use --minimal plus the positive enables you need; dependencies and applicable records are still required.\nExample: Select --enable-html with --minimal to keep this module. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 50,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--enable-html"
          }
        },
        {
          "id": "fullhmmer",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Genome-wide Pfam domains",
          "doc": "Purpose: Search Pfam domains over eligible CDS across the full record.\nValue: Switch --fullhmmer, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires the selected Pfam version and HMMER. This is broader than clusterhmmer and can increase work.\nExample: Enable --fullhmmer in the corresponding analysis usage.",
          "inputBinding": {
            "position": 51,
            "prefix": "--fullhmmer"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--fullhmmer"
          }
        },
        {
          "id": "fullhmmer_pfamdb_version",
          "type": [
            "null",
            "string"
          ],
          "label": "Pfam version for genome-wide search",
          "doc": "Purpose: Choose the installed Pfam dataset used by the genome-wide HMM search.\nValue: Version directory name under <databases>/pfam, or latest.\nIf omitted: Native latest: discover the latest available compatible directory.\nConditions: Only affects its enabled HMM module. A selected version must contain the required complete/pressed files. The downloader in this release prepares Pfam 35.0; older help examples are not proof that another version is installed.\nExample: 35.0.",
          "inputBinding": {
            "position": 52,
            "prefix": "--fullhmmer-pfamdb-version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--fullhmmer-pfamdb-version"
          }
        },
        {
          "id": "sideload",
          "type": [
            "null",
            "string"
          ],
          "label": "Sideload annotation JSON",
          "doc": "Purpose: Add externally defined protoclusters/subregions to the normal detection workflow.\nValue: One string of comma-separated readable JSON paths using the sideloader general schema; no CSV quoting or empty cells.\nIf omitted: No file-based sideloaded areas.\nConditions: Provide tool.name and tool.version: the native loader needs version even though the JSON schema alone does not require it. Tool names use letters, underscores, hyphens or spaces. Record names/coordinates must match the input; unmatched records are ignored and areas need a complete CDS. This supplements detection, not genome input or gene annotation. Commas cannot occur in member paths; duplicate filenames are rejected. The sideload-json usage includes a minimal JSON shape.\nExample: fixtures/areas.json,fixtures/additional-areas.json.",
          "inputBinding": {
            "position": 53,
            "prefix": "--sideload",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--sideload"
          }
        },
        {
          "id": "sideload_simple",
          "type": [
            "null",
            "string"
          ],
          "label": "Sideload a single interval",
          "doc": "Purpose: Add one external subregion on an identified record.\nValue: One ACCESSION:START-END string; zero-based start inclusive and end exclusive.\nIf omitted: No simple sideloaded subregion.\nConditions: Use an actual record name and a valid nonempty interval containing a complete CDS. The argument parser can accept reversed coordinates, so parsing alone is insufficient. Record mismatch silently yields no matching area; this is not the same operation as trimming the genome.\nExample: contigA:0-5000 on a matching annotated record at least 5000 nt long.",
          "inputBinding": {
            "position": 54,
            "prefix": "--sideload-simple",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--sideload-simple"
          }
        },
        {
          "id": "sideload_cds_markers",
          "type": [
            "null",
            "string"
          ],
          "label": "Sideload around CDS locus tags",
          "doc": "Purpose: Add a subregion around each named CDS marker with padding.\nValue: One comma-separated string of exact CDS locus tags; no CSV quoting or empty cells.\nIf omitted: No CDS-marker-derived subregions.\nConditions: Markers must occur in the input annotations; missing loci are warned about. Padding is applied around CDS coordinates and bounded by the record. Input filenames are not locus tags.\nExample: gene0001,gene0002.",
          "inputBinding": {
            "position": 55,
            "prefix": "--sideload-by-cds",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--sideload-by-cds"
          }
        },
        {
          "id": "sideload_cds_padding",
          "type": [
            "null",
            "long"
          ],
          "label": "Padding around CDS markers",
          "doc": "Purpose: Extend each CDS-marker sideloaded subregion on both sides.\nValue: Nonnegative integer number of nucleotides.\nIf omitted: Native 20000 nt.\nConditions: Used with --sideload-by-cds; this does not enlarge arbitrary simple/file sideload intervals. Negative padding is rejected.\nExample: 2000.",
          "inputBinding": {
            "position": 56,
            "prefix": "--sideload-size-by-cds"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--sideload-size-by-cds"
          }
        },
        {
          "id": "hmmdetection_strictness",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "strict",
                "relaxed",
                "loose"
              ]
            }
          ],
          "label": "Cluster detection strictness",
          "doc": "Purpose: Choose the set of HMM-based biosynthetic cluster rules.\nValue: strict uses the strict set; relaxed adds relaxed rules; loose includes the loosest set as well.\nIf omitted: Native relaxed.\nConditions: Changes sensitivity/specificity, not an experimental confidence guarantee. When reusing cached HMM detection, this setting can be warned as ignored or the changed rule set can make results incompatible; rerun original DNA to change detection reliably.\nExample: strict for a fresh-input rule-constrained analysis.",
          "inputBinding": {
            "position": 57,
            "prefix": "--hmmdetection-strictness"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmdetection-strictness"
          }
        },
        {
          "id": "hmmdetection_fungal_cutoff_multiplier",
          "type": [
            "null",
            "double"
          ],
          "label": "Fungal rule cutoff multiplier",
          "doc": "Purpose: Scale the corresponding HMM cluster-rule distance for fungal input.\nValue: Positive numeric multiplier, dimensionless.\nIf omitted: Native 1.0.\nConditions: Only affects fungi, but the option validator requires positivity even for bacterial input. A changed multiplier makes reused fungal HMM results incompatible; use fresh DNA for a new setting.\nExample: 1.0.",
          "inputBinding": {
            "position": 58,
            "prefix": "--hmmdetection-fungal-cutoff-multiplier"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmdetection-fungal-cutoff-multiplier"
          }
        },
        {
          "id": "hmmdetection_fungal_neighbourhood_multiplier",
          "type": [
            "null",
            "double"
          ],
          "label": "Fungal neighborhood multiplier",
          "doc": "Purpose: Scale the corresponding HMM cluster-rule distance for fungal input.\nValue: Positive numeric multiplier, dimensionless.\nIf omitted: Native 1.5.\nConditions: Only affects fungi, but the option validator requires positivity even for bacterial input. A changed multiplier makes reused fungal HMM results incompatible; use fresh DNA for a new setting.\nExample: 1.5.",
          "inputBinding": {
            "position": 59,
            "prefix": "--hmmdetection-fungal-neighbourhood-multiplier"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmdetection-fungal-neighbourhood-multiplier"
          }
        },
        {
          "id": "hmmdetection_limit_to_rules",
          "type": [
            "null",
            "string"
          ],
          "label": "Named HMM detection rules",
          "doc": "Purpose: Restrict HMM cluster detection to the named rules from the chosen strictness set.\nValue: One comma-separated rule-name string; exact names, no quoting or empty cells.\nIf omitted: No rule-name restriction.\nConditions: Every name must be valid for the selected rule set. Combined category/name filters can exclude additional rules; they do not create new rules. Reuse must match the cached enabled types.\nExample: NRPS,T1PKS.",
          "inputBinding": {
            "position": 60,
            "prefix": "--hmmdetection-limit-to-rule-names",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmdetection-limit-to-rule-names"
          }
        },
        {
          "id": "hmmdetection_limit_to_categories",
          "type": [
            "null",
            "string"
          ],
          "label": "HMM rule categories",
          "doc": "Purpose: Restrict HMM cluster detection by biosynthetic categories.\nValue: One comma-separated string from PKS,NRPS,RiPP,terpene,saccharide,alkaloid,other.\nIf omitted: No category restriction.\nConditions: Names are case-sensitive. Combined name/category filters both apply. This string is literal comma splitting, not RFC CSV; rule membership and cached-result compatibility still require runtime checks.\nExample: NRPS,PKS.",
          "inputBinding": {
            "position": 61,
            "prefix": "--hmmdetection-limit-to-rule-categories",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmmdetection-limit-to-rule-categories"
          }
        },
        {
          "id": "cassis",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Fungal CASSIS boundaries",
          "doc": "Purpose: Predict fungal cluster-region boundaries using promoter motifs.\nValue: Switch --cassis, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires taxon fungi, annotated CDS and compatible MEME/FIMO dependencies. Bacterial mode is rejected; this is separate from the optional FIMO toggle.\nExample: Enable --cassis in the corresponding analysis usage.",
          "inputBinding": {
            "position": 62,
            "prefix": "--cassis"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--cassis"
          }
        },
        {
          "id": "clusterhmmer",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Region-limited Pfam domains",
          "doc": "Purpose: Search Pfam domains in predicted cluster regions.\nValue: Switch --clusterhmmer, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires regions, the selected Pfam version and HMMER. It is not a genome-wide search.\nExample: Enable --clusterhmmer in the corresponding analysis usage.",
          "inputBinding": {
            "position": 63,
            "prefix": "--clusterhmmer"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--clusterhmmer"
          }
        },
        {
          "id": "clusterhmmer_pfamdb_version",
          "type": [
            "null",
            "string"
          ],
          "label": "Pfam version for region-limited search",
          "doc": "Purpose: Choose the installed Pfam dataset used by the region-limited HMM search.\nValue: Version directory name under <databases>/pfam, or latest.\nIf omitted: Native latest: discover the latest available compatible directory.\nConditions: Only affects its enabled HMM module. A selected version must contain the required complete/pressed files. The downloader in this release prepares Pfam 35.0; older help examples are not proof that another version is installed.\nExample: 35.0.",
          "inputBinding": {
            "position": 64,
            "prefix": "--clusterhmmer-pfamdb-version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--clusterhmmer-pfamdb-version"
          }
        },
        {
          "id": "genefunctions_mite_version",
          "type": [
            "null",
            "string"
          ],
          "label": "MITE resource version",
          "doc": "Purpose: Choose the MITE enzyme annotation dataset for gene-function analysis.\nValue: Installed version name under <databases>/mite, or latest.\nIf omitted: Native latest available version.\nConditions: Requires the gene-function module enabled and complete matching metadata/sequences. The fixed downloader specifies 1.3; selecting it does not download it.\nExample: 1.3.",
          "inputBinding": {
            "position": 65,
            "prefix": "--genefunctions-mite-version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--genefunctions-mite-version"
          }
        },
        {
          "id": "tigrfam",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Region TIGRFam annotation",
          "doc": "Purpose: Annotate proteins in detected regions using TIGRFam profiles.\nValue: Switch --tigrfam, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires prepared tigrfam/TIGRFam.hmm and HMMER; no detected region means no region-domain hits.\nExample: Enable --tigrfam in the corresponding analysis usage.",
          "inputBinding": {
            "position": 66,
            "prefix": "--tigrfam"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--tigrfam"
          }
        },
        {
          "id": "asf",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Active-site analysis",
          "doc": "Purpose: Inspect supported enzyme active-site motifs in detected regions.\nValue: Switch --asf, with no value.\nIf omitted: Native false, subject to config.\nConditions: Predicted active-site similarity is not experimental enzyme activity; relevant domain/region data must exist.\nExample: Enable --asf in the corresponding analysis usage.",
          "inputBinding": {
            "position": 67,
            "prefix": "--asf"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--asf"
          }
        },
        {
          "id": "cc_mibig",
          "type": [
            "null",
            "boolean"
          ],
          "label": "ClusterCompare against MIBiG",
          "doc": "Purpose: Compare detected regions with the prepared MIBiG ClusterCompare dataset.\nValue: Switch --cc-mibig, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires the clustercompare/mibig dataset and DIAMOND. This is a different algorithm/result from --cb-knownclusters.\nExample: Enable --cc-mibig in the corresponding analysis usage.",
          "inputBinding": {
            "position": 68,
            "prefix": "--cc-mibig"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--cc-mibig"
          }
        },
        {
          "id": "cc_custom_dbs",
          "type": [
            "null",
            "string"
          ],
          "label": "Custom ClusterCompare definitions",
          "doc": "Purpose: Compare detected regions with locally prepared custom reference clusters.\nValue: One comma-separated string of readable JSON configuration paths, not FASTA paths.\nIf omitted: No custom comparison database.\nConditions: Each config requires name,path,mode (RiQ or QiR), and comparisons (RegionToRegion,ProtoToRegion,ProtoToProto). Its data directory must contain compatible data.json and proteins.fasta; $datadir in path is replaced by the selected database root. Other relative paths use the running working directory, not necessarily the config directory. Schema validation is not database completeness.\nExample: fixtures/custom-compare.json.",
          "inputBinding": {
            "position": 69,
            "prefix": "--cc-custom-dbs",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--cc-custom-dbs"
          }
        },
        {
          "id": "cb_general",
          "type": [
            "null",
            "boolean"
          ],
          "label": "ClusterBlast general database",
          "doc": "Purpose: Compare detected regions with the antiSMASH-predicted ClusterBlast database.\nValue: Switch --cb-general, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires ClusterBlast data and DIAMOND; results are similarities to predicted clusters, not confirmed metabolite identity.\nExample: Enable --cb-general in the corresponding analysis usage.",
          "inputBinding": {
            "position": 70,
            "prefix": "--cb-general"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--cb-general"
          }
        },
        {
          "id": "cb_subclusters",
          "type": [
            "null",
            "boolean"
          ],
          "label": "SubClusterBlast motifs",
          "doc": "Purpose: Compare detected regions against known precursor-related subclusters.\nValue: Switch --cb-subclusters, with no value.\nIf omitted: Native false, subject to config.\nConditions: Uses subcluster references and search dependencies; a subcluster match does not establish a complete biosynthetic pathway.\nExample: Enable --cb-subclusters in the corresponding analysis usage.",
          "inputBinding": {
            "position": 71,
            "prefix": "--cb-subclusters"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--cb-subclusters"
          }
        },
        {
          "id": "cb_knownclusters",
          "type": [
            "null",
            "boolean"
          ],
          "label": "KnownClusterBlast against MIBiG",
          "doc": "Purpose: Compare detected regions with known MIBiG gene clusters.\nValue: Switch --cb-knownclusters, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires knownclusterblast data and DIAMOND; similarity does not prove the same product or activity.\nExample: Enable --cb-knownclusters in the corresponding analysis usage.",
          "inputBinding": {
            "position": 72,
            "prefix": "--cb-knownclusters"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--cb-knownclusters"
          }
        },
        {
          "id": "cb_nclusters",
          "type": [
            "null",
            "long"
          ],
          "label": "Displayed ClusterBlast matches",
          "doc": "Purpose: Set how many ClusterBlast reference clusters to display.\nValue: Integer count; the selected usage supports 1 through 50.\nIf omitted: Native 10.\nConditions: The source check explicitly rejects values above 50 but does not reject every nonpositive value. This form chooses a positive display count; it changes displayed hits, not the existence of an underlying biosynthetic cluster.\nExample: 5.",
          "inputBinding": {
            "position": 73,
            "prefix": "--cb-nclusters"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--cb-nclusters"
          }
        },
        {
          "id": "cb_min_homology_scale",
          "type": [
            "null",
            "double"
          ],
          "label": "ClusterBlast display scaling",
          "doc": "Purpose: Set the advertised minimum scaling factor for the query BGC in ClusterBlast displays.\nValue: Numeric fraction from 0.0 to 1.0 according to native help.\nIf omitted: Native 0.0.\nConditions: Can hide some homologous genes in the display. No range check was found in the module option checker; the selected usage enforces the documented range. Packaged browser/JS rendering was not run, so the visual effect remains unverified.\nExample: 0.25.",
          "inputBinding": {
            "position": 74,
            "prefix": "--cb-min-homology-scale"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--cb-min-homology-scale"
          }
        },
        {
          "id": "pfam2go",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Map Pfam hits to GO",
          "doc": "Purpose: Add GO associations for available Pfam domain hits.\nValue: Switch --pfam2go, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires Pfam hits, typically from --clusterhmmer or --fullhmmer, plus the mapping data. Enabling it alone does not create Pfam hits; GO associations are inferred.\nExample: Enable --pfam2go in the corresponding analysis usage.",
          "inputBinding": {
            "position": 75,
            "prefix": "--pfam2go"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--pfam2go"
          }
        },
        {
          "id": "rre",
          "type": [
            "null",
            "boolean"
          ],
          "label": "RRE precision search",
          "doc": "Purpose: Run RREFinder precision mode in detected RiPP clusters.\nValue: Switch --rre, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires relevant regions, the RRE HMM and HMMER. No target region or hit can legitimately yield no RRE annotation.\nExample: Enable --rre in the corresponding analysis usage.",
          "inputBinding": {
            "position": 76,
            "prefix": "--rre"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--rre"
          }
        },
        {
          "id": "rre_cutoff",
          "type": [
            "null",
            "double"
          ],
          "label": "RRE domain bitscore cutoff",
          "doc": "Purpose: Filter RRE HMM domains by minimum bitscore.\nValue: Positive numeric bitscore.\nIf omitted: Native 25.0.\nConditions: Relevant when RRE analysis runs; values <=0 are rejected by its option checker. Changing thresholds can change retained hits, not validate binding/recognition experimentally.\nExample: 25.0.",
          "inputBinding": {
            "position": 77,
            "prefix": "--rre-cutoff"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--rre-cutoff"
          }
        },
        {
          "id": "rre_min_length",
          "type": [
            "null",
            "long"
          ],
          "label": "RRE domain minimum length",
          "doc": "Purpose: Filter candidate RRE domains by amino-acid length.\nValue: Positive integer amino acids.\nIf omitted: Native 50 aa.\nConditions: Relevant to RRE analysis; zero/negative values are rejected. This is domain length, not genomic nucleotide length.\nExample: 50.",
          "inputBinding": {
            "position": 78,
            "prefix": "--rre-minlength"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--rre-minlength"
          }
        },
        {
          "id": "smcog_trees",
          "type": [
            "null",
            "boolean"
          ],
          "label": "smCOG phylogenetic trees",
          "doc": "Purpose: Produce tree artifacts for eligible secondary-metabolism cluster orthologous groups.\nValue: Switch --smcog-trees, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires eligible smCOG annotations and alignment/tree dependencies; the produced trees do not establish a whole-organism phylogeny.\nExample: Enable --smcog-trees in the corresponding analysis usage.",
          "inputBinding": {
            "position": 79,
            "prefix": "--smcog-trees"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--smcog-trees"
          }
        },
        {
          "id": "tfbs",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Transcription-factor binding sites",
          "doc": "Purpose: Scan detected regions for supported transcription-factor binding-site motifs.\nValue: Switch --tfbs, with no value.\nIf omitted: Native false, subject to config.\nConditions: Requires configured motif data. Motif score/p-value hits are predictions, not binding experiments.\nExample: Enable --tfbs in the corresponding analysis usage.",
          "inputBinding": {
            "position": 80,
            "prefix": "--tfbs"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--tfbs"
          }
        },
        {
          "id": "tfbs_pvalue",
          "type": [
            "null",
            "double"
          ],
          "label": "TFBS threshold p-value",
          "doc": "Purpose: Choose the threshold used to score potential transcription-factor binding sites.\nValue: Positive numeric probability; the selected usage limits it to <=1.\nIf omitted: Native 0.00001.\nConditions: The source option checker tests positivity but does not reject >1 there. This form uses the meaningful probability range. It is a model threshold, not a measured binding probability for each site.\nExample: 0.00001.",
          "inputBinding": {
            "position": 81,
            "prefix": "--tfbs-pvalue"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--tfbs-pvalue"
          }
        },
        {
          "id": "tfbs_range",
          "type": [
            "null",
            "long"
          ],
          "label": "TFBS coding-region overlap",
          "doc": "Purpose: Allow motif sites to overlap gene starts by this many nucleotides.\nValue: Positive integer nucleotides.\nIf omitted: Native 50 nt.\nConditions: The option checker rejects zero and negative values; this is not an upstream promoter-window length.\nExample: 50.",
          "inputBinding": {
            "position": 82,
            "prefix": "--tfbs-range"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--tfbs-range"
          }
        },
        {
          "id": "tta_threshold",
          "type": [
            "null",
            "double"
          ],
          "label": "GC threshold for TTA annotation",
          "doc": "Purpose: Annotate TTA codons only when the record GC fraction reaches this threshold.\nValue: Numeric fraction from 0 through 1, inclusive.\nIf omitted: Native 0.65.\nConditions: Requires the TTA module enabled; 0.65 means 65 percent GC, not 0.65 percent. This does not change the genetic code or prove regulatory effects.\nExample: 0.65.",
          "inputBinding": {
            "position": 83,
            "prefix": "--tta-threshold"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--tta-threshold"
          }
        },
        {
          "id": "html_title",
          "type": [
            "null",
            "string"
          ],
          "label": "HTML page title",
          "doc": "Purpose: Replace the generated page title.\nValue: Plain text string.\nIf omitted: Use the input filename.\nConditions: Only affects generated HTML. Preserve the entire report directory; the page is not a standalone scientific data archive. Generated configuration files do not safely preserve whitespace text on roundtrip.\nExample: Isolate A biosynthetic predictions.",
          "inputBinding": {
            "position": 84,
            "prefix": "--html-title",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--html-title"
          }
        },
        {
          "id": "html_description",
          "type": [
            "null",
            "string"
          ],
          "label": "HTML description",
          "doc": "Purpose: Add explanatory text to the HTML report.\nValue: Text string describing this run.\nIf omitted: No custom description.\nConditions: Only affects HTML; do not put sensitive metadata in a report intended for sharing. Rendering/sanitization in a browser was not tested here.\nExample: Curated bacterial assembly, illustrative run.",
          "inputBinding": {
            "position": 85,
            "prefix": "--html-description",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--html-description"
          }
        },
        {
          "id": "html_start_compact",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Compact HTML overview",
          "doc": "Purpose: Start the HTML region overview in compact view.\nValue: Switch --html-start-compact, with no value.\nIf omitted: Native false, subject to config.\nConditions: Only affects generated HTML; minimal mode needs --enable-html. It does not change predicted region counts.\nExample: Enable --html-start-compact in the corresponding analysis usage.",
          "inputBinding": {
            "position": 86,
            "prefix": "--html-start-compact"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--html-start-compact"
          }
        },
        {
          "id": "html_ncbi_context",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "html-ncbi-context",
                "no-html-ncbi-context"
              ]
            }
          ],
          "label": "NCBI genomic context links",
          "doc": "Purpose: Add or suppress NCBI genomic-context links for genes in HTML.\nValue: Select --html-ncbi-context to enable or --no-html-ncbi-context to disable; each is a no-value switch. Machine values are html-ncbi-context, no-html-ncbi-context; binding adds the leading --.\nIf omitted: Native false. Configuration can override this; omission sends neither switch.\nConditions: Only affects generated HTML. The input identifiers must make sense for NCBI; links are not proof of valid annotations and following them needs network access.\nExample: Select --html-ncbi-context. In the form use the corresponding machine value without leading --.",
          "inputBinding": {
            "position": 87,
            "prefix": "--",
            "separate": false
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--html-ncbi-context"
          }
        },
        {
          "id": "genefinding_tool",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "prodigal",
                "prodigal-m",
                "none",
                "error"
              ]
            }
          ],
          "label": "Missing-CDS policy",
          "doc": "Purpose: Choose what to do when retained records lack CDS annotations.\nValue: error raises an error; none skips gene finding; prodigal predicts bacterial genes; prodigal-m uses Prodigal metagenomic/anonymous mode.\nIf omitted: Native error: curated inputs need existing valid CDS or GFF3.\nConditions: Fungi rejects prodigal/prodigal-m and needs externally prepared annotations. none is not a workaround for useful analysis of unannotated FASTA: records without CDS can be skipped. Prodigal runs only where gene finding is needed; external binary/resource prerequisites remain.\nExample: prodigal for an unannotated bacterial assembly.",
          "inputBinding": {
            "position": 88,
            "prefix": "--genefinding-tool"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--genefinding-tool"
          }
        },
        {
          "id": "genefinding_gff3",
          "type": [
            "null",
            "string"
          ],
          "label": "Matching GFF3 gene annotations",
          "doc": "Purpose: Import CDS/features for the supplied DNA records.\nValue: Readable GFF3 path with matching sequence IDs, valid coordinates, strands and CDS structure.\nIf omitted: Use input annotations or the chosen missing-CDS policy.\nConditions: Used only with fresh sequence input; reuse bypasses this parsing path. For fungi prepare gene models externally. A .gff suffix does not verify correspondence or content.\nExample: fixtures/genes.gff3 matching fixtures/genome.fa.",
          "inputBinding": {
            "position": 89,
            "prefix": "--genefinding-gff3",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--genefinding-gff3"
          }
        },
        {
          "id": "sequence",
          "type": [
            "null",
            "string"
          ],
          "label": "Input DNA file",
          "doc": "Purpose: Read the assembled DNA records for a fresh prediction.\nValue: Exactly one readable GenBank, EMBL or DNA FASTA file, which may contain multiple records. This is not raw FASTQ or protein FASTA.\nIf omitted: Required for analysis unless reuse-results supplies a prior archive; queries/preparation/config export need no sequence.\nConditions: Curated GenBank/EMBL requires valid CDS, or provide matching GFF3/gene-finding mode. No stdin sentinel is described. Input length/annotation filters can skip records. File suffix alone does not validate format, and a WGS master without sequence is unsupported.\nExample: fixtures/isolate.gbk with complete annotated bacterial CDS.",
          "inputBinding": {
            "position": 1000,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "settings_arg",
          "type": [
            "null",
            "string"
          ],
          "label": "Reviewed argument file",
          "doc": "Purpose: Read one explicitly selected antiSMASH argument file before the other supplied options.\nValue: Literal @ followed immediately by a readable backend-visible path, such as @configs/analysis.cfg.\nIf omitted: No extra argument file; automatic user/instance configuration can still apply.\nConditions: This native @file is line/whitespace splitting, not shell quoting or TOML. For example taxon bacteria, cpus 2, and no-zip-output are separate lines without leading --. Do not use quoted whitespace values or unreviewed generated templates. The form cannot inspect it or ensure its prefix; it must not introduce a second sequence, reuse input or query when selecting an analysis usage. Native multiple/nested argument files are not modeled as a list.\nExample: @configs/analysis.cfg, reviewed to contain only taxon bacteria and cpus 2.",
          "inputBinding": {
            "position": 0,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "input-path"
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "Query/progress/error text captured by CWL. report.txt is reserved; named analysis outputs live elsewhere.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "The described usages take named files or no data, with stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version/plugin text, preparation messages and some option errors; not the primary prediction dataset."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Logging, warnings and errors. Retain exit status and any requested logfile."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All public parser actions are modeled. Configuration expansion, sequence contents, path identity, dependency/data integrity and every advanced combination are not machine-validated. CWL long is narrower than Python integer."
        ],
        "missingOutputs": [
          "Only stdout is collected by CWL. Directory members, temporary files, data preparation and partial outputs are described without automated collection."
        ],
        "basis": "Fixed App e38892ebf748a9196f45415c012e70c772e4c5a2, upstream 8ce7163dd3c2a64b654a3eca294db07289a93a4a; see the versioned catalog log for checks and evidence limits."
      },
      "taffish:verification": [],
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
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-analysis-input",
            "severity": "error",
            "doc": "Analysis requires exactly one fresh DNA file or prior-results file among the modeled arguments. Configuration can inject additional inputs and remains a separate check.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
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
                            "input": "sequence"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sequence"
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
                              "input": "reuse_results"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "reuse_results"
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
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "sequence"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "sequence"
                            },
                            "value": ""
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
                            "input": "reuse_results"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "reuse_results"
                          },
                          "value": ""
                        }
                      ]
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
                    "op": "any",
                    "args": [
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
                        },
                        "value": true
                      }
                    ]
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "write_config_file"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "write_config_file"
                        },
                        "value": ""
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "list_plugins"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "check_prereqs_only"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "not-both-inputs",
            "severity": "error",
            "doc": "The driver rejects sequence plus reuse before plugin/prerequisite modes, except earlier help/version/config-export returns.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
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
                          "input": "sequence"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "sequence"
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
                          "input": "reuse_results"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "reuse_results"
                        },
                        "value": ""
                      }
                    ]
                  }
                ]
              }
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
                        },
                        "value": true
                      }
                    ]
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "write_config_file"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "write_config_file"
                        },
                        "value": ""
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "nonempty-database_dir",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "database_dir"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "database_dir"
              }
            }
          },
          {
            "key": "nonempty-output_dir",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output_dir"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "output_dir"
              }
            }
          },
          {
            "key": "nonempty-reuse_results",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "reuse_results"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "reuse_results"
              }
            }
          },
          {
            "key": "nonempty-write_config_file",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "write_config_file"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "write_config_file"
              }
            }
          },
          {
            "key": "nonempty-executables",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "executables"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "executables"
              }
            }
          },
          {
            "key": "nonempty-logfile",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "logfile"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "logfile"
              }
            }
          },
          {
            "key": "nonempty-sideload",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "sideload"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "sideload"
              }
            }
          },
          {
            "key": "nonempty-sideload_simple",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "sideload_simple"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "sideload_simple"
              }
            }
          },
          {
            "key": "nonempty-sideload_cds_markers",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "sideload_cds_markers"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "sideload_cds_markers"
              }
            }
          },
          {
            "key": "nonempty-cc_custom_dbs",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "cc_custom_dbs"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "cc_custom_dbs"
              }
            }
          },
          {
            "key": "nonempty-genefinding_gff3",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "genefinding_gff3"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "genefinding_gff3"
              }
            }
          },
          {
            "key": "nonempty-sequence",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "sequence"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "sequence"
              }
            }
          },
          {
            "key": "nonempty-settings_arg",
            "severity": "error",
            "doc": "The described path/text parameter must be nonempty when explicitly supplied; omission preserves native/config behavior.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "settings_arg"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "settings_arg"
              }
            }
          },
          {
            "key": "cassis-needs-fungi",
            "severity": "error",
            "doc": "CASSIS is supported only in fungal mode; this form requires explicit fungi rather than guessing the config taxon.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "eq",
              "ref": {
                "input": "taxon"
              },
              "value": "fungi"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cassis"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "fungal-gene-policy",
            "severity": "error",
            "doc": "Fungal mode rejects the two bacterial Prodigal policies in this version.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "genefinding_tool"
                    },
                    "value": "prodigal"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "genefinding_tool"
                    },
                    "value": "prodigal-m"
                  }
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "taxon"
                  },
                  "value": "fungi"
                }
              ]
            }
          },
          {
            "key": "valid-hmmdetection_fungal_cutoff_multiplier",
            "severity": "error",
            "doc": "The native rule validator requires a positive multiplier.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "gt",
              "ref": {
                "input": "hmmdetection_fungal_cutoff_multiplier"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "hmmdetection_fungal_cutoff_multiplier"
                  }
                }
              ]
            }
          },
          {
            "key": "valid-hmmdetection_fungal_neighbourhood_multiplier",
            "severity": "error",
            "doc": "The native rule validator requires a positive multiplier.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "gt",
              "ref": {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "hmmdetection_fungal_neighbourhood_multiplier"
                  }
                }
              ]
            }
          },
          {
            "key": "valid-sideload_cds_padding",
            "severity": "error",
            "doc": "CDS sideload padding must not be negative.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "sideload_cds_padding"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "sideload_cds_padding"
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
                            "input": "sideload"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sideload"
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
                            "input": "sideload_simple"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sideload_simple"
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
                            "input": "sideload_cds_markers"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sideload_cds_markers"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "valid-tta_threshold",
            "severity": "error",
            "doc": "The native TTA threshold is a fraction in [0,1].",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "tta_threshold"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "tta_threshold"
                  },
                  "value": 1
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tta_threshold"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "minimal"
                        },
                        "value": "minimal"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "tta_enabled"
                      },
                      "value": "enable-tta"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "positive-rre_cutoff",
            "severity": "error",
            "doc": "The enabled module rejects zero/negative values.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "gt",
              "ref": {
                "input": "rre_cutoff"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "rre"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "rre_cutoff"
                  }
                }
              ]
            }
          },
          {
            "key": "positive-rre_min_length",
            "severity": "error",
            "doc": "The enabled module rejects zero/negative values.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "gt",
              "ref": {
                "input": "rre_min_length"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "rre"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "rre_min_length"
                  }
                }
              ]
            }
          },
          {
            "key": "positive-tfbs_pvalue",
            "severity": "error",
            "doc": "The enabled module rejects zero/negative values.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "gt",
              "ref": {
                "input": "tfbs_pvalue"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "tfbs"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                }
              ]
            }
          },
          {
            "key": "positive-tfbs_range",
            "severity": "error",
            "doc": "The enabled module rejects zero/negative values.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "gt",
              "ref": {
                "input": "tfbs_range"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "tfbs"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_range"
                  }
                }
              ]
            }
          },
          {
            "key": "clusterblast-cap",
            "severity": "error",
            "doc": "ClusterBlast rejects a displayed count above 50.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "assert": {
              "op": "le",
              "ref": {
                "input": "cb_nclusters"
              },
              "value": 50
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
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
                      "op": "eq",
                      "ref": {
                        "input": "cb_general"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cb_subclusters"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cb_knownclusters"
                      },
                      "value": true
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read basic help",
            "doc": "No data input. Set only the indicated query switch; configuration parsing may still occur except for raw help. Module listing does not verify dependencies.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "version"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "write_config_file"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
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
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Set only the indicated query switch; configuration parsing may still occur except for raw help. Module listing does not verify dependencies. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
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
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "help_showall",
            "label": "Read the full parameter list",
            "doc": "No data input. Set only the indicated query switch; configuration parsing may still occur except for raw help. Module listing does not verify dependencies.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "version"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "write_config_file"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-help_showall",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help_showall"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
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
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Set only the indicated query switch; configuration parsing may still occur except for raw help. Module listing does not verify dependencies. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "help_showall"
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
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Set only the indicated query switch; configuration parsing may still occur except for raw help. Module listing does not verify dependencies.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "version"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "write_config_file"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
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
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Set only the indicated query switch; configuration parsing may still occur except for raw help. Module listing does not verify dependencies. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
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
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "list_plugins",
            "label": "List available modules",
            "doc": "No data input. Set only the indicated query switch; configuration parsing may still occur except for raw help. Module listing does not verify dependencies.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "version"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "write_config_file"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-list_plugins",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "list_plugins"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Set only the indicated query switch; configuration parsing may still occur except for raw help. Module listing does not verify dependencies. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list_plugins"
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
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "prepare",
            "label": "Check and prepare resource prerequisites",
            "doc": "No DNA input. Select check-prereqs and an intentionally chosen complete root. All modules are checked and missing derived indices may be written; provision dependencies and enough writable space. Use the downloader entry only if resource acquisition is needed.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-prepare",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "check_prereqs_only"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "database_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "database_dir"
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
                              "input": "sequence"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "sequence"
                            },
                            "value": ""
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
                              "input": "reuse_results"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "reuse_results"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "No DNA input. Select check-prereqs and an intentionally chosen complete root. All modules are checked and missing derived indices may be written; provision dependencies and enough writable space. Use the downloader entry only if resource acquisition is needed. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "check_prereqs_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "prepared-data",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "write-config",
            "label": "Export settings for manual review",
            "doc": "No DNA input is needed. Set write-config-file to a new dedicated path with an existing parent. Optional settings describe the template. Read and repair the exported text before using it: this release does not safely roundtrip BooleanOptionalAction switches or whitespace values.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-write-config",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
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
                            "input": "write_config_file"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "write_config_file"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "No DNA input is needed. Set write-config-file to a new dedicated path with an existing parent. Optional settings describe the template. Read and repair the exported text before using it: this release does not safely roundtrip BooleanOptionalAction switches or whitespace values. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "write_config_file"
                    },
                    "value": "work/review-settings.cfg"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "config"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "annotated-bacteria",
            "label": "Analyze annotated bacterial DNA",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply one GenBank/EMBL file with valid CDS and bacterial taxon. Existing annotations provide genes, so no gene finder is required. Common optional controls are cpus, length/record limits, logfile and output switches.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-annotated-bacteria",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply one GenBank/EMBL file with valid CDS and bacterial taxon. Existing annotations provide genes, so no gene finder is required. Common optional controls are cpus, length/record limits, logfile and output switches. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/isolateA"
                  }
                ]
              },
              {
                "key": "output-controls",
                "doc": "Illustrate explicit output controls and logging. Even no-zip removes an old same-name archive; use a new output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/isolateA-files"
                  },
                  {
                    "ref": {
                      "input": "output_basename"
                    },
                    "value": "isolateA"
                  },
                  {
                    "ref": {
                      "input": "zip_output"
                    },
                    "value": "no-zip-output"
                  },
                  {
                    "ref": {
                      "input": "summary_gbk"
                    },
                    "value": "summary-gbk"
                  },
                  {
                    "ref": {
                      "input": "region_gbks"
                    },
                    "value": "region-gbks"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": "verbose"
                  },
                  {
                    "ref": {
                      "input": "logfile"
                    },
                    "value": "work/logs/isolateA.log"
                  }
                ]
              },
              {
                "key": "diagnostics",
                "doc": "Illustrate bounded diagnostic output. Profiling files are written after ZIP creation; runtime is not biological confidence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/isolateA-profile"
                  },
                  {
                    "ref": {
                      "input": "cpus"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": "debug"
                  },
                  {
                    "ref": {
                      "input": "profile"
                    },
                    "value": "profiling"
                  },
                  {
                    "ref": {
                      "input": "abort_on_invalid_records"
                    },
                    "value": "abort-on-invalid-records"
                  },
                  {
                    "ref": {
                      "input": "allow_long_headers"
                    },
                    "value": "allow-long-headers"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "annotated-fungi",
            "label": "Analyze annotated fungal DNA",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply curated fungal GenBank/EMBL with CDS and explicit fungi. This release does not predict fungal genes. Leave imported CDS intact; do not select Prodigal.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-annotated-fungi",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "taxon"
                          },
                          "value": "fungi"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply curated fungal GenBank/EMBL with CDS and explicit fungi. This release does not predict fungal genes. Leave imported CDS intact; do not select Prodigal. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/fungus.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "fungi"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/fungus"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "fasta-bacteria",
            "label": "Predict genes in bacterial FASTA",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply one assembled bacterial DNA FASTA and select prodigal. Prepare its executable. This is assembled contig analysis, not direct raw-read analysis; fungal FASTA needs external annotations.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-fasta-bacteria",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "genefinding_tool"
                      },
                      "value": "prodigal"
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "genefinding_gff3"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "genefinding_gff3"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply one assembled bacterial DNA FASTA and select prodigal. Prepare its executable. This is assembled contig analysis, not direct raw-read analysis; fungal FASTA needs external annotations. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/assembly.fa"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/fasta-bacteria"
                  },
                  {
                    "ref": {
                      "input": "genefinding_tool"
                    },
                    "value": "prodigal"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "fasta-metagenome",
            "label": "Use Prodigal metagenomic mode",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply one assembled bacterial DNA FASTA and select prodigal-m. Prepare its executable. This is assembled contig analysis, not direct raw-read analysis; fungal FASTA needs external annotations.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-fasta-metagenome",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "genefinding_tool"
                      },
                      "value": "prodigal-m"
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "genefinding_gff3"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "genefinding_gff3"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply one assembled bacterial DNA FASTA and select prodigal-m. Prepare its executable. This is assembled contig analysis, not direct raw-read analysis; fungal FASTA needs external annotations. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/assembly.fa"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/fasta-metagenome"
                  },
                  {
                    "ref": {
                      "input": "genefinding_tool"
                    },
                    "value": "prodigal-m"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "gff-bacteria",
            "label": "Use DNA plus bacteria GFF3",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply matching assembled DNA and GFF3 with valid CDS coordinates/IDs. Select bacteria and the error policy to expose missing gene annotations. File extensions do not verify matching content.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-gff-bacteria",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help"
                                    },
                                    "value": true
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help_showall"
                                    },
                                    "value": true
                                  }
                                ]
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
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "write_config_file"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "write_config_file"
                                    },
                                    "value": ""
                                  }
                                ]
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "list_plugins"
                                },
                                "value": true
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "check_prereqs_only"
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
                                "input": "sequence"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "sequence"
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
                                  "input": "reuse_results"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "reuse_results"
                                },
                                "value": ""
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "taxon"
                      },
                      "value": "bacteria"
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genefinding_gff3"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "genefinding_gff3"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "genefinding_tool"
                      },
                      "value": "error"
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply matching assembled DNA and GFF3 with valid CDS coordinates/IDs. Select bacteria and the error policy to expose missing gene annotations. File extensions do not verify matching content. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/genome.fa"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/gff-bacteria"
                  },
                  {
                    "ref": {
                      "input": "genefinding_gff3"
                    },
                    "value": "fixtures/genes.gff3"
                  },
                  {
                    "ref": {
                      "input": "genefinding_tool"
                    },
                    "value": "error"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "gff-fungi",
            "label": "Use DNA plus fungi GFF3",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply matching assembled DNA and GFF3 with valid CDS coordinates/IDs. Select fungi and the error policy to expose missing gene annotations. File extensions do not verify matching content.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-gff-fungi",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "not",
                              "arg": {
                                "op": "any",
                                "args": [
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help"
                                    },
                                    "value": true
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help_showall"
                                    },
                                    "value": true
                                  }
                                ]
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
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "write_config_file"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "write_config_file"
                                    },
                                    "value": ""
                                  }
                                ]
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "list_plugins"
                                },
                                "value": true
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "check_prereqs_only"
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
                                "input": "sequence"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "sequence"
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
                                  "input": "reuse_results"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "reuse_results"
                                },
                                "value": ""
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "taxon"
                      },
                      "value": "fungi"
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genefinding_gff3"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "genefinding_gff3"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "genefinding_tool"
                      },
                      "value": "error"
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply matching assembled DNA and GFF3 with valid CDS coordinates/IDs. Select fungi and the error policy to expose missing gene annotations. File extensions do not verify matching content. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/genome.fa"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "fungi"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/gff-fungi"
                  },
                  {
                    "ref": {
                      "input": "genefinding_gff3"
                    },
                    "value": "fixtures/genes.gff3"
                  },
                  {
                    "ref": {
                      "input": "genefinding_tool"
                    },
                    "value": "error"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "minimal",
            "label": "Run core cluster detection",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA with --minimal. Optional analyses and HTML are off unless positively enabled; default GenBank/ZIP remain controlled separately.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-minimal",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "minimal"
                      },
                      "value": "minimal"
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA with --minimal. Optional analyses and HTML are off unless positively enabled; default GenBank/ZIP remain controlled separately. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  }
                ]
              },
              {
                "key": "enable-genefunctions_enabled",
                "doc": "Keep core detection and explicitly re-enable Gene function annotation. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-genefunctions_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "genefunctions_enabled"
                    },
                    "value": "enable-genefunctions"
                  },
                  {
                    "ref": {
                      "input": "genefunctions_mite_version"
                    },
                    "value": "1.3"
                  }
                ]
              },
              {
                "key": "enable-lanthipeptides_enabled",
                "doc": "Keep core detection and explicitly re-enable Lanthipeptide analysis. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-lanthipeptides_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "lanthipeptides_enabled"
                    },
                    "value": "enable-lanthipeptides"
                  }
                ]
              },
              {
                "key": "enable-lassopeptides_enabled",
                "doc": "Keep core detection and explicitly re-enable Lassopeptide analysis. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-lassopeptides_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "lassopeptides_enabled"
                    },
                    "value": "enable-lassopeptides"
                  }
                ]
              },
              {
                "key": "enable-nrps_pks_enabled",
                "doc": "Keep core detection and explicitly re-enable NRPS and PKS analysis. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-nrps_pks_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "nrps_pks_enabled"
                    },
                    "value": "enable-nrps-pks"
                  }
                ]
              },
              {
                "key": "enable-sactipeptides_enabled",
                "doc": "Keep core detection and explicitly re-enable Sactipeptide analysis. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-sactipeptides_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "sactipeptides_enabled"
                    },
                    "value": "enable-sactipeptides"
                  }
                ]
              },
              {
                "key": "enable-t2pks_enabled",
                "doc": "Keep core detection and explicitly re-enable Type II PKS analysis. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-t2pks_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "t2pks_enabled"
                    },
                    "value": "enable-t2pks"
                  }
                ]
              },
              {
                "key": "enable-terpene_enabled",
                "doc": "Keep core detection and explicitly re-enable Terpene analysis. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-terpene_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "terpene_enabled"
                    },
                    "value": "enable-terpene"
                  }
                ]
              },
              {
                "key": "enable-thiopeptides_enabled",
                "doc": "Keep core detection and explicitly re-enable Thiopeptide analysis. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-thiopeptides_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "thiopeptides_enabled"
                    },
                    "value": "enable-thiopeptides"
                  }
                ]
              },
              {
                "key": "enable-tta_enabled",
                "doc": "Keep core detection and explicitly re-enable TTA codon annotation. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-tta_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "tta_enabled"
                    },
                    "value": "enable-tta"
                  },
                  {
                    "ref": {
                      "input": "tta_threshold"
                    },
                    "value": 0.65
                  }
                ]
              },
              {
                "key": "enable-html_enabled",
                "doc": "Keep core detection and explicitly re-enable HTML result generation. Provision that module resources; a positive switch is not proof of applicable hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-html_enabled"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "html_enabled"
                    },
                    "value": "enable-html"
                  }
                ]
              },
              {
                "key": "explicit-disabled",
                "doc": "Explicitly retain HTML disabled in minimal mode. The same negative enable flag without minimal would not disable default HTML.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/minimal-no-html"
                  },
                  {
                    "ref": {
                      "input": "minimal"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "html_enabled"
                    },
                    "value": "no-enable-html"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "comparisons",
            "label": "Compare predicted clusters with references",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA and select at least one ClusterBlast or MIBiG ClusterCompare analysis. Prepare its matching resource family; the two algorithms have distinct outputs, and similar clusters do not establish identical products.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-comparisons",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cb_general"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cb_subclusters"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cb_knownclusters"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cc_mibig"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA and select at least one ClusterBlast or MIBiG ClusterCompare analysis. Prepare its matching resource family; the two algorithms have distinct outputs, and similar clusters do not establish identical products. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/known-clusters"
                  },
                  {
                    "ref": {
                      "input": "cb_knownclusters"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cb_nclusters"
                    },
                    "value": 5
                  }
                ]
              },
              {
                "key": "general",
                "doc": "Use the general predicted-cluster database; display scaling can hide homologs and its browser effect is untested here.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/general-clusters"
                  },
                  {
                    "ref": {
                      "input": "cb_general"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cb_min_homology_scale"
                    },
                    "value": 0.25
                  }
                ]
              },
              {
                "key": "subclusters",
                "doc": "Compare precursor-related subclusters; prepare the relevant search dependencies.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/subclusters"
                  },
                  {
                    "ref": {
                      "input": "cb_subclusters"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "clustercompare",
                "doc": "Use ClusterCompare MIBiG rather than KnownClusterBlast; prepare clustercompare/mibig data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/mibig-compare"
                  },
                  {
                    "ref": {
                      "input": "cc_mibig"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "custom-comparison",
            "label": "Compare a custom cluster database",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply annotated bacterial DNA plus a reviewed custom JSON definition. Its data directory needs compatible data.json and proteins.fasta (not an arbitrary protein FASTA). The description of cc-custom-dbs gives required config fields and path rules.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-custom-comparison",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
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
                            "input": "cc_custom_dbs"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "cc_custom_dbs"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply annotated bacterial DNA plus a reviewed custom JSON definition. Its data directory needs compatible data.json and proteins.fasta (not an arbitrary protein FASTA). The description of cc-custom-dbs gives required config fields and path rules. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/custom-compare"
                  },
                  {
                    "ref": {
                      "input": "cc_custom_dbs"
                    },
                    "value": "fixtures/custom-compare.json"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "domains",
            "label": "Annotate Pfam and TIGRFam domains",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Choose whole-genome Pfam or region-limited Pfam/TIGRFam according to the task. Optional pfam2go requires actual Pfam hits. Prepare the selected datasets and HMMER.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-domains",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fullhmmer"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "clusterhmmer"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "tigrfam"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Choose whole-genome Pfam or region-limited Pfam/TIGRFam according to the task. Optional pfam2go requires actual Pfam hits. Prepare the selected datasets and HMMER. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/region-pfam"
                  },
                  {
                    "ref": {
                      "input": "clusterhmmer"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "clusterhmmer_pfamdb_version"
                    },
                    "value": "35.0"
                  },
                  {
                    "ref": {
                      "input": "pfam2go"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "whole-pfam",
                "doc": "Search Pfam across eligible CDS in the whole record; no pfam2go requested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/full-pfam"
                  },
                  {
                    "ref": {
                      "input": "fullhmmer"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fullhmmer_pfamdb_version"
                    },
                    "value": "35.0"
                  }
                ]
              },
              {
                "key": "tigrfam",
                "doc": "Annotate detected regions using prepared TIGRFam HMMs; no region can mean no annotations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/tigrfam"
                  },
                  {
                    "ref": {
                      "input": "tigrfam"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "optional-analyses",
            "label": "Add focused region analyses",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA and choose the relevant active-site, RRE, smCOG-tree or TFBS analysis. Each requires its data/dependencies and appropriate regions; these predictions do not prove molecular activity.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-optional-analyses",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "asf"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "rre"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "smcog_trees"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "tfbs"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA and choose the relevant active-site, RRE, smCOG-tree or TFBS analysis. Each requires its data/dependencies and appropriate regions; these predictions do not prove molecular activity. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/rre"
                  },
                  {
                    "ref": {
                      "input": "rre"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rre_cutoff"
                    },
                    "value": 25.0
                  },
                  {
                    "ref": {
                      "input": "rre_min_length"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "active-sites",
                "doc": "Inspect active-site motifs on supported domains.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/active-sites"
                  },
                  {
                    "ref": {
                      "input": "asf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "smcog",
                "doc": "Prepare smCOG alignment/tree dependencies; inspect produced smcogs artifacts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/smcog"
                  },
                  {
                    "ref": {
                      "input": "smcog_trees"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "tfbs",
                "doc": "Scan motif candidates with the stated p-value threshold and coding overlap.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/tfbs"
                  },
                  {
                    "ref": {
                      "input": "tfbs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tfbs_pvalue"
                    },
                    "value": 1e-05
                  },
                  {
                    "ref": {
                      "input": "tfbs_range"
                    },
                    "value": 50
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "fimo",
            "label": "Use FIMO in peptide analysis",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA, default lanthipeptide/lassopeptide modules and FIMO from a compatible MEME suite. This optional scoring toggle does not select CASSIS or replace its prerequisites.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-fimo",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "fimo"
                      },
                      "value": "fimo"
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "minimal"
                        },
                        "value": "minimal"
                      }
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA, default lanthipeptide/lassopeptide modules and FIMO from a compatible MEME suite. This optional scoring toggle does not select CASSIS or replace its prerequisites. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/fimo-peptides"
                  },
                  {
                    "ref": {
                      "input": "fimo"
                    },
                    "value": "fimo"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "cassis",
            "label": "Refine fungal regions with CASSIS",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use curated fungal CDS annotations and compatible MEME/FIMO tools, with taxon fungi and cassis enabled. Optional fungal rule-distance multipliers must match the intended fresh analysis.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-cassis",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
                                  }
                                ]
                              }
                            }
                          ]
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "taxon"
                          },
                          "value": "fungi"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cassis"
                      },
                      "value": true
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use curated fungal CDS annotations and compatible MEME/FIMO tools, with taxon fungi and cassis enabled. Optional fungal rule-distance multipliers must match the intended fresh analysis. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/fungus.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "fungi"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/cassis"
                  },
                  {
                    "ref": {
                      "input": "cassis"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hmmdetection_fungal_cutoff_multiplier"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "hmmdetection_fungal_neighbourhood_multiplier"
                    },
                    "value": 1.5
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "sideload-json",
            "label": "Add externally annotated regions",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Prepare sideloader-schema JSON with tool metadata and names matching the annotated DNA. A minimal shape is {\"tool\":{\"name\":\"Catalog example\",\"version\":\"1\"},\"records\":[{\"name\":\"contigA\",\"subregions\":[{\"start\":0,\"end\":5000,\"label\":\"Example area\"}]}]}. The annotated DNA must contain contigA of at least 5000 nt and a complete CDS in [0,5000); unmatched records are ignored. Schema acceptance alone does not check ordered coordinates or every Tool constructor requirement.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-sideload-json",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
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
                            "input": "sideload"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sideload"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Prepare sideloader-schema JSON with tool metadata and names matching the annotated DNA. A minimal shape is {\"tool\":{\"name\":\"Catalog example\",\"version\":\"1\"},\"records\":[{\"name\":\"contigA\",\"subregions\":[{\"start\":0,\"end\":5000,\"label\":\"Example area\"}]}]}. The annotated DNA must contain contigA of at least 5000 nt and a complete CDS in [0,5000); unmatched records are ignored. Schema acceptance alone does not check ordered coordinates or every Tool constructor requirement. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/sideload-json"
                  },
                  {
                    "ref": {
                      "input": "sideload"
                    },
                    "value": "fixtures/areas.json"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "sideload-interval",
            "label": "Add one known interval",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. The annotated input must contain contigA, at least 5000 nt, with a complete CDS in [0,5000). Coordinates are zero-based, end-exclusive; this adds a subregion rather than trimming sequence.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-sideload-interval",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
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
                            "input": "sideload_simple"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sideload_simple"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. The annotated input must contain contigA, at least 5000 nt, with a complete CDS in [0,5000). Coordinates are zero-based, end-exclusive; this adds a subregion rather than trimming sequence. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/sideload-interval"
                  },
                  {
                    "ref": {
                      "input": "sideload_simple"
                    },
                    "value": "contigA:0-5000"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "sideload-cds",
            "label": "Add regions around CDS markers",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. The annotated input must contain those locus tags. Each gets a padded subregion; missing tags are warned about and padding is bounded by sequence length.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-sideload-cds",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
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
                            "input": "sideload_cds_markers"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sideload_cds_markers"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. The annotated input must contain those locus tags. Each gets a padded subregion; missing tags are warned about and padding is bounded by sequence length. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/sideload-cds"
                  },
                  {
                    "ref": {
                      "input": "sideload_cds_markers"
                    },
                    "value": "gene0001,gene0002"
                  },
                  {
                    "ref": {
                      "input": "sideload_cds_padding"
                    },
                    "value": 2000
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "restricted-rules",
            "label": "Restrict fresh HMM detection",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Select known rule names and/or categories in the chosen strictness set. This example uses fixed strict rules NRPS and T1PKS; filters combine. Rerun original DNA when changing rules rather than assuming cached JSON will recompute.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-restricted-rules",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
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
                                "input": "hmmdetection_limit_to_rules"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "hmmdetection_limit_to_rules"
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
                                "input": "hmmdetection_limit_to_categories"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "hmmdetection_limit_to_categories"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Select known rule names and/or categories in the chosen strictness set. This example uses fixed strict rules NRPS and T1PKS; filters combine. Rerun original DNA when changing rules rather than assuming cached JSON will recompute. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/rules"
                  },
                  {
                    "ref": {
                      "input": "hmmdetection_strictness"
                    },
                    "value": "strict"
                  },
                  {
                    "ref": {
                      "input": "hmmdetection_limit_to_rules"
                    },
                    "value": "NRPS,T1PKS"
                  },
                  {
                    "ref": {
                      "input": "hmmdetection_limit_to_categories"
                    },
                    "value": "NRPS,PKS"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "trim",
            "label": "Analyze one bounded DNA interval",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply a file with exactly one length-retained annotated record of at least 5000 nt. Start is inclusive and end exclusive. Do not use limit-to-record to justify trimming an originally multi-record file; trimming happens earlier.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-trim",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "start"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "end"
                      }
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "start"
                      },
                      "value": 0
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "end"
                      },
                      "value": 0
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply a file with exactly one length-retained annotated record of at least 5000 nt. Start is inclusive and end exclusive. Do not use limit-to-record to justify trimming an originally multi-record file; trimming happens earlier. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/single-contig.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/trim"
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "end"
                    },
                    "value": 5000
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "records",
            "label": "Select records for analysis",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply annotated bacterial DNA. Choose an exact retained/sanitized ID or a positive maximum number of largest meaningful records. JSON records can include skipped records and have no skip-reason field; inspect filters and available diagnostics, and use areas for the serialized region count.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-records",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
                            }
                          ]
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
                                "input": "limit_to_record"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "limit_to_record"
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
                                "input": "limit"
                              }
                            },
                            {
                              "op": "gt",
                              "ref": {
                                "input": "limit"
                              },
                              "value": 0
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply annotated bacterial DNA. Choose an exact retained/sanitized ID or a positive maximum number of largest meaningful records. JSON records can include skipped records and have no skip-reason field; inspect filters and available diagnostics, and use areas for the serialized region count. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/one-record"
                  },
                  {
                    "ref": {
                      "input": "limit_to_record"
                    },
                    "value": "contigA"
                  },
                  {
                    "ref": {
                      "input": "minlength"
                    },
                    "value": 1000
                  }
                ]
              },
              {
                "key": "largest",
                "doc": "Analyze at most five largest meaningful records; ties retain input order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/largest"
                  },
                  {
                    "ref": {
                      "input": "limit"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "minlength"
                    },
                    "value": 1000
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "html",
            "label": "Customize the browsable report",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA with HTML enabled. Set optional title/description/display choices; keep index.html plus all assets. Offline viewing needs a local compatible JS copy; no browser validation was performed.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-html",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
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
                            "op": "eq",
                            "ref": {
                              "input": "minimal"
                            },
                            "value": "minimal"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "html_enabled"
                          },
                          "value": "enable-html"
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA with HTML enabled. Set optional title/description/display choices; keep index.html plus all assets. Offline viewing needs a local compatible JS copy; no browser validation was performed. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/html"
                  },
                  {
                    "ref": {
                      "input": "html_title"
                    },
                    "value": "Isolate A biosynthetic predictions"
                  },
                  {
                    "ref": {
                      "input": "html_description"
                    },
                    "value": "Curated bacterial assembly, illustrative run."
                  },
                  {
                    "ref": {
                      "input": "html_start_compact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "html_ncbi_context"
                    },
                    "value": "no-html-ncbi-context"
                  }
                ]
              },
              {
                "key": "ncbi-links",
                "doc": "Only use NCBI-context links with suitable genuine public sequence identifiers; following links requires network access.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/html-links"
                  },
                  {
                    "ref": {
                      "input": "html_ncbi_context"
                    },
                    "value": "html-ncbi-context"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "reuse",
            "label": "Reuse compatible prediction results",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply only prior antiSMASH JSON and a new directory. Match the archive taxon, detection rules, data versions and applicable module options. Stored taxon wins; start/end/GFF do not reparse the input. Cached module results may ignore settings or fail compatibility checks; use original DNA for changed detection.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-reuse",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                            "op": "any",
                            "args": [
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
                                },
                                "value": true
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help_showall"
                                },
                                "value": true
                              }
                            ]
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
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "write_config_file"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "write_config_file"
                                },
                                "value": ""
                              }
                            ]
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "list_plugins"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "check_prereqs_only"
                            },
                            "value": true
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
                              "input": "sequence"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "sequence"
                            },
                            "value": ""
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
                            "input": "reuse_results"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "reuse_results"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Supply only prior antiSMASH JSON and a new directory. Match the archive taxon, detection rules, data versions and applicable module options. Stored taxon wins; start/end/GFF do not reparse the input. Cached module results may ignore settings or fail compatibility checks; use original DNA for changed detection. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reuse_results"
                    },
                    "value": "previous/isolateA.json"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/reused"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "reannotate",
            "label": "Replace bacterial input annotations",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Deliberately discard every imported feature from an annotated bacterial file and repredict CDS with Prodigal. Preserve the original; this changes the biological analysis and can remove manually curated features.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-reannotate",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "remove_existing_annotations"
                      },
                      "value": "remove-existing-annotations"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "genefinding_tool"
                      },
                      "value": "prodigal"
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Deliberately discard every imported feature from an annotated bacterial file and repredict CDS with Prodigal. Preserve the original; this changes the biological analysis and can remove manually curated features. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/reannotated"
                  },
                  {
                    "ref": {
                      "input": "remove_existing_annotations"
                    },
                    "value": "remove-existing-annotations"
                  },
                  {
                    "ref": {
                      "input": "genefinding_tool"
                    },
                    "value": "prodigal"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "reviewed-config",
            "label": "Apply a reviewed argument file",
            "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA plus @configs/analysis.cfg containing only reviewed taxon bacteria and cpus 2 lines. Explicit modeled arguments follow that file. Generated templates require repair and quoting is not shell-style; do not inject task switches or extra inputs through the file.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "help_showall"
              },
              {
                "input": "taxon"
              },
              {
                "input": "cpus"
              },
              {
                "input": "database_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "output_basename"
              },
              {
                "input": "reuse_results"
              },
              {
                "input": "limit"
              },
              {
                "input": "abort_on_invalid_records"
              },
              {
                "input": "minlength"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "write_config_file"
              },
              {
                "input": "fimo"
              },
              {
                "input": "executables"
              },
              {
                "input": "allow_long_headers"
              },
              {
                "input": "remove_existing_annotations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "logfile"
              },
              {
                "input": "list_plugins"
              },
              {
                "input": "check_prereqs_only"
              },
              {
                "input": "limit_to_record"
              },
              {
                "input": "version"
              },
              {
                "input": "profile"
              },
              {
                "input": "skip_sanitisation"
              },
              {
                "input": "zip_output"
              },
              {
                "input": "summary_gbk"
              },
              {
                "input": "region_gbks"
              },
              {
                "input": "minimal"
              },
              {
                "input": "genefunctions_enabled"
              },
              {
                "input": "lanthipeptides_enabled"
              },
              {
                "input": "lassopeptides_enabled"
              },
              {
                "input": "nrps_pks_enabled"
              },
              {
                "input": "sactipeptides_enabled"
              },
              {
                "input": "t2pks_enabled"
              },
              {
                "input": "terpene_enabled"
              },
              {
                "input": "thiopeptides_enabled"
              },
              {
                "input": "tta_enabled"
              },
              {
                "input": "html_enabled"
              },
              {
                "input": "fullhmmer"
              },
              {
                "input": "fullhmmer_pfamdb_version"
              },
              {
                "input": "sideload"
              },
              {
                "input": "sideload_simple"
              },
              {
                "input": "sideload_cds_markers"
              },
              {
                "input": "sideload_cds_padding"
              },
              {
                "input": "hmmdetection_strictness"
              },
              {
                "input": "hmmdetection_fungal_cutoff_multiplier"
              },
              {
                "input": "hmmdetection_fungal_neighbourhood_multiplier"
              },
              {
                "input": "hmmdetection_limit_to_rules"
              },
              {
                "input": "hmmdetection_limit_to_categories"
              },
              {
                "input": "cassis"
              },
              {
                "input": "clusterhmmer"
              },
              {
                "input": "clusterhmmer_pfamdb_version"
              },
              {
                "input": "genefunctions_mite_version"
              },
              {
                "input": "tigrfam"
              },
              {
                "input": "asf"
              },
              {
                "input": "cc_mibig"
              },
              {
                "input": "cc_custom_dbs"
              },
              {
                "input": "cb_general"
              },
              {
                "input": "cb_subclusters"
              },
              {
                "input": "cb_knownclusters"
              },
              {
                "input": "cb_nclusters"
              },
              {
                "input": "cb_min_homology_scale"
              },
              {
                "input": "pfam2go"
              },
              {
                "input": "rre"
              },
              {
                "input": "rre_cutoff"
              },
              {
                "input": "rre_min_length"
              },
              {
                "input": "smcog_trees"
              },
              {
                "input": "tfbs"
              },
              {
                "input": "tfbs_pvalue"
              },
              {
                "input": "tfbs_range"
              },
              {
                "input": "tta_threshold"
              },
              {
                "input": "html_title"
              },
              {
                "input": "html_description"
              },
              {
                "input": "html_start_compact"
              },
              {
                "input": "html_ncbi_context"
              },
              {
                "input": "genefinding_tool"
              },
              {
                "input": "genefinding_gff3"
              },
              {
                "input": "sequence"
              },
              {
                "input": "settings_arg"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-reviewed-config",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "any",
                                    "args": [
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
                                        },
                                        "value": true
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help_showall"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "all",
                                    "args": [
                                      {
                                        "op": "defined",
                                        "ref": {
                                          "input": "write_config_file"
                                        }
                                      },
                                      {
                                        "op": "ne",
                                        "ref": {
                                          "input": "write_config_file"
                                        },
                                        "value": ""
                                      }
                                    ]
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "list_plugins"
                                    },
                                    "value": true
                                  }
                                },
                                {
                                  "op": "not",
                                  "arg": {
                                    "op": "eq",
                                    "ref": {
                                      "input": "check_prereqs_only"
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
                                    "input": "sequence"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "sequence"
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
                                      "input": "reuse_results"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "reuse_results"
                                    },
                                    "value": ""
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "taxon"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "taxon"
                              },
                              "value": "bacteria"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "remove_existing_annotations"
                            },
                            "value": "remove-existing-annotations"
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
                                  "input": "genefinding_gff3"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "genefinding_gff3"
                                },
                                "value": ""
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
                                "op": "defined",
                                "ref": {
                                  "input": "genefinding_tool"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "error"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "genefinding_tool"
                              },
                              "value": "none"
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
                            "input": "settings_arg"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "settings_arg"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cpus",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cpus"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "cpus"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-minlength",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "minlength"
                  }
                },
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "minlength"
                  },
                  "value": 1
                }
              },
              {
                "key": "usage-range-limit",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "limit"
                  }
                },
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "limit"
                      },
                      "value": -1
                    },
                    {
                      "op": "ge",
                      "ref": {
                        "input": "limit"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_nclusters",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_nclusters"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 1
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_nclusters"
                      },
                      "value": 50
                    }
                  ]
                }
              },
              {
                "key": "usage-range-cb_min_homology_scale",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "cb_min_homology_scale"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "cb_min_homology_scale"
                      },
                      "value": 1
                    }
                  ]
                }
              },
              {
                "key": "usage-range-tfbs_pvalue",
                "severity": "error",
                "doc": "This selected runnable usage uses the stated meaningful range; native parsing may accept additional values.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
                ],
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "tfbs_pvalue"
                  }
                },
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "gt",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 0
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "tfbs_pvalue"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an existing work/ parent and a new output directory, prepared compatible databases and external executables. The indicated files are illustrative resources that must be supplied; complete example values do not assert their existence or container validation. No stdin is used. Read the result JSON for serialized records/areas/modules, and retain stderr/logs plus the filtering settings; skip reasons are not stored in this JSON and not every reason is logged. Keep the whole output directory. Use annotated bacterial DNA plus @configs/analysis.cfg containing only reviewed taxon bacteria and cpus 2 lines. Explicit modeled arguments follow that file. Generated templates require repair and quoting is not shell-style; do not inject task switches or extra inputs through the file. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence"
                    },
                    "value": "fixtures/isolate.gbk"
                  },
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "bacteria"
                  },
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/configured"
                  },
                  {
                    "ref": {
                      "input": "settings_arg"
                    },
                    "value": "@configs/analysis.cfg"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "json",
              "summary",
              "regions",
              "html",
              "zip",
              "module-files",
              "profile",
              "log"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Query and progress text",
            "doc": "Read stdout with exit status and stderr. CWL captures this stream in report.txt; it is not the prediction JSON or HTML.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and status",
            "doc": "Warnings, option errors, skipped-record reasons and dependency failures can accompany partial files. Exit zero is not scientific validation.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ]
          },
          {
            "key": "directory",
            "label": "Prediction output directory",
            "doc": "Contains current and possibly retained files. Prefer a new directory. Existing visible content is rejected for fresh inputs except the exact logfile and input/; lowercase .json reuse allows nonempty directories and removes *.region???.gbk. HTML replaces css/js/images subdirectories. Failures can leave partial results. Do not infer completion or current outputs from directory existence. Parent directories are not recursively created by output preparation.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "pathFrom": {
              "input": "output_dir"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
                        },
                        "value": true
                      }
                    ]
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "write_config_file"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "write_config_file"
                        },
                        "value": ""
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "list_plugins"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "check_prereqs_only"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "json",
            "label": "Primary antiSMASH result JSON",
            "doc": "<output-dir>/<basename>.json is written before final annotations/other outputs. Read its version, schema (4 for new results), taxon, records, per-record areas and modules, and inspect matching GenBank coordinates. records counts serialized records, which may include skipped records; it is not the number actually analyzed. Sum the lengths of records[*].areas for serialized region count, keeping protoclusters and candidate clusters distinct. This version does not serialize a skip-reason field. Use original input, filtering settings and available stderr/log evidence to investigate omissions; not every skip reason is logged individually. Empty areas alone cannot distinguish filtering from no detection. The number of input files, HTML panels, protoclusters, candidate clusters and merged regions are different quantities. Zero regions is not proof that the organism cannot make a metabolite. Existing JSON is overwritten; failure after this write can leave JSON without a complete report.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
                        },
                        "value": true
                      }
                    ]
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "write_config_file"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "write_config_file"
                        },
                        "value": ""
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "list_plugins"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "check_prereqs_only"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "summary",
            "label": "Annotated aggregate GenBank",
            "doc": "<output-dir>/<basename>.gbk contains annotated records when summary-gbk is enabled (native true). It is written after the JSON. With --no-summary-gbk no new summary is written; an older reused-directory file can remain.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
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
                      "input": "summary_gbk"
                    },
                    "value": "no-summary-gbk"
                  }
                }
              ]
            }
          },
          {
            "key": "regions",
            "label": "Region GenBank files",
            "doc": "<output-dir>/<record-id>.regionNNN.gbk: one file per predicted region when region-gbks is enabled (native true). Record IDs can be sanitized/renamed; use original_id and coordinates in the raw result. Existing three-character region-suffix files are removed before output, even if disabled. No regions means zero new files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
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
                      "input": "region_gbks"
                    },
                    "value": "no-region-gbks"
                  }
                }
              ]
            }
          },
          {
            "key": "html",
            "label": "Browsable HTML and assets",
            "doc": "<output-dir>/index.html with regions.js and css/js/images companion content when HTML is enabled. Retain the whole directory. Existing asset subdirectories are replaced. If local compatible antismash.js is unavailable the page references the remote AS-JS 0.16 URL; offline single-file portability is not guaranteed. HTML is a view of predictions, not an independent result count or experimental validation.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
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
                        "op": "eq",
                        "ref": {
                          "input": "minimal"
                        },
                        "value": "minimal"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "html_enabled"
                      },
                      "value": "enable-html"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "zip",
            "label": "Result ZIP",
            "doc": "<output-dir>/<basename>.zip when zip-output is enabled (native true). The writer deletes an old same-name ZIP even with --no-zip-output, then optionally archives the directory at that stage. Later profiling files are excluded. Retained unrelated files may be included; inspect archive membership before sharing.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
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
                      "input": "zip_output"
                    },
                    "value": "no-zip-output"
                  }
                }
              ]
            }
          },
          {
            "key": "module-files",
            "label": "Optional module artifacts",
            "doc": "Depending on enabled modules and hits, outputs may include clusterblast/knownclusterblast/subclusterblast tables, smcogs tree images and CASSIS intermediate/promoter/motif files. Membership is data-dependent; consult corresponding modules in the raw JSON and actual directory. This is not an exhaustive machine collector.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
                        },
                        "value": true
                      }
                    ]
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "write_config_file"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "write_config_file"
                        },
                        "value": ""
                      }
                    ]
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "list_plugins"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "check_prereqs_only"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "profile",
            "label": "Profiling files",
            "doc": "<output-dir>/profiling_results (text) and profiling_results.bin are written after the ZIP. They measure implementation runtime, not prediction quality; a failed file write can emit limited text to stdout or abort.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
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
                        "op": "any",
                        "args": [
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help_showall"
                            },
                            "value": true
                          }
                        ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "write_config_file"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "write_config_file"
                            },
                            "value": ""
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "list_plugins"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "check_prereqs_only"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "profile"
                  },
                  "value": "profiling"
                }
              ]
            }
          },
          {
            "key": "log",
            "label": "Appended run log",
            "doc": "When run_antismash is reached, logfile is appended and missing parents are created. Keep stderr/exit status too; help/version/config-export do not enter this logging context.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "pathFrom": {
              "input": "logfile"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
                        },
                        "value": true
                      }
                    ]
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "write_config_file"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "write_config_file"
                        },
                        "value": ""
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
                        "input": "logfile"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "logfile"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "config",
            "label": "Configuration template",
            "doc": "The selected write-config-file path is overwritten before analysis. Review and repair the result before reuse: BooleanOptionalAction true values can add an unwanted positional True, false overrides can be lost, and whitespace strings split. It is a template, not a verified replay record.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "pathFrom": {
              "input": "write_config_file"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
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
                        "input": "write_config_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "write_config_file"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "prepared-data",
            "label": "Prepared resource derivatives",
            "doc": "--check-prereqs/--prepare-data checks all modules and may create HMM indices or other prepared assets in database/module directories. This is not read-only and does not perform the full downloader operation; failures may leave partial preparation.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/__main__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/main.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/args.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md"
            ],
            "pathFrom": {
              "input": "database_dir"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "help_showall"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "check_prereqs_only"
                  },
                  "value": true
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "list_plugins"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "write_config_file"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "write_config_file"
                        },
                        "value": ""
                      }
                    ]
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
          "basis": "Common tasks have complete illustrative inputs. Runtime content, external configuration, resources and filesystem conditions remain explicit human checks."
        }
      }
    },
    {
      "id": "#download-databases",
      "class": "CommandLineTool",
      "label": "Prepare antiSMASH resource databases",
      "doc": "Choose help to inspect this helper or download to deliberately prepare a persistent writable database root. The fixed helper loads antiSMASH configuration before parsing its own help. It has only help and --database-dir; it has no version, dry-run, member selector, exact-version selector, resume or force flag. Use the explicit executable after taf-antismash: antismash for prediction or download-antismash-databases for resource preparation. Wrapper --help/--version describe the TAFFISH package. A bare filename in command mode is not an unambiguous default-tool call. Paths are backend-visible strings with no CWL file staging. Prefix leading-dash paths with ./ or use absolute paths. The fixed Core word encoder preserves ordinary spaces/apostrophes but rejects unsupported shell transport text and NUL/CR/LF; it does not fix downstream tool quoting. CWL captures stdout in reserved report.txt; choose distinct explicit outputs and preserve original inputs. Result cards do not automatically collect files. This package pins the official standalone image for linux/amd64; Docker/Podman on ARM use emulation. Packaging documents include databases at /local/databases, but the actual image layers and complete scientific runtime were not inspected or run in this catalog task. Evidence here is fixed-source review, isolated parser/function probes, static validation and binding checks as recorded externally; it is not container, GUI or scientific acceptance. Resource checks can also prepare assets beside installed modules; a writable external database root alone does not guarantee preparation succeeds. Shared read-only use needs both the software tree and data already prepared. Resource and dependency licenses are separate from the AGPL-3.0-or-later software license. No installation or download is performed by viewing this description.",
      "baseCommand": [
        "taf-antismash",
        "download-antismash-databases"
      ],
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read downloader help",
          "doc": "Purpose: Print the helper usage without downloading databases.\nValue: Switch --help (alias -h), with no value.\nIf omitted: Proceed with download/preparation when invoked without help.\nConditions: AntiSMASH configuration is loaded before this helper parser, so an invalid config can prevent help. No separate --version is supported.\nExample: Enable --help alone.",
          "inputBinding": {
            "position": 10,
            "prefix": "--help"
          },
          "taffish:inputRole": "value",
          "taffish:cli": {
            "long": "--help",
            "short": "-h",
            "origin": "local"
          }
        },
        {
          "id": "database_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Writable persistent database root",
          "doc": "Purpose: Select the external resource download root, followed by module-data preparation.\nValue: Writable backend-visible directory; use a dedicated persistent path.\nIf omitted: Use the configured antiSMASH database_dir; package documentation says /local/databases, which can be ephemeral inside a container.\nConditions: Requires network, enough space for compressed/extracted/indexed files, suitable dependencies and write access. Final preparation can also write installed module directories (for example HTML CSS and bundled HMM indices), so a writable database root alone is insufficient. The helper checks free space in the working directory, which need not be the destination filesystem. Use a personal writable root or administrator-prepared shared root with deliberate ownership; ordinary users need already prepared software/data for read-only reuse. License/access terms apply separately to each dataset. Downloads/indexing are not atomic and may overwrite or leave partial members.\nExample: resources/antismash, later selected by the main entry as --databases resources/antismash.",
          "inputBinding": {
            "position": 20,
            "prefix": "--database-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:inputRole": "directory-path",
          "taffish:cli": {
            "long": "--database-dir",
            "origin": "local"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "Query/progress/error text captured by CWL. report.txt is reserved; named analysis outputs live elsewhere.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "The described usages take named files or no data, with stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version/plugin text, preparation messages and some option errors; not the primary prediction dataset."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Logging, warnings and errors. Retain exit status and any requested logfile."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All public parser actions are modeled. Configuration expansion, sequence contents, path identity, dependency/data integrity and every advanced combination are not machine-validated. CWL long is narrower than Python integer."
        ],
        "missingOutputs": [
          "Only stdout is collected by CWL. Directory members, temporary files, data preparation and partial outputs are described without automated collection."
        ],
        "basis": "Fixed App e38892ebf748a9196f45415c012e70c772e4c5a2, upstream 8ce7163dd3c2a64b654a3eca294db07289a93a4a; see the versioned catalog log for checks and evidence limits."
      },
      "taffish:verification": [],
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
                "input": "database_dir"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-root",
            "severity": "error",
            "doc": "An explicitly selected resource root must be nonempty.",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/download_databases.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/__init__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/common/html_renderer.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/README.md"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "database_dir"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "database_dir"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read resource-helper help",
            "doc": "No data input. Set help alone; config loading still precedes its parser. The query performs no downloads.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "database_dir"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/download_databases.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/__init__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/common/html_renderer.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/README.md"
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
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Set help alone; config loading still precedes its parser. The query performs no downloads. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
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
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/download_databases.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/__init__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/common/html_renderer.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/README.md"
            ]
          },
          {
            "key": "download",
            "label": "Download and prepare a persistent root",
            "doc": "No sequence input. Explicitly choose a persistent writable root and provision network access, dependency executables, dataset permissions and space on both working/destination filesystems. The operation processes all fixed resource families, then prepares module data; partial failure is not rolled back. This is a documented usage only, not an action executed during catalog validation.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "Use the named illustrative resources; no stdin stream is consumed."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "database_dir"
              }
            ],
            "common": [],
            "suggestions": [],
            "rules": [
              {
                "key": "select-download",
                "severity": "error",
                "doc": "Selected usage requirements, distinct from optional settings and native defaults.",
                "evidence": [
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/download_databases.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/__init__.py",
                  "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/common/html_renderer.py",
                  "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/README.md"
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
                            "input": "database_dir"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "database_dir"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              }
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "No sequence input. Explicitly choose a persistent writable root and provision network access, dependency executables, dataset permissions and space on both working/destination filesystems. The operation processes all fixed resource families, then prepares module data; partial failure is not rolled back. This is a documented usage only, not an action executed during catalog validation. Provision these resources first; paths are illustrations, not files supplied with the App or form defaults.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "database_dir"
                    },
                    "value": "resources/antismash"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "resources"
            ],
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/download_databases.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/__init__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/common/html_renderer.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/README.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Query and progress text",
            "doc": "Read stdout with exit status and stderr. CWL captures this stream in report.txt; it is not the prediction JSON or HTML.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/download_databases.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/__init__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/common/html_renderer.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/README.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and status",
            "doc": "Warnings, option errors, skipped-record reasons and dependency failures can accompany partial files. Exit zero is not scientific validation.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/download_databases.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/__init__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/common/html_renderer.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/README.md"
            ]
          },
          {
            "key": "resources",
            "label": "Downloaded and prepared resource tree",
            "doc": "Writes AS-JS, Pfam 35.0, MITE 1.3, Resfam, TIGRFam, ClusterBlast/KnownClusterBlast 4.0, ClusterCompare MIBiG 4.0, CompariPPson asdb/mibig 4.0, Stachelhaus 1.1, NRPS SVM 2.0 and transATor 2023.02.23, then prepares module data. Most archives use fixed source checksums and skip matching members; AS-JS always downloads the current compatible 0.16 JS without a fixed patch checksum. Final module preparation can also write installed software directories (HTML CSS and bundled HMM indices); --database-dir does not relocate those. There is no all-members offline mode or transactional rollback. A partial failure may retain downloads/extractions or prepared files. Validate actual member versions/checksums and required indices, then run main check-prereqs; a root directory alone is not readiness. This operation does not update the antiSMASH software or create a prediction report.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/download_databases.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/config/__init__.py",
              "https://github.com/antismash/antismash/blob/8ce7163dd3c2a64b654a3eca294db07289a93a4a/antismash/common/html_renderer.py",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/README.md"
            ],
            "pathFrom": {
              "input": "database_dir"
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
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Common tasks have complete illustrative inputs. Runtime content, external configuration, resources and filesystem conditions remain explicit human checks."
        }
      }
    },
    {
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the package help",
      "doc": "Invoke taf-antismash --help with an empty CWL job. Read the help text shipped with antismash 8.0.4-r2 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-antismash",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the help text shipped with antismash 8.0.4-r2 in capture.stdout.",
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
          "doc": "Read the help text shipped with antismash 8.0.4-r2 in capture.stdout."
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
          "evidence": "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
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
            "doc": "Invoke taf-antismash --help with an empty CWL job. Read the help text shipped with antismash 8.0.4-r2 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the help text shipped with antismash 8.0.4-r2 in capture.stdout.",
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
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the help text shipped with antismash 8.0.4-r2 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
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
      "doc": "Invoke taf-antismash --version with an empty CWL job. Read the TAFFISH package identity for 8.0.4-r2 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-antismash",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package identity for 8.0.4-r2 in capture.stdout.",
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
          "doc": "Read the TAFFISH package identity for 8.0.4-r2 in capture.stdout."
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
          "evidence": "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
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
            "doc": "Invoke taf-antismash --version with an empty CWL job. Read the TAFFISH package identity for 8.0.4-r2 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the TAFFISH package identity for 8.0.4-r2 in capture.stdout.",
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
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package identity for 8.0.4-r2 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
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
      "doc": "Invoke taf-antismash --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
      "baseCommand": [
        "taf-antismash",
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
          "evidence": "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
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
            "doc": "Invoke taf-antismash --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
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
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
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
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/docs/help.md",
              "https://github.com/taffish/antismash/blob/e38892ebf748a9196f45415c012e70c772e4c5a2/target/taf-antismash-v8.0.4-r2"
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
