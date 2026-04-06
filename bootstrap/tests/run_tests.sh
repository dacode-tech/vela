#!/usr/bin/env bash
# ============================================================
# DEPRECATED: Use Bazel instead.
#
#   bazel test //bootstrap/...                     # full suite (95+)
#   bazel test //bootstrap/tests:stage0_all        # stage0 (velac1)
#   bazel test //bootstrap/tests:stage0_velac0_all # stage0 (velac0)
#   bazel test //bootstrap/tests:stage1_all        # stage1
#   bazel test //bootstrap/tests:stage2_all        # stage2
#   bazel test //bootstrap/tests:velac2_all        # velac2
#   bazel test //bootstrap/tests:bootstrap_chain   # full chain e2e
#   bazel test //bootstrap/tests:repro_all         # reproducibility
#
# This script is retained as a reference for the test pipeline.
# All tests have been ported to Bazel rules in bazel/rules_vela/test.bzl.
# ============================================================
echo "WARNING: run_tests.sh is deprecated. Use: bazel test //bootstrap/..." >&2
echo "Set VELA_ALLOW_LEGACY_BUILD=1 to continue anyway." >&2
if [ "${VELA_ALLOW_LEGACY_BUILD:-}" != "1" ]; then
    exit 1
fi
# --- Legacy test runner below ---

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
STAGE0_DIR="$REPO_ROOT/bootstrap/stage0"
STAGE1_DIR="$REPO_ROOT/bootstrap/stage1"
STDLIB0_DIR="$STAGE1_DIR/stdlib0"
VELAC0="$STAGE0_DIR/velac0"
VELAC1="$STAGE1_DIR/velac1"

# Prefer Bazel-built artifacts if available
BAZEL_BIN="$REPO_ROOT/bazel-bin"
if [ -x "$BAZEL_BIN/bootstrap/stage1/velac1" ]; then
    VELAC1="$BAZEL_BIN/bootstrap/stage1/velac1"
fi
if [ -x "$BAZEL_BIN/bootstrap/stage0/cmd/velac0/velac0_/velac0" ]; then
    VELAC0="$BAZEL_BIN/bootstrap/stage0/cmd/velac0/velac0_/velac0"
fi

# Build directory for test artifacts
BUILD_DIR="$SCRIPT_DIR/.build"
RT_OBJ_DIR="$BUILD_DIR/rtobj"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

PASS_COUNT=0
FAIL_COUNT=0
SKIP_COUNT=0

# ── Detect target triple ──────────────────────────────────────────────
detect_target() {
    if command -v clang >/dev/null 2>&1; then
        TARGET_TRIPLE="$(clang -print-target-triple)"
    else
        echo "ERROR: clang not found. Install LLVM." >&2
        exit 1
    fi
    if ! command -v llc >/dev/null 2>&1; then
        # Try homebrew LLVM path
        if [ -x /opt/homebrew/opt/llvm/bin/llc ]; then
            export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
        else
            echo "ERROR: llc not found. Install LLVM." >&2
            exit 1
        fi
    fi
}

