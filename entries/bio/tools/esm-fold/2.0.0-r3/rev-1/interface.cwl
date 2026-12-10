{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged script and verified Linux AMD64 release image expose one primary executable, esm-fold. This document covers its native help and seven declared data options, plus the packaging help, version query and compile preview. The framework supplies command-mode dispatch. Other executables in the image have their own ownership.",
  "taffish:app": {
    "repository": "https://github.com/taffish/esm-fold",
    "name": "esm-fold",
    "version": "2.0.0-r3",
    "command": "taf-esm-fold"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose an ESMFold task",
      "doc": "Read the r3 terminal guide (-h or --help). Its Help and examples and GPU and runtime flags sections describe the wrapper's choices. To inspect the native parser select native help. Choose fold for a FASTA file or preview the Linux AMD64 command without loading weights. A bare launcher invocation reaches the native parser and needs both paths.",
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#native-help",
            "#fold",
            "#preview"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tested help query completed with empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json"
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
          "doc": "Read version: 2.0.0-r3, together with the package name, kind and source repository.",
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
          "doc": "Read version: 2.0.0-r3, together with the package name, kind and source repository."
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json"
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
            "doc": "Read version: 2.0.0-r3, together with the package name, kind and source repository.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Empty for the tested wrapper query.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json"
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/cases/help/stdout"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/cases/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The parser normally writes invocation errors to stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/cases/help/stdout"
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
      "doc": "Predict structures for records in a local protein FASTA using the packaged esm-fold command. Choose ordinary GPU, CPU-only or GPU with CPU offloading. This version reads weights from Torch's cache and otherwise attempts a download. For an offline run the ESMFold and ESM2 weights and contact-regression file must already be present. TORCH_HOME defaults to $HOME/.cache/taffish/esm-fold/torch. This r3 launcher adds --platform linux/amd64 to Docker and Podman commands. Apple Silicon uses emulation and does not provide a CUDA GPU. Input and output locations must be visible in the container. In the offline release-image check, one valid record was read and an empty output directory was created before checkpoint loading failed. With a CWL runner, make both its staged File and the resolved source visible to the backend when it uses symlinks. Local evidence verifies file handling, PDB serialization and argument transfer. Weighted prediction and GPU runtime were not reproduced for this descriptor.",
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Argument errors use stderr (usually exit 2). Filesystem, checkpoint and runtime failures can print tracebacks here. The model loader can report a checkpoint request before a failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "structures",
            "label": "PDB coordinates for completed FASTA records",
            "doc": "Under the selected directory, read <complete FASTA title>.pdb. The PDB B-factor column carries per-atom pLDDT confidence. Inspect the coordinates and the progress log together; skipped records may leave no new PDB.",
            "kind": "file",
            "quantity": "unknown",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "directory",
            "label": "Structure output directory",
            "doc": "Created before reading FASTA records. Existing files with the same name are overwritten. A directory from an earlier run may also contain stale outputs.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "cache",
            "label": "Model cache",
            "doc": "A cold run can attempt to download the model into TORCH_HOME and can leave a cache directory even if it fails. Use an already populated cache when working offline.",
            "kind": "side-effect",
            "quantity": "unknown",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
      "doc": "Inspect the shell the tagged launcher would run for the explicit esm-fold command. Preview reads no sequences or weights, and does not create the requested PDB directory. For a complete data preview supply the same FASTA and directory as in the prediction form. Docker and Podman previews for r3 already contain --platform linux/amd64. CWL stages referenced File inputs before invoking the launcher. For native help, preview --compile esm-fold -h. With --compile -- -h, the generated command retains an extra delimiter.",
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
          "evidence": "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py"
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
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
                  "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Compiler or backend-selection diagnostics. Running --compile does not start the container.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold_inference.py",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/data-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/trunk-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/chunk_utils-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/misc-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/native/esmfold-excerpt.txt",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/io-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/format-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/routes-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/equivalence-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/wrapper-docker-01/result.json",
              "../../../../../../logs/bio/tools/esm-fold/2.0.0-r3/rev-1/SOURCE-NOTES.md"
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
    }
  ]
}
