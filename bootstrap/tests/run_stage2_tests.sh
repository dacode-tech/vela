#!/usr/bin/env bash
# ============================================================
# DEPRECATED: Use Bazel instead.
#
#   bazel test //bootstrap/tests:stage2_all    # all stage2 tests
#   bazel test //bootstrap/tests:t201_version  # single test
#
# This script is retained as a reference for the stage2 test pipeline.
# All tests have been ported to Bazel rules in bazel/rules_vela/test.bzl.
# ============================================================
echo "WARNING: run_stage2_tests.sh is deprecated. Use: bazel test //bootstrap/tests:stage2_all" >&2
echo "Set VELA_ALLOW_LEGACY_BUILD=1 to continue anyway." >&2
if [ "${VELA_ALLOW_LEGACY_BUILD:-}" != "1" ]; then
    exit 1
fi
# --- Legacy test runner below ---

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
STAGE1_DIR="$REPO_ROOT/bootstrap/stage1"
STAGE2_DIR="$REPO_ROOT/bootstrap/stage2"
VELAC1="$STAGE1_DIR/velac1"
STAGE2_BUILD="$STAGE2_DIR/build"
TEST_DIR="$SCRIPT_DIR/stage2"
BUILD_DIR="$SCRIPT_DIR/.build_stage2"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BOLD='\033[1m'
NC='\033[0m'

PASS_COUNT=0
FAIL_COUNT=0
SKIP_COUNT=0

detect_target() {
    TARGET_TRIPLE="$(clang -print-target-triple)"
    if ! command -v llc >/dev/null 2>&1; then
        if [ -x /opt/homebrew/opt/llvm/bin/llc ]; then
            export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
        else
            echo "ERROR: llc not found." >&2; exit 1
        fi
    fi
}

check_prereqs() {
    if [ ! -x "$VELAC1" ]; then
        echo "ERROR: velac1 not found at $VELAC1" >&2; exit 1
    fi
    # Try Bazel output first (stage2_lib.a or individual .o files)
    local bazel_bin="$REPO_ROOT/bazel-bin/bootstrap/stage2"
    if [ -f "$bazel_bin/stage2_lib.a" ]; then
        STAGE2_BUILD="$bazel_bin"
        echo "Using Bazel-built stage2 artifacts from $STAGE2_BUILD"
    elif [ -d "$bazel_bin" ] && ls "$bazel_bin"/*.o >/dev/null 2>&1; then
        STAGE2_BUILD="$bazel_bin"
        echo "Using Bazel-built stage2 objects from $STAGE2_BUILD"
    elif [ ! -d "$STAGE2_BUILD" ] || [ $(ls "$STAGE2_BUILD"/*.o 2>/dev/null | wc -l) -eq 0 ]; then
        echo "ERROR: stage2 build objects not found." >&2
        echo "  Preferred: bazel build //bootstrap/stage2:stage2_lib //bootstrap/stage2:stage2_runtime_objs" >&2
        echo "  Fallback:  cd bootstrap/stage2 && bash build.sh" >&2
        exit 1
    fi
}

run_one_test() {
    local test_file="$1"
    local test_name
    test_name="$(basename "$test_file" .vl)"
    local test_build="$BUILD_DIR/$test_name"

    mkdir -p "$BUILD_DIR"

    # Step 1: Compile test .vl -> .ll with velac1
    local ll_file="$test_build.ll"
    local err_file="$test_build.err"

    if ! "$VELAC1" "$test_file" >"$ll_file" 2>"$err_file"; then
        printf "${RED}  FAIL${NC} %s -- compile error\n" "$test_name"
        head -3 "$err_file" | sed 's/^/    /'
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi
    if [ ! -s "$ll_file" ]; then
        printf "${RED}  FAIL${NC} %s -- empty IR\n" "$test_name"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi

    # Step 2: .ll -> .o
    local obj_file="$test_build.o"
    if ! llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic \
            "$ll_file" -o "$obj_file" 2>"$err_file"; then
        printf "${RED}  FAIL${NC} %s -- llc error\n" "$test_name"
        head -3 "$err_file" | sed 's/^/    /'
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi

    # Step 3: Link test object with stage2 static library (or individual .o files)
    local exe_file="$test_build"
    local stage2_lib="$STAGE2_BUILD/libstage2.a"

    if [ -f "$stage2_lib" ]; then
        if ! clang "$obj_file" "$stage2_lib" -o "$exe_file" -lc \
                -Wl,-undefined,dynamic_lookup 2>"$err_file"; then
            printf "${RED}  FAIL${NC} %s -- link error\n" "$test_name"
            head -5 "$err_file" | sed 's/^/    /'
            FAIL_COUNT=$((FAIL_COUNT + 1))
            return 1
        fi
    else
        local stage2_objs=()
        for o in "$STAGE2_BUILD"/*.o; do
            local oname
            oname="$(basename "$o")"
            case "$oname" in
                main.o|s1rt_*) continue ;;
            esac
            stage2_objs+=("$o")
        done
        if ! clang "$obj_file" "${stage2_objs[@]}" -o "$exe_file" -lc \
                -Wl,-undefined,dynamic_lookup 2>"$err_file"; then
            printf "${RED}  FAIL${NC} %s -- link error\n" "$test_name"
            head -5 "$err_file" | sed 's/^/    /'
            FAIL_COUNT=$((FAIL_COUNT + 1))
            return 1
        fi
    fi

    # Step 4: Run and capture output
    local actual="$test_build.actual"
    local expected="$test_build.expected"
    if ! timeout 10 "$exe_file" >"$actual" 2>"$err_file"; then
        printf "${RED}  FAIL${NC} %s -- runtime error (exit %s)\n" "$test_name" "$?"
        head -3 "$err_file" | sed 's/^/    /'
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi

    # Step 5: Extract expected output and compare
    grep '^// EXPECT: ' "$test_file" | sed 's|^// EXPECT: ||' > "$expected"

    if diff -q "$expected" "$actual" >/dev/null 2>&1; then
        printf "${GREEN}  PASS${NC} %s\n" "$test_name"
        PASS_COUNT=$((PASS_COUNT + 1))
    else
        printf "${RED}  FAIL${NC} %s -- output mismatch\n" "$test_name"
        diff --color=auto "$expected" "$actual" | head -15 | sed 's/^/    /'
        FAIL_COUNT=$((FAIL_COUNT + 1))
    fi
}

main() {
    local filter="${1:-}"
    printf "${BOLD}Vela Stage2 Runtime Test Runner${NC}\n\n"

    detect_target
    check_prereqs

    if [ -n "$filter" ] && [ -f "$TEST_DIR/$filter" ]; then
        run_one_test "$TEST_DIR/$filter"
    elif [ -n "$filter" ] && [ -f "$filter" ]; then
        run_one_test "$filter"
    else
        for test_file in "$TEST_DIR"/t*.vl; do
            [ -f "$test_file" ] || continue
            run_one_test "$test_file"
        done
    fi

    printf "\n${BOLD}Results${NC}\n"
    printf "  Passed: %d\n" "$PASS_COUNT"
    printf "  Failed: %d\n" "$FAIL_COUNT"
    printf "  Total:  %d\n" "$((PASS_COUNT + FAIL_COUNT))"

    [ "$FAIL_COUNT" -eq 0 ] || exit 1
}

main "$@"
