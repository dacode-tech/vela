#!/usr/bin/env bash
# build.sh — Build script for velac2 (stage2 compiler, M0 bootstrap shell)
# Compiles stage2 .vl source files using stage1's velac1, links with
# stage1's runtime to produce the velac2 binary.
#
# Usage:
#   cd /path/to/bootstrap/stage2 && bash build.sh
#
# Prerequisites:
#   - stage1/velac1 must exist (run stage1/build.sh first)
#   - LLVM tools (llc, clang) must be in PATH

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAGE1_DIR="${SCRIPT_DIR}/../stage1"
STAGE2_DIR="${SCRIPT_DIR}"
SRC_DIR="${STAGE2_DIR}/src"
BUILD_DIR="${STAGE2_DIR}/build"
OUTPUT="${STAGE2_DIR}/velac2"

# Stage1 compiler
VELAC1="${STAGE1_DIR}/velac1"
STAGE1_RUNTIME="${STAGE1_DIR}/stdlib0"

# Ensure LLVM tools are available
if ! command -v llc &>/dev/null; then
    export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
fi

if ! command -v llc &>/dev/null; then
    echo "error: llc not found. Install LLVM or set PATH." >&2
    exit 1
fi

# Ensure velac1 exists
if [ ! -f "${VELAC1}" ]; then
    echo "error: velac1 not found at ${VELAC1}" >&2
    echo "hint: run 'cd ${STAGE1_DIR} && bash build.sh' first" >&2
    exit 1
fi

# Detect target triple
TARGET_TRIPLE=$(clang -print-target-triple 2>/dev/null || echo "arm64-apple-macosx14.0.0")
echo "stage2: target triple = ${TARGET_TRIPLE}"

# Clean and create build directory
rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}"

# ============================================================
# Stage2 source files in compilation order
# Dependencies: earlier files may be referenced by later ones
# ============================================================
STAGE2_SOURCES=(
    "token/token"
    "diagnostic/span"
    "diagnostic/diagnostic"
    "ast/ast"
    "lexer/lexer"
    "parser/parser"
    "parser/decl"
    "parser/stmt"
    "parser/expr"
    "parser/type_expr"
    "parser/pattern"
    "types/types"
    "types/builtin"
    "types/display"
    "checker/checker"
    "checker/resolve"
    "checker/decl"
    "checker/expr"
    "checker/overflow"
    "checker/bounds"
    "checker/init"
    "checker/arena"
    "checker/precedence"
    "checker/narrowing"
    "checker/secret"
    "checker/encoding"
    "hir/hir"
    "hir/lower"
    "hir/lower_expr"
    "hir/desugar"
    "mir/mir"
    "mir/builder"
    "mir/builder_expr"
    "mir/cfg"
    "mir/analysis"
    "mir/dce"
    "mir/borrow"
    "mir/lifetime"
    "mir/escape"
    "ffi/types"
    "ffi/core"
    "ffi/llvm_bind"
    "codegen/codegen"
    "codegen/decl"
    "codegen/expr"
    "codegen/stmt"
    "codegen/opt"
    "codegen/emit"
    "codegen/llvm_api"
    "codegen/ir_builder"
    "runtime/async/task"
    "runtime/async/executor"
    "runtime/async/await_state"
    "runtime/async/executor_variants"
    "runtime/async/taskgroup"
    "runtime/async/bare_async"
    "runtime/thread/thread"
    "runtime/thread/tls"
    "runtime/panic/unwind"
    "runtime/sync/sync"
    "runtime/channel/channel"
    "runtime/channel/select"
    "checker/async_check"
    "checker/trust"
    "checker/dep_perms"
    "codegen/hardening"
    "ffi/safety"
    "runtime/security/seccomp"
    "ffi/capability"
    "runtime/security/process_ffi"
    "runtime/ipc/ipc_types"
    "runtime/ipc/ipc_transport"
    "codegen/target/x86_64"
    "codegen/target/aarch64"
    "tools/bind/c_bind"
    "main"
)

# ============================================================
# Phase 1: Compile .vl → .ll using velac1
# ============================================================
echo "stage2: [1/4] compiling .vl sources..."

