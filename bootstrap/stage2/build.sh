#!/usr/bin/env bash
# build.sh — Build script for velac2 (stage2 compiler)
#
# ⚠️  DEPRECATED: Use Bazel instead:
#     bazel build //bootstrap/stage2:velac2 //bootstrap/stage2:stage2_lib //bootstrap/stage2:stage2_runtime_objs
#     bazel test //bootstrap/tests/...
#
# This script is kept for reference and fallback during migration.
# Bazel fully replicates all 4 phases (compile, runtime, inject, link).
# All bootstrap features have been ported to Bazel rules in bazel/rules_vela/.
#
# Prerequisites:
#   - stage1/velac1 must exist (bazel build //bootstrap/stage1:velac1)
#   - LLVM tools (llc, clang) must be in PATH
echo "WARNING: build.sh is deprecated. Use: bazel build //bootstrap/stage2:velac2" >&2
echo "Set VELA_ALLOW_LEGACY_BUILD=1 to continue anyway." >&2
if [ "${VELA_ALLOW_LEGACY_BUILD:-}" != "1" ]; then
    exit 1
fi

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
    "types/layout"
    "types/mmio"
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
    "codegen/typed_abi"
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
    "codegen/target/wasm"
    "codegen/target/avr"
    "codegen/target/riscv"
    "codegen/inline_asm"
    "codegen/boot"
    "codegen/interrupt"
    "runtime/alloc/alloc"
    "stdlib/tier"
    "stdlib/tier_registry"
    "stdlib/collections"
    "stdlib/io"
    "stdlib/math"
    "stdlib/hash"
    "stdlib/unicode"
    "stdlib/encoding/base64"
    "stdlib/encoding/hex"
    "stdlib/encoding/toml"
    "stdlib/encoding/json"
    "stdlib/encoding/protobuf"
    "stdlib/process"
    "stdlib/time"
    "stdlib/signal"
    "stdlib/fs"
    "stdlib/crypto"
    "stdlib/ipc"
    "stdlib/embedded"
    "stdlib/net"
    "runtime/platform/profile"
    "runtime/platform/bare_metal"
    "runtime/platform/wasm"
    "runtime/safety/mmuless"
    "runtime/alloc/multicore"
    "tools/bind/c_bind"
    "tools/fmt/style"
    "tools/fmt/formatter"
    "tools/lint/engine"
    "tools/lint/rules"
    "tools/test_runner/runner"
    "tools/test_runner/reporter"
    "tools/mod/manifest"
    "tools/mod/lockfile"
    "tools/mod/version"
    "tools/mod/resolve"
    "tools/mod/variant"
    "tools/mod/vendor"
    "lsp/server"
    "tools/doc/generator"
    "debug/debug_info"
    "tools/fuzz/engine"
    "tools/bench/harness"
    "tools/build/kconfig"
    "tools/build/cache"
    "tools/build/rbe"
    "tools/codegen/sandbox"
    "tools/audit/audit"
    "tools/audit/supply_chain"
    "tools/mod/namespace"
    "tools/mod/bom"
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
    "${STAGE2_DIR}/runtime/llvm_shims.ll"
    "${STAGE2_DIR}/runtime/abi_flags.ll"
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
    # Find the first 'define' or global line to insert before.
    INSERT_LINE=$(grep -nE '^(define |@)' "${ll}" | head -1 | cut -d: -f1 || true)

    if [ -n "${INSERT_LINE}" ]; then
        # Collect all symbols already in this file into a set file (one pass)
        grep -oE '@[a-zA-Z0-9_.]+' "${ll}" 2>/dev/null | sort -u > "${BUILD_DIR}/_existing.txt"

        # Filter manifest in single awk pass: keep decls whose @name is NOT in existing
        INJECT=$(awk '
            NR==FNR { existing[$1]=1; next }
            {
                match($0, /@[a-zA-Z0-9_.]+/)
                if (RSTART > 0) {
                    fname = substr($0, RSTART, RLENGTH)
                    if (!(fname in existing)) print
                }
            }
        ' "${BUILD_DIR}/_existing.txt" "${MANIFEST}")

        if [ -n "${INJECT}" ]; then
            OUT="${ll}.inject"
            rm -f "${OUT}"
            {
                head -n $((INSERT_LINE - 1)) "${ll}"
                echo ""
                echo "; --- cross-module declarations ---"
                echo "${INJECT}"
                tail -n +"${INSERT_LINE}" "${ll}"
            } > "${OUT}"
            mv "${OUT}" "${ll}"
        fi
    fi

    # Post-process: remove declare lines for functions defined in the same file
    # Build pattern file for grep -vf (single pass instead of per-function loop)
    grep '^define ' "${ll}" 2>/dev/null | grep -oE '@[a-zA-Z0-9_.]+' | sort -u | \
        sed 's/\./\\./g; s/.*/^declare.*&(/' > "${BUILD_DIR}/_dedup.pat" 2>/dev/null || true
    if [ -s "${BUILD_DIR}/_dedup.pat" ]; then
        grep -vf "${BUILD_DIR}/_dedup.pat" "${ll}" > "${ll}.dedup" && mv "${ll}.dedup" "${ll}" || true
    fi
done

# ============================================================
# Phase 3.5: Cross-file define deduplication
# ============================================================
# When multiple .vl files redeclare the same struct/enum, velac1 emits
# identical `define` symbols in each .ll file. We convert duplicates to
# linkonce_odr linkage so the linker keeps only one copy.

SEEN_DEFINES="${BUILD_DIR}/_seen_defines.txt"
: > "${SEEN_DEFINES}"

# Only iterate compiled .vl files (in build/), NEVER modify stage1 runtime .ll files
for ll in "${LL_FILES[@]}"; do
    # Collect define symbol names from this file (all public defines, any return type)
    { grep -E '^define (i64|void|i32|i8|i1|float|double|ptr) @' "${ll}" 2>/dev/null || true; } | \
        sed -n 's/^define [a-z0-9]* \(@[a-zA-Z0-9_.]*\)(.*/\1/p' | sort -u > "${BUILD_DIR}/_cur_defs.txt"

    # Find which ones are duplicates (already seen in earlier files)
    DUPES=""
    if [ -s "${SEEN_DEFINES}" ] && [ -s "${BUILD_DIR}/_cur_defs.txt" ]; then
        DUPES=$(comm -12 "${SEEN_DEFINES}" "${BUILD_DIR}/_cur_defs.txt" 2>/dev/null || true)
    fi

    # Add all current defs to the seen set (sorted)
    if [ -s "${BUILD_DIR}/_cur_defs.txt" ]; then
        sort -u "${SEEN_DEFINES}" "${BUILD_DIR}/_cur_defs.txt" > "${SEEN_DEFINES}.tmp" && mv "${SEEN_DEFINES}.tmp" "${SEEN_DEFINES}"
    fi

    # Apply linkonce_odr to duplicate defines using single awk pass
    if [ -n "${DUPES}" ]; then
        # Write dupe symbols to a file for awk
        echo "${DUPES}" > "${BUILD_DIR}/_dupes.txt"
        awk '
        BEGIN {
            while ((getline sym < "'"${BUILD_DIR}/_dupes.txt"'") > 0) {
                dupes[sym] = 1
            }
        }
        /^define [a-z]/ && !/^define linkonce_odr / && !/^define internal / && !/^define private / {
            match($0, /@[a-zA-Z0-9_.]+/)
            sym = substr($0, RSTART, RLENGTH)
            if (sym in dupes) {
                sub(/^define /, "define linkonce_odr ")
            }
        }
        { print }
        ' "${ll}" > "${ll}.dedup" && mv "${ll}.dedup" "${ll}" || true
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
