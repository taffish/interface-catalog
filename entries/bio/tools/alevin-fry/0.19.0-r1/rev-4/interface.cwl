{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "repository": "https://github.com/taffish/alevin-fry",
    "name": "alevin-fry",
    "version": "0.19.0-r1",
    "command": "taf-alevin-fry"
  },
  "taffish:revision": 4,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged alevin-fry 0.19.0-r1 release supplies the public alevin-fry root, RNA and ATAC routes, and the package-owned helper routes available in this release. This descriptor contains 22 processes. Each process records its parameter, usage and result coverage. Hidden provisional ATAC collate/deduplicate are callable but intentionally omitted. Help routes and aliases do not add operations. Public option coverage and chosen hidden options are inventoried separately; advanced content/runtime checks remain partial.",
  "$graph": [
    {
      "class": "CommandLineTool",
      "id": "#main",
      "label": "alevin-fry commands",
      "doc": "Select generate-permit-list then collate, followed by quant for gene references or quant-probe for probe references; infer reads gene equivalence counts, convert reads BAM and view inspects RAD. Supported ATAC operations have their own navigation. The packaged allowlist and gene-map helpers prepare local resources. Root help is not an analysis task. Use the explicit executable token after taf-alevin-fry. The wrapper reconstructs shell command text; fixed profile encoders preserve spaces/apostrophes but reject control characters and unsupported shell transport text. Prefix leading-dash paths with ./ or use absolute paths. Examples need actual backend-visible resources and new writable output locations; no mapper, reference or biological data is bundled. Check exit status and raw files; failed runs can leave partial files. CWL validation does not execute form rules, and result cards are not automatic collectors. Native Mac synthetic checks, source checks and wrapper/compile checks are separate from packaged Linux/container, GUI and scientific validation. Use #upstream-version to read the upstream version.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
      },
      "taffish:verification": [],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#generate-permit-list",
            "#collate",
            "#quant",
            "#infer",
            "#convert",
            "#view",
            "#atac",
            "#allowlist",
            "#quant-probe",
            "#gene-map"
          ]
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Command options",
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
            "label": "Read command help",
            "doc": "No data input. Enable --help; the option table shows upstream subcommands; the separate packaged allowlist helper has its own navigation target and help. Choose one according to its input preparation and result description.",
            "level": "basic",
            "kind": "navigation",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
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
                "doc": "No data input. Enable --help; the option table shows upstream subcommands; the separate packaged allowlist helper has its own navigation target and help. Choose one according to its input preparation and result description. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#generate-permit-list",
      "label": "Generate RNA cell permit lists",
      "doc": "Choose one of five cell-filter methods; sample-barcode handling is an additional dimension for correctly prepared multi-barcode RAD. GPL compiles a versioned correction_plan.bin; preserve it with the matching outputs. A warning about zero corrected barcodes does not mean zero retained exact cells: read correction_stats and permit frequencies.\n\nPackaging 0.19.0-r1 runs upstream alevin-fry 0.19.0. Use the explicit alevin-fry token after taf-alevin-fry so --help/--version reach the upstream program, not the wrapper controls. The wrapper reconstructs shell command text; the fixed profile encoders preserve spaces and apostrophes but reject NUL, CR, LF, unpaired surrogates, semicolon, ampersand, pipe, angle brackets, backticks and dollar-open-parenthesis. Use ./ or an absolute path for leading-dash filenames. Examples are illustrative local resources, not bundled inputs or defaults. Input contents, companion files, writable destinations and available memory need runtime checks. Use fresh output locations: files may be replaced and failures can leave partial output. No mapper, genome/transcript reference or barcode database is bundled. Source review and limited native macOS arm64 synthetic checks do not establish packaged Linux/container, GUI or scientific validity. CWL validation does not execute TAFFISH form rules; result cards are not automatic file collectors. In multi-sample knee mode a sample with fewer than three distinct observed cell barcodes is skipped; inspect sample_info.json and actual permit files instead of assuming every input sample has cells.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "generate-permit-list"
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
          "id": "input",
          "type": [
            "null",
            "Directory"
          ],
          "label": "Mapping output directory",
          "doc": "Purpose: Read the uncollated map.rad from a mapping output directory.\nValue: Existing directory containing compatible RNA map.rad.\nIf omitted: Required for permit-list generation.\nConditions: Use mapping output from a compatible producer or convert. Multi-barcode input must actually contain sample and cell barcode tags; setting a sample list does not add tags.\nExample: fixtures/map",
          "inputBinding": {
            "prefix": "--input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--input",
            "origin": "local",
            "short": "-i"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "expected_ori",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fw",
                "rc",
                "both",
                "either"
              ]
            }
          ],
          "label": "Alignment orientation",
          "doc": "Purpose: Choose which mapping orientations contribute to cell selection.\nValue: fw retains forward alignments; rc retains reverse alignments; both and either retain either orientation.\nIf omitted: Required; there is no inferred orientation default.\nConditions: Choose from the library/mapping protocol, not from these demonstration values.\nExample: fw",
          "inputBinding": {
            "prefix": "--expected-ori"
          },
          "taffish:cli": {
            "long": "--expected-ori",
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "output_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Output directory",
          "doc": "Purpose: Choose where this operation writes its result family.\nValue: Writable directory path; created when needed.\nIf omitted: Required for data processing; help/version need no output directory.\nConditions: Use a fresh location, separate from inputs. Existing result files can be replaced; failure can leave partial files.\nExample: work/result",
          "inputBinding": {
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--output-dir",
            "origin": "local",
            "short": "-o"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "threads",
          "type": [
            "null",
            "long"
          ],
          "label": "Processing threads",
          "doc": "Purpose: Set the operation worker/decompression budget.\nValue: Unsigned 32-bit integer, measured in threads. Requests 0 and 1 are accepted and raised to 2.\nIf omitted: The native program uses max(2, min(8, available parallelism)); failure to detect parallelism falls back to 2. No CWL default is injected.\nConditions: A request below 2 emits a warning and runs with 2. Available parallelism can reflect affinity or container quotas; the help value is machine dependent. Multi-sample cell-correction concurrency is additionally capped by sample count and the --memory-limit histogram estimate; a larger thread value does not guarantee that many simultaneous samples.\nExample: 2; this is an example, not a capacity recommendation.",
          "inputBinding": {
            "prefix": "--threads"
          },
          "taffish:cli": {
            "long": "--threads",
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "knee_distance",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Automatic knee cutoff",
          "doc": "Purpose: Estimate the retained-cell cutoff from the barcode read-frequency curve.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Choose another filter method.\nConditions: Exactly one filter method is required. Needs a meaningful populated frequency distribution; tiny or degenerate inputs may fail or give an unhelpful cutoff.\nExample: Enable --knee-distance for this usage.",
          "inputBinding": {
            "prefix": "--knee-distance"
          },
          "taffish:cli": {
            "long": "--knee-distance",
            "origin": "local",
            "short": "-k"
          }
        },
        {
          "id": "expect_cells",
          "type": [
            "null",
            "long"
          ],
          "label": "Expected cell count",
          "doc": "Purpose: Use an expected cell count to choose a robust read-frequency cutoff.\nValue: Nonnegative native usize, modeled as CWL signed long; 100 is the illustrative expected count, not a forced output size.\nIf omitted: Choose another filter method.\nConditions: Exactly one filter method. Ordinary and multi-barcode RNA share the same selection function: sort read frequencies, clamp the zero-based rounded(0.99*expected) rank to the last observed rank, then use max(1, rounded(selected_frequency/10)). Zero uses rank 0; an empty histogram returns no targets. There is no division by expected. Results depend on the observed distribution, not a promised cell count.\nExample: 100 in expected-count; native 0 is also accepted, with the rank-0 behavior described above.",
          "inputBinding": {
            "prefix": "--expect-cells"
          },
          "taffish:cli": {
            "long": "--expect-cells",
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "force_cells",
          "type": [
            "null",
            "long"
          ],
          "label": "Top-frequency cell count",
          "doc": "Purpose: Select retained targets using a requested top-frequency cell count.\nValue: Nonnegative native usize, modeled as CWL signed long. A positive count selects a frequency rank; 0 selects no retained targets in this version.\nIf omitted: Choose another filter method.\nConditions: Exactly one filter method. Requests beyond the observed number are clamped; ties can retain more cells. The force-count usage requires >=1 to seek a nonempty result, not because native zero is invalid. Empty distributions and RAD contents still need checks.\nExample: 1 in force-count; 0 is a valid native request for an empty selection.",
          "inputBinding": {
            "prefix": "--force-cells"
          },
          "taffish:cli": {
            "long": "--force-cells",
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "valid_bc",
          "type": [
            "null",
            "File"
          ],
          "label": "Filtered true-cell barcode list",
          "doc": "Purpose: Use an already filtered set of true-cell barcode targets.\nValue: Readable barcode text file, one cell barcode of 1 through 32 bases per line, matching the RAD cell-barcode length and orientation.\nIf omitted: Choose another filter method.\nConditions: Mutually exclusive with the other four methods. A complete technology whitelist belongs in --unfiltered-pl. This version applies the explicit list in both ordinary and multi-barcode processing. Only retained targets with observed or corrected support appear in final frequencies.\nExample: fixtures/filtered-cells.txt in filtered-list.",
          "inputBinding": {
            "prefix": "--valid-bc",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--valid-bc",
            "origin": "local",
            "short": "-b"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "unfiltered_pl",
          "type": [
            "null",
            "File"
          ],
          "label": "Technology barcode whitelist",
          "doc": "Purpose: Select possible cell barcodes by exact read support, then compile correction decisions under the chosen cell policy.\nValue: Readable unfiltered barcode list, one equal-length DNA cell barcode of 1 through 32 bases per line, matched to the producer.\nIf omitted: Choose another filter method.\nConditions: Exactly one filter method. --min-reads must be at least 1 and counts reads, not UMIs. Retained targets are selected from exact support before unique/frequency correction. A separately prepared helper member is supplied explicitly as ROOT/ID/allowlist.txt; there is no automatic lookup. The helper accepts uniform A/C/G/T/N lists up to 128 bases and does not validate this processing mode or assay compatibility; check the actual GPL barcode constraints separately.\nExample: fixtures/technology-barcodes.txt in technology-list.",
          "inputBinding": {
            "prefix": "--unfiltered-pl",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--unfiltered-pl",
            "origin": "local",
            "short": "-u"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "min_reads",
          "type": [
            "null",
            "long"
          ],
          "label": "Minimum exact read support",
          "doc": "Purpose: Retain whitelist barcodes with at least this many exact mapped-read observations.\nValue: Read-count threshold; at least 1 with --unfiltered-pl.\nIf omitted: Use 10.\nConditions: Only applied with --unfiltered-pl; other filter methods ignore it. A low demonstration threshold is not an assay recommendation.\nExample: 1",
          "inputBinding": {
            "prefix": "--min-reads"
          },
          "taffish:cli": {
            "long": "--min-reads",
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "sample_bc_list",
          "type": [
            "null",
            "File"
          ],
          "label": "Sample barcode mapping",
          "doc": "Purpose: Provide sample-level observed and canonical identities for multi-barcode RNA processing.\nValue: Text: barcode; barcode<TAB>name; or observed_barcode<TAB>canonical_barcode<TAB>name per line. Blank and # comment lines are skipped.\nIf omitted: Ordinary RNA needs no list; actual multi-barcode records require their matching sample list.\nConditions: Use consistent 1-to-32-base observed/canonical DNA strings matched to RAD. Conflicting mappings or conflicting names for the same canonical sample are rejected. Distinct canonical samples may still reuse a name and collide: choose unique simple names without path separators, traversal components, tabs, newlines or colons; names enter sample_<name>/ paths and row labels. This file does not turn ordinary RAD into multi-barcode data.\nExample: fixtures/sample-barcodes.tsv containing AAAAAAAA<TAB>sample_A and CCCCCCCC<TAB>sample_B.",
          "inputBinding": {
            "prefix": "--sample-bc-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--sample-bc-list",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "sample_names",
          "type": [
            "null",
            "File"
          ],
          "label": "Sample-name override mapping",
          "doc": "Purpose: Override loaded sample names using known sample barcodes.\nValue: Existing TSV barcode<TAB>name; ignore blank and # comment lines and trim names.\nIf omitted: Use names in --sample-bc-list, or barcode text.\nConditions: Requires --sample-bc-list. Barcodes must match its length and orientation; names for canonical/rotated barcodes of one sample must agree. Final names must be unique. Native creates sample_<name>/ and sample-prefixed row labels without a general path-safe-character guard; choose simple unique names such as sampleA with no slash, backslash or path traversal and inspect sample_info.json. Native multi-barcode execution is not claimed.\nExample: fixtures/sample-names.tsv, for example AAAAAAAA<TAB>sampleA followed by LF, where that barcode exists in the sample list.",
          "inputBinding": {
            "prefix": "--sample-names",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--sample-names",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "sample_bc_ori",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "forward",
                "reverse"
              ]
            }
          ],
          "label": "Sample barcode list orientation",
          "doc": "Purpose: Control whether sample whitelist DNA strings are reverse-complemented before lookup.\nValue: forward means whitelist strings already match reads; reverse reverse-complements observed and canonical strings before packing.\nIf omitted: Use forward.\nConditions: Explicit supply requires --sample-bc-list. This controls sample barcodes, not --expected-ori alignment filtering or cell-barcode orientation.\nExample: forward",
          "inputBinding": {
            "prefix": "--sample-bc-ori"
          },
          "taffish:cli": {
            "long": "--sample-bc-ori",
            "origin": "local"
          }
        },
        {
          "id": "cell_bc_correction",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "unique",
                "frequency"
              ]
            }
          ],
          "label": "Cell-barcode correction policy",
          "doc": "Purpose: Resolve non-exact observed cell barcodes against retained canonical targets after the selected cell filtering step.\nValue: unique accepts only one distinct canonical target; frequency scores targets using frozen exact source counts plus a pseudocount of one per source. Exact permitted sources always win.\nIf omitted: Use unique.\nConditions: frequency requires its best target to meet --cell-bc-confidence; equal scores are resolved by packed target order. This is a read-count heuristic, not an error probability calibrated from base qualities. GPL freezes decisions for later processing in correction_plan.bin.\nExample: frequency; see the frequency-policy supplementary example.",
          "inputBinding": {
            "prefix": "--cell-bc-correction"
          },
          "taffish:cli": {
            "long": "--cell-bc-correction",
            "origin": "local"
          }
        },
        {
          "id": "cell_bc_neighborhood",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "hamming-1",
                "substitution-or-shift-1",
                "edit-1"
              ]
            }
          ],
          "label": "Cell-barcode neighborhood",
          "doc": "Purpose: Choose which nearby retained cell barcodes are considered for correction.\nValue: hamming-1 means one substitution; substitution-or-shift-1 adds fixed-length one-base shifts that drop a base at one end and admit one at the other. edit-1 is an alias for substitution-or-shift-1, not general Levenshtein distance.\nIf omitted: Resolve to hamming-1 for unfiltered ordinary RNA and all multi-barcode RNA; substitution-or-shift-1 for the other ordinary RNA filtering methods.\nConditions: Corrected and observed cell barcodes must have the same supported length of 1 through 32 bases and match the producer orientation; this is separate from sample-barcode length. Shift-aware frequency correction warns that it is an abundance heuristic. Choosing this policy does not change the alignment-orientation filter.\nExample: hamming-1 in the frequency-policy supplementary example.",
          "inputBinding": {
            "prefix": "--cell-bc-neighborhood"
          },
          "taffish:cli": {
            "long": "--cell-bc-neighborhood",
            "origin": "local"
          }
        },
        {
          "id": "cell_bc_confidence",
          "type": [
            "null",
            "string"
          ],
          "label": "Cell-correction confidence threshold",
          "doc": "Purpose: Set the minimum winning frequency weight fraction for cell-barcode frequency correction.\nValue: Text representing a number from 0 through 1: decimal with a leading integer part and at most 18 fractional digits, or an exact unsigned numerator/denominator fraction with nonzero denominator. Native integers are u64; no exponent notation. Keep this as text to preserve exact fractions.\nIf omitted: Use 0.975 (39/40).\nConditions: Effective only with cell-bc-correction=frequency; unique still parses the value but does not use the threshold. Native parsing checks numeric range, precision and fraction validity; the form checks only nonempty text. Threshold acceptance is inclusive.\nExample: \"4/5\" for the RNA frequency-policy example.",
          "inputBinding": {
            "prefix": "--cell-bc-confidence",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--cell-bc-confidence",
            "origin": "local"
          }
        },
        {
          "id": "sample_bc_correction",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "exact",
                "unique",
                "frequency"
              ]
            }
          ],
          "label": "Sample-barcode correction policy",
          "doc": "Purpose: Route sample/probe barcodes to canonical samples before per-sample cell filtering.\nValue: exact uses listed observed-to-canonical mappings only; unique also accepts a neighborhood with one canonical target; frequency resolves competing targets from frozen exact source counts plus one per source and --sample-bc-confidence.\nIf omitted: Use exact.\nConditions: Explicit supply requires --sample-bc-list and meaningful multi-barcode RAD. Construction aliases for one canonical sample count as one target. Cell correction is a separate policy. The hidden deprecated --sample-correction-mode conflicts with this option and is not modeled.\nExample: frequency in multiple-samples / sample-frequency; the minimal example uses exact.",
          "inputBinding": {
            "prefix": "--sample-bc-correction"
          },
          "taffish:cli": {
            "long": "--sample-bc-correction",
            "origin": "local"
          }
        },
        {
          "id": "sample_bc_neighborhood",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "hamming-1",
                "substitution-or-shift-1",
                "edit-1"
              ]
            }
          ],
          "label": "Sample-barcode neighborhood",
          "doc": "Purpose: Choose nearby sample/probe barcode sources for non-exact sample correction.\nValue: hamming-1 is one substitution; substitution-or-shift-1 includes a fixed-length one-base shift; edit-1 is a compatibility alias for the latter, not arbitrary Levenshtein distance.\nIf omitted: Use hamming-1.\nConditions: Explicit supply requires --sample-bc-list. It affects unique/frequency, not exact. Match a consistent 1-to-32-base sample barcode length to the RAD; it is not hardcoded to 8. The hidden legacy 1-edit mode resolves to unique plus substitution-or-shift-1.\nExample: hamming-1 in multiple-samples / sample-frequency.",
          "inputBinding": {
            "prefix": "--sample-bc-neighborhood"
          },
          "taffish:cli": {
            "long": "--sample-bc-neighborhood",
            "origin": "local"
          }
        },
        {
          "id": "sample_bc_confidence",
          "type": [
            "null",
            "string"
          ],
          "label": "Sample-correction confidence threshold",
          "doc": "Purpose: Set the minimum frequency weight fraction accepted for ambiguous sample-barcode correction.\nValue: Text from 0 through 1: decimal with a leading integer part and at most 18 fractional digits, or unsigned u64 numerator/denominator with nonzero denominator. No exponent notation; fractions preserve exact rational comparison.\nIf omitted: Use 0.975 (39/40).\nConditions: Explicit supply requires --sample-bc-list. Only frequency uses the threshold; exact/unique still parse it. A structurally unique target is routed immediately; ambiguous observations are deferred until exact priors are frozen. Full value grammar and numerical bounds are checked by native parsing.\nExample: \"39/40\" in multiple-samples / sample-frequency.",
          "inputBinding": {
            "prefix": "--sample-bc-confidence",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--sample-bc-confidence",
            "origin": "local"
          }
        },
        {
          "id": "memory_limit",
          "type": [
            "null",
            "string"
          ],
          "label": "Multi-sample correction memory budget",
          "doc": "Purpose: Budget deferred sample-frequency buffers and cap concurrent per-sample cell-correction work in multi-barcode permit generation.\nValue: Positive size text, for example 512MiB or 1.5 GiB. B or no suffix means bytes; K/KB, M/MB, G/GB, T/TB use decimal units; Ki/KiB, Mi/MiB, Gi/GiB, Ti/TiB use binary units, case-insensitively. Native parses a positive finite f64 and rounds bytes within u64 range.\nIf omitted: Use 512MiB.\nConditions: Active multi-sample budgeting floors values below 256MiB to 256MiB with a warning. Deferred spooling is specific to sample frequency, but the concurrency cap applies to multi-sample cell correction for all sample policies, including exact and unique. The cap estimates the largest sample histogram and respects sample count and --threads; it is a heuristic, not a hard limit on total RAM. Ordinary single-RNA GPL does not use these multi-sample budgets and may record a raw small value without a floor warning. Full size parsing remains native.\nExample: \"512MiB\" in multiple-samples / sample-frequency.",
          "inputBinding": {
            "prefix": "--memory-limit",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--memory-limit",
            "origin": "local"
          }
        },
        {
          "id": "tmp_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Temporary correction spool directory",
          "doc": "Purpose: Choose where deferred sample-frequency observations are temporarily stored.\nValue: Writable directory path for Snappy-compressed correction spool files, not an input dataset and not the final permit output.\nIf omitted: Use --output-dir.\nConditions: Used only for deferred multi-barcode sample-frequency buffers; exact/unique create no correction spools. The implementation creates directories when needed and removes owned spool files on normal completion/drop. Aborts or external termination can leave files; this release is compiled with panic=abort. Keep sufficient disk space and a private working directory.\nExample: work/correction-spool in multiple-samples / sample-frequency.",
          "inputBinding": {
            "prefix": "--tmp-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--tmp-dir",
            "origin": "local"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Hidden deprecated --sample-correction-mode is not modeled: exact is retained, while 1-edit resolves to unique plus substitution-or-shift-1 and conflicts with --sample-bc-correction. Confidence fractions and size strings are native-validated; the form does not parse their full grammar/range.",
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ],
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
                    "input": "expected_ori"
                  }
                },
                {
                  "op": "all",
                  "args": [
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
            "key": "one-filter",
            "severity": "error",
            "doc": "Select exactly one cell filter method. A false knee switch does not select it.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ],
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "knee_distance"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expect_cells"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "force_cells"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "valid_bc"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "unfiltered_pl"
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
                        "input": "expect_cells"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "knee_distance"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "force_cells"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "valid_bc"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "unfiltered_pl"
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
                        "input": "force_cells"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "knee_distance"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expect_cells"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "valid_bc"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "unfiltered_pl"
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
                        "input": "valid_bc"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "knee_distance"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expect_cells"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "force_cells"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "unfiltered_pl"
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
                        "input": "unfiltered_pl"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "knee_distance"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "expect_cells"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "force_cells"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "valid_bc"
                        }
                      }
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
            "key": "unfiltered-minimum",
            "severity": "error",
            "doc": "When supplied with an external unfiltered list, minimum reads must be at least 1.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_reads"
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
                    "input": "unfiltered_pl"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "min_reads"
                  }
                }
              ]
            }
          },
          {
            "key": "sample_names-needs-samples",
            "severity": "error",
            "doc": "Explicit sample_names requires a sample barcode list.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sample_bc_list"
              }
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
                    "input": "sample_names"
                  }
                }
              ]
            }
          },
          {
            "key": "sample_bc_ori-needs-samples",
            "severity": "error",
            "doc": "Explicit sample_bc_ori requires a sample barcode list.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sample_bc_list"
              }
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
                    "input": "sample_bc_ori"
                  }
                }
              ]
            }
          },
          {
            "key": "threads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 4294967295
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
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "expect_cells-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "expect_cells"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "expect_cells"
                  },
                  "value": 9223372036854775807
                }
              ]
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "expect_cells"
              }
            }
          },
          {
            "key": "force_cells-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "force_cells"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "force_cells"
                  },
                  "value": 9223372036854775807
                }
              ]
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "force_cells"
              }
            }
          },
          {
            "key": "min_reads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "min_reads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "min_reads"
                  },
                  "value": 9223372036854775807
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
                    "input": "min_reads"
                  }
                }
              ]
            }
          },
          {
            "key": "cell-confidence-nonempty",
            "severity": "error",
            "doc": "An explicitly supplied confidence must contain a native decimal or fraction; full parsing remains native.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "cell_bc_confidence"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "cell_bc_confidence"
              }
            }
          },
          {
            "key": "sample_bc_correction-needs-samples",
            "severity": "error",
            "doc": "An explicitly supplied sample correction option requires the matching sample barcode list.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sample_bc_list"
              }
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
                    "input": "sample_bc_correction"
                  }
                }
              ]
            }
          },
          {
            "key": "sample_bc_neighborhood-needs-samples",
            "severity": "error",
            "doc": "An explicitly supplied sample correction option requires the matching sample barcode list.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sample_bc_list"
              }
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
                    "input": "sample_bc_neighborhood"
                  }
                }
              ]
            }
          },
          {
            "key": "sample_bc_confidence-needs-samples",
            "severity": "error",
            "doc": "An explicitly supplied sample correction option requires the matching sample barcode list.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sample_bc_list"
              }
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
                    "input": "sample_bc_confidence"
                  }
                }
              ]
            }
          },
          {
            "key": "sample_bc_confidence-nonempty",
            "severity": "error",
            "doc": "Explicit size/confidence text cannot be empty; the native program validates its full grammar and bounds.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "sample_bc_confidence"
              },
              "value": ""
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
                    "input": "sample_bc_confidence"
                  }
                }
              ]
            }
          },
          {
            "key": "memory_limit-nonempty",
            "severity": "error",
            "doc": "Explicit size/confidence text cannot be empty; the native program validates its full grammar and bounds.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "memory_limit"
              },
              "value": ""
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
                    "input": "memory_limit"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "technology-list",
            "label": "Filter a technology whitelist",
            "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Use the full list of possible technology barcodes and optionally set a minimum exact read count. This differs from an already filtered true-cell list. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-technology-list",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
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
                      "op": "defined",
                      "ref": {
                        "input": "unfiltered_pl"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_bc_list"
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
                "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Use the full list of possible technology barcodes and optionally set a minimum exact read count. This differs from an already filtered true-cell list. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result. Values are illustrative resources and choices, not bundled data or defaults.",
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
                      "class": "Directory",
                      "location": "fixtures/map"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/permit-technology-list"
                  },
                  {
                    "ref": {
                      "input": "unfiltered_pl"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/technology-barcodes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "min_reads"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "frequency-policy",
                "doc": "Use an explicit Hamming neighborhood and an exact rational threshold to resolve competing cell targets using frozen exact counts. Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Use the full list of possible technology barcodes and optionally set a minimum exact read count. This differs from an already filtered true-cell list. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result. These explicit policy values are examples, not assay recommendations or defaults.",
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
                      "class": "Directory",
                      "location": "fixtures/map"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/permit-frequency"
                  },
                  {
                    "ref": {
                      "input": "unfiltered_pl"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/technology-barcodes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "min_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "cell_bc_correction"
                    },
                    "value": "frequency"
                  },
                  {
                    "ref": {
                      "input": "cell_bc_neighborhood"
                    },
                    "value": "hamming-1"
                  },
                  {
                    "ref": {
                      "input": "cell_bc_confidence"
                    },
                    "value": "4/5"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "permit"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ]
          },
          {
            "key": "filtered-list",
            "label": "Use known true-cell barcodes",
            "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Use an already filtered set of true-cell barcodes; no whitelist read-threshold selection is performed. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-filtered-list",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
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
                      "op": "defined",
                      "ref": {
                        "input": "valid_bc"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_bc_list"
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
                "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Use an already filtered set of true-cell barcodes; no whitelist read-threshold selection is performed. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result. Values are illustrative resources and choices, not bundled data or defaults.",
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
                      "class": "Directory",
                      "location": "fixtures/map"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/permit-filtered-list"
                  },
                  {
                    "ref": {
                      "input": "valid_bc"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/filtered-cells.txt"
                    }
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
            "results": [
              "stdout",
              "diagnostics",
              "permit"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ]
          },
          {
            "key": "force-count",
            "label": "Select a top-frequency cutoff",
            "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Choose a positive top-frequency count to guide a populated observed barcode distribution. Requests exceeding the observed number are clamped to the final observed rank. Ties can retain more cells. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-force-count",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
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
                      "op": "defined",
                      "ref": {
                        "input": "force_cells"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_bc_list"
                        }
                      }
                    }
                  ]
                }
              },
              {
                "key": "usage-force-positive",
                "severity": "error",
                "doc": "This usage seeks retained cells, so choose a positive count; native force-cells=0 validly selects none.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
                ],
                "assert": {
                  "op": "ge",
                  "ref": {
                    "input": "force_cells"
                  },
                  "value": 1
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Choose a positive top-frequency count to guide a populated observed barcode distribution. Requests exceeding the observed number are clamped to the final observed rank. Ties can retain more cells. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result. Values are illustrative resources and choices, not bundled data or defaults.",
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
                      "class": "Directory",
                      "location": "fixtures/map"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/permit-force-count"
                  },
                  {
                    "ref": {
                      "input": "force_cells"
                    },
                    "value": 1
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
            "results": [
              "stdout",
              "diagnostics",
              "permit"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ]
          },
          {
            "key": "expected-count",
            "label": "Estimate a cutoff around an expected count",
            "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Prepare a populated observed barcode distribution (this illustrative dataset has more than 100). The robust cutoff rank is clamped to the observed size. Supply an expected count; native 0 uses the top observed rank, and the result is not forced to the requested size. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-expected-count",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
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
                      "op": "defined",
                      "ref": {
                        "input": "expect_cells"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_bc_list"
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
                "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Prepare a populated observed barcode distribution (this illustrative dataset has more than 100). The robust cutoff rank is clamped to the observed size. Supply an expected count; native 0 uses the top observed rank, and the result is not forced to the requested size. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result. Values are illustrative resources and choices, not bundled data or defaults.",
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
                      "class": "Directory",
                      "location": "fixtures/map-many"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/permit-expected-count"
                  },
                  {
                    "ref": {
                      "input": "expect_cells"
                    },
                    "value": 100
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
            "results": [
              "stdout",
              "diagnostics",
              "permit"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ]
          },
          {
            "key": "knee",
            "label": "Estimate a cutoff automatically",
            "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Use a populated read-frequency distribution with a meaningful knee. This is not suitable evidence for tiny degenerate input distributions. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-knee",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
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
                        "input": "knee_distance"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_bc_list"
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
                "doc": "Prepare compatible single-barcode RNA map.rad in --input. Required: --input, --expected-ori, --output-dir and exactly one filter method. Use a populated read-frequency distribution with a meaningful knee. This is not suitable evidence for tiny degenerate input distributions. Read permit frequencies, correction maps and generate_permit_list.json under the chosen output directory. Filtering can return success with zero corrected barcodes; inspect counts before collate. Retain correction_plan.bin with this run. Inspect correction_stats.exact_reads, corrected_reads, ambiguous_reads and not_found_reads plus permit_freq.bin; a zero corrected count alone is not an empty-cell result. Values are illustrative resources and choices, not bundled data or defaults.",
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
                      "class": "Directory",
                      "location": "fixtures/map-many"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/permit-knee"
                  },
                  {
                    "ref": {
                      "input": "knee_distance"
                    },
                    "value": true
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
            "results": [
              "stdout",
              "diagnostics",
              "permit"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ]
          },
          {
            "key": "multiple-samples",
            "label": "Separate sample and cell barcodes",
            "doc": "Prepare actual multi-barcode RNA map.rad, a protocol-matched unfiltered cell barcode list (1–32 bases), and a consistent sample list (1–32 bases; this example uses 8). Supply --input, --expected-ori, --output-dir, --unfiltered-pl and --sample-bc-list; no stdin is consumed. Names can be supplied in the sample list or overridden by --sample-names. Choose unique simple names to prevent sample directories or row labels from colliding or escaping the output tree. Keep root correction_plan.bin, generate_permit_list.json, sample_info.json and sample_permit_map.bin together. Read root sample_info.json samples[].cell_correction and samples[].collatable_reads with each populated sample_<name>/permit_freq.bin. The root GPL JSON records resolved policy fields but does not contain the ordinary-RNA gpl_options/correction_stats object. Historical samples[].num_reads can exclude corrected reads in filtered modes; sample_routing records routing/spill diagnostics, not cells. Samples with no reads retain metadata/directories without permit files. The minimal example uses exact sample correction; sample-frequency additionally demonstrates explicit neighborhood, confidence and scratch settings. These are source-matched examples; native multi-barcode data execution remains unverified. In this version --memory-limit also caps simultaneous per-sample cell-correction work for all multi-sample sample policies, including exact and unique; only the deferred spool itself is frequency-specific. This is source-verified scheduling behavior, not a measured total-RAM limit.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-multiple-samples",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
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
                      "op": "defined",
                      "ref": {
                        "input": "unfiltered_pl"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sample_bc_list"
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
                "doc": "Prepare actual multi-barcode RNA map.rad, a protocol-matched unfiltered cell barcode list (1–32 bases), and a consistent sample list (1–32 bases; this example uses 8). Supply --input, --expected-ori, --output-dir, --unfiltered-pl and --sample-bc-list; no stdin is consumed. Names can be supplied in the sample list or overridden by --sample-names. Choose unique simple names to prevent sample directories or row labels from colliding or escaping the output tree. Keep root correction_plan.bin, generate_permit_list.json, sample_info.json and sample_permit_map.bin together. Read root sample_info.json samples[].cell_correction and samples[].collatable_reads with each populated sample_<name>/permit_freq.bin. The root GPL JSON records resolved policy fields but does not contain the ordinary-RNA gpl_options/correction_stats object. Historical samples[].num_reads can exclude corrected reads in filtered modes; sample_routing records routing/spill diagnostics, not cells. Samples with no reads retain metadata/directories without permit files. The minimal example uses exact sample correction; sample-frequency additionally demonstrates explicit neighborhood, confidence and scratch settings. These are source-matched examples; native multi-barcode data execution remains unverified. All resources and explicit policy values are illustrative, not bundled inputs, defaults or assay recommendations. In this version --memory-limit also caps simultaneous per-sample cell-correction work for all multi-sample sample policies, including exact and unique; only the deferred spool itself is frequency-specific. This is source-verified scheduling behavior, not a measured total-RAM limit.",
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
                      "class": "Directory",
                      "location": "fixtures/multi-map"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/multi-permit"
                  },
                  {
                    "ref": {
                      "input": "unfiltered_pl"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/technology-barcodes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample_bc_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/sample-barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "sample_bc_ori"
                    },
                    "value": "forward"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "sample_bc_correction"
                    },
                    "value": "exact"
                  }
                ]
              },
              {
                "key": "sample-frequency",
                "doc": "For the sample-frequency example, freeze exact sample priors before resolving ambiguous observations and provide scratch capacity. Prepare actual multi-barcode RNA map.rad, a protocol-matched unfiltered cell barcode list (1–32 bases), and a consistent sample list (1–32 bases; this example uses 8). Supply --input, --expected-ori, --output-dir, --unfiltered-pl and --sample-bc-list; no stdin is consumed. Names can be supplied in the sample list or overridden by --sample-names. Choose unique simple names to prevent sample directories or row labels from colliding or escaping the output tree. Keep root correction_plan.bin, generate_permit_list.json, sample_info.json and sample_permit_map.bin together. Read root sample_info.json samples[].cell_correction and samples[].collatable_reads with each populated sample_<name>/permit_freq.bin. The root GPL JSON records resolved policy fields but does not contain the ordinary-RNA gpl_options/correction_stats object. Historical samples[].num_reads can exclude corrected reads in filtered modes; sample_routing records routing/spill diagnostics, not cells. Samples with no reads retain metadata/directories without permit files. The minimal example uses exact sample correction; sample-frequency additionally demonstrates explicit neighborhood, confidence and scratch settings. These are source-matched examples; native multi-barcode data execution remains unverified. All resources and explicit policy values are illustrative, not bundled inputs, defaults or assay recommendations. In this version --memory-limit also caps simultaneous per-sample cell-correction work for all multi-sample sample policies, including exact and unique; only the deferred spool itself is frequency-specific. This is source-verified scheduling behavior, not a measured total-RAM limit.",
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
                      "class": "Directory",
                      "location": "fixtures/multi-map"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/multi-frequency"
                  },
                  {
                    "ref": {
                      "input": "unfiltered_pl"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/technology-barcodes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample_bc_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/sample-barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "sample_bc_ori"
                    },
                    "value": "forward"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "sample_bc_correction"
                    },
                    "value": "frequency"
                  },
                  {
                    "ref": {
                      "input": "sample_bc_neighborhood"
                    },
                    "value": "hamming-1"
                  },
                  {
                    "ref": {
                      "input": "sample_bc_confidence"
                    },
                    "value": "39/40"
                  },
                  {
                    "ref": {
                      "input": "memory_limit"
                    },
                    "value": "512MiB"
                  },
                  {
                    "ref": {
                      "input": "tmp_dir"
                    },
                    "value": "work/correction-spool"
                  }
                ]
              },
              {
                "key": "named-samples",
                "doc": "Prepare actual multi-barcode RNA map.rad, a protocol-matched unfiltered cell barcode list (1–32 bases), and a consistent sample list (1–32 bases; this example uses 8). Supply --input, --expected-ori, --output-dir, --unfiltered-pl and --sample-bc-list; no stdin is consumed. Names can be supplied in the sample list or overridden by --sample-names. Choose unique simple names to prevent sample directories or row labels from colliding or escaping the output tree. Keep root correction_plan.bin, generate_permit_list.json, sample_info.json and sample_permit_map.bin together. Read root sample_info.json samples[].cell_correction and samples[].collatable_reads with each populated sample_<name>/permit_freq.bin. The root GPL JSON records resolved policy fields but does not contain the ordinary-RNA gpl_options/correction_stats object. Historical samples[].num_reads can exclude corrected reads in filtered modes; sample_routing records routing/spill diagnostics, not cells. Samples with no reads retain metadata/directories without permit files. The minimal example uses exact sample correction; sample-frequency additionally demonstrates explicit neighborhood, confidence and scratch settings. These are source-matched examples; native multi-barcode data execution remains unverified. All resources and explicit policy values are illustrative, not bundled inputs, defaults or assay recommendations. In this version --memory-limit also caps simultaneous per-sample cell-correction work for all multi-sample sample policies, including exact and unique; only the deferred spool itself is frequency-specific. This is source-verified scheduling behavior, not a measured total-RAM limit. Add a reviewed TSV AAAAAAAA<TAB>sampleA followed by LF for an existing sample barcode. Other sample names must remain unique; no slash or backslash in names.",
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
                      "class": "Directory",
                      "location": "fixtures/multi-map"
                    }
                  },
                  {
                    "ref": {
                      "input": "expected_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/multi-permit"
                  },
                  {
                    "ref": {
                      "input": "unfiltered_pl"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/technology-barcodes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample_bc_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/sample-barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "sample_bc_ori"
                    },
                    "value": "forward"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "sample_bc_correction"
                    },
                    "value": "exact"
                  },
                  {
                    "ref": {
                      "input": "sample_names"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/sample-names.tsv"
                    }
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "permit",
              "sample-permit"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "expected_ori"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "knee_distance"
              },
              {
                "input": "expect_cells"
              },
              {
                "input": "force_cells"
              },
              {
                "input": "valid_bc"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "sample_bc_list"
              },
              {
                "input": "sample_names"
              },
              {
                "input": "sample_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "sample_bc_correction"
              },
              {
                "input": "sample_bc_neighborhood"
              },
              {
                "input": "sample_bc_confidence"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
            ]
          },
          {
            "key": "permit",
            "label": "RNA permit-list outputs",
            "doc": "Single-barcode mode writes correction_plan.bin, permit_freq.bin, permit_map.bin and generate_permit_list.json under --output-dir; filtered methods also write all_freq.bin. This version does not write bcmap.bin. Read resolved_cell_bc_neighborhood, resolved_cell_bc_confidence, gpl_options.cell_bc_correction and correction_stats in generate_permit_list.json, plus final permit frequencies. corrected_reads excludes exact_reads, so zero corrected barcodes need not mean zero retained cells. The plan is internal/versioned and must stay with the matching run; do not edit it. Files may be replaced.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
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
            "key": "sample-permit",
            "label": "Sample-specific permit data",
            "doc": "Multi-barcode output root contains correction_plan.bin, sample_permit_map.bin, sample_info.json and generate_permit_list.json; populated sample_<name>/ directories hold permit_freq.bin and permit_map.bin. Empty samples retain metadata/directories without permit files. In sample_info.json inspect resolved policies, sample_routing, and each sample cell_correction/collatable_reads: historical num_reads can exclude corrected reads in filtered modes. Spool counters measure temporary routing, not cells. Names are not sanitized; distinct canonical samples with the same name can collide. This branch has source/argv coverage, not a native multi-barcode data run.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/cellfilter.rs"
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
                  "op": "defined",
                  "ref": {
                    "input": "sample_bc_list"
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
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#collate",
      "label": "Collate corrected RNA barcodes",
      "doc": "Group RNA records by corrected barcode. Results are written inside the input permit directory, not into --rad-dir or a separate --output-dir. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output.\n\nPackaging 0.19.0-r1 runs upstream alevin-fry 0.19.0. Use the explicit alevin-fry token after taf-alevin-fry so --help/--version reach the upstream program, not the wrapper controls. The wrapper reconstructs shell command text; the fixed profile encoders preserve spaces and apostrophes but reject NUL, CR, LF, unpaired surrogates, semicolon, ampersand, pipe, angle brackets, backticks and dollar-open-parenthesis. Use ./ or an absolute path for leading-dash filenames. Examples are illustrative local resources, not bundled inputs or defaults. Input contents, companion files, writable destinations and available memory need runtime checks. Use fresh output locations: files may be replaced and failures can leave partial output. No mapper, genome/transcript reference or barcode database is bundled. Source review and limited native macOS arm64 synthetic checks do not establish packaged Linux/container, GUI or scientific validity. CWL validation does not execute TAFFISH form rules; result cards are not automatic file collectors.\n\nBoth uncompressed and LZ4 outputs use map.collated.rad; collate.json records chunk_codec and compressed_output. The optional map.collated.rad.chunkidx contains chunk offsets for quant. Failure to create this sidecar can warn without failing collation; keep only a trusted sidecar generated with the same RAD, never one copied from another run. Use a fresh permit output and preserve the complete matching bundle; old map.collated.rad.sz files must not be left beside new .rad files.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "collate"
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
          "id": "input_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Writable permit directory",
          "doc": "Purpose: Read permit metadata and write processed results into the same directory.\nValue: Existing writable output directory from the matching RNA generate-permit-list.\nIf omitted: Required.\nConditions: This is a path string to preserve in-place writes; a CWL runner does not stage it. Use a private writable copy when retaining previous results. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output.\nExample: work/permit",
          "inputBinding": {
            "prefix": "--input-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--input-dir",
            "origin": "local",
            "short": "-i"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "rad_dir",
          "type": [
            "null",
            "Directory"
          ],
          "label": "Original mapping directory",
          "doc": "Purpose: Read the original uncollated map.rad corresponding to these permit lists.\nValue: Existing directory containing matching map.rad and, when produced, unmapped_bc_count.bin.\nIf omitted: Required.\nConditions: Do not substitute the collated output or an unrelated mapping run. The full directory must remain accessible to the backend.\nExample: fixtures/map",
          "inputBinding": {
            "prefix": "--rad-dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--rad-dir",
            "origin": "local",
            "short": "-r"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "threads",
          "type": [
            "null",
            "long"
          ],
          "label": "Processing threads",
          "doc": "Purpose: Set the operation worker/decompression budget.\nValue: Unsigned 32-bit integer, measured in threads. Requests 0 and 1 are accepted and raised to 2.\nIf omitted: The native program uses max(2, min(16, available parallelism)); failure to detect parallelism falls back to 2. No CWL default is injected.\nConditions: A request below 2 emits a warning and runs with 2. Available parallelism can reflect affinity or container quotas; the help value is machine dependent.\nExample: 2; this is an example, not a capacity recommendation.",
          "inputBinding": {
            "prefix": "--threads"
          },
          "taffish:cli": {
            "long": "--threads",
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "compress",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "lz4",
                "zstd"
              ]
            }
          ],
          "label": "RNA chunk compression codec",
          "doc": "Purpose: Compress each collated RNA RAD chunk while retaining a seekable .rad file.\nValue: lz4 selects the supported pure-Rust codec. zstd is accepted by the upstream parser but requires an optional build feature absent from this standard release package; analysis with zstd is rejected.\nIf omitted: Write uncompressed chunks in map.collated.rad. Native bare --compress (or -c) means lz4; this description emits the explicit value lz4 instead. No CWL default is injected; null omits the option.\nConditions: This option takes an optional native value and is not a boolean switch in this version. The new compressed output is map.collated.rad with a codec header, not a whole-file Snappy .rad.sz or ATAC gzip BED. Keep a fresh, matching permit/collate bundle; do not mix old .sz files with new .rad files.\nExample: \"lz4\" in compressed / minimal emits --compress lz4.",
          "inputBinding": {
            "prefix": "--compress"
          },
          "taffish:cli": {
            "long": "--compress",
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "memory_limit",
          "type": [
            "null",
            "string"
          ],
          "label": "Collation buffer budget",
          "doc": "Purpose: Set the byte budget for optimized RNA collation buffers.\nValue: Positive size text such as 2GiB, 4GB, 1.5 GiB or a byte count. Decimal K/KB through T/TB and binary Ki/KiB through Ti/TiB are accepted case-insensitively; native parsing rounds positive finite values to u64 bytes.\nIf omitted: Use 2GiB.\nConditions: Effective budgets below 256MiB are clamped to 256MiB. Check collate.json memory_budget_bytes; this single-barcode path does not guarantee a clamp warning. This covers buffers, excluding indexes/page cache and other overhead, so it is not total-RAM enforcement. Hidden --max-records conflicts with it; hidden --collation-mode only warns and selects optimized collation.\nExample: \"256MiB\" in the plain/compressed examples.",
          "inputBinding": {
            "prefix": "--memory-limit",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--memory-limit",
            "origin": "local"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Deprecated hidden --max-records and --collation-mode are not modeled; --memory-limit is the public RNA buffer control. Full size-string parsing remains native.",
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "memory_limit"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_dir"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "input_dir"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "rad_dir"
                  }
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
            "key": "threads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 4294967295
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
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "memory-nonempty",
            "severity": "error",
            "doc": "An explicit memory budget cannot be empty; full unit/range parsing remains native.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "memory_limit"
              },
              "value": ""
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
                    "input": "memory_limit"
                  }
                }
              ]
            }
          },
          {
            "key": "packaged-codec",
            "severity": "error",
            "doc": "The fixed standard package supports LZ4 or omitted compression. Upstream zstd requires a separately enabled build feature.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/Cargo.toml",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-smoke.sh"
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
            },
            "assert": {
              "op": "ne",
              "ref": {
                "input": "compress"
              },
              "value": "zstd"
            }
          }
        ],
        "scenarios": [
          {
            "key": "plain",
            "label": "Collate RNA records",
            "doc": "Use the matching permit directory as --input-dir and original mapping directory as --rad-dir. Both are required; results are written in place under --input-dir. Omit --compress for map.collated.rad. Keep metadata with the RAD file. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output. Both uncompressed and LZ4 outputs use map.collated.rad; collate.json records chunk_codec and compressed_output. The optional map.collated.rad.chunkidx contains chunk offsets for quant. Failure to create this sidecar can warn without failing collation; keep only a trusted sidecar generated with the same RAD, never one copied from another run. Use a fresh permit output and preserve the complete matching bundle; old map.collated.rad.sz files must not be left beside new .rad files.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-plain",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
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
                        "op": "defined",
                        "ref": {
                          "input": "compress"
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
                "doc": "Use the matching permit directory as --input-dir and original mapping directory as --rad-dir. Both are required; results are written in place under --input-dir. Omit --compress for map.collated.rad. Keep metadata with the RAD file. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output. Values are illustrative resources and choices, not bundled data or defaults. Both uncompressed and LZ4 outputs use map.collated.rad; collate.json records chunk_codec and compressed_output. The optional map.collated.rad.chunkidx contains chunk offsets for quant. Failure to create this sidecar can warn without failing collation; keep only a trusted sidecar generated with the same RAD, never one copied from another run. Use a fresh permit output and preserve the complete matching bundle; old map.collated.rad.sz files must not be left beside new .rad files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": "work/permit"
                  },
                  {
                    "ref": {
                      "input": "rad_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/map"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "memory_limit"
                    },
                    "value": "256MiB"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "collated"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ]
          },
          {
            "key": "compressed",
            "label": "Collate RNA records with compression",
            "doc": "Use the matching permit directory as --input-dir and original mapping directory as --rad-dir. Both are required; results are written in place under --input-dir. Set compress to lz4 for per-chunk-compressed map.collated.rad and matching collate.json. Keep metadata with the RAD file. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output. Both uncompressed and LZ4 outputs use map.collated.rad; collate.json records chunk_codec and compressed_output. The optional map.collated.rad.chunkidx contains chunk offsets for quant. Failure to create this sidecar can warn without failing collation; keep only a trusted sidecar generated with the same RAD, never one copied from another run. Use a fresh permit output and preserve the complete matching bundle; old map.collated.rad.sz files must not be left beside new .rad files.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-compressed",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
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
                        "input": "compress"
                      },
                      "value": "lz4"
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the matching permit directory as --input-dir and original mapping directory as --rad-dir. Both are required; results are written in place under --input-dir. Set compress to lz4 for per-chunk-compressed map.collated.rad and matching collate.json. Keep metadata with the RAD file. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output. Values are illustrative resources and choices, not bundled data or defaults. Both uncompressed and LZ4 outputs use map.collated.rad; collate.json records chunk_codec and compressed_output. The optional map.collated.rad.chunkidx contains chunk offsets for quant. Failure to create this sidecar can warn without failing collation; keep only a trusted sidecar generated with the same RAD, never one copied from another run. Use a fresh permit output and preserve the complete matching bundle; old map.collated.rad.sz files must not be left beside new .rad files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": "work/permit"
                  },
                  {
                    "ref": {
                      "input": "rad_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/map"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": "lz4"
                  },
                  {
                    "ref": {
                      "input": "memory_limit"
                    },
                    "value": "256MiB"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "collated"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ]
          },
          {
            "key": "multiple-samples",
            "label": "Collate multiple RNA samples",
            "doc": "Use the matching permit directory as --input-dir and original mapping directory as --rad-dir. Both are required; results are written in place under --input-dir. Set compress to lz4 for per-chunk-compressed map.collated.rad and matching collate.json. Multi-barcode input also needs sample_info.json and sample-specific permit files. This release uses optimized collation and creates collation_manifest.bin for quant; sample and cell records remain grouped hierarchically. This branch has source/argv coverage, not native execution coverage. Keep metadata with the RAD file. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output. Both uncompressed and LZ4 outputs use map.collated.rad; collate.json records chunk_codec and compressed_output. The optional map.collated.rad.chunkidx contains chunk offsets for quant. Failure to create this sidecar can warn without failing collation; keep only a trusted sidecar generated with the same RAD, never one copied from another run. Use a fresh permit output and preserve the complete matching bundle; old map.collated.rad.sz files must not be left beside new .rad files.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-multiple-samples",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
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
                        "input": "compress"
                      },
                      "value": "lz4"
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the matching permit directory as --input-dir and original mapping directory as --rad-dir. Both are required; results are written in place under --input-dir. Set compress to lz4 for per-chunk-compressed map.collated.rad and matching collate.json. Multi-barcode input also needs sample_info.json and sample-specific permit files. This release uses optimized collation and creates collation_manifest.bin for quant; sample and cell records remain grouped hierarchically. This branch has source/argv coverage, not native execution coverage. Keep metadata with the RAD file. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output. Values are illustrative resources and choices, not bundled data or defaults. Both uncompressed and LZ4 outputs use map.collated.rad; collate.json records chunk_codec and compressed_output. The optional map.collated.rad.chunkidx contains chunk offsets for quant. Failure to create this sidecar can warn without failing collation; keep only a trusted sidecar generated with the same RAD, never one copied from another run. Use a fresh permit output and preserve the complete matching bundle; old map.collated.rad.sz files must not be left beside new .rad files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": "work/multi-permit"
                  },
                  {
                    "ref": {
                      "input": "rad_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/multi-map"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": "lz4"
                  },
                  {
                    "ref": {
                      "input": "memory_limit"
                    },
                    "value": "256MiB"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "collated"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "memory_limit"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ]
          },
          {
            "key": "collated",
            "label": "In-place collated RNA bundle",
            "doc": "Writes map.collated.rad (uncompressed or per-chunk LZ4), collate.json and unmapped_bc_count_collated.bin under --input-dir. A missing original unmapped_bc_count.bin may yield a warning and zero unmapped counts. Multi-barcode processing additionally writes collation_manifest.bin; retain the whole bundle. Temporary bucket files can remain after failures, and prior outputs may be replaced. collate.json records collation_mode=optimized and effective memory_budget_bytes. Preserve the matching correction_plan.bin: GPL decides corrections, and collate applies them without choosing a new policy. A missing plan uses an explicit legacy fallback; ordinary RNA loads permit_map.bin, while multi-barcode fallback uses historical Hamming-1 unique correction and warns to rerun GPL. A present malformed or unsupported plan is an error, not fallback. A failed run can leave partial output. Both uncompressed and LZ4 outputs use map.collated.rad; collate.json records chunk_codec and compressed_output. The optional map.collated.rad.chunkidx contains chunk offsets for quant. Failure to create this sidecar can warn without failing collation; keep only a trusted sidecar generated with the same RAD, never one copied from another run. Use a fresh permit output and preserve the complete matching bundle; old map.collated.rad.sz files must not be left beside new .rad files.",
            "kind": "side-effect",
            "quantity": "one-or-more",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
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
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#quant",
      "label": "Quantify collated RNA",
      "doc": "Count cell-by-gene expression from a complete collated bundle. Inspect <output>/quant.json, <output>/featureDump.txt and <output>/alevin/quants_mat_{rows,cols}.txt with the matrix. Output-layout flags and bootstrap prose in older help do not necessarily describe implemented files. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback.\n\nPackaging 0.19.0-r1 runs upstream alevin-fry 0.19.0. Use the explicit alevin-fry token after taf-alevin-fry so --help/--version reach the upstream program, not the wrapper controls. The wrapper reconstructs shell command text; the fixed profile encoders preserve spaces and apostrophes but reject NUL, CR, LF, unpaired surrogates, semicolon, ampersand, pipe, angle brackets, backticks and dollar-open-parenthesis. Use ./ or an absolute path for leading-dash filenames. Examples are illustrative local resources, not bundled inputs or defaults. Input contents, companion files, writable destinations and available memory need runtime checks. Use fresh output locations: files may be replaced and failures can leave partial output. No mapper, genome/transcript reference or barcode database is bundled. Source review and limited native macOS arm64 synthetic checks do not establish packaged Linux/container, GUI or scientific validity. CWL validation does not execute TAFFISH form rules; result cards are not automatic file collectors.\n\nThis version streams count and bootstrap mean/variance entries and patches the Matrix Market nonzero header only on successful finalization. The size line can contain trailing spaces; entry/row order can vary with workers, so use row and column label files to compare numerical coordinates. Use a fresh writable output directory and check exit status: an I/O/read/finalization failure can leave partial files and does not create new success metadata, while an old quant.json in a reused directory can remain. Do not consume a partial matrix or infer success from an existing JSON file. Bounded output buffers are not a bound on total process RAM or evidence of a speedup.\n\nUse an internally consistent fresh collate bundle. New uncompressed and LZ4 data are both map.collated.rad, with the codec in the RAD header. A parseable collate.json is still required, but its compressed_output boolean no longer chooses the input file. If map.collated.rad.sz exists, quant initially selects the legacy whole-file Snappy stream. Never mix it with a new .rad and .chunkidx: later parallel-reader selection also inspects those paths and is not a safe mixed-format compatibility check.\n\nWithout --quant-subset, quant normally starts four parallel RAD readers when a matching .rad and .chunkidx are present. The unmodeled native environment variable AF_RAD_READERS overrides that count; 0 or 1 disables parallel reading, and an absent or unparsable value uses 4. These readers are additional to the compute-worker budget controlled by --threads and can increase CPU or memory use. A barcode subset uses the filtered single-reader route. Missing sidecars use the single reader; truncated indexes or mismatched chunk count/end offset warn and fall back. This validation does not check every offset or content checksum: trust only the sidecar from the same completed collate run, not arbitrary or externally supplied indexes. This form does not set environment variables; for advanced CLI use, set AF_RAD_READERS explicitly in the native command environment. The stderr parallel RAD reader line identifies the engaged path; output row identities must still be read from quants_mat_rows.txt. In 0.19, cr-like Hamming-1 correction forces the effective tiny-cell cutoff to zero, even if quant_options.small_thresh retains the raw configured value. Permit metadata must have the same upstream major.minor (0.19); do not treat the diagnostic words \"or greater\" as arbitrary cross-version compatibility.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "quant"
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
          "id": "input_dir",
          "type": [
            "null",
            "Directory"
          ],
          "label": "Collated RNA directory",
          "doc": "Purpose: Read the complete matching collated RNA bundle for quantification.\nValue: Directory with generate_permit_list.json, parseable collate.json, map.collated.rad, accompanying counts/manifest, and its optional matching map.collated.rad.chunkidx. A legacy-only whole-file Snappy bundle may instead contain map.collated.rad.sz.\nIf omitted: Required for quantification.\nConditions: Use an internally consistent fresh collate bundle. New uncompressed and LZ4 data are both map.collated.rad, with the codec in the RAD header. A parseable collate.json is still required, but its compressed_output boolean no longer chooses the input file. If map.collated.rad.sz exists, quant initially selects the legacy whole-file Snappy stream. Never mix it with a new .rad and .chunkidx: later parallel-reader selection also inspects those paths and is not a safe mixed-format compatibility check. Multi-sample rows also depend on collation_manifest.bin. Preserve matching trusted companion files; a valid file suffix alone does not establish compatibility.\nExample: fixtures/collated",
          "inputBinding": {
            "prefix": "--input-dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--input-dir",
            "origin": "local",
            "short": "-i"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "tg_map",
          "type": [
            "null",
            "File"
          ],
          "label": "Transcript-to-gene table",
          "doc": "Purpose: Map RAD references to genes and optional splicing states.\nValue: Headerless two-column transcript<TAB>gene TSV, or three-column transcript<TAB>gene<TAB>S-or-U TSV for USA.\nIf omitted: Required.\nConditions: Reference identities must match the RAD. Three-column input automatically selects USA; trivial and positive bootstrap are rejected there. cr-like Hamming-1 correction is rejected in USA. Parsimony families are experimental in USA. This file is not a gene-ID/name map for QCatch.\nExample: fixtures/t2g.tsv",
          "inputBinding": {
            "prefix": "--tg-map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--tg-map",
            "origin": "local",
            "short": "-m"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "output_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Output directory",
          "doc": "Purpose: Choose where this operation writes its result family.\nValue: Writable directory path; created when needed.\nIf omitted: Required for data processing; help/version need no output directory.\nConditions: Use a fresh location, separate from inputs. Existing result files can be replaced; failure can leave partial files. This version streams count and bootstrap mean/variance entries and patches the Matrix Market nonzero header only on successful finalization. The size line can contain trailing spaces; entry/row order can vary with workers, so use row and column label files to compare numerical coordinates. Use a fresh writable output directory and check exit status: an I/O/read/finalization failure can leave partial files and does not create new success metadata, while an old quant.json in a reused directory can remain. Do not consume a partial matrix or infer success from an existing JSON file. Bounded output buffers are not a bound on total process RAM or evidence of a speedup.\nExample: work/result",
          "inputBinding": {
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--output-dir",
            "origin": "local",
            "short": "-o"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "threads",
          "type": [
            "null",
            "long"
          ],
          "label": "Processing threads",
          "doc": "Purpose: Set the quant compute-worker budget, separate from the optional parallel RAD reader count.\nValue: Unsigned 32-bit integer, measured in threads. Requests 0 and 1 are accepted and raised to 2.\nIf omitted: The native program uses max(2, available parallelism); failure to detect parallelism falls back to 2. No CWL default is injected.\nConditions: A request below 2 emits a warning and runs with 2. Available parallelism can reflect affinity or container quotas; the help value is machine dependent. The effective CLI value allocates threads minus one compute workers. Parallel input defaults to 4 readers when eligible, even with --threads 2, and is independently controlled by native AF_RAD_READERS. This is not a total OS-thread or memory ceiling.\nExample: 2; this is an example, not a capacity recommendation.",
          "inputBinding": {
            "prefix": "--threads"
          },
          "taffish:cli": {
            "long": "--threads",
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "dump_eqclasses",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Write gene equivalence counts",
          "doc": "Purpose: Also write UMI-resolved gene equivalence-class counts and labels.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Write gene quantification without the equivalence-count export.\nConditions: Not meaningful with trivial and rejected there. The resulting geqc_counts.mtx has a real Matrix Market header accepted directly by this version infer. Keep its original row/column labels and gene_eqclass.txt.gz; do not relabel the header. Tiny-cell fast-path records do not enter these equivalence classes; use --small-thresh 0 for a full export.\nExample: Enable --dump-eqclasses for this usage.",
          "inputBinding": {
            "prefix": "--dump-eqclasses"
          },
          "taffish:cli": {
            "long": "--dump-eqclasses",
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "num_bootstraps",
          "type": [
            "null",
            "long"
          ],
          "label": "Bootstrap replicates",
          "doc": "Purpose: Compute bootstrap uncertainty estimates during EM-based quantification.\nValue: Unsigned 32-bit number of replicates; 0 disables bootstrapping.\nIf omitted: Use 0.\nConditions: Positive values require cr-like-em, parsimony-em or parsimony-gene-em and a two-column transcript map. USA rejects bootstrapping. This release writes summary matrices; full per-replicate output is not implemented. Tiny-cell fast-path cells skip bootstrap calculation; use --small-thresh 0 for this estimation task.\nExample: 2",
          "inputBinding": {
            "prefix": "--num-bootstraps"
          },
          "taffish:cli": {
            "long": "--num-bootstraps",
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "init_uniform",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Uniform EM initialization",
          "doc": "Purpose: Choose uniform initialization for the main EM quantification path when that path is used.\nValue: A switch with no argument; false or null emits no flag.\nIf omitted: Use informative initialization in the main EM path. Bootstrap replicates use random initialization in either case.\nConditions: The CLI requires an explicit --num-bootstraps, but 0 is accepted and can still select uniform main EM. In 0.19.0 the bootstrap helper ignores this flag and initializes replicate EM randomly. Non-EM and tiny-cell branches need separate interpretation; no reproducibility seed is exposed.\nExample: In gene-counts / uniform-main-em, choose cr-like-em, num_bootstraps=0, small_thresh=0 and init_uniform=true.",
          "inputBinding": {
            "prefix": "--init-uniform"
          },
          "taffish:cli": {
            "long": "--init-uniform",
            "origin": "local"
          }
        },
        {
          "id": "summary_stat",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Bootstrap summary computation",
          "doc": "Purpose: Request bootstrap means/variances rather than retaining replicate vectors for summary calculation.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: When bootstrapping, full per-replicate file output is still unavailable; summary matrices are written with a notice.\nConditions: Requires explicit --num-bootstraps. With zero replicates it has no bootstrap effect; USA does not support bootstrapping.\nExample: Enable --summary-stat for this usage.",
          "inputBinding": {
            "prefix": "--summary-stat"
          },
          "taffish:cli": {
            "long": "--summary-stat",
            "origin": "local"
          }
        },
        {
          "id": "use_mtx",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Compatibility matrix flag",
          "doc": "Purpose: Accept the legacy request for Matrix Market output.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Still write Matrix Market; it is the current default and only output matrix format.\nConditions: This does not enable an alternative format or require a different downstream reader.\nExample: Enable --use-mtx for this usage.",
          "inputBinding": {
            "prefix": "--use-mtx"
          },
          "taffish:cli": {
            "long": "--use-mtx",
            "origin": "local"
          }
        },
        {
          "id": "quant_subset",
          "type": [
            "null",
            "File"
          ],
          "label": "Cell barcode subset",
          "doc": "Purpose: Restrict quantification to selected barcodes.\nValue: Text file containing one cell barcode per line.\nIf omitted: Quantify all eligible barcodes in the collated bundle.\nConditions: Entries must match the input barcode encoding. Multi-sample name-prefixed subset semantics are not validated by these basic examples. A cell barcode shared by several samples can select more rows than the subset-derived matrix size; this version rejects out-of-bounds output instead of reporting a malformed matrix as success. Multi-sample subset behavior is not covered by the single-sample example. Providing a subset selects the single filtered-reader path even when a chunk index and AF_RAD_READERS=4 are present.\nExample: fixtures/cell-subset.txt",
          "inputBinding": {
            "prefix": "--quant-subset",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--quant-subset",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "resolution",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "trivial",
                "cr-like",
                "cr-like-em",
                "parsimony-em",
                "parsimony",
                "parsimony-gene-em",
                "parsimony-gene"
              ]
            }
          ],
          "label": "UMI and gene resolution",
          "doc": "Purpose: Choose how molecular and gene ambiguity is resolved.\nValue: trivial: discard gene multimappers then exact-UMI dedup; cr-like: assign supported gene/toss ties; cr-like-em: resolve ties by EM; parsimony/parsimony-em: transcript-level graph cover without/with EM; parsimony-gene/parsimony-gene-em: project to genes before graph cover without/with EM.\nIf omitted: Required; no CLI strategy is filled in. The selected strategy can still be bypassed for tiny cells unless --small-thresh 0 is supplied.\nConditions: Strategies have different assumptions. Positive bootstraps require an EM strategy; trivial cannot dump equivalence classes. The default cutoff of 100 applies cr-like winner-take-all to cells with fewer RAD records, even when an EM strategy was selected. Use --small-thresh 0 for the requested strategy on every cell. No scientific equivalence is claimed.\nExample: parsimony",
          "inputBinding": {
            "prefix": "--resolution"
          },
          "taffish:cli": {
            "long": "--resolution",
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "small_thresh",
          "type": [
            "null",
            "long"
          ],
          "label": "Tiny-cell fast-path cutoff",
          "doc": "Purpose: Control which cells bypass the requested resolution and use cr-like winner-take-all counting.\nValue: Nonnegative number of RAD records per cell; the comparison is strictly fewer than the cutoff. 0 disables the fast path. The native 64-bit usize range is wider than the modeled CWL long range of 0 through 9223372036854775807.\nIf omitted: The native program uses 100; the descriptor does not inject a default.\nConditions: Fast-path cells skip EM, equivalence-class accumulation and bootstrap calculation. With cr-like/cr-like-em and --umi-edit-dist 1 the effective cutoff is forced to zero, although quant_options.small_thresh may still record the raw user value; inspect stderr and num_tiny_cell_resolved. In USA mode, the hidden prefer-ambig splicing model bypasses this route. Outside USA it is reset to winner-take-all, so merely supplying that hidden option does not disable the route. This advanced option is not modeled. Inspect quant.json cutoff/count/input-chunk-index fields and the actual matrix labels; indices are not guaranteed output row numbers.\nExample: 0 uses the selected --resolution for every cell; see requested-resolution.",
          "inputBinding": {
            "prefix": "--small-thresh"
          },
          "taffish:cli": {
            "long": "--small-thresh",
            "origin": "local"
          }
        },
        {
          "id": "multi_sample_output",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "separate",
                "combined",
                "both"
              ]
            }
          ],
          "label": "Deprecated sample output mode",
          "doc": "Purpose: Accept a deprecated compatibility option without changing the combined output layout.\nValue: separate, combined or both; this option is hidden in current help.\nIf omitted: Write the combined alevin/ matrix.\nConditions: Every explicit value warns that it is ignored. A collation manifest still produces sample-prefixed rows and sample_name in featureDump.txt. No per-sample output directories are selected.\nExample: combined in multiple-samples is a compatibility demonstration only.",
          "inputBinding": {
            "prefix": "--multi-sample-output"
          },
          "taffish:cli": {
            "long": "--multi-sample-output",
            "origin": "local"
          }
        },
        {
          "id": "dump_molecules",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Export molecule records",
          "doc": "Purpose: Write molecule-level records before summarizing counts.\nValue: A switch with no argument.\nIf omitted: Do not write molecules.parquet.\nConditions: Needs a RAD ulen tag between 1 and 32. The file is LZ4_RAW Parquet under alevin/. Status and feature ambiguity require interpretation; rows do not necessarily sum to EM fractional counts. This log checks framing and metadata, not decoded rows.\nExample: Enable in molecule-records.",
          "inputBinding": {
            "prefix": "--dump-molecules"
          },
          "taffish:cli": {
            "long": "--dump-molecules",
            "origin": "local"
          },
          "taffish:inputRole": "value"
        },
        {
          "id": "umi_edit_dist",
          "type": [
            "null",
            "long"
          ],
          "label": "UMI edit distance",
          "doc": "Purpose: Select exact-UMI or one-edit resolution for the chosen strategy.\nValue: 0 or 1; this upstream advanced option is hidden in normal help.\nIf omitted: Parsimony strategies use 1; cr-like, cr-like-em and trivial use 0.\nConditions: trivial accepts only 0. For cr-like/cr-like-em, 1 enables Hamming-1 correction, requires ulen 1..32, forces effective small-thresh to 0 and rejects USA and hidden --sa-model prefer-ambig. Parsimony uses its graph correction; the same value does not imply the same algorithm.\nExample: 1 in corrected-umis.",
          "inputBinding": {
            "prefix": "--umi-edit-dist"
          },
          "taffish:cli": {
            "long": "--umi-edit-dist",
            "origin": "local"
          },
          "taffish:inputRole": "value"
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All visible normal CLI flags plus hidden --umi-edit-dist and deprecated --multi-sample-output are modeled. Other hidden advanced options and AF_RAD_READERS remain unmodeled; file content, sample identity and mapping-axis checks are runtime prerequisites. Current native cases are bounded single-RNA synthetic data, not all strategies/data/platforms."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "input_dir"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tg_map"
                  }
                },
                {
                  "op": "all",
                  "args": [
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
                {
                  "op": "defined",
                  "ref": {
                    "input": "resolution"
                  }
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
            "key": "dump-not-trivial",
            "severity": "error",
            "doc": "Equivalence-class dumping is rejected with trivial.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "resolution"
                },
                "value": "trivial"
              }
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
                  "op": "eq",
                  "ref": {
                    "input": "dump_eqclasses"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "bootstrap-em",
            "severity": "error",
            "doc": "Positive bootstrap counts require one of the three EM strategies.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "resolution"
                  },
                  "value": "cr-like-em"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "resolution"
                  },
                  "value": "parsimony-em"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "resolution"
                  },
                  "value": "parsimony-gene-em"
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
                  "op": "defined",
                  "ref": {
                    "input": "num_bootstraps"
                  }
                },
                {
                  "op": "gt",
                  "ref": {
                    "input": "num_bootstraps"
                  },
                  "value": 0
                }
              ]
            }
          },
          {
            "key": "init_uniform-needs-bootstrap",
            "severity": "error",
            "doc": "This switch requires explicitly supplying --num-bootstraps.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "defined",
              "ref": {
                "input": "num_bootstraps"
              }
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
                  "op": "eq",
                  "ref": {
                    "input": "init_uniform"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "summary_stat-needs-bootstrap",
            "severity": "error",
            "doc": "This switch requires explicitly supplying --num-bootstraps.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "defined",
              "ref": {
                "input": "num_bootstraps"
              }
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
                  "op": "eq",
                  "ref": {
                    "input": "summary_stat"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "threads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 4294967295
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
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "num_bootstraps-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "num_bootstraps"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "num_bootstraps"
                  },
                  "value": 4294967295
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
                    "input": "num_bootstraps"
                  }
                }
              ]
            }
          },
          {
            "key": "small_thresh-range",
            "severity": "error",
            "doc": "Use a nonnegative cutoff in the modeled signed-long range; 0 explicitly disables the route.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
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
                  "op": "defined",
                  "ref": {
                    "input": "small_thresh"
                  }
                }
              ]
            },
            "assert": {
              "op": "ge",
              "ref": {
                "input": "small_thresh"
              },
              "value": 0
            }
          },
          {
            "key": "umi-distance-range",
            "severity": "error",
            "doc": "Only edit distances 0 and 1 are supported.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ],
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "umi_edit_dist"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "umi_edit_dist"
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
                    "input": "umi_edit_dist"
                  }
                }
              ]
            }
          },
          {
            "key": "trivial-exact-umi",
            "severity": "error",
            "doc": "The trivial strategy does not implement one-edit resolution.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "umi_edit_dist"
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
                  "op": "eq",
                  "ref": {
                    "input": "resolution"
                  },
                  "value": "trivial"
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "gene-counts",
            "label": "Quantify RNA gene expression",
            "doc": "Provide the collated directory, two-column transcript-to-gene table, a fresh output directory and a resolution strategy. These four inputs are mandatory; thread count is optional. Cell-by-gene Matrix Market counts and row/column labels are under <output>/alevin/; quant.json and featureDump.txt are at the root. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-gene-counts",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the collated directory, two-column transcript-to-gene table, a fresh output directory and a resolution strategy. These four inputs are mandatory; thread count is optional. Cell-by-gene Matrix Market counts and row/column labels are under <output>/alevin/; quant.json and featureDump.txt are at the root. Values are examples, not defaults; prepare these resources before running. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/quant"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "parsimony"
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
                "key": "uniform-main-em",
                "doc": "Use the same collated RNA directory and two-column gene map as the minimal example. Select cr-like-em, explicitly set num_bootstraps=0 and enable init_uniform. This changes the main EM initialization while creating no bootstrap matrix; the CLI requires the replicate option to be present even when zero. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Set small_thresh=0 here so the selected main EM also applies to tiny cells. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/quant-uniform-main"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "num_bootstraps"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "init_uniform"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "requested-resolution",
            "label": "Apply the selected strategy to every cell",
            "doc": "Use the same complete collated bundle and two-column transcript-to-gene map as gene-counts. Choose a fresh output directory and an explicit resolution, and set --small-thresh 0 for this usage. Zero is a requirement of this selected usage, not a universal native requirement. It disables the tiny-cell substitution even for cells below 100 records. The example selects parsimony-em; that is an example, not a recommended method. Matrix and labels remain under <output>/alevin/. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-requested-resolution",
                "severity": "error",
                "doc": "This task explicitly disables the tiny-cell substitution.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
                        "input": "small_thresh"
                      },
                      "value": 0
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the same complete collated bundle and two-column transcript-to-gene map as gene-counts. Choose a fresh output directory and an explicit resolution, and set --small-thresh 0 for this usage. Zero is a requirement of this selected usage, not a universal native requirement. It disables the tiny-cell substitution even for cells below 100 records. The example selects parsimony-em; that is an example, not a recommended method. Matrix and labels remain under <output>/alevin/. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Resources are illustrative, not bundled inputs or defaults. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/quant-requested-resolution"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "parsimony-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "equivalence-counts",
            "label": "Export equivalence classes",
            "doc": "Prepare the named input bundle and choose a fresh --output-dir. Also enable --dump-eqclasses with a non-trivial strategy. Additional geqc_counts.mtx and gene_eqclass.txt.gz are written under alevin/. Retain row/column labels. This version infer reads compatible gene-level real-header exports directly and preserves row strings, including sample prefixes; keep the complete matching bundle and see the infer usage. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. This usage requires --small-thresh 0 to prevent tiny cells from being skipped by the requested export/estimation. Native accepts a nonzero or omitted cutoff, but then the export can have empty tiny-cell rows and bootstrap matrices can omit those estimates. A missing estimate is not zero uncertainty. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Sample-prefixed rows are supported by current infer; preserve names and use its full-row subset semantics when selecting one sample. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-equivalence-counts",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage. This selected full-export/estimation usage also requires small_thresh=0.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
                            "input": "dump_eqclasses"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "small_thresh"
                      },
                      "value": 0
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the named input bundle and choose a fresh --output-dir. Also enable --dump-eqclasses with a non-trivial strategy. Additional geqc_counts.mtx and gene_eqclass.txt.gz are written under alevin/. Retain row/column labels. This version infer reads compatible gene-level real-header exports directly and preserves row strings, including sample prefixes; keep the complete matching bundle and see the infer usage. Values are examples, not defaults; prepare these resources before running. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. This usage requires --small-thresh 0 to prevent tiny cells from being skipped by the requested export/estimation. Native accepts a nonzero or omitted cutoff, but then the export can have empty tiny-cell rows and bootstrap matrices can omit those estimates. A missing estimate is not zero uncertainty. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Sample-prefixed rows are supported by current infer; preserve names and use its full-row subset semantics when selecting one sample. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/quant-equivalence-counts"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "parsimony"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "dump_eqclasses"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification",
              "equivalence"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "bootstrap",
            "label": "Estimate bootstrap uncertainty",
            "doc": "Prepare the named input bundle and choose a fresh --output-dir. Use a two-column gene map and a supported EM resolution with positive --num-bootstraps. Summary and initialization flags are optional and explicitly require the replicate option. This example uses 2 only for demonstration. The release writes bootstrap mean/variance matrices, not full replicate files. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. This usage requires --small-thresh 0 to prevent tiny cells from being skipped by the requested export/estimation. Native accepts a nonzero or omitted cutoff, but then the export can have empty tiny-cell rows and bootstrap matrices can omit those estimates. A missing estimate is not zero uncertainty. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-bootstrap",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage. This selected full-export/estimation usage also requires small_thresh=0.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
                                "input": "num_bootstraps"
                              }
                            },
                            {
                              "op": "gt",
                              "ref": {
                                "input": "num_bootstraps"
                              },
                              "value": 0
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "small_thresh"
                      },
                      "value": 0
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the named input bundle and choose a fresh --output-dir. Use a two-column gene map and a supported EM resolution with positive --num-bootstraps. Summary and initialization flags are optional and explicitly require the replicate option. This example uses 2 only for demonstration. The release writes bootstrap mean/variance matrices, not full replicate files. Values are examples, not defaults; prepare these resources before running. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. This usage requires --small-thresh 0 to prevent tiny cells from being skipped by the requested export/estimation. Native accepts a nonzero or omitted cutoff, but then the export can have empty tiny-cell rows and bootstrap matrices can omit those estimates. A missing estimate is not zero uncertainty. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/quant-bootstrap"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "num_bootstraps"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "summary_stat"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "init_uniform"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification",
              "bootstrap"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "subset",
            "label": "Quantify a selected cell subset",
            "doc": "Prepare the named input bundle and choose a fresh --output-dir. Give --quant-subset containing one matching cell barcode per line, in addition to the four mandatory inputs. Output includes the retained cells only. This example is single-sample; name-prefixed multi-sample subset behavior is untested. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-subset",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
                      "op": "defined",
                      "ref": {
                        "input": "quant_subset"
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
                "doc": "Prepare the named input bundle and choose a fresh --output-dir. Give --quant-subset containing one matching cell barcode per line, in addition to the four mandatory inputs. Output includes the retained cells only. This example is single-sample; name-prefixed multi-sample subset behavior is untested. Values are examples, not defaults; prepare these resources before running. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/quant-subset"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "parsimony"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "quant_subset"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/cell-subset.txt"
                    }
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "usa",
            "label": "Quantify spliced/unspliced/ambiguous states",
            "doc": "Prepare the named input bundle and choose a fresh --output-dir. Use a three-column transcript/gene/S-or-U map matching the references. Column content enables USA; there is no --usa flag on quant. Do not request bootstraps. The result has cells by 3*genes columns, ordered spliced, unspliced, ambiguous; column labels identify genes and must be interpreted with quant.json usa_mode. Parsimony families are experimental here; this basic example uses cr-like-em. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-usa",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "num_bootstraps"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "num_bootstraps"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                }
              },
              {
                "key": "usa-no-trivial-or-cr-edit",
                "severity": "error",
                "doc": "This chosen three-column USA usage rejects trivial and cr-like Hamming-1.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "ne",
                      "ref": {
                        "input": "resolution"
                      },
                      "value": "trivial"
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "any",
                            "args": [
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "resolution"
                                },
                                "value": "cr-like"
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "resolution"
                                },
                                "value": "cr-like-em"
                              }
                            ]
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "umi_edit_dist"
                            },
                            "value": 1
                          }
                        ]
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
                "doc": "Prepare the named input bundle and choose a fresh --output-dir. Use a three-column transcript/gene/S-or-U map matching the references. Column content enables USA; there is no --usa flag on quant. Do not request bootstraps. The result has cells by 3*genes columns, ordered spliced, unspliced, ambiguous; column labels identify genes and must be interpreted with quant.json usa_mode. Parsimony families are experimental here; this basic example uses cr-like-em. Values are examples, not defaults; prepare these resources before running. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g-usa.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/quant-usa"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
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
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "multiple-samples",
            "label": "Quantify a collated sample mixture",
            "doc": "Prepare the named input bundle and choose a fresh --output-dir. Use a complete multi-barcode collated bundle with collation_manifest.bin and a matching two-column gene map. Native output is one combined alevin/ matrix with sample-prefixed row labels and sample_name in featureDump.txt. The advertised --multi-sample-output choice is inactive; separate/both do not generate per-sample matrices. Sample names must be unique and path-safe. Multi-barcode data execution remains unverified. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-multiple-samples",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the named input bundle and choose a fresh --output-dir. Use a complete multi-barcode collated bundle with collation_manifest.bin and a matching two-column gene map. Native output is one combined alevin/ matrix with sample-prefixed row labels and sample_name in featureDump.txt. The advertised --multi-sample-output choice is inactive; separate/both do not generate per-sample matrices. Sample names must be unique and path-safe. Multi-barcode data execution remains unverified. Values are examples, not defaults; prepare these resources before running. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. Check exit status and use a fresh output directory; incomplete streamed files or an older quant.json are not a successful current result. Use a matching fresh collate bundle, never mixed legacy .sz and new .rad/.chunkidx files. Reader concurrency is separate from --threads; see the input and thread prerequisites in this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/multi-collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/quant-multiple-samples"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "parsimony"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "multi_sample_output"
                    },
                    "value": "combined"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          },
          {
            "key": "molecule-records",
            "label": "Export auditable molecule records",
            "doc": "Prepare a matching 0.19 single-RNA collate bundle with ulen 1..32 and two-column transcript/gene mapping. Supply input-dir, tg-map, output-dir and resolution; enable dump-molecules. Inspect the ordinary gene matrix and Parquet together. No stdin; data must be real local resources. The current checks cover creation/framing only.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-molecule-records",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
                        "input": "dump_molecules"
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
                "doc": "Prepare a matching 0.19 single-RNA collate bundle with ulen 1..32 and two-column transcript/gene mapping. Supply input-dir, tg-map, output-dir and resolution; enable dump-molecules. Inspect the ordinary gene matrix and Parquet together. No stdin; data must be real local resources. The current checks cover creation/framing only. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/molecules"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "dump_molecules"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification",
              "molecules"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          },
          {
            "key": "corrected-umis",
            "label": "Apply cr-like Hamming-1 correction",
            "doc": "Use the same prepared spliced-only bundle with ulen 1..32. Supply cr-like-em and umi-edit-dist=1. Do not use a three-column USA map or prefer-ambig. This mode forces the effective tiny cutoff to zero. Read stderr, num_tiny_cell_resolved and actual matrix labels; raw quant_options.small_thresh is not always the effective threshold.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "num_bootstraps"
              },
              {
                "input": "init_uniform"
              },
              {
                "input": "summary_stat"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-corrected-umis",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
                        "input": "resolution"
                      },
                      "value": "cr-like-em"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_edit_dist"
                      },
                      "value": 1
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the same prepared spliced-only bundle with ulen 1..32. Supply cr-like-em and umi-edit-dist=1. Do not use a three-column USA map or prefer-ambig. This mode forces the effective tiny cutoff to zero. Read stderr, num_tiny_cell_resolved and actual matrix labels; raw quant_options.small_thresh is not always the effective threshold. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/t2g.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/corrected-umis"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "umi_edit_dist"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text. Without --quant-subset, quant normally starts four parallel RAD readers when a matching .rad and .chunkidx are present. The unmodeled native environment variable AF_RAD_READERS overrides that count; 0 or 1 disables parallel reading, and an absent or unparsable value uses 4. These readers are additional to the compute-worker budget controlled by --threads and can increase CPU or memory use. A barcode subset uses the filtered single-reader route. Missing sidecars use the single reader; truncated indexes or mismatched chunk count/end offset warn and fall back. This validation does not check every offset or content checksum: trust only the sidecar from the same completed collate run, not arbitrary or externally supplied indexes. This form does not set environment variables; for advanced CLI use, set AF_RAD_READERS explicitly in the native command environment. The stderr parallel RAD reader line identifies the engaged path; output row identities must still be read from quants_mat_rows.txt.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "quantification",
            "label": "Gene counts and provenance",
            "doc": "Creates <output-dir>/alevin/quants_mat.mtx, quants_mat_rows.txt, quants_mat_cols.txt; root featureDump.txt, quant.json and quant_cmd_info.json. Counts are cells by genes, or cells by 3*genes for USA; read quant.json usa_mode and column labels. Multi-sample rows are sample-prefixed when a collation manifest is present, and featureDump.txt has sample_name. Output files may replace existing ones. By default, cells with fewer than 100 RAD records use cr-like winner-take-all semantics regardless of --resolution. Supply --small-thresh 0 to disable this tiny-cell route. It also bypasses equivalence-class accumulation and bootstrap calculation for those cells. Inspect <output>/quant.json: quant_options.small_thresh, num_tiny_cell_resolved and tiny_cell_resolved_cell_numbers. The cell numbers are zero-based input-chunk indices, not guaranteed matrix-row indices or a sorted barcode list; output rows are assigned separately by workers. Use the actual quants_mat_rows.txt with matrix rows. alt_resolved_cell_numbers tracks a different oversized-graph fallback. This version streams count and bootstrap mean/variance entries and patches the Matrix Market nonzero header only on successful finalization. The size line can contain trailing spaces; entry/row order can vary with workers, so use row and column label files to compare numerical coordinates. Use a fresh writable output directory and check exit status: an I/O/read/finalization failure can leave partial files and does not create new success metadata, while an old quant.json in a reused directory can remain. Do not consume a partial matrix or infer success from an existing JSON file. Bounded output buffers are not a bound on total process RAM or evidence of a speedup. Use an internally consistent fresh collate bundle. New uncompressed and LZ4 data are both map.collated.rad, with the codec in the RAD header. A parseable collate.json is still required, but its compressed_output boolean no longer chooses the input file. If map.collated.rad.sz exists, quant initially selects the legacy whole-file Snappy stream. Never mix it with a new .rad and .chunkidx: later parallel-reader selection also inspects those paths and is not a safe mixed-format compatibility check.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/matrix_market.rs"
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
            "key": "equivalence",
            "label": "Equivalence-count export",
            "doc": "With --dump-eqclasses: <output-dir>/alevin/geqc_counts.mtx and gene_eqclass.txt.gz. Preserve matching quants_mat_rows.txt and quants_mat_cols.txt next to the matrix. Gene-level quant exports can be read by this version infer, including sample-prefixed rows. Set --small-thresh 0 to avoid missing equivalence counts for tiny-path cells. Probe exports use another feature axis and are not interchangeable; see quant-probe.",
            "kind": "side-effect",
            "quantity": "one-or-more",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
                    "input": "dump_eqclasses"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "bootstrap",
            "label": "Bootstrap summary matrices",
            "doc": "For positive bootstrap counts with supported input and nonempty estimates: <output-dir>/alevin/bootstraps_mean.mtx and bootstraps_var.mtx. Full per-replicate output is not supported even when --summary-stat is omitted. Matrix existence is data dependent; absence is not automatically a zero uncertainty estimate. Fast-path cells do not compute bootstrap estimates. All-tiny input can omit both files; mixed input can lack those rows. Set --small-thresh 0 to disable that bypass; other data-dependent limits still apply. Variance normalization differs by mode: --summary-stat uses E[x²]-E[x]² (division by the replicate count n); without that flag, the helper divides summed squared deviations by max(n-1, 1). Do not treat the two variance matrices as the same estimator. --init-uniform does not control replicate initialization in this version; no fixed-seed or bitwise reproducibility is promised. Mean and variance use the same streamed header finalization. A zero-variance matrix can validly contain only its banner and size line. When no positive bootstrap means are produced, both summary files are removed on successful completion.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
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
                  "op": "defined",
                  "ref": {
                    "input": "num_bootstraps"
                  }
                },
                {
                  "op": "gt",
                  "ref": {
                    "input": "num_bootstraps"
                  },
                  "value": 0
                }
              ]
            }
          },
          {
            "key": "molecules",
            "label": "Molecule records",
            "doc": "With --dump-molecules, <output-dir>/alevin/molecules.parquet contains cell_barcode, optional sample, rep_umi, n_umis, feature, candidate_features, reads and status (assigned, multi_gene or low_support). Feature labels are genes, also in probe mode; multi_gene can reflect several probes mapping to one gene. Do not use row count as an EM molecule estimate. Native framing/metadata checks do not decode rows.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ],
            "pathFrom": {
              "input": "output_dir"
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
                  "op": "eq",
                  "ref": {
                    "input": "dump_molecules"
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
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#infer",
      "label": "Infer from equivalence-class counts",
      "doc": "Infer gene or USA counts from an intact equivalence-count bundle. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status. Use the explicit executable token after taf-alevin-fry. The wrapper reconstructs shell command text; fixed profile encoders preserve spaces/apostrophes but reject control characters and unsupported shell transport text. Prefix leading-dash paths with ./ or use absolute paths. Examples need actual backend-visible resources and new writable output locations; no mapper, reference or biological data is bundled. Check exit status and raw files; failed runs can leave partial files. CWL validation does not execute form rules, and result cards are not automatic collectors. Native Mac synthetic checks, source checks and wrapper/compile checks are separate from packaged Linux/container, GUI and scientific validation.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "infer"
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
          "id": "count_mat",
          "type": [
            "null",
            "string"
          ],
          "label": "Equivalence-count matrix bundle",
          "doc": "Purpose: Read counts with their adjacent row and gene labels.\nValue: String path to Matrix Market coordinate real or integer general counts; the parent must retain quants_mat_rows.txt and quants_mat_cols.txt.\nIf omitted: Required.\nConditions: Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status. A string path preserves the companion-directory context rather than staging a lone matrix.\nExample: fixtures/eq-export/geqc_counts.mtx",
          "inputBinding": {
            "prefix": "--count-mat",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--count-mat",
            "origin": "local",
            "short": "-c"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "eq_labels",
          "type": [
            "null",
            "File"
          ],
          "label": "Gene equivalence-class labels",
          "doc": "Purpose: Read the matching equivalence-class gene-index definitions.\nValue: Readable gene_eqclass.txt.gz corresponding to the count matrix.\nIf omitted: Required.\nConditions: Counts, equivalence IDs and adjacent matrix labels must come from the same bundle. USA classes must use the matching three-state indexing.\nExample: fixtures/eq-export/gene_eqclass.txt.gz",
          "inputBinding": {
            "prefix": "--eq-labels",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--eq-labels",
            "origin": "local",
            "short": "-e"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "output_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Output directory",
          "doc": "Purpose: Choose where this operation writes its result family.\nValue: Writable directory path; created when needed.\nIf omitted: Required for data processing; help/version need no output directory.\nConditions: Use a fresh location, separate from inputs. Existing result files can be replaced; failure can leave partial files.\nExample: work/result",
          "inputBinding": {
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--output-dir",
            "origin": "local",
            "short": "-o"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "threads",
          "type": [
            "null",
            "long"
          ],
          "label": "Processing threads",
          "doc": "Purpose: Set the operation worker/decompression budget.\nValue: Unsigned 32-bit integer, measured in threads. Requests 0 and 1 are accepted and raised to 2.\nIf omitted: The native program uses max(2, available parallelism); failure to detect parallelism falls back to 2. No CWL default is injected.\nConditions: A request below 2 emits a warning and runs with 2. Available parallelism can reflect affinity or container quotas; the help value is machine dependent.\nExample: 2; this is an example, not a capacity recommendation.",
          "inputBinding": {
            "prefix": "--threads"
          },
          "taffish:cli": {
            "long": "--threads",
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "usa",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Interpret USA equivalence classes",
          "doc": "Purpose: Treat equivalence classes as spliced/unspliced/ambiguous states during inference.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Treat classes as ordinary gene classes.\nConditions: Enable only for a matched USA bundle. This does not convert ordinary gene classes to USA.\nExample: Enable --usa for this usage.",
          "inputBinding": {
            "prefix": "--usa"
          },
          "taffish:cli": {
            "long": "--usa",
            "origin": "local"
          }
        },
        {
          "id": "quant_subset",
          "type": [
            "null",
            "File"
          ],
          "label": "Cell barcode subset",
          "doc": "Purpose: Restrict inference by complete row name or cell barcode.\nValue: Text file with one row selector per line.\nIf omitted: Process all rows.\nConditions: A selector containing underscore matches the full row name; a bare barcode is matched against the part after the last underscore across samples. A trailing -1 on bare barcode is ignored. Empty or unknown-only subsets produce zero selected rows in checked synthetic cases. Use full names to retain sample identity. No generic content/encoding validator is provided by this form.\nExample: fixtures/rows-to-infer.txt containing sampleA_AAAAAAAAAAAAAAAA followed by LF for a matching prefixed row.",
          "inputBinding": {
            "prefix": "--quant-subset",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--quant-subset",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "use_mtx",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Compatibility matrix flag",
          "doc": "Purpose: Accept the legacy Matrix Market output flag.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Still output Matrix Market, the only supported matrix format.\nConditions: This flag does not select or repair the input scalar type; both supported input headers are read independently of it.\nExample: Enable --use-mtx for this usage.",
          "inputBinding": {
            "prefix": "--use-mtx"
          },
          "taffish:cli": {
            "long": "--use-mtx",
            "origin": "local"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Hidden --use-eds is not modeled because this removed format is explicitly rejected.",
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "count_mat"
              },
              {
                "input": "eq_labels"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "usa"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "use_mtx"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "count_mat"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "count_mat"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "eq_labels"
                  }
                },
                {
                  "op": "all",
                  "args": [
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
            "key": "threads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 4294967295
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
                    "input": "threads"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "gene-classes",
            "label": "Infer gene counts from a quant export",
            "doc": "Use a gene-level quant export with --small-thresh 0 and --dump-eqclasses. Supply count-mat, eq-labels and output-dir; omit usa. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "count_mat"
              },
              {
                "input": "eq_labels"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "usa"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-gene-classes",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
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
                          "input": "usa"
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
                "doc": "Use a gene-level quant export with --small-thresh 0 and --dump-eqclasses. Supply count-mat, eq-labels and output-dir; omit usa. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "count_mat"
                    },
                    "value": "fixtures/eq-export/geqc_counts.mtx"
                  },
                  {
                    "ref": {
                      "input": "eq_labels"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/eq-export/gene_eqclass.txt.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/inferred"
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
                "key": "legacy-output-flag",
                "doc": "Use the same intact gene-count bundle. The legacy --use-mtx switch leaves Matrix Market output unchanged; no stdin.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "count_mat"
                    },
                    "value": "fixtures/eq-export/geqc_counts.mtx"
                  },
                  {
                    "ref": {
                      "input": "eq_labels"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/eq-export/gene_eqclass.txt.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/inferred"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "use_mtx"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "inference"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ]
          },
          {
            "key": "integer-compatibility",
            "label": "Read an older integer count bundle",
            "doc": "Prepare an intact compatible integer-header gene-count bundle, not a header relabeling of fractional values. Signed i32 fallback values convert through f32; validate finite whole counts and dimensions. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "count_mat"
              },
              {
                "input": "eq_labels"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "usa"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-integer-compatibility",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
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
                          "input": "usa"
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
                "doc": "Prepare an intact compatible integer-header gene-count bundle, not a header relabeling of fractional values. Signed i32 fallback values convert through f32; validate finite whole counts and dimensions. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "count_mat"
                    },
                    "value": "fixtures/integer-eq/geqc_counts.mtx"
                  },
                  {
                    "ref": {
                      "input": "eq_labels"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/integer-eq/gene_eqclass.txt.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/integer-inferred"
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
            "results": [
              "stdout",
              "diagnostics",
              "inference"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ]
          },
          {
            "key": "usa-classes",
            "label": "Infer three-state gene counts",
            "doc": "Prepare an intact USA export with matching S/U/A indexing and labels, supply count-mat, eq-labels, output-dir and enable usa. Ordinary gene counts are not converted into USA by this flag. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "count_mat"
              },
              {
                "input": "eq_labels"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "usa"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-usa-classes",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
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
                        "input": "usa"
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
                "doc": "Prepare an intact USA export with matching S/U/A indexing and labels, supply count-mat, eq-labels, output-dir and enable usa. Ordinary gene counts are not converted into USA by this flag. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "count_mat"
                    },
                    "value": "fixtures/usa-eq/geqc_counts.mtx"
                  },
                  {
                    "ref": {
                      "input": "eq_labels"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/usa-eq/gene_eqclass.txt.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/usa-inferred"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "usa"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "inference"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ]
          },
          {
            "key": "sample-rows",
            "label": "Preserve sample-prefixed cell rows",
            "doc": "Use a gene-level multi-sample export with actual rows such as sampleA_AAAAAAAAAAAAAAAA and sampleB_AAAAAAAAAAAAAAAA. Keep prefixes and all companions. This version preserves names; do not strip prefixes and merge cells. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "count_mat"
              },
              {
                "input": "eq_labels"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "usa"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-sample-rows",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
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
                          "input": "usa"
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
                "doc": "Use a gene-level multi-sample export with actual rows such as sampleA_AAAAAAAAAAAAAAAA and sampleB_AAAAAAAAAAAAAAAA. Keep prefixes and all companions. This version preserves names; do not strip prefixes and merge cells. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "count_mat"
                    },
                    "value": "fixtures/multi-eq/geqc_counts.mtx"
                  },
                  {
                    "ref": {
                      "input": "eq_labels"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/multi-eq/gene_eqclass.txt.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/sample-inferred"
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
            "results": [
              "stdout",
              "diagnostics",
              "inference"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ]
          },
          {
            "key": "subset",
            "label": "Infer selected rows",
            "doc": "Prepare the matching multi-eq bundle and a list containing sampleA_AAAAAAAAAAAAAAAA followed by LF for a row that actually exists. Supply count-mat, eq-labels, output-dir and quant-subset. Full prefixed names select one sample; bare AAAAAAAAAAAAAAAA can select the same barcode in several samples. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "count_mat"
              },
              {
                "input": "eq_labels"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "usa"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-subset",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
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
                      "op": "defined",
                      "ref": {
                        "input": "quant_subset"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "usa"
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
                "doc": "Prepare the matching multi-eq bundle and a list containing sampleA_AAAAAAAAAAAAAAAA followed by LF for a row that actually exists. Supply count-mat, eq-labels, output-dir and quant-subset. Full prefixed names select one sample; bare AAAAAAAAAAAAAAAA can select the same barcode in several samples. Preserve geqc_counts.mtx, gene_eqclass.txt.gz, quants_mat_rows.txt and quants_mat_cols.txt from one gene-level quant export. Matrix rows are cells and columns are equivalence classes, not genes. Row strings are preserved, including sample prefixes; row-label count must equal matrix rows. Gene labels must match the equivalence feature axis. Numeric input must be finite nonnegative whole counts: native f32 rounding/u32 casts can accept fractions or convert negatives to zero. Do not use normalized expression. Probe eqclasses are not gene eqclasses: a feature-count mismatch is rejected, but equal-sized axes can pass and mislabel values. Check the actual original columns and eqclass definitions, not merely exit status. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "count_mat"
                    },
                    "value": "fixtures/multi-eq/geqc_counts.mtx"
                  },
                  {
                    "ref": {
                      "input": "eq_labels"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/multi-eq/gene_eqclass.txt.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/subset-inferred"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "quant_subset"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/rows-to-infer.txt"
                    }
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "inference"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Supply only --help. Do not combine query flags with data or malformed options; argument parsing may inspect data first.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "count_mat"
              },
              {
                "input": "eq_labels"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "usa"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Supply only --help. Do not combine query flags with data or malformed options; argument parsing may inspect data first. These resources and values are illustrative, not defaults or bundled data.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read tool version",
            "doc": "Use --version on alevin-fry infer. This release prints \"alevin-fry-infer 0.19.0\" on stdout. The query takes no input files.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "count_mat"
              },
              {
                "input": "eq_labels"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "usa"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set version to true and leave stdin unused. Read \"alevin-fry-infer 0.19.0\" on stdout.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
            ]
          },
          {
            "key": "inference",
            "label": "Inferred matrix and labels",
            "doc": "Writes quants_mat.mtx, quants_mat_rows.txt and quants_mat_cols.txt directly in --output-dir (no nested alevin/). Row strings are preserved; read the output labels with the numeric matrix because worker order can differ. USA interpretation requires --usa and a matched three-state bundle. Existing target files can be overwritten; use a fresh directory.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/infer.rs"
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
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#convert",
      "label": "Convert SAM/BAM to RNA RAD",
      "doc": "Convert transcript-coordinate tagged alignments, not FASTQ and not an ATAC coordinate alignment. The recognized input suffix determines the SAM versus BAM reader.\n\nPackaging 0.19.0-r1 runs upstream alevin-fry 0.19.0. Use the explicit alevin-fry token after taf-alevin-fry so --help/--version reach the upstream program, not the wrapper controls. The wrapper reconstructs shell command text; the fixed profile encoders preserve spaces and apostrophes but reject NUL, CR, LF, unpaired surrogates, semicolon, ampersand, pipe, angle brackets, backticks and dollar-open-parenthesis. Use ./ or an absolute path for leading-dash filenames. Examples are illustrative local resources, not bundled inputs or defaults. Input contents, companion files, writable destinations and available memory need runtime checks. Use fresh output locations: files may be replaced and failures can leave partial output. No mapper, genome/transcript reference or barcode database is bundled. Source review and limited native macOS arm64 synthetic checks do not establish packaged Linux/container, GUI or scientific validity. CWL validation does not execute TAFFISH form rules; result cards are not automatic file collectors.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "convert"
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
          "id": "bam",
          "type": [
            "null",
            "File"
          ],
          "label": "Tagged transcript alignment",
          "doc": "Purpose: Convert query-name-grouped alignments to RNA RAD.\nValue: Readable .sam/.SAM or .bam/.BAM file with transcript references, CR cell-barcode and UR UMI tags.\nIf omitted: Required for conversion.\nConditions: Records for each read must be adjacent; unmapped and supplementary alignments are skipped. For --filter_best each retained alignment needs an integer AS tag. Genome-coordinate ATAC BAM is not this input.\nExample: fixtures/reads.sam",
          "inputBinding": {
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--bam",
            "origin": "local",
            "short": "-b"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "threads",
          "type": [
            "null",
            "long"
          ],
          "label": "Processing threads",
          "doc": "Purpose: Set the operation worker/decompression budget.\nValue: Unsigned 32-bit integer, measured in threads. Requests 0 and 1 are accepted and raised to 2.\nIf omitted: The native program uses max(2, available parallelism); failure to detect parallelism falls back to 2. No CWL default is injected.\nConditions: A request below 2 emits a warning and runs with 2. Available parallelism can reflect affinity or container quotas; the help value is machine dependent.\nExample: 2; this is an example, not a capacity recommendation.",
          "inputBinding": {
            "prefix": "--threads"
          },
          "taffish:cli": {
            "long": "--threads",
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "filter_best",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Keep highest alignment scores",
          "doc": "Purpose: Retain only alignments tied for the highest AS score of each read.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Keep all eligible alignments for each grouped read.\nConditions: Requires integer AS tags; missing scores fail. This filters alignments, not whole cells.\nExample: Enable --filter_best for this usage.",
          "inputBinding": {
            "prefix": "--filter_best"
          },
          "taffish:cli": {
            "long": "--filter_best",
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "output",
          "type": [
            "null",
            "string"
          ],
          "label": "Output RAD file",
          "doc": "Purpose: Write the converted RNA RAD stream.\nValue: Writable file path, normally map.rad inside its own mapping directory.\nIf omitted: Required for conversion.\nConditions: The parent is created. An existing output file is removed before input parsing; use a different fresh path from the input. No unmapped barcode count file is produced by this converter.\nExample: work/map/map.rad",
          "inputBinding": {
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--output",
            "origin": "local",
            "short": "-o"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "threads"
              },
              {
                "input": "filter_best"
              },
              {
                "input": "output"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bam"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output"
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
            "key": "threads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 4294967295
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
                    "input": "threads"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "tagged-alignment",
            "label": "Convert all eligible SAM/BAM alignments",
            "doc": "Prepare query-name-grouped transcript-coordinate SAM/BAM with CR and UR tags. Set --bam and --output; threads are optional. This example requests two threads. The RAD file goes to the named path, ready for view or RNA permit-list generation. No stdin is used.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "threads"
              },
              {
                "input": "filter_best"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-tagged-alignment",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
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
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare query-name-grouped transcript-coordinate SAM/BAM with CR and UR tags. Set --bam and --output; threads are optional. This example requests two threads. The RAD file goes to the named path, ready for view or RNA permit-list generation. No stdin is used. Values are examples, not defaults; prepare these resources before running.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/reads.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "work/map/map.rad"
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
            "results": [
              "stdout",
              "diagnostics",
              "rad"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
            ]
          },
          {
            "key": "best-alignments",
            "label": "Keep only best-scoring alignments",
            "doc": "Prepare the same tagged transcript alignment with integer AS tags on each retained record. Set --bam, --output and enable --filter_best. Tied best scores are kept; this does not perform barcode filtering. Output is a new RAD file.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "threads"
              },
              {
                "input": "filter_best"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-best-alignments",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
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
                        "input": "filter_best"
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
                "doc": "Prepare the same tagged transcript alignment with integer AS tags on each retained record. Set --bam, --output and enable --filter_best. Tied best scores are kept; this does not perform barcode filtering. Output is a new RAD file. Values are examples, not defaults; prepare these resources before running.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/scored.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "work/best/map.rad"
                  },
                  {
                    "ref": {
                      "input": "filter_best"
                    },
                    "value": true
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
            "results": [
              "stdout",
              "diagnostics",
              "rad"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "threads"
              },
              {
                "input": "filter_best"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "bam"
              },
              {
                "input": "threads"
              },
              {
                "input": "filter_best"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
            ]
          },
          {
            "key": "rad",
            "label": "Converted RAD file",
            "doc": "Creates parent directories and replaces --output before parsing input. Failure may leave an empty/partial file. Only this RAD file is created; downstream collate can warn about a missing unmapped_bc_count.bin and treat those counts as zero.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/convert.rs"
            ],
            "pathFrom": {
              "input": "output"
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
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#view",
      "label": "View RNA RAD text",
      "doc": "Inspect compatible short-RNA RAD records on stdout; this is not a header-only switch or general RAD schema validator.\n\nPackaging 0.19.0-r1 runs upstream alevin-fry 0.19.0. Use the explicit alevin-fry token after taf-alevin-fry so --help/--version reach the upstream program, not the wrapper controls. The wrapper reconstructs shell command text; the fixed profile encoders preserve spaces and apostrophes but reject NUL, CR, LF, unpaired surrogates, semicolon, ampersand, pipe, angle brackets, backticks and dollar-open-parenthesis. Use ./ or an absolute path for leading-dash filenames. Examples are illustrative local resources, not bundled inputs or defaults. Input contents, companion files, writable destinations and available memory need runtime checks. Use fresh output locations: files may be replaced and failures can leave partial output. No mapper, genome/transcript reference or barcode database is bundled. Source review and limited native macOS arm64 synthetic checks do not establish packaged Linux/container, GUI or scientific validity. CWL validation does not execute TAFFISH form rules; result cards are not automatic file collectors.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "view"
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
          "id": "rad",
          "type": [
            "null",
            "File"
          ],
          "label": "RNA RAD file",
          "doc": "Purpose: Display RNA RAD records as readable text.\nValue: Readable compatible single-cell RNA RAD file.\nIf omitted: Required for viewing.\nConditions: This viewer is not a general validator for all ATAC, multi-barcode or long-read RAD layouts. Use the compatible converted short-RNA fixture shown here.\nExample: fixtures/map/map.rad",
          "inputBinding": {
            "prefix": "--rad",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--rad",
            "origin": "local",
            "short": "-r"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "header",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Include reference header",
          "doc": "Purpose: Prepend RAD reference/header information to the text display.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Print record text without the header.\nConditions: This adds a header; it does not request header-only output.\nExample: Enable --header for this usage.",
          "inputBinding": {
            "prefix": "--header"
          },
          "taffish:cli": {
            "long": "--header",
            "origin": "local",
            "short": "-H"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "rad"
              },
              {
                "input": "header"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "rad"
                  }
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
          }
        ],
        "scenarios": [
          {
            "key": "records",
            "label": "View RNA records",
            "doc": "Supply --rad for compatible short-RNA RAD. Omit --header for record text alone. Text goes to stdout; no RAD file is rewritten.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "rad"
              },
              {
                "input": "header"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-records",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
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
                          "input": "header"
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
                "doc": "Supply --rad for compatible short-RNA RAD. Omit --header for record text alone. Text goes to stdout; no RAD file is rewritten. Values are examples, not defaults; prepare these resources before running.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "rad"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/map/map.rad"
                    }
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ]
          },
          {
            "key": "header-and-records",
            "label": "View header and records",
            "doc": "Supply --rad for compatible short-RNA RAD. Enable --header to include reference information before the records; records are still printed. Text goes to stdout; no RAD file is rewritten.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "rad"
              },
              {
                "input": "header"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-header-and-records",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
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
                        "input": "header"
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
                "doc": "Supply --rad for compatible short-RNA RAD. Enable --header to include reference information before the records; records are still printed. Text goes to stdout; no RAD file is rewritten. Values are examples, not defaults; prepare these resources before running.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "rad"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/map/map.rad"
                    }
                  },
                  {
                    "ref": {
                      "input": "header"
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "rad"
              },
              {
                "input": "header"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "rad"
              },
              {
                "input": "header"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/collate.rs"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#atac",
      "label": "ATAC commands",
      "doc": "For compatible piscem scATAC map.rad, run generate-permit-list and then sort. Sort produces coordinate-ordered BED and collapses identical hits itself. The still callable collate and deduplicate subcommands are hidden and provisional in this release, outside this supported pipeline and not modeled here. Bare atac logs entry and exits successfully without processing; use --help for navigation. These are not the RNA RAD commands.\n\nPackaging 0.19.0-r1 runs upstream alevin-fry 0.19.0. Use the explicit alevin-fry token after taf-alevin-fry so --help/--version reach the upstream program, not the wrapper controls. The wrapper reconstructs shell command text; the fixed profile encoders preserve spaces and apostrophes but reject NUL, CR, LF, unpaired surrogates, semicolon, ampersand, pipe, angle brackets, backticks and dollar-open-parenthesis. Use ./ or an absolute path for leading-dash filenames. Examples are illustrative local resources, not bundled inputs or defaults. Input contents, companion files, writable destinations and available memory need runtime checks. Use fresh output locations: files may be replaced and failures can leave partial output. No mapper, genome/transcript reference or barcode database is bundled. Source review and limited native macOS arm64 synthetic checks do not establish packaged Linux/container, GUI or scientific validity. CWL validation does not execute TAFFISH form rules; result cards are not automatic file collectors. Use #atac-version to read the upstream version.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "atac"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
      },
      "taffish:verification": [],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#atac-generate-permit-list",
            "#atac-sort"
          ]
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Command options",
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
            "label": "Read command help",
            "doc": "No data input. Enable --help; the option table shows the subcommands listed as navigation targets. Choose one according to its input preparation and result description.",
            "level": "basic",
            "kind": "navigation",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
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
                "doc": "No data input. Enable --help; the option table shows the subcommands listed as navigation targets. Choose one according to its input preparation and result description. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/run.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/run.rs"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#atac-generate-permit-list",
      "label": "Generate ATAC cell permit list",
      "doc": "Filter/correct ATAC cell barcodes and prepare metadata for the supported sort pipeline. Only the unfiltered external whitelist route is public in this version.\n\nPackaging 0.19.0-r1 runs upstream alevin-fry 0.19.0. Use the explicit alevin-fry token after taf-alevin-fry so --help/--version reach the upstream program, not the wrapper controls. The wrapper reconstructs shell command text; the fixed profile encoders preserve spaces and apostrophes but reject NUL, CR, LF, unpaired surrogates, semicolon, ampersand, pipe, angle brackets, backticks and dollar-open-parenthesis. Use ./ or an absolute path for leading-dash filenames. Examples are illustrative local resources, not bundled inputs or defaults. Input contents, companion files, writable destinations and available memory need runtime checks. Use fresh output locations: files may be replaced and failures can leave partial output. No mapper, genome/transcript reference or barcode database is bundled. Source review and limited native macOS arm64 synthetic checks do not establish packaged Linux/container, GUI or scientific validity. CWL validation does not execute TAFFISH form rules; result cards are not automatic file collectors. This version fails if no barcodes are retained, potentially after writing metadata. A metadata file alone is not proof of success; orientation hints are conditional on observed mapped read support.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "atac",
        "generate-permit-list"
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
          "id": "input",
          "type": [
            "null",
            "Directory"
          ],
          "label": "ATAC mapping directory",
          "doc": "Purpose: Read compatible piscem scATAC map.rad.\nValue: Existing directory with ATAC RAD and corresponding metadata.\nIf omitted: Required.\nConditions: RNA convert output does not substitute for an ATAC RAD producer. Keep all mapping companions.\nExample: fixtures/atac-map",
          "inputBinding": {
            "prefix": "--input",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--input",
            "origin": "local",
            "short": "-i"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "output_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Output directory",
          "doc": "Purpose: Choose where this operation writes its result family.\nValue: Writable directory path; created when needed.\nIf omitted: Required for data processing; help/version need no output directory.\nConditions: Use a fresh location, separate from inputs. Existing result files can be replaced; failure can leave partial files.\nExample: work/result",
          "inputBinding": {
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--output-dir",
            "origin": "local",
            "short": "-o"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "threads",
          "type": [
            "null",
            "long"
          ],
          "label": "Processing threads",
          "doc": "Purpose: Set the operation worker/decompression budget.\nValue: Unsigned 32-bit integer, measured in threads. Requests 0 and 1 are accepted and raised to 2.\nIf omitted: The native program uses max(2, min(8, available parallelism)); failure to detect parallelism falls back to 2. No CWL default is injected.\nConditions: A request below 2 emits a warning and runs with 2. Available parallelism can reflect affinity or container quotas; the help value is machine dependent.\nExample: 2; this is an example, not a capacity recommendation.",
          "inputBinding": {
            "prefix": "--threads"
          },
          "taffish:cli": {
            "long": "--threads",
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "unfiltered_pl",
          "type": [
            "null",
            "File"
          ],
          "label": "ATAC barcode whitelist",
          "doc": "Purpose: Select and correct barcodes against an external possible-cell list.\nValue: Plain barcode text: exactly one equal-length DNA cell barcode of 1 through 32 bases per line, with no header or extra columns; match the protocol and read-barcode length.\nIf omitted: Required; this ATAC CLI has no knee/force/filtered-list alternative.\nConditions: Choose --permit-bc-ori to match the whitelist relative to read barcodes. A separately prepared helper member is supplied explicitly as ROOT/ID/allowlist.txt; there is no automatic lookup. The helper accepts uniform A/C/G/T/N lists up to 128 bases and does not validate this processing mode or assay compatibility; check the actual GPL barcode constraints separately.\nExample: fixtures/atac-barcodes.txt",
          "inputBinding": {
            "prefix": "--unfiltered-pl",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--unfiltered-pl",
            "origin": "local",
            "short": "-u"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "min_reads",
          "type": [
            "null",
            "long"
          ],
          "label": "Minimum exact read support",
          "doc": "Purpose: Retain whitelist barcodes meeting this many exact read observations.\nValue: Read-count threshold at least 1.\nIf omitted: Use 10.\nConditions: This is reads, not UMIs/fragments after deduplication. Both RNA and ATAC unfiltered-list commands explicitly reject 0 before processing.\nExample: 1",
          "inputBinding": {
            "prefix": "--min-reads"
          },
          "taffish:cli": {
            "long": "--min-reads",
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "permit_bc_ori",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fw",
                "rc"
              ]
            }
          ],
          "label": "Whitelist barcode orientation",
          "doc": "Purpose: Choose how whitelist barcode strings correspond to mapped read barcodes.\nValue: fw uses forward orientation; rc uses the reverse-complement orientation.\nIf omitted: Use rc.\nConditions: Choose from the mapping protocol. This is barcode orientation, not genomic fragment strand.\nExample: fw",
          "inputBinding": {
            "prefix": "--permit-bc-ori"
          },
          "taffish:cli": {
            "long": "--permit-bc-ori",
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "cell_bc_correction",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "unique",
                "frequency"
              ]
            }
          ],
          "label": "Cell-barcode correction policy",
          "doc": "Purpose: Resolve non-exact observed cell barcodes against retained canonical targets after the selected cell filtering step.\nValue: unique accepts only one distinct canonical target; frequency scores targets using frozen exact source counts plus a pseudocount of one per source. Exact permitted sources always win.\nIf omitted: Use unique.\nConditions: frequency requires its best target to meet --cell-bc-confidence; equal scores are resolved by packed target order. This is a read-count heuristic, not an error probability calibrated from base qualities. GPL freezes decisions for later processing in correction_plan.bin.\nExample: frequency; see the frequency-policy supplementary example.",
          "inputBinding": {
            "prefix": "--cell-bc-correction"
          },
          "taffish:cli": {
            "long": "--cell-bc-correction",
            "origin": "local"
          }
        },
        {
          "id": "cell_bc_neighborhood",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "hamming-1",
                "substitution-or-shift-1",
                "edit-1"
              ]
            }
          ],
          "label": "Cell-barcode neighborhood",
          "doc": "Purpose: Choose which nearby retained cell barcodes are considered for correction.\nValue: hamming-1 means one substitution; substitution-or-shift-1 adds fixed-length one-base shifts that drop a base at one end and admit one at the other. edit-1 is an alias for substitution-or-shift-1, not general Levenshtein distance.\nIf omitted: Resolve to hamming-1.\nConditions: Corrected and observed cell barcodes must have the same supported length of 1 through 32 bases and match the producer orientation; this is separate from sample-barcode length. Shift-aware frequency correction warns that it is an abundance heuristic. Choosing this policy does not change the alignment-orientation filter.\nExample: hamming-1 in the frequency-policy supplementary example.",
          "inputBinding": {
            "prefix": "--cell-bc-neighborhood"
          },
          "taffish:cli": {
            "long": "--cell-bc-neighborhood",
            "origin": "local"
          }
        },
        {
          "id": "cell_bc_confidence",
          "type": [
            "null",
            "string"
          ],
          "label": "Cell-correction confidence threshold",
          "doc": "Purpose: Set the minimum winning frequency weight fraction for cell-barcode frequency correction.\nValue: Text representing a number from 0 through 1: decimal with a leading integer part and at most 18 fractional digits, or an exact unsigned numerator/denominator fraction with nonzero denominator. Native integers are u64; no exponent notation. Keep this as text to preserve exact fractions.\nIf omitted: Use 0.90 (9/10).\nConditions: Effective only with cell-bc-correction=frequency; unique still parses the value but does not use the threshold. Native parsing checks numeric range, precision and fraction validity; the form checks only nonempty text. Threshold acceptance is inclusive.\nExample: \"9/10\" for the ATAC frequency-policy example.",
          "inputBinding": {
            "prefix": "--cell-bc-confidence",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--cell-bc-confidence",
            "origin": "local"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Confidence is exact decimal/fraction text; full numeric grammar/range remains native. ATAC data execution is not established by RNA synthetic probes.",
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "permit_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/cellfilter.rs"
            ],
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
                  "op": "all",
                  "args": [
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
                {
                  "op": "defined",
                  "ref": {
                    "input": "unfiltered_pl"
                  }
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
            "key": "atac-minimum",
            "severity": "error",
            "doc": "ATAC unfiltered-list processing requires minimum reads at least 1.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/run.rs"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_reads"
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
                    "input": "min_reads"
                  }
                }
              ]
            }
          },
          {
            "key": "threads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/cellfilter.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 4294967295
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
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "min_reads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/cellfilter.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "min_reads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "min_reads"
                  },
                  "value": 9223372036854775807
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
                    "input": "min_reads"
                  }
                }
              ]
            }
          },
          {
            "key": "cell-confidence-nonempty",
            "severity": "error",
            "doc": "An explicitly supplied confidence must contain a native decimal or fraction; full parsing remains native.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "cell_bc_confidence"
              },
              "value": ""
            },
            "when": {
              "op": "defined",
              "ref": {
                "input": "cell_bc_confidence"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "whitelist",
            "label": "Generate an ATAC permit list",
            "doc": "Prepare compatible piscem ATAC map.rad in --input, a protocol-matched --unfiltered-pl file and a fresh --output-dir. These three options are required. This forward-oriented demonstration explicitly overrides the native rc default; it is not an assay recommendation. Permit files and sorting bin metadata go under the output directory. Actual ATAC data processing has not been executed in this descriptor audit.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "permit_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-whitelist",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/cellfilter.rs"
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
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare compatible piscem ATAC map.rad in --input, a protocol-matched --unfiltered-pl file and a fresh --output-dir. These three options are required. This forward-oriented demonstration explicitly overrides the native rc default; it is not an assay recommendation. Permit files and sorting bin metadata go under the output directory. Actual ATAC data processing has not been executed in this descriptor audit. Values are examples, not defaults; prepare these resources before running.",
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
                      "class": "Directory",
                      "location": "fixtures/atac-map"
                    }
                  },
                  {
                    "ref": {
                      "input": "unfiltered_pl"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/atac-barcodes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/atac-permit"
                  },
                  {
                    "ref": {
                      "input": "permit_bc_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "min_reads"
                    },
                    "value": 1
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
                "key": "frequency-policy",
                "doc": "Choose cell frequency correction explicitly, with the ATAC threshold supplied as an exact fraction. Prepare compatible piscem ATAC map.rad in --input, a protocol-matched --unfiltered-pl file and a fresh --output-dir. These three options are required. This forward-oriented demonstration explicitly overrides the native rc default; it is not an assay recommendation. Permit files and sorting bin metadata go under the output directory. Actual ATAC data processing has not been executed in this descriptor audit. These explicit policy values are examples, not assay recommendations or defaults.",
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
                      "class": "Directory",
                      "location": "fixtures/atac-map"
                    }
                  },
                  {
                    "ref": {
                      "input": "unfiltered_pl"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/atac-barcodes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/atac-permit-frequency"
                  },
                  {
                    "ref": {
                      "input": "permit_bc_ori"
                    },
                    "value": "fw"
                  },
                  {
                    "ref": {
                      "input": "min_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "cell_bc_correction"
                    },
                    "value": "frequency"
                  },
                  {
                    "ref": {
                      "input": "cell_bc_neighborhood"
                    },
                    "value": "hamming-1"
                  },
                  {
                    "ref": {
                      "input": "cell_bc_confidence"
                    },
                    "value": "9/10"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "atac-permit"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/cellfilter.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "permit_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "unfiltered_pl"
              },
              {
                "input": "min_reads"
              },
              {
                "input": "permit_bc_ori"
              },
              {
                "input": "cell_bc_correction"
              },
              {
                "input": "cell_bc_neighborhood"
              },
              {
                "input": "cell_bc_confidence"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/cellfilter.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/cellfilter.rs"
            ]
          },
          {
            "key": "atac-permit",
            "label": "ATAC permit and bin metadata",
            "doc": "Writes correction_plan.bin, permit_freq.bin, permit_map.bin, generate_permit_list.json and bin_lens.bin/bin_recs.bin under --output-dir. Keep all matching files for sort. Read gpl_options.cell_bc_correction, resolved_cell_bc_neighborhood, resolved_cell_bc_confidence and correction_stats in generate_permit_list.json with final frequencies; default ATAC confidence is 9/10, distinct from RNA 39/40. This implementation does not write bcmap.bin. Files may be replaced. Source-derived ATAC results; ATAC data execution remains unverified.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/cellfilter.rs"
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
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#atac-sort",
      "label": "ATAC sort",
      "doc": "Coordinate-sort ATAC records, collapse identical reference/start/length/barcode hits, write multiplicity in the fifth BED column and discard fragments of length >=2000. This is not peak calling; barcode orientation comes from permit metadata. ATAC sort consumes the matching correction_plan.bin without redoing policy selection. If absent it explicitly falls back to permit_map.bin with a warning; a present invalid or unsupported plan is an error. Keep the original mapping and complete GPL/bin artifacts together.\n\nPackaging 0.19.0-r1 runs upstream alevin-fry 0.19.0. Use the explicit alevin-fry token after taf-alevin-fry so --help/--version reach the upstream program, not the wrapper controls. The wrapper reconstructs shell command text; the fixed profile encoders preserve spaces and apostrophes but reject NUL, CR, LF, unpaired surrogates, semicolon, ampersand, pipe, angle brackets, backticks and dollar-open-parenthesis. Use ./ or an absolute path for leading-dash filenames. Examples are illustrative local resources, not bundled inputs or defaults. Input contents, companion files, writable destinations and available memory need runtime checks. Use fresh output locations: files may be replaced and failures can leave partial output. No mapper, genome/transcript reference or barcode database is bundled. Source review and limited native macOS arm64 synthetic checks do not establish packaged Linux/container, GUI or scientific validity. CWL validation does not execute TAFFISH form rules; result cards are not automatic file collectors.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "atac",
        "sort"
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
          "id": "input_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Writable permit directory",
          "doc": "Purpose: Read permit metadata and write processed results into the same directory.\nValue: Existing writable output directory from the matching ATAC generate-permit-list.\nIf omitted: Required.\nConditions: This is a path string to preserve in-place writes; a CWL runner does not stage it. Use a private writable copy when retaining previous results. ATAC sort consumes the matching correction_plan.bin without redoing policy selection. If absent it explicitly falls back to permit_map.bin with a warning; a present invalid or unsupported plan is an error. Keep the original mapping and complete GPL/bin artifacts together.\nExample: work/atac-permit",
          "inputBinding": {
            "prefix": "--input-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--input-dir",
            "origin": "local",
            "short": "-i"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "rad_dir",
          "type": [
            "null",
            "Directory"
          ],
          "label": "Original mapping directory",
          "doc": "Purpose: Read the original uncollated map.rad corresponding to these permit lists.\nValue: Existing directory containing matching map.rad and the required original unmapped_bc_count.bin.\nIf omitted: Required.\nConditions: Do not substitute the collated output or an unrelated mapping run. The full directory must remain accessible to the backend. Missing unmapped_bc_count.bin causes the ATAC helper to panic; the RNA missing-file fallback does not apply.\nExample: fixtures/atac-map",
          "inputBinding": {
            "prefix": "--rad-dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--rad-dir",
            "origin": "local",
            "short": "-r"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "threads",
          "type": [
            "null",
            "long"
          ],
          "label": "Processing threads",
          "doc": "Purpose: Set the operation worker/decompression budget.\nValue: Unsigned 32-bit integer, measured in threads. Requests 0 and 1 are accepted and raised to 2.\nIf omitted: The native program uses max(2, min(16, available parallelism)); failure to detect parallelism falls back to 2. No CWL default is injected.\nConditions: A request below 2 emits a warning and runs with 2. Available parallelism can reflect affinity or container quotas; the help value is machine dependent.\nExample: 2; this is an example, not a capacity recommendation.",
          "inputBinding": {
            "prefix": "--threads"
          },
          "taffish:cli": {
            "long": "--threads",
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "compress",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Compress processed output",
          "doc": "Purpose: Compress the output artifact using the format stated for this command.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Write an uncompressed result.\nConditions: This ATAC sort flag uses gzip .bed.gz. RNA collate in this version instead accepts a per-chunk codec and writes .rad; these are different formats and option types.\nExample: Enable --compress for this usage.",
          "inputBinding": {
            "prefix": "--compress"
          },
          "taffish:cli": {
            "long": "--compress",
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "max_records",
          "type": [
            "null",
            "long"
          ],
          "label": "In-memory read-record budget",
          "doc": "Purpose: Limit the approximate records held per processing pass/bucket.\nValue: Unsigned 32-bit record count, not bytes. Use a positive budget suited to input size.\nIf omitted: Use 30000000.\nConditions: This is approximate; whole genomic bins (100000-base bins in this release) are assigned to buckets and can exceed the budget. Small budgets add passes/temporary files. It is not a strict RAM limit.\nExample: 100",
          "inputBinding": {
            "prefix": "--max-records"
          },
          "taffish:cli": {
            "long": "--max-records",
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "max_records"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_dir"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "input_dir"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "rad_dir"
                  }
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
            "key": "threads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 4294967295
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
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "max_records-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "max_records"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "max_records"
                  },
                  "value": 4294967295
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
                    "input": "max_records"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "plain",
            "label": "Sort ATAC genomic coordinates",
            "doc": "Required: writable --input-dir from ATAC permit-list generation and its original --rad-dir. Coordinate-sort ATAC records, collapse identical reference/start/length/barcode hits, write multiplicity in the fifth BED column and discard fragments of length >=2000. The barcode orientation is inherited from permit generation. This is not peak calling. The separate collate/deduplicate route is hidden and provisional; this supported sort route already collapses identical hits. Omit --compress. Results are written in place under --input-dir as map.bed. Keep associated metadata. ATAC execution is unverified. The original mapping directory must include unmapped_bc_count.bin; it is not optional for this ATAC route.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "max_records"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-plain",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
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
                          "input": "compress"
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
                "doc": "Required: writable --input-dir from ATAC permit-list generation and its original --rad-dir. Coordinate-sort ATAC records, collapse identical reference/start/length/barcode hits, write multiplicity in the fifth BED column and discard fragments of length >=2000. The barcode orientation is inherited from permit generation. This is not peak calling. The separate collate/deduplicate route is hidden and provisional; this supported sort route already collapses identical hits. Omit --compress. Results are written in place under --input-dir as map.bed. Keep associated metadata. ATAC execution is unverified. Values are examples, not defaults; prepare these resources before running. The original mapping directory must include unmapped_bc_count.bin; it is not optional for this ATAC route.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": "work/atac-permit"
                  },
                  {
                    "ref": {
                      "input": "rad_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/atac-map"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "max_records"
                    },
                    "value": 100
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "atac-result"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
            ]
          },
          {
            "key": "compressed",
            "label": "Sort ATAC genomic coordinates with compression",
            "doc": "Required: writable --input-dir from ATAC permit-list generation and its original --rad-dir. Coordinate-sort ATAC records, collapse identical reference/start/length/barcode hits, write multiplicity in the fifth BED column and discard fragments of length >=2000. The barcode orientation is inherited from permit generation. This is not peak calling. The separate collate/deduplicate route is hidden and provisional; this supported sort route already collapses identical hits. Enable --compress. Results are written in place under --input-dir as map.bed.gz. Keep associated metadata. ATAC execution is unverified. The original mapping directory must include unmapped_bc_count.bin; it is not optional for this ATAC route.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "max_records"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-compressed",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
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
                        "input": "compress"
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
                "doc": "Required: writable --input-dir from ATAC permit-list generation and its original --rad-dir. Coordinate-sort ATAC records, collapse identical reference/start/length/barcode hits, write multiplicity in the fifth BED column and discard fragments of length >=2000. The barcode orientation is inherited from permit generation. This is not peak calling. The separate collate/deduplicate route is hidden and provisional; this supported sort route already collapses identical hits. Enable --compress. Results are written in place under --input-dir as map.bed.gz. Keep associated metadata. ATAC execution is unverified. Values are examples, not defaults; prepare these resources before running. The original mapping directory must include unmapped_bc_count.bin; it is not optional for this ATAC route.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": "work/atac-permit"
                  },
                  {
                    "ref": {
                      "input": "rad_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/atac-map"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "max_records"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "atac-result"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "max_records"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --help; stdout shows the options for this command. It has no child analysis subcommands; return to the root or ATAC navigation entry to choose another operation. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "rad_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "compress"
              },
              {
                "input": "max_records"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
            ]
          },
          {
            "key": "atac-result",
            "label": "In-place ATAC sort outputs",
            "doc": "Writes map.bed (or map.bed.gz with gzip compression) and sort.json plus unmapped_bc_count_collated.bin under --input-dir, using bin_lens.bin/bin_recs.bin from permit generation. Temporary bucket/BED parts may remain on failure. The hidden provisional deduplicate route also uses map.bed; keep separate working copies if investigating that route. Existing result files may be replaced. Sort also collapses identical (reference, start, fragment length, cell barcode) hits, writes their multiplicity in the fifth BED column and drops fragments of length >=2000. It inherits barcode orientation from generate_permit_list.json. Coordinates are taken directly from the RAD start and fragment length. ATAC sort consumes the matching correction_plan.bin without redoing policy selection. If absent it explicitly falls back to permit_map.bin with a warning; a present invalid or unsupported plan is an error. Keep the original mapping and complete GPL/bin artifacts together.",
            "kind": "side-effect",
            "quantity": "one-or-more",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/sort.rs"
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
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "id": "#allowlist",
      "label": "Allowlist preparation and verification",
      "doc": "Choose prepare to import an authorized local resource or inspect its inputs; choose verify to check an existing member without modifying it. No data are required to read help.\n\nUse the explicit executable token: taf-alevin-fry alevin-fry-allowlist. This is an offline packaged helper, not the upstream alevin-fry executable. It manages one local allowlist member, does not choose chemistry or change upstream argv, and has no resource auto-discovery. Supply a prepared member explicitly to generate-permit-list --unfiltered-pl. The helper format check can accept lists unsuitable for that processing command. Examples do not supply resources or grant rights. Parent selection, filesystem integrity and group authorization require the actual environment. The current evidence executes the unmodified script on macOS with existing GNU utilities and temporary owned fixtures; it does not prove the packaged Linux image, backend access policy, production site sharing or scientific compatibility. The same fixed wrapper encoding restrictions as the upstream entries apply. Only stdout is automatically collected; resource effects are result cards, not CWL output collectors.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry-allowlist"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read allowlist helper help",
          "doc": "Purpose: Print the shared prepare/verify usage text and return success.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue the selected mode; a bare helper invocation also prints help and exits zero.\nConditions: Help is processed during option parsing before resource checks. Supply it alone for a predictable query. This helper has no --version or help subcommand.\nExample: Enable --help for the stated task.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These documented usages do not consume stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Shared usage text, preparation summary or a verified/prepared path; CWL captures it in report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors are diagnostic text; check exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Every documented option in this helper mode is modeled; native ID/SHA/source grammar, file contents, symlink identity, permissions and free-space checks remain runtime conditions. Duplicate option tokens are not represented; the native parser retains the last value."
        ],
        "missingOutputs": [
          "Only stdout is collected; resource members, locks, staging and permissions are described without executable output collection."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
      },
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#allowlist-prepare",
            "#allowlist-verify"
          ]
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Helper options",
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
            "label": "Read helper commands",
            "doc": "Enable --help alone and choose prepare or verify from the printed usage; there is no helper version query.",
            "level": "basic",
            "kind": "navigation",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable --help alone and choose prepare or verify from the printed usage; there is no helper version query. Values describe this example only; they are not defaults or an authorization.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Helper standard output",
            "doc": "Usage, planned/input summary, prepared/already-complete/verified text goes to stdout. A CWL runner captures report.txt.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Helper errors",
            "doc": "Inspect stderr and exit status. Unknown root mode exits 2; validation and operational errors fail without authorizing a repair.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      },
      "taffish:verification": []
    },
    {
      "class": "CommandLineTool",
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "id": "#allowlist-prepare",
      "label": "Prepare an allowlist member",
      "doc": "Import one user-acquired local technology list after explicit rights review. There is no downloader, license acceptance or automatic chemistry mapping.\n\nUse the explicit executable token: taf-alevin-fry alevin-fry-allowlist. This is an offline packaged helper, not the upstream alevin-fry executable. It manages one local allowlist member, does not choose chemistry or change upstream argv, and has no resource auto-discovery. Supply a prepared member explicitly to generate-permit-list --unfiltered-pl. The helper format check can accept lists unsuitable for that processing command. Examples do not supply resources or grant rights. Parent selection, filesystem integrity and group authorization require the actual environment. The current evidence executes the unmodified script on macOS with existing GNU utilities and temporary owned fixtures; it does not prove the packaged Linux image, backend access policy, production site sharing or scientific compatibility. The same fixed wrapper encoding restrictions as the upstream entries apply. Only stdout is automatically collected; resource effects are result cards, not CWL output collectors.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry-allowlist",
        "prepare"
      ],
      "inputs": [
        {
          "id": "resource_root",
          "type": [
            "null",
            "string"
          ],
          "label": "Existing resource parent",
          "doc": "Purpose: Select the administrator-controlled parent containing immutable resource IDs.\nValue: An existing absolute directory visible inside the selected backend; symlink parents are resolved to their physical directory.\nIf omitted: Required for prepare and verify.\nConditions: The helper does not create or mount this parent. Prepare needs write/access rights; verify can reuse a read-only parent. Select a private parent or an authorized-group site parent and configure actual host/backend paths separately. Kept as a string so CWL does not stage or redirect a persistent resource directory. Neither the supplied root path nor its resolved physical path may contain a backslash: helper checksum parsing is incompatible with that spelling. A dry run does not establish this compatibility for the actual staged copy.\nExample: /resources/alevin-fry",
          "inputBinding": {
            "prefix": "--resource-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--resource-root",
            "origin": "local"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "id",
          "type": [
            "null",
            "string"
          ],
          "label": "Technology and source revision ID",
          "doc": "Purpose: Choose the immutable member name below --resource-root.\nValue: 1 to 100 ASCII characters; first alphanumeric, remaining letters/digits/underscore/dot/hyphen.\nIf omitted: Required for prepare and verify.\nConditions: Identify the selected technology/source member revision separately from the App version. Existing conflicting or corrupt members fail; there is no force/overwrite option. The form does not enforce the native character/length grammar.\nExample: synthetic-v1",
          "inputBinding": {
            "prefix": "--id",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--id",
            "origin": "local"
          }
        },
        {
          "id": "file",
          "type": [
            "null",
            "string"
          ],
          "label": "Locally acquired plain allowlist",
          "doc": "Purpose: Read the local technology allowlist to copy into the managed member.\nValue: A nonempty regular nonsymlink uncompressed text file, one uniform-length uppercase A/C/G/T/N barcode per line, length at most 128; no CRLF or blank rows.\nIf omitted: Required for prepare.\nConditions: The helper neither downloads nor decompresses. Duplicate barcodes and N are not rejected; passing this format check does not prove downstream GPL compatibility, whose correction representation has separate limits. Retain source provenance. A string path avoids CWL staging the file as a symlink, which this helper rejects. For a relative filename beginning with a hyphen use ./name or an absolute path; never use the single hyphen as a file path. The helper calls GNU sha256sum without an end-of-options marker. The supplied path must not contain a backslash: GNU checksum escaping makes this helper hash parsing incompatible with that spelling. A dry run can still miss a notice-path failure that appears during actual copying.\nExample: fixtures/allowlist.txt",
          "inputBinding": {
            "prefix": "--file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--file",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "sha256",
          "type": [
            "null",
            "string"
          ],
          "label": "Expected data SHA256",
          "doc": "Purpose: Check allowlist bytes against an independently recorded digest.\nValue: 64 lowercase hexadecimal characters for the uncompressed data file.\nIf omitted: Required for prepare; verify checks only its saved inventory when this option is omitted or empty.\nConditions: This identifies data bytes, not a release number, supplier authenticity, chemistry compatibility or permission. An empty value does not satisfy prepare. Do not replace a recorded trusted hash merely because a download differs.\nExample: 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921",
          "inputBinding": {
            "prefix": "--sha256",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--sha256",
            "origin": "local"
          }
        },
        {
          "id": "license_file",
          "type": [
            "null",
            "string"
          ],
          "label": "Applicable resource notice",
          "doc": "Purpose: Copy the nonempty notice supplied with the selected resource.\nValue: A readable regular nonsymlink file containing the applicable notice.\nIf omitted: Required for prepare.\nConditions: The helper copies bytes and hashes them; it does not interpret terms or establish authorization. Resource terms are separate from the App/upstream code license. Use an ordinary backend-visible path, not a staged symlink. For a relative filename beginning with a hyphen use ./name or an absolute path; never use the single hyphen as a file path. The helper calls GNU sha256sum without an end-of-options marker. The supplied path must not contain a backslash: GNU checksum escaping makes this helper hash parsing incompatible with that spelling. A dry run can still miss a notice-path failure that appears during actual copying.\nExample: fixtures/ALLOWLIST-LICENSE",
          "inputBinding": {
            "prefix": "--license-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--license-file",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "source",
          "type": [
            "null",
            "string"
          ],
          "label": "Exact acquisition provenance",
          "doc": "Purpose: Record the selected resource source in resource.tsv.\nValue: A nonempty http://, https:// or urn: string without ASCII control characters; record a fixed source release and member.\nIf omitted: Required for prepare.\nConditions: This is recorded text only: no network request, supplier verification or URI resolution occurs. The parser only checks the prefix and controls; an accepted string need not be a reachable URL.\nExample: urn:taffish:synthetic-allowlist-v1",
          "inputBinding": {
            "prefix": "--source",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--source",
            "origin": "local"
          }
        },
        {
          "id": "rights_reviewed",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Acknowledge completed rights review",
          "doc": "Purpose: Record that the operator has reviewed acquisition and internal-sharing rights before copying.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Prepare refuses the operation.\nConditions: Enable only after review for the actual input and sharing scope. This flag is an acknowledgment, not a permission grant or proof; never automatically preselect it.\nExample: Enable --rights-reviewed for the stated task.",
          "inputBinding": {
            "prefix": "--rights-reviewed"
          },
          "taffish:cli": {
            "long": "--rights-reviewed",
            "origin": "local"
          }
        },
        {
          "id": "group_readable",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Prepare for an authorized group",
          "doc": "Purpose: Use member directory mode 0750 and file mode 0640, inheriting the parent group.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Use personal member mode 0700 and file mode 0600.\nConditions: An administrator must control the parent and authorized membership. This does not create groups, change the parent, configure container supplemental groups or prove who can read the files. Existing IDs with a different access scope fail.\nExample: Enable --group-readable for the stated task.",
          "inputBinding": {
            "prefix": "--group-readable"
          },
          "taffish:cli": {
            "long": "--group-readable",
            "origin": "local"
          }
        },
        {
          "id": "dry_run",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Inspect import inputs without copying",
          "doc": "Purpose: Check supplied input hash/format, notice, source and available space and print the planned member path.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Attempt the locked staged import or verify-and-skip of an identical existing member.\nConditions: Returns before acquiring the lock, inspecting an existing destination, staging or proving write permission. A successful dry run does not guarantee that the actual import will succeed; a locked or corrupt existing ID can still pass dry run.\nExample: Enable --dry-run for the stated task.",
          "inputBinding": {
            "prefix": "--dry-run"
          },
          "taffish:cli": {
            "long": "--dry-run",
            "origin": "local"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read allowlist helper help",
          "doc": "Purpose: Print the shared prepare/verify usage text and return success.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue the selected mode; a bare helper invocation also prints help and exits zero.\nConditions: Help is processed during option parsing before resource checks. Supply it alone for a predictable query. This helper has no --version or help subcommand.\nExample: Enable --help for the stated task.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        }
      ],
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These documented usages do not consume stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Shared usage text, preparation summary or a verified/prepared path; CWL captures it in report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors are diagnostic text; check exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Every documented option in this helper mode is modeled; native ID/SHA/source grammar, file contents, symlink identity, permissions and free-space checks remain runtime conditions. Duplicate option tokens are not represented; the native parser retains the last value."
        ],
        "missingOutputs": [
          "Only stdout is collected; resource members, locks, staging and permissions are described without executable output collection."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
      },
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Helper options",
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "resource_root"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "resource_root"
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
                        "input": "id"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "id"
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
                        "input": "file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "file"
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
                        "input": "sha256"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "sha256"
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
                        "input": "license_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "license_file"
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
                        "input": "source"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "source"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "severity": "error",
            "doc": "Preparation requires explicit nonempty resource identity, file, digest, notice and source.",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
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
            "key": "rights-acknowledged",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "rights_reviewed"
              },
              "value": true
            },
            "severity": "error",
            "doc": "Preparation, including dry run, requires explicit acknowledgment of completed review.",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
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
        "scenarios": [
          {
            "key": "personal",
            "label": "Prepare a private member",
            "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/allowlist.txt containing exactly AAAAAAAAAAAAAAAA followed by LF and CCCCCCCCCCCCCCCC followed by LF; its SHA256 is 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921. Put a nonempty notice for that owned fixture in fixtures/ALLOWLIST-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Omit --group-readable and --dry-run. Successful import produces /resources/alevin-fry/synthetic-v1/ with 0700/0600 modes; an identical complete member is verified and skipped, while changed/corrupt/partial IDs fail without replacement.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-personal",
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
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "group_readable"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "dry_run"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/allowlist.txt containing exactly AAAAAAAAAAAAAAAA followed by LF and CCCCCCCCCCCCCCCC followed by LF; its SHA256 is 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921. Put a nonempty notice for that owned fixture in fixtures/ALLOWLIST-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Omit --group-readable and --dry-run. Successful import produces /resources/alevin-fry/synthetic-v1/ with 0700/0600 modes; an identical complete member is verified and skipped, while changed/corrupt/partial IDs fail without replacement. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  },
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": "fixtures/allowlist.txt"
                  },
                  {
                    "ref": {
                      "input": "sha256"
                    },
                    "value": "9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921"
                  },
                  {
                    "ref": {
                      "input": "license_file"
                    },
                    "value": "fixtures/ALLOWLIST-LICENSE"
                  },
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": "urn:taffish:synthetic-allowlist-v1"
                  },
                  {
                    "ref": {
                      "input": "rights_reviewed"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "member"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "authorized-group",
            "label": "Prepare for an authorized site group",
            "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/allowlist.txt containing exactly AAAAAAAAAAAAAAAA followed by LF and CCCCCCCCCCCCCCCC followed by LF; its SHA256 is 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921. Put a nonempty notice for that owned fixture in fixtures/ALLOWLIST-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. The administrator prepares the parent with the intended authorized group and access policy. Enable --group-readable, omit --dry-run; the member receives the parent group and 0750/0640 modes. Reuse through an explicit read-only bind under an authorized ordinary-user backend policy. No membership or entitlement is inferred.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-authorized-group",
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
                        "input": "group_readable"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "dry_run"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/allowlist.txt containing exactly AAAAAAAAAAAAAAAA followed by LF and CCCCCCCCCCCCCCCC followed by LF; its SHA256 is 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921. Put a nonempty notice for that owned fixture in fixtures/ALLOWLIST-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. The administrator prepares the parent with the intended authorized group and access policy. Enable --group-readable, omit --dry-run; the member receives the parent group and 0750/0640 modes. Reuse through an explicit read-only bind under an authorized ordinary-user backend policy. No membership or entitlement is inferred. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  },
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": "fixtures/allowlist.txt"
                  },
                  {
                    "ref": {
                      "input": "sha256"
                    },
                    "value": "9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921"
                  },
                  {
                    "ref": {
                      "input": "license_file"
                    },
                    "value": "fixtures/ALLOWLIST-LICENSE"
                  },
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": "urn:taffish:synthetic-allowlist-v1"
                  },
                  {
                    "ref": {
                      "input": "rights_reviewed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "group_readable"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "member"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "inspect",
            "label": "Inspect proposed import inputs",
            "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/allowlist.txt containing exactly AAAAAAAAAAAAAAAA followed by LF and CCCCCCCCCCCCCCCC followed by LF; its SHA256 is 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921. Put a nonempty notice for that owned fixture in fixtures/ALLOWLIST-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Enable --dry-run. The printed checksum, bytes, record count/length, scope and path describe a proposal only. No member/lock/stage is created; existing-ID integrity, locks and actual write ability are not checked. Remove --dry-run only when intending the actual authorized import.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-inspect",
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
                        "input": "dry_run"
                      },
                      "value": true
                    }
                  ]
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/allowlist.txt containing exactly AAAAAAAAAAAAAAAA followed by LF and CCCCCCCCCCCCCCCC followed by LF; its SHA256 is 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921. Put a nonempty notice for that owned fixture in fixtures/ALLOWLIST-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Enable --dry-run. The printed checksum, bytes, record count/length, scope and path describe a proposal only. No member/lock/stage is created; existing-ID integrity, locks and actual write ability are not checked. Remove --dry-run only when intending the actual authorized import. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  },
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": "fixtures/allowlist.txt"
                  },
                  {
                    "ref": {
                      "input": "sha256"
                    },
                    "value": "9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921"
                  },
                  {
                    "ref": {
                      "input": "license_file"
                    },
                    "value": "fixtures/ALLOWLIST-LICENSE"
                  },
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": "urn:taffish:synthetic-allowlist-v1"
                  },
                  {
                    "ref": {
                      "input": "rights_reviewed"
                    },
                    "value": true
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
            "results": [
              "stdout",
              "diagnostics",
              "proposal"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "help",
            "label": "Read preparation help",
            "doc": "Enable --help alone; no root, input file or rights acknowledgment is needed for the help query.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable --help alone; no root, input file or rights acknowledgment is needed for the help query. Values describe this example only; they are not defaults or an authorization.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Helper standard output",
            "doc": "Usage, planned/input summary, prepared/already-complete/verified text goes to stdout. A CWL runner captures report.txt.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Helper errors",
            "doc": "Inspect stderr and exit status. Unknown root mode exits 2; validation and operational errors fail without authorizing a repair.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
            ]
          },
          {
            "key": "member",
            "label": "Immutable prepared allowlist member",
            "doc": "On a non-dry successful import, <resource-root>/<id>/ contains exactly allowlist.txt, LICENSE, resource.tsv, SHA256SUMS and READY. SHA256SUMS covers the first three; READY hashes the inventory. A per-ID .<id>.lock and same-parent temporary stage protect creation. The helper cleans its own stage/lock on handled exit; a lock left by an uncatchable kill requires administrator inspection, never automatic removal. Identical complete data/notice/source/access is skipped. Changed, partial, corrupt, extra-member or symlinked members fail. Personal mode is 0700/0600; group mode 0750/0640 with the parent group. No overwrite or world-readable mode.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
            ],
            "pathFrom": {
              "input": "resource_root"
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
                      "input": "dry_run"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "proposal",
            "label": "Import inspection only",
            "doc": "With --dry-run, stdout describes input hash/size/records/scope/path after content and free-space checks. It returns before locking or inspecting the existing member; no destination success is implied.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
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
                  "op": "eq",
                  "ref": {
                    "input": "dry_run"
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
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      },
      "taffish:verification": []
    },
    {
      "class": "CommandLineTool",
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "id": "#allowlist-verify",
      "label": "Verify a prepared member",
      "doc": "Read-only verification of one prepared member; optional expected data hash adds an independent byte-identity check. No prepare-only option is accepted.\n\nUse the explicit executable token: taf-alevin-fry alevin-fry-allowlist. This is an offline packaged helper, not the upstream alevin-fry executable. It manages one local allowlist member, does not choose chemistry or change upstream argv, and has no resource auto-discovery. Supply a prepared member explicitly to generate-permit-list --unfiltered-pl. The helper format check can accept lists unsuitable for that processing command. Examples do not supply resources or grant rights. Parent selection, filesystem integrity and group authorization require the actual environment. The current evidence executes the unmodified script on macOS with existing GNU utilities and temporary owned fixtures; it does not prove the packaged Linux image, backend access policy, production site sharing or scientific compatibility. The same fixed wrapper encoding restrictions as the upstream entries apply. Only stdout is automatically collected; resource effects are result cards, not CWL output collectors.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry-allowlist",
        "verify"
      ],
      "inputs": [
        {
          "id": "resource_root",
          "type": [
            "null",
            "string"
          ],
          "label": "Existing resource parent",
          "doc": "Purpose: Select the administrator-controlled parent containing immutable resource IDs.\nValue: An existing absolute directory visible inside the selected backend; symlink parents are resolved to their physical directory.\nIf omitted: Required for prepare and verify.\nConditions: The helper does not create or mount this parent. Prepare needs write/access rights; verify can reuse a read-only parent. Select a private parent or an authorized-group site parent and configure actual host/backend paths separately. Kept as a string so CWL does not stage or redirect a persistent resource directory. Neither the supplied root path nor its resolved physical path may contain a backslash: helper checksum parsing is incompatible with that spelling. A dry run does not establish this compatibility for the actual staged copy.\nExample: /resources/alevin-fry",
          "inputBinding": {
            "prefix": "--resource-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--resource-root",
            "origin": "local"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "id",
          "type": [
            "null",
            "string"
          ],
          "label": "Technology and source revision ID",
          "doc": "Purpose: Choose the immutable member name below --resource-root.\nValue: 1 to 100 ASCII characters; first alphanumeric, remaining letters/digits/underscore/dot/hyphen.\nIf omitted: Required for prepare and verify.\nConditions: Identify the selected technology/source member revision separately from the App version. Existing conflicting or corrupt members fail; there is no force/overwrite option. The form does not enforce the native character/length grammar.\nExample: synthetic-v1",
          "inputBinding": {
            "prefix": "--id",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--id",
            "origin": "local"
          }
        },
        {
          "id": "sha256",
          "type": [
            "null",
            "string"
          ],
          "label": "Expected data SHA256",
          "doc": "Purpose: Check allowlist bytes against an independently recorded digest.\nValue: 64 lowercase hexadecimal characters for the uncompressed data file.\nIf omitted: Required for prepare; verify checks only its saved inventory when this option is omitted or empty.\nConditions: This identifies data bytes, not a release number, supplier authenticity, chemistry compatibility or permission. An empty value does not satisfy prepare. Do not replace a recorded trusted hash merely because a download differs.\nExample: 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921",
          "inputBinding": {
            "prefix": "--sha256",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--sha256",
            "origin": "local"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read allowlist helper help",
          "doc": "Purpose: Print the shared prepare/verify usage text and return success.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue the selected mode; a bare helper invocation also prints help and exits zero.\nConditions: Help is processed during option parsing before resource checks. Supply it alone for a predictable query. This helper has no --version or help subcommand.\nExample: Enable --help for the stated task.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        }
      ],
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These documented usages do not consume stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Shared usage text, preparation summary or a verified/prepared path; CWL captures it in report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors are diagnostic text; check exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Every documented option in this helper mode is modeled; native ID/SHA/source grammar, file contents, symlink identity, permissions and free-space checks remain runtime conditions. Duplicate option tokens are not represented; the native parser retains the last value."
        ],
        "missingOutputs": [
          "Only stdout is collected; resource members, locks, staging and permissions are described without executable output collection."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
      },
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Helper options",
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "sha256"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "resource_root"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "resource_root"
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
                        "input": "id"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "id"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "severity": "error",
            "doc": "Verification requires a selected root and member ID.",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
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
        "scenarios": [
          {
            "key": "saved-inventory",
            "label": "Verify the stored inventory",
            "doc": "Select the existing member in an explicitly exposed absolute parent. Supply --resource-root and --id; no input data or notice is copied. The selected member must contain exactly the five regular nonsymlink files, valid inventory/READY, matching schema/ID and the expected mode bits for its recorded access scope. Verification checks integrity, not supplier authenticity, authorized group membership or chemistry. For this example assume the synthetic-v1 member was prepared from the owned fixture described by prepare. Omit --sha256 to check saved integrity only. The helper prints verified: /resources/alevin-fry/synthetic-v1/allowlist.txt and makes no resource changes. Use that path explicitly in GPL --unfiltered-pl after checking assay requirements.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "sha256"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-saved-inventory",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the existing member in an explicitly exposed absolute parent. Supply --resource-root and --id; no input data or notice is copied. The selected member must contain exactly the five regular nonsymlink files, valid inventory/READY, matching schema/ID and the expected mode bits for its recorded access scope. Verification checks integrity, not supplier authenticity, authorized group membership or chemistry. For this example assume the synthetic-v1 member was prepared from the owned fixture described by prepare. Omit --sha256 to check saved integrity only. The helper prints verified: /resources/alevin-fry/synthetic-v1/allowlist.txt and makes no resource changes. Use that path explicitly in GPL --unfiltered-pl after checking assay requirements. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "verified"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "expected-digest",
            "label": "Verify against an independent digest",
            "doc": "Select the existing member in an explicitly exposed absolute parent. Supply --resource-root and --id; no input data or notice is copied. The selected member must contain exactly the five regular nonsymlink files, valid inventory/READY, matching schema/ID and the expected mode bits for its recorded access scope. Verification checks integrity, not supplier authenticity, authorized group membership or chemistry. For the illustrative synthetic example, prepare fixtures/allowlist.txt containing exactly AAAAAAAAAAAAAAAA followed by LF and CCCCCCCCCCCCCCCC followed by LF; its SHA256 is 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921. Put a nonempty notice for that owned fixture in fixtures/ALLOWLIST-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Also supply the independently recorded --sha256. A valid stored inventory with different data still fails this explicit check.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "sha256"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-expected-digest",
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
                            "input": "sha256"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sha256"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the existing member in an explicitly exposed absolute parent. Supply --resource-root and --id; no input data or notice is copied. The selected member must contain exactly the five regular nonsymlink files, valid inventory/READY, matching schema/ID and the expected mode bits for its recorded access scope. Verification checks integrity, not supplier authenticity, authorized group membership or chemistry. For the illustrative synthetic example, prepare fixtures/allowlist.txt containing exactly AAAAAAAAAAAAAAAA followed by LF and CCCCCCCCCCCCCCCC followed by LF; its SHA256 is 9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921. Put a nonempty notice for that owned fixture in fixtures/ALLOWLIST-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Also supply the independently recorded --sha256. A valid stored inventory with different data still fails this explicit check. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  },
                  {
                    "ref": {
                      "input": "sha256"
                    },
                    "value": "9277333c35aff5f1d0d8399107de22eb4f53577e11079850d410936ca8935921"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "verified"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "help",
            "label": "Read verification help",
            "doc": "Enable --help alone; no existing resource is needed. The shared usage lists prepare-only options, which must not be sent to verify.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "sha256"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable --help alone; no existing resource is needed. The shared usage lists prepare-only options, which must not be sent to verify. Values describe this example only; they are not defaults or an authorization.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Helper standard output",
            "doc": "Usage, planned/input summary, prepared/already-complete/verified text goes to stdout. A CWL runner captures report.txt.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Helper errors",
            "doc": "Inspect stderr and exit status. Unknown root mode exits 2; validation and operational errors fail without authorizing a repair.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
            ]
          },
          {
            "key": "verified",
            "label": "Verified resource path",
            "doc": "Successful verification prints <resource-root>/<id>/allowlist.txt without creating, copying or repairing files. Stored hashes detect drift, not provenance authenticity. Mode bits are checked; group membership/ownership authorization is not established. Missing, corrupt, partial, extra or symlinked members fail; there is no download fallback.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/alevin-fry-allowlist.sh"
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
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      },
      "taffish:verification": []
    },
    {
      "class": "CommandLineTool",
      "id": "#quant-probe",
      "label": "Quantify probe targets",
      "doc": "Resolve molecules per reference target, then sum probe counts to genes. Choose this command explicitly for a probe reference; ordinary quant collapses to genes before resolution and can yield different counts. Use the explicit executable token after taf-alevin-fry. The wrapper reconstructs shell command text; fixed profile encoders preserve spaces/apostrophes but reject control characters and unsupported shell transport text. Prefix leading-dash paths with ./ or use absolute paths. Examples need actual backend-visible resources and new writable output locations; no mapper, reference or biological data is bundled. Check exit status and raw files; failed runs can leave partial files. CWL validation does not execute form rules, and result cards are not automatic collectors. Native Mac synthetic checks, source checks and wrapper/compile checks are separate from packaged Linux/container, GUI and scientific validation. Requires a matching 0.19 collate bundle and a two-column probe/gene map, without USA. --small-thresh 0 selects the requested strategy for every cell. One-edit cr-like correction requires ulen 1..32 and forces that cutoff to zero. quant.json records feature_axis, num_probes, probe_nnz and num_same_gene_multimapping_reads; a warning about same-gene multi-target reads does not validate reference design. Hidden multi-sample-output is ignored. AF_RAD_READERS has the same source-derived reader behavior as quant; full multi-barcode and performance behavior remain unverified.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "quant-probe"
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
          "id": "input_dir",
          "type": [
            "null",
            "Directory"
          ],
          "label": "Collated RNA directory",
          "doc": "Purpose: Read the complete matching collated RNA bundle for quantification.\nValue: Directory with generate_permit_list.json, parseable collate.json, map.collated.rad, accompanying counts/manifest, and its optional matching map.collated.rad.chunkidx. A legacy-only whole-file Snappy bundle may instead contain map.collated.rad.sz.\nIf omitted: Required for quantification.\nConditions: Use an internally consistent fresh collate bundle. New uncompressed and LZ4 data are both map.collated.rad, with the codec in the RAD header. A parseable collate.json is still required, but its compressed_output boolean no longer chooses the input file. If map.collated.rad.sz exists, quant initially selects the legacy whole-file Snappy stream. Never mix it with a new .rad and .chunkidx: later parallel-reader selection also inspects those paths and is not a safe mixed-format compatibility check. Multi-sample rows also depend on collation_manifest.bin. Preserve matching trusted companion files; a valid file suffix alone does not establish compatibility.\nExample: fixtures/collated",
          "inputBinding": {
            "prefix": "--input-dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--input-dir",
            "origin": "local",
            "short": "-i"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "tg_map",
          "type": [
            "null",
            "File"
          ],
          "label": "Transcript-to-gene table",
          "doc": "Purpose: Map each probe/reference target to a gene for gene aggregation.\nValue: Headerless two-column target<TAB>gene TSV matching reference identities in RAD.\nIf omitted: Required.\nConditions: No three-column USA map or velocity directory. Select quant-probe based on the reference design; multi-barcode RAD does not imply probe references.\nExample: fixtures/probe-to-gene.tsv",
          "inputBinding": {
            "prefix": "--tg-map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--tg-map",
            "origin": "local",
            "short": "-m"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "output_dir",
          "type": [
            "null",
            "string"
          ],
          "label": "Output directory",
          "doc": "Purpose: Choose where this operation writes its result family.\nValue: Writable directory path; created when needed.\nIf omitted: Required for data processing; help/version need no output directory.\nConditions: Use a fresh location, separate from inputs. Existing result files can be replaced; failure can leave partial files. This command streams count entries (it has no bootstrap mode) and patches the Matrix Market nonzero header only on successful finalization. The size line can contain trailing spaces; entry/row order can vary with workers, so use row and column label files to compare numerical coordinates. Use a fresh writable output directory and check exit status: an I/O/read/finalization failure can leave partial files and does not create new success metadata, while an old quant.json in a reused directory can remain. Do not consume a partial matrix or infer success from an existing JSON file. Bounded output buffers are not a bound on total process RAM or evidence of a speedup.\nExample: work/result",
          "inputBinding": {
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--output-dir",
            "origin": "local",
            "short": "-o"
          },
          "taffish:inputRole": "output-path"
        },
        {
          "id": "threads",
          "type": [
            "null",
            "long"
          ],
          "label": "Processing threads",
          "doc": "Purpose: Set the quant compute-worker budget, separate from the optional parallel RAD reader count.\nValue: Unsigned 32-bit integer, measured in threads. Requests 0 and 1 are accepted and raised to 2.\nIf omitted: The native program uses max(2, available parallelism); failure to detect parallelism falls back to 2. No CWL default is injected.\nConditions: A request below 2 emits a warning and runs with 2. Available parallelism can reflect affinity or container quotas; the help value is machine dependent. The effective CLI value allocates threads minus one compute workers. Parallel input defaults to 4 readers when eligible, even with --threads 2, and is independently controlled by native AF_RAD_READERS. This is not a total OS-thread or memory ceiling.\nExample: 2; this is an example, not a capacity recommendation.",
          "inputBinding": {
            "prefix": "--threads"
          },
          "taffish:cli": {
            "long": "--threads",
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "dump_eqclasses",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Write gene equivalence counts",
          "doc": "Purpose: Export probe-axis equivalence counts and their target labels.\nValue: A switch with no argument.\nIf omitted: Do not write equivalence-class counts.\nConditions: Rejected with trivial. Set small-thresh=0 to include cells otherwise handled by the tiny fast path. Despite its filename, gene_eqclass.txt.gz contains probe feature IDs indexing probe_quants_mat_cols.txt. Do not use it as a gene-level infer input: equal feature counts can bypass its guard and assign values to the wrong genes. Preserve original row labels, probe columns and eqclasses together.\nExample: Enable in probe-equivalence; inspect the export on the probe axis.",
          "inputBinding": {
            "prefix": "--dump-eqclasses"
          },
          "taffish:cli": {
            "long": "--dump-eqclasses",
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "use_mtx",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Compatibility matrix flag",
          "doc": "Purpose: Accept the legacy request for Matrix Market output.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Still write Matrix Market; it is the current default and only output matrix format.\nConditions: This does not enable an alternative format or require a different downstream reader.\nExample: Enable --use-mtx for this usage.",
          "inputBinding": {
            "prefix": "--use-mtx"
          },
          "taffish:cli": {
            "long": "--use-mtx",
            "origin": "local"
          }
        },
        {
          "id": "quant_subset",
          "type": [
            "null",
            "File"
          ],
          "label": "Cell barcode subset",
          "doc": "Purpose: Restrict quantification to selected barcodes.\nValue: Text file containing one cell barcode per line.\nIf omitted: Quantify all eligible barcodes in the collated bundle.\nConditions: Entries must match the input barcode encoding. Multi-sample name-prefixed subset semantics are not validated by these basic examples. A cell barcode shared by several samples can select more rows than the subset-derived matrix size; this version rejects out-of-bounds output instead of reporting a malformed matrix as success. Multi-sample subset behavior is not covered by the single-sample example. Providing a subset selects the single filtered-reader path even when a chunk index and AF_RAD_READERS=4 are present.\nExample: fixtures/cell-subset.txt",
          "inputBinding": {
            "prefix": "--quant-subset",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "taffish:cli": {
            "long": "--quant-subset",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "resolution",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "trivial",
                "cr-like",
                "cr-like-em",
                "parsimony",
                "parsimony-em"
              ]
            }
          ],
          "label": "UMI and gene resolution",
          "doc": "Purpose: Resolve molecules on the probe target axis before summing to genes.\nValue: trivial discards ambiguous target reads; cr-like chooses supported targets and drops ties; cr-like-em uses EM; parsimony/parsimony-em use target graphs without/with EM.\nIf omitted: Required. Tiny-path behavior still applies unless disabled or Hamming-1 forces it off.\nConditions: parsimony-gene and parsimony-gene-em parser values are hidden and analysis rejects them here. Bootstrap flags and sa-model are not accepted by this command. The form uses canonical lowercase values.\nExample: cr-like-em",
          "inputBinding": {
            "prefix": "--resolution"
          },
          "taffish:cli": {
            "long": "--resolution",
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "small_thresh",
          "type": [
            "null",
            "long"
          ],
          "label": "Tiny-cell fast-path cutoff",
          "doc": "Purpose: Choose which probe cells bypass the requested resolution using the tiny fast path.\nValue: Nonnegative RAD-record cutoff per cell; strictly fewer records than this cutoff use cr-like winner-take-all. 0 disables the path. The form models CWL long, narrower than native usize.\nIf omitted: Use 100.\nConditions: Tiny-path cells skip equivalence accumulation. With cr-like/cr-like-em and umi-edit-dist=1 the effective cutoff is forced to zero; quant_options.small_thresh may still show the raw configured value. Inspect stderr and num_tiny_cell_resolved with actual output row labels, not input chunk indices. This command has no USA or sa-model mode and no bootstrap flags.\nExample: 0 in gene-counts and probe-equivalence requests the chosen resolution for every cell.",
          "inputBinding": {
            "prefix": "--small-thresh"
          },
          "taffish:cli": {
            "long": "--small-thresh",
            "origin": "local"
          }
        },
        {
          "id": "multi_sample_output",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "separate",
                "combined",
                "both"
              ]
            }
          ],
          "label": "Deprecated sample output mode",
          "doc": "Purpose: Accept a deprecated compatibility option without changing the combined output layout.\nValue: separate, combined or both; this option is hidden in current help.\nIf omitted: Write the combined alevin/ matrix.\nConditions: Every explicit value warns that it is ignored. A collation manifest still produces sample-prefixed rows and sample_name in featureDump.txt. No per-sample output directories are selected.\nExample: combined in gene-counts / compatibility-options is an ignored compatibility demonstration only.",
          "inputBinding": {
            "prefix": "--multi-sample-output"
          },
          "taffish:cli": {
            "long": "--multi-sample-output",
            "origin": "local"
          }
        },
        {
          "id": "dump_molecules",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Export molecule records",
          "doc": "Purpose: Write molecule-level records before summarizing counts.\nValue: A switch with no argument.\nIf omitted: Do not write molecules.parquet.\nConditions: Needs a RAD ulen tag between 1 and 32. The file is LZ4_RAW Parquet under alevin/. Status and feature ambiguity require interpretation; rows do not necessarily sum to EM fractional counts. This log checks framing and metadata, not decoded rows.\nExample: Enable in molecule-records.",
          "inputBinding": {
            "prefix": "--dump-molecules"
          },
          "taffish:cli": {
            "long": "--dump-molecules",
            "origin": "local"
          },
          "taffish:inputRole": "value"
        },
        {
          "id": "umi_edit_dist",
          "type": [
            "null",
            "long"
          ],
          "label": "UMI edit distance",
          "doc": "Purpose: Select exact-UMI or one-edit resolution for the chosen strategy.\nValue: 0 or 1; this upstream advanced option is hidden in normal help.\nIf omitted: Parsimony strategies use 1; cr-like, cr-like-em and trivial use 0.\nConditions: trivial accepts only 0. For cr-like/cr-like-em, 1 enables Hamming-1 correction, requires ulen 1..32, forces effective small-thresh to 0; this command accepts neither USA input nor a sa-model option. Parsimony uses its graph correction; the same value does not imply the same algorithm.\nExample: 1 in corrected-umis.",
          "inputBinding": {
            "prefix": "--umi-edit-dist"
          },
          "taffish:cli": {
            "long": "--umi-edit-dist",
            "origin": "local"
          },
          "taffish:inputRole": "value"
        },
        {
          "id": "probe_mtx",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Save probe counts",
          "doc": "Purpose: Retain the per-probe matrix in addition to summed gene counts.\nValue: A switch with no argument.\nIf omitted: Write gene counts; omit the probe matrix unless requested.\nConditions: This changes saved files, not the underlying quantification. Matrix rows are cells and columns are probes. --dump-eqclasses independently writes probe column labels.\nExample: Enable in probe-matrix.",
          "inputBinding": {
            "prefix": "--probe-mtx"
          },
          "taffish:cli": {
            "long": "--probe-mtx",
            "origin": "local"
          },
          "taffish:inputRole": "value"
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read this command help",
          "doc": "Purpose: Print this command option help without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue command dispatch; the root without a subcommand prints help and exits 2.\nConditions: No data are needed when this is the only supplied flag. Invalid explicitly supplied values can still be rejected during parsing.\nExample: Enable --help for this usage.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All visible normal CLI flags plus hidden --umi-edit-dist and deprecated --multi-sample-output are modeled. Other hidden advanced options and AF_RAD_READERS remain unmodeled; file content, sample identity and mapping-axis checks are runtime prerequisites. Current native cases are bounded single-RNA synthetic data, not all strategies/data/platforms."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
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
            "key": "required-data",
            "severity": "error",
            "doc": "Data processing requires the named native inputs; help/version can omit them.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "input_dir"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tg_map"
                  }
                },
                {
                  "op": "all",
                  "args": [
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
                {
                  "op": "defined",
                  "ref": {
                    "input": "resolution"
                  }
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
            "key": "dump-not-trivial",
            "severity": "error",
            "doc": "Equivalence-class dumping is rejected with trivial.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "resolution"
                },
                "value": "trivial"
              }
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
                  "op": "eq",
                  "ref": {
                    "input": "dump_eqclasses"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "threads-range",
            "severity": "error",
            "doc": "Use a nonnegative integer in the modeled native parser range.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 4294967295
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
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "small_thresh-range",
            "severity": "error",
            "doc": "Use a nonnegative cutoff in the modeled signed-long range; 0 explicitly disables the route.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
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
                  "op": "defined",
                  "ref": {
                    "input": "small_thresh"
                  }
                }
              ]
            },
            "assert": {
              "op": "ge",
              "ref": {
                "input": "small_thresh"
              },
              "value": 0
            }
          },
          {
            "key": "umi-distance-range",
            "severity": "error",
            "doc": "Only edit distances 0 and 1 are supported.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ],
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "umi_edit_dist"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "umi_edit_dist"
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
                    "input": "umi_edit_dist"
                  }
                }
              ]
            }
          },
          {
            "key": "trivial-exact-umi",
            "severity": "error",
            "doc": "The trivial strategy does not implement one-edit resolution.",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "umi_edit_dist"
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
                  "op": "eq",
                  "ref": {
                    "input": "resolution"
                  },
                  "value": "trivial"
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "gene-counts",
            "label": "Sum probe molecules to genes",
            "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-gene-counts",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/probe-to-gene.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/probe-quant"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "compatibility-options",
                "doc": "Use the same intact single-RNA probe bundle. --use-mtx is redundant and --multi-sample-output combined is ignored with a warning; neither changes output layout. No stdin.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/probe-to-gene.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/probe-quant"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "use_mtx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "multi_sample_output"
                    },
                    "value": "combined"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          },
          {
            "key": "probe-matrix",
            "label": "Retain the probe count matrix",
            "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Enable probe-mtx to retain the extra cell-by-probe matrix.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-probe-matrix",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
                        "input": "probe_mtx"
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
                "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Enable probe-mtx to retain the extra cell-by-probe matrix. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/probe-to-gene.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/probe-matrix"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "probe_mtx"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification",
              "probes"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          },
          {
            "key": "probe-equivalence",
            "label": "Export probe equivalence evidence",
            "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Enable dump-eqclasses. The export is for probe-axis inspection; it is not a valid substitute for gene-level infer input.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-probe-equivalence",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
                        "input": "dump_eqclasses"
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
                "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Enable dump-eqclasses. The export is for probe-axis inspection; it is not a valid substitute for gene-level infer input. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/probe-to-gene.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/probe-eq"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "dump_eqclasses"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification",
              "equivalence"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          },
          {
            "key": "molecule-records",
            "label": "Inspect probe molecule records",
            "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Requires ulen 1..32. Enable dump-molecules; molecule feature labels are genes, while multi_gene status can reflect same-gene probe ambiguity.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-molecule-records",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
                        "input": "dump_molecules"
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
                "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Requires ulen 1..32. Enable dump-molecules; molecule feature labels are genes, while multi_gene status can reflect same-gene probe ambiguity. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/probe-to-gene.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/probe-molecules"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "dump_molecules"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification",
              "molecules"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          },
          {
            "key": "corrected-umis",
            "label": "Correct one-edit probe UMIs",
            "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Requires ulen 1..32. Choose umi-edit-dist=1 for cr-like Hamming-1 correction; this forces tiny cutoff zero.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-corrected-umis",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
                        "input": "umi_edit_dist"
                      },
                      "value": 1
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "resolution"
                      },
                      "value": "cr-like-em"
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Requires ulen 1..32. Choose umi-edit-dist=1 for cr-like Hamming-1 correction; this forces tiny cutoff zero. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/probe-to-gene.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/probe-corrected"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "umi_edit_dist"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          },
          {
            "key": "subset",
            "label": "Quantify selected probe cells",
            "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Give one actual single-sample barcode per line in cell-subset.txt. Multi-sample subset execution is not established by this example.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-subset",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
                      "op": "defined",
                      "ref": {
                        "input": "quant_subset"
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
                "doc": "Prepare a matching 0.19 collated probe-reference RAD bundle and its two-column probe/gene TSV. Supply input-dir, tg-map, output-dir, resolution=cr-like-em and small-thresh=0; no stdin. Inspect gene counts with matching labels and quant.json. These are illustrative resources, not an assay recommendation. Give one actual single-sample barcode per line in cell-subset.txt. Multi-sample subset execution is not established by this example. These resources and values are illustrative, not defaults or bundled data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fixtures/collated"
                    }
                  },
                  {
                    "ref": {
                      "input": "tg_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/probe-to-gene.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "work/probe-subset"
                  },
                  {
                    "ref": {
                      "input": "resolution"
                    },
                    "value": "cr-like-em"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "small_thresh"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "quant_subset"
                    },
                    "value": {
                      "class": "File",
                      "location": "fixtures/cell-subset.txt"
                    }
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "quantification"
            ],
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          },
          {
            "key": "help",
            "label": "Read command help",
            "doc": "No data input. Supply only --help. Do not combine query flags with data or malformed options; argument parsing may inspect data first.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Supply only --help. Do not combine query flags with data or malformed options; argument parsing may inspect data first. These resources and values are illustrative, not defaults or bundled data.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          },
          {
            "key": "version",
            "label": "Read tool version",
            "doc": "Use --version on alevin-fry quant-probe. This release prints \"alevin-fry-quant-probe 0.19.0\" on stdout. The query takes no input files.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use the named local resources; this usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "input_dir"
              },
              {
                "input": "tg_map"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "dump_eqclasses"
              },
              {
                "input": "use_mtx"
              },
              {
                "input": "quant_subset"
              },
              {
                "input": "resolution"
              },
              {
                "input": "small_thresh"
              },
              {
                "input": "multi_sample_output"
              },
              {
                "input": "dump_molecules"
              },
              {
                "input": "umi_edit_dist"
              },
              {
                "input": "probe_mtx"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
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
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set version to true and leave stdin unused. Read \"alevin-fry-quant-probe 0.19.0\" on stdout.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text. Without --quant-subset, quant normally starts four parallel RAD readers when a matching .rad and .chunkidx are present. The unmodeled native environment variable AF_RAD_READERS overrides that count; 0 or 1 disables parallel reading, and an absent or unparsable value uses 4. These readers are additional to the compute-worker budget controlled by --threads and can increase CPU or memory use. A barcode subset uses the filtered single-reader route. Missing sidecars use the single reader; truncated indexes or mismatched chunk count/end offset warn and fall back. This validation does not check every offset or content checksum: trust only the sidecar from the same completed collate run, not arbitrary or externally supplied indexes. This form does not set environment variables; for advanced CLI use, set AF_RAD_READERS explicitly in the native command environment. The stderr parallel RAD reader line identifies the engaged path; output row identities must still be read from quants_mat_rows.txt.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs"
            ]
          },
          {
            "key": "molecules",
            "label": "Molecule records",
            "doc": "With --dump-molecules, <output-dir>/alevin/molecules.parquet contains cell_barcode, optional sample, rep_umi, n_umis, feature, candidate_features, reads and status (assigned, multi_gene or low_support). Feature labels are genes, also in probe mode; multi_gene can reflect several probes mapping to one gene. Do not use row count as an EM molecule estimate. Native framing/metadata checks do not decode rows.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ],
            "pathFrom": {
              "input": "output_dir"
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
                  "op": "eq",
                  "ref": {
                    "input": "dump_molecules"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "quantification",
            "label": "Summed gene counts",
            "doc": "<output-dir>/alevin/quants_mat.mtx and matching rows/cols are cell-by-gene counts summed from probe estimates. Keep root featureDump.txt and quant.json; sample manifests can change row labels and featureDump columns. Read labels with the matrix, not worker/input indices. Existing outputs can be replaced.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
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
            "key": "probes",
            "label": "Probe matrix",
            "doc": "With --probe-mtx, <output-dir>/alevin/probe_quants_mat.mtx, probe_quants_mat_rows.txt and probe_quants_mat_cols.txt give cells as rows, probes as columns. This optional export does not change the gene matrix.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ],
            "pathFrom": {
              "input": "output_dir"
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
                  "op": "eq",
                  "ref": {
                    "input": "probe_mtx"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "equivalence",
            "label": "Probe equivalence classes",
            "doc": "With --dump-eqclasses, alevin/geqc_counts.mtx and gene_eqclass.txt.gz use PROBE feature IDs despite the historical gene filename; probe_quants_mat_cols.txt identifies those IDs. Preserve cell labels. Do not pass these to gene-level infer: its count-only guard can miss an equal-sized but differently ordered axis and output wrongly labelled counts. Inspect the original probe columns, eqclasses and gene matrix separately.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/quant.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs",
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/molecules.rs"
            ],
            "pathFrom": {
              "input": "output_dir"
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
                  "op": "eq",
                  "ref": {
                    "input": "dump_eqclasses"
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
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "id": "#gene-map",
      "label": "Allowlist preparation and verification",
      "doc": "Manage immutable local gene-ID/name mappings for QCatch; this is a separate packaged executable, not an upstream alevin-fry subcommand. Supply the verified member gene-map.tsv explicitly to qcatch --gene_id2name_file. Use the explicit executable token after taf-alevin-fry. The wrapper reconstructs shell command text; fixed profile encoders preserve spaces/apostrophes but reject control characters and unsupported shell transport text. Prefix leading-dash paths with ./ or use absolute paths. Examples need actual backend-visible resources and new writable output locations; no mapper, reference or biological data is bundled. Check exit status and raw files; failed runs can leave partial files. CWL validation does not execute form rules, and result cards are not automatic collectors. Native Mac synthetic checks, source checks and wrapper/compile checks are separate from packaged Linux/container, GUI and scientific validation.",
      "baseCommand": [
        "taf-alevin-fry",
        "qcatch-gene-map"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read gene-map helper help",
          "doc": "Purpose: Print the shared prepare/verify usage text and return success.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue the selected mode; a bare helper invocation also prints help and exits zero.\nConditions: Help is processed during option parsing before resource checks. Supply it alone for a predictable query. This helper has no --version or help subcommand.\nExample: Enable --help for the stated task.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These documented usages do not consume stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Shared usage text, preparation summary or a verified/prepared path; CWL captures it in report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors are diagnostic text; check exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Every documented option in this helper mode is modeled; native ID/SHA/source grammar, file contents, symlink identity, permissions and free-space checks remain runtime conditions. Duplicate option tokens are not represented; the native parser retains the last value."
        ],
        "missingOutputs": [
          "Only stdout is collected; resource members, locks, staging and permissions are described without executable output collection."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
      },
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#gene-map-prepare",
            "#gene-map-verify"
          ]
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Helper options",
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
            "label": "Read helper commands",
            "doc": "Enable --help alone and choose prepare or verify from the printed usage; there is no helper version query.",
            "level": "basic",
            "kind": "navigation",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable --help alone and choose prepare or verify from the printed usage; there is no helper version query. Values describe this example only; they are not defaults or an authorization.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Helper standard output",
            "doc": "Usage, planned/input summary, prepared/already-complete/verified text goes to stdout. A CWL runner captures report.txt.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Helper errors",
            "doc": "Inspect stderr and exit status. Unknown root mode exits 2; validation and operational errors fail without authorizing a repair.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      },
      "taffish:verification": []
    },
    {
      "class": "CommandLineTool",
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "id": "#gene-map-prepare",
      "label": "Prepare an gene-map member",
      "doc": "Manage immutable local gene-ID/name mappings for QCatch; this is a separate packaged executable, not an upstream alevin-fry subcommand. Supply the verified member gene-map.tsv explicitly to qcatch --gene_id2name_file. Use the explicit executable token after taf-alevin-fry. The wrapper reconstructs shell command text; fixed profile encoders preserve spaces/apostrophes but reject control characters and unsupported shell transport text. Prefix leading-dash paths with ./ or use absolute paths. Examples need actual backend-visible resources and new writable output locations; no mapper, reference or biological data is bundled. Check exit status and raw files; failed runs can leave partial files. CWL validation does not execute form rules, and result cards are not automatic collectors. Native Mac synthetic checks, source checks and wrapper/compile checks are separate from packaged Linux/container, GUI and scientific validation.",
      "baseCommand": [
        "taf-alevin-fry",
        "qcatch-gene-map",
        "prepare"
      ],
      "inputs": [
        {
          "id": "resource_root",
          "type": [
            "null",
            "string"
          ],
          "label": "Existing resource parent",
          "doc": "Purpose: Select the administrator-controlled parent containing immutable resource IDs.\nValue: An existing absolute directory visible inside the selected backend; symlink parents are resolved to their physical directory.\nIf omitted: Required for prepare and verify.\nConditions: The helper does not create or mount this parent. Prepare needs write/access rights; verify can reuse a read-only parent. Select a private parent or an authorized-group site parent and configure actual host/backend paths separately. Kept as a string so CWL does not stage or redirect a persistent resource directory. Neither the supplied root path nor its resolved physical path may contain a backslash: helper checksum parsing is incompatible with that spelling. A dry run does not establish this compatibility for the actual staged copy.\nExample: /resources/alevin-fry",
          "inputBinding": {
            "prefix": "--resource-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--resource-root",
            "origin": "local"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "id",
          "type": [
            "null",
            "string"
          ],
          "label": "Technology and source revision ID",
          "doc": "Purpose: Choose the immutable member name below --resource-root.\nValue: 1 to 100 ASCII characters; first alphanumeric, remaining letters/digits/underscore/dot/hyphen.\nIf omitted: Required for prepare and verify.\nConditions: Identify the selected technology/source member revision separately from the App version. Existing conflicting or corrupt members fail; there is no force/overwrite option. The form does not enforce the native character/length grammar.\nExample: synthetic-v1",
          "inputBinding": {
            "prefix": "--id",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--id",
            "origin": "local"
          }
        },
        {
          "id": "file",
          "type": [
            "null",
            "string"
          ],
          "label": "Locally acquired plain gene-map",
          "doc": "Purpose: Import an operator-reviewed gene-ID/name mapping.\nValue: Nonempty regular UTF-8 file with exactly two nonempty TAB-separated columns, unique gene IDs, LF line endings and no NUL.\nIf omitted: Required for prepare.\nConditions: No symlink input. No header is intended; a header-looking row is accepted as ordinary data, so verify its meaning yourself. CRLF, duplicate IDs and malformed encoding are rejected. This is a map of gene IDs to symbols, not the transcript/gene map consumed by quant. Digest and notice must match these bytes; backslashes in actual input paths break the helper checksum parsing.\nExample: fixtures/gene-map.tsv with G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF.",
          "inputBinding": {
            "prefix": "--file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--file",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "sha256",
          "type": [
            "null",
            "string"
          ],
          "label": "Expected data SHA256",
          "doc": "Purpose: Check gene-map bytes against an independently recorded digest.\nValue: 64 lowercase hexadecimal characters for the uncompressed data file.\nIf omitted: Required for prepare; verify checks only its saved inventory when this option is omitted or empty.\nConditions: This identifies data bytes, not a release number, supplier authenticity, chemistry compatibility or permission. An empty value does not satisfy prepare. Do not replace a recorded trusted hash merely because a download differs.\nExample: 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00",
          "inputBinding": {
            "prefix": "--sha256",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--sha256",
            "origin": "local"
          }
        },
        {
          "id": "license_file",
          "type": [
            "null",
            "string"
          ],
          "label": "Applicable resource notice",
          "doc": "Purpose: Copy the nonempty notice supplied with the selected resource.\nValue: A readable regular nonsymlink file containing the applicable notice.\nIf omitted: Required for prepare.\nConditions: The helper copies bytes and hashes them; it does not interpret terms or establish authorization. Resource terms are separate from the App/upstream code license. Use an ordinary backend-visible path, not a staged symlink. For a relative filename beginning with a hyphen use ./name or an absolute path; never use the single hyphen as a file path. The helper calls GNU sha256sum without an end-of-options marker. The supplied path must not contain a backslash: GNU checksum escaping makes this helper hash parsing incompatible with that spelling. A dry run can still miss a notice-path failure that appears during actual copying.\nExample: fixtures/GENE-MAP-LICENSE",
          "inputBinding": {
            "prefix": "--license-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--license-file",
            "origin": "local"
          },
          "taffish:inputRole": "input-path"
        },
        {
          "id": "source",
          "type": [
            "null",
            "string"
          ],
          "label": "Exact acquisition provenance",
          "doc": "Purpose: Record the selected resource source in resource.tsv.\nValue: A nonempty http://, https:// or urn: string without ASCII control characters; record a fixed source release and member.\nIf omitted: Required for prepare.\nConditions: This is recorded text only: no network request, supplier verification or URI resolution occurs. The parser only checks the prefix and controls; an accepted string need not be a reachable URL.\nExample: urn:taffish:synthetic-gene-map-v1",
          "inputBinding": {
            "prefix": "--source",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--source",
            "origin": "local"
          }
        },
        {
          "id": "rights_reviewed",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Acknowledge completed rights review",
          "doc": "Purpose: Record that the operator has reviewed acquisition and internal-sharing rights before copying.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Prepare refuses the operation.\nConditions: Enable only after review for the actual input and sharing scope. This flag is an acknowledgment, not a permission grant or proof; never automatically preselect it.\nExample: Enable --rights-reviewed for the stated task.",
          "inputBinding": {
            "prefix": "--rights-reviewed"
          },
          "taffish:cli": {
            "long": "--rights-reviewed",
            "origin": "local"
          }
        },
        {
          "id": "group_readable",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Prepare for an authorized group",
          "doc": "Purpose: Use member directory mode 0750 and file mode 0640, inheriting the parent group.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Use personal member mode 0700 and file mode 0600.\nConditions: An administrator must control the parent and authorized membership. This does not create groups, change the parent, configure container supplemental groups or prove who can read the files. Existing IDs with a different access scope fail.\nExample: Enable --group-readable for the stated task.",
          "inputBinding": {
            "prefix": "--group-readable"
          },
          "taffish:cli": {
            "long": "--group-readable",
            "origin": "local"
          }
        },
        {
          "id": "dry_run",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Inspect import inputs without copying",
          "doc": "Purpose: Check supplied input hash/format, notice, source and available space and print the planned member path.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Attempt the locked staged import or verify-and-skip of an identical existing member.\nConditions: Returns before acquiring the lock, inspecting an existing destination, staging or proving write permission. A successful dry run does not guarantee that the actual import will succeed; a locked or corrupt existing ID can still pass dry run.\nExample: Enable --dry-run for the stated task.",
          "inputBinding": {
            "prefix": "--dry-run"
          },
          "taffish:cli": {
            "long": "--dry-run",
            "origin": "local"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read gene-map helper help",
          "doc": "Purpose: Print the shared prepare/verify usage text and return success.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue the selected mode; a bare helper invocation also prints help and exits zero.\nConditions: Help is processed during option parsing before resource checks. Supply it alone for a predictable query. This helper has no --version or help subcommand.\nExample: Enable --help for the stated task.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        }
      ],
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These documented usages do not consume stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Shared usage text, preparation summary or a verified/prepared path; CWL captures it in report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors are diagnostic text; check exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Every documented option in this helper mode is modeled; native ID/SHA/source grammar, file contents, symlink identity, permissions and free-space checks remain runtime conditions. Duplicate option tokens are not represented; the native parser retains the last value."
        ],
        "missingOutputs": [
          "Only stdout is collected; resource members, locks, staging and permissions are described without executable output collection."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
      },
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Helper options",
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "resource_root"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "resource_root"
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
                        "input": "id"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "id"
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
                        "input": "file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "file"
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
                        "input": "sha256"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "sha256"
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
                        "input": "license_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "license_file"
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
                        "input": "source"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "source"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "severity": "error",
            "doc": "Preparation requires explicit nonempty resource identity, file, digest, notice and source.",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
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
            "key": "rights-acknowledged",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "rights_reviewed"
              },
              "value": true
            },
            "severity": "error",
            "doc": "Preparation, including dry run, requires explicit acknowledgment of completed review.",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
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
        "scenarios": [
          {
            "key": "personal",
            "label": "Prepare a private member",
            "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/gene-map.tsv containing exactly G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF; its SHA256 is 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00. Put a nonempty notice for that owned fixture in fixtures/GENE-MAP-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Omit --group-readable and --dry-run. Successful import produces /resources/alevin-fry/synthetic-v1/ with 0700/0600 modes; an identical complete member is verified and skipped, while changed/corrupt/partial IDs fail without replacement.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-personal",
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
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "group_readable"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "dry_run"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/gene-map.tsv containing exactly G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF; its SHA256 is 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00. Put a nonempty notice for that owned fixture in fixtures/GENE-MAP-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Omit --group-readable and --dry-run. Successful import produces /resources/alevin-fry/synthetic-v1/ with 0700/0600 modes; an identical complete member is verified and skipped, while changed/corrupt/partial IDs fail without replacement. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  },
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": "fixtures/gene-map.tsv"
                  },
                  {
                    "ref": {
                      "input": "sha256"
                    },
                    "value": "816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00"
                  },
                  {
                    "ref": {
                      "input": "license_file"
                    },
                    "value": "fixtures/GENE-MAP-LICENSE"
                  },
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": "urn:taffish:synthetic-gene-map-v1"
                  },
                  {
                    "ref": {
                      "input": "rights_reviewed"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "member"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "authorized-group",
            "label": "Prepare for an authorized site group",
            "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/gene-map.tsv containing exactly G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF; its SHA256 is 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00. Put a nonempty notice for that owned fixture in fixtures/GENE-MAP-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. The administrator prepares the parent with the intended authorized group and access policy. Enable --group-readable, omit --dry-run; the member receives the parent group and 0750/0640 modes. Reuse through an explicit read-only bind under an authorized ordinary-user backend policy. No membership or entitlement is inferred.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-authorized-group",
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
                        "input": "group_readable"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "dry_run"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/gene-map.tsv containing exactly G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF; its SHA256 is 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00. Put a nonempty notice for that owned fixture in fixtures/GENE-MAP-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. The administrator prepares the parent with the intended authorized group and access policy. Enable --group-readable, omit --dry-run; the member receives the parent group and 0750/0640 modes. Reuse through an explicit read-only bind under an authorized ordinary-user backend policy. No membership or entitlement is inferred. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  },
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": "fixtures/gene-map.tsv"
                  },
                  {
                    "ref": {
                      "input": "sha256"
                    },
                    "value": "816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00"
                  },
                  {
                    "ref": {
                      "input": "license_file"
                    },
                    "value": "fixtures/GENE-MAP-LICENSE"
                  },
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": "urn:taffish:synthetic-gene-map-v1"
                  },
                  {
                    "ref": {
                      "input": "rights_reviewed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "group_readable"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "member"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "inspect",
            "label": "Inspect proposed import inputs",
            "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/gene-map.tsv containing exactly G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF; its SHA256 is 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00. Put a nonempty notice for that owned fixture in fixtures/GENE-MAP-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Enable --dry-run. The printed checksum, bytes, record count/columns, scope and path describe a proposal only. No member/lock/stage is created; existing-ID integrity, locks and actual write ability are not checked. Remove --dry-run only when intending the actual authorized import.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-inspect",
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
                        "input": "dry_run"
                      },
                      "value": true
                    }
                  ]
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Create and explicitly expose the existing absolute parent /resources/alevin-fry in the selected backend first; keep it controlled by the preparing user or administrator. Provide --resource-root, --id, --file, --sha256, --license-file and --source, and explicitly acknowledge completed review with --rights-reviewed. For the illustrative synthetic example, prepare fixtures/gene-map.tsv containing exactly G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF; its SHA256 is 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00. Put a nonempty notice for that owned fixture in fixtures/GENE-MAP-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Enable --dry-run. The printed checksum, bytes, record count/columns, scope and path describe a proposal only. No member/lock/stage is created; existing-ID integrity, locks and actual write ability are not checked. Remove --dry-run only when intending the actual authorized import. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  },
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": "fixtures/gene-map.tsv"
                  },
                  {
                    "ref": {
                      "input": "sha256"
                    },
                    "value": "816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00"
                  },
                  {
                    "ref": {
                      "input": "license_file"
                    },
                    "value": "fixtures/GENE-MAP-LICENSE"
                  },
                  {
                    "ref": {
                      "input": "source"
                    },
                    "value": "urn:taffish:synthetic-gene-map-v1"
                  },
                  {
                    "ref": {
                      "input": "rights_reviewed"
                    },
                    "value": true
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
            "results": [
              "stdout",
              "diagnostics",
              "proposal"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "help",
            "label": "Read preparation help",
            "doc": "Enable --help alone; no root, input file or rights acknowledgment is needed for the help query.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "file"
              },
              {
                "input": "sha256"
              },
              {
                "input": "license_file"
              },
              {
                "input": "source"
              },
              {
                "input": "rights_reviewed"
              },
              {
                "input": "group_readable"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable --help alone; no root, input file or rights acknowledgment is needed for the help query. Values describe this example only; they are not defaults or an authorization.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Helper standard output",
            "doc": "Usage, planned/input summary, prepared/already-complete/verified text goes to stdout. A CWL runner captures report.txt.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Helper errors",
            "doc": "Inspect stderr and exit status. Unknown root mode exits 2; validation and operational errors fail without authorizing a repair.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
            ]
          },
          {
            "key": "member",
            "label": "Immutable prepared gene-map member",
            "doc": "On a non-dry successful import, <resource-root>/<id>/ contains exactly gene-map.tsv, LICENSE, resource.tsv, SHA256SUMS and READY. SHA256SUMS covers the first three; READY hashes the inventory. A per-ID .<id>.lock and same-parent temporary stage protect creation. The helper cleans its own stage/lock on handled exit; a lock left by an uncatchable kill requires administrator inspection, never automatic removal. Identical complete data/notice/source/access is skipped. Changed, partial, corrupt, extra-member or symlinked members fail. Personal mode is 0700/0600; group mode 0750/0640 with the parent group. No overwrite or world-readable mode.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
            ],
            "pathFrom": {
              "input": "resource_root"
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
                      "input": "dry_run"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "proposal",
            "label": "Import inspection only",
            "doc": "With --dry-run, stdout describes input hash/size/records/scope/path after content and free-space checks. It returns before locking or inspecting the existing member; no destination success is implied.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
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
                  "op": "eq",
                  "ref": {
                    "input": "dry_run"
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
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      },
      "taffish:verification": []
    },
    {
      "class": "CommandLineTool",
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "id": "#gene-map-verify",
      "label": "Verify a prepared member",
      "doc": "Manage immutable local gene-ID/name mappings for QCatch; this is a separate packaged executable, not an upstream alevin-fry subcommand. Supply the verified member gene-map.tsv explicitly to qcatch --gene_id2name_file. Use the explicit executable token after taf-alevin-fry. The wrapper reconstructs shell command text; fixed profile encoders preserve spaces/apostrophes but reject control characters and unsupported shell transport text. Prefix leading-dash paths with ./ or use absolute paths. Examples need actual backend-visible resources and new writable output locations; no mapper, reference or biological data is bundled. Check exit status and raw files; failed runs can leave partial files. CWL validation does not execute form rules, and result cards are not automatic collectors. Native Mac synthetic checks, source checks and wrapper/compile checks are separate from packaged Linux/container, GUI and scientific validation.",
      "baseCommand": [
        "taf-alevin-fry",
        "qcatch-gene-map",
        "verify"
      ],
      "inputs": [
        {
          "id": "resource_root",
          "type": [
            "null",
            "string"
          ],
          "label": "Existing resource parent",
          "doc": "Purpose: Select the administrator-controlled parent containing immutable resource IDs.\nValue: An existing absolute directory visible inside the selected backend; symlink parents are resolved to their physical directory.\nIf omitted: Required for prepare and verify.\nConditions: The helper does not create or mount this parent. Prepare needs write/access rights; verify can reuse a read-only parent. Select a private parent or an authorized-group site parent and configure actual host/backend paths separately. Kept as a string so CWL does not stage or redirect a persistent resource directory. Neither the supplied root path nor its resolved physical path may contain a backslash: helper checksum parsing is incompatible with that spelling. A dry run does not establish this compatibility for the actual staged copy.\nExample: /resources/alevin-fry",
          "inputBinding": {
            "prefix": "--resource-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--resource-root",
            "origin": "local"
          },
          "taffish:inputRole": "directory-path"
        },
        {
          "id": "id",
          "type": [
            "null",
            "string"
          ],
          "label": "Technology and source revision ID",
          "doc": "Purpose: Choose the immutable member name below --resource-root.\nValue: 1 to 100 ASCII characters; first alphanumeric, remaining letters/digits/underscore/dot/hyphen.\nIf omitted: Required for prepare and verify.\nConditions: Identify the selected technology/source member revision separately from the App version. Existing conflicting or corrupt members fail; there is no force/overwrite option. The form does not enforce the native character/length grammar.\nExample: synthetic-v1",
          "inputBinding": {
            "prefix": "--id",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--id",
            "origin": "local"
          }
        },
        {
          "id": "sha256",
          "type": [
            "null",
            "string"
          ],
          "label": "Expected data SHA256",
          "doc": "Purpose: Check gene-map bytes against an independently recorded digest.\nValue: 64 lowercase hexadecimal characters for the uncompressed data file.\nIf omitted: Required for prepare; verify checks only its saved inventory when this option is omitted or empty.\nConditions: This identifies data bytes, not a release number, supplier authenticity, chemistry compatibility or permission. An empty value does not satisfy prepare. Do not replace a recorded trusted hash merely because a download differs.\nExample: 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00",
          "inputBinding": {
            "prefix": "--sha256",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "taffish:cli": {
            "long": "--sha256",
            "origin": "local"
          }
        },
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read gene-map helper help",
          "doc": "Purpose: Print the shared prepare/verify usage text and return success.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue the selected mode; a bare helper invocation also prints help and exits zero.\nConditions: Help is processed during option parsing before resource checks. Supply it alone for a predictable query. This helper has no --version or help subcommand.\nExample: Enable --help for the stated task.",
          "inputBinding": {
            "prefix": "--help"
          },
          "taffish:cli": {
            "long": "--help",
            "origin": "local",
            "short": "-h"
          }
        }
      ],
      "requirements": [
        {
          "class": "InlineJavascriptRequirement",
          "expressionLib": [
            "function tf_string_v1(value) {\n  if (typeof value !== \"string\") { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (/[\\u0000\\r\\n]/.test(value)) { throw new Error(\"TF_ENCODING_UNSUPPORTED_CONTROL\"); }\n  for (var i = 0; i < value.length; i++) {\n    var c = value.charCodeAt(i);\n    if (c >= 55296 && c <= 56319) {\n      i++;\n      if (i >= value.length || value.charCodeAt(i) < 56320 || value.charCodeAt(i) > 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n    } else if (c >= 56320 && c <= 57343) { throw new Error(\"TF_ENCODING_UNPAIRED_SURROGATE\"); }\n  }\n  return value;\n}\nfunction tf_csv_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push('\"' + tf_string_v1(values[i]).replace(/\"/g, '\"\"') + '\"'); }\n  return out.join(\",\");\n}\nfunction tf_word_v1(value) {\n  value = tf_string_v1(value);\n  if (/[;&|<>`]/.test(value) || value.indexOf(\"$(\") !== -1) { throw new Error(\"TF_ENCODING_UNSUPPORTED_TRANSPORT\"); }\n  return \"'\" + value.replace(/'/g, \"'\\\"'\\\"'\") + \"'\";\n}\nfunction tf_words_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i])); }\n  return out;\n}\nfunction tf_csv_word_v1(values) {\n  var csv = tf_csv_v1(values);\n  return csv === null ? null : tf_word_v1(csv);\n}\nfunction tf_paths_v1(values) {\n  if (!Array.isArray(values)) { throw new Error(\"TF_ENCODING_TYPE\"); }\n  if (values.length === 0) { return null; }\n  var out = [];\n  for (var i = 0; i < values.length; i++) { out.push(tf_word_v1(values[i].path)); }\n  return out;\n}\n"
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These documented usages do not consume stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Shared usage text, preparation summary or a verified/prepared path; CWL captures it in report.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors are diagnostic text; check exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Every documented option in this helper mode is modeled; native ID/SHA/source grammar, file contents, symlink identity, permissions and free-space checks remain runtime conditions. Duplicate option tokens are not represented; the native parser retains the last value."
        ],
        "missingOutputs": [
          "Only stdout is collected; resource members, locks, staging and permissions are described without executable output collection."
        ],
        "basis": "Current pinned App cd07aa4447b9c2f3837f577bd311a14ab33e547c and applicable upstream source. Current-version source, native, format and binding receipts are separately recorded; no prior-version pass is inherited."
      },
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [
          {
            "key": "options",
            "label": "Helper options",
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "sha256"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-data",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "resource_root"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "resource_root"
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
                        "input": "id"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "id"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "severity": "error",
            "doc": "Verification requires a selected root and member ID.",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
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
        "scenarios": [
          {
            "key": "saved-inventory",
            "label": "Verify the stored inventory",
            "doc": "Select the existing member in an explicitly exposed absolute parent. Supply --resource-root and --id; no input data or notice is copied. The selected member must contain exactly the five regular nonsymlink files, valid inventory/READY, matching schema/ID and the expected mode bits for its recorded access scope. Verification checks integrity, not supplier authenticity, authorized group membership or correct gene identities. For this example assume the synthetic-v1 member was prepared from the owned fixture described by prepare. Omit --sha256 to check saved integrity only. The helper prints verified: /resources/alevin-fry/synthetic-v1/gene-map.tsv and makes no resource changes. Supply that gene-map.tsv path explicitly to qcatch --gene_id2name_file after checking gene IDs, symbols and resource rights.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "sha256"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-saved-inventory",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the existing member in an explicitly exposed absolute parent. Supply --resource-root and --id; no input data or notice is copied. The selected member must contain exactly the five regular nonsymlink files, valid inventory/READY, matching schema/ID and the expected mode bits for its recorded access scope. Verification checks integrity, not supplier authenticity, authorized group membership or correct gene identities. For this example assume the synthetic-v1 member was prepared from the owned fixture described by prepare. Omit --sha256 to check saved integrity only. The helper prints verified: /resources/alevin-fry/synthetic-v1/gene-map.tsv and makes no resource changes. Supply that gene-map.tsv path explicitly to qcatch --gene_id2name_file after checking gene IDs, symbols and resource rights. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "verified"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "expected-digest",
            "label": "Verify against an independent digest",
            "doc": "Select the existing member in an explicitly exposed absolute parent. Supply --resource-root and --id; no input data or notice is copied. The selected member must contain exactly the five regular nonsymlink files, valid inventory/READY, matching schema/ID and the expected mode bits for its recorded access scope. Verification checks integrity, not supplier authenticity, authorized group membership or correct gene identities. For the illustrative synthetic example, prepare fixtures/gene-map.tsv containing exactly G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF; its SHA256 is 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00. Put a nonempty notice for that owned fixture in fixtures/GENE-MAP-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Also supply the independently recorded --sha256. A valid stored inventory with different data still fails this explicit check.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "sha256"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-expected-digest",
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
                            "input": "sha256"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "sha256"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the existing member in an explicitly exposed absolute parent. Supply --resource-root and --id; no input data or notice is copied. The selected member must contain exactly the five regular nonsymlink files, valid inventory/READY, matching schema/ID and the expected mode bits for its recorded access scope. Verification checks integrity, not supplier authenticity, authorized group membership or correct gene identities. For the illustrative synthetic example, prepare fixtures/gene-map.tsv containing exactly G1<TAB>GeneOne followed by LF and G2<TAB>GeneTwo followed by LF; its SHA256 is 816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00. Put a nonempty notice for that owned fixture in fixtures/GENE-MAP-LICENSE. The example URN identifies this fabricated fixture. Real inputs require their own reviewed notice, authorized scope, source identity and independently recorded digest; these values never grant permission or auto-fill user inputs. Also supply the independently recorded --sha256. A valid stored inventory with different data still fails this explicit check. Values describe this example only; they are not defaults or an authorization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "resource_root"
                    },
                    "value": "/resources/alevin-fry"
                  },
                  {
                    "ref": {
                      "input": "id"
                    },
                    "value": "synthetic-v1"
                  },
                  {
                    "ref": {
                      "input": "sha256"
                    },
                    "value": "816a621b8c24a7b3abfea1ce4784dcbd868ff0033b1466970bd6d774ac4e8a00"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "verified"
            ],
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          },
          {
            "key": "help",
            "label": "Read verification help",
            "doc": "Enable --help alone; no existing resource is needed. The shared usage lists prepare-only options, which must not be sent to verify.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use explicit backend-visible local paths, or no data for help. This helper does not read stdin or acquire resources."
            },
            "inputs": [
              {
                "input": "resource_root"
              },
              {
                "input": "id"
              },
              {
                "input": "sha256"
              },
              {
                "input": "help"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-help",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "severity": "error",
                "doc": "Select the mode and switches stated in this usage.",
                "evidence": [
                  "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
                ]
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable --help alone; no existing resource is needed. The shared usage lists prepare-only options, which must not be sent to verify. Values describe this example only; they are not defaults or an authorization.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/README.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Helper standard output",
            "doc": "Usage, planned/input summary, prepared/already-complete/verified text goes to stdout. A CWL runner captures report.txt.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Helper errors",
            "doc": "Inspect stderr and exit status. Unknown root mode exits 2; validation and operational errors fail without authorizing a repair.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
            ]
          },
          {
            "key": "verified",
            "label": "Verified resource path",
            "doc": "Successful verification prints <resource-root>/<id>/gene-map.tsv without creating, copying or repairing files. Stored hashes detect drift, not provenance authenticity. Mode bits are checked; group membership/ownership authorization is not established. Missing, corrupt, partial, extra or symlinked members fail; there is no download fallback.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docker/qcatch-gene-map.sh"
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
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      },
      "taffish:verification": []
    },
    {
      "class": "CommandLineTool",
      "id": "#upstream-version",
      "label": "Read alevin-fry version",
      "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry"
      ],
      "inputs": [
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Version query for this exact upstream command path."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "class": "CommandLineTool",
      "id": "#atac-version",
      "label": "Read alevin-fry atac version",
      "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
      "baseCommand": [
        "taf-alevin-fry",
        "alevin-fry",
        "atac"
      ],
      "inputs": [
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Read upstream version",
          "doc": "Purpose: Print the upstream version for this command without processing data.\nValue: A switch with no value; false or null emits no flag.\nIf omitted: Continue normal command dispatch.\nConditions: No data are needed when this is the only supplied flag. Packaging revision -r1 is separate from upstream 0.19.0.\nExample: Enable --version for this usage.",
          "inputBinding": {
            "prefix": "--version"
          },
          "taffish:cli": {
            "long": "--version",
            "origin": "local",
            "short": "-V"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured standard output",
          "doc": "A CWL runner captures stdout here; plain native CLI use retains stdout. Most processing results are separate files described in the result cards.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These usages take named resources or no data, not stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Help/version text, RAD view text, or incidental progress; main analysis files are separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, warnings and errors. Immediate process exits can lose asynchronous log text, so a nonzero exit may have empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The complete normal help option set is modeled using canonical lowercase enum spellings. Case-insensitive spellings accepted by native parsers are not additional enum choices. File content, path identity and accessibility are runtime prerequisites. Native usize fields are limited to CWL signed long (0 through 9223372036854775807) here."
        ],
        "missingOutputs": [
          "Only stdout has standard CWL collection. Result directories, in-place writes and conditional outputs are documented without collection rules."
        ],
        "basis": "Version query for this exact upstream command path."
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
            "label": "Command options",
            "inputs": [
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "Use named local inputs, or no data for help/version. This usage does not consume stdin."
            },
            "inputs": [
              {
                "input": "version"
              }
            ],
            "common": [],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Select the inputs and mode stated in this usage.",
                "evidence": [
                  "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input. Enable --version; stdout identifies upstream 0.19.0; this is an identity query, not analysis. Select a processing entry after checking it. Values are examples, not defaults; prepare these resources before running.",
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
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/main.rs"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Text on standard output",
            "doc": "Native help/version and view output go to stdout. A CWL runner captures this stream to report.txt. Other commands may write progress or no stdout; analysis files are separate.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/run.rs"
            ],
            "output": "captured_stdout"
          },
          {
            "key": "diagnostics",
            "label": "Progress and diagnostics",
            "doc": "stderr carries progress, warnings and errors, possibly empty even on immediate nonzero exits. Inspect exit status and output contents as well as log text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/COMBINE-lab/alevin-fry/blob/1117219ec9cbd070293df0a329a37d9fc44be44a/src/atac/run.rs"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Every modeled option has a binding and the named basic tasks have complete typed examples. Content-dependent restrictions, hidden advanced options, companion identity, path semantics, full output collection and runtime/platform evidence remain partial; current-version receipts are separately scoped in review.json."
        }
      }
    },
    {
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the package help",
      "doc": "Invoke taf-alevin-fry --help with an empty CWL job. Read the help text shipped with alevin-fry 0.19.0-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-alevin-fry",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the help text shipped with alevin-fry 0.19.0-r1 in capture.stdout.",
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
          "doc": "Read the help text shipped with alevin-fry 0.19.0-r1 in capture.stdout."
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
          "evidence": "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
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
            "doc": "Invoke taf-alevin-fry --help with an empty CWL job. Read the help text shipped with alevin-fry 0.19.0-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the help text shipped with alevin-fry 0.19.0-r1 in capture.stdout.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the help text shipped with alevin-fry 0.19.0-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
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
      "doc": "Invoke taf-alevin-fry --version with an empty CWL job. Read the TAFFISH package identity for 0.19.0-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-alevin-fry",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package identity for 0.19.0-r1 in capture.stdout.",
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
          "doc": "Read the TAFFISH package identity for 0.19.0-r1 in capture.stdout."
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
          "evidence": "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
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
            "doc": "Invoke taf-alevin-fry --version with an empty CWL job. Read the TAFFISH package identity for 0.19.0-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the TAFFISH package identity for 0.19.0-r1 in capture.stdout.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package identity for 0.19.0-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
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
      "doc": "Invoke taf-alevin-fry --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
      "baseCommand": [
        "taf-alevin-fry",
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
          "evidence": "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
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
            "doc": "Invoke taf-alevin-fry --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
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
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/docs/help.md",
              "https://github.com/taffish/alevin-fry/blob/cd07aa4447b9c2f3837f577bd311a14ab33e547c/target/taf-alevin-fry-v0.19.0-r1"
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
