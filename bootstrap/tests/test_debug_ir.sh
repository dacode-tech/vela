#!/bin/bash
# test_debug_ir.sh — Verify debug metadata in velac2 IR output
# Usage: test_debug_ir.sh <velac2_path> <source_file>
set -euo pipefail

VELAC2="$1"
SRC="$2"

# Generate IR
IR=$("$VELAC2" "$SRC" 2>/dev/null)

# Extract EXPECT-IR patterns from source
PATTERNS=$(grep '// EXPECT-IR:' "$SRC" | sed 's|.*// EXPECT-IR: ||')

FAIL=0
while IFS= read -r pattern; do
    if ! echo "$IR" | grep -qF "$pattern"; then
        echo "FAIL: expected pattern not found in IR: $pattern"
        FAIL=1
    fi
done <<< "$PATTERNS"

if [ "$FAIL" -eq 0 ]; then
    echo "PASS: all debug IR patterns found"
else
    echo "--- IR output ---"
    echo "$IR" | grep -E '!dbg|DISubprogram|DICompileUnit|DIFile|DILocation' || true
    exit 1
fi
