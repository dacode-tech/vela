#!/bin/bash
# build.sh — Build velac1 from Vela Subset 0 sources using velac0
#
# This script compiles the stage1 compiler (velac1) by:
# 1. Using velac0 to compile each .vl module to LLVM IR (.ll)
# 2. Using llc to convert .ll to .o object files
# 3. Linking all object files into the velac1 binary
#
# Prerequisites:
#   - velac0 binary at ../stage0/velac0
#   - LLVM toolchain (llc, clang) version 17+

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
STAGE0_DIR="$SCRIPT_DIR/../stage0"
SRC_DIR="$SCRIPT_DIR/src"
STDLIB_DIR="$SCRIPT_DIR/stdlib0"
BUILD_DIR="$SCRIPT_DIR/build"
VELAC0="$STAGE0_DIR/velac0"

# Output binary name
OUTPUT="$SCRIPT_DIR/velac1"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

info() { echo -e "${GREEN}[stage1]${NC} $1"; }
warn() { echo -e "${YELLOW}[stage1]${NC} $1"; }
error() { echo -e "${RED}[stage1]${NC} $1"; exit 1; }

# Check prerequisites
if [ ! -x "$VELAC0" ]; then
    error "velac0 not found at $VELAC0 — build stage0 first"
fi

if ! command -v llc &>/dev/null; then
    error "llc not found — install LLVM toolchain (brew install llvm)"
fi

if ! command -v clang &>/dev/null; then
    error "clang not found — install LLVM toolchain"
fi

TARGET_TRIPLE="${VELA_TARGET_TRIPLE:-}"
if [ -z "$TARGET_TRIPLE" ]; then
    TARGET_TRIPLE="$(clang -print-target-triple 2>/dev/null || true)"
fi
if [ -z "$TARGET_TRIPLE" ]; then
    error "could not determine target triple (set VELA_TARGET_TRIPLE)"
fi
TARGET_DATALAYOUT="${VELA_TARGET_DATALAYOUT:-}"

normalize_ll_target() {
    local ll="$1"
    local tmp="${ll}.tmp"

    awk -v triple="$TARGET_TRIPLE" -v datalayout="$TARGET_DATALAYOUT" '
    /^target triple = "[^"]*"$/ {
        print "target triple = \"" triple "\""
        next
    }
    /^target datalayout = "[^"]*"$/ {
        if (datalayout != "") {
            print "target datalayout = \"" datalayout "\""
        } else {
            print
        }
        next
    }
    { print }
    ' "$ll" > "$tmp"

    mv "$tmp" "$ll"
}

# Create build directory
mkdir -p "$BUILD_DIR"

info "Target triple: $TARGET_TRIPLE"
if [ -n "$TARGET_DATALAYOUT" ]; then
    info "Target datalayout override enabled"
fi

# Source files in compilation order (dependencies first).
# Each entry is "subdir/basename" relative to $SRC_DIR.
# Modules within a phase are ordered so the core struct file comes first.

# --- stdlib0 modules (compiled by velac0, linked before compiler sources) ---
STDLIB_SOURCES=(
    "runtime/runtime"
    "runtime/libc"
    "runtime/panic"
    "runtime/intrinsics"
    "runtime/option_result"
    "mem/alloc"
    "mem/arena"
    "ascii/ascii"
    "hash/hash"
    "string/string"
    "string/builder"
    "string/conv"
    "intern/intern"
    "fmt/fmt"
    "fs/fs"
    "os/os"
    "os/process"
    "path/path"
    "math/math"
)

# --- Hand-written LLVM IR runtime files (no velac0 compilation) ---
RUNTIME_LL=(
    "runtime/entry"
    "runtime/platform"
    "runtime/args"
    "runtime/libc_strlen"
    "runtime/string_ops"
    "collections/list"
    "collections/map"
    "io/io"
)