# ── Build runtime objects (cached) ────────────────────────────────────
build_runtime() {
    mkdir -p "$RT_OBJ_DIR"

    local RUNTIME_LLS=(
        "runtime/entry" "runtime/runtime_shims" "runtime/platform" "runtime/args"
        "runtime/intrinsics" "runtime/panic_shims"
        "runtime/string_ops" "runtime/token_ctor_shims"
        "runtime/enum_codec_shims"
        "mem/arena_shims"
        "string/string_shims" "collections/list" "collections/map" "io/io"
    )

    # Runtime .vl files compiled by velac0 (replacing hand-written .ll)
    local RUNTIME_VLS=(
        "runtime/option_result"
        "hash/hash_shims"
    )

    # Runtime .vl files requiring --runtime-abi (i64 ABI for pub functions)
    local RUNTIME_VLS_ABI=(
        "mem/alloc"
        "runtime/libc"
    )

    local need_rebuild=0
    for mod in "${RUNTIME_LLS[@]}"; do
        local src="$STDLIB0_DIR/${mod}.ll"
        local flat="${mod//\//_}"
        local obj="$RT_OBJ_DIR/${flat}.o"
        if [ ! -f "$obj" ] || [ "$src" -nt "$obj" ]; then
            need_rebuild=1
            break
        fi
    done
    for mod in "${RUNTIME_VLS[@]}"; do
        local src="$STDLIB0_DIR/${mod}.vl"
        local flat="${mod//\//_}"
        local obj="$RT_OBJ_DIR/${flat}.o"
        if [ ! -f "$obj" ] || [ "$src" -nt "$obj" ]; then
            need_rebuild=1
            break
        fi
    done
    for mod in "${RUNTIME_VLS_ABI[@]}"; do
        local src="$STDLIB0_DIR/${mod}.vl"
        local flat="${mod//\//_}"
        local obj="$RT_OBJ_DIR/${flat}.o"
        if [ ! -f "$obj" ] || [ "$src" -nt "$obj" ]; then
            need_rebuild=1
            break
        fi
    done

    if [ "$need_rebuild" -eq 1 ]; then
        printf "${CYAN}Building runtime objects...${NC}\n"
        for mod in "${RUNTIME_LLS[@]}"; do
            local src="$STDLIB0_DIR/${mod}.ll"
            local flat="${mod//\//_}"
            local obj="$RT_OBJ_DIR/${flat}.o"
            llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic \
                "$src" -o "$obj" 2>/dev/null
        done
        # Compile .vl runtime files with velac0 then llc
        local VELAC0="${SCRIPT_DIR}/../stage0/velac0/velac0"
        [ ! -x "$VELAC0" ] && VELAC0="$(command -v velac0 2>/dev/null || true)"
        for mod in "${RUNTIME_VLS[@]}"; do
            local src="$STDLIB0_DIR/${mod}.vl"
            local flat="${mod//\//_}"
            local ll="$RT_OBJ_DIR/${flat}.ll"
            local obj="$RT_OBJ_DIR/${flat}.o"
            if [ -n "$VELAC0" ] && [ -x "$VELAC0" ]; then
                "$VELAC0" "$src" > "$ll" 2>/dev/null || "$VELAC0" "$src" > "$ll"
            else
                # Fallback: use pre-existing .ll if velac0 not available
                cp "$STDLIB0_DIR/${mod}.ll" "$ll" 2>/dev/null || true
            fi
            llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic \
                "$ll" -o "$obj" 2>/dev/null
        done
        # Compile .vl runtime files with --runtime-abi
        for mod in "${RUNTIME_VLS_ABI[@]}"; do
            local src="$STDLIB0_DIR/${mod}.vl"
            local flat="${mod//\//_}"
            local ll="$RT_OBJ_DIR/${flat}.ll"
            local obj="$RT_OBJ_DIR/${flat}.o"
            if [ -n "$VELAC0" ] && [ -x "$VELAC0" ]; then
                "$VELAC0" --runtime-abi "$src" > "$ll" 2>/dev/null || "$VELAC0" --runtime-abi "$src" > "$ll"
            else
                cp "$STDLIB0_DIR/${mod}.ll" "$ll" 2>/dev/null || true
            fi
            llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic \
                "$ll" -o "$obj" 2>/dev/null
        done
        printf "${GREEN}Runtime objects built.${NC}\n"
    fi
}

# ── Extract expected output from EXPECT comments ─────────────────────
extract_expected() {
    local test_file="$1"
    grep '^// EXPECT: ' "$test_file" | sed 's|^// EXPECT: ||'
}

