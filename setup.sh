#!/bin/bash
# Setup script for agents-sdk-test
# Creates venv and installs dependencies

set -e
cd "$(dirname "$0")"

echo "Creating virtual environment..."
python3 -m venv venv

echo "Installing dependencies..."
source venv/bin/activate
pip install --quiet signalwire-agents jsonschema

echo ""
echo "Setup complete."
echo ""
echo "Usage:"
echo "  ./test.sh --all              # Test all agents in list.txt"
echo "  ./test.sh path/to/agent.mdx  # Test single agent"
echo "  ./run.sh path/to/agent.mdx   # Start server for manual testing"
