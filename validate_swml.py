#!/usr/bin/env python3
"""Validate SWML JSON against schema."""
import sys
import json
from jsonschema import validate, ValidationError

def main():
    if len(sys.argv) != 2:
        print("Usage: validate_swml.py <schema_path>", file=sys.stderr)
        sys.exit(1)

    schema_path = sys.argv[1]

    with open(schema_path) as f:
        schema = json.load(f)

    swml = json.load(sys.stdin)
    validate(swml, schema)
    print("Schema valid")

if __name__ == "__main__":
    main()