LL_FILES=()
for src in "${STAGE2_SOURCES[@]}"; do
    src_file="${SRC_DIR}/${src}.vl"
    ll_file="${BUILD_DIR}/$(echo "${src}" | tr '/' '_').ll"

    if [ ! -f "${src_file}" ]; then
        echo "error: source file not found: ${src_file}" >&2
        exit 1
    fi

    echo "  compiling ${src}.vl"
    "${VELAC1}" "${src_file}" > "${ll_file}" 2>/dev/null || {
        echo "error: velac1 failed to compile ${src_file}" >&2
        echo "  retrying with stderr..." >&2
        "${VELAC1}" "${src_file}" > "${ll_file}" || {
            echo "error: compilation failed for ${src_file}" >&2
            exit 1
        }
    }

    LL_FILES+=("${ll_file}")
done

# ============================================================
# Phase 2: Collect runtime .ll files from stage1
# ============================================================
echo "stage2: [2/4] collecting runtime..."

RUNTIME_LL_FILES=()
# Core runtime (hand-written LLVM IR)
RUNTIME_MODULES=(
    "runtime/entry"
    "runtime/runtime_shims"
    "runtime/platform"
    "runtime/args"
    "runtime/intrinsics"
    "runtime/option_result"
    "runtime/panic"
    "runtime/arena_bump"
    "runtime/string_ops"
    "runtime/enum_codec_shims"
    "runtime/libc_shims"
    "mem/arena_shims"
    "mem/alloc_shims"
    "hash/hash_shims"
    "string/string_shims"
    "collections/list"
    "collections/map"
    "io/io"
)
# NOTE: Excluded from runtime (stage2 provides its own):
#   runtime/token_ctor_shims — token.vl defines TokenKind constructors
#   runtime/panic_shims      — panic.ll provides panic handlers
#   runtime/libc_strlen      — libc_shims.ll provides strlen

for mod in "${RUNTIME_MODULES[@]}"; do
    ll_file="${STAGE1_RUNTIME}/${mod}.ll"
    if [ -f "${ll_file}" ]; then
        RUNTIME_LL_FILES+=("${ll_file}")
    else
        echo "  warning: runtime module not found: ${mod}.ll"
    fi
done

EXTRA_RUNTIME_LL=(
    "${STAGE2_DIR}/runtime/token_list_shims.ll"
)

for ll_file in "${EXTRA_RUNTIME_LL[@]}"; do
    if [ -f "${ll_file}" ]; then
        RUNTIME_LL_FILES+=("${ll_file}")
    else
        echo "  warning: runtime module not found: ${ll_file}"
    fi
done

echo "  found ${#RUNTIME_LL_FILES[@]} runtime modules"

# ============================================================
# Phase 3: Cross-module declaration injection
# ============================================================
echo "stage2: [3/4] injecting cross-module declarations..."

# Collect all function definitions from all .ll files
MANIFEST="${BUILD_DIR}/_manifest.txt"
> "${MANIFEST}"

ALL_LL_FILES=("${LL_FILES[@]}" "${RUNTIME_LL_FILES[@]}")

for ll in "${ALL_LL_FILES[@]}"; do
    grep -E '^define ' "${ll}" 2>/dev/null | \
        grep -v '^define internal ' | \
        grep -v '^define private ' | \
        sed 's/^define linkonce_odr /define /' | \
        sed 's/^define weak /define /' | \
        sed 's/^define /declare /' | \
        sed 's/ {$//' | \
        sed 's/ #[0-9]*//' \
        >> "${MANIFEST}" || true
done

# Sort and deduplicate by function name (ignore parameter name differences)
sort -u "${MANIFEST}" -o "${MANIFEST}"
awk '{
    # Extract function name: @name( -> name
    match($0, /@[a-zA-Z0-9_.]+/)
    fname = substr($0, RSTART, RLENGTH)
    if (!seen[fname]++) print
}' "${MANIFEST}" > "${MANIFEST}.dedup"
mv "${MANIFEST}.dedup" "${MANIFEST}"

