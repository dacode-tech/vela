#!/usr/bin/env bash
# Vela Stage2 Codegen Test Runner
# Tests velac2's code generation: compile .vl → .ll → .o → executable, run, check exit code.
# Uses // EXPECT: exit:N comments.
#
# Usage:
#   ./run_velac2_tests.sh                    # run all
#   ./run_velac2_tests.sh t301_basic.vl      # run one

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
STAGE2_DIR="$REPO_ROOT/bootstrap/stage2"
VELAC2="$STAGE2_DIR/velac2"
TEST_DIR="$SCRIPT_DIR/velac2"
BUILD_DIR="$SCRIPT_DIR/.build_velac2"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BOLD='\033[1m'
NC='\033[0m'

PASS_COUNT=0
FAIL_COUNT=0

if ! command -v llc >/dev/null 2>&1; then
    if [ -x /opt/homebrew/opt/llvm/bin/llc ]; then
        export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
    else
        echo "ERROR: llc not found." >&2; exit 1
    fi
fi

if [ ! -x "$VELAC2" ]; then
    echo "ERROR: velac2 not found at $VELAC2. Run build.sh first." >&2; exit 1
fi

mkdir -p "$BUILD_DIR"

run_test() {
    local test_file="$1"
    local test_name
    test_name="$(basename "$test_file" .vl)"

    # Extract expected exit code
    local expected_exit
    expected_exit=$(grep '// EXPECT: exit:' "$test_file" | head -1 | sed 's/.*exit://')
    if [ -z "$expected_exit" ]; then
        printf "${YELLOW}SKIP${NC} %-30s (no EXPECT)\n" "$test_name"
        return
    fi

    local ll_file="$BUILD_DIR/${test_name}.ll"
    local obj_file="$BUILD_DIR/${test_name}.o"
    local exe_file="$BUILD_DIR/${test_name}"

    # Step 1: velac2 → .ll
    if ! "$VELAC2" "$test_file" > "$ll_file" 2>/dev/null; then
        printf "${RED}FAIL${NC} %-30s (velac2 crashed)\n" "$test_name"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return
    fi

    # Step 2: .ll → .o
    if ! llc -filetype=obj "$ll_file" -o "$obj_file" 2>/dev/null; then
        printf "${RED}FAIL${NC} %-30s (llc failed)\n" "$test_name"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return
    fi

    # Step 3: .o → executable
    if ! clang "$obj_file" -o "$exe_file" 2>/dev/null; then
        printf "${RED}FAIL${NC} %-30s (link failed)\n" "$test_name"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return
    fi

    # Step 4: run and check exit code
    set +e
    "$exe_file" >/dev/null 2>&1
    local actual_exit=$?
    set -e

    if [ "$actual_exit" -eq "$expected_exit" ]; then
        printf "${GREEN}PASS${NC} %s\n" "$test_name"
        PASS_COUNT=$((PASS_COUNT + 1))
    else
        printf "${RED}FAIL${NC} %-30s (expected exit:%s, got exit:%s)\n" "$test_name" "$expected_exit" "$actual_exit"
        FAIL_COUNT=$((FAIL_COUNT + 1))
    fi
}

echo ""
echo "velac2 Codegen Tests"
echo "===================="

if [ $# -gt 0 ]; then
    for f in "$@"; do
        run_test "$TEST_DIR/$f"
    done
else
    for test_file in "$TEST_DIR"/t*.vl; do
        [ -f "$test_file" ] || continue
        run_test "$test_file"
    done
fi

echo ""
echo "Results"
echo "  Passed: $PASS_COUNT"
echo "  Failed: $FAIL_COUNT"
echo "  Total:  $((PASS_COUNT + FAIL_COUNT))"

[ "$FAIL_COUNT" -eq 0 ] || exit 1
