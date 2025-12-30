# Testing Workflow

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    AGENTS SDK TESTING WORKFLOW                              │
│                      (User Perspective)                                     │
└─────────────────────────────────────────────────────────────────────────────┘

     ┌──────────────────┐
     │  Agent Source    │
     │  (.mdx or .py)   │
     └────────┬─────────┘
              │
              ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│  $ ./test.sh agent.mdx                                                      │
│  $ ./test.sh --all          (tests all agents in list.txt)                  │
└─────────────────────────────────────────────────────────────────────────────┘
              │
              │    ┌────────────────────────────────────────────────────────┐
              │    │  AUTOMATED TESTS (via test.sh)                         │
              │    └────────────────────────────────────────────────────────┘
              │
              ▼
┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  TEST 1: VALID JSON                                                        ┃
┃  ═══════════════════                                                       ┃
┃                                                                            ┃
┃  $ swaig-test agent.py --dump-swml --raw                                   ┃
┃                     │                                                      ┃
┃                     ▼                                                      ┃
┃            ┌───────────────┐                                               ┃
┃            │ Parse Python  │──▶ Generate SWML ──▶ JSON Output              ┃
┃            │ Agent Code    │                                               ┃
┃            └───────────────┘                                               ┃
┃                                                                            ┃
┃  ✓ PASS: Valid JSON output    ✗ FAIL: JSON parse error                     ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
              │
              ▼
┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  TEST 2: VALID SWML SCHEMA                                                 ┃
┃  ═════════════════════════                                                 ┃
┃                                                                            ┃
┃  $ echo "$SWML" | python validate_swml.py swml-schema.json                 ┃
┃                     │                                                      ┃
┃                     ▼                                                      ┃
┃       ┌─────────────────────┐      ┌──────────────────┐                    ┃
┃       │   SWML JSON from    │──────│  swml-schema.json│                    ┃
┃       │   Test 1            │      │  (JSON Schema)   │                    ┃
┃       └─────────────────────┘      └──────────────────┘                    ┃
┃                     │                      │                               ┃
┃                     └──────────┬───────────┘                               ┃
┃                                ▼                                           ┃
┃                     ┌────────────────────┐                                 ┃
┃                     │ jsonschema.validate│                                 ┃
┃                     └────────────────────┘                                 ┃
┃                                                                            ┃
┃  ✓ PASS: "Schema valid"    ✗ FAIL: ValidationError (missing/invalid fields)┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
              │
              ▼
┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  TEST 3: SWAIG-TEST FUNCTION TESTS                                         ┃
┃  ═════════════════════════════════                                         ┃
┃                                                                            ┃
┃  $ swaig-test agent.py --list-tools    # List available functions          ┃
┃  $ swaig-test agent.py --exec <func>   # Execute each function             ┃
┃                     │                                                      ┃
┃                     ▼                                                      ┃
┃       ┌─────────────────────────────────────────────────┐                  ┃
┃       │  For each function (e.g. get_weather, lookup):  │                  ┃
┃       │                                                 │                  ┃
┃       │    func_name - description                      │                  ┃
┃       │         │                                       │                  ┃
┃       │         ▼                                       │                  ┃
┃       │    Execute with default/empty args              │                  ┃
┃       │         │                                       │                  ┃
┃       │         ▼                                       │                  ┃
┃       │    ✓ OK  or  ✗ FAILED (may need args)           │                  ┃
┃       └─────────────────────────────────────────────────┘                  ┃
┃                                                                            ┃
┃  Note: Some functions may fail without required arguments - this is        ┃
┃        expected and flagged as "(may need args)"                           ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛
              │
              │
              ▼
    ┌─────────────────────────────────────────────────────────────────────┐
    │                    AUTOMATED TESTS COMPLETE                         │
    │                                                                     │
    │  Output:                                                            │
    │  === Testing: agent.mdx ===                                         │
    │  [1] Generating SWML...                                             │
    │  [2] Validating SWML schema...                                      │
    │  Schema valid                                                       │
    │  [3] Testing functions...                                           │
    │      Executing: get_weather                                         │
    │        OK                                                           │
    │      Executing: lookup_user                                         │
    │        FAILED (may need args)                                       │
    └─────────────────────────────────────────────────────────────────────┘


═══════════════════════════════════════════════════════════════════════════════
                              SEPARATE WORKFLOW
═══════════════════════════════════════════════════════════════════════════════

┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃  TEST 4: MANUAL / REAL-WORLD TESTS                                         ┃
┃  ═════════════════════════════════                                         ┃
┃                                                                            ┃
┃  Not automated - requires human interaction with running agent             ┃
┃                                                                            ┃
┃     ┌──────────────┐                                                       ┃
┃     │  Start Agent │   $ python agent.py                                   ┃
┃     │  Server      │   (runs .run() or .serve())                           ┃
┃     └──────┬───────┘                                                       ┃
┃            │                                                               ┃
┃            ▼                                                               ┃
┃     ┌──────────────┐      ┌─────────────────────────────────────┐          ┃
┃     │   Agent      │◀────▶│  Real SignalWire / Phone Call       │          ┃
┃     │   Running    │      │  or HTTP API requests               │          ┃
┃     └──────────────┘      └─────────────────────────────────────┘          ┃
┃            │                                                               ┃
┃            ▼                                                               ┃
┃     ┌─────────────────────────────────────────────────┐                    ┃
┃     │  Human verification:                            │                    ┃
┃     │  • Does the agent respond correctly?            │                    ┃
┃     │  • Are API integrations working?                │                    ┃
┃     │  • Is the voice/TTS quality acceptable?         │                    ┃
┃     │  • Does conversation flow make sense?           │                    ┃
┃     └─────────────────────────────────────────────────┘                    ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛


┌─────────────────────────────────────────────────────────────────────────────┐
│  SUMMARY: WHAT EACH TEST CATCHES                                           │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Test 1 (JSON)      │ Syntax errors, malformed output, import failures     │
│  Test 2 (Schema)    │ Missing required fields, wrong types, invalid SWML   │
│  Test 3 (Functions) │ Runtime errors in function code, basic execution     │
│  Test 4 (Manual)    │ Logic errors, UX issues, integration problems        │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```
