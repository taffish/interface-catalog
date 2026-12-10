{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 4,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The fixed packaging tag and digest-verified ARM64 release expose eight named upstream launch aliases, the GUI and persistent-package helpers, and six registered BEAST.app applications. LogAnalyser is shared with its named alias and counted once. Five additional registered applications receive separate entries; the TAFFISH help route is also an entry, giving sixteen. beast2-launch is an internal basename dispatcher and beast2-smoke is packaging test maintenance, not a normal application entry. Generic OS/JRE tools and arbitrary externally installed packages are outside this fixed App inventory. Complete entry coverage does not imply complete option modeling, GUI acceptance, successful particle-mode completion, network package management or scientific validity. All unmodeled controls and observed release limitations are disclosed per entry. Source JAR contents are associated with the fixed image; no independent source-to-binary reproducible-build proof or Git-source equivalence is asserted.",
  "taffish:app": {
    "repository": "https://github.com/taffish/beast2",
    "name": "beast2",
    "version": "2.7.8-r1",
    "command": "taf-beast2"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Run or validate a BEAST model",
      "doc": "Use explicit command mode: taf-beast2 beast. The package is 2.7.8-r1; the bundle launcher is 2.7.7, BEAST.base/BEAST.app are 2.7.8 and Java is 17.0.5. beast -version prints those separate identities, while the model banner says 2.7.8. Bare beast requests a file-selection GUI; for a terminal run supply a model. XML describes data, models, operators, loggers and possibly arbitrary package functionality, so use a trusted model and prepare its referenced resources. The short bitflip fixture checks transport/state files only, not phylogenetic correctness or MCMC convergence. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "beast"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "version",
          "label": "Inspect all component versions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-version"
          },
          "doc": "Purpose: Print launcher, installed BEAST package and Java versions.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -version.",
          "taffish:cli": {
            "origin": "local",
            "short": "-version"
          }
        },
        {
          "id": "beagle_info",
          "label": "List available BEAGLE resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-beagle_info"
          },
          "doc": "Purpose: Query native BEAGLE resources without reading a model.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -beagle_info.",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle_info"
          }
        },
        {
          "id": "model",
          "label": "BEAST model file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1000,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the specified model and associated run object.\nValue: One trusted BEAST XML file, or a supported BEAST JSON model whose filename ends in .json. Supply all model-referenced files/packages separately.\nIf omitted: Native beast opens a GUI file chooser; terminal analysis and validation tasks require a model.\nConditions: The File input stages only this file. Use backend-visible resource paths; -strictversions supports XML only. No stdin model mode is described.\nExample: model.xml"
        },
        {
          "id": "seed",
          "label": "Random seed",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-seed"
          },
          "doc": "Purpose: Initialize the pseudorandom number generator for the model.\nValue: Positive signed 64-bit integer; preserve integer precision in the consumer.\nIf omitted: A seed is generated by the runtime.\nConditions: Must be >0 even for -beagle_info, which is reached after this check. Help and version exit earlier. Same seed does not establish cross-platform or parallel reproducibility.\nExample: 123",
          "taffish:cli": {
            "origin": "local",
            "short": "-seed"
          }
        },
        {
          "id": "threads",
          "label": "Computation threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-threads"
          },
          "doc": "Purpose: Set the thread count made available to BEAST model components.\nValue: Integer thread request; every value <=0 selects the runtime available-processor count, although help specifically mentions -1.\nIf omitted: Native value is 1.\nConditions: Actual use depends on model and libraries. It is not a wall-time or memory limit.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-threads"
          }
        },
        {
          "id": "prefix",
          "label": "Output filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "-prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Prepend a trimmed nonempty string to configured logger filenames and the default state filename.\nValue: A literal filename prefix, possibly including an existing writable directory and separator.\nIf omitted: No explicit prefix; -working can supply the model parent directory.\nConditions: Overrides the prefix supplied by -working. It does not create a directory, relocate input resources or prefix an explicit -statefile. Whitespace-only values are ignored.\nExample: trial.",
          "taffish:cli": {
            "origin": "local",
            "short": "-prefix"
          }
        },
        {
          "id": "statefile",
          "label": "State pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 80,
            "prefix": "-statefile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the state checkpoint to write or restore.\nValue: One writable pathname; on resume it must be the matching existing checkpoint.\nIf omitted: Model basename plus .state, prefixed by -prefix or -working when applicable.\nConditions: A trimmed nonempty explicit path overrides the state prefix logic. The state and existing loggers must match the model on resume; .new and operator metadata can be written.\nExample: saved.state",
          "taffish:cli": {
            "origin": "local",
            "short": "-statefile"
          }
        },
        {
          "id": "working",
          "label": "Place outputs beside the model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "-working"
          },
          "doc": "Purpose: Set the output prefix to the model parent directory.\nValue: A switch with no argument; true emits -working, false/null omit it.\nIf omitted: Use the current directory unless another prefix is supplied.\nConditions: The code sets file.name.prefix; it does not change the operating-system working directory. -prefix overrides it.\nExample: Enable -working.",
          "taffish:cli": {
            "origin": "local",
            "short": "-working"
          }
        },
        {
          "id": "overwrite",
          "label": "Replace existing logs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "-overwrite"
          },
          "doc": "Purpose: Permit the model loggers to replace existing log files.\nValue: A switch with no argument; true emits -overwrite, false/null omit it.\nIf omitted: Default logger mode can prompt or refuse when an output exists.\nConditions: Use isolated output paths. Both overwrite and resume are parsed, with resume forwarded last; this form keeps their tasks separate.\nExample: Enable -overwrite.",
          "taffish:cli": {
            "origin": "local",
            "short": "-overwrite"
          }
        },
        {
          "id": "resume",
          "label": "Continue from a checkpoint",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 110,
            "prefix": "-resume"
          },
          "doc": "Purpose: Restore state and append to matching existing logs.\nValue: A switch with no argument; true emits -resume, false/null omit it.\nIf omitted: Start a new analysis.\nConditions: Requires the corresponding state and log files. The chainLength can represent an additional run on resume; the toy 40-state run continues to 80. Do not infer completed total from the original XML alone.\nExample: Enable -resume.",
          "taffish:cli": {
            "origin": "local",
            "short": "-resume"
          }
        },
        {
          "id": "validate",
          "label": "Parse without running MCMC",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "-validate"
          },
          "doc": "Purpose: Parse and initialize the model without calling its run method.\nValue: A switch with no argument; true emits -validate, false/null omit it.\nIf omitted: Run the model after successful parsing.\nConditions: This is not side-effect-free schema validation: package initialization and -DF expansion may create files. It does not prove data quality or convergence.\nExample: Enable -validate.",
          "taffish:cli": {
            "origin": "local",
            "short": "-validate"
          }
        },
        {
          "id": "java",
          "label": "Prefer Java implementations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 130,
            "prefix": "-java"
          },
          "doc": "Purpose: Set java.only for model components rather than native implementations.\nValue: A switch with no argument; true emits -java, false/null omit it.\nIf omitted: Native implementations may be selected if available.\nConditions: The effect depends on the model components; not a universal sandbox for package code.\nExample: Enable -java.",
          "taffish:cli": {
            "origin": "local",
            "short": "-java"
          }
        },
        {
          "id": "noerr",
          "label": "Suppress standard-error output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 140,
            "prefix": "-noerr"
          },
          "doc": "Purpose: Replace System.err with a discard stream after option parsing.\nValue: A switch with no argument; true emits -noerr, false/null omit it.\nIf omitted: Keep stderr diagnostics.\nConditions: Do not use it to assess success; early launcher messages or existing Log streams may still print.\nExample: Enable -noerr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noerr"
          }
        },
        {
          "id": "strictversions",
          "label": "Require XML-declared packages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 150,
            "prefix": "-strictversions"
          },
          "doc": "Purpose: Load versions named by the model required attribute.\nValue: A switch with no argument; true emits -strictversions, false/null omit it.\nIf omitted: Use packages available through the configured paths.\nConditions: Only supported for XML; the required attribute and matching installed package versions are needed. This form does not fetch them.\nExample: Enable -strictversions.",
          "taffish:cli": {
            "origin": "local",
            "short": "-strictversions"
          }
        },
        {
          "id": "sample_prior",
          "label": "Run a prior-only model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 160,
            "prefix": "-sampleFromPrior"
          },
          "doc": "Purpose: Request sampleFromPrior=true on the parsed run element.\nValue: A switch with no argument; true emits -sampleFromPrior, false/null omit it.\nIf omitted: Use the model run settings.\nConditions: Applicable to a suitable MCMC model; prior-only sampling is a different analysis and requires scientific justification.\nExample: Enable -sampleFromPrior.",
          "taffish:cli": {
            "origin": "local",
            "short": "-sampleFromPrior"
          }
        },
        {
          "id": "window",
          "label": "Use a console window",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 170,
            "prefix": "-window"
          },
          "doc": "Purpose: Launch the JavaFX console-window path.\nValue: A switch with no argument; true emits -window, false/null omit it.\nIf omitted: Use terminal execution when a model is supplied.\nConditions: Needs a working graphical session. GUI behavior is source-reviewed only; not executed in the offline CLI tests.\nExample: Enable -window.",
          "taffish:cli": {
            "origin": "local",
            "short": "-window"
          }
        },
        {
          "id": "options",
          "label": "Open run options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 180,
            "prefix": "-options"
          },
          "doc": "Purpose: Launch the graphical run-options path.\nValue: A switch with no argument; true emits -options, false/null omit it.\nIf omitted: No options dialog is requested.\nConditions: Needs a working graphical session; prefer the beast2-gui service entry when using the packaged browser desktop.\nExample: Enable -options.",
          "taffish:cli": {
            "origin": "local",
            "short": "-options"
          }
        },
        {
          "id": "errors",
          "label": "Numerical error allowance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 190,
            "prefix": "-errors"
          },
          "doc": "Purpose: Set the requested maximum numerical error count in the front-end parser.\nValue: Integer count; negative input is clamped to zero in this front end.\nIf omitted: Native local variable starts at zero.\nConditions: The terminal path does not pass maxErrorCount into BeastMCMC; do not promise that this flag changes its stopping behavior. It is retained for transparent coverage.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-errors"
          }
        },
        {
          "id": "loglevel",
          "label": "Message level",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 200,
            "prefix": "-loglevel",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the BEAST Log level.\nValue: error, warning, info, debug or trace; an unrecognized string leaves the current level unchanged.\nIf omitted: Use the current runtime Log level.\nConditions: This does not silence the launcher or all Java/System.err output.\nExample: warning",
          "taffish:cli": {
            "origin": "local",
            "short": "-loglevel"
          }
        },
        {
          "id": "instances",
          "label": "Parallel likelihood instances",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 210,
            "prefix": "-instances"
          },
          "doc": "Purpose: Set beast.instance.count for model components that divide site patterns.\nValue: Integer request for model-supported instances.\nIf omitted: No explicit beast.instance.count property is set.\nConditions: Use with an appropriate -threads request and a supporting likelihood component. This parser does not validate a positive range; model behavior was not benchmarked.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-instances"
          }
        },
        {
          "id": "beagle",
          "label": "Parsed BEAGLE compatibility switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 220,
            "prefix": "-beagle"
          },
          "doc": "Purpose: Set the front-end useBeagle local variable.\nValue: A switch with no argument; true emits -beagle, false/null omit it.\nIf omitted: No effect from this compatibility switch.\nConditions: The local useBeagle variable is never read after its declaration. This switch alone neither adds preference bits nor independently enables BEAGLE; do not infer a native likelihood selection from it.\nExample: Enable -beagle.",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle"
          }
        },
        {
          "id": "beagle_CPU",
          "label": "Prefer a BEAGLE CPU",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 230,
            "prefix": "-beagle_CPU"
          },
          "doc": "Purpose: Add the CPU processor preference and disable the implicit SSE request.\nValue: A switch with no argument; true emits -beagle_CPU, false/null omit it.\nIf omitted: No explicit CPU bit; the default VECTOR_SSE bit remains unless CPU/GPU disables it.\nConditions: An explicit -beagle_SSE is processed afterward and re-enables SSE. Availability is platform/resource dependent. These are preference bits, not a verified exclusive selection; conflicting bits are not modeled as a native rejection. ARM64 tests established only the resource listing, not GPU/SSE analyses.\nExample: Enable -beagle_CPU.",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle_CPU"
          }
        },
        {
          "id": "beagle_GPU",
          "label": "Prefer a BEAGLE GPU",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 240,
            "prefix": "-beagle_GPU"
          },
          "doc": "Purpose: Add the GPU processor preference and disable the implicit SSE request.\nValue: A switch with no argument; true emits -beagle_GPU, false/null omit it.\nIf omitted: No explicit GPU bit; the default VECTOR_SSE bit remains unless CPU/GPU disables it.\nConditions: An explicit -beagle_SSE is processed afterward and adds CPU and SSE without clearing GPU. Availability is platform/resource dependent. These are preference bits, not a verified exclusive selection; conflicting bits are not modeled as a native rejection. ARM64 tests established only the resource listing, not GPU/SSE analyses.\nExample: Enable -beagle_GPU.",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle_GPU"
          }
        },
        {
          "id": "beagle_SSE",
          "label": "Prefer SSE vectors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 250,
            "prefix": "-beagle_SSE"
          },
          "doc": "Purpose: Add the CPU bit and enable VECTOR_SSE after CPU/GPU handling.\nValue: A switch with no argument; true emits -beagle_SSE, false/null omit it.\nIf omitted: VECTOR_SSE is already requested by default when neither CPU nor GPU is present; either of those disables it unless this switch re-enables it.\nConditions: Parsing order is fixed in the code, independent of argv order. Availability is platform/resource dependent. These are preference bits, not a verified exclusive selection; conflicting bits are not modeled as a native rejection. ARM64 tests established only the resource listing, not GPU/SSE analyses.\nExample: Enable -beagle_SSE.",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle_SSE"
          }
        },
        {
          "id": "beagle_single",
          "label": "Prefer single precision",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 260,
            "prefix": "-beagle_single"
          },
          "doc": "Purpose: Add the BEAGLE single-precision preference.\nValue: A switch with no argument; true emits -beagle_single, false/null omit it.\nIf omitted: No single-precision bit is explicitly added.\nConditions: It does not clear a simultaneously requested double-precision bit. Availability is platform/resource dependent. These are preference bits, not a verified exclusive selection; conflicting bits are not modeled as a native rejection. ARM64 tests established only the resource listing, not GPU/SSE analyses.\nExample: Enable -beagle_single.",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle_single"
          }
        },
        {
          "id": "beagle_double",
          "label": "Prefer double precision",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 270,
            "prefix": "-beagle_double"
          },
          "doc": "Purpose: Add the BEAGLE double-precision preference.\nValue: A switch with no argument; true emits -beagle_double, false/null omit it.\nIf omitted: No double-precision bit is explicitly added.\nConditions: It does not clear a simultaneously requested single-precision bit. Availability is platform/resource dependent. These are preference bits, not a verified exclusive selection; conflicting bits are not modeled as a native rejection. ARM64 tests established only the resource listing, not GPU/SSE analyses.\nExample: Enable -beagle_double.",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle_double"
          }
        },
        {
          "id": "beagle_order",
          "label": "BEAGLE resource order",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 280,
            "prefix": "-beagle_order",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the resource-order property consumed by BEAGLE likelihood code.\nValue: Comma-separated resource identifiers from -beagle_info, supplied as one token.\nIf omitted: No explicit order is set.\nConditions: Use only identifiers available in the actual backend; resource selection was not benchmarked.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle_order"
          }
        },
        {
          "id": "beagle_scaling",
          "label": "BEAGLE scaling strategy",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "default",
                "none",
                "dynamic",
                "always"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 290,
            "prefix": "-beagle_scaling"
          },
          "doc": "Purpose: Set the BEAGLE scaling property.\nValue: default, none, dynamic or always.\nIf omitted: No explicit property is set; native library/model defaults apply.\nConditions: Choosing a strategy does not itself request or prove a BEAGLE execution.\nExample: dynamic",
          "taffish:cli": {
            "origin": "local",
            "short": "-beagle_scaling"
          }
        },
        {
          "id": "definitions",
          "label": "Inline model substitutions",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 300,
            "prefix": "-D",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Replace named placeholders while parsing the model.\nValue: Comma-separated name=value assignments as one token, for example chain=40.\nIf omitted: No inline substitutions.\nConditions: Model placeholders use $(name). Use explicit compatible string values; commas/equal signs follow the native parser, not shell syntax. Repeated occurrences remain manual.\nExample: chain=40",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "definition_file",
          "label": "JSON substitutions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 310,
            "prefix": "-DF",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a JSON dictionary of string substitutions and write the expanded XML.\nValue: One readable JSON object whose values are strings, e.g. {\"chain\":\"40\"}.\nIf omitted: No dictionary loading or automatic expanded XML write is requested.\nConditions: For XML, a default expanded filename is written beside the input (remove trailing .xml, append .out.xml), even with -validate. It can replace an existing file; use -DFout to select a distinct writable destination.\nExample: definitions.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-DF"
          }
        },
        {
          "id": "definition_output",
          "label": "Expanded XML pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 320,
            "prefix": "-DFout",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select where to write substituted XML when -DF enables expansion output.\nValue: One new writable XML pathname with an existing parent.\nIf omitted: With -DF, use the input-derived .out.xml path.\nConditions: This option alone does not activate the -DF expansion-output flag. Avoid the model/definition input paths; JSON model behavior is outside the verified example.\nExample: expanded.xml",
          "taffish:cli": {
            "origin": "local",
            "short": "-DFout"
          }
        },
        {
          "id": "version_file",
          "label": "Allowed service definitions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 330,
            "prefix": "-version_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load services declared in an explicit version.xml for package development.\nValue: One trusted package version.xml with service declarations.\nIf omitted: Use services found from installed packages.\nConditions: Loading a service list neither installs its classes nor checks their safety. Repeated occurrences are available manually.\nExample: version.xml",
          "taffish:cli": {
            "origin": "local",
            "short": "-version_file"
          }
        },
        {
          "id": "packagedir",
          "label": "User package directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 340,
            "prefix": "-packagedir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the Java package-user directory for this invocation.\nValue: A backend-visible directory pathname containing compatible BEAST packages.\nIf omitted: The shell wrapper sets /tmp/beast2-user-packages-<uid>, or BEAST2_USER_PACKAGE_DIR.\nConditions: The outer launcher can initialize packages before this front-end option is parsed. This string does not stage, mount, install or certify a package directory.\nExample: /work/beast-packages",
          "taffish:cli": {
            "origin": "local",
            "short": "-packagedir"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Banner, model progress and queries go to stdout. Model loggers may also write stdout or configured files; this is not a universal tabular analysis result.",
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
          "doc": "Banner, model progress and queries go to stdout. Model loggers may also write stdout or configured files; this is not a universal tabular analysis result."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated -D/-DF/-version_file occurrences and arbitrary JVM tuning remain manual CLI/environment forms. The modeled fields each emit one occurrence. XML/JSON schema contents, package-specific model inputs and their resources are not modeled as command-line options."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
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
                "input": "beagle_info"
              },
              {
                "input": "model"
              },
              {
                "input": "seed"
              },
              {
                "input": "threads"
              },
              {
                "input": "prefix"
              },
              {
                "input": "statefile"
              },
              {
                "input": "working"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "resume"
              },
              {
                "input": "validate"
              },
              {
                "input": "java"
              },
              {
                "input": "noerr"
              },
              {
                "input": "strictversions"
              },
              {
                "input": "sample_prior"
              },
              {
                "input": "window"
              },
              {
                "input": "options"
              },
              {
                "input": "errors"
              },
              {
                "input": "loglevel"
              },
              {
                "input": "instances"
              },
              {
                "input": "beagle"
              },
              {
                "input": "beagle_CPU"
              },
              {
                "input": "beagle_GPU"
              },
              {
                "input": "beagle_SSE"
              },
              {
                "input": "beagle_single"
              },
              {
                "input": "beagle_double"
              },
              {
                "input": "beagle_order"
              },
              {
                "input": "beagle_scaling"
              },
              {
                "input": "definitions"
              },
              {
                "input": "definition_file"
              },
              {
                "input": "definition_output"
              },
              {
                "input": "version_file"
              },
              {
                "input": "packagedir"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-seed",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "seed"
              },
              "value": 0
            },
            "doc": "Native requirement: positive seed.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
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
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "seed"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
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
                "doc": "For this usage, select -help alone; omit -version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "version",
            "label": "Inspect all component versions",
            "doc": "Print launcher, installed BEAST package and Java versions. No model or stdin. Launcher 2.7.7 is not a contradiction of packaged BEAST.base/app 2.7.8.",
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
                "doc": "Print launcher, installed BEAST package and Java versions. No model or stdin. Launcher 2.7.7 is not a contradiction of packaged BEAST.base/app 2.7.8.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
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
                "doc": "For this usage, select -version alone; omit -help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "beagle_info",
            "label": "List available BEAGLE resources",
            "doc": "Query native BEAGLE resources without reading a model. No model or stdin. The offline ARM64 observation lists CPU; it does not establish GPU availability.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "beagle_info"
              }
            ],
            "common": [
              {
                "input": "beagle_info"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Query native BEAGLE resources without reading a model. No model or stdin. The offline ARM64 observation lists CPU; it does not establish GPU availability.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "beagle_info"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-beagle_info",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "beagle_info"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "run",
            "label": "Run a prepared model",
            "doc": "Supply one trusted complete XML model and all referenced resources, with new writable output paths. No stdin. Native logger defaults may ask before overwriting; use a fresh directory. Inspect configured logs and checkpoint, not just Done.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "seed"
              },
              {
                "input": "threads"
              },
              {
                "input": "prefix"
              },
              {
                "input": "statefile"
              },
              {
                "input": "working"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "resume"
              },
              {
                "input": "validate"
              },
              {
                "input": "java"
              },
              {
                "input": "noerr"
              },
              {
                "input": "strictversions"
              },
              {
                "input": "sample_prior"
              },
              {
                "input": "window"
              },
              {
                "input": "options"
              },
              {
                "input": "errors"
              },
              {
                "input": "loglevel"
              },
              {
                "input": "instances"
              },
              {
                "input": "beagle"
              },
              {
                "input": "beagle_CPU"
              },
              {
                "input": "beagle_GPU"
              },
              {
                "input": "beagle_SSE"
              },
              {
                "input": "beagle_single"
              },
              {
                "input": "beagle_double"
              },
              {
                "input": "beagle_order"
              },
              {
                "input": "beagle_scaling"
              },
              {
                "input": "definitions"
              },
              {
                "input": "definition_file"
              },
              {
                "input": "definition_output"
              },
              {
                "input": "version_file"
              },
              {
                "input": "packagedir"
              }
            ],
            "common": [
              {
                "input": "model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one trusted complete XML model and all referenced resources, with new writable output paths. No stdin. Native logger defaults may ask before overwriting; use a fresh directory. Inspect configured logs and checkpoint, not just Done.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.xml"
                    }
                  }
                ]
              },
              {
                "key": "toy",
                "doc": "A 40-step packaged bitflip toy with no external data; technical check only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.xml"
                    }
                  },
                  {
                    "ref": {
                      "input": "java"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 123
                  },
                  {
                    "ref": {
                      "input": "overwrite"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "prefix",
                "doc": "Place logs under a filename prefix and name the checkpoint explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.xml"
                    }
                  },
                  {
                    "ref": {
                      "input": "java"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 123
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "trial."
                  },
                  {
                    "ref": {
                      "input": "statefile"
                    },
                    "value": "saved.state"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-run",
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
                              "input": "beagle_info"
                            }
                          }
                        ]
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model"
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
                          "input": "resume"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model_outputs",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "validate",
            "label": "Initialize a model without MCMC",
            "doc": "Supply the trusted model and enable validate. No stdin. Inspect parse diagnostics; initialization and optional expansion can write files and do not establish scientific validity.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "validate"
              },
              {
                "input": "seed"
              },
              {
                "input": "threads"
              },
              {
                "input": "prefix"
              },
              {
                "input": "statefile"
              },
              {
                "input": "working"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "resume"
              },
              {
                "input": "java"
              },
              {
                "input": "noerr"
              },
              {
                "input": "strictversions"
              },
              {
                "input": "sample_prior"
              },
              {
                "input": "window"
              },
              {
                "input": "options"
              },
              {
                "input": "errors"
              },
              {
                "input": "loglevel"
              },
              {
                "input": "instances"
              },
              {
                "input": "beagle"
              },
              {
                "input": "beagle_CPU"
              },
              {
                "input": "beagle_GPU"
              },
              {
                "input": "beagle_SSE"
              },
              {
                "input": "beagle_single"
              },
              {
                "input": "beagle_double"
              },
              {
                "input": "beagle_order"
              },
              {
                "input": "beagle_scaling"
              },
              {
                "input": "definitions"
              },
              {
                "input": "definition_file"
              },
              {
                "input": "definition_output"
              },
              {
                "input": "version_file"
              },
              {
                "input": "packagedir"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "validate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the trusted model and enable validate. No stdin. Inspect parse diagnostics; initialization and optional expansion can write files and do not establish scientific validity.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.xml"
                    }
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
                "key": "java",
                "doc": "Use Java implementations for the tiny XML model.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.xml"
                    }
                  },
                  {
                    "ref": {
                      "input": "validate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "java"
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
                              "input": "beagle_info"
                            }
                          }
                        ]
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "validate"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "expanded_xml"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "resume",
            "label": "Continue matching state and logs",
            "doc": "Provide the same model and enable resume in a directory containing its matching checkpoint and logs. No stdin. The example assumes model.xml.state and bitflip.log from the toy run; continuation appends states beyond 40.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "resume"
              },
              {
                "input": "seed"
              },
              {
                "input": "threads"
              },
              {
                "input": "prefix"
              },
              {
                "input": "statefile"
              },
              {
                "input": "working"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "validate"
              },
              {
                "input": "java"
              },
              {
                "input": "noerr"
              },
              {
                "input": "strictversions"
              },
              {
                "input": "sample_prior"
              },
              {
                "input": "window"
              },
              {
                "input": "options"
              },
              {
                "input": "errors"
              },
              {
                "input": "loglevel"
              },
              {
                "input": "instances"
              },
              {
                "input": "beagle"
              },
              {
                "input": "beagle_CPU"
              },
              {
                "input": "beagle_GPU"
              },
              {
                "input": "beagle_SSE"
              },
              {
                "input": "beagle_single"
              },
              {
                "input": "beagle_double"
              },
              {
                "input": "beagle_order"
              },
              {
                "input": "beagle_scaling"
              },
              {
                "input": "definitions"
              },
              {
                "input": "definition_file"
              },
              {
                "input": "definition_output"
              },
              {
                "input": "version_file"
              },
              {
                "input": "packagedir"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "resume"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the same model and enable resume in a directory containing its matching checkpoint and logs. No stdin. The example assumes model.xml.state and bitflip.log from the toy run; continuation appends states beyond 40.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.xml"
                    }
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume",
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
                              "input": "beagle_info"
                            }
                          }
                        ]
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "resume"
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model_outputs",
              "checkpoint"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "substitute",
            "label": "Validate an XML with a JSON substitution dictionary",
            "doc": "Supply parameterized.xml with $(chain), definitions.json containing {\"chain\":\"40\"}, and validate=true. No stdin. Read diagnostics and parameterized.out.xml beside the input unless definition_output is chosen.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "definition_file"
              },
              {
                "input": "validate"
              },
              {
                "input": "seed"
              },
              {
                "input": "threads"
              },
              {
                "input": "prefix"
              },
              {
                "input": "statefile"
              },
              {
                "input": "working"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "resume"
              },
              {
                "input": "java"
              },
              {
                "input": "noerr"
              },
              {
                "input": "strictversions"
              },
              {
                "input": "sample_prior"
              },
              {
                "input": "window"
              },
              {
                "input": "options"
              },
              {
                "input": "errors"
              },
              {
                "input": "loglevel"
              },
              {
                "input": "instances"
              },
              {
                "input": "beagle"
              },
              {
                "input": "beagle_CPU"
              },
              {
                "input": "beagle_GPU"
              },
              {
                "input": "beagle_SSE"
              },
              {
                "input": "beagle_single"
              },
              {
                "input": "beagle_double"
              },
              {
                "input": "beagle_order"
              },
              {
                "input": "beagle_scaling"
              },
              {
                "input": "definitions"
              },
              {
                "input": "definition_output"
              },
              {
                "input": "version_file"
              },
              {
                "input": "packagedir"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "definition_file"
              },
              {
                "input": "validate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply parameterized.xml with $(chain), definitions.json containing {\"chain\":\"40\"}, and validate=true. No stdin. Read diagnostics and parameterized.out.xml beside the input unless definition_output is chosen.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "parameterized.xml"
                    }
                  },
                  {
                    "ref": {
                      "input": "definition_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "definitions.json"
                    }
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
                "key": "named-output",
                "doc": "Write expanded XML to a new explicit output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "parameterized.xml"
                    }
                  },
                  {
                    "ref": {
                      "input": "definition_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "definitions.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "validate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "definition_output"
                    },
                    "value": "expanded.xml"
                  },
                  {
                    "ref": {
                      "input": "java"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-substitute",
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
                              "input": "beagle_info"
                            }
                          }
                        ]
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "definition_file"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "validate"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "expanded_xml"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Banner, model progress and queries go to stdout. Model loggers may also write stdout or configured files; this is not a universal tabular analysis result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "model_outputs",
            "label": "Model-defined log files",
            "doc": "Read the actual loggers in the model. Named logs are relative to the working directory unless prefixed; logger headers and Sample/state columns are the raw evidence. -overwrite replaces, -resume appends. No universal count, filename or scientific acceptance threshold is implied.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "checkpoint",
            "label": "State and operator checkpoint",
            "doc": "MCMC normally writes <model-basename>.state with sample number and operators, or explicit statefile; prefix/working affect only the default name. The state XML sample counter is local to the invocation: after the tested 40+40 continuation it still says 40 while the log Sample column reaches 80. MCMC writes chainLength; the logger adds its restored offset separately. Read cumulative progress from the actual logger Sample/state labels and use the checkpoint for state/operator recovery, not as a cumulative completion count. Temporary .new or backup files can occur.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ]
          },
          {
            "key": "expanded_xml",
            "label": "Substituted XML",
            "doc": "With -DF on XML, inspect definition_output or the input-derived .out.xml. This can be written during validation and may live outside the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/beast/BeastMain.java"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "definition_file"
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
      "id": "#treeannotator",
      "class": "CommandLineTool",
      "label": "Summarize a posterior tree set",
      "doc": "Choose a summary topology and annotate nodes from a tree sample. A bare invocation opens the GUI. CLI examples use explicit -file to preserve each pathname: the legacy positional parser joins then splits arguments, so quoted filenames containing spaces can fail. Built-in topology methods are MCC, MSCC and target; height methods are CA, keep, mean and median. Installed packages can add services, so those fields stay text. MCC maximizes summed log clade support; MSCC maximizes summed clade support. A summary is not proof of mixing, convergence or a correctly specified model. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "treeannotator"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "input",
          "label": "Posterior tree file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 900,
            "prefix": "-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the sample of trees to summarize.\nValue: One readable Nexus tree set or one Newick tree per nonempty line. Taxon sets must be consistent.\nIf omitted: No valid terminal analysis without an input; bare invocation launches the GUI.\nConditions: The binding uses -file followed by separate input/output tokens. It does not validate taxon identity or tree metadata. The reference runner rejects spaced filenames by default; its --relax-path-checks setting is required for the explicit spaced-path supplement.\nExample: posterior.trees",
          "taffish:cli": {
            "origin": "local",
            "short": "-file"
          }
        },
        {
          "id": "output",
          "label": "Summary tree pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 910,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the annotated tree into a named file instead of stdout.\nValue: One writable pathname with an existing parent, supplied immediately after input in the -file list.\nIf omitted: Write Nexus to stdout.\nConditions: Existing output may be replaced. Keep it distinct from input and target; capture.stdout is the runner stdout file, not this native output.\nExample: summary.tree"
        },
        {
          "id": "burnin",
          "label": "Tree burn-in percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-burnin"
          },
          "doc": "Purpose: Discard the initial fraction of tree samples before summarizing.\nValue: Integer percentage; valid intended analysis uses 0 through 99. Counts are based on trees, not MCMC state numbers.\nIf omitted: Native value is 10.\nConditions: The native front end explicitly rejects >=100. Keep a nonempty retained set; a negative value is not presented as a sensible analysis. Different postprocessors round burn-in differently.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-burnin"
          }
        },
        {
          "id": "height",
          "label": "Node-height method",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-height",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how output node heights and resulting branch lengths are set.\nValue: Built-ins: CA = common-ancestor heights across samples; keep = retain chosen target heights; mean/median = summarize matching clades. Service names are case-sensitive; full registered descriptions also match.\nIf omitted: Native CA.\nConditions: The chosen branch lengths need not equal the separate height metadata annotation. Additional package methods require the matching installed service.\nExample: CA",
          "taffish:cli": {
            "origin": "local",
            "short": "-height"
          }
        },
        {
          "id": "topology",
          "label": "Summary topology method",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-topology",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the topology that receives the summary annotations.\nValue: Built-ins MCC, MSCC, target; exact registered description text also matches.\nIf omitted: Native MCC.\nConditions: target requires a separate target tree. Supplying target alone does not switch the topology method. New methods may be installed by packages.\nExample: MCC",
          "taffish:cli": {
            "origin": "local",
            "short": "-topology"
          }
        },
        {
          "id": "target",
          "label": "User target tree",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 70,
            "prefix": "-target",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a supplied topology for annotation when topology is target.\nValue: One labeled Newick tree or Nexus file whose first tree is used; taxa must match the posterior set.\nIf omitted: No target is supplied; topology=target then prints a diagnostic and can fail with exit 0.\nConditions: Select topology=target explicitly. A target path is otherwise ignored by the other topology services.\nExample: target.tree",
          "taffish:cli": {
            "origin": "local",
            "short": "-target"
          }
        },
        {
          "id": "limit",
          "label": "Posterior annotation threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "-limit"
          },
          "doc": "Purpose: Restrict annotation of nodes to those meeting the posterior support threshold.\nValue: Probability fraction on the 0 to 1 scale; native parser accepts a double without a front-end range check.\nIf omitted: Native value is 0.0.\nConditions: This filters node annotations, not the input tree sample, and does not certify confidence in the model.\nExample: 0.5",
          "taffish:cli": {
            "origin": "local",
            "short": "-limit"
          }
        },
        {
          "id": "force_discrete",
          "label": "Treat integer traits as categories",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "-forceDiscrete"
          },
          "doc": "Purpose: Summarize integer trait values as discrete categories.\nValue: Select the literal true or false. Each selection sends the option and one separate value. Leaving it unset omits both tokens.\nIf omitted: The corresponding action is not requested.\nConditions: Use only for traits whose integer values are categories. The fixed parser can consume the next option as a value when a switch is sent alone. Both choices supply an explicit value.\nExample: -forceDiscrete true",
          "taffish:cli": {
            "origin": "local",
            "short": "-forceDiscrete"
          }
        },
        {
          "id": "low_mem",
          "label": "Reread trees to reduce memory",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "-lowMem"
          },
          "doc": "Purpose: Use the streaming/re-reading tree set instead of holding every tree in memory.\nValue: Select the literal true or false. Each selection sends the option and one separate value. Leaving it unset omits both tokens.\nIf omitted: The corresponding action is not requested.\nConditions: Slower I/O; does not change the required input format. The fixed parser can consume the next option as a value when a switch is sent alone. Both choices supply an explicit value.\nExample: -lowMem true",
          "taffish:cli": {
            "origin": "local",
            "short": "-lowMem"
          }
        },
        {
          "id": "no_hpd2d",
          "label": "Suppress bivariate HPD estimates",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 110,
            "prefix": "-nohpd2D"
          },
          "doc": "Purpose: Disable bivariate trait HPD calculations.\nValue: Select the literal true or false. Each selection sends the option and one separate value. Leaving it unset omits both tokens.\nIf omitted: The corresponding action is not requested.\nConditions: An explicit -hpd2D value is processed later and enables them again; this is precedence, not a native mutual exclusion. The fixed parser can consume the next option as a value when a switch is sent alone. Both choices supply an explicit value.\nExample: -nohpd2D true",
          "taffish:cli": {
            "origin": "local",
            "short": "-nohpd2D"
          }
        },
        {
          "id": "no_sa",
          "label": "Disable sampled-ancestor interpretation",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "-noSA"
          },
          "doc": "Purpose: Interpret zero-length branches without sampled-ancestor handling.\nValue: Select the literal true or false. Each selection sends the option and one separate value. Leaving it unset omits both tokens.\nIf omitted: The corresponding action is not requested.\nConditions: Match the generating model; this is not a generic data-cleaning option. The fixed parser can consume the next option as a value when a switch is sent alone. Both choices supply an explicit value.\nExample: -noSA true",
          "taffish:cli": {
            "origin": "local",
            "short": "-noSA"
          }
        },
        {
          "id": "hpd2d",
          "label": "Bivariate HPD fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 130,
            "prefix": "-hpd2D"
          },
          "doc": "Purpose: Set the probability mass for bivariate trait HPD estimation and enable it.\nValue: Finite fraction strictly between 0 and 1.\nIf omitted: Native value used by the run is 0.80.\nConditions: Only meaningful for supported paired continuous traits. This field enables the calculation even if nohpd2D was also supplied.\nExample: 0.8",
          "taffish:cli": {
            "origin": "local",
            "short": "-hpd2D"
          }
        },
        {
          "id": "version_files",
          "label": "Service definition files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 850,
            "prefix": "-version_file",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Load additional service registrations before choosing topology/height methods.\nValue: Ordered backend-visible version.xml pathnames, each a separate token.\nIf omitted: Use installed registered services.\nConditions: Requires trusted compatible classes already installed. Strings do not stage or mount files.\nExample: [\"/work/package/version.xml\"]",
          "taffish:cli": {
            "origin": "local",
            "short": "-version_file"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: The annotated Nexus tree goes to stdout when no output pathname is supplied; otherwise stdout may be empty. The result contains metadata and branch lengths, which can differ from original height annotations.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: The annotated Nexus tree goes to stdout when no output pathname is supplied; otherwise stdout may be empty. The result contains metadata and branch lengths, which can differ from original height annotations."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Generic Application -wd remains manual. For the four boolean-valued options select true or false to supply an explicit token, or leave the field unset. The fixed parser can consume the next token after a bare option. The form uses explicit -file for input/output paths."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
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
                "input": "input"
              },
              {
                "input": "output"
              },
              {
                "input": "burnin"
              },
              {
                "input": "height"
              },
              {
                "input": "topology"
              },
              {
                "input": "target"
              },
              {
                "input": "limit"
              },
              {
                "input": "force_discrete"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "no_hpd2d"
              },
              {
                "input": "no_sa"
              },
              {
                "input": "hpd2d"
              },
              {
                "input": "version_files"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "burnin-below-100",
            "severity": "error",
            "assert": {
              "op": "lt",
              "ref": {
                "input": "burnin"
              },
              "value": 100
            },
            "doc": "Native requirement: burnin below 100.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "burnin"
                  }
                }
              ]
            }
          },
          {
            "key": "hpd-fraction",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "hpd2d"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "hpd2d"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Native requirement: hpd fraction.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "hpd2d"
                  }
                }
              ]
            }
          },
          {
            "key": "target-tree-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "target"
              }
            },
            "doc": "The built-in target topology service needs a target tree; without it the native run may fail while returning 0.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ],
            "when": {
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
                  "op": "eq",
                  "ref": {
                    "input": "topology"
                  },
                  "value": "target"
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
                ]
              }
            ],
            "results": [
              "query-help",
              "query-launcher-diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ]
          },
          {
            "key": "stdout",
            "label": "Summarize trees to stdout",
            "doc": "Supply one consistent posterior tree set. No stdin. Default MCC/CA summary goes to stdout. Inspect annotated tree content, the raw tree sample and stderr.",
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
                "input": "output"
              },
              {
                "input": "burnin"
              },
              {
                "input": "height"
              },
              {
                "input": "topology"
              },
              {
                "input": "target"
              },
              {
                "input": "limit"
              },
              {
                "input": "force_discrete"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "no_hpd2d"
              },
              {
                "input": "no_sa"
              },
              {
                "input": "hpd2d"
              },
              {
                "input": "version_files"
              }
            ],
            "common": [
              {
                "input": "input"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one consistent posterior tree set. No stdin. Default MCC/CA summary goes to stdout. Inspect annotated tree content, the raw tree sample and stderr.",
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
                      "location": "posterior.trees"
                    }
                  }
                ]
              },
              {
                "key": "newick",
                "doc": "A one-tree-per-line Newick input is also supported.",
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
                      "location": "posterior.newick"
                    }
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdout",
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
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ]
          },
          {
            "key": "file",
            "label": "Save an annotated summary tree",
            "doc": "Supply the posterior set and a new writable output pathname. No stdin. Read the named Nexus output and stderr.",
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
                "input": "output"
              },
              {
                "input": "burnin"
              },
              {
                "input": "height"
              },
              {
                "input": "topology"
              },
              {
                "input": "target"
              },
              {
                "input": "limit"
              },
              {
                "input": "force_discrete"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "no_hpd2d"
              },
              {
                "input": "no_sa"
              },
              {
                "input": "hpd2d"
              },
              {
                "input": "version_files"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the posterior set and a new writable output pathname. No stdin. Read the named Nexus output and stderr.",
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
                      "location": "posterior.trees"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "summary.tree"
                  }
                ]
              },
              {
                "key": "low-memory",
                "doc": "The tiny test produces the same summary when low-memory reading is requested.",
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
                      "location": "posterior.trees"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "summary.tree"
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "low_mem"
                    },
                    "value": "true"
                  }
                ]
              },
              {
                "key": "discrete-traits",
                "doc": "Enable categorical integer-trait handling on a posterior file from a model with integer categories. Inspect the output tree metadata. The tiny topology fixture only checks parser activation.",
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
                      "location": "posterior.trees"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "summary.tree"
                  },
                  {
                    "ref": {
                      "input": "force_discrete"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "spaced-paths",
                "doc": "With reference runner --relax-path-checks explicitly enabled for filename admission, the -file binding preserves these individual paths. Default cwltool filename policy rejects this supplemental example before argv execution.",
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
                      "location": "posterior with space.trees"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "summary with space.tree"
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ]
          },
          {
            "key": "target",
            "label": "Annotate a chosen topology",
            "doc": "Supply posterior trees, a matching target tree, and topology=target. No stdin. Default output is stdout; set output to save it. keep retains target heights, while annotations summarize sampled clades.",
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
                "input": "topology"
              },
              {
                "input": "target"
              },
              {
                "input": "output"
              },
              {
                "input": "burnin"
              },
              {
                "input": "height"
              },
              {
                "input": "limit"
              },
              {
                "input": "force_discrete"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "no_hpd2d"
              },
              {
                "input": "no_sa"
              },
              {
                "input": "hpd2d"
              },
              {
                "input": "version_files"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "topology"
              },
              {
                "input": "target"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply posterior trees, a matching target tree, and topology=target. No stdin. Default output is stdout; set output to save it. keep retains target heights, while annotations summarize sampled clades.",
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
                      "location": "posterior.trees"
                    }
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": "target"
                  },
                  {
                    "ref": {
                      "input": "target"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.tree"
                    }
                  }
                ]
              },
              {
                "key": "keep-target",
                "doc": "Save annotations while preserving the target branch lengths.",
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
                      "location": "posterior.trees"
                    }
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": "target"
                  },
                  {
                    "ref": {
                      "input": "target"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.tree"
                    }
                  },
                  {
                    "ref": {
                      "input": "height"
                    },
                    "value": "keep"
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "summary.tree"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-target",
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
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "topology"
                      },
                      "value": "target"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "target"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The annotated Nexus tree goes to stdout when no output pathname is supplied; otherwise stdout may be empty. The result contains metadata and branch lengths, which can differ from original height annotations.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ]
          },
          {
            "key": "summary",
            "label": "Annotated Nexus tree",
            "doc": "Read output when named, otherwise stdout/capture.stdout. Inspect taxa, actual topology, branch lengths, posterior and height/CAheight metadata against the raw ordered posterior trees and discarded burn-in. A valid file and stderr are needed even with exit 0.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output"
              }
            }
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/treeannotator-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/treeannotator-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
          },
          {
            "key": "query-launcher-diagnostics",
            "label": "Java launcher diagnostics",
            "kind": "stderr",
            "quantity": "one",
            "doc": "The Java runtime and BEAST launcher can report settings, package loading or invocation on stderr while help is printed on stdout. This stream may be empty in another environment. These messages are not an analysis result.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/treeannotator/TreeAnnotator.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/treeannotator-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/treeannotator-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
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
      "id": "#logcombiner",
      "class": "CommandLineTool",
      "label": "Combine trace logs or tree logs",
      "doc": "Concatenate compatible logs after per-file burn-in and optional thinning. Numerical traces and Nexus tree logs are distinct tasks; do not mix them. Header text is copied from the first file. The script checks column counts but does not ensure matching labels, units or models: different same-width headers are silently combined. For trees, the detector requires the first line to start with #NEXUS; tree rows use the native tree STATE_ spelling. The first preamble/translation table is reused, so taxa and mapping must match. Input state numbers are regenerated in the output. The Wrote count is computed from the generated last state and interval, not an independent input completeness audit. The particle-directory branch writes a combined result then calls an uninitialized legacy formatter; the tiny test ends in NullPointerException despite exit 0. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "logcombiner"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "logs",
          "label": "Input logs",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 900,
            "prefix": "-log",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Combine the listed traces or tree logs in order.\nValue: One or more readable compatible files; each array item is a separate token after -log. Native also accepts repeated -log.\nIf omitted: No input logs selected; bare invocation opens the GUI.\nConditions: Same column count is insufficient: verify identical names, units and model meaning, or identical tree taxa/translation. Use homogeneous trace or Nexus files.\nExample: [\"a.log\",\"b.log\"]",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "output",
          "label": "Combined output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the combined data to a named file.\nValue: Writable path with existing parent, distinct from every input.\nIf omitted: Write data to stdout.\nConditions: Opened/truncated when parsed, before inputs and mutually incompatible thinning settings are checked. Partial output can remain after failure.\nExample: combined.log",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "burnin",
          "label": "Per-file burn-in percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-b"
          },
          "doc": "Purpose: Skip the first fraction of rows/trees in each input.\nValue: Integer percentage from 0 to 100; normal analysis needs retained samples.\nIf omitted: Native value is 10.\nConditions: Floor(data_rows*percentage/100) is discarded separately from each file. 100 can yield an unusable empty result; use <100 for the common tasks. Aliases: -burnin and --burnin.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "resample",
          "label": "State-number resampling interval",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-resample"
          },
          "doc": "Purpose: Retain rows whose original state number is divisible by this interval.\nValue: Positive integer in MCMC state units for resampling. Negative leaves resampling disabled; zero can cause division by zero.\nIf omitted: Native internal value -1 disables resampling.\nConditions: Must be compatible with original sampling intervals for meaningful thinning. Positive resample and positive includeEvery are mutually rejected. Output states are regenerated, not preserved.\nExample: 20",
          "taffish:cli": {
            "origin": "local",
            "short": "-resample"
          }
        },
        {
          "id": "include_every",
          "label": "Keep every sampled interval",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-includeEvery"
          },
          "doc": "Purpose: Derive a resampling interval from this multiplier and the first observed sampling step.\nValue: Positive integer multiplier of the original sample interval; nonpositive disables this request.\nIf omitted: Native value -1.\nConditions: Positive values conflict with positive resample. With -renumber, the sample interval is initialized to 1, so includeEvery never derives a resampling interval and all rows remain. Without renumber, the first retained row is processed before the interval is inferred; use regular compatible input sampling.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-includeEvery"
          }
        },
        {
          "id": "decimal",
          "label": "Use decimal numeric text",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "-decimal"
          },
          "doc": "Purpose: Format decimal-containing trace tokens with a decimal formatter.\nValue: A switch with no argument; true emits -decimal, false/null omit it.\nIf omitted: Keep original trace token text.\nConditions: The streaming tree reader does not call the legacy tree-format function, so do not promise tree branch-length conversion. Integer-looking or exponent-only trace tokens without a decimal point also remain unchanged.\nExample: Enable -decimal.",
          "taffish:cli": {
            "origin": "local",
            "short": "-decimal"
          }
        },
        {
          "id": "renumber",
          "label": "Number output states by one",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "-renumber"
          },
          "doc": "Purpose: Set the output sample interval to 1.\nValue: A switch with no argument; true emits -renumber, false/null omit it.\nIf omitted: Derive an output interval from the original logs or resampling.\nConditions: With explicit -resample, retained records are still filtered before unit labels are assigned. With -includeEvery, initializing the interval to 1 prevents thinning from being derived, so all records remain. This applies to traces and trees; read actual first-column/STATE_ values.\nExample: Enable -renumber.",
          "taffish:cli": {
            "origin": "local",
            "short": "-renumber"
          }
        },
        {
          "id": "particle_dir",
          "label": "Particle run directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 90,
            "prefix": "-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the legacy BEASTLabs particle directory branch.\nValue: Backend-visible directory with particle0 through particle<n-1>, each containing particle_log.\nIf omitted: Use the ordinary explicit-log list branch.\nConditions: Needs particles and one relative particle_log. This string does not stage the directory. This release writes output then raises a legacy formatter exception; the basic example records that limitation.\nExample: particles",
          "taffish:cli": {
            "origin": "local",
            "short": "-dir"
          }
        },
        {
          "id": "particles",
          "label": "Number of particle folders",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "-n"
          },
          "doc": "Purpose: Enumerate particle0 through particle<n-1>.\nValue: Positive integer folder count for a particle-directory task.\nIf omitted: Native -1; ignored without particle_dir.\nConditions: Every expected folder and the relative log file must exist. No claim of successful particle-mode completion is made for this fixed release.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "particle_log",
          "label": "Relative particle log name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 890,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read this relative log name inside each particle folder.\nValue: One relative pathname, not a staged File; native particle mode uses the first -log value.\nIf omitted: No particle log selected.\nConditions: Use only with particle_dir and particles. This is an alternative to ordinary logs; do not fill both in the selected task.\nExample: trace.log",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Combined trace/Nexus goes to stdout unless output is supplied. Help or an error usage message can also go to stdout; it is not necessarily data.",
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
          "doc": "Combined trace/Nexus goes to stdout unless output is supplied. Help or an error usage message can also go to stdout; it is not necessarily data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Banner, loading/burn-in progress, Wrote count and exceptions use stderr. Native catches exceptions without forcing nonzero exit. -o opens/truncates its destination during argument parsing, even before a later validation failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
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
                "input": "logs"
              },
              {
                "input": "output"
              },
              {
                "input": "burnin"
              },
              {
                "input": "resample"
              },
              {
                "input": "include_every"
              },
              {
                "input": "decimal"
              },
              {
                "input": "renumber"
              },
              {
                "input": "particle_dir"
              },
              {
                "input": "particles"
              },
              {
                "input": "particle_log"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "burnin-percentage",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "burnin"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "burnin"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Native requirement: burnin percentage.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "burnin"
                  }
                }
              ]
            }
          },
          {
            "key": "one-thinning-mode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "resample"
                    }
                  },
                  {
                    "op": "gt",
                    "ref": {
                      "input": "resample"
                    },
                    "value": 0
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "include_every"
                    }
                  },
                  {
                    "op": "gt",
                    "ref": {
                      "input": "include_every"
                    },
                    "value": 0
                  }
                ]
              }
            },
            "doc": "Native requirement: one thinning mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ]
          },
          {
            "key": "traces",
            "label": "Combine compatible tab-separated traces",
            "doc": "Supply traces with a header and nonnegative regularly spaced state numbers, identical columns/units, and compatible analysis meaning. No stdin. Default output is stdout; set a new output path to save it.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "logs"
              },
              {
                "input": "output"
              },
              {
                "input": "burnin"
              },
              {
                "input": "resample"
              },
              {
                "input": "include_every"
              },
              {
                "input": "decimal"
              },
              {
                "input": "renumber"
              }
            ],
            "common": [
              {
                "input": "logs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply traces with a header and nonnegative regularly spaced state numbers, identical columns/units, and compatible analysis meaning. No stdin. Default output is stdout; set a new output path to save it.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.log"
                      },
                      {
                        "class": "File",
                        "location": "b.log"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "save",
                "doc": "Keep all rows of the toy traces and save the result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.log"
                      },
                      {
                        "class": "File",
                        "location": "b.log"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "combined.log"
                  }
                ]
              },
              {
                "key": "thin",
                "doc": "Keep the toy states 0 and 20 from each input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.log"
                      },
                      {
                        "class": "File",
                        "location": "b.log"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "include_every"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "combined.log"
                  }
                ]
              },
              {
                "key": "resample-and-renumber",
                "doc": "Use explicit state interval 20 and unit output numbering. The four retained x values are 1, 3, 5, 7.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.log"
                      },
                      {
                        "class": "File",
                        "location": "b.log"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "resample"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "renumber"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "combined.log"
                  }
                ]
              },
              {
                "key": "renumber",
                "doc": "Use unit state labels while retaining all toy rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.log"
                      },
                      {
                        "class": "File",
                        "location": "b.log"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "renumber"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "combined.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-traces",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "logs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "logs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "particle_dir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "particle_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "combined"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ]
          },
          {
            "key": "trees",
            "label": "Combine compatible Nexus tree samples",
            "doc": "Supply Nexus logs starting with #NEXUS and native tree STATE_ rows, with identical taxon mapping and regular sampling. No stdin. Per-file burn-in is removed; the first preamble is reused and states are relabeled.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "logs"
              },
              {
                "input": "output"
              },
              {
                "input": "burnin"
              },
              {
                "input": "resample"
              },
              {
                "input": "include_every"
              },
              {
                "input": "decimal"
              },
              {
                "input": "renumber"
              }
            ],
            "common": [
              {
                "input": "logs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply Nexus logs starting with #NEXUS and native tree STATE_ rows, with identical taxon mapping and regular sampling. No stdin. Per-file burn-in is removed; the first preamble is reused and states are relabeled.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "posterior.trees"
                      },
                      {
                        "class": "File",
                        "location": "other.trees"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "save",
                "doc": "The tiny technical fixture combines two copies to test preservation and labels, not independent biological replicates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "posterior.trees"
                      },
                      {
                        "class": "File",
                        "location": "posterior.trees"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "combined.trees"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trees",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "logs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "logs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "particle_dir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "particle_log"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "combined"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ]
          },
          {
            "key": "particles",
            "label": "Inspect the legacy particle combination mode",
            "doc": "Prepare particles/particle0/trace.log and particle1/trace.log with compatible traces, then supply the directory, count and relative log name. No stdin. This release can write combined output and then raise NullPointerException; inspect the file and stderr and do not claim this mode completed cleanly.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "particle_dir"
              },
              {
                "input": "particles"
              },
              {
                "input": "particle_log"
              },
              {
                "input": "output"
              },
              {
                "input": "burnin"
              },
              {
                "input": "resample"
              },
              {
                "input": "include_every"
              },
              {
                "input": "decimal"
              },
              {
                "input": "renumber"
              }
            ],
            "common": [
              {
                "input": "particle_dir"
              },
              {
                "input": "particles"
              },
              {
                "input": "particle_log"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare particles/particle0/trace.log and particle1/trace.log with compatible traces, then supply the directory, count and relative log name. No stdin. This release can write combined output and then raise NullPointerException; inspect the file and stderr and do not claim this mode completed cleanly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "particle_dir"
                    },
                    "value": "particles"
                  },
                  {
                    "ref": {
                      "input": "particles"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "particle_log"
                    },
                    "value": "trace.log"
                  }
                ]
              },
              {
                "key": "saved-result-before-error",
                "doc": "Save the partial-mode result in an isolated directory; expect the documented post-write exception.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "particle_dir"
                    },
                    "value": "particles"
                  },
                  {
                    "ref": {
                      "input": "particles"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "particle_log"
                    },
                    "value": "trace.log"
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "combined.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-particles",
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
                      "op": "defined",
                      "ref": {
                        "input": "particle_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "particles"
                      }
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "particles"
                      },
                      "value": 0
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "particle_log"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "logs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "combined"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Combined trace/Nexus goes to stdout unless output is supplied. Help or an error usage message can also go to stdout; it is not necessarily data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Banner, loading/burn-in progress, Wrote count and exceptions use stderr. Native catches exceptions without forcing nonzero exit. -o opens/truncates its destination during argument parsing, even before a later validation failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ]
          },
          {
            "key": "combined",
            "label": "Combined trace or Nexus file",
            "doc": "When output is named, inspect that exact file. Count actual retained data rows/trees and compare source order, fields and state relabeling. A Wrote message and zero exit do not establish consistent column meaning or successful particle-mode completion.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogCombiner.java"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output"
              }
            }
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
      "id": "#loganalyser",
      "class": "CommandLineTool",
      "label": "Summarize numeric trace columns",
      "doc": "This alias launches the registered beastfx.app.tools.LogAnalyser application. The full class-name AppLauncher route is the same entry, not another analyzer. Each file is analyzed separately. A bare call requests a file chooser. Data must be tab-delimited with a Sample/state first column and compatible numeric columns. At least two retained samples are needed to derive the sampling interval. Detail output fails when every non-Sample column name has fewer than four characters; use oneline or suitable descriptive labels. stddev is a population standard deviation (division by N); for even N, median is the upper middle observed value. The 95%HPD endpoints use the narrowest span of floor((N-1)*0.95) index steps. ACT uses the first two retained state numbers as interval; ESS and a zero exit are not automatic convergence acceptance. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "loganalyser"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "files",
          "label": "Trace files",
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
          "doc": "Purpose: Analyze each supplied numeric trace separately.\nValue: Ordered readable tab-delimited logs, each with a header and Sample/state first column.\nIf omitted: Open a GUI file chooser.\nConditions: Keep at least two numeric rows after burn-in and regular sample spacing. Do not infer validity from .log suffix. For oneline, match labels across files because the header comes from the first file.\nExample: [\"long.log\",\"long-b.log\"]"
        },
        {
          "id": "burnin",
          "label": "Trace burn-in percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-b"
          },
          "doc": "Purpose: Drop an initial fraction of data rows from each trace.\nValue: Intended integer percentage 0 to 99; source does not enforce that range.\nIf omitted: Native value is 10.\nConditions: Floor(row_count*percentage/100) rows are discarded; at least two must remain. Aliases -burnin and --burnin are equivalent.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "tags",
          "label": "Column names to report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select exact case-sensitive non-Sample column labels.\nValue: Comma-separated names in one token. Native also accepts -tag and --tag.\nIf omitted: Process and display all non-Sample columns.\nConditions: Output follows file column order, not requested tag order. Missing tags may silently yield no statistic columns. Internal whitespace in comma-separated items is not individually trimmed.\nExample: value_x,value_y",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "oneline",
          "label": "One row per input file",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-oneline"
          },
          "doc": "Purpose: Write one tab-separated statistics row per file.\nValue: A switch with no argument; true emits -oneline, false/null omit it.\nIf omitted: Write one detail table per file.\nConditions: Implies quiet analysis. Header comes only from the first input; threaded row order can differ from input order. Use filename, not the synthetic row number, to identify results.\nExample: Enable -oneline.",
          "taffish:cli": {
            "origin": "local",
            "short": "-oneline"
          }
        },
        {
          "id": "threads",
          "label": "One-line analysis threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-threads"
          },
          "doc": "Purpose: Parallelize per-file statistics in oneline mode.\nValue: Integer; >0 creates that many workers, <=0 uses the sequential loop.\nIf omitted: Native value is 1; the option has no effect on detail mode.\nConditions: Threaded output may be reordered; errors in the first file can affect header publication and later workers. Do not use row order as a sample mapping.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-threads"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress analyzer progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "-quiet"
          },
          "doc": "Purpose: Suppress analyzer status/progress updates.\nValue: A switch with no argument; true emits -quiet, false/null omit it.\nIf omitted: Print ordinary progress to stderr.\nConditions: Statistics still go to stdout. Launcher messages, parsing errors and exceptions are not guaranteed silent.\nExample: Enable -quiet.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quiet"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Statistics are written to stdout. Detail tables use formatted values; oneline uses tab-separated per-file rows and a header derived only from the first file. No native output filename option is provided.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Statistics are written to stdout. Detail tables use formatted values; oneline uses tab-separated per-file rows and a header derived only from the first file. No native output filename option is provided."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status updates are normally on stderr; quiet suppresses analyzer progress, but launcher messages and exceptions remain. Missing arguments, short samples and formatter failures can still return 0 and print Done invoking."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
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
                "input": "files"
              },
              {
                "input": "burnin"
              },
              {
                "input": "tags"
              },
              {
                "input": "oneline"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
                ]
              }
            ],
            "results": [
              "query-help",
              "query-launcher-diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
            ]
          },
          {
            "key": "detail",
            "label": "Read a detailed statistics table",
            "doc": "Supply a tab-delimited trace with at least two retained samples and at least one non-Sample header of length >=4. No stdin. Read stdout and stderr; the long.log toy has value_x/value_y labels.",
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
                "input": "burnin"
              },
              {
                "input": "tags"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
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
                "doc": "Supply a tab-delimited trace with at least two retained samples and at least one non-Sample header of length >=4. No stdin. Read stdout and stderr; the long.log toy has value_x/value_y labels.",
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
                        "location": "long.log"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "selected",
                "doc": "Report only value_y for the four-row toy; expect mean 25 and upper-middle median 30.",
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
                        "location": "long.log"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "tags"
                    },
                    "value": "value_y"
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
                "key": "select-detail",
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
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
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
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "oneline"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
            ]
          },
          {
            "key": "oneline",
            "label": "Compare per-file statistics rows",
            "doc": "Supply compatible trace files and enable oneline. No stdin. Read the tab-separated stdout table; verify filename and column labels rather than relying on row order.",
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
                "input": "oneline"
              },
              {
                "input": "burnin"
              },
              {
                "input": "tags"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "oneline"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply compatible trace files and enable oneline. No stdin. Read the tab-separated stdout table; verify filename and column labels rather than relying on row order.",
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
                        "location": "long.log"
                      },
                      {
                        "class": "File",
                        "location": "long-b.log"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "oneline"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "sequential",
                "doc": "Force sequential output and select one column.",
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
                        "location": "long.log"
                      },
                      {
                        "class": "File",
                        "location": "long-b.log"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "oneline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "tags"
                    },
                    "value": "value_x"
                  }
                ]
              },
              {
                "key": "threaded",
                "doc": "Use two workers for separate files; row order is not guaranteed.",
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
                        "location": "long.log"
                      },
                      {
                        "class": "File",
                        "location": "long-b.log"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "oneline"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "burnin"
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
              }
            ],
            "rules": [
              {
                "key": "select-oneline",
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
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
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
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "oneline"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Statistics are written to stdout. Detail tables use formatted values; oneline uses tab-separated per-file rows and a header derived only from the first file. No native output filename option is provided.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status updates are normally on stderr; quiet suppresses analyzer progress, but launcher messages and exceptions remain. Missing arguments, short samples and formatter failures can still return 0 and print Done invoking.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/loganalyser-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/loganalyser-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
          },
          {
            "key": "query-launcher-diagnostics",
            "label": "Java launcher diagnostics",
            "kind": "stderr",
            "quantity": "one",
            "doc": "The Java runtime and BEAST launcher can report settings, package loading or invocation on stderr while help is printed on stdout. This stream may be empty in another environment. These messages are not an analysis result.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/LogAnalyser.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/loganalyser-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/loganalyser-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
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
      "id": "#applauncher",
      "class": "CommandLineTool",
      "label": "List or select installed package applications",
      "doc": "Use the installed application list to choose a tool. The pinned BEAST.app package registers XML2HTMLPaneFX, LogAnalyser, PackageHealthChecker, EBSPAnalyser, DocMaker and TreeTraceAnalysis. LogAnalyser is documented under the loganalyser alias; the others have their own entries. New optional packages can add applications, so this fixed inventory is not a future universal list. With no arguments this command opens a Swing selection window. Class/description lookup prefers exact matches; otherwise exactly one case-insensitive substring match is required. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "applauncher"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "list",
          "label": "List local applications",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list"
          },
          "doc": "Purpose: Print the package, short class name and description for registered installed applications.\nValue: A switch with no argument; true emits -list, false/null omit it.\nIf omitted: No list requested; bare invocation opens a GUI.\nConditions: This is local metadata discovery, unlike packagemanager -list, which retrieves an online catalog.\nExample: Enable -list.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "package_filter",
          "label": "Package exclusion substring",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 900,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply the release-specific package-name filter implemented by -list.\nValue: Case-insensitive package-name substring, passed immediately after -list.\nIf omitted: List all discovered applications.\nConditions: The implementation is inverted: names CONTAINING the substring are excluded. BEAST.app yields an empty table in the fixed image, whereas not-installed-package retains all six. Do not present this as a normal inclusion filter.\nExample: BEAST.app"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help and the local installed-application table use stdout. This listing does not contact the online package catalog.",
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
          "doc": "Help and the local installed-application table use stdout. This listing does not contact the online package catalog."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Arbitrary newly installed application selectors and their private argument lists remain manual; use the explicit fixed application entries for the six packaged tools. App-specific -version_file service overrides remain manual."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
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
                "input": "list"
              },
              {
                "input": "package_filter"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
            ]
          },
          {
            "key": "list",
            "label": "Find locally available applications",
            "doc": "Enable list; no data input or stdin. Read the six fixed application rows, then choose the matching dedicated interface entry. This does not install or update anything.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list"
              }
            ],
            "common": [
              {
                "input": "list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable list; no data input or stdin. Read the six fixed application rows, then choose the matching dedicated interface entry. This does not install or update anything.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "list"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "package_filter"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
            ]
          },
          {
            "key": "filter",
            "label": "Inspect the inverted package filter",
            "doc": "Enable list and supply a package substring. No data input or stdin. This fixed release excludes matching packages; the example intentionally produces an empty table.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list"
              },
              {
                "input": "package_filter"
              }
            ],
            "common": [
              {
                "input": "list"
              },
              {
                "input": "package_filter"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable list and supply a package substring. No data input or stdin. This fixed release excludes matching packages; the example intentionally produces an empty table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "package_filter"
                    },
                    "value": "BEAST.app"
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "list"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "package_filter"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
            ]
          },
          {
            "key": "desktop",
            "label": "Choose an application in the desktop selector",
            "doc": "No data input or stdin. With no options, open the graphical installed-application selector in a prepared display session. The beast2-gui entry with app=applauncher provides the packaged browser desktop; this selection window has not been interactively validated.",
            "kind": "analysis",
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
                "doc": "No data input or stdin. With no options, open the graphical installed-application selector in a prepared display session. The beast2-gui entry with app=applauncher provides the packaged browser desktop; this selection window has not been interactively validated.",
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
                "key": "select-desktop",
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
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "package_filter"
                        }
                      }
                    }
                  ]
                },
                "doc": "Leave the package filter unset and keep -help and -list off to open the application selector.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help and the local installed-application table use stdout. This listing does not contact the online package catalog.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/AppLauncher.java"
            ]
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
      "id": "#ebsp",
      "class": "CommandLineTool",
      "label": "Summarize EBSP population histories",
      "doc": "Convert the population-history log produced by a compatible BEAST EBSP model to a time-indexed summary. Use this for EBSP time:population records, not ordinary scalar traces. The first non-comment row is treated as a header. Each retained record supplies a state field followed by tab-separated time:population pairs (time-only positions can occur). The grid consists of the mean time at each column across retained records; time/population units come from the generating model. The first pass counts the header in the burn-in calculation. A type=\"stepwise\" comment changes an internal field, but interpolation uses the command argument: a linear command remains linear in the checked example. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "applauncher",
        "beastfx.app.tools.EBSPAnalyser"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "input",
          "label": "EBSP history log",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "-inputFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read per-sample population histories for interpolation and summary.\nValue: One tab-delimited EBSP log with a header and numeric state followed by consistent ordered time[:population] columns.\nIf omitted: The native placeholder is not selected and cannot provide a usable analysis.\nConditions: Retained samples need compatible columns, nonempty time/population lists, increasing time points and valid interpolation support. Blank lines can fail the first-pass charAt(0). File extensions do not validate contents.\nExample: ebsp.log",
          "taffish:cli": {
            "origin": "local",
            "short": "-inputFile"
          }
        },
        {
          "id": "type",
          "label": "Population interpolation model",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "linear",
                "stepwise"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-fileType"
          },
          "doc": "Purpose: Choose how each sampled history is evaluated on the average-time grid.\nValue: linear interpolates between successive points; stepwise uses the next interval value. Machine values are lowercase.\nIf omitted: Native linear.\nConditions: Match the generating model. Do not rely on an input comment to override this choice in this release.\nExample: linear",
          "taffish:cli": {
            "origin": "local",
            "short": "-fileType"
          }
        },
        {
          "id": "burnin",
          "label": "EBSP burn-in percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-burnIn"
          },
          "doc": "Purpose: Discard initial sampled histories before computing summaries.\nValue: Intended integer percentage from 0 to 99; the parser does not validate the range.\nIf omitted: Native value is 10.\nConditions: The count includes the non-comment header: floor((header+data rows)*percentage/100) initial data records are skipped by the subsequent loop. Keep valid nonempty histories; extreme values may return no table.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-burnIn"
          }
        },
        {
          "id": "output",
          "label": "Population summary pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 50,
            "prefix": "-outputFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the table to a named file instead of stdout.\nValue: New writable pathname with existing parent.\nIf omitted: Write to stdout; the native placeholder basename not selected also selects stdout.\nConditions: Named output is opened before reading input and may be truncated on failure. Keep it distinct from the input.\nExample: population.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-outputFile"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Summary table columns are time, mean, median, 95HPD lower and 95HPD upper. It goes to stdout unless output is named. These posterior summaries are not automatic model-fit or convergence acceptance.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Summary table columns are time, mean, median, 95HPD lower and 95HPD upper. It goes to stdout unless output is named. These posterior summaries are not automatic model-fit or convergence acceptance."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Generic Application -wd and -version_file overrides remain manual; no externally installed EBSP model parameters are inferred."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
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
                "input": "input"
              },
              {
                "input": "type"
              },
              {
                "input": "burnin"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
                ]
              }
            ],
            "results": [
              "query-help",
              "query-launcher-diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
            ]
          },
          {
            "key": "linear",
            "label": "Summarize linearly interpolated histories",
            "doc": "Supply an EBSP log generated for linear population changes. No stdin. Default linear interpolation writes the summary to stdout; supply output to save it.",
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
                "input": "type"
              },
              {
                "input": "burnin"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "input"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an EBSP log generated for linear population changes. No stdin. Default linear interpolation writes the summary to stdout; supply output to save it.",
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
                      "location": "ebsp.log"
                    }
                  }
                ]
              },
              {
                "key": "saved",
                "doc": "Keep all four invented histories and save the three-point table.",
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
                      "location": "ebsp.log"
                    }
                  },
                  {
                    "ref": {
                      "input": "type"
                    },
                    "value": "linear"
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "population.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-linear",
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
                      "op": "defined",
                      "ref": {
                        "input": "input"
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
                              "input": "type"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "type"
                          },
                          "value": "linear"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "population"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
            ]
          },
          {
            "key": "stepwise",
            "label": "Summarize piecewise constant histories",
            "doc": "Supply a compatible EBSP log and explicitly set type=stepwise. No stdin. Read the resulting population table; a comment alone is insufficient to choose stepwise interpolation in this release.",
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
                "input": "type"
              },
              {
                "input": "burnin"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a compatible EBSP log and explicitly set type=stepwise. No stdin. Read the resulting population table; a comment alone is insufficient to choose stepwise interpolation in this release.",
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
                      "location": "ebsp.log"
                    }
                  },
                  {
                    "ref": {
                      "input": "type"
                    },
                    "value": "stepwise"
                  }
                ]
              },
              {
                "key": "saved",
                "doc": "Keep all four invented histories and save the distinct stepwise estimates.",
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
                      "location": "ebsp.log"
                    }
                  },
                  {
                    "ref": {
                      "input": "type"
                    },
                    "value": "stepwise"
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "population.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stepwise",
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
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "type"
                      },
                      "value": "stepwise"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "population"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Summary table columns are time, mean, median, 95HPD lower and 95HPD upper. It goes to stdout unless output is named. These posterior summaries are not automatic model-fit or convergence acceptance.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
            ]
          },
          {
            "key": "population",
            "label": "Population summary table",
            "doc": "Read output when named or stdout/capture.stdout otherwise. Verify each time-grid value against the raw retained EBSP time columns and the interpolation model; preserve original units. Empty or partial output with exit 0 is possible.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output"
              }
            }
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/ebspanalyser-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/ebspanalyser-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
          },
          {
            "key": "query-launcher-diagnostics",
            "label": "Java launcher diagnostics",
            "kind": "stderr",
            "quantity": "one",
            "doc": "The Java runtime and BEAST launcher can report settings, package loading or invocation on stderr while help is printed on stdout. This stream may be empty in another environment. These messages are not an analysis result.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/EBSPAnalyser.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/ebspanalyser-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/ebspanalyser-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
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
      "id": "#tree-trace",
      "class": "CommandLineTool",
      "label": "Count posterior topology frequencies",
      "doc": "Read a tree sample, discard burn-in, canonicalize each tree topology and report the smallest ordered credible-set prefix reaching the requested mass. Counts reflect sampled topologies, not branch lengths, independent chains, unique biological observations or convergence. Burn-in uses Math.round(tree_count*percentage/100), unlike LogCombiner flooring. The report total number of trees used is the retained denominator. The credible-set trees in total counts only the selected prefix and can exceed the requested percentage because whole topology classes are included. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "applauncher",
        "beastfx.app.tools.TreeTraceAnalysis"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "trees",
          "label": "Posterior Nexus trees",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "-trees",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the posterior tree sample for topology counts.\nValue: One readable Nexus posterior tree file with consistent taxa.\nIf omitted: No usable sample is selected.\nConditions: The common form follows the tested Nexus parser. Preserve input ordering for burn-in and verify the taxon sets; topology statistics discard branch lengths.\nExample: posterior.trees",
          "taffish:cli": {
            "origin": "local",
            "short": "-trees"
          }
        },
        {
          "id": "burnin",
          "label": "Topology burn-in percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-burnin"
          },
          "doc": "Purpose: Skip the initial rounded fraction of trees.\nValue: Intended percentage 0 to 99; no complete front-end range validation is claimed.\nIf omitted: Native value is 10.\nConditions: Uses Math.round, so 10% of eight trees discards one. Keep at least one tree and compare the reported denominator with the actual retained sample.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-burnin"
          }
        },
        {
          "id": "confidence",
          "label": "Credible-set mass percentage",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-confidence"
          },
          "doc": "Purpose: Select the cumulative topology probability mass to report.\nValue: Intended integer percentage from 1 to 100.\nIf omitted: Native value is 95.\nConditions: Whole topology classes are added, so cumulative coverage may exceed the request. It is a sample-frequency summary, not a frequentist confidence statement or a correctness test.\nExample: 95",
          "taffish:cli": {
            "origin": "local",
            "short": "-confidence"
          }
        },
        {
          "id": "output",
          "label": "Topology report pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 50,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the report instead of writing it to stdout.\nValue: New writable pathname with an existing parent.\nIf omitted: Write stdout; native basename [[none]] also means stdout.\nConditions: A named existing output can be replaced; use a different path from the input.\nExample: topologies.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: A text/TSV report gives total retained trees, credible-set size, Rank, Count, Percent, Running and canonical Tree. Default destination is stdout.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: A text/TSV report gives total retained trees, credible-set size, Rank, Count, Percent, Running and canonical Tree. Default destination is stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Generic Application -wd and -version_file overrides remain manual."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java"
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
                "input": "trees"
              },
              {
                "input": "burnin"
              },
              {
                "input": "confidence"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java"
                ]
              }
            ],
            "results": [
              "query-help",
              "query-launcher-diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java"
            ]
          },
          {
            "key": "count",
            "label": "Report topology frequencies",
            "doc": "Supply the posterior tree file, with no stdin. Default burn-in is 10% rounded and mass is 95%; output is stdout. These summaries require separate scientific interpretation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "trees"
              },
              {
                "input": "burnin"
              },
              {
                "input": "confidence"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "trees"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the posterior tree file, with no stdin. Default burn-in is 10% rounded and mass is 95%; output is stdout. These summaries require separate scientific interpretation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trees"
                    },
                    "value": {
                      "class": "File",
                      "location": "posterior.trees"
                    }
                  }
                ]
              },
              {
                "key": "saved",
                "doc": "All eight toy trees: six ((A,B),C), two ((A,C),B), giving 75% and 25%.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trees"
                    },
                    "value": {
                      "class": "File",
                      "location": "posterior.trees"
                    }
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "confidence"
                    },
                    "value": 95
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "topologies.tsv"
                  }
                ]
              },
              {
                "key": "rounded-burnin",
                "doc": "The eight-tree toy drops one tree; the report denominator becomes seven.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trees"
                    },
                    "value": {
                      "class": "File",
                      "location": "posterior.trees"
                    }
                  },
                  {
                    "ref": {
                      "input": "burnin"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "confidence"
                    },
                    "value": 75
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-count",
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
                      "op": "defined",
                      "ref": {
                        "input": "trees"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "topologies"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A text/TSV report gives total retained trees, credible-set size, Rank, Count, Percent, Running and canonical Tree. Default destination is stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java"
            ]
          },
          {
            "key": "topologies",
            "label": "Credible-set report",
            "doc": "Read output when named, else stdout/capture.stdout. Recount the raw posterior tree topology frequencies after the rounded burn-in; check total retained trees, each Count, the denominator of Percent and the final Running mass.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output"
              }
            }
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/treetraceanalysis-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/treetraceanalysis-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
          },
          {
            "key": "query-launcher-diagnostics",
            "label": "Java launcher diagnostics",
            "kind": "stderr",
            "quantity": "one",
            "doc": "The Java runtime and BEAST launcher can report settings, package loading or invocation on stderr while help is printed on stdout. This stream may be empty in another environment. These messages are not an analysis result.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/TreeTraceAnalysis.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/treetraceanalysis-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/treetraceanalysis-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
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
      "id": "#package-health",
      "class": "CommandLineTool",
      "label": "Inspect an installed BEAST package",
      "doc": "Check an already installed package for service declarations, namespace, folder/source layout and example XML parsing. This is developer diagnostics, not a package installer or a proof of scientific validity. The full check can load classes and initialize examples; run only trusted package code in an isolated directory. Offline checks include help, missing inputs/packages, and XML-only parsing of one tiny model in a disposable fixture package. Read both the audit report and stderr for failures. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "applauncher",
        "beastfx.app.tools.PackageHealthChecker"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "package",
          "label": "Installed package name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-package",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the existing package to audit.\nValue: Exact installed BEAST package name, for example BEAST.app.\nIf omitted: A full check requires a package name.\nConditions: Must already be discoverable on the package path. This field neither downloads nor installs anything.\nExample: BEAST.app",
          "taffish:cli": {
            "origin": "local",
            "short": "-package"
          }
        },
        {
          "id": "namespace",
          "label": "Expected Java namespace",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-namespace",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Check that the package classes use the expected Java namespace prefix.\nValue: Java package prefix such as beastfx.\nIf omitted: Argument validation rejects a missing namespace, including in xmlOnly mode.\nConditions: Choose from the package design, not an arbitrary prefix. xmlOnly skips the namespace audit in run(), but does not skip the required input check performed earlier by Application. It is not a full audit substitute.\nExample: beastfx",
          "taffish:cli": {
            "origin": "local",
            "short": "-namespace"
          }
        },
        {
          "id": "output",
          "label": "Audit report pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 40,
            "prefix": "-output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the audit text to a named destination.\nValue: New writable pathname with existing parent.\nIf omitted: Write stdout unless a real output is specified.\nConditions: Opened before package existence is checked. A missing package can leave an empty file and exit 0.\nExample: package-audit.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-output"
          }
        },
        {
          "id": "verbose",
          "label": "Show XML parse diagnostics",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-verbose"
          },
          "doc": "Purpose: Include ordinary messages/errors while parsing examples.\nValue: Select the literal true or false. Each selection sends the option and one separate value. Leaving it unset omits both tokens.\nIf omitted: Suppress ordinary example parsing messages in the audit.\nConditions: Diagnostic visibility is not audit success. The fixed parser can consume the next option as a value when a switch is sent alone. Both choices supply an explicit value.\nExample: -verbose true",
          "taffish:cli": {
            "origin": "local",
            "short": "-verbose"
          }
        },
        {
          "id": "xml_only",
          "label": "Only parse package examples",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-xmlOnly"
          },
          "doc": "Purpose: Skip version/service/namespace/folder/source checks and perform the XML example check.\nValue: Select the literal true or false. Each selection sends the option and one separate value. Leaving it unset omits both tokens.\nIf omitted: Run the full audit.\nConditions: This does not prove that example analyses run successfully. Initialization can execute package code; use only trusted packages. The fixed parser can consume the next option as a value when a switch is sent alone. Both choices supply an explicit value.\nExample: -xmlOnly true",
          "taffish:cli": {
            "origin": "local",
            "short": "-xmlOnly"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Diagnostic report goes to stdout or output. Check the report contents for warnings/errors; the command can return 0 after AppLauncher catches a failure.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Diagnostic report goes to stdout or output. Check the report contents for warnings/errors; the command can return 0 after AppLauncher catches a failure."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Generic Application -wd and -version_file overrides remain manual."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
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
                "input": "package"
              },
              {
                "input": "namespace"
              },
              {
                "input": "output"
              },
              {
                "input": "verbose"
              },
              {
                "input": "xml_only"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
                ]
              }
            ],
            "results": [
              "query-help",
              "query-launcher-diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
            ]
          },
          {
            "key": "full",
            "label": "Check an installed package layout and examples",
            "doc": "Select a trusted installed package and its intended namespace. No stdin. Read the full audit text on stdout or in output; no clean audit result is promised for the packaged example.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "package"
              },
              {
                "input": "namespace"
              },
              {
                "input": "xml_only"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "package"
              },
              {
                "input": "namespace"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a trusted installed package and its intended namespace. No stdin. Read the full audit text on stdout or in output; no clean audit result is promised for the packaged example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "package"
                    },
                    "value": "BEAST.app"
                  },
                  {
                    "ref": {
                      "input": "namespace"
                    },
                    "value": "beastfx"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-full",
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
                      "op": "defined",
                      "ref": {
                        "input": "package"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "namespace"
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
                              "input": "xml_only"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "xml_only"
                          },
                          "value": "false"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "audit"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
            ]
          },
          {
            "key": "xml",
            "label": "Parse only a package example set",
            "doc": "Select a trusted installed package, supply its required namespace and enable xmlOnly. No stdin. Other structural checks are skipped after required-input validation. The example describes the invocation only; full example initialization is not a native PASS claimed by this catalog.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "package"
              },
              {
                "input": "namespace"
              },
              {
                "input": "xml_only"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "package"
              },
              {
                "input": "namespace"
              },
              {
                "input": "xml_only"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a trusted installed package, supply its required namespace and enable xmlOnly. No stdin. Other structural checks are skipped after required-input validation. The example describes the invocation only; full example initialization is not a native PASS claimed by this catalog.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "package"
                    },
                    "value": "BEAST.app"
                  },
                  {
                    "ref": {
                      "input": "namespace"
                    },
                    "value": "beastfx"
                  },
                  {
                    "ref": {
                      "input": "xml_only"
                    },
                    "value": "true"
                  }
                ]
              },
              {
                "key": "toy-package",
                "doc": "Prepare the isolated CatalogProbe package with its version.xml and one trusted toy.xml example. This XML-only case records the one parsed example in audit.txt. An absent lib directory also produces a report warning.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "package"
                    },
                    "value": "CatalogProbe"
                  },
                  {
                    "ref": {
                      "input": "namespace"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "xml_only"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "audit.txt"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-xml",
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
                      "op": "defined",
                      "ref": {
                        "input": "package"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "namespace"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "xml_only"
                      },
                      "value": "true"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "audit"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Diagnostic report goes to stdout or output. Check the report contents for warnings/errors; the command can return 0 after AppLauncher catches a failure.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
            ]
          },
          {
            "key": "audit",
            "label": "Package audit text",
            "doc": "Inspect the report and stderr, not just Done or exit status. An empty output after a missing-package failure is not a successful audit.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output"
              }
            }
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/packagehealthchecker-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/packagehealthchecker-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
          },
          {
            "key": "query-launcher-diagnostics",
            "label": "Java launcher diagnostics",
            "kind": "stderr",
            "quantity": "one",
            "doc": "The Java runtime and BEAST launcher can report settings, package loading or invocation on stderr while help is printed on stdout. This stream may be empty in another environment. These messages are not an analysis result.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/PackageHealthChecker.java",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/packagehealthchecker-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/packagehealthchecker-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
            ]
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
      "id": "#beauti",
      "class": "CommandLineTool",
      "label": "Prepare or edit a BEAST model in BEAUti",
      "doc": "BEAUti is the graphical model editor. A bare invocation opens the editor; use the beast2-gui helper with app=beauti for the packaged browser desktop. The wrapper always prepends -capture. Even help/version handling occurs after JavaFX startup, so they are not headless-safe diagnostics. The printed help contains -xmldat, but the actual parser requires -xmldata; this form uses the implemented spelling. Requires a working display/session and the required backend path/port setup. This entry is source/argument-contract documentation; no interactive GUI, browser rendering, VNC protocol handshake or desktop lifecycle acceptance has been completed. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "beauti"
      ],
      "inputs": [
        {
          "id": "xml",
          "label": "Existing BEAST XML",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-xml",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read existing BEAST XML text for the explicit usexml import action.\nValue: One trusted BEAST 2 XML model with its compatible packages/resources.\nIf omitted: Start from the chosen/default template and imported alignments.\nConditions: Use exit_action=usexml to pass the loaded text through extractSequences and reconnect the model. The default UNKNOWN/usetemplate path merges the template and does not consume this local XML text. GUI and parser compatibility depend on the model/template; arbitrary executable XML is not necessarily round-trippable.\nExample: model.xml",
          "taffish:cli": {
            "origin": "local",
            "short": "-xml"
          }
        },
        {
          "id": "nexus",
          "label": "Nexus alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "-nex",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import Nexus alignment, possibly with supported partitions/traits into the chosen model template.\nValue: One readable Nexus alignment, possibly with supported partitions/traits file.\nIf omitted: Do not import this data source.\nConditions: Keep biological data types, taxa and alignment lengths consistent. Repeated imports and mixed ordered imports remain manual. Actual spelling -xmldata differs from the help typo -xmldat.\nExample: alignment.nex",
          "taffish:cli": {
            "origin": "local",
            "short": "-nex"
          }
        },
        {
          "id": "fasta_nt",
          "label": "Nucleotide FASTA alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 30,
            "prefix": "-fasta_nucleotide",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import aligned nucleotide FASTA into the chosen model template.\nValue: One readable aligned nucleotide FASTA file.\nIf omitted: Do not import this data source.\nConditions: Keep biological data types, taxa and alignment lengths consistent. Repeated imports and mixed ordered imports remain manual. Actual spelling -xmldata differs from the help typo -xmldat.\nExample: alignment.fasta",
          "taffish:cli": {
            "origin": "local",
            "short": "-fasta_nucleotide"
          }
        },
        {
          "id": "fasta_aa",
          "label": "Protein FASTA alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 40,
            "prefix": "-fasta_aminoacid",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import aligned amino-acid FASTA into the chosen model template.\nValue: One readable aligned amino-acid FASTA file.\nIf omitted: Do not import this data source.\nConditions: Keep biological data types, taxa and alignment lengths consistent. Repeated imports and mixed ordered imports remain manual. Actual spelling -xmldata differs from the help typo -xmldat.\nExample: proteins.fasta",
          "taffish:cli": {
            "origin": "local",
            "short": "-fasta_aminoacid"
          }
        },
        {
          "id": "xml_data",
          "label": "Alignment from XML",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "-xmldata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import compatible BEAST XML containing alignment data into the chosen model template.\nValue: One readable compatible BEAST XML containing alignment data file.\nIf omitted: Do not import this data source.\nConditions: Keep biological data types, taxa and alignment lengths consistent. Repeated imports and mixed ordered imports remain manual. Actual spelling -xmldata differs from the help typo -xmldat.\nExample: alignment.xml",
          "taffish:cli": {
            "origin": "local",
            "short": "-xmldata"
          }
        },
        {
          "id": "template",
          "label": "BEAUti template",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-template",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the template used to construct or interpret the model.\nValue: A template name/path resolvable by the installed BEAUti template loader.\nIf omitted: Use the bundled Standard.xml template under the package fxtemplates directory.\nConditions: Needs matching installed components. This string does not stage the template or its referenced fragments.\nExample: Standard.xml",
          "taffish:cli": {
            "origin": "local",
            "short": "-template"
          }
        },
        {
          "id": "exit_action",
          "label": "Action after loading inputs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "-exitaction",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the parser action following data/template/model loading.\nValue: usetemplate = open details from template; usexml = use the loaded XML; writexml = generate/write XML. The parser also has merge, which is outside this form.\nIf omitted: Native action starts UNKNOWN, which uses the template path rather than the text supplied with -xml.\nConditions: For the existing-XML task select usexml explicitly. These options still enter the JavaFX startup path. Do not present writexml as proven headless conversion.\nExample: usetemplate",
          "taffish:cli": {
            "origin": "local",
            "short": "-exitaction"
          }
        },
        {
          "id": "output",
          "label": "Generated XML pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 80,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the XML produced by the write action.\nValue: New writable pathname with existing parent.\nIf omitted: Native beast.xml for the explicit write action; GUI Save controls other destinations.\nConditions: May replace an existing file. Merely setting output does not choose writexml; use a trusted complete model/template and explicit action.\nExample: prepared.xml",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The GUI exposes messages and model editing. Explicit write-XML output uses output (native default beast.xml); interactive save destinations are chosen in the application. stdout is not the resulting model.",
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
          "doc": "The GUI exposes messages and model editing. Explicit write-XML output uses output (native default beast.xml); interactive save destinations are chosen in the application. stdout is not the resulting model."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated ordered import options, -capture (already injected), -noerr, -version_file, -packagedir, the merge exit action, and full template/model editing controls remain manual. Importing multiple data formats has order-dependent template semantics; this form presents separate common imports. Help -help/-h and version -version/-v remain manual graphical diagnostics: the JavaFX startup precedes their handling."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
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
                "input": "xml"
              },
              {
                "input": "nexus"
              },
              {
                "input": "fasta_nt"
              },
              {
                "input": "fasta_aa"
              },
              {
                "input": "xml_data"
              },
              {
                "input": "template"
              },
              {
                "input": "exit_action"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "blank",
            "label": "Start a new model in the editor",
            "doc": "No data input or stdin is required to open the editor. A working display is required; import data and choose scientific settings interactively. Use the browser helper for the packaged virtual display.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "template"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No data input or stdin is required to open the editor. A working display is required; import data and choose scientific settings interactively. Use the browser helper for the packaged virtual display.",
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
                "key": "select-blank",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "xml"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "nexus"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta_nt"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "fasta_aa"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "xml_data"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "exit_action"
                        }
                      }
                    }
                  ]
                },
                "doc": "Start without importing data. Leave -xml, -nex, -fasta_nucleotide, -fasta_aminoacid, -xmldata and -exitaction unset.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ]
          },
          {
            "key": "edit",
            "label": "Import existing BEAST XML with usexml",
            "doc": "Supply a trusted compatible model, its accessible resources and exit_action=usexml in a graphical session. No stdin. This explicitly selects XML extraction/model connection rather than the default template path. Review model settings and save through the GUI; source/transport contract only.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "xml"
              },
              {
                "input": "exit_action"
              },
              {
                "input": "template"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "xml"
              },
              {
                "input": "exit_action"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a trusted compatible model, its accessible resources and exit_action=usexml in a graphical session. No stdin. This explicitly selects XML extraction/model connection rather than the default template path. Review model settings and save through the GUI; source/transport contract only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "xml"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.xml"
                    }
                  },
                  {
                    "ref": {
                      "input": "exit_action"
                    },
                    "value": "usexml"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-edit",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "xml"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "exit_action"
                      },
                      "value": "usexml"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ]
          },
          {
            "key": "nexus",
            "label": "Import a Nexus alignment",
            "doc": "Supply the selected alignment format in a working GUI session; no stdin. Review the template, taxa, data type and scientific settings before saving. These are different import routes, not interchangeable filename suffixes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "nexus"
              },
              {
                "input": "template"
              },
              {
                "input": "exit_action"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "nexus"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the selected alignment format in a working GUI session; no stdin. Review the template, taxa, data type and scientific settings before saving. These are different import routes, not interchangeable filename suffixes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "nexus"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.nex"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-nexus",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "nexus"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ]
          },
          {
            "key": "nucleotide",
            "label": "Import nucleotide FASTA",
            "doc": "Supply the selected alignment format in a working GUI session; no stdin. Review the template, taxa, data type and scientific settings before saving. These are different import routes, not interchangeable filename suffixes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta_nt"
              },
              {
                "input": "template"
              },
              {
                "input": "exit_action"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "fasta_nt"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the selected alignment format in a working GUI session; no stdin. Review the template, taxa, data type and scientific settings before saving. These are different import routes, not interchangeable filename suffixes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta_nt"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-nucleotide",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "fasta_nt"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ]
          },
          {
            "key": "protein",
            "label": "Import protein FASTA",
            "doc": "Supply the selected alignment format in a working GUI session; no stdin. Review the template, taxa, data type and scientific settings before saving. These are different import routes, not interchangeable filename suffixes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta_aa"
              },
              {
                "input": "template"
              },
              {
                "input": "exit_action"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "fasta_aa"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the selected alignment format in a working GUI session; no stdin. Review the template, taxa, data type and scientific settings before saving. These are different import routes, not interchangeable filename suffixes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta_aa"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-protein",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "fasta_aa"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ]
          },
          {
            "key": "xml-data",
            "label": "Import alignment data from XML",
            "doc": "Supply the selected alignment format in a working GUI session; no stdin. Review the template, taxa, data type and scientific settings before saving. These are different import routes, not interchangeable filename suffixes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "xml_data"
              },
              {
                "input": "template"
              },
              {
                "input": "exit_action"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "xml_data"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the selected alignment format in a working GUI session; no stdin. Review the template, taxa, data type and scientific settings before saving. These are different import routes, not interchangeable filename suffixes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "xml_data"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignment.xml"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-xml-data",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "xml_data"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The GUI exposes messages and model editing. Explicit write-XML output uses output (native default beast.xml); interactive save destinations are chosen in the application. stdout is not the resulting model.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ]
          },
          {
            "key": "model",
            "label": "Prepared BEAST XML",
            "doc": "Inspect the saved XML and all referenced alignments/packages. The GUI model choice and scientific settings need author review; a saved file is not a validated analysis.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/inputeditor/BeautiDoc.java"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output"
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
      "id": "#densitree",
      "class": "CommandLineTool",
      "label": "Explore a tree sample in DensiTree",
      "doc": "The bundled DensiTree JAR is version 3.0.2, separate from the BEAST 2.7.8 package version. Open the desktop to view overlaid posterior trees and choose visualization/export settings. The parser first reads nonblank lines from a .densitree file in the working directory, then appends command-line arguments; use a clean directory for predictable settings. Both -help and -h fail during headless GUI construction in the offline observations; no headless help or rendering success is claimed. Requires a working display/session and the required backend path/port setup. This entry is source/argument-contract documentation; no interactive GUI, browser rendering, VNC protocol handshake or desktop lifecycle acceptance has been completed. ",
      "baseCommand": [
        "taf-beast2",
        "densitree"
      ],
      "inputs": [
        {
          "id": "trees",
          "label": "Tree sample to visualize",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1000,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Open a posterior tree file in the desktop.\nValue: One readable compatible tree sample, typically a Nexus posterior tree log.\nIf omitted: Open an empty application window and choose a file interactively.\nConditions: A working display is required before CLI parsing. Read the original tree sample and choose appropriate burn-in/taxon settings in the GUI.\nExample: posterior.trees"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Visualization is in the desktop. Files are written only by selected export actions/options; stdout is not a rendered figure or a scientific acceptance result.",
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
          "doc": "Visualization is in the desktop. Files are written only by selected export actions/options; stdout is not a rendered figure or a scientific acceptance result."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Visualization CLI controls -c/-i/-j/-w/-v/-f/-t/-b/-thin/-geo/-geooffset/-invertLongitude/-scalemode/-li/-o/-kml/-geowidth/-geocolor/-bg/-bd/-pattern/-colorpattern/-linecolortag/-linecolorlegend/-singlechild/-rotatetext/-transform/-allowLeafsToBeMovedIKnowThisMessesUpInternalCladePositions/-optfile/-rootcanaltree/-rawrootcanaltree/-asPDF/-cladeThreshold/-r/-order remain manual. Their presence was inventoried from the exact JAR bytecode; output semantics and interactive control combinations are not all verified."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/bytecode/DensiTree.javap.txt"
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
                "input": "trees"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "empty",
            "label": "Open the tree viewer",
            "doc": "No data input or stdin. Start the desktop in a prepared display and open a tree file interactively. Browser/Desktop rendering has not been validated by this catalog.",
            "kind": "analysis",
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
                "doc": "No data input or stdin. Start the desktop in a prepared display and open a tree file interactively. Browser/Desktop rendering has not been validated by this catalog.",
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
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "trees"
                    }
                  }
                },
                "doc": "Leave the tree file unset to open the viewer first. Use the file-opening task if you want to supply a tree at startup.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/bytecode/DensiTree.javap.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/bytecode/DensiTree.javap.txt"
            ]
          },
          {
            "key": "file",
            "label": "View a posterior tree sample",
            "doc": "Supply one consistent posterior tree file and a working display. No stdin. Inspect the rendered tree set interactively; no output image file is implied by loading it.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "trees"
              }
            ],
            "common": [
              {
                "input": "trees"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one consistent posterior tree file and a working display. No stdin. Inspect the rendered tree set interactively; no output image file is implied by loading it.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trees"
                    },
                    "value": {
                      "class": "File",
                      "location": "posterior.trees"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "trees"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/bytecode/DensiTree.javap.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/bytecode/DensiTree.javap.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Visualization is in the desktop. Files are written only by selected export actions/options; stdout is not a rendered figure or a scientific acceptance result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/bytecode/DensiTree.javap.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/bytecode/DensiTree.javap.txt"
            ]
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
      "id": "#methods-gui",
      "class": "CommandLineTool",
      "label": "Inspect a model methods description",
      "doc": "Open the registered Interactive Methods Section Generator for a BEAST model. It is a JavaFX application; the first argument is a model pathname, not a help flag. The standalone no-argument path does not initialize an MCMC model before XML2Text accesses it; source review indicates a null-model failure, so no usable empty-editor task is claimed. Requires a working display/session and the required backend path/port setup. This entry is source/argument-contract documentation; no interactive GUI, browser rendering, VNC protocol handshake or desktop lifecycle acceptance has been completed. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "applauncher",
        "beastfx.app.methodsection.XML2HTMLPaneFX"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Model XML",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1000,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a trusted BEAST model for interactive methods inspection.\nValue: One compatible BEAST XML model; its beautitemplate or Standard.xml must be available.\nIf omitted: No supported standalone task: the source reaches a null MCMC model in the no-argument path.\nConditions: Needs JavaFX/display and compatible packages. Generated prose needs scientific review; no interactive/export check was performed.\nExample: model.xml"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The methods text and model controls appear inside the GUI. Initialization writes or replaces /tmp/index.html and load() creates/updates an index*.html file in the Java temporary directory for the viewer; these writes do not require an export action. Additional user-selected export/copy/save actions can affect files or clipboard. stdout is not the resulting methods section; GUI effects are source-reviewed only.",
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
          "doc": "The methods text and model controls appear inside the GUI. Initialization writes or replaces /tmp/index.html and load() creates/updates an index*.html file in the Java temporary directory for the viewer; these writes do not require an export action. Additional user-selected export/copy/save actions can affect files or clipboard. stdout is not the resulting methods section; GUI effects are source-reviewed only."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/methodsection/XML2HTMLPaneFX.java"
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
                "input": "model"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "model",
            "label": "Read methods for a model",
            "doc": "Provide a compatible trusted model in a graphical session. No stdin. Read the generated description and verify it against actual model settings before using it in a manuscript.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              }
            ],
            "common": [
              {
                "input": "model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a compatible trusted model in a graphical session. No stdin. Read the generated description and verify it against actual model settings before using it in a manuscript.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "model.xml"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-model",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "model"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/methodsection/XML2HTMLPaneFX.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "temporary_html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/methodsection/XML2HTMLPaneFX.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The methods text and model controls appear inside the GUI. Initialization writes or replaces /tmp/index.html and load() creates/updates an index*.html file in the Java temporary directory for the viewer; these writes do not require an export action. Additional user-selected export/copy/save actions can affect files or clipboard. stdout is not the resulting methods section; GUI effects are source-reviewed only.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/methodsection/XML2HTMLPaneFX.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/methodsection/XML2HTMLPaneFX.java"
            ]
          },
          {
            "key": "temporary_html",
            "label": "Viewer HTML side effects",
            "doc": "Initialization writes /tmp/index.html, replacing an existing file. The viewer also creates and updates index*.html in the Java temporary directory, whose actual pathname is printed on stderr. These are automatic GUI working files rather than an accepted manuscript/export; no GUI execution was performed.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/methodsection/XML2HTMLPaneFX.java"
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
      "id": "#docmaker",
      "class": "CommandLineTool",
      "label": "Generate installed plugin documentation",
      "doc": "DocMaker documents services available from installed BEAST packages. It initializes JFXPanel before processing its arguments, so even generation needs a display. It does not implement -help; a first argument other than -javadoc is taken as an output directory. Requires a working display/session and the required backend path/port setup. This entry is source/argument-contract documentation; no interactive GUI, browser rendering, VNC protocol handshake or desktop lifecycle acceptance has been completed. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "applauncher",
        "beastfx.app.tools.DocMaker"
      ],
      "inputs": [
        {
          "id": "directory",
          "label": "Documentation destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1000,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write HTML documentation for the installed plugin classes into this directory.\nValue: Existing writable backend-visible directory with room for index.html, contents.html, front.html, doc.css, beast.png and class-named HTML pages.\nIf omitted: Native /tmp; the common task asks for a distinct prepared directory.\nConditions: The source opens named files without creating the directory and can replace previous documentation. Needs a display, trusted installed classes and a destination distinct from source/input directories.\nExample: docs-out"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "HTML/CSS/PNG files are written in the selected directory; stdout is not the generated documentation. Actual HTML rendering and completeness are not checked by this catalog.",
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
          "doc": "HTML/CSS/PNG files are written in the selected directory; stdout is not the generated documentation. Actual HTML rendering and completeness are not checked by this catalog."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The special -javadoc path prints class descriptions and input tip text through Log.info for developers to insert into SDK documentation; it does not edit source files. This is not a normal HTML export and remains a manual developer-only mode. Extra positional arguments are not part of the common form."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/DocMaker.java"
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
                "input": "directory"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "html",
            "label": "Generate plugin HTML pages",
            "doc": "Prepare an empty writable docs-out directory in a graphical session and supply its path. No stdin. Retrieve the generated HTML/CSS/PNG files; the example is a source-based contract and was not executed.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              }
            ],
            "common": [
              {
                "input": "directory"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare an empty writable docs-out directory in a graphical session and supply its path. No stdin. Retrieve the generated HTML/CSS/PNG files; the example is a source-based contract and was not executed.",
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
                    "value": "docs-out"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-html",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "directory"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/DocMaker.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "documentation"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/DocMaker.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "HTML/CSS/PNG files are written in the selected directory; stdout is not the generated documentation. Actual HTML rendering and completeness are not checked by this catalog.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/DocMaker.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and exceptions may appear on stderr even when exit status is 0. Inspect the actual result and stderr; a launcher Done message is not proof of successful analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/DocMaker.java"
            ]
          },
          {
            "key": "documentation",
            "label": "Generated documentation files",
            "doc": "Retrieve the selected existing directory. Inspect index, contents, stylesheet, image and class pages and their links; generation is source-reviewed only, not a GUI or HTML-render acceptance.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/BEAST.app/beastfx/app/tools/DocMaker.java"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "directory"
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
      "id": "#gui",
      "class": "CommandLineTool",
      "label": "Open a packaged BEAST browser desktop",
      "doc": "The helper creates a virtual X display, window manager, localhost VNC server and noVNC proxy for one application. The default is BEAUti. Prepare a backend port mapping separately, for example Docker/Podman host 127.0.0.1:8765 to container 5801, then set host_port=8765 so the printed URL matches. A URL option does not create a port mapping or tunnel. The source readiness check combines process liveness, an HTTP vnc.html request and a stable visible window; it does not establish a successful browser-to-VNC protocol handshake. packagemanager is accepted by --app, but its native no-argument path prints CLI help and exits; do not promise a persistent package-manager window for that selection. Requires a working display/session and the required backend path/port setup. This entry is source/argument-contract documentation; no interactive GUI, browser rendering, VNC protocol handshake or desktop lifecycle acceptance has been completed. ",
      "baseCommand": [
        "taf-beast2",
        "beast2-gui"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "app",
          "label": "Desktop application",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "beauti",
                "beast",
                "densitree",
                "treeannotator",
                "logcombiner",
                "packagemanager",
                "applauncher"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--app"
          },
          "doc": "Purpose: Select the program launched in the virtual display.\nValue: beauti, beast, densitree, treeannotator, logcombiner, packagemanager or applauncher.\nIf omitted: Native beauti.\nConditions: The helper validates the spelling, not the application readiness. packagemanager without extra arguments prints CLI help and exits. Application arguments after -- need to match the selected program.\nExample: beauti",
          "taffish:cli": {
            "origin": "local",
            "long": "--app"
          }
        },
        {
          "id": "port",
          "label": "Container HTTP port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--port"
          },
          "doc": "Purpose: Choose the noVNC HTTP listening port inside the container.\nValue: Integer 1 through 65535.\nIf omitted: Native 5801.\nConditions: Needs a free port and the corresponding separately configured host mapping.\nExample: 5801",
          "taffish:cli": {
            "origin": "local",
            "long": "--port"
          }
        },
        {
          "id": "vnc_port",
          "label": "Internal VNC port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--vnc-port"
          },
          "doc": "Purpose: Choose the localhost VNC port used by x11vnc and the proxy.\nValue: Integer 1 through 65535.\nIf omitted: Native 5901.\nConditions: This internal service is separate from the HTTP port; choose a free nonconflicting port.\nExample: 5901",
          "taffish:cli": {
            "origin": "local",
            "long": "--vnc-port"
          }
        },
        {
          "id": "host_port",
          "label": "Port printed in the URL",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--host-port"
          },
          "doc": "Purpose: Set the host-side port shown in the startup URL and tunnel hint.\nValue: Integer 1 through 65535.\nIf omitted: Falls back to the selected container HTTP port.\nConditions: Display only; does not publish or forward a port.\nExample: 8765",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
          }
        },
        {
          "id": "display",
          "label": "Virtual X display",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--display",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the X display number created for this session.\nValue: Colon followed by a positive decimal integer, e.g. :1. This helper rejects :0.\nIf omitted: Native :1.\nConditions: Use an unused display in the container. This does not select the host desktop.\nExample: :1",
          "taffish:cli": {
            "origin": "local",
            "long": "--display"
          }
        },
        {
          "id": "geometry",
          "label": "Virtual screen size",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--geometry",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the virtual desktop width and height in pixels.\nValue: Positive decimal WIDTHxHEIGHT, such as 1440x900.\nIf omitted: Native 1440x900.\nConditions: With fitting enabled, width-20 must be >=320 and height-top_offset-34 must be >=240. no_fit bypasses that minimum-fit check, not the positive geometry check.\nExample: 1440x900",
          "taffish:cli": {
            "origin": "local",
            "long": "--geometry"
          }
        },
        {
          "id": "top_offset",
          "label": "Window top margin",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--window-top-offset"
          },
          "doc": "Purpose: Reserve vertical space above the fitted application window.\nValue: Nonnegative integer pixels.\nIf omitted: Native 48.\nConditions: Used only when fitting is enabled. The resulting fitted client area must meet the geometry minimum.\nExample: 48",
          "taffish:cli": {
            "origin": "local",
            "long": "--window-top-offset"
          }
        },
        {
          "id": "no_fit",
          "label": "Keep native window dimensions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "--no-fit-window"
          },
          "doc": "Purpose: Disable the helper window sizing/positioning step.\nValue: A switch with no argument; true emits --no-fit-window, false/null omit it.\nIf omitted: Fit the detected application window inside the virtual screen.\nConditions: Does not alter the virtual screen size or guarantee the application fits.\nExample: Enable --no-fit-window.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-fit-window"
          }
        },
        {
          "id": "bind_address",
          "label": "Proxy listen address",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--bind-address",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the noVNC proxy listening address in the container.\nValue: Nonempty address accepted by the proxy, e.g. 0.0.0.0.\nIf omitted: Native 0.0.0.0.\nConditions: Container binding and host port mapping are separate. Prepare the intended host-only mapping or tunnel outside this form.\nExample: 0.0.0.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--bind-address"
          }
        },
        {
          "id": "url_host",
          "label": "Hostname printed in the URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 110,
            "prefix": "--url-host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the host string displayed to the browser user.\nValue: Nonempty hostname/address text.\nIf omitted: Native 127.0.0.1.\nConditions: Display only; it does not configure network routes, TLS, binding or a tunnel.\nExample: 127.0.0.1",
          "taffish:cli": {
            "origin": "local",
            "long": "--url-host"
          }
        },
        {
          "id": "password",
          "label": "VNC password",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--password",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Ask x11vnc to use a password file for the session.\nValue: A nonempty disposable password string; use a safe dummy in examples, never a real secret.\nIf omitted: No password is set by default.\nConditions: The value is passed on a process command line and the helper auth file is under its log directory; do not treat it as a secret-management interface. An explicitly empty value is rejected by shell parameter validation before startup, even if --no-password follows. Omit password or supply --no-password to leave authentication unset; a later --no-password clears a nonempty value.\nExample: example-local-pass",
          "taffish:cli": {
            "origin": "local",
            "long": "--password"
          }
        },
        {
          "id": "no_password",
          "label": "Clear the session password",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 130,
            "prefix": "--no-password"
          },
          "doc": "Purpose: Reset the helper password value to empty.\nValue: A switch with no argument; true emits --no-password, false/null omit it.\nIf omitted: Use the current password setting, which is empty by default.\nConditions: In this binding order it follows password, so if both are provided it clears the password. This is documented precedence, not a native mutual-exclusion error.\nExample: Enable --no-password.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-password"
          }
        },
        {
          "id": "startup_timeout",
          "label": "Readiness polling limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 140,
            "prefix": "--startup-timeout"
          },
          "doc": "Purpose: Limit helper startup polling loops while waiting for X/window/HTTP readiness.\nValue: Positive integer nominal seconds.\nIf omitted: Native 90.\nConditions: The code uses loop counts and subprocess checks, so this is not an exact whole-lifecycle wall-clock deadline. It does not stop an already ready application after this duration.\nExample: 90",
          "taffish:cli": {
            "origin": "local",
            "long": "--startup-timeout"
          }
        },
        {
          "id": "app_args",
          "label": "Arguments for the chosen application",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1000,
            "prefix": "--",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Forward an ordered argv list after the helper separator.\nValue: One literal token per item; they belong to the selected app, not to beast2-gui.\nIf omitted: Start the chosen application without extra arguments.\nConditions: Use the corresponding entry contract for valid flags and resource paths. No shell expansion or piping is constructed. These strings do not stage referenced files.\nExample: [\"posterior.trees\"]"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the launcher's usage and options on stdout. This query does not start the service. Outside these queries: A startup card prints application, URL/tunnel hint, log directory, geometry and shutdown instructions. A printed URL or Ready line is not proof of a usable browser session.",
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
          "doc": "Read the launcher's usage and options on stdout. This query does not start the service. Outside these queries: A startup card prints application, URL/tunnel hint, log directory, geometry and shutdown instructions. A printed URL or Ready line is not proof of a usable browser session."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Helper diagnostics use stderr; application/X/VNC/proxy logs are in /tmp/beast2-gui-<pid>. Early invalid parameters exit before service startup. Ordinary GUI/service execution has not been tested here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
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
                "input": "app"
              },
              {
                "input": "port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "top_offset"
              },
              {
                "input": "no_fit"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "password"
              },
              {
                "input": "no_password"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "app_args"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "valid-port",
            "severity": "error",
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
            "doc": "Native requirement: valid port.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "port"
                  }
                }
              ]
            }
          },
          {
            "key": "valid-vnc_port",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "vnc_port"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "vnc_port"
                  },
                  "value": 65535
                }
              ]
            },
            "doc": "Native requirement: valid vnc_port.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "vnc_port"
                  }
                }
              ]
            }
          },
          {
            "key": "valid-host_port",
            "severity": "error",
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
            "doc": "Native requirement: valid host_port.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "host_port"
                  }
                }
              ]
            }
          },
          {
            "key": "nonnegative-top-offset",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "top_offset"
              },
              "value": 0
            },
            "doc": "Native requirement: nonnegative top offset.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "top_offset"
                  }
                }
              ]
            }
          },
          {
            "key": "nonempty-bind_address",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "bind_address"
              },
              "value": ""
            },
            "doc": "Native requirement: nonempty bind_address.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "bind_address"
                  }
                }
              ]
            }
          },
          {
            "key": "nonempty-url_host",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "url_host"
              },
              "value": ""
            },
            "doc": "Native requirement: nonempty url_host.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "url_host"
                  }
                }
              ]
            }
          },
          {
            "key": "nonempty-password",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "password"
              },
              "value": ""
            },
            "doc": "Native requirement: nonempty password.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "password"
                  }
                }
              ]
            }
          },
          {
            "key": "positive-timeout",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "startup_timeout"
              },
              "value": 0
            },
            "doc": "Native requirement: positive timeout.",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ],
            "when": {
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
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ]
          },
          {
            "key": "beauti",
            "label": "Start the default model editor desktop",
            "doc": "Prepare a free display and a host-only mapping matching container port 5801; no data or stdin required. Bare helper defaults to BEAUti. The printed URL is a connection hint, not evidence that the browser session works.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "app"
              },
              {
                "input": "port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "top_offset"
              },
              {
                "input": "no_fit"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "password"
              },
              {
                "input": "no_password"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "app_args"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a free display and a host-only mapping matching container port 5801; no data or stdin required. Bare helper defaults to BEAUti. The printed URL is a connection hint, not evidence that the browser session works.",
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
                "key": "select-beauti",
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
                        "op": "defined",
                        "ref": {
                          "input": "app"
                        }
                      }
                    }
                  ]
                },
                "doc": "Leave --app unset to start the default editor and keep --help off; the desktop settings can still be configured.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session_logs",
              "browser"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ]
          },
          {
            "key": "selected",
            "label": "Start a selected desktop application",
            "doc": "Choose a supported app and prepare matching port mapping/tunnel and graphical resources. No stdin. App arguments are literal tokens; referenced files must already be backend-visible. GUI execution remains unverified.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "app"
              },
              {
                "input": "port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "top_offset"
              },
              {
                "input": "no_fit"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "password"
              },
              {
                "input": "no_password"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "app_args"
              }
            ],
            "common": [
              {
                "input": "app"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a supported app and prepare matching port mapping/tunnel and graphical resources. No stdin. App arguments are literal tokens; referenced files must already be backend-visible. GUI execution remains unverified.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "app"
                    },
                    "value": "densitree"
                  }
                ]
              },
              {
                "key": "host-port",
                "doc": "With a separately prepared host 8765 -> container 5801 mapping, print the matching URL.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "app"
                    },
                    "value": "beauti"
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 8765
                  }
                ]
              },
              {
                "key": "trees",
                "doc": "Open an already visible posterior.trees in DensiTree; no file is staged by this string list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "app"
                    },
                    "value": "densitree"
                  },
                  {
                    "ref": {
                      "input": "app_args"
                    },
                    "value": [
                      "posterior.trees"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-selected",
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
                      "op": "defined",
                      "ref": {
                        "input": "app"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session_logs",
              "browser"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A startup card prints application, URL/tunnel hint, log directory, geometry and shutdown instructions. A printed URL or Ready line is not proof of a usable browser session.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Helper diagnostics use stderr; application/X/VNC/proxy logs are in /tmp/beast2-gui-<pid>. Early invalid parameters exit before service startup. Ordinary GUI/service execution has not been tested here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ]
          },
          {
            "key": "session_logs",
            "label": "Session logs and runtime files",
            "doc": "The helper creates /tmp/beast2-gui-<pid> with application.log, component logs and config/cache/packages. Only its runtime subdirectory is explicitly chmod 0700; the entire log root is not made private by this source. Cleanup removes the auth file and terminates owned child PIDs, but does not remove the whole log directory.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ]
          },
          {
            "key": "browser",
            "label": "Browser desktop session",
            "doc": "Use the printed host/port only after creating the corresponding backend mapping/tunnel. Closing the application or interrupting the helper triggers cleanup. The observed test scope covers help/preflight only, not browser usability or shutdown acceptance.",
            "kind": "side-effect",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui"
            ]
          },
          {
            "key": "query-help",
            "label": "Launcher help",
            "doc": "Read the launcher's usage and options on stdout. This query does not start the service.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-gui",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/gui-help/stdout.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/gui-help/stderr.txt",
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/native-help-01/observations.json"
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
      "id": "#packagemanager",
      "class": "CommandLineTool",
      "label": "Inspect or manage upstream packages",
      "doc": "This is the upstream CLI routed through the 2.7.7 launcher, not the guarded persistent helper. Default package writes target its configured user directory inside the container and can be ephemeral. Prefer the helper for explicitly authorized persistent add/delete operations. Online catalog discovery is required for list/add/del; even deletion first retrieves the repository catalog. None of those network operations or actual installations was executed. The typed examples are source/transport contracts for a separately authorized future maintenance action, conditional on the configured repository providing the named version. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "packagemanager"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "-help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable -help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-help"
          }
        },
        {
          "id": "list",
          "label": "List online packages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list"
          },
          "doc": "Purpose: Retrieve configured repository metadata and list package availability/install status.\nValue: A switch with no argument; true emits -list, false/null omit it.\nIf omitted: No list request.\nConditions: Requires network access; it is not the offline installed-application list. Use applauncher -list for that local purpose.\nExample: Enable -list.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "add",
          "label": "Package to install",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-add",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request an upstream package and its dependencies.\nValue: Exact package name present in the configured repository catalog.\nIf omitted: No installation request.\nConditions: Needs an explicitly authorized writable installation destination, compatible dependencies and network. Without version, upstream chooses its latest advertised version; the catalog does not execute that selection.\nExample: BEAST.app",
          "taffish:cli": {
            "origin": "local",
            "short": "-add"
          }
        },
        {
          "id": "delete",
          "label": "Package to remove",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-del",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request removal of an installed package.\nValue: Exact installed package name also found by the online repository lookup.\nIf omitted: No removal request.\nConditions: Requires authorized writable destination and network. Unversioned deletion checks installed dependents; a versioned archive deletion takes a separate branch. Preserve dependent analyses and inventories.\nExample: BEAST.app",
          "taffish:cli": {
            "origin": "local",
            "short": "-del"
          }
        },
        {
          "id": "version",
          "label": "Package archive version",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request the specific version for add/delete rather than the unversioned selection.\nValue: Native BEAST package version string, distinct from the TAFFISH -rN packaging version.\nIf omitted: Add selects the latest advertised package; delete uses the installed version with dependency checks.\nConditions: The named archive must exist in the configured repository. 2.7.8 here is the known package version, not a claim that network retrieval was tested.\nExample: 2.7.8",
          "taffish:cli": {
            "origin": "local",
            "short": "-version"
          }
        },
        {
          "id": "directory",
          "label": "Installation directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 60,
            "prefix": "-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the native add/delete destination and add it to package discovery.\nValue: Existing writable backend-visible directory pathname for separately authorized maintenance.\nIf omitted: Use configured user package directory, or the application directory when use_app_dir is enabled.\nConditions: Overrides use_app_dir for add/delete. It does not create a host mount. update/updatenow return before this setting is applied and are outside the bound forms.\nExample: /work/new-beast-packages",
          "taffish:cli": {
            "origin": "local",
            "short": "-dir"
          }
        },
        {
          "id": "use_app_dir",
          "label": "Use application package directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "-useAppDir"
          },
          "doc": "Purpose: Select the upstream system/application installation directory for add/delete.\nValue: A switch with no argument; true emits -useAppDir, false/null omit it.\nIf omitted: Use the configured user package directory.\nConditions: Requires write permission; an explicit directory overrides it. Do not use against the fixed packaged runtime or a trusted shared installation during catalog verification.\nExample: Enable -useAppDir.",
          "taffish:cli": {
            "origin": "local",
            "short": "-useAppDir"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help, online package tables and action messages use stdout. These are not local installation receipts; inspect actual installed version.xml/JAR checksums after an authorized operation.",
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
          "doc": "Help, online package tables and action messages use stdout. These are not local installation receipts; inspect actual installed version.xml/JAR checksums after an authorized operation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Repository URLs, progress and exceptions use stderr. Java catches many errors without a nonzero exit. The helper itself returns 2 for a missing/unwritable persistent mount or prohibited -dir."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-update/-updatenow remain manual: the update branch ignores the later -dir/useAppDir setup; it can mutate configured package directories and -update reads confirmation from stdin. The offline catalog does not provide a safe automatic update contract."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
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
                "input": "list"
              },
              {
                "input": "add"
              },
              {
                "input": "delete"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "use_app_dir"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
            ]
          },
          {
            "key": "list",
            "label": "Inspect the online package catalog",
            "doc": "For a separately authorized network-enabled maintenance session, enable list. No data input or stdin. Read the online package table and stderr; no writable root is needed by the helper for this branch. This operation was not executed during offline tests.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list"
              }
            ],
            "common": [
              {
                "input": "list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For a separately authorized network-enabled maintenance session, enable list. No data input or stdin. Read the online package table and stderr; no writable root is needed by the helper for this branch. This operation was not executed during offline tests.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "list"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "add"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "delete"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
            ]
          },
          {
            "key": "add",
            "label": "Install a specific package archive",
            "doc": "Prepare a dedicated writable backend directory and make it visible outside the ephemeral container if persistence is intended. Only for an explicitly authorized network-enabled maintenance action: the repository must offer BEAST.app 2.7.8 and its dependencies. No stdin. Record resulting version.xml and JAR hashes. This is a source/argument example, not an installation performed by this task.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "add"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "use_app_dir"
              }
            ],
            "common": [
              {
                "input": "add"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a dedicated writable backend directory and make it visible outside the ephemeral container if persistence is intended. Only for an explicitly authorized network-enabled maintenance action: the repository must offer BEAST.app 2.7.8 and its dependencies. No stdin. Record resulting version.xml and JAR hashes. This is a source/argument example, not an installation performed by this task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "add"
                    },
                    "value": "BEAST.app"
                  },
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": "2.7.8"
                  },
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": "/work/new-beast-packages"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-add",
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
                      "op": "defined",
                      "ref": {
                        "input": "add"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "version"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "delete"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "directory"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "package_changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
            ]
          },
          {
            "key": "delete",
            "label": "Remove a package from a chosen maintenance root",
            "doc": "Prepare a dedicated writable backend directory and make it visible outside the ephemeral container if persistence is intended. Only after separate authorization and a dependency/inventory review, request removal from the isolated example root where that package is installed. No stdin. Online catalog lookup still occurs before deletion; no deletion was executed in catalog verification.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "delete"
              },
              {
                "input": "directory"
              },
              {
                "input": "version"
              },
              {
                "input": "use_app_dir"
              }
            ],
            "common": [
              {
                "input": "delete"
              },
              {
                "input": "directory"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a dedicated writable backend directory and make it visible outside the ephemeral container if persistence is intended. Only after separate authorization and a dependency/inventory review, request removal from the isolated example root where that package is installed. No stdin. Online catalog lookup still occurs before deletion; no deletion was executed in catalog verification.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": "BEAST.app"
                  },
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": "/work/new-beast-packages"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-delete",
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
                      "op": "defined",
                      "ref": {
                        "input": "delete"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "add"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "list"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "directory"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "package_changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help, online package tables and action messages use stdout. These are not local installation receipts; inspect actual installed version.xml/JAR checksums after an authorized operation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Repository URLs, progress and exceptions use stderr. Java catches many errors without a nonzero exit. The helper itself returns 2 for a missing/unwritable persistent mount or prohibited -dir.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
            ]
          },
          {
            "key": "package_changes",
            "label": "Installed package tree changes",
            "doc": "Authorized add/delete changes the selected package directory, including version.xml, libraries, dependencies and possible archive/delete bookkeeping. They are side effects, not CWL-collected outputs. The helper guards /package-install for add/delete; update/updatenow do not honor its injected -dir in this upstream code.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/java/launcher/beast/pkgmgmt/PackageManager.java"
            ]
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
      "id": "#package-helper",
      "class": "CommandLineTool",
      "label": "Manage persistent packages",
      "doc": "The shell helper requires a writable host directory mounted at /package-install for add/del/update/updatenow. With taf-beast2, set TAFFISH_BEAST2_PACKAGE_INSTALL_ROOT to a separately prepared directory; the wrapper adds that mount. For add/del, the helper injects -dir /package-install and rejects caller -dir. The guard does not verify package licenses, compatibility or content. For update/updatenow the upstream Java entry returns through its update branch BEFORE processing -dir, so the injected persistent directory does not constrain those update writes. Those two modes are documented as an unbound limitation below. Online catalog discovery is required for list/add/del; even deletion first retrieves the repository catalog. None of those network operations or actual installations was executed. The typed examples are source/transport contracts for a separately authorized future maintenance action, conditional on the configured repository providing the named version. The fixed launcher may materialize its bundled BEAST.base and BEAST.app packages under BEAST2_USER_PACKAGE_DIR (default /tmp/beast2-user-packages-<uid>) even for help. It writes DO_NOT_CHECK only when beauti.properties is absent and BEAST2_ALLOW_UPDATE_CHECK is not 1; an existing update preference is not overwritten. Optional packages must already be compatible and visible inside the backend. External resources named inside XML are not discovered or staged by this form. ",
      "baseCommand": [
        "taf-beast2",
        "beast2-package-manager"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "list",
          "label": "List online packages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list"
          },
          "doc": "Purpose: Retrieve configured repository metadata and list package availability/install status.\nValue: A switch with no argument; true emits -list, false/null omit it.\nIf omitted: No list request.\nConditions: Requires network access; it is not the offline installed-application list. Use applauncher -list for that local purpose.\nExample: Enable -list.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "add",
          "label": "Package to install",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-add",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request an upstream package and its dependencies.\nValue: Exact package name present in the configured repository catalog.\nIf omitted: No installation request.\nConditions: Needs an explicitly authorized writable installation destination, compatible dependencies and network. Without version, upstream chooses its latest advertised version; the catalog does not execute that selection.\nExample: BEAST.app",
          "taffish:cli": {
            "origin": "local",
            "short": "-add"
          }
        },
        {
          "id": "delete",
          "label": "Package to remove",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-del",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request removal of an installed package.\nValue: Exact installed package name also found by the online repository lookup.\nIf omitted: No removal request.\nConditions: Requires authorized writable destination and network. Unversioned deletion checks installed dependents; a versioned archive deletion takes a separate branch. Preserve dependent analyses and inventories.\nExample: BEAST.app",
          "taffish:cli": {
            "origin": "local",
            "short": "-del"
          }
        },
        {
          "id": "version",
          "label": "Package archive version",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-version",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request the specific version for add/delete rather than the unversioned selection.\nValue: Native BEAST package version string, distinct from the TAFFISH -rN packaging version.\nIf omitted: Add selects the latest advertised package; delete uses the installed version with dependency checks.\nConditions: The named archive must exist in the configured repository. 2.7.8 here is the known package version, not a claim that network retrieval was tested.\nExample: 2.7.8",
          "taffish:cli": {
            "origin": "local",
            "short": "-version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help, online package tables and action messages use stdout. These are not local installation receipts; inspect actual installed version.xml/JAR checksums after an authorized operation.",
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
          "doc": "Help, online package tables and action messages use stdout. These are not local installation receipts; inspect actual installed version.xml/JAR checksums after an authorized operation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Repository URLs, progress and exceptions use stderr. Java catches many errors without a nonzero exit. The helper itself returns 2 for a missing/unwritable persistent mount or prohibited -dir."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-update/-updatenow remain manual: the update branch ignores the later -dir/useAppDir setup; it can mutate configured package directories and -update reads confirmation from stdin. The offline catalog does not provide a safe automatic update contract.",
          "Caller -dir is forbidden for mutations; native -help (distinct from helper --help), -useAppDir and nonmutation forwarding are available manually."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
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
                "input": "list"
              },
              {
                "input": "add"
              },
              {
                "input": "delete"
              },
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
            ]
          },
          {
            "key": "list",
            "label": "Inspect the online package catalog",
            "doc": "For a separately authorized network-enabled maintenance session, enable list. No data input or stdin. Read the online package table and stderr; no writable root is needed by the helper for this branch. This operation was not executed during offline tests.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list"
              }
            ],
            "common": [
              {
                "input": "list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For a separately authorized network-enabled maintenance session, enable list. No data input or stdin. Read the online package table and stderr; no writable root is needed by the helper for this branch. This operation was not executed during offline tests.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list"
                    },
                    "value": true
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "list"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "add"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "delete"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
            ]
          },
          {
            "key": "add",
            "label": "Install a specific package archive",
            "doc": "Prepare a dedicated host root, set TAFFISH_BEAST2_PACKAGE_INSTALL_ROOT and verify the /package-install writable mount. Only for an explicitly authorized network-enabled maintenance action: the repository must offer BEAST.app 2.7.8 and its dependencies. No stdin. Record resulting version.xml and JAR hashes. This is a source/argument example, not an installation performed by this task.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "add"
              },
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "add"
              },
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a dedicated host root, set TAFFISH_BEAST2_PACKAGE_INSTALL_ROOT and verify the /package-install writable mount. Only for an explicitly authorized network-enabled maintenance action: the repository must offer BEAST.app 2.7.8 and its dependencies. No stdin. Record resulting version.xml and JAR hashes. This is a source/argument example, not an installation performed by this task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "add"
                    },
                    "value": "BEAST.app"
                  },
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": "2.7.8"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-add",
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
                      "op": "defined",
                      "ref": {
                        "input": "add"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "version"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "delete"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "list"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "package_changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
            ]
          },
          {
            "key": "delete",
            "label": "Remove a package from a chosen maintenance root",
            "doc": "Prepare a dedicated host root, set TAFFISH_BEAST2_PACKAGE_INSTALL_ROOT and verify the /package-install writable mount. Only after separate authorization and a dependency/inventory review, request removal from the isolated example root where that package is installed. No stdin. Online catalog lookup still occurs before deletion; no deletion was executed in catalog verification.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "delete"
              },
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "delete"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a dedicated host root, set TAFFISH_BEAST2_PACKAGE_INSTALL_ROOT and verify the /package-install writable mount. Only after separate authorization and a dependency/inventory review, request removal from the isolated example root where that package is installed. No stdin. Online catalog lookup still occurs before deletion; no deletion was executed in catalog verification.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": "BEAST.app"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-delete",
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
                      "op": "defined",
                      "ref": {
                        "input": "delete"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "add"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "list"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "package_changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help, online package tables and action messages use stdout. These are not local installation receipts; inspect actual installed version.xml/JAR checksums after an authorized operation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Repository URLs, progress and exceptions use stderr. Java catches many errors without a nonzero exit. The helper itself returns 2 for a missing/unwritable persistent mount or prohibited -dir.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
            ]
          },
          {
            "key": "package_changes",
            "label": "Installed package tree changes",
            "doc": "Authorized add/delete changes the selected package directory, including version.xml, libraries, dependencies and possible archive/delete bookkeeping. They are side effects, not CWL-collected outputs. The helper guards /package-install for add/delete; update/updatenow do not honor its injected -dir in this upstream code.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docker/beast2-package-manager"
            ]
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
      "label": "Inspect the TAFFISH package and its launcher",
      "doc": "Choose package help, package identity, or a compile-only preview of the default invocation. All three operate on the fixed wrapper before dispatch. For native analysis help, choose the main entry, which emits taf-beast2 beast -help. Command mode also supports explicit named bundled tools; the wrapper -- separator routes option-leading arguments to its default beast script. Analysis package roots are optionally discovered by the wrapper unless TAFFISH_BEAST2_AUTO_MOUNT disables it; TAFFISH_BEAST2_PACKAGES_PATH selects an explicit compatible root mounted read-only at /beast-packages. TAFFISH_BEAST2_PACKAGE_INSTALL_ROOT is a separate writable mount for the persistent helper, not an analysis data path. These environment settings are caller setup and are not silently set by this interface.",
      "baseCommand": [
        "taf-beast2"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read entry help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the options for this packaged entry and stop.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the packaging version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the wrapper identity, package version with release suffix, kind and repository.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "compile",
          "label": "Preview the default launcher command",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--compile"
          },
          "doc": "Purpose: Print the shell compiled from the tagged default BEAST entry.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --compile.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compile"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read stdout for the tagged docs/help.md text, wrapper identity, or generated shell for the selected task.",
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
          "doc": "Read stdout for the tagged docs/help.md text, wrapper identity, or generated shell for the selected task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Launcher-only diagnostics; no biological analysis or runtime validation."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects capture.stdout. Read stderr in the runner log. For a task that writes other files, choose a backend-visible persistent destination and retrieve the files named by that task before removing its work directory."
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
          "evidence": "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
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
                "input": "compile"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read entry help",
            "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                "doc": "Print the options for this packaged entry and stop. No data input or stdin; read stdout and any launcher diagnostics.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "version",
            "label": "Read the packaging version",
            "doc": "Print the wrapper identity, package version with release suffix, kind and repository. Supply no app data or stdin. Read the packaging version on stdout. The upstream component version query belongs to the main entry.",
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
                "doc": "Print the wrapper identity, package version with release suffix, kind and repository. Supply no app data or stdin. Read the packaging version on stdout. The upstream component version query belongs to the main entry.",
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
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
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "compile",
            "label": "Preview the default launcher command",
            "doc": "Print the shell compiled from the tagged default BEAST entry. Supply no app data or stdin. Read the generated command on stdout. The manual wrapper also accepts invocation arguments after --compile.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "compile"
              }
            ],
            "common": [
              {
                "input": "compile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the shell compiled from the tagged default BEAST entry. Supply no app data or stdin. Read the generated command on stdout. The manual wrapper also accepts invocation arguments after --compile.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "compile"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compile",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "compile"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read stdout for the tagged docs/help.md text, wrapper identity, or generated shell for the selected task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Launcher-only diagnostics; no biological analysis or runtime validation.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/beast2/2.7.8-r1/rev-1/source/package/docs/help.md"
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
    }
  ]
}