# Inject declarations into each compiled .ll file
for ll in "${LL_FILES[@]}"; do
    # Get functions defined in this file
    DEFINED=$(grep -oE '@[a-zA-Z0-9_.]+' <(grep '^define ' "${ll}" 2>/dev/null) 2>/dev/null | sort -u || true)

    # Find the first 'define' or global line to insert before.
    INSERT_LINE=$(grep -nE '^(define |@)' "${ll}" | head -1 | cut -d: -f1 || true)

    if [ -n "${INSERT_LINE}" ]; then
        # Collect all symbols already in this file (defined or declared)
        ALL_EXISTING=$(grep -oE '@[a-zA-Z0-9_.]+' "${ll}" 2>/dev/null | sort -u || true)

        # Build declarations to inject (functions NOT already in this file)
        INJECT=""
        while IFS= read -r decl; do
            FNAME=$(echo "${decl}" | grep -oE '@[a-zA-Z0-9_.]+' | head -1 || true)
            if [ -n "${FNAME}" ]; then
                if ! echo "${ALL_EXISTING}" | grep -qF "${FNAME}"; then
                    INJECT="${INJECT}${decl}
"
                fi
            fi
        done < "${MANIFEST}"

        if [ -n "${INJECT}" ]; then
            OUT="${ll}.inject"
            rm -f "${OUT}"
            {
                head -n $((INSERT_LINE - 1)) "${ll}"
                echo ""
                echo "; --- cross-module declarations ---"
                printf '%s' "${INJECT}"
                tail -n +"${INSERT_LINE}" "${ll}"
            } > "${OUT}"
            mv "${OUT}" "${ll}"
        fi
    fi

    # Post-process: remove declare lines for functions that are defined in the same file
    # velac1 emits forward declarations that conflict with linkonce_odr definitions in LLVM 22+
    DEFINED_FUNCS=$(grep -oE '@[a-zA-Z0-9_.]+' <(grep '^define ' "${ll}" 2>/dev/null) 2>/dev/null | sort -u || true)
    if [ -n "${DEFINED_FUNCS}" ]; then
        TEMP="${ll}.dedup"
        cp "${ll}" "${TEMP}"
        while IFS= read -r dfunc; do
            # Remove declare lines for this function (escape dots for grep)
            ESCAPED=$(echo "${dfunc}" | sed 's/\./\\./g')
            grep -v "^declare.*${ESCAPED}(" "${TEMP}" > "${TEMP}.2" && mv "${TEMP}.2" "${TEMP}" || true
        done <<< "${DEFINED_FUNCS}"
        mv "${TEMP}" "${ll}"
    fi
done

# ============================================================
# Phase 4: Compile .ll → .o and link
# ============================================================
echo "stage2: [4/4] compiling and linking..."

OBJECTS=()

for ll in "${ALL_LL_FILES[@]}"; do
    obj="${BUILD_DIR}/$(basename "${ll}" .ll).o"
    echo "  llc: $(basename "${ll}")"
    llc -mtriple="${TARGET_TRIPLE}" \
        -filetype=obj \
        -relocation-model=pic \
        "${ll}" -o "${obj}" 2>/dev/null || {
        echo "error: llc failed on ${ll}" >&2
        exit 1
    }
    OBJECTS+=("${obj}")
done

echo "  linking ${#OBJECTS[@]} objects..."
# Link against LLVM for the C API codegen (m4-codegen-migrate).
LLVM_LDFLAGS="$(llvm-config --ldflags 2>/dev/null || echo "")"
LLVM_LIBS="$(llvm-config --libs core target analysis 2>/dev/null || echo "")"
LLVM_SYSLIBS="$(llvm-config --system-libs 2>/dev/null || echo "")"
clang "${OBJECTS[@]}" -o "${OUTPUT}" -lc \
    ${LLVM_LDFLAGS} ${LLVM_LIBS} ${LLVM_SYSLIBS} 2>/dev/null || {
    echo "error: linking failed" >&2
    exit 1
}

echo "stage2: build complete → ${OUTPUT}"
echo "stage2: test with: ${OUTPUT} <input.vl>"
