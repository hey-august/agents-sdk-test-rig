#!/bin/bash
# Run a SignalWire agent from either .mdx or .py file
# Usage: ./run.sh <path>

set -e
cd "$(dirname "$0")"
source venv/bin/activate

# Set empty basic auth for local development
export SWML_BASIC_AUTH_USER=""
export SWML_BASIC_AUTH_PASSWORD=""

# Explain usage if run without arguments
if [ -z "$1" ]; then
    echo "Usage: ./run.sh <path/to/file.mdx|file.py>"
    echo "See list.txt for available examples"
    exit 1
fi

FILE="$1"

# Handle invalid file path
if [ ! -f "$FILE" ]; then
    echo "Error: $FILE not found"
    exit 1
fi

# Handle .mdx, .py, and other extensions
case "$FILE" in
    *.mdx)
        echo "=== Extracting and running from MDX: $FILE ==="
        awk '/^```python/{flag=1; next} /^```/{flag=0} flag' "$FILE" | python
        ;;
    *.py)
        echo "=== Running: $FILE ==="
        python "$FILE"
        ;;
    *)
        echo "Error: Must be .mdx or .py file"
        exit 1
        ;;
esac
