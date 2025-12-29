# Agents SDK Test Harness

Automated validation for SignalWire Agents SDK examples.

## Quick Start

```bash
git clone <this-repo>
cd agents-sdk-test
./setup.sh                         # Creates venv, installs deps
cp /path/to/swml-schema.json .     # Copy SWML schema (see below)
cp list.txt.example list.txt
# Edit list.txt with paths to your agent files
./test.sh --all
```

### Schema

Copy `SWMLObject.json` from your docs repo:
```bash
cp /path/to/docs/specs/swml/tsp-output/@typespec/json-schema/SWMLObject.json swml-schema.json
```

## Usage

```bash
# Automated testing (validates JSON, schema, functions)
./test.sh --all                    # Test all agents in list.txt
./test.sh path/to/agent.mdx        # Test single MDX file
./test.sh path/to/agent.py         # Test single Python file

# Manual testing (starts server)
./run.sh path/to/agent.mdx         # Start agent server
./run.sh path/to/agent.py          # Run Python file directly
```

## What It Tests

1. **JSON validity** - SWML output is valid JSON
2. **Schema validation** - SWML conforms to SignalWire schema
3. **Function execution** - Each SWAIG function executes without error

## Files

```
setup.sh              # Install script (run once)
test.sh               # Automated test runner
run.sh                # Manual server runner
validate_swml.py      # Schema validation script
list.txt.example  # Sample list.txt
requirements.txt      # Python dependencies
```

## list.txt Format

```
# Paths to agent files (one per line)
# Supports .mdx and .py files
/path/to/docs/_AgentsSDK.mdx
./my-agent.py
```

## How It Works

```
MDX/PY → extract code → strip .run()/.serve() → temp file
                              ↓
                    swaig-test --dump-swml (JSON validation)
                              ↓
                    validate_swml.py (schema validation)
                              ↓
                    swaig-test --list-tools → discover functions
                              ↓
                    swaig-test --exec <func> → test each function
```