# --- Compiler sources ---
SOURCES=(
    # --- token ---
    "token/token"

    # --- ast ---
    "ast/ast"

    # --- types ---
    "types/types"

    # --- lexer ---
    "lexer/lexer"
    "lexer/string"

    # --- parser ---
    "parser/parser"
    "parser/type_expr"
    "parser/decl"
    "parser/stmt"
    "parser/expr"

    # --- checker ---
    "checker/checker"
    "checker/decl"
    "checker/stmt"
    "checker/expr"

    # --- codegen ---
    "codegen/codegen"
    "codegen/decl"
    "codegen/stmt"
    "codegen/expr"

    # --- driver ---
    "main"
)

# Step 1a: Compile stdlib0 .vl files to .ll using velac0
info "Compiling stdlib0 sources to LLVM IR..."
for mod in "${STDLIB_SOURCES[@]}"; do
    src="$STDLIB_DIR/${mod}.vl"
    flat="stdlib0_${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"

    if [ ! -f "$src" ]; then
        error "stdlib0 source file not found: $src"
    fi

    info "  velac0: stdlib0/${mod}.vl → ${flat}.ll"
    "$VELAC0" -o "$ll" -emit llvm-ir "$src"
    normalize_ll_target "$ll"
done

# Step 1b: Copy hand-written runtime .ll files to build/
info "Copying runtime LLVM IR files..."
for mod in "${RUNTIME_LL[@]}"; do
    src="$STDLIB_DIR/${mod}.ll"
    flat="stdlib0_${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"

    if [ ! -f "$src" ]; then
        error "Runtime .ll file not found: $src"
    fi

    info "  copy: stdlib0/${mod}.ll → ${flat}.ll"
    cp "$src" "$ll"
    normalize_ll_target "$ll"
done

# Step 1c: Compile compiler .vl sources to .ll using velac0
info "Compiling Vela sources to LLVM IR..."
for mod in "${SOURCES[@]}"; do
    src="$SRC_DIR/${mod}.vl"
    # Flatten subdir/file to subdir_file to avoid collisions in build/
    flat="${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"

    if [ ! -f "$src" ]; then
        error "Source file not found: $src"
    fi

    info "  velac0: ${mod}.vl → ${flat}.ll"
    "$VELAC0" -o "$ll" -emit llvm-ir "$src"
    normalize_ll_target "$ll"
done

# Step 2: Compile all .ll files to .o using llc (stdlib0 + runtime + compiler)
info "Assembling LLVM IR to object files..."

# stdlib0 .vl-compiled modules
for mod in "${STDLIB_SOURCES[@]}"; do
    flat="stdlib0_${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"
    obj="$BUILD_DIR/${flat}.o"

    info "  llc: ${flat}.ll → ${flat}.o"
    llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic "$ll" -o "$obj"
done

# Hand-written runtime .ll files
for mod in "${RUNTIME_LL[@]}"; do
    flat="stdlib0_${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"
    obj="$BUILD_DIR/${flat}.o"

    info "  llc: ${flat}.ll → ${flat}.o"
    llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic "$ll" -o "$obj"
done

# Compiler modules
for mod in "${SOURCES[@]}"; do
    flat="${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"
    obj="$BUILD_DIR/${flat}.o"

    info "  llc: ${flat}.ll → ${flat}.o"
    llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic "$ll" -o "$obj"
done

# Step 3: Link all object files into the velac1 binary
info "Linking velac1..."
OBJECTS=()

# stdlib0 objects first (dependencies before consumers)
for mod in "${STDLIB_SOURCES[@]}"; do
    flat="stdlib0_${mod//\//_}"
    OBJECTS+=("$BUILD_DIR/${flat}.o")
done

# Runtime .ll objects
for mod in "${RUNTIME_LL[@]}"; do
    flat="stdlib0_${mod//\//_}"
    OBJECTS+=("$BUILD_DIR/${flat}.o")
done

# Compiler objects
for mod in "${SOURCES[@]}"; do
    flat="${mod//\//_}"
    OBJECTS+=("$BUILD_DIR/${flat}.o")
done

clang "${OBJECTS[@]}" -o "$OUTPUT" -lc

info "Built: $OUTPUT"

# Verify the binary
if [ -x "$OUTPUT" ]; then
    info "Success! velac1 is ready at $OUTPUT"
    ls -lh "$OUTPUT"
else
    error "Build failed — output binary not found"
fi
