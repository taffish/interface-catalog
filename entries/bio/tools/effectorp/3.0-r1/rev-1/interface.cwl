{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "partial",
  "taffish:entryBasis": "The tagged package supplies a host-side release identity query. This description covers that query only. The broader package-help display and the scientific program are outside entry coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/effectorp",
    "name": "effectorp",
    "version": "3.0-r1",
    "command": "taf-effectorp"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Identify the installed EffectorP package",
      "doc": "Choose this query to record the exact TAFFISH build in software provenance. The launcher also accepts -v. The full packaging version comes from the version line. The upstream source commit is recorded separately in tagged package metadata. The native program has no dedicated version query. Package identity and provenance. Model execution, predictions and candidate prioritization are outside this revision.",
      "baseCommand": [
        "taf-effectorp",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the third line, version: 3.0-r1, for the complete packaging revision. The first line names the launcher artifact and may also show an alias. The other lines identify the package, its TOOL kind and its packaging repository. Under CWL the exact five-line report is returned as capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Diagnostics from the version query",
          "type": "File",
          "doc": "The tagged launcher wrote no diagnostic on the tested version queries. Under CWL the returned capture.stderr is an empty file in those cases.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "The version branch reads no standard input. It takes no files, directories or other job values."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the third line, version: 3.0-r1, for the complete packaging revision. The first line names the launcher artifact and may also show an alias. The other lines identify the package, its TOOL kind and its packaging repository. Under CWL the exact five-line report is returned as capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The tagged launcher wrote no diagnostic on the tested version queries. Under CWL the returned capture.stderr is an empty file in those cases."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The --version invocation has fixed arguments, reads no input, writes the five-line report to stdout and returns zero. Both standard output and error are collected. This coverage applies to the package query alone."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Tagged wrapper, package source revision and attribution section."
          ],
          "evidence": "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/source-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Version response, equivalent short spelling, direct and alias display, empty stderr and absence of backend activity."
          ],
          "evidence": "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/host-01/result.json"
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
            "key": "identify",
            "label": "Record the packaging revision",
            "doc": "Use the installed public launcher to identify the package that produced a software environment record. It can report its identity even on a host without an image or container engine.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "The host-side version branch does not read stdin."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "installed",
                "doc": "Use the empty job object. The launcher prints effectorp, version 3.0-r1, TOOL and the release repository. Compare the version line with the intended complete installation record.",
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
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/host-01/long-version/stdout",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/source-01/package-metadata.json",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the third line, version: 3.0-r1, for the complete packaging revision. The first line names the launcher artifact and may also show an alias. The other lines identify the package, its TOOL kind and its packaging repository. Under CWL the exact five-line report is returned as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/host-01/long-version/stdout",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/source-01/package-metadata.json",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The tagged launcher wrote no diagnostic on the tested version queries. Under CWL the returned capture.stderr is an empty file in those cases.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/host-01/long-version/stdout",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/source-01/package-metadata.json",
              "../../../../../../logs/bio/tools/effectorp/3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "For this callable package query the wrapper consumes the fixed option only. There are no editable fields or results beyond its two streams."
        }
      },
      "stderr": "capture.stderr"
    }
  ]
}
