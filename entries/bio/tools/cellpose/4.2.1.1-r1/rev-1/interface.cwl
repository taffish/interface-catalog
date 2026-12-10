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
  "taffish:entryBasis": "The tagged wrapper exposes host help, packaging version and compilation. The wheel has one console script, cellpose. The wrapping release adds the public cellpose-gui helper. Python APIs, libraries, the internal GUI launcher and smoke commands are documented by their owners.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cellpose",
    "name": "cellpose",
    "version": "4.2.1.1-r1",
    "command": "taf-cellpose"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Cellpose task",
      "doc": "Read the wrapper usage. Choose cellpose for inference, training, registration or native desktop, and cellpose-gui for the managed browser session.",
      "baseCommand": [
        "taf-cellpose",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the wrapper usage. Choose cellpose for inference, training, registration or native desktop, and cellpose-gui for the managed browser session.",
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
          "doc": "Read the wrapper usage. Choose cellpose for inference, training, registration or native desktop, and cellpose-gui for the managed browser session."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A launcher or compilation error is reported here."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The tagged host returned this response using the requested query."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/host-help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#cellpose",
            "#cellpose-gui"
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
            "label": "Choose a Cellpose task",
            "doc": "Read the wrapper usage. Choose cellpose for inference, training, registration or native desktop, and cellpose-gui for the managed browser session.",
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
                "doc": "Read the wrapper usage. Choose cellpose for inference, training, registration or native desktop, and cellpose-gui for the managed browser session.",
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
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/host-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the wrapper usage. Choose cellpose for inference, training, registration or native desktop, and cellpose-gui for the managed browser session.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A launcher or compilation error is reported here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/host-help/stdout"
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
      "label": "Identify the installed packaging revision",
      "doc": "Read the host packaging identity and repository. For the upstream runtime report select cellpose --version.",
      "baseCommand": [
        "taf-cellpose",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the host packaging identity and repository. For the upstream runtime report select cellpose --version.",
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
          "doc": "Read the host packaging identity and repository. For the upstream runtime report select cellpose --version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A launcher or compilation error is reported here."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The tagged host returned this response using the requested query."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/host-version/stdout"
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
            "label": "Identify the installed packaging revision",
            "doc": "Read the host packaging identity and repository. For the upstream runtime report select cellpose --version.",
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
                "doc": "Read the host packaging identity and repository. For the upstream runtime report select cellpose --version.",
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
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/host-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the host packaging identity and repository. For the upstream runtime report select cellpose --version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A launcher or compilation error is reported here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/host-version/stdout"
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
      "label": "Preview a generated invocation",
      "doc": "Print the default generated shell script. In a terminal append cellpose --image_path shape.tif --save_tif or cellpose-gui --demo after --compile to inspect those argument vectors before execution.",
      "baseCommand": [
        "taf-cellpose",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the default generated shell script. In a terminal append cellpose --image_path shape.tif --save_tif or cellpose-gui --demo after --compile to inspect those argument vectors before execution.",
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
          "doc": "Print the default generated shell script. In a terminal append cellpose --image_path shape.tif --save_tif or cellpose-gui --demo after --compile to inspect those argument vectors before execution."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A launcher or compilation error is reported here."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form previews the native default. Additional literal native arguments can be passed to the host --compile switch in a terminal."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The tagged host returned this response using the requested query."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/docker-default/stdout"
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
            "label": "Preview a generated invocation",
            "doc": "Print the default generated shell script. In a terminal append cellpose --image_path shape.tif --save_tif or cellpose-gui --demo after --compile to inspect those argument vectors before execution.",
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
                "doc": "Print the default generated shell script. In a terminal append cellpose --image_path shape.tif --save_tif or cellpose-gui --demo after --compile to inspect those argument vectors before execution.",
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
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the default generated shell script. In a terminal append cellpose --image_path shape.tif --save_tif or cellpose-gui --demo after --compile to inspect those argument vectors before execution.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A launcher or compilation error is reported here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/host-01/docker-default/stdout"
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
      "id": "#cellpose",
      "class": "CommandLineTool",
      "label": "Segment images, train a model or open the native desktop",
      "doc": "Select one image, a folder, a grayscale/colored volume, labeled training data, or model registration. With no image or directory the native program opens its desktop. For a browser session choose the packaged cellpose-gui entry. Offline inference needs a compatible model File or prepopulated CELLPOSE_LOCAL_MODELS_PATH. The fixed image ships CPU PyTorch without pretrained weights. Stage inputs and weights at paths visible inside the package container. A separately staged CWL resource may require a runtime volume shared at the identical absolute path. For read-only inputs, request --no_npy and direct exports to an existing writable location. Use a writable copy for sessions, ROIs or training. CPU geometry experiments establish file and argument behavior. Segmentation accuracy needs representative labeled images.",
      "baseCommand": [
        "taf-cellpose",
        "cellpose"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the native Cellpose option table.\nValue: A switch without a value.\nIf omitted: Continue to the selected operation.\nConditions: Call cellpose explicitly to reach upstream help through the host wrapper.\nExample: cellpose --help",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Native software version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the installed Cellpose and Python stack versions.\nValue: A switch without a value.\nIf omitted: No upstream version report is requested.\nConditions: This exits before starting the GUI or opening an image.\nExample: cellpose --version",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "verbose",
          "label": "Progress log",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Record the selected device, images, model, training settings and timing.\nValue: A switch without a value.\nIf omitted: The CLI prints its logging notice and uses quieter output.\nConditions: An analysis run replaces ~/.cellpose/run.log inside the process environment. Use a persistent writable location to retain it.\nExample: --verbose",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose"
          }
        },
        {
          "id": "zstack",
          "label": "Native 3D desktop",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--Zstack"
          },
          "doc": "Purpose: Open the native three-dimensional Qt window on an existing desktop.\nValue: A switch spelled --Zstack with a capital Z.\nIf omitted: With no images the native entry opens the 2D Qt window.\nConditions: Use without image, directory or model-registration inputs. The browser helper uses its own lowercase --zstack.\nExample: cellpose --Zstack",
          "taffish:cli": {
            "origin": "local",
            "long": "--Zstack"
          }
        },
        {
          "id": "use_gpu",
          "label": "Request accelerator",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--use_gpu"
          },
          "doc": "Purpose: Ask PyTorch for an available accelerator.\nValue: A switch without a value.\nIf omitted: Cellpose selects the CPU.\nConditions: This Hub image ships CPU PyTorch. A numeric device request falls back to CPU when no compatible accelerator is found.\nExample: --use_gpu --gpu_device 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--use_gpu"
          }
        },
        {
          "id": "gpu_device",
          "label": "Device identifier",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--gpu_device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the accelerator index used for the availability check.\nValue: A device index passed as a string. Native mps requires an available MPS backend.\nIf omitted: The parser uses device index 0.\nConditions: Keep a numeric index in the packaged Linux CPU build. An unsupported mps string can fail integer conversion.\nExample: --gpu_device 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--gpu_device"
          }
        },
        {
          "id": "dir",
          "label": "Image directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the folder whose images are segmented or used for training.\nValue: A Directory containing supported image files, with matching labels for training.\nIf omitted: A single image can be segmented. With neither image nor folder, Cellpose enters the GUI or registration path.\nConditions: Directory takes precedence over image_path in inference. Training requires a writable image directory for its models and possible _flows.tif files.\nExample: --dir images",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir"
          }
        },
        {
          "id": "image_path",
          "label": "Single image or stack",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--image_path",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Segment one microscopy image or volume.\nValue: One readable image File, such as an individual TIFF.\nIf omitted: Folder evaluation uses --dir. With no image source the native program enters a desktop or registration path.\nConditions: Single-image training raises an error, even if a folder is also given. Use a writable copy for adjacent sessions and ROI archives.\nExample: --image_path shape.tif",
          "taffish:cli": {
            "origin": "local",
            "long": "--image_path"
          }
        },
        {
          "id": "look_one_level_down",
          "label": "Include immediate subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--look_one_level_down"
          },
          "doc": "Purpose: Search each immediate child directory as well as the supplied root for matching images.\nValue: A switch without a value.\nIf omitted: Only images directly in the root are selected.\nConditions: Uses the directory selection. A shared destination can overwrite outputs when different subdirectories contain the same basename.\nExample: --dir images --look_one_level_down",
          "taffish:cli": {
            "origin": "local",
            "long": "--look_one_level_down"
          }
        },
        {
          "id": "img_filter",
          "label": "Image stem ending",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--img_filter",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select image stems ending in the supplied text before the extension.\nValue: A suffix string without a filename extension.\nIf omitted: Use all supported image names after excluding mask and flow endings.\nConditions: Used during directory discovery, including directory training. For sample_img.tif with suffix _img, default training labels are looked up using the base sample.\nExample: --img_filter _img",
          "taffish:cli": {
            "origin": "local",
            "long": "--img_filter"
          }
        },
        {
          "id": "channel_axis",
          "label": "Image channel axis",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--channel_axis"
          },
          "doc": "Purpose: Identify the channel dimension supplied to image conversion or training.\nValue: A zero-based integer axis, with negative axes supported by conversion.\nIf omitted: 2D loading converts to channel-last. For a volume the CLI normally prepares Z, Y, X, C and supplies channel axis 3.\nConditions: Inspect array shape first. In volume mode the fixed dispatcher can preconvert when an explicit nonzero channel axis is supplied. Check resulting orientation on a known image.\nExample: --channel_axis -1",
          "taffish:cli": {
            "origin": "local",
            "long": "--channel_axis"
          }
        },
        {
          "id": "z_axis",
          "label": "Volume Z axis",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--z_axis"
          },
          "doc": "Purpose: Identify the dimension corresponding to the ordered stack planes.\nValue: A zero-based integer axis interpreted with the array actually passed to the model.\nIf omitted: With a volume the CLI uses its standardized loader and Z axis 0.\nConditions: On a grayscale ZYX TIFF, giving only --z_axis 0 bypasses the standardizing loader and produces an out-of-bounds channel axis. Leave both axes omitted for this case.\nExample: For a CZYX array with channels at axis 0, use --channel_axis 0 --z_axis 1. For an ordinary grayscale ZYX TIFF, omit both options.",
          "taffish:cli": {
            "origin": "local",
            "long": "--z_axis"
          }
        },
        {
          "id": "chan",
          "label": "Legacy primary channel selector",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--chan"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: An integer channel index.\nIf omitted: The native parser default is 0.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --chan 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--chan"
          }
        },
        {
          "id": "chan2",
          "label": "Legacy second channel selector",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--chan2"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: An integer channel index.\nIf omitted: The native parser default is 0.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --chan2 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--chan2"
          }
        },
        {
          "id": "invert",
          "label": "Legacy image inversion",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--invert"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A switch without a value.\nIf omitted: The native parser default is false.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --invert",
          "taffish:cli": {
            "origin": "local",
            "long": "--invert"
          }
        },
        {
          "id": "all_channels",
          "label": "Legacy all-channels switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--all_channels"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A switch without a value.\nIf omitted: The native parser default is false.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --all_channels",
          "taffish:cli": {
            "origin": "local",
            "long": "--all_channels"
          }
        },
        {
          "id": "pretrained_model",
          "label": "Model name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--pretrained_model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a built-in model or a name registered in the model cache for evaluation or fine-tuning.\nValue: A name such as cpsam_v2, cpdino, cpdino-vitb or cpsam. Use the separate File field for a staged checkpoint.\nIf omitted: Use cpsam_v2.\nConditions: Weights are absent from the package. For offline use populate the model cache or provide an existing file. An unknown name can fall back to cpsam_v2. The literals None, False and 0 select cpsam.\nExample: --pretrained_model cpdino-vitb",
          "taffish:cli": {
            "origin": "local",
            "long": "--pretrained_model"
          }
        },
        {
          "id": "model_file",
          "label": "Existing model weights",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--pretrained_model",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a local model file for offline evaluation or as the starting network for training.\nValue: A readable compatible Cellpose File. The loader reads the checkpoint keys and tensor dimensions to identify its backbone.\nIf omitted: The model-name field or native cpsam_v2 default is used.\nConditions: Both representations emit --pretrained_model. Select one. Stage the file so the package container can open it. A file named local-vitb was verified in the CPU test.\nExample: --pretrained_model local-vitb",
          "taffish:cli": {
            "origin": "local",
            "long": "--pretrained_model"
          }
        },
        {
          "id": "add_model",
          "label": "Register a model",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 18,
            "prefix": "--add_model",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Copy a model into the configured cache and list its basename for reuse.\nValue: One existing File containing compatible model weights.\nIf omitted: With no image/dir the GUI opens. With an image source the normal analysis path runs.\nConditions: Use with no image or directory and an existing writable CELLPOSE_LOCAL_MODELS_PATH or ~/.cellpose/models. Copying the same basename can replace the stored file. The name appears once in gui_models.txt.\nExample: cellpose --add_model local-vitb",
          "taffish:cli": {
            "origin": "local",
            "long": "--add_model"
          }
        },
        {
          "id": "pretrained_model_ortho",
          "label": "Legacy orthogonal-view weights",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--pretrained_model_ortho",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A string naming the old model.\nIf omitted: The native parser default is unset.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --pretrained_model_ortho previous_model",
          "taffish:cli": {
            "origin": "local",
            "long": "--pretrained_model_ortho"
          }
        },
        {
          "id": "restore_type",
          "label": "Legacy restoration model",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--restore_type",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A restoration-name string.\nIf omitted: The native parser default is unset.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --restore_type denoise",
          "taffish:cli": {
            "origin": "local",
            "long": "--restore_type"
          }
        },
        {
          "id": "chan2_restore",
          "label": "Legacy second-channel restoration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--chan2_restore"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A switch without a value.\nIf omitted: The native parser default is false.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --chan2_restore",
          "taffish:cli": {
            "origin": "local",
            "long": "--chan2_restore"
          }
        },
        {
          "id": "transformer",
          "label": "Legacy backbone switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--transformer"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A switch without a value.\nIf omitted: The native parser default is false.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --transformer",
          "taffish:cli": {
            "origin": "local",
            "long": "--transformer"
          }
        },
        {
          "id": "no_norm",
          "label": "Disable input normalization",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--no_norm"
          },
          "doc": "Purpose: Supply unnormalized intensity values to the model.\nValue: A switch without a value.\nIf omitted: Normalization is enabled.\nConditions: An explicit percentile pair takes precedence over this switch. Check the chosen scale in the source images.\nExample: --no_norm",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_norm"
          }
        },
        {
          "id": "norm_percentile",
          "label": "Normalization percentiles",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--norm_percentile"
          },
          "doc": "Purpose: Set the low and high intensity percentiles used for rescaling.\nValue: Exactly two numbers as separate words, low then high.\nIf omitted: With normalization enabled the usual bounds are 1 and 99.\nConditions: Both must lie from 0 through 100, and low must be smaller than high. The explicit pair enables percentile processing even with --no_norm.\nExample: --norm_percentile 2 98",
          "taffish:cli": {
            "origin": "local",
            "long": "--norm_percentile"
          }
        },
        {
          "id": "do_3d",
          "label": "Volumetric inference",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--do_3D"
          },
          "doc": "Purpose: Compute masks using flows in three dimensions.\nValue: A switch spelled --do_3D.\nIf omitted: Ordinary images use 2D inference. A positive stitch threshold selects a separate per-plane volume route.\nConditions: Supply a 3D or multichannel volume. For a grayscale ZYX stack omit explicit axes for this CLI. Select TIFF when exporting volume masks.\nExample: --image_path volume.tif --do_3D --save_tif",
          "taffish:cli": {
            "origin": "local",
            "long": "--do_3D"
          }
        },
        {
          "id": "diameter",
          "label": "Rescaling diameter in pixels",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--diameter"
          },
          "doc": "Purpose: Resize the image before evaluation relative to the model's 30-pixel reference.\nValue: A positive diameter in pixels when rescaling is intended.\nIf omitted: The release normally evaluates at the input scale.\nConditions: A nonpositive value skips this diameter rescaling. The automatic session writer records NaN as diameter. Measure sizes from the label image and pixel spacing.\nExample: --diameter 40",
          "taffish:cli": {
            "origin": "local",
            "long": "--diameter"
          }
        },
        {
          "id": "stitch_threshold",
          "label": "Plane stitching threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--stitch_threshold"
          },
          "doc": "Purpose: Match masks across adjacent planes using their overlap after 2D segmentation.\nValue: A numerical IoU threshold. A positive value selects stack loading.\nIf omitted: The default 0 disables stitching.\nConditions: Use a grayscale or multichannel stack with full 3D inference switched off for plane-wise stitching. The program uses the supplied threshold. Request TIFF for stacked label output.\nExample: --stitch_threshold 0.5 --save_tif",
          "taffish:cli": {
            "origin": "local",
            "long": "--stitch_threshold"
          }
        },
        {
          "id": "min_size",
          "label": "Minimum mask size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--min_size"
          },
          "doc": "Purpose: Filter out predicted objects below the selected size.\nValue: An integer size in pixels for planes or voxels for volume outputs. Use -1 to disable the minimum.\nIf omitted: The default minimum is 15.\nConditions: Filtering applies in the mask-generation path. Stitched volumes defer small-mask filtering until after joining the planes.\nExample: --min_size 25",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_size"
          }
        },
        {
          "id": "flow3d_smooth",
          "label": "Smooth 3D flows",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--flow3D_smooth"
          },
          "doc": "Purpose: Smooth predicted flow components before 3D mask dynamics.\nValue: One sigma for all axes or three values in Z, Y, X order.\nIf omitted: The default is 0, which leaves flows unsmoothed.\nConditions: Use with --do_3D. Other lengths or an all-nonpositive list skip smoothing with a native diagnostic.\nExample: --flow3D_smooth 2 1 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--flow3D_smooth"
          }
        },
        {
          "id": "flow_threshold",
          "label": "Flow error cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--flow_threshold"
          },
          "doc": "Purpose: Discard 2D masks whose estimated flow error exceeds the threshold.\nValue: A numeric cutoff, with 0 disabling the optional flow-error filter.\nIf omitted: The native cutoff is 0.4.\nConditions: This filter applies to plane masks. The full 3D path skips the 2D error check.\nExample: --flow_threshold 0.4",
          "taffish:cli": {
            "origin": "local",
            "long": "--flow_threshold"
          }
        },
        {
          "id": "cellprob_threshold",
          "label": "Cell score cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--cellprob_threshold"
          },
          "doc": "Purpose: Set the raw cell-score boundary for pixels entering mask dynamics.\nValue: A number on the model score scale. Negative values are valid.\nIf omitted: The cutoff is 0.\nConditions: The raw score is unbounded. A sufficiently high threshold can produce zero masks even when files are written.\nExample: --cellprob_threshold -1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cellprob_threshold"
          }
        },
        {
          "id": "niter",
          "label": "Dynamics iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--niter"
          },
          "doc": "Purpose: Set the number of iterations used to construct masks from flows.\nValue: An integer iteration count, or 0 for automatic selection.\nIf omitted: The native value 0 lets the model compute the iteration count from its scale.\nConditions: Higher counts can increase run time. Confirm segmented labels on representative images.\nExample: --niter 300",
          "taffish:cli": {
            "origin": "local",
            "long": "--niter"
          }
        },
        {
          "id": "anisotropy",
          "label": "Z to XY spacing ratio",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--anisotropy"
          },
          "doc": "Purpose: Account for unequal plane and lateral sampling during volume evaluation.\nValue: A positive ratio of Z spacing to XY spacing.\nIf omitted: The scaling ratio defaults to 1.\nConditions: Read both spacings in the same units from the original microscopy data. This option is used by 3D resampling.\nExample: --anisotropy 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--anisotropy"
          }
        },
        {
          "id": "exclude_on_edges",
          "label": "Remove boundary objects",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--exclude_on_edges"
          },
          "doc": "Purpose: Remove labels that touch the image boundaries after evaluation.\nValue: A switch without a value.\nIf omitted: Boundary-touching masks can be retained.\nConditions: Affects the label image used for sessions, masks and outlines. Recount nonzero label IDs after applying it.\nExample: --exclude_on_edges",
          "taffish:cli": {
            "origin": "local",
            "long": "--exclude_on_edges"
          }
        },
        {
          "id": "augment",
          "label": "Augmented tiles",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--augment"
          },
          "doc": "Purpose: Evaluate overlapping, flipped tiles and combine their predictions.\nValue: A switch without a value.\nIf omitted: Use the ordinary tiling path.\nConditions: May use more compute. Tile selection and memory use depend on the model and image size.\nExample: --augment",
          "taffish:cli": {
            "origin": "local",
            "long": "--augment"
          }
        },
        {
          "id": "batch_size",
          "label": "Tiles per inference batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--batch_size"
          },
          "doc": "Purpose: Control the inference tile batch passed to model.eval.\nValue: A positive integer count.\nIf omitted: The CLI uses 8.\nConditions: Large batches use more memory. Training minibatches use a separate switch.\nExample: --batch_size 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--batch_size"
          }
        },
        {
          "id": "no_resample",
          "label": "Compute masks at the rescaled resolution",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--no_resample"
          },
          "doc": "Purpose: Disable resizing predicted flows and cell scores back to the original grid before mask dynamics.\nValue: A switch without a value.\nIf omitted: Flows and scores are resampled before mask construction.\nConditions: Matters when input scaling changes. Inspect edges in the final label grid.\nExample: --no_resample",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_resample"
          }
        },
        {
          "id": "no_interp",
          "label": "Legacy dynamics interpolation switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--no_interp"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A switch without a value.\nIf omitted: The native parser default is false.\nConditions: The fixed CLI parses this switch and does not forward it to evaluation.\nExample: --no_interp",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_interp"
          }
        },
        {
          "id": "save_png",
          "label": "PNG label image",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--save_png"
          },
          "doc": "Purpose: Write 2D integer-labeled masks as PNG.\nValue: A switch without a value.\nIf omitted: No mask PNG is requested.\nConditions: An empty mask suppresses PNG. High label IDs trigger TIFF instead. For volume exports request TIFF.\nExample: --save_png",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_png"
          }
        },
        {
          "id": "save_tif",
          "label": "TIFF label image",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--save_tif"
          },
          "doc": "Purpose: Write the integer label image, including empty predictions or a 3D volume.\nValue: A switch without a value.\nIf omitted: No TIFF label export is requested.\nConditions: Required for volume export through the mask writer. Zero is background. In the three-plane fixture tifffile reads shape [3,48,48], while the TIFF header identifies three RGB samples in one image directory. Use the original stack shape and label array when counting voxels.\nExample: --save_tif",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_tif"
          }
        },
        {
          "id": "output_name",
          "label": "Output stem suffix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--output_name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply a suffix for masks and some companion outputs.\nValue: A suffix string. The native default suffix is _cp_masks.\nIf omitted: Keep the _cp_masks suffix.\nConditions: With --dir and a different existing --savedir an empty suffix is allowed. A destination equal to --dir keeps the native suffix. Combining --image_path, --savedir and a custom suffix can raise TypeError after the session is written.\nExample: --dir images --savedir results --output_name _measured --save_tif",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_name"
          }
        },
        {
          "id": "no_npy",
          "label": "Skip the reloadable session",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--no_npy"
          },
          "doc": "Purpose: Suppress the automatic per-image Cellpose session.\nValue: A switch without a value.\nIf omitted: Write stem_seg.npy beside every evaluated input.\nConditions: PNG/TIFF and ROI requests remain independent. Selecting only this switch can leave no result file.\nExample: --no_npy --save_tif",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_npy"
          }
        },
        {
          "id": "savedir",
          "label": "Existing export directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 43,
            "prefix": "--savedir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where the optional mask, outline and flow exports are written.\nValue: A writable directory path already visible in the package container. A dot selects the job working directory.\nIf omitted: Exports use the image directory unless --dir_above directs them to its parent.\nConditions: Sessions and ROI ZIP files remain next to each input. A nonexistent destination fails before model evaluation. Use distinct stems when sharing a directory.\nExample: --savedir . --save_tif",
          "taffish:cli": {
            "origin": "local",
            "long": "--savedir"
          }
        },
        {
          "id": "dir_above",
          "label": "Place exports one directory higher",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--dir_above"
          },
          "doc": "Purpose: Write mask-family exports to the parent of the image directory.\nValue: A switch without a value.\nIf omitted: The ordinary export base is the image directory.\nConditions: Has effect when no explicit savedir is supplied. Adjacent sessions and ROI archives retain their native location.\nExample: --dir_above --save_tif",
          "taffish:cli": {
            "origin": "local",
            "long": "--dir_above"
          }
        },
        {
          "id": "in_folders",
          "label": "Group exports by type",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--in_folders"
          },
          "doc": "Purpose: Group masks and selected companion files beneath the export base.\nValue: A switch without a value.\nIf omitted: The exporter uses the base folder directly.\nConditions: Subfolders include masks, outlines, txt_outlines and flows as applicable. The Matplotlib panel stays at the export base.\nExample: --in_folders --save_png --save_txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--in_folders"
          }
        },
        {
          "id": "save_flows",
          "label": "Save predicted flow images",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--save_flows"
          },
          "doc": "Purpose: Export the 2D flow visualization, raw dP and raw cell scores as TIFF files.\nValue: A switch without a value.\nIf omitted: The separate flow TIFF set is skipped.\nConditions: For nonempty planar masks this switch activates the exporter. Inspect raw *_dP* and *_cellprob* TIFFs for numeric values. The color-coded flow file is for viewing.\nExample: --save_flows",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_flows"
          }
        },
        {
          "id": "save_outlines",
          "label": "Outline overlay",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--save_outlines"
          },
          "doc": "Purpose: Write a 2D image with the detected mask boundaries overlaid.\nValue: A switch without a value.\nIf omitted: No outline overlay is written.\nConditions: Also select save_png, save_tif, save_flows or save_txt to activate the exporter. Empty masks suppress outlines.\nExample: --save_png --save_outlines",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_outlines"
          }
        },
        {
          "id": "save_rois",
          "label": "ImageJ ROI archive",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--save_rois"
          },
          "doc": "Purpose: Create an ImageJ ZIP of outlines obtained from labeled masks.\nValue: A switch without a value.\nIf omitted: No ROI ZIP is written.\nConditions: The ZIP is written beside the input, including with --savedir or --no_npy. Empty masks give no archive. Use the 2D ROI route.\nExample: --save_rois --no_npy",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_rois"
          }
        },
        {
          "id": "save_txt",
          "label": "Text outlines",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "--save_txt"
          },
          "doc": "Purpose: Write per-outline image coordinates for ImageJ.\nValue: A switch without a value.\nIf omitted: Separate outline text is skipped.\nConditions: Nonempty 2D masks are needed. The fixed filename stem_cp_outlines.txt ignores a custom mask suffix.\nExample: --save_txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_txt"
          }
        },
        {
          "id": "save_mpl",
          "label": "Segmentation overview figure",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--save_mpl"
          },
          "doc": "Purpose: Request the optional Matplotlib image, mask and flow overview.\nValue: A switch without a value.\nIf omitted: No overview figure is requested.\nConditions: The fixed ARM64 image lacks Matplotlib. With --save_png a mask PNG was written and the figure was skipped silently. The upstream writer also requires a supported planar image and a PNG export.\nExample: --save_png --save_mpl",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_mpl"
          }
        },
        {
          "id": "train",
          "label": "Train a segmentation model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--train"
          },
          "doc": "Purpose: Fine-tune a selected pretrained network on images with matching annotations.\nValue: A switch without a value.\nIf omitted: An image or directory triggers inference.\nConditions: Use --dir with paired masks or GUI annotations and compatible starting weights. A single --image_path raises an error. File-list training fails at the first minibatch in this release.\nExample: --train --dir training",
          "taffish:cli": {
            "origin": "local",
            "long": "--train"
          }
        },
        {
          "id": "test_dir",
          "label": "Labeled validation directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 52,
            "prefix": "--test_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load optional test image/label pairs during directory-based training.\nValue: One Directory with the training label naming convention.\nIf omitted: No separate test dataset is loaded.\nConditions: Used for --train with directory discovery. A file list provides its own test_files instead.\nExample: --train --dir training --test_dir validation",
          "taffish:cli": {
            "origin": "local",
            "long": "--test_dir"
          }
        },
        {
          "id": "file_list",
          "label": "Training file-list dictionary (known runtime failure)",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 53,
            "prefix": "--file_list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read explicit training/test filenames and optional sampling probabilities from a saved dictionary.\nValue: A trusted NumPy .npy File with train_files and optional test_files, train_probs, test_probs and compute_flows.\nIf omitted: Discover paired training images and labels from --dir. This route wrote trained weights in the CPU checks.\nConditions: The loader uses allow_pickle. Missing stem_flows.tif sidecars give a length error. With all sidecars, compute_flows=True passes a list to an image reader and fails. With compute_flows=False the first minibatch fails because _get_batch rejects channel_axis. Use paired directory inputs for a usable checkpoint.\nExample: --train --dir training --file_list training_files.npy reproduces the list-based route.",
          "taffish:cli": {
            "origin": "local",
            "long": "--file_list"
          }
        },
        {
          "id": "mask_filter",
          "label": "Training annotation suffix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--mask_filter",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate the labels associated with each training image, and exclude such stems from directory input discovery.\nValue: A stem suffix for TIFF/PNG labels or the GUI annotation suffix _seg.npy.\nIf omitted: The suffix is _masks.\nConditions: Keep each annotation with its matching image. For GUI annotations use the structured _seg.npy with its masks array.\nExample: --mask_filter _seg.npy",
          "taffish:cli": {
            "origin": "local",
            "long": "--mask_filter"
          }
        },
        {
          "id": "learning_rate",
          "label": "Training learning rate",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--learning_rate"
          },
          "doc": "Purpose: Set the AdamW target learning rate.\nValue: A nonnegative floating-point value.\nIf omitted: The optimizer uses 0.00001 as its base learning rate.\nConditions: The native schedule warms up from zero. A one-epoch run can write a model with a zero learning rate for that epoch.\nExample: --learning_rate 0.00002",
          "taffish:cli": {
            "origin": "local",
            "long": "--learning_rate"
          }
        },
        {
          "id": "weight_decay",
          "label": "AdamW weight decay",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--weight_decay"
          },
          "doc": "Purpose: Set the optimizer's weight decay during training.\nValue: A nonnegative number.\nIf omitted: The default is 0.1.\nConditions: Applies when training a network with AdamW.\nExample: --weight_decay 0.05",
          "taffish:cli": {
            "origin": "local",
            "long": "--weight_decay"
          }
        },
        {
          "id": "n_epochs",
          "label": "Training epochs",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--n_epochs"
          },
          "doc": "Purpose: Select how many passes the training loop schedules.\nValue: A positive integer epoch count for normal training.\nIf omitted: The parser requests 100 epochs.\nConditions: Model creation or file size alone gives no evidence of improved segmentations. Read the reported loss and rate and assess held-out images separately.\nExample: --n_epochs 20",
          "taffish:cli": {
            "origin": "local",
            "long": "--n_epochs"
          }
        },
        {
          "id": "train_batch_size",
          "label": "Training minibatch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 58,
            "prefix": "--train_batch_size"
          },
          "doc": "Purpose: Set the number of training images in each optimizer minibatch.\nValue: A positive integer.\nIf omitted: Training uses one image at a time.\nConditions: Higher values can exceed available memory. Inference has its own batch_size.\nExample: --train_batch_size 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--train_batch_size"
          }
        },
        {
          "id": "bsize",
          "label": "Inference tile side length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 59,
            "prefix": "--bsize"
          },
          "doc": "Purpose: Select the tile side used by model.eval.\nValue: A positive integer number of pixels.\nIf omitted: The CLI forwards 256 for inference.\nConditions: CPSAM requires 256. Compatible DINO backbones accept other sizes. The native training call ignores the CLI tile-size option and chooses its own backbone-dependent size.\nExample: --pretrained_model cpdino-vitb --bsize 256",
          "taffish:cli": {
            "origin": "local",
            "long": "--bsize"
          }
        },
        {
          "id": "nimg_per_epoch",
          "label": "Training images per epoch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--nimg_per_epoch"
          },
          "doc": "Purpose: Set the number of images sampled per training epoch.\nValue: A positive integer count.\nIf omitted: Use the retained training set size.\nConditions: If this differs from the retained set, sampling uses probabilities and can repeat images.\nExample: --nimg_per_epoch 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--nimg_per_epoch"
          }
        },
        {
          "id": "nimg_test_per_epoch",
          "label": "Test images per evaluation",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 61,
            "prefix": "--nimg_test_per_epoch"
          },
          "doc": "Purpose: Set how many held-out images enter a training test evaluation.\nValue: A positive integer count.\nIf omitted: Use the available test set size.\nConditions: Requires an actual test set to have an effect. Look for the observed test loss in the training log.\nExample: --nimg_test_per_epoch 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--nimg_test_per_epoch"
          }
        },
        {
          "id": "min_train_masks",
          "label": "Minimum training labels per image",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 62,
            "prefix": "--min_train_masks"
          },
          "doc": "Purpose: Exclude training images below this mask-count threshold.\nValue: An integer minimum. A nonpositive value skips the filter.\nIf omitted: The default threshold is 5.\nConditions: Choose this from the prepared labels. Ensure some usable training images remain after filtering.\nExample: --min_train_masks 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_train_masks"
          }
        },
        {
          "id": "sgd",
          "label": "Legacy SGD selector",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 63,
            "prefix": "--SGD"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: An integer flag.\nIf omitted: The native parser default is 0.\nConditions: The training code always creates AdamW.\nExample: --SGD 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--SGD"
          }
        },
        {
          "id": "save_every",
          "label": "Checkpoint interval",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 64,
            "prefix": "--save_every"
          },
          "doc": "Purpose: Set the training interval in epochs for intermediate saves.\nValue: A positive integer interval for regular checkpointing.\nIf omitted: The interval is 100.\nConditions: Zero with --save_each raises immediately. With multiple epochs zero can also fail during modulo evaluation. The final weights are saved under the base model name.\nExample: --save_every 5",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_every"
          }
        },
        {
          "id": "save_each",
          "label": "Keep separate intermediate checkpoints",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 65,
            "prefix": "--save_each"
          },
          "doc": "Purpose: Use separate filenames for eligible non-final training checkpoints.\nValue: A switch without a value.\nIf omitted: Scheduled saves use the base model path.\nConditions: Works with the default interval 100 or an explicit positive save_every. Each nonzero, non-final matching epoch gets _epoch_NNNN. The final file has no epoch suffix.\nExample: --save_each --save_every 5",
          "taffish:cli": {
            "origin": "local",
            "long": "--save_each"
          }
        },
        {
          "id": "model_name_out",
          "label": "Output model name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 66,
            "prefix": "--model_name_out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the basename of the trained model.\nValue: A filename, normally without an extension.\nIf omitted: The trainer constructs cellpose_<timestamp>.\nConditions: The result is placed under --dir/models. A reused name can replace an older model in that directory.\nExample: --model_name_out round1",
          "taffish:cli": {
            "origin": "local",
            "long": "--model_name_out"
          }
        },
        {
          "id": "diam_mean",
          "label": "Legacy training diameter",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 67,
            "prefix": "--diam_mean"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A numeric diameter in pixels.\nIf omitted: The native parser default is 30.\nConditions: The default 30 can itself trigger a deprecation warning in a verbose analysis.\nExample: --diam_mean 30",
          "taffish:cli": {
            "origin": "local",
            "long": "--diam_mean"
          }
        },
        {
          "id": "train_size",
          "label": "Legacy size-model training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 68,
            "prefix": "--train_size"
          },
          "doc": "Purpose: Recognize an option from older Cellpose command lines.\nValue: A switch without a value.\nIf omitted: The native parser default is false.\nConditions: The fixed CLI ignores this legacy setting when computing the result.\nExample: --train_size",
          "taffish:cli": {
            "origin": "local",
            "long": "--train_size"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help/version and optional progress or training summaries appear here. Open label images, sessions or checkpoints for the data products.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "image_exports",
          "label": "Label images, outlines and flow exports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Default native outputs at the job root or in their standard subfolders. Open stem_cp_masks for integer labels. Companion names include _outlines, _flows, _dP or _cellprob before that suffix. Custom suffixes and external destinations require separate retrieval.",
          "outputBinding": {
            "glob": [
              "*_cp_masks.tif",
              "*_cp_masks.png",
              "*_cp_outlines.txt",
              "masks/*_cp_masks.tif",
              "masks/*_cp_masks.png",
              "outlines/*_outlines_cp_masks.png",
              "txt_outlines/*_cp_outlines.txt",
              "flows/*_flows_cp_masks.tif",
              "flows/*_dP_cp_masks.tif",
              "flows/*_cellprob_cp_masks.tif"
            ]
          }
        },
        {
          "id": "image_sessions",
          "label": "Local session files and ROI archives",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Sessions and ROI archives are input-adjacent. These match only when written in the job root.",
          "outputBinding": {
            "glob": [
              "*_seg.npy",
              "*_rois.zip"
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
          "doc": "Help/version and optional progress or training summaries appear here. Open label images, sessions or checkpoints for the data products."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect parser errors, tracebacks, progress meters and dependency warnings. An output created before a later failure can still exist. Read both exit status and the relevant file."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Native exports beside staged inputs, custom suffixes, models under the training directory, the cache registry, externally routed files and interactive saves require retrieval at their documented native locations. The wrapper does not move them into the CWL output directory."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Native help and version were executed inside the fixed ARM64 CPU release."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The local CPU model produced matching empty two-dimensional session and TIFF masks, and a three-plane TIFF using axis inference."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/inference-02/read-outputs/stdout"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-25",
          "scope": [
            "The same grayscale volume with only --z_axis 0 failed when channel axis 3 was assigned to its three-dimensional array."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/inference-02/stack-explicit-z-only/stderr"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "One epoch on a geometrical image and its labels wrote the reported final checkpoint."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/inference-02/training-output.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Directory training with a GUI-format _seg.npy annotation wrote a model on the CPU fixture."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/training-inputs-02/gui-label/trained-model.json"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-25",
          "scope": [
            "A valid filename-list dictionary and matching flow sidecar reached the first training minibatch and failed because _get_batch rejects channel_axis."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/training-inputs-02/list/stderr"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The unchanged native dispatcher and exporters wrote two known labels, separate raw flow arrays, text and an ImageJ archive. Model predictions were supplied as controlled labels in this test."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/exports-02/observed/grouped/result.json"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-25",
          "scope": [
            "The custom single-image suffix with an existing explicit destination failed after writing the session."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/exports-02/observed/single-name-destination/stderr"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Registration copied a named fixture and recorded one cache-list entry."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/exports-02/observed/register/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The ARM64 environment has no Matplotlib module. The overview PNG was absent in the grouped export."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/plot-probe-01/environment/stdout"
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
            "key": "group-1",
            "label": "options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "verbose"
              },
              {
                "input": "zstack"
              }
            ]
          },
          {
            "key": "group-2",
            "label": "Hardware Arguments",
            "inputs": [
              {
                "input": "use_gpu"
              },
              {
                "input": "gpu_device"
              }
            ]
          },
          {
            "key": "group-3",
            "label": "Input Image Arguments",
            "inputs": [
              {
                "input": "dir"
              },
              {
                "input": "image_path"
              },
              {
                "input": "look_one_level_down"
              },
              {
                "input": "img_filter"
              },
              {
                "input": "channel_axis"
              },
              {
                "input": "z_axis"
              },
              {
                "input": "chan"
              },
              {
                "input": "chan2"
              },
              {
                "input": "invert"
              },
              {
                "input": "all_channels"
              }
            ]
          },
          {
            "key": "group-4",
            "label": "Model Arguments",
            "inputs": [
              {
                "input": "pretrained_model"
              },
              {
                "input": "model_file"
              },
              {
                "input": "add_model"
              },
              {
                "input": "pretrained_model_ortho"
              },
              {
                "input": "restore_type"
              },
              {
                "input": "chan2_restore"
              },
              {
                "input": "transformer"
              }
            ]
          },
          {
            "key": "group-5",
            "label": "Algorithm Arguments",
            "inputs": [
              {
                "input": "no_norm"
              },
              {
                "input": "norm_percentile"
              },
              {
                "input": "do_3d"
              },
              {
                "input": "diameter"
              },
              {
                "input": "stitch_threshold"
              },
              {
                "input": "min_size"
              },
              {
                "input": "flow3d_smooth"
              },
              {
                "input": "flow_threshold"
              },
              {
                "input": "cellprob_threshold"
              },
              {
                "input": "niter"
              },
              {
                "input": "anisotropy"
              },
              {
                "input": "exclude_on_edges"
              },
              {
                "input": "augment"
              },
              {
                "input": "batch_size"
              },
              {
                "input": "no_resample"
              },
              {
                "input": "no_interp"
              }
            ]
          },
          {
            "key": "group-6",
            "label": "Output Arguments",
            "inputs": [
              {
                "input": "save_png"
              },
              {
                "input": "save_tif"
              },
              {
                "input": "output_name"
              },
              {
                "input": "no_npy"
              },
              {
                "input": "savedir"
              },
              {
                "input": "dir_above"
              },
              {
                "input": "in_folders"
              },
              {
                "input": "save_flows"
              },
              {
                "input": "save_outlines"
              },
              {
                "input": "save_rois"
              },
              {
                "input": "save_txt"
              },
              {
                "input": "save_mpl"
              }
            ]
          },
          {
            "key": "group-7",
            "label": "Training Arguments",
            "inputs": [
              {
                "input": "train"
              },
              {
                "input": "test_dir"
              },
              {
                "input": "file_list"
              },
              {
                "input": "mask_filter"
              },
              {
                "input": "learning_rate"
              },
              {
                "input": "weight_decay"
              },
              {
                "input": "n_epochs"
              },
              {
                "input": "train_batch_size"
              },
              {
                "input": "bsize"
              },
              {
                "input": "nimg_per_epoch"
              },
              {
                "input": "nimg_test_per_epoch"
              },
              {
                "input": "min_train_masks"
              },
              {
                "input": "sgd"
              },
              {
                "input": "save_every"
              },
              {
                "input": "save_each"
              },
              {
                "input": "model_name_out"
              },
              {
                "input": "diam_mean"
              },
              {
                "input": "train_size"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "norm-percentile-arity",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "norm_percentile"
              },
              "min": 2,
              "max": 2
            },
            "doc": "Exactly two numbers as separate words, low then high.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "version"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "version"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "norm_percentile"
                  }
                }
              ]
            }
          },
          {
            "key": "flow3d-smooth-arity",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "flow3d_smooth"
              },
              "min": 1
            },
            "doc": "One sigma for all axes or three values in Z, Y, X order.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "version"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "version"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "flow3d_smooth"
                  }
                }
              ]
            }
          },
          {
            "key": "one-model-argument",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "pretrained_model"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_file"
                    }
                  }
                ]
              }
            },
            "doc": "The name and File fields are alternative representations of one --pretrained_model argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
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
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "training-source",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "image_path"
                }
              }
            },
            "doc": "Training with --image_path raises an error, including when --dir is also supplied.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "version"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "version"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "train"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "checkpoint-interval",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "save_every"
              },
              "value": 0
            },
            "doc": "A zero interval with --save_each is rejected before the training or evaluation dispatch.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "version"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "version"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image_path"
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "save_each"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "save_every"
                  }
                }
              ]
            }
          },
          {
            "key": "suffix-with-single-image",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "output_name"
                }
              }
            },
            "doc": "With a single image and an explicit savedir the fixed suffix code compares a directory to an empty list. Omit output_name or select an image directory.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "version"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "version"
                          },
                          "value": false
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
                          "input": "train"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "train"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "image_path"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "dir"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "savedir"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_png"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_tif"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_txt"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_flows"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native parameter help",
            "doc": "Select the native program and request its parameter table. Read stdout.",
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
                "doc": "Select the native program and request its parameter table. Read stdout.",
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
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "version",
            "label": "Read the native runtime version",
            "doc": "Print the Cellpose software, Python, torch and platform information supplied by this release.",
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
                "doc": "Print the Cellpose software, Python, torch and platform information supplied by this release.",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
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
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "desktop-2d",
            "label": "Open the native 2D desktop",
            "doc": "Start an empty 2D Qt session on an already accessible graphical display. Use cellpose-gui for a managed browser session.",
            "kind": "generation",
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
                "input": "dir"
              },
              {
                "input": "image_path"
              },
              {
                "input": "add_model"
              },
              {
                "input": "zstack"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start an empty 2D Qt session on an already accessible graphical display. Use cellpose-gui for a managed browser session.",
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
                "key": "select-desktop-2d",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "add_model"
                        }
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
                              "input": "zstack"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "zstack"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "desktop"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "desktop-3d",
            "label": "Open the native 3D desktop",
            "doc": "Start the 3D Qt window on a working graphical display. Load images and save annotations interactively.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "zstack"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "dir"
              },
              {
                "input": "image_path"
              },
              {
                "input": "add_model"
              }
            ],
            "common": [
              {
                "input": "zstack"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start the 3D Qt window on a working graphical display. Load images and save annotations interactively.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "zstack"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-desktop-3d",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "add_model"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "zstack"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "desktop"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "register-model",
            "label": "Register an existing model for use in the GUI and CLI",
            "doc": "Supply the weights alone, with no images or folder. Prepare a writable model cache directory and persist it across invocations. Read its gui_models.txt and verify the copied file's identity.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "add_model"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "dir"
              },
              {
                "input": "image_path"
              }
            ],
            "common": [
              {
                "input": "add_model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the weights alone, with no images or folder. Prepare a writable model cache directory and persist it across invocations. Read its gui_models.txt and verify the copied file's identity.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "add_model"
                    },
                    "value": {
                      "class": "File",
                      "location": "local-vitb"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-register-model",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image_path"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "add_model"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model-list"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "single-image",
            "label": "Segment a single planar image",
            "doc": "Select a readable planar image and available weights. By default the reloadable session is written beside the image. Export TIFF to the job directory and suppress the session when the source is read-only.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "image_path"
              },
              {
                "input": "model_file"
              },
              {
                "input": "save_tif"
              },
              {
                "input": "no_npy"
              },
              {
                "input": "savedir"
              },
              {
                "input": "norm_percentile"
              },
              {
                "input": "no_norm"
              },
              {
                "input": "diameter"
              },
              {
                "input": "cellprob_threshold"
              },
              {
                "input": "flow_threshold"
              },
              {
                "input": "min_size"
              },
              {
                "input": "save_png"
              },
              {
                "input": "niter"
              },
              {
                "input": "exclude_on_edges"
              },
              {
                "input": "no_resample"
              },
              {
                "input": "pretrained_model"
              },
              {
                "input": "augment"
              },
              {
                "input": "batch_size"
              },
              {
                "input": "bsize"
              },
              {
                "input": "verbose"
              },
              {
                "input": "use_gpu"
              },
              {
                "input": "gpu_device"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "train"
              },
              {
                "input": "dir"
              },
              {
                "input": "do_3d"
              },
              {
                "input": "stitch_threshold"
              }
            ],
            "common": [
              {
                "input": "image_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a readable planar image and available weights. By default the reloadable session is written beside the image. Export TIFF to the job directory and suppress the session when the source is read-only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  }
                ]
              },
              {
                "key": "local-checkpoint",
                "doc": "Use a pre-staged model and read the TIFF at the job output root.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local-vitb"
                    }
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_npy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "savedir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "normalized",
                "doc": "Set low and high normalization bounds as separate words.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "norm_percentile"
                    },
                    "value": [
                      2.0,
                      98.0
                    ]
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "unscaled",
                "doc": "Use existing intensity values and keep the image at its original scale.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_norm"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "diameter"
                    },
                    "value": 0.0
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cutoffs",
                "doc": "Adjust the raw cell-score cutoff, minimum area and 2D flow-error cutoff.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "cellprob_threshold"
                    },
                    "value": -1.0
                  },
                  {
                    "ref": {
                      "input": "flow_threshold"
                    },
                    "value": 0.4
                  },
                  {
                    "ref": {
                      "input": "min_size"
                    },
                    "value": 25
                  },
                  {
                    "ref": {
                      "input": "save_png"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "mask-dynamics",
                "doc": "Run more flow iterations and exclude labels that touch the image boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "niter"
                    },
                    "value": 300
                  },
                  {
                    "ref": {
                      "input": "exclude_on_edges"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "rescaling",
                "doc": "Rescale for a 40 pixel diameter and compute dynamics without returning flows to the original resolution first.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "diameter"
                    },
                    "value": 40.0
                  },
                  {
                    "ref": {
                      "input": "no_resample"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "tiling",
                "doc": "With accessible DINO weights, use augmented tiles and an inference minibatch of one.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "pretrained_model"
                    },
                    "value": "cpdino-vitb"
                  },
                  {
                    "ref": {
                      "input": "augment"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "batch_size"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bsize"
                    },
                    "value": 256
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "device",
                "doc": "Inspect the actual device reported with a numeric accelerator request. This packaged CPU environment uses the CPU.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "use_gpu"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gpu_device"
                    },
                    "value": "0"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "empty-output",
                "doc": "An intentionally high raw-score cutoff with the local test network yielded an all-zero TIFF and no PNG.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local-vitb"
                    }
                  },
                  {
                    "ref": {
                      "input": "bsize"
                    },
                    "value": 32
                  },
                  {
                    "ref": {
                      "input": "batch_size"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "cellprob_threshold"
                    },
                    "value": 10000.0
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_png"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-single-image",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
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
                              "input": "train"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "train"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image_path"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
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
                              "input": "do_3d"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "do_3d"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stitch_threshold"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "mask",
              "session",
              "outlines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "directory",
            "label": "Segment matching images in a directory",
            "doc": "Provide a directory of supported images. Discovery filters mask/flow filenames. Each source can produce its own session. Use unique stems before putting exports from several folders into one destination.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dir"
              },
              {
                "input": "img_filter"
              },
              {
                "input": "look_one_level_down"
              },
              {
                "input": "save_tif"
              },
              {
                "input": "savedir"
              },
              {
                "input": "output_name"
              },
              {
                "input": "no_npy"
              },
              {
                "input": "dir_above"
              },
              {
                "input": "in_folders"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "train"
              },
              {
                "input": "image_path"
              },
              {
                "input": "do_3d"
              },
              {
                "input": "stitch_threshold"
              }
            ],
            "common": [
              {
                "input": "dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a directory of supported images. Discovery filters mask/flow filenames. Each source can produce its own session. Use unique stems before putting exports from several folders into one destination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "images"
                    }
                  }
                ]
              },
              {
                "key": "child-folders",
                "doc": "Search immediate subdirectories plus the root for files ending in _img before the extension.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "images"
                    }
                  },
                  {
                    "ref": {
                      "input": "img_filter"
                    },
                    "value": "_img"
                  },
                  {
                    "ref": {
                      "input": "look_one_level_down"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom-suffix",
                "doc": "Use an existing export directory distinct from the image directory and a custom mask suffix. Retrieve results there.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "images"
                    }
                  },
                  {
                    "ref": {
                      "input": "savedir"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "output_name"
                    },
                    "value": "_measured"
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_npy"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "parent",
                "doc": "Write grouped label TIFFs to the parent of the image folder.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "images"
                    }
                  },
                  {
                    "ref": {
                      "input": "dir_above"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "in_folders"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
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
                              "input": "train"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "train"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image_path"
                        }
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
                              "input": "do_3d"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "do_3d"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stitch_threshold"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "mask",
              "session",
              "outlines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "stack",
            "label": "Segment a grayscale volume with 3D flows",
            "doc": "For an ordinary ZYX TIFF leave both axes unspecified. The three-layer CPU case produced a 3 by 48 by 48 label array. Its TIFF header marks the three samples as RGB in one image directory, so a viewer can display it as a single color image. Check tifffile's shaped array and original spacing for voxel counts. Giving only z_axis 0 failed before producing that volume.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "image_path"
              },
              {
                "input": "do_3d"
              },
              {
                "input": "save_tif"
              },
              {
                "input": "anisotropy"
              },
              {
                "input": "flow3d_smooth"
              },
              {
                "input": "no_npy"
              },
              {
                "input": "savedir"
              },
              {
                "input": "channel_axis"
              },
              {
                "input": "z_axis"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "train"
              },
              {
                "input": "dir"
              }
            ],
            "common": [
              {
                "input": "image_path"
              },
              {
                "input": "do_3d"
              },
              {
                "input": "save_tif"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For an ordinary ZYX TIFF leave both axes unspecified. The three-layer CPU case produced a 3 by 48 by 48 label array. Its TIFF header marks the three samples as RGB in one image directory, so a viewer can display it as a single color image. Check tifffile's shaped array and original spacing for voxel counts. Giving only z_axis 0 failed before producing that volume.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "volume.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "do_3d"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "spacing",
                "doc": "Use Z spacing twice the lateral spacing and set the ZYX flow-smoothing widths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "volume.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "do_3d"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "anisotropy"
                    },
                    "value": 2.0
                  },
                  {
                    "ref": {
                      "input": "flow3d_smooth"
                    },
                    "value": [
                      2.0,
                      1.0,
                      1.0
                    ]
                  }
                ]
              },
              {
                "key": "isotropic",
                "doc": "Apply one sigma across all three axes and suppress the adjacent session.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "volume.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "do_3d"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "flow3d_smooth"
                    },
                    "value": [
                      1.0
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_npy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "savedir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "explicit-czyx",
                "doc": "For a 4D input in CZYX order, supply channel axis zero and Z axis one to read the original layout directly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "czyx.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "do_3d"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "channel_axis"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "z_axis"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stack",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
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
                              "input": "train"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "train"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image_path"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "do_3d"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_tif"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "mask",
              "session",
              "outlines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "stitch",
            "label": "Segment planes and stitch neighboring labels",
            "doc": "Supply a stack and a positive overlap threshold. Cellpose segments each plane, joins masks according to their overlap, then applies the final size filter. Export the volume as TIFF and inspect adjacent planes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "image_path"
              },
              {
                "input": "stitch_threshold"
              },
              {
                "input": "save_tif"
              },
              {
                "input": "min_size"
              },
              {
                "input": "no_npy"
              },
              {
                "input": "savedir"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "train"
              },
              {
                "input": "dir"
              },
              {
                "input": "do_3d"
              }
            ],
            "common": [
              {
                "input": "image_path"
              },
              {
                "input": "stitch_threshold"
              },
              {
                "input": "save_tif"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a stack and a positive overlap threshold. Cellpose segments each plane, joins masks according to their overlap, then applies the final size filter. Export the volume as TIFF and inspect adjacent planes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "volume.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "stitch_threshold"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "larger-masks",
                "doc": "Require a minimum volume after joining and save into the job directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "volume.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "stitch_threshold"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "min_size"
                    },
                    "value": 40
                  },
                  {
                    "ref": {
                      "input": "no_npy"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "savedir"
                    },
                    "value": "."
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stitch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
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
                              "input": "train"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "train"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image_path"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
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
                              "input": "do_3d"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "do_3d"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stitch_threshold"
                      }
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "stitch_threshold"
                      },
                      "value": 0
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_tif"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "mask",
              "session",
              "outlines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "planar-exports",
            "label": "Export labels, outlines and raw flows for inspection",
            "doc": "For nonempty 2D labels the PNG contains integer IDs. Enable mask export with the outline switch. Read the raw dP and cellprob TIFFs for values and the text file for coordinates. ROI ZIPs and sessions stay beside the input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "image_path"
              },
              {
                "input": "save_png"
              },
              {
                "input": "save_outlines"
              },
              {
                "input": "savedir"
              },
              {
                "input": "in_folders"
              },
              {
                "input": "save_flows"
              },
              {
                "input": "save_txt"
              },
              {
                "input": "save_rois"
              },
              {
                "input": "save_mpl"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "train"
              },
              {
                "input": "dir"
              },
              {
                "input": "do_3d"
              },
              {
                "input": "stitch_threshold"
              }
            ],
            "common": [
              {
                "input": "image_path"
              },
              {
                "input": "save_png"
              },
              {
                "input": "save_outlines"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For nonempty 2D labels the PNG contains integer IDs. Enable mask export with the outline switch. Read the raw dP and cellprob TIFFs for values and the text file for coordinates. ROI ZIPs and sessions stay beside the input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "save_png"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_outlines"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "grouped",
                "doc": "Group the output by type. The known two-object fixture had 81 and 72 labeled pixels and two ImageJ ROI members.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "save_png"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_outlines"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "savedir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "in_folders"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_flows"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_txt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_rois"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "figure-request",
                "doc": "The fixed ARM64 image writes the mask but skips the optional overview because Matplotlib is unavailable.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "save_png"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_outlines"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_mpl"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-planar-exports",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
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
                              "input": "train"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "train"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image_path"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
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
                              "input": "do_3d"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "do_3d"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stitch_threshold"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_png"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_outlines"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "mask",
              "session",
              "outlines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "roi",
            "label": "Export ImageJ ROIs from a planar image",
            "doc": "Write the nonempty outline archive beside a writable input. When only ROI export is required suppress the separate session. The file is stem_rois.zip. Empty masks produce no archive.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "image_path"
              },
              {
                "input": "save_rois"
              },
              {
                "input": "no_npy"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "train"
              },
              {
                "input": "dir"
              },
              {
                "input": "do_3d"
              },
              {
                "input": "stitch_threshold"
              }
            ],
            "common": [
              {
                "input": "image_path"
              },
              {
                "input": "save_rois"
              },
              {
                "input": "no_npy"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the nonempty outline archive beside a writable input. When only ROI export is required suppress the separate session. The file is stem_rois.zip. Empty masks produce no archive.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "save_rois"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_npy"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-roi",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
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
                              "input": "train"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "train"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image_path"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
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
                              "input": "do_3d"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "do_3d"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stitch_threshold"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "save_rois"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "no_npy"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "outlines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "training-directory",
            "label": "Fine-tune a model from paired training images and labels",
            "doc": "Prepare a writable training directory such as tile.tif plus tile_masks.tif and compatible starting weights. Keep enough labeled objects per image for the minimum filter. Read the model under training/models and check the native log for the learning schedule.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dir"
              },
              {
                "input": "train"
              },
              {
                "input": "model_file"
              },
              {
                "input": "n_epochs"
              },
              {
                "input": "nimg_per_epoch"
              },
              {
                "input": "train_batch_size"
              },
              {
                "input": "min_train_masks"
              },
              {
                "input": "model_name_out"
              },
              {
                "input": "verbose"
              },
              {
                "input": "test_dir"
              },
              {
                "input": "nimg_test_per_epoch"
              },
              {
                "input": "learning_rate"
              },
              {
                "input": "weight_decay"
              },
              {
                "input": "mask_filter"
              },
              {
                "input": "save_each"
              },
              {
                "input": "save_every"
              },
              {
                "input": "img_filter"
              },
              {
                "input": "look_one_level_down"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "image_path"
              },
              {
                "input": "file_list"
              }
            ],
            "common": [
              {
                "input": "dir"
              },
              {
                "input": "train"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a writable training directory such as tile.tif plus tile_masks.tif and compatible starting weights. Keep enough labeled objects per image for the minimum filter. Read the model under training/models and check the native log for the learning schedule.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "fixture",
                "doc": "One epoch with the local CPU checkpoint and two labeled regions exercises checkpoint creation. The warmup rate is zero at epoch zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local-vitb"
                    }
                  },
                  {
                    "ref": {
                      "input": "n_epochs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "nimg_per_epoch"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "train_batch_size"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_train_masks"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "model_name_out"
                    },
                    "value": "round1"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "validation",
                "doc": "Provide held-out labeled images and set the number sampled for each training and test evaluation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "test_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "validation"
                    }
                  },
                  {
                    "ref": {
                      "input": "nimg_per_epoch"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "nimg_test_per_epoch"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "learning_rate"
                    },
                    "value": 2e-05
                  },
                  {
                    "ref": {
                      "input": "weight_decay"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "n_epochs"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "train_batch_size"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "gui-annotations",
                "doc": "Read the masks in matching GUI session dictionaries.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mask_filter"
                    },
                    "value": "_seg.npy"
                  },
                  {
                    "ref": {
                      "input": "model_name_out"
                    },
                    "value": "curated"
                  }
                ]
              },
              {
                "key": "checkpoints",
                "doc": "Retain eligible intermediate checkpoints and the final model under training/models.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_each"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_every"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "n_epochs"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "model_name_out"
                    },
                    "value": "series"
                  }
                ]
              },
              {
                "key": "image-suffix",
                "doc": "Use sample_img.tif images and matching sample_masks.tif labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "img_filter"
                    },
                    "value": "_img"
                  },
                  {
                    "ref": {
                      "input": "mask_filter"
                    },
                    "value": "_masks"
                  },
                  {
                    "ref": {
                      "input": "look_one_level_down"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-training-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "train"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "file_list"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "weights"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "training-list",
            "label": "Inspect the list-based training failure",
            "doc": "The parser accepts a trusted dictionary and the file-based trainer expects matching stem_flows.tif sidecars. Even with valid cached flows and accessible paths, the first minibatch raises TypeError about an unexpected channel_axis. This example documents the released behavior. Use the paired training directory scenario to generate a model.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dir"
              },
              {
                "input": "train"
              },
              {
                "input": "file_list"
              },
              {
                "input": "model_file"
              },
              {
                "input": "model_name_out"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "image_path"
              }
            ],
            "common": [
              {
                "input": "dir"
              },
              {
                "input": "train"
              },
              {
                "input": "file_list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The parser accepts a trusted dictionary and the file-based trainer expects matching stem_flows.tif sidecars. Even with valid cached flows and accessible paths, the first minibatch raises TypeError about an unexpected channel_axis. This example documents the released behavior. Use the paired training directory scenario to generate a model.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "file_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "training_files.npy"
                    }
                  }
                ]
              },
              {
                "key": "with-probabilities",
                "doc": "Select a complete file list and local starting weights. A model name does not resolve the minibatch error.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "file_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "files_with_probs.npy"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local-vitb"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_name_out"
                    },
                    "value": "listed"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-training-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "train"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image_path"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "file_list"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "legacy-options",
            "label": "Read older command lines that still parse",
            "doc": "These compatibility switches appear in the fixed parser. The legacy channel, inversion, restoration, backbone and interpolation controls do not select those computations. Examine the ordinary inference outputs and any verbose deprecation messages.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "image_path"
              },
              {
                "input": "chan"
              },
              {
                "input": "chan2"
              },
              {
                "input": "invert"
              },
              {
                "input": "all_channels"
              },
              {
                "input": "no_interp"
              },
              {
                "input": "save_tif"
              },
              {
                "input": "pretrained_model_ortho"
              },
              {
                "input": "restore_type"
              },
              {
                "input": "chan2_restore"
              },
              {
                "input": "transformer"
              },
              {
                "input": "diam_mean"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "train"
              },
              {
                "input": "dir"
              },
              {
                "input": "do_3d"
              },
              {
                "input": "stitch_threshold"
              }
            ],
            "common": [
              {
                "input": "image_path"
              },
              {
                "input": "chan"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "These compatibility switches appear in the fixed parser. The legacy channel, inversion, restoration, backbone and interpolation controls do not select those computations. Examine the ordinary inference outputs and any verbose deprecation messages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "chan"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "older-evaluation",
                "doc": "Recognize archived channel and normalization-related wording. Current input is evaluated using the release's active normalization and channel handling.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "chan"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "chan2"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "invert"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "all_channels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_interp"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "older-backbone",
                "doc": "Recognize old restoration and backbone switches without expecting a restored image or a backbone change.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image_path"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "chan"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "pretrained_model_ortho"
                    },
                    "value": "previous_model"
                  },
                  {
                    "ref": {
                      "input": "restore_type"
                    },
                    "value": "denoise"
                  },
                  {
                    "ref": {
                      "input": "chan2_restore"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "transformer"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "diam_mean"
                    },
                    "value": 30.0
                  },
                  {
                    "ref": {
                      "input": "save_tif"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-legacy-options",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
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
                              "input": "train"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "train"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image_path"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "dir"
                        }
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
                              "input": "do_3d"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "do_3d"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stitch_threshold"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "chan"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "mask",
              "session",
              "outlines"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "legacy-training",
            "label": "Interpret legacy size-model and optimizer options",
            "doc": "The tagged training path uses AdamW. train_size and the historical mean diameter do not train an additional size model. Supply real paired annotations as for ordinary fine-tuning.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dir"
              },
              {
                "input": "train"
              },
              {
                "input": "sgd"
              },
              {
                "input": "train_size"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "image_path"
              }
            ],
            "common": [
              {
                "input": "dir"
              },
              {
                "input": "train"
              },
              {
                "input": "sgd"
              },
              {
                "input": "train_size"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The tagged training path uses AdamW. train_size and the historical mean diameter do not train an additional size model. Supply real paired annotations as for ordinary fine-tuning.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "training"
                    }
                  },
                  {
                    "ref": {
                      "input": "train"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sgd"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "train_size"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-legacy-training",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
                              },
                              "value": false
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "train"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image_path"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sgd"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "train_size"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "weights"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help/version and optional progress or training summaries appear here. Open label images, sessions or checkpoints for the data products.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect parser errors, tracebacks, progress meters and dependency warnings. An output created before a later failure can still exist. Read both exit status and the relevant file.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "mask",
            "label": "Labeled masks and counts",
            "doc": "Read the integer mask at stem_cp_masks.tif or .png (or under masks/ with grouping). Zero is background. Count distinct positive label IDs. Count pixels per ID and apply the original XY pixel area, or XYZ voxel volume, for physical sizes. In the known 32 by 32 label fixture IDs 1 and 2 occupy 81 and 72 pixels. An all-zero TIFF is a valid prediction. Empty masks suppress PNG. A maximum label of at least 65536 makes the PNG route select TIFF.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "session",
            "label": "Reloadable image session",
            "doc": "By default stem_seg.npy is placed beside the input. Its masks array is the labeled image. filename records the input path and ismanual marks automatic labels false. The CLI writer stores NaN in diameter. Measure sizes using the original image calibration and labels. --savedir does not relocate this file. With --no_npy it is skipped.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "outlines",
            "label": "Outlines, raw flows and ROIs",
            "doc": "Planar text is stem_cp_outlines.txt. Optional outline PNG, raw dP/cellprob TIFFs and the color-flow TIFF use the mask suffix. With --in_folders these go into outlines, txt_outlines and flows. ROI ZIP files remain adjacent to the input. The controlled two-object ZIP contained 1.roi and 2.roi. --save_outlines needs an active export route. The fixed ARM64 image silently skips the optional Matplotlib overview, including with --save_png.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "weights",
            "label": "Trained model and intermediate files",
            "doc": "Read --dir/models/<model_name_out> or the native timestamped cellpose_<timestamp> file. With --save_each eligible nonzero, non-final intervals add _epoch_NNNN. Training can create adjacent stem_flows.tif. Inspect the verbose epoch number, train_loss, test_loss and LR. With no validation set a logged 0.0000 test loss supplied no validation measurement. The single-epoch artificial run had LR 0 and wrote a checkpoint.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "model-list",
            "label": "Registered model",
            "doc": "Find the copied basename and gui_models.txt in the existing writable model cache. Cache selection uses CELLPOSE_LOCAL_MODELS_PATH or ~/.cellpose/models. Registering a filename adds at most one line. The operation copies bytes without checking scientific model quality.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          },
          {
            "key": "desktop",
            "label": "Native desktop session",
            "doc": "A no-image launch waits on the native Qt desktop. Save annotations from the window into a writable directory. No fixed output file is created by simply opening the window.",
            "kind": "side-effect",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/native-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/__main__.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/io.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/models.py",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/wheel/cellpose/train.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The 68 parser actions are covered with their tagged spelling and compatibility behavior. Model name and model File share one native flag. Filesystem existence, post-load dimensions, relative path visibility, model contents, percentile ordering and available memory require inspection of actual inputs."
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
      "id": "#cellpose-gui",
      "class": "CommandLineTool",
      "label": "Open the Cellpose Qt GUI in a browser",
      "doc": "Start an interactive 2D or 3D Qt session with no initial image, a generated demo or one readable image. For a local browser map a host loopback port to the selected container HTTP port using the backend configuration. A host-port field alone prints a URL. Wait for the ready message. Keep the terminal open and use Ctrl-C there to stop the session. Viewing and manual export need no downloaded model. Model inference needs weights.",
      "baseCommand": [
        "taf-cellpose",
        "cellpose-gui"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "GUI launcher help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: List the managed launcher switches and startup forms.\nValue: A switch without a value.\nIf omitted: Process the GUI startup arguments.\nConditions: Help exits before creating any session.\nExample: cellpose-gui --help",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "demo",
          "label": "Generated demo image",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--demo"
          },
          "doc": "Purpose: Open a small generated image for viewing and annotation.\nValue: A switch without a value.\nIf omitted: Start empty or open the supplied image.\nConditions: Select either a demo or one startup image. Pair with --zstack for the generated 3D volume. Displaying it requires no model weights.\nExample: cellpose-gui --demo",
          "taffish:cli": {
            "origin": "local",
            "long": "--demo"
          }
        },
        {
          "id": "zstack",
          "label": "3D Qt session",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--zstack"
          },
          "doc": "Purpose: Launch the Cellpose 3D window.\nValue: A lowercase launcher switch without a value.\nIf omitted: The launcher opens the 2D window.\nConditions: Use a suitable stack, the generated volume or an empty 3D window. The native desktop entry uses a differently cased --Zstack.\nExample: cellpose-gui --zstack --demo",
          "taffish:cli": {
            "origin": "local",
            "long": "--zstack"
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
            "position": 4,
            "prefix": "--port"
          },
          "doc": "Purpose: Set the noVNC listening port inside the container.\nValue: An integer from 1 through 65535.\nIf omitted: The internal HTTP port is 5801.\nConditions: The runtime port mapping must target this internal port. The helper probes its local landing page before signaling readiness.\nExample: --port 5802",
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
            "position": 5,
            "prefix": "--vnc-port"
          },
          "doc": "Purpose: Select the local VNC service port used by the browser bridge.\nValue: An integer from 1 through 65535.\nIf omitted: The native internal port is 5901.\nConditions: Use a free port distinct from the HTTP listener. The X/VNC service listens on the container loopback.\nExample: --vnc-port 5902",
          "taffish:cli": {
            "origin": "local",
            "long": "--vnc-port"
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
            "position": 6,
            "prefix": "--display",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the display number for Xvfb and the Qt application.\nValue: A colon followed by a positive decimal display number.\nIf omitted: The launcher uses :1.\nConditions: The requested display must be free. The helper rejects :0.\nExample: --display :2",
          "taffish:cli": {
            "origin": "local",
            "long": "--display"
          }
        },
        {
          "id": "geometry",
          "label": "Virtual desktop size",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--geometry",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the pixel dimensions of the virtual X display.\nValue: Two positive integers as WxH with a lowercase x.\nIf omitted: The default screen size is 1440x1000.\nConditions: Specify both dimensions with no spaces. A zero dimension is rejected before starting the GUI.\nExample: --geometry 1280x800",
          "taffish:cli": {
            "origin": "local",
            "long": "--geometry"
          }
        },
        {
          "id": "bind_address",
          "label": "Bridge listening address",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--bind-address",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the interface on which noVNC accepts connections inside the runtime.\nValue: An address string understood by the listener.\nIf omitted: The container binds to 0.0.0.0.\nConditions: The readiness check connects to 127.0.0.1 in the container. A container loopback-only bind serves an entirely internal session. For a published local session configure host loopback on the backend mapping.\nExample: --bind-address 127.0.0.1",
          "taffish:cli": {
            "origin": "local",
            "long": "--bind-address"
          }
        },
        {
          "id": "url_host",
          "label": "Host in the displayed URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--url-host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the address shown to the person opening the browser.\nValue: A host name or IP address string.\nIf omitted: The displayed host is 127.0.0.1.\nConditions: This field only affects the URL text. It sets neither the listener nor a port mapping.\nExample: --url-host localhost",
          "taffish:cli": {
            "origin": "local",
            "long": "--url-host"
          }
        },
        {
          "id": "host_port",
          "label": "Port in the displayed URL",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--host-port"
          },
          "doc": "Purpose: Print the mapped host port in the browser URL.\nValue: An integer from 1 through 65535.\nIf omitted: The printed port follows --port.\nConditions: This option does not publish a port. Supply the corresponding local host-to-container mapping through the runtime.\nExample: --host-port 8765",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
          }
        },
        {
          "id": "password",
          "label": "Session password",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--password",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Enable VNC password authentication for the session.\nValue: A nonempty string passed to the tagged launcher.\nIf omitted: The native default is password-free.\nConditions: The option is a command argument and can appear in job files and logs. Use a locally supplied session value. Keep stored shared examples fictitious. VNC password authentication does not provide TLS.\nExample: --password example-only",
          "taffish:cli": {
            "origin": "local",
            "long": "--password"
          }
        },
        {
          "id": "no_password",
          "label": "Password-free session",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--no-password"
          },
          "doc": "Purpose: Explicitly request a session without VNC password authentication.\nValue: A switch without a value.\nIf omitted: The default is already password-free.\nConditions: With both authentication switches the last occurrence in the native argv determines the result. Use one in a form. Limit a local port mapping to host loopback.\nExample: --no-password",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-password"
          }
        },
        {
          "id": "startup_timeout",
          "label": "Readiness timeout",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--startup-timeout"
          },
          "doc": "Purpose: Set the number of one-second polling intervals allowed during startup.\nValue: A positive integer number of seconds.\nIf omitted: The helper uses 90 seconds.\nConditions: The helper waits for X and then for both an accessible noVNC page and a visible titled window. A timeout exits with diagnostics. Each wait loop applies the limit separately.\nExample: --startup-timeout 120",
          "taffish:cli": {
            "origin": "local",
            "long": "--startup-timeout"
          }
        },
        {
          "id": "image",
          "label": "Startup image",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 14,
            "valueFrom": "$(tf_word_v1(self.path))",
            "prefix": "--"
          },
          "doc": "Purpose: Open one image when Qt starts.\nValue: A single readable image File passed after the end-of-options marker.\nIf omitted: Start with an empty canvas, or generate a demo if requested.\nConditions: The file must exist and the demo flag must be off. For 3D data select --zstack. Persistent exports require a writable location visible in the GUI.\nExample: cellpose-gui --zstack -- volume.tif"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Startup prints the browser URL, internal log location and later the readiness message. The command continues while the GUI and bridge are running.",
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
          "doc": "Startup prints the browser URL, internal log location and later the readiness message. The command continues while the GUI and bridge are running."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Invalid arguments return status 2. Readiness or child process errors name the affected service. Ctrl-C produces the packaged interrupt exit of 130."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The GUI is interactive. User-selected paths and service-internal logs are not generally returned as CWL files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The actual helper printed its native help and rejected invalid ports, geometry and startup image combinations."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "An isolated 2D browser bridge reached its HTTP and visible-window checks."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui2d/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The 3D demo reached the packaged readiness checks."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui3d/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Interrupt exit and cleanup were asserted by the tagged smoke."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-interrupt/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "A virtual Qt session exported a geometry fixture, a session and a mask PNG."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-export/stdout"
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
                "input": "demo"
              },
              {
                "input": "zstack"
              },
              {
                "input": "port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "host_port"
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
                "input": "image"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "demo-or-image",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "demo"
                    },
                    "value": true
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "image"
                    }
                  }
                ]
              }
            },
            "doc": "The managed launcher rejects a demo combined with a startup image.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": false
                }
              ]
            }
          },
          {
            "key": "port-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "port"
              },
              "value": 1
            },
            "doc": "The launcher accepts port numbers from 1 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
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
            "key": "port-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "port"
              },
              "value": 65535
            },
            "doc": "The launcher accepts port numbers from 1 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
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
            "key": "vnc-port-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "vnc_port"
              },
              "value": 1
            },
            "doc": "The launcher accepts port numbers from 1 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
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
            "key": "vnc-port-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "vnc_port"
              },
              "value": 65535
            },
            "doc": "The launcher accepts port numbers from 1 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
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
            "key": "host-port-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "host_port"
              },
              "value": 1
            },
            "doc": "The launcher accepts port numbers from 1 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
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
            "key": "host-port-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "host_port"
              },
              "value": 65535
            },
            "doc": "The launcher accepts port numbers from 1 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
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
            "key": "startup-timeout-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "startup_timeout"
              },
              "value": 1
            },
            "doc": "Supply a positive timeout.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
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
            "label": "Read the managed GUI usage",
            "doc": "Print the tagged helper options without starting a GUI.",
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
                "doc": "Print the tagged helper options without starting a GUI.",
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
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          },
          {
            "key": "empty-2d",
            "label": "Open an empty 2D window",
            "doc": "Open an empty 2D window, then load a file or create annotations interactively.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "url_host"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "no_password"
              },
              {
                "input": "help"
              },
              {
                "input": "demo"
              },
              {
                "input": "zstack"
              },
              {
                "input": "image"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open an empty 2D window, then load a file or create annotations interactively.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "display-settings",
                "doc": "Use a free virtual display and explicit screen size.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "display"
                    },
                    "value": ":2"
                  },
                  {
                    "ref": {
                      "input": "geometry"
                    },
                    "value": "1280x800"
                  },
                  {
                    "ref": {
                      "input": "startup_timeout"
                    },
                    "value": 120
                  }
                ]
              },
              {
                "key": "port-map",
                "doc": "With a separately configured host loopback mapping from 8765 to 5801, print the matching browser URL.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 5801
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 8765
                  },
                  {
                    "ref": {
                      "input": "url_host"
                    },
                    "value": "localhost"
                  },
                  {
                    "ref": {
                      "input": "vnc_port"
                    },
                    "value": 5902
                  }
                ]
              },
              {
                "key": "internal",
                "doc": "Use loopback inside the runtime for an internal probe. This example requests no externally reachable session.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "no_password"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-empty-2d",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "demo"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "demo"
                          },
                          "value": false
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
                              "input": "zstack"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "zstack"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "window"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          },
          {
            "key": "empty-3d",
            "label": "Open an empty 3D window",
            "doc": "Open the three-dimensional Qt interface with no startup data and load a stack from the session.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "zstack"
              },
              {
                "input": "help"
              },
              {
                "input": "demo"
              },
              {
                "input": "image"
              }
            ],
            "common": [
              {
                "input": "zstack"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open the three-dimensional Qt interface with no startup data and load a stack from the session.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "zstack"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-empty-3d",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "demo"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "demo"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "zstack"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "window"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          },
          {
            "key": "demo-2d",
            "label": "Open the generated planar demo",
            "doc": "Use the generated image for an interactive view or manual export. It opens without pretrained weights.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "demo"
              },
              {
                "input": "password"
              },
              {
                "input": "help"
              },
              {
                "input": "zstack"
              },
              {
                "input": "image"
              }
            ],
            "common": [
              {
                "input": "demo"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the generated image for an interactive view or manual export. It opens without pretrained weights.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "demo"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "auth-example",
                "doc": "A fictitious command example showing the session authentication argument. Supply actual session values outside shared job records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "demo"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "password"
                    },
                    "value": "example-only"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-demo-2d",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "demo"
                      },
                      "value": true
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "zstack"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "zstack"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "window"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          },
          {
            "key": "demo-3d",
            "label": "Open the generated 3D demo",
            "doc": "The launcher creates a small volume and opens the official 3D window. Wait for readiness before connecting.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "demo"
              },
              {
                "input": "zstack"
              },
              {
                "input": "help"
              },
              {
                "input": "image"
              }
            ],
            "common": [
              {
                "input": "demo"
              },
              {
                "input": "zstack"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The launcher creates a small volume and opens the official 3D window. Wait for readiness before connecting.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "demo"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "zstack"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-demo-3d",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "demo"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "zstack"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "image"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "window"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          },
          {
            "key": "image-2d",
            "label": "Open a supplied planar image",
            "doc": "Give one readable image after the end-of-options marker. A writable destination is needed when saving manual edits.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "image"
              },
              {
                "input": "help"
              },
              {
                "input": "demo"
              },
              {
                "input": "zstack"
              }
            ],
            "common": [
              {
                "input": "image"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one readable image after the end-of-options marker. A writable destination is needed when saving manual edits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image"
                    },
                    "value": {
                      "class": "File",
                      "location": "shape.tif"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-image-2d",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "demo"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "demo"
                          },
                          "value": false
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
                              "input": "zstack"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "zstack"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "window"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          },
          {
            "key": "image-3d",
            "label": "Open a supplied image stack",
            "doc": "Open the supplied stack in the official 3D window. Inspect the planes and save selected results to a persistent writable directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "image"
              },
              {
                "input": "zstack"
              },
              {
                "input": "help"
              },
              {
                "input": "demo"
              }
            ],
            "common": [
              {
                "input": "image"
              },
              {
                "input": "zstack"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open the supplied stack in the official 3D window. Inspect the planes and save selected results to a persistent writable directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "image"
                    },
                    "value": {
                      "class": "File",
                      "location": "volume.tif"
                    }
                  },
                  {
                    "ref": {
                      "input": "zstack"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-image-3d",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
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
                              "input": "demo"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "demo"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "zstack"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "image"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
                  "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "window"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Startup prints the browser URL, internal log location and later the readiness message. The command continues while the GUI and bridge are running.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Invalid arguments return status 2. Readiness or child process errors name the affected service. Ctrl-C produces the packaged interrupt exit of 130.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
            ]
          },
          {
            "key": "window",
            "label": "Browser session and saved edits",
            "doc": "Wait for the ready signal after mapping the host port. It means the built-in HTTP probe succeeded and a visible window had a title. Use the GUI save actions for a session or mask in a writable persistent location. The automated Qt export produced a screenshot, a _seg.npy file and a mask PNG. A browser launch by itself guarantees no saved edits.",
            "kind": "side-effect",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/native-01/gui-help/stdout",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose-gui",
              "../../../../../../logs/bio/tools/cellpose/4.2.1.1-r1/rev-1/source/package/docker/cellpose_gui.py"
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