# ── Compile and run a single test ─────────────────────────────────────
run_one_test() {
    local test_file="$1"
    local compiler="$2"
    local test_name
    test_name="$(basename "$test_file" .vl)"
    local test_build="$BUILD_DIR/$test_name"

    mkdir -p "$BUILD_DIR"

    # Step 1: Compile .vl → .ll
    local ll_file="$test_build.ll"
    local compile_err="$test_build.compile_err"

    if [ "$compiler" = "velac0" ]; then
        if ! "$VELAC0" -o "$ll_file" -emit llvm-ir "$test_file" >"$compile_err" 2>&1; then
            printf "${RED}  FAIL${NC} %s — compile error (velac0)\n" "$test_name"
            cat "$compile_err" | head -5 | sed 's/^/    /'
            FAIL_COUNT=$((FAIL_COUNT + 1))
            return 1
        fi
    elif [ "$compiler" = "velac1" ]; then
        if ! "$VELAC1" "$test_file" >"$ll_file" 2>"$compile_err"; then
            printf "${RED}  FAIL${NC} %s — compile error (velac1)\n" "$test_name"
            cat "$compile_err" | head -5 | sed 's/^/    /'
            FAIL_COUNT=$((FAIL_COUNT + 1))
            return 1
        fi
        # velac1 may emit empty file on error
        if [ ! -s "$ll_file" ]; then
            printf "${RED}  FAIL${NC} %s — empty IR output (velac1)\n" "$test_name"
            FAIL_COUNT=$((FAIL_COUNT + 1))
            return 1
        fi
    fi

    # Step 2: .ll → .o
    local obj_file="$test_build.o"
    if ! llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic \
            "$ll_file" -o "$obj_file" 2>"$compile_err"; then
        printf "${RED}  FAIL${NC} %s — llc error\n" "$test_name"
        cat "$compile_err" | head -5 | sed 's/^/    /'
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi

    # Step 3: Link
    local exe_file="$test_build"
    if ! clang "$obj_file" "$RT_OBJ_DIR"/*.o -o "$exe_file" -lc 2>"$compile_err"; then
        printf "${RED}  FAIL${NC} %s — link error\n" "$test_name"
        cat "$compile_err" | head -5 | sed 's/^/    /'
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi

    # Step 4: Run and capture output
    local actual_output="$test_build.actual"
    local run_err="$test_build.run_err"
    if ! timeout 10 "$exe_file" >"$actual_output" 2>"$run_err"; then
        local exit_code=$?
        printf "${RED}  FAIL${NC} %s — runtime error (exit %d)\n" "$test_name" "$exit_code"
        cat "$run_err" | head -3 | sed 's/^/    /'
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi

    # Step 5: Compare output against EXPECT lines
    local expected_output="$test_build.expected"
    extract_expected "$test_file" > "$expected_output"

    if diff -u "$expected_output" "$actual_output" > "$test_build.diff" 2>&1; then
        printf "${GREEN}  PASS${NC} %s\n" "$test_name"
        PASS_COUNT=$((PASS_COUNT + 1))
        return 0
    else
        printf "${RED}  FAIL${NC} %s — output mismatch\n" "$test_name"
        # Show first 10 diff lines
        head -15 "$test_build.diff" | sed 's/^/    /'
        FAIL_COUNT=$((FAIL_COUNT + 1))
        return 1
    fi
}

# ── Run a test suite (directory) ──────────────────────────────────────
run_suite() {
    local suite_dir="$1"
    local compiler="$2"
    local suite_name
    suite_name="$(basename "$suite_dir")"

    printf "\n${BOLD}${CYAN}━━━ %s tests (compiler: %s) ━━━${NC}\n" "$suite_name" "$compiler"

    if [ ! -d "$suite_dir" ]; then
        printf "${YELLOW}  SKIP${NC} — directory not found: %s\n" "$suite_dir"
        return
    fi

    local test_files
    test_files=$(find "$suite_dir" -maxdepth 1 -name '*.vl' | sort)

    if [ -z "$test_files" ]; then
        printf "${YELLOW}  SKIP${NC} — no .vl files found\n"
        return
    fi

    for test_file in $test_files; do
        run_one_test "$test_file" "$compiler" || true
    done
}

# ── Verify compilers exist ────────────────────────────────────────────
check_compilers() {
    if [ ! -x "$VELAC0" ]; then
        printf "${RED}ERROR: velac0 not found at %s${NC}\n" "$VELAC0"
        printf "  Build it: cd %s && go build -o velac0 ./cmd/velac0\n" "$STAGE0_DIR"
        exit 1
    fi
    if [ ! -x "$VELAC1" ]; then
        printf "${YELLOW}WARNING: velac1 not found at %s — stage1 tests will be skipped${NC}\n" "$VELAC1"
    fi
}

# ── Main ──────────────────────────────────────────────────────────────
main() {
    local filter="${1:-all}"

    printf "${BOLD}Vela Bootstrap Compiler Test Runner${NC}\n"

    detect_target
    check_compilers
    build_runtime

    case "$filter" in
        all)
            run_suite "$SCRIPT_DIR/stage0" "velac0"
            run_suite "$SCRIPT_DIR/stage0" "velac1"
            if [ -x "$VELAC1" ]; then
                run_suite "$SCRIPT_DIR/stage1" "velac1"
            fi
            ;;
        stage0)
            run_suite "$SCRIPT_DIR/stage0" "velac0"
            run_suite "$SCRIPT_DIR/stage0" "velac1"
            ;;
        stage1)
            if [ -x "$VELAC1" ]; then
                run_suite "$SCRIPT_DIR/stage1" "velac1"
            else
                printf "${RED}ERROR: velac1 required for stage1 tests${NC}\n"
                exit 1
            fi
            ;;
        *.vl)
            # Single test file
            local dir
            dir="$(dirname "$filter")"
            if echo "$dir" | grep -q "stage0"; then
                run_one_test "$SCRIPT_DIR/$filter" "velac0"
            else
                run_one_test "$SCRIPT_DIR/$filter" "velac1"
            fi
            ;;
        *)
            echo "Usage: $0 [all|stage0|stage1|path/to/test.vl]"
            exit 1
            ;;
    esac

    # Summary
    local total=$((PASS_COUNT + FAIL_COUNT + SKIP_COUNT))
    printf "\n${BOLD}━━━ Results ━━━${NC}\n"
    printf "${GREEN}  Passed: %d${NC}\n" "$PASS_COUNT"
    if [ "$FAIL_COUNT" -gt 0 ]; then
        printf "${RED}  Failed: %d${NC}\n" "$FAIL_COUNT"
    fi
    if [ "$SKIP_COUNT" -gt 0 ]; then
        printf "${YELLOW}  Skipped: %d${NC}\n" "$SKIP_COUNT"
    fi
    printf "  Total:  %d\n" "$total"

    if [ "$FAIL_COUNT" -gt 0 ]; then
        exit 1
    fi
}

main "$@"
