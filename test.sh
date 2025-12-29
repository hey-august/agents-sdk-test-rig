#!/bin/bash
# Automated test runner for Agents SDK examples
# Usage: ./test.sh <file.mdx|file.py>  - test single file
#        ./test.sh --all               - test all agents from list.txt

set -e
cd "$(dirname "$0")"
source venv/bin/activate

SCHEMA="swml-schema.json"

test_agent() {
    FILE="$1"
    TMPFILE="./_test_agent_$$.py"

    trap "rm -f '$TMPFILE'" EXIT

    # Extract Python from MDX or copy .py, stripping server start calls and if __name__ blocks
    case "$FILE" in
        *.mdx) awk '/^```python/{flag=1; next} /^```/{flag=0} flag' "$FILE" | grep -vE '\.(run|serve)\(|^if __name__' > "$TMPFILE" ;;
        *.py)  grep -vE '\.(run|serve)\(|^if __name__' "$FILE" > "$TMPFILE" ;;
    esac

    echo "=== Testing: $FILE ==="

    # 1. Dump SWML (validates JSON implicitly)
    echo "[1] Generating SWML..."
    SWML=$(swaig-test "$TMPFILE" --dump-swml --raw 2>/dev/null)

    # 2. Validate against schema
    echo "[2] Validating SWML schema..."
    echo "$SWML" | python validate_swml.py "$SCHEMA"

    # 3. Test each function (parse lines like "  func_name - description")
    echo "[3] Testing functions..."
    FUNCS=$(swaig-test "$TMPFILE" --list-tools 2>/dev/null | grep -E '^  \w+.* - ' | awk '{print $1}')
    for func in $FUNCS; do
        echo "    Executing: $func"
        swaig-test "$TMPFILE" --exec "$func" >/dev/null 2>&1 && echo "      OK" || echo "      FAILED (may need args)"
    done

    rm -f "$TMPFILE"
    trap - EXIT
    echo ""
}

test_all_agents() {
    while IFS= read -r line; do
        [[ "$line" =~ ^# ]] && continue
        [[ -z "$line" ]] && continue
        test_agent "$line"
    done < list.txt
}

# Parse arguments
case "$1" in
    --all)
        test_all_agents
        ;;
    "")
        echo "Usage: ./test.sh <file.mdx|file.py>  - test single file"
        echo "       ./test.sh --all               - test all agents"
        exit 1
        ;;
    *)
        test_agent "$1"
        ;;
esac
