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
  "taffish:entryBasis": "The tagged script and verified Linux AMD64 release image expose three package-owned commands: esm-fold and its download-models and check-models helpers. This document covers the seven declared prediction options, the two helper option sets, all three help queries, the packaging guide, the version query and a data-command compile preview. The framework supplies command-mode dispatch. Other executables in the image have their own ownership.",
  "taffish:app": {
    "repository": "https://github.com/taffish/esm-fold",
    "name": "esm-fold",
    "version": "2.0.0-r4",
    "command": "taf-esm-fold"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose an ESMFold task",
      "doc": "Use the r4 terminal guide to choose a task. For cache maintenance select download-models to plan or prepare files and check-models to inspect sizes or request an explicit model load. For a FASTA file select fold; native-help shows its options. Preview prints the generated Linux AMD64 command without running it. To inspect a cache helper's shell, prefix its command with --compile. A bare invocation reaches the native prediction parser and needs both paths.",
      "baseCommand": [
        "taf-esm-fold",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The tag's human-readable packaging help, runtime and cache notes.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The tested help query completed with empty stderr.",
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
          "doc": "The tag's human-readable packaging help, runtime and cache notes."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tested help query completed with empty stderr."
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#native-help",
            "#fold",
            "#preview",
            "#download-models",
            "#check-models"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Read the packaging guide",
            "doc": "Read the usage and select a task. No file, container or model is required.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "No input file or stdin is read."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the usage and select a task. No file, container or model is required.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The tag's human-readable packaging help, runtime and cache notes.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested help query completed with empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json"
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
      "label": "Identify the installed wrapper",
      "doc": "Use --version or -v on the outer launcher to identify the full packaging revision. The first line may also show a launcher alias.",
      "baseCommand": [
        "taf-esm-fold",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read version: 2.0.0-r4, together with the package name, kind and source repository.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Empty for the tested wrapper query.",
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
          "doc": "Read version: 2.0.0-r4, together with the package name, kind and source repository."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Empty for the tested wrapper query."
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md"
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
            "key": "read",
            "label": "Read the package version",
            "doc": "Read the version line on stdout. This host query needs no container or model.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "No input file or stdin is read."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the version line on stdout. This host query needs no container or model.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read version: 2.0.0-r4, together with the package name, kind and source repository.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Empty for the tested wrapper query.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json"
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
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read the native ESMFold options",
      "doc": "Use the explicit executable to read native help. The ordinary wrapper also accepts -- -h. A first -h on the outer wrapper shows the packaging guide.",
      "baseCommand": [
        "taf-esm-fold",
        "esm-fold",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Argparse writes native usage, required paths and option descriptions.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The parser normally writes invocation errors to stderr.",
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
          "doc": "Argparse writes native usage, required paths and option descriptions."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The parser normally writes invocation errors to stderr."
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py"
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
            "key": "read",
            "label": "Read the upstream CLI help",
            "doc": "Read the native options and defaults without supplying FASTA, output directory or model weights.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/cases/help/stdout"
            ],
            "context": {
              "stdin": "unused",
              "doc": "No input file or stdin is read."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the native options and defaults without supplying FASTA, output directory or model weights.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Argparse writes native usage, required paths and option descriptions.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/cases/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The parser normally writes invocation errors to stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/cases/help/stdout"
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
      "id": "#fold",
      "class": "CommandLineTool",
      "label": "Predict structures from a FASTA file",
      "doc": "Predict structures for records in a local protein FASTA using the packaged esm-fold command. Choose ordinary GPU, CPU-only or GPU with CPU offloading. This version reads weights from Torch's cache and otherwise attempts a download. For an offline run the ESMFold and ESM2 weights and contact-regression file must already be present. The r4 wrapper looks for an explicitly set TAFFISH_ESM_FOLD_TORCH_HOME, then TORCH_HOME, then existing user and system directories. Its default fallback is $HOME/.cache/taffish/esm-fold/torch. Use a launcher-managed cache path without spaces because this version splits such paths in the backend options. Use the download-models and check-models forms to prepare or inspect the cache. This r4 launcher adds --platform linux/amd64 to Docker and Podman commands. Apple Silicon uses emulation and does not provide a CUDA GPU. Input and output locations must be visible in the container. In the offline release-image check, one valid record was read and an empty output directory was created before checkpoint loading failed. With a CWL runner, make both its staged File and the resolved source visible to the backend when it uses symlinks. Local evidence verifies file handling, PDB serialization and argument transfer. Weighted prediction and GPU runtime were not reproduced for this descriptor.",
      "baseCommand": [
        "taf-esm-fold",
        "esm-fold"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Protein FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one or more protein records. Wrapped sequence lines are joined and records are processed in increasing length order.\nValue: A readable FASTA file. Use a distinct filename-safe title for each record. The whole trimmed header becomes the filename stem, including spaces. A colon between chains inside one sequence is the library's multichain notation.\nIf omitted: A prediction requires an input path. The native help query reads no input.\nConditions: Precede each sequence with a > header. A leading headerless line or an empty file fails during reading. A literal dash names a file. Keep titles to one safe path component and avoid duplicate titles and path separators.\nExample: reference.fa can contain the packaged parsing fixture with the title toy. Its expected result name is toy.pdb.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta",
            "short": "-i"
          },
          "taffish:nativeDefault": {
            "doc": "A prediction requires an input path. The native help query reads no input."
          }
        },
        {
          "id": "pdb",
          "label": "Directory for predicted structures",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--pdb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write each completed record to a PDB file inside this directory.\nValue: A directory path. A fresh name relative to the working directory is convenient for retrieving outputs. The parent must already exist.\nIf omitted: A prediction requires a destination directory.\nConditions: An existing directory is reused. Matching filenames are overwritten and unrelated files remain. Duplicate titles write the same pathname. A failed run can leave the directory in place. For CWL collection use a fresh, literal job-relative directory name.\nExample: predicted gives predicted/toy.pdb for the toy title if the record completes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pdb",
            "short": "-o"
          },
          "taffish:nativeDefault": {
            "doc": "A prediction requires a destination directory."
          }
        },
        {
          "id": "num_recycles",
          "label": "Recycling count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--num-recycles"
          },
          "doc": "Purpose: Control how many additional recycling iterations the model uses for each record.\nValue: An integer of zero or greater. Zero retains the initial folding pass.\nIf omitted: The CLI supplies None. The trunk uses the trained maximum, documented as four passes in this release.\nConditions: The trunk rejects a negative value. An explicit number adds that many recycles after the first pass. Leaving the field empty and explicitly supplying 4 can therefore yield different pass counts.\nExample: Set 0 to request only the initial pass in the zero-recycles example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-recycles"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI supplies None. The trunk uses the trained maximum, documented as four passes in this release."
          }
        },
        {
          "id": "max_tokens_per_batch",
          "label": "Residues per batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--max-tokens-per-batch"
          },
          "doc": "Purpose: Group sorted FASTA records for each inference call using the sum of their sequence-string lengths.\nValue: An integer token budget. A record longer than the budget stays whole in its own batch.\nIf omitted: The native CLI uses 1024.\nConditions: This option also applies on CPU. With the released grouping function zero and negative budgets put nonempty records in separate batches. This setting does not truncate a sequence.\nExample: 512 requests a batch budget of 512 in the bounded-batch example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-tokens-per-batch"
          },
          "taffish:nativeDefault": {
            "doc": "The native CLI uses 1024."
          }
        },
        {
          "id": "chunk_size",
          "label": "Axial attention chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--chunk-size"
          },
          "doc": "Purpose: Split the attention calculation into chunks to reduce peak memory at a cost in speed.\nValue: A positive integer chunk width. The CLI documents widths of 128, 64 or 32.\nIf omitted: The native CLI supplies None and uses unchunked attention.\nConditions: The parser accepts integer text. In the release OpenFold chunk function a zero width raises ZeroDivisionError. A negative width also failed on the small tensor control.\nExample: 32 selects chunks of 32 in the CPU example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunk-size"
          },
          "taffish:nativeDefault": {
            "doc": "The native CLI supplies None and uses unchunked attention."
          }
        },
        {
          "id": "cpu_only",
          "label": "Run the model on CPU",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--cpu-only"
          },
          "doc": "Purpose: Apply the packaging patch that converts the model to float32 and selects CPU inference.\nValue: A switch with no argument.\nIf omitted: Use CUDA unless CPU offloading is explicitly selected.\nConditions: CPU mode still requires the model weights and enough memory. If both CPU flags are present this branch wins. TAFFISH_ESM_FOLD_GPU controls container GPU flags separately.\nExample: Enable --cpu-only to select the patched CPU route.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu-only"
          },
          "taffish:nativeDefault": {
            "doc": "Use CUDA unless CPU offloading is explicitly selected."
          }
        },
        {
          "id": "cpu_offload",
          "label": "Offload model parameters from GPU to CPU",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--cpu-offload"
          },
          "doc": "Purpose: Select the GPU inference branch that offloads parameters to host memory.\nValue: A switch with no argument.\nIf omitted: Use ordinary CUDA, or the CPU-only branch if requested.\nConditions: Requires an available CUDA device and a compatible distributed NCCL runtime. The release initializes a local process group on port 9999. When --cpu-only is also set, the CPU-only branch takes precedence.\nExample: Enable --cpu-offload on its own in the GPU offload example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu-offload"
          },
          "taffish:nativeDefault": {
            "doc": "Use ordinary CUDA, or the CPU-only branch if requested."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress is logged to stdout. Match each 'Predicted structure for' line to its FASTA title and PDB. The line gives length, mean pLDDT, pTM, elapsed time and a completed/loaded count. A CUDA out-of-memory message can be followed by a successful exit and missing files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Argument errors use stderr (usually exit 2). Filesystem, checkpoint and runtime failures can print tracebacks here. The model loader can report a checkpoint request before a failure.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "structure_directory",
          "type": "Directory",
          "label": "Local structure directory",
          "doc": "CWL returns the selected result directory. Use a fresh literal path relative to the job directory, without glob metacharacters. For absolute locations or results outside the job directory use the tagged launcher and retrieve them directly.",
          "outputBinding": {
            "glob": "$(inputs.pdb)"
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
          "doc": "Progress is logged to stdout. Match each 'Predicted structure for' line to its FASTA title and PDB. The line gives length, mean pLDDT, pTM, elapsed time and a completed/loaded count. A CUDA out-of-memory message can be followed by a successful exit and missing files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Argument errors use stderr (usually exit 2). Filesystem, checkpoint and runtime failures can print tracebacks here. The model loader can report a checkpoint request before a failure."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Cache writes and outputs outside the job working directory require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py"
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
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "num_recycles"
              },
              {
                "input": "max_tokens_per_batch"
              },
              {
                "input": "chunk_size"
              },
              {
                "input": "cpu_only"
              },
              {
                "input": "cpu_offload"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonnegative-recycles",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_recycles"
              },
              "value": 0
            },
            "doc": "The model requires a nonnegative explicit recycle count.",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_recycles"
              }
            }
          },
          {
            "key": "positive-chunk",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "chunk_size"
              },
              "value": 0
            },
            "doc": "Chunked attention needs a positive chunk width.",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "chunk_size"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "gpu",
            "label": "ordinary GPU prediction",
            "doc": "Use a local FASTA and a writable destination with an available CUDA GPU. Both CPU switches are omitted. Inspect a PDB per completed record.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "num_recycles"
              },
              {
                "input": "max_tokens_per_batch"
              },
              {
                "input": "chunk_size"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a local FASTA and a writable destination with an available CUDA GPU. Both CPU switches are omitted. Inspect a PDB per completed record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  }
                ]
              },
              {
                "key": "bounded-batch",
                "doc": "Keep each input record intact and set a 512-token batch budget.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "max_tokens_per_batch"
                    },
                    "value": 512
                  }
                ]
              },
              {
                "key": "zero-recycles",
                "doc": "Use the initial pass only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "num_recycles"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gpu",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cpu_only"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cpu_offload"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structures",
              "directory",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "cpu",
            "label": "CPU-only prediction",
            "doc": "Supply the two paths and enable CPU-only. The image converts the model to float32. Cached weights and substantial host memory are still required for a real inference.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "cpu_only"
              },
              {
                "input": "num_recycles"
              },
              {
                "input": "max_tokens_per_batch"
              },
              {
                "input": "chunk_size"
              },
              {
                "input": "cpu_offload"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "cpu_only"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the two paths and enable CPU-only. The image converts the model to float32. Cached weights and substantial host memory are still required for a real inference.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "cpu_only"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "chunked",
                "doc": "Select width 32 for the attention calculation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "cpu_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chunk_size"
                    },
                    "value": 32
                  }
                ]
              },
              {
                "key": "both-flags",
                "doc": "Both switches reach the CLI; its CPU-only branch wins.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "cpu_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cpu_offload"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cpu",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cpu_only"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structures",
              "directory",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "offload",
            "label": "GPU prediction with CPU offloading",
            "doc": "Supply both paths and enable CPU offloading on a CUDA/NCCL host. Leave CPU-only off.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "cpu_offload"
              },
              {
                "input": "num_recycles"
              },
              {
                "input": "max_tokens_per_batch"
              },
              {
                "input": "chunk_size"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "cpu_offload"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply both paths and enable CPU offloading on a CUDA/NCCL host. Leave CPU-only off.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "cpu_offload"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-offload",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cpu_only"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cpu_offload"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structures",
              "directory",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress is logged to stdout. Match each 'Predicted structure for' line to its FASTA title and PDB. The line gives length, mean pLDDT, pTM, elapsed time and a completed/loaded count. A CUDA out-of-memory message can be followed by a successful exit and missing files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Argument errors use stderr (usually exit 2). Filesystem, checkpoint and runtime failures can print tracebacks here. The model loader can report a checkpoint request before a failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "structures",
            "label": "PDB coordinates for completed FASTA records",
            "doc": "Under the selected directory, read <complete FASTA title>.pdb. The PDB B-factor column carries per-atom pLDDT confidence. Inspect the coordinates and the progress log together; skipped records may leave no new PDB.",
            "kind": "file",
            "quantity": "unknown",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "directory",
            "label": "Structure output directory",
            "doc": "Created before reading FASTA records. Existing files with the same name are overwritten. A directory from an earlier run may also contain stale outputs.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "cache",
            "label": "Model cache",
            "doc": "A cold run can attempt to download the model into TORCH_HOME and can leave a cache directory even if it fails. Use an already populated cache when working offline.",
            "kind": "side-effect",
            "quantity": "unknown",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Numeric settings and scenario selection are checked. File contents, title uniqueness, filesystem state, backend resources and weight availability are checked separately."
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
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the ESMFold invocation",
      "doc": "Inspect the shell the tagged launcher would run for the explicit esm-fold command. Preview reads no sequences or weights, and does not create the requested PDB directory. For a complete data preview supply the same FASTA and directory as in the prediction form. Docker and Podman previews for r4 already contain --platform linux/amd64. CWL stages referenced File inputs before invoking the launcher. For native help, preview --compile esm-fold -h. With --compile -- -h, the generated command retains an extra delimiter.",
      "baseCommand": [
        "taf-esm-fold",
        "--compile",
        "esm-fold"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Protein FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Preview how the generated shell supplies this option. Read one or more protein records. Wrapped sequence lines are joined and records are processed in increasing length order.\nValue: A readable FASTA file. Use a distinct filename-safe title for each record. The whole trimmed header becomes the filename stem, including spaces. A colon between chains inside one sequence is the library's multichain notation.\nIf omitted: A prediction requires an input path. The native help query reads no input.\nConditions: Precede each sequence with a > header. A leading headerless line or an empty file fails during reading. A literal dash names a file. Keep titles to one safe path component and avoid duplicate titles and path separators.\nExample: reference.fa can contain the packaged parsing fixture with the title toy. Its expected result name is toy.pdb.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta",
            "short": "-i"
          },
          "taffish:nativeDefault": {
            "doc": "A prediction requires an input path. The native help query reads no input."
          }
        },
        {
          "id": "pdb",
          "label": "Directory for predicted structures",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--pdb",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Preview how the generated shell supplies this option. Write each completed record to a PDB file inside this directory.\nValue: A directory path. A fresh name relative to the working directory is convenient for retrieving outputs. The parent must already exist.\nIf omitted: A prediction requires a destination directory.\nConditions: An existing directory is reused. Matching filenames are overwritten and unrelated files remain. Duplicate titles write the same pathname. A failed run can leave the directory in place. For CWL collection use a fresh, literal job-relative directory name.\nExample: predicted gives predicted/toy.pdb for the toy title if the record completes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pdb",
            "short": "-o"
          },
          "taffish:nativeDefault": {
            "doc": "A prediction requires a destination directory."
          }
        },
        {
          "id": "num_recycles",
          "label": "Recycling count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--num-recycles"
          },
          "doc": "Purpose: Preview how the generated shell supplies this option. Control how many additional recycling iterations the model uses for each record.\nValue: An integer of zero or greater. Zero retains the initial folding pass.\nIf omitted: The CLI supplies None. The trunk uses the trained maximum, documented as four passes in this release.\nConditions: The trunk rejects a negative value. An explicit number adds that many recycles after the first pass. Leaving the field empty and explicitly supplying 4 can therefore yield different pass counts.\nExample: Set 0 to request only the initial pass in the zero-recycles example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-recycles"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI supplies None. The trunk uses the trained maximum, documented as four passes in this release."
          }
        },
        {
          "id": "max_tokens_per_batch",
          "label": "Residues per batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--max-tokens-per-batch"
          },
          "doc": "Purpose: Preview how the generated shell supplies this option. Group sorted FASTA records for each inference call using the sum of their sequence-string lengths.\nValue: An integer token budget. A record longer than the budget stays whole in its own batch.\nIf omitted: The native CLI uses 1024.\nConditions: This option also applies on CPU. With the released grouping function zero and negative budgets put nonempty records in separate batches. This setting does not truncate a sequence.\nExample: 512 requests a batch budget of 512 in the bounded-batch example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-tokens-per-batch"
          },
          "taffish:nativeDefault": {
            "doc": "The native CLI uses 1024."
          }
        },
        {
          "id": "chunk_size",
          "label": "Axial attention chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--chunk-size"
          },
          "doc": "Purpose: Preview how the generated shell supplies this option. Split the attention calculation into chunks to reduce peak memory at a cost in speed.\nValue: A positive integer chunk width. The CLI documents widths of 128, 64 or 32.\nIf omitted: The native CLI supplies None and uses unchunked attention.\nConditions: The parser accepts integer text. In the release OpenFold chunk function a zero width raises ZeroDivisionError. A negative width also failed on the small tensor control.\nExample: 32 selects chunks of 32 in the CPU example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunk-size"
          },
          "taffish:nativeDefault": {
            "doc": "The native CLI supplies None and uses unchunked attention."
          }
        },
        {
          "id": "cpu_only",
          "label": "Run the model on CPU",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--cpu-only"
          },
          "doc": "Purpose: Preview how the generated shell supplies this option. Apply the packaging patch that converts the model to float32 and selects CPU inference.\nValue: A switch with no argument.\nIf omitted: Use CUDA unless CPU offloading is explicitly selected.\nConditions: CPU mode still requires the model weights and enough memory. If both CPU flags are present this branch wins. TAFFISH_ESM_FOLD_GPU controls container GPU flags separately.\nExample: Enable --cpu-only to select the patched CPU route.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu-only"
          },
          "taffish:nativeDefault": {
            "doc": "Use CUDA unless CPU offloading is explicitly selected."
          }
        },
        {
          "id": "cpu_offload",
          "label": "Offload model parameters from GPU to CPU",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--cpu-offload"
          },
          "doc": "Purpose: Preview how the generated shell supplies this option. Select the GPU inference branch that offloads parameters to host memory.\nValue: A switch with no argument.\nIf omitted: Use ordinary CUDA, or the CPU-only branch if requested.\nConditions: Requires an available CUDA device and a compatible distributed NCCL runtime. The release initializes a local process group on port 9999. When --cpu-only is also set, the CPU-only branch takes precedence.\nExample: Enable --cpu-offload on its own in the GPU offload example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu-offload"
          },
          "taffish:nativeDefault": {
            "doc": "Use ordinary CUDA, or the CPU-only branch if requested."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A generated shell script with the chosen backend, image and native command.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Compiler or backend-selection diagnostics. Running --compile does not start the container.",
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
          "doc": "A generated shell script with the chosen backend, image and native command."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Compiler or backend-selection diagnostics. Running --compile does not start the container."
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py"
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
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "num_recycles"
              },
              {
                "input": "max_tokens_per_batch"
              },
              {
                "input": "chunk_size"
              },
              {
                "input": "cpu_only"
              },
              {
                "input": "cpu_offload"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "gpu",
            "label": "Preview ordinary GPU prediction",
            "doc": "Inspect the ordinary CUDA command, the two paths and any numeric options in the emitted shell.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "num_recycles"
              },
              {
                "input": "max_tokens_per_batch"
              },
              {
                "input": "chunk_size"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the ordinary CUDA command, the two paths and any numeric options in the emitted shell.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  }
                ]
              },
              {
                "key": "bounded-batch",
                "doc": "Keep each input record intact and set a 512-token batch budget.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "max_tokens_per_batch"
                    },
                    "value": 512
                  }
                ]
              },
              {
                "key": "zero-recycles",
                "doc": "Use the initial pass only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "num_recycles"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gpu",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cpu_only"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cpu_offload"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "cpu",
            "label": "Preview CPU-only prediction",
            "doc": "Inspect the input, destination and CPU-only switch in the emitted shell. No weights or output directory are created.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "cpu_only"
              },
              {
                "input": "num_recycles"
              },
              {
                "input": "max_tokens_per_batch"
              },
              {
                "input": "chunk_size"
              },
              {
                "input": "cpu_offload"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "cpu_only"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the input, destination and CPU-only switch in the emitted shell. No weights or output directory are created.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "cpu_only"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "chunked",
                "doc": "Select width 32 for the attention calculation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "cpu_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chunk_size"
                    },
                    "value": 32
                  }
                ]
              },
              {
                "key": "both-flags",
                "doc": "Both switches reach the CLI; its CPU-only branch wins.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "cpu_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cpu_offload"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cpu",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cpu_only"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "offload",
            "label": "Preview GPU prediction with CPU offloading",
            "doc": "Inspect the two paths and the offloading switch in the emitted shell. The compiler does not start CUDA or NCCL.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "cpu_offload"
              },
              {
                "input": "num_recycles"
              },
              {
                "input": "max_tokens_per_batch"
              },
              {
                "input": "chunk_size"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "pdb"
              },
              {
                "input": "cpu_offload"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the two paths and the offloading switch in the emitted shell. The compiler does not start CUDA or NCCL.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pdb"
                    },
                    "value": "predicted"
                  },
                  {
                    "ref": {
                      "input": "cpu_offload"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-offload",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "cpu_only"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cpu_offload"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "empty",
            "label": "Inspect the default native command",
            "doc": "Compile the command with no data arguments to inspect the selected backend and image. Running that shell would receive a missing-inputs diagnostic.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ],
            "context": {
              "stdin": "unused",
              "doc": "No input file or stdin is read."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Compile the command with no data arguments to inspect the selected backend and image. Running that shell would receive a missing-inputs diagnostic.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A generated shell script with the chosen backend, image and native command.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Compiler or backend-selection diagnostics. Running --compile does not start the container.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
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
      "id": "#download-models",
      "class": "CommandLineTool",
      "label": "Prepare checkpoint files",
      "doc": "Prepare or plan the three files in a persistent Torch cache. The outer launcher chooses TAFFISH_ESM_FOLD_TORCH_HOME, then TORCH_HOME, then its first existing user or system cache. It falls back to $HOME/.cache/taffish/esm-fold/torch and may create that root even for a helper query. An existing root is automatically mounted unless TAFFISH_ESM_FOLD_AUTO_MOUNT disables it. Use a path without spaces for the launcher-managed cache. This release splits a space-containing environment path in the generated Docker and Podman arguments. A helper-level --torch-home changes the path inside the container; make that directory visible to the backend. The expected filenames are esmfold_3B_v1.pt, esm2_t36_3B_UR50D.pt and esm2_t36_3B_UR50D-contact-regression.pt. The helper can use TAFFISH_ESM_FOLD_ESMFOLD_URL, TAFFISH_ESM_FOLD_ESM2_URL and TAFFISH_ESM_FOLD_REGRESSION_URL inside the container. The two large files and the small regression file have separate minimum lengths, set through TAFFISH_ESM_FOLD_MIN_LARGE_BYTES and TAFFISH_ESM_FOLD_MIN_SMALL_BYTES. No checkpoint checksum is checked by these shell helpers.",
      "baseCommand": [
        "taf-esm-fold",
        "esm-fold-download-models"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the helper's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show this helper's options and exit before its cache operation.\nValue: A switch with no argument. The alias is -h.\nIf omitted: Continue with the chosen cache operation.\nConditions: The outer launcher accepts its own help switch before the helper name. Put this switch after the helper name.\nExample: Enable --help in the guide example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "torch_home",
          "label": "Torch cache root inside the container",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--torch-home",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the root whose hub/checkpoints directory the helper will populate or preview.\nValue: A directory path as seen by the helper. Both --torch-home DIR and --torch-home=DIR are recognized.\nIf omitted: Use TORCH_HOME supplied to the container, or the helper's HOME-based .cache/taffish/esm-fold/torch fallback.\nConditions: The helper can create a missing destination during preparation. An explicit empty argument names /hub/checkpoints beneath the filesystem root. Use a directory accessible in the container. For a launcher-managed mount choose a space-free root.\nExample: cache-dir refers to cache-dir/hub/checkpoints under the working directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--torch-home"
          }
        },
        {
          "id": "force",
          "label": "Replace existing checkpoint files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--force"
          },
          "doc": "Purpose: Remove the existing final file and its .part sibling before fetching each checkpoint.\nValue: A switch with no argument.\nIf omitted: Reuse any final file meeting its size threshold and allow an existing partial transfer to resume.\nConditions: In dry-run mode the helper exits before removal. A later failure can leave earlier files replaced and the current file missing or incomplete.\nExample: Enable --force in the replace example for a cache whose contents you intend to replace.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        },
        {
          "id": "dry_run",
          "label": "Print the transfer plan",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--dry-run"
          },
          "doc": "Purpose: Print the destination and source URL for all three checkpoint files, then exit.\nValue: A switch with no argument.\nIf omitted: Run the preparation operation, which may transfer files.\nConditions: The helper exits before checking curl, creating hub/checkpoints, or removing files. The launcher may already have created its default cache root.\nExample: Enable --dry-run in the plan example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dry-run"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The plan prints three destinations and source URLs. Preparation reports files reused or fetched and then prints the checker's size report. Docker can also print its startup banner.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Option errors, transfer progress, download failures and size or permission failures appear here. Check the exit status.",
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
          "doc": "The plan prints three destinations and source URLs. Preparation reports files reused or fetched and then prints the checker's size report. Docker can also print its startup banner."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Option errors, transfer progress, download failures and size or permission failures appear here. Check the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Persistent cache files, partial transfers and files outside the CWL job are side effects. Check them in the selected cache."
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models"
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
                "input": "torch_home"
              },
              {
                "input": "force"
              },
              {
                "input": "dry_run"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "guide",
            "label": "Read the helper guide",
            "doc": "Show accepted options without accessing checkpoint data.",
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
                "doc": "Show accepted options without accessing checkpoint data.",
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
                "key": "select-guide",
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
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "plan",
            "label": "List intended transfers",
            "doc": "Read three planned source URLs and paths on stdout. No weight files are needed. A configured launcher can create the outer cache root.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dry_run"
              },
              {
                "input": "torch_home"
              },
              {
                "input": "force"
              }
            ],
            "common": [
              {
                "input": "dry_run"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read three planned source URLs and paths on stdout. No weight files are needed. A configured launcher can create the outer cache root.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "explicit-plan",
                "doc": "Preview an explicit cache even when --force is set. The helper exits before changing files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "torch_home"
                    },
                    "value": "cache-dir"
                  },
                  {
                    "ref": {
                      "input": "force"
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
            "rules": [
              {
                "key": "select-plan",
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
                      "op": "eq",
                      "ref": {
                        "input": "dry_run"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "prepare",
            "label": "Prepare or reuse a cache",
            "doc": "Use an accessible writable root. Files meeting the minimum size are reused. Other files may require a connection to the configured source. Read stdout and inspect the selected checkpoint directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "torch_home"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an accessible writable root. Files meeting the minimum size are reused. Other files may require a connection to the configured source. Read stdout and inspect the selected checkpoint directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "named-cache",
                "doc": "Prepare cache-dir under the working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "torch_home"
                    },
                    "value": "cache-dir"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-prepare",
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
                          "input": "dry_run"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "force"
                        }
                      }
                    }
                  ]
                },
                "doc": "Keep --help, --dry-run and --force off for ordinary cache preparation. Choose the plan or replacement task if that is what you intend.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "replace",
            "label": "Replace files in the chosen cache",
            "doc": "Use a writable cache intended for replacement and available sources. Existing final and partial files for each transfer are removed first. Follow the per-file results and final validation.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "torch_home"
              },
              {
                "input": "force"
              }
            ],
            "common": [
              {
                "input": "torch_home"
              },
              {
                "input": "force"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a writable cache intended for replacement and available sources. Existing final and partial files for each transfer are removed first. Follow the per-file results and final validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "torch_home"
                    },
                    "value": "cache-dir"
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
                "key": "select-replace",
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
                          "input": "dry_run"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "force"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The plan prints three destinations and source URLs. Preparation reports files reused or fetched and then prints the checker's size report. Docker can also print its startup banner.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Option errors, transfer progress, download failures and size or permission failures appear here. Check the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "cache-files",
            "label": "Files in the selected cache",
            "doc": "Under <torch-home>/hub/checkpoints the helper stores esmfold_3B_v1.pt, esm2_t36_3B_UR50D.pt and esm2_t36_3B_UR50D-contact-regression.pt. It transfers through .part files, moves each completed transfer into place, checks its length, and validates all three at the end. Failure may leave partial or short files.",
            "kind": "side-effect",
            "quantity": "unknown",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-download-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Scenario flags are checked. Filesystem visibility, checkpoint authenticity, available memory and upstream connectivity depend on the user's environment."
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
      "id": "#check-models",
      "class": "CommandLineTool",
      "label": "Check a checkpoint cache",
      "doc": "Inspect three existing checkpoint files or ask the installed ESMFold loader to open them. The outer launcher chooses TAFFISH_ESM_FOLD_TORCH_HOME, then TORCH_HOME, then its first existing user or system cache. It falls back to $HOME/.cache/taffish/esm-fold/torch and may create that root even for a helper query. An existing root is automatically mounted unless TAFFISH_ESM_FOLD_AUTO_MOUNT disables it. Use a path without spaces for the launcher-managed cache. This release splits a space-containing environment path in the generated Docker and Podman arguments. A helper-level --torch-home changes the path inside the container; make that directory visible to the backend. The expected filenames are esmfold_3B_v1.pt, esm2_t36_3B_UR50D.pt and esm2_t36_3B_UR50D-contact-regression.pt. The two large files and the small regression file have separate minimum lengths, set through TAFFISH_ESM_FOLD_MIN_LARGE_BYTES and TAFFISH_ESM_FOLD_MIN_SMALL_BYTES. No checkpoint checksum is checked by these shell helpers.",
      "baseCommand": [
        "taf-esm-fold",
        "esm-fold-check-models"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the helper's help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show this helper's options and exit before its cache operation.\nValue: A switch with no argument. The alias is -h.\nIf omitted: Continue with the chosen cache operation.\nConditions: The outer launcher accepts its own help switch before the helper name. Put this switch after the helper name.\nExample: Enable --help in the guide example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "torch_home",
          "label": "Torch cache root inside the container",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--torch-home",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the root whose hub/checkpoints directory the helper will inspect.\nValue: A directory path as seen by the helper. Both --torch-home DIR and --torch-home=DIR are recognized.\nIf omitted: Use TORCH_HOME supplied to the container, or the helper's HOME-based .cache/taffish/esm-fold/torch fallback.\nConditions: The three files must already be present for a successful check. An explicit empty argument names /hub/checkpoints beneath the filesystem root. Use a directory accessible in the container. For a launcher-managed mount choose a space-free root.\nExample: cache-dir refers to cache-dir/hub/checkpoints under the working directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--torch-home"
          }
        },
        {
          "id": "load_model",
          "label": "Open checkpoints with the model loader",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--load-model"
          },
          "doc": "Purpose: After all three size checks succeed, instantiate esm.pretrained.esmfold_v1() from this cache.\nValue: A switch with no argument.\nIf omitted: Stop after checking file presence and minimum byte counts.\nConditions: Requires genuine compatible weights and substantial memory. Missing or undersized files stop the check before Python starts. Passing size checks alone does not establish loadability.\nExample: Enable --load-model in the load example on a host prepared for this memory use.",
          "taffish:cli": {
            "origin": "local",
            "long": "--load-model"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress the helper's routine status lines",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Hide the shell helper's directory, per-file success and final ready messages.\nValue: A switch with no argument. The alias is -q.\nIf omitted: Print the cache root, checkpoint directory, successful files and final status.\nConditions: Failures still go to stderr. On a successful --load-model the Python code prints its model class even with --quiet. A container entry point may print a banner.\nExample: Enable --quiet in the quiet-check example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Without --quiet the checker reports file paths, byte counts and the cache status. A successful optional Python load prints the model class; that line is independent of the shell quiet switch. The Docker entry point can add its own banner.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Missing and undersized files, invalid options and loader failures appear here. A failed check returns nonzero.",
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
          "doc": "Without --quiet the checker reports file paths, byte counts and the cache status. A successful optional Python load prints the model class; that line is independent of the shell quiet switch. The Docker entry point can add its own banner."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Missing and undersized files, invalid options and loader failures appear here. A failed check returns nonzero."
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models"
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
                "input": "torch_home"
              },
              {
                "input": "load_model"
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
            "key": "guide",
            "label": "Read the helper guide",
            "doc": "Show accepted options without accessing checkpoint data.",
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
                "doc": "Show accepted options without accessing checkpoint data.",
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
                "key": "select-guide",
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
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "inspect",
            "label": "Check presence and sizes",
            "doc": "Inspect the selected root without loading tensors. The default minimum is 100,000,000 bytes for each large checkpoint and 1,000 for the regression file. Read missing or undersized filenames on stderr.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "torch_home"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the selected root without loading tensors. The default minimum is 100,000,000 bytes for each large checkpoint and 1,000 for the regression file. Read missing or undersized filenames on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "quiet-check",
                "doc": "Check an explicit cache with normal success lines suppressed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "torch_home"
                    },
                    "value": "cache-dir"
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
                "key": "select-inspect",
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
                          "input": "load_model"
                        }
                      }
                    }
                  ]
                },
                "doc": "Keep --help and --load-model off for the file check; this task does not load the model.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "load",
            "label": "Check files and load the model",
            "doc": "Use a cache containing the three genuine checkpoints and enough host memory. After size checks pass, Python loads the model and prints its class if successful. This operation does not predict structures.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "load_model"
              },
              {
                "input": "torch_home"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "load_model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a cache containing the three genuine checkpoints and enough host memory. After size checks pass, Python loads the model and prints its class if successful. This operation does not predict structures.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "load_model"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "quiet-load",
                "doc": "Use cache-dir and suppress the shell status lines while requesting the model load.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "torch_home"
                    },
                    "value": "cache-dir"
                  },
                  {
                    "ref": {
                      "input": "load_model"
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
                "key": "select-load",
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
                      "op": "eq",
                      "ref": {
                        "input": "load_model"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Without --quiet the checker reports file paths, byte counts and the cache status. A successful optional Python load prints the model class; that line is independent of the shell quiet switch. The Docker entry point can add its own banner.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing and undersized files, invalid options and loader failures appear here. A failed check returns nonzero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docker/esm-fold-check-models",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/routes-03/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r4/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Scenario flags are checked. Filesystem visibility, checkpoint authenticity, available memory and upstream connectivity depend on the user's environment."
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
