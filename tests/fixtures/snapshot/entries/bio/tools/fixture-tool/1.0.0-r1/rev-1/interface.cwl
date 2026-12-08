{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "repository": "https://github.com/fixture-lab/fixture-tool",
    "name": "fixture-tool",
    "version": "1.0.0-r1",
    "command": "taf-fixture-tool"
  },
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:entryCoverage": "partial",
  "taffish:baseLanguage": "en",
  "class": "CommandLineTool",
  "id": "#main",
  "doc": "Fictional lookup used only to test descriptor storage.",
  "baseCommand": [
    "taf-fixture-tool"
  ],
  "inputs": [],
  "outputs": [],
  "taffish:coverage": {
    "inputs": "unknown",
    "outputs": "unreported"
  },
  "taffish:verification": [],
  "taffish:form": {
    "entry": {
      "kind": "callable",
      "targets": []
    },
    "coverage": {
      "rules": "unknown",
      "scenarios": "partial",
      "results": "unknown",
      "bindings": "unknown",
      "basis": "This fictional entry describes only the zero-input lookup used in catalog tests."
    },
    "aliases": [],
    "groups": [],
    "rules": [],
    "results": [],
    "scenarios": [
      {
        "key": "lookup",
        "level": "basic",
        "kind": "query",
        "label": "Look up a fixture",
        "doc": "The fixture models descriptor adoption only. It declares no result files.",
        "context": {
          "stdin": "unused",
          "doc": "The lookup takes no input."
        },
        "inputs": [],
        "common": [],
        "rules": [],
        "suggestions": [],
        "evidence": [
          "Synthetic test fixture."
        ],
        "results": [],
        "examples": [
          {
            "key": "empty",
            "doc": "Use the empty assignment.",
            "values": [],
            "completeness": "complete",
            "context": {
              "stdin": {
                "provided": false
              }
            }
          }
        ]
      }
    ]
  }
}
