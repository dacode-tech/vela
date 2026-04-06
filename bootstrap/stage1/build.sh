#!/bin/bash
# ============================================================
# DEPRECATED: Use Bazel instead.
#
#   bazel build //bootstrap/stage1:velac1          # primary build
#   bazel build //bootstrap/stage1:velac1_self     # self-host build
#   bazel test  //bootstrap/stage1:velac1_health   # health probe
#   bazel build //bootstrap/stage1:func_types_manifest  # func types
#   bazel test  //bootstrap/...                    # full test suite
#
# This script is retained as a reference for the bootstrap process.
# All features (retry, fallback, health probe, func types, seed IR)
# have been ported to Bazel rules in bazel/rules_vela/.
# ============================================================
echo "WARNING: build.sh is deprecated. Use: bazel build //bootstrap/stage1:velac1" >&2
echo "For self-host: bazel build //bootstrap/stage1:velac1_self" >&2
echo "Set VELA_ALLOW_LEGACY_BUILD=1 to continue anyway." >&2
if [ "${VELA_ALLOW_LEGACY_BUILD:-}" != "1" ]; then
    exit 1
fi
# build.sh — Build velac1 using a bootstrap compiler (stage0 or stage1)
#   - or stage1 velac1 at ./velac1 (set VELA_BOOTSTRAP_STAGE=stage1)
#   - LLVM toolchain (llc, clang) version 17+

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
STAGE0_DIR="$SCRIPT_DIR/../stage0"
SRC_DIR="$SCRIPT_DIR/src"
STDLIB_DIR="$SCRIPT_DIR/stdlib0"
BUILD_DIR="$SCRIPT_DIR/build"
SEED_IR_DIR="$SCRIPT_DIR/seed_ir"
DEFAULT_VELAC0="$STAGE0_DIR/velac0"
DEFAULT_VELAC1="$SCRIPT_DIR/velac1"

BOOTSTRAP_STAGE="${VELA_BOOTSTRAP_STAGE:-stage0}"
BOOTSTRAP_COMPILER="${VELA_BOOTSTRAP_COMPILER:-}"
if [ -z "$BOOTSTRAP_COMPILER" ]; then
    if [ "$BOOTSTRAP_STAGE" = "stage1" ]; then
        BOOTSTRAP_COMPILER="$DEFAULT_VELAC1"
    else
        BOOTSTRAP_COMPILER="$DEFAULT_VELAC0"
    fi
fi

# If compiler path was explicitly provided and stage was not, infer stage from binary name.
if [ -n "${VELA_BOOTSTRAP_COMPILER:-}" ] && [ -z "${VELA_BOOTSTRAP_STAGE:-}" ]; then
    case "$(basename "$BOOTSTRAP_COMPILER")" in
        velac1) BOOTSTRAP_STAGE="stage1" ;;
        *) BOOTSTRAP_STAGE="stage0" ;;
    esac
fi
BOOTSTRAP_LABEL="$(basename "$BOOTSTRAP_COMPILER")"
ALLOW_STAGE0_FALLBACK="${VELA_BOOTSTRAP_ALLOW_STAGE0_FALLBACK:-0}"
AUTO_STAGE0_BOOTSTRAP="${VELA_STAGE1_AUTO_STAGE0_BOOTSTRAP:-0}"
FREEZE_STAGE1_CODEGEN="${VELA_STAGE1_FREEZE_CODEGEN:-1}"
FALLBACK_COUNT=0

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
if [ "$BOOTSTRAP_STAGE" != "stage0" ] && [ "$BOOTSTRAP_STAGE" != "stage1" ]; then
    error "invalid VELA_BOOTSTRAP_STAGE='$BOOTSTRAP_STAGE' (expected stage0 or stage1)"
fi

if [ ! -x "$BOOTSTRAP_COMPILER" ]; then
    error "bootstrap compiler not found/executable: $BOOTSTRAP_COMPILER"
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

    LC_ALL=C awk -v triple="$TARGET_TRIPLE" -v datalayout="$TARGET_DATALAYOUT" '
    {
        gsub(/\\"/, "\"")
        gsub(/\\\{/, "{")
        gsub(/\\\}/, "}")
        gsub(/i64[[:space:]]+,/, "i64 0,")
        gsub(/i64[[:space:]]+\)/, "i64 0)")
    }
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

ll_has_definitions() {
    local ll="$1"
    [ -s "$ll" ] || return 1
    grep -q '^define ' "$ll"
}

ll_has_expected_symbols() {
    local src="$1"
    local ll="$2"
    ll_has_definitions "$ll" || return 1
    case "$src" in
        */src/types/types.vl)
            grep -q '^define .*@compatible(' "$ll" &&
            grep -q '^define .*@Type\.Prim()' "$ll"
            ;;
        */src/lexer/lexer.vl)
            grep -q '^define .*@Lexer\.tokenize(' "$ll" &&
            grep -q '^define .*@Lexer\.next_token(' "$ll"
            ;;
        */src/codegen/codegen.vl)
            grep -q '^define .*@Emitter\.emit_file(' "$ll"
            ;;
        */src/codegen/expr.vl)
            grep -q '^define .*@Emitter\.emit_expr(' "$ll"
            ;;
        *)
            return 0
            ;;
    esac
}

source_has_fn_bodies() {
    local src="$1"
    grep -Eq '^[[:space:]]*(pub[[:space:]]+)?fn[[:space:]][^{]*\{' "$src"
}

collect_module_decl_manifest() {
    local manifest="$BUILD_DIR/.module_decls.tsv"
    : > "$manifest"
    for ll in "$BUILD_DIR"/*.ll; do
        [ -f "$ll" ] || continue
        LC_ALL=C awk '
        /^(define|declare)[[:space:]]/ {
            if ($0 ~ /^(define|declare)[[:space:]]+(internal|private)[[:space:]]+/) {
                next
            }
            if (match($0, /@[^ (]+\(/) == 0) {
                next
            }
            sym = substr($0, RSTART + 1, RLENGTH - 2)
            decl = $0
            if ($1 == "define") {
                priority = 0
                sub(/[[:space:]]*\{[[:space:]]*$/, "", decl)
                sub(/^define[[:space:]]+linkonce_odr[[:space:]]+/, "declare ", decl)
                sub(/^define[[:space:]]+/, "declare ", decl)
                split(decl, parts, /\(/)
                prefix = parts[1]
                args = substr(decl, length(prefix) + 2)
                sub(/\).*/, "", args)
                out = ""
                if (args != "") {
                    n = split(args, fields, /,[[:space:]]*/)
                    for (i = 1; i <= n; i = i + 1) {
                        arg = fields[i]
                        gsub(/^[[:space:]]+|[[:space:]]+$/, "", arg)
                        sub(/[[:space:]]+%[^,]+$/, "", arg)
                        if (out != "") {
                            out = out ", "
                        }
                        out = out arg
                    }
                }
                decl = prefix "(" out ")"
            } else {
                priority = 1
                sub(/[[:space:]]*;.*$/, "", decl)
            }
            while (sub(/^declare[[:space:]]+(dso_local|local_unnamed_addr|unnamed_addr|external|extern_weak|weak|weak_odr|linkonce|linkonce_odr|available_externally|common)[[:space:]]+/, "declare ", decl)) {}
            print sym "\t" priority "\t" decl
        }
        ' "$ll" >> "$manifest"
    done
    LC_ALL=C sort -t "$(printf '\t')" -k1,1 -k2,2n "$manifest" | LC_ALL=C awk -F '\t' '
    !seen[$1]++ {
        print $1 "\t" $3
    }
    ' > "$manifest.tmp"
    mv "$manifest.tmp" "$manifest"
}

inject_cross_module_decls() {
    local manifest="$BUILD_DIR/.module_decls.tsv"
    local ll=""
    local tmp=""
    local mod=""
    [ -f "$manifest" ] || return
    for mod in "${SOURCES[@]}"; do
        ll="$BUILD_DIR/${mod//\//_}.ll"
        [ -f "$ll" ] || continue
        tmp="$BUILD_DIR/.$(basename "$ll").tmp"

        LC_ALL=C awk -v manifestfile="$manifest" '
        BEGIN {
            n_manifest = 0
            while ((getline mline < manifestfile) > 0) {
                idx = index(mline, "\t")
                if (idx > 0) {
                    msym = substr(mline, 1, idx - 1)
                    mdecl = substr(mline, idx + 1)
                    manifest_sym[n_manifest] = msym
                    manifest_decl[n_manifest] = mdecl
                    manifest_by_sym[msym] = mdecl
                    n_manifest++
                }
            }
        }

        /^define[[:space:]]/ {
            if (match($0, /@[^ (]+\(/)) {
                sym = substr($0, RSTART + 1, RLENGTH - 2)
                defined[sym] = 1
                seen[sym] = 1
            }
            print
            next
        }

        /^declare[[:space:]]/ {
            if (match($0, /@[^ (]+\(/)) {
                sym = substr($0, RSTART + 1, RLENGTH - 2)
                if (sym in seen) {
                    next
                }
                if (sym in manifest_by_sym && $0 != manifest_by_sym[sym]) {
                    print manifest_by_sym[sym]
                } else {
                    print
                }
                seen[sym] = 1
            } else {
                print
            }
            next
        }

        { print }

        END {
            for (i = 0; i < n_manifest; i++) {
                s = manifest_sym[i]
                if (!(s in seen)) {
                    print manifest_decl[i]
                }
            }
        }
        ' "$ll" > "$tmp"
        mv "$tmp" "$ll"
    done
}

switch_bootstrap_to_stage0() {
    local why="$1"
    if [ "$BOOTSTRAP_STAGE" = "stage0" ]; then
        return
    fi
    if [ ! -x "$DEFAULT_VELAC0" ]; then
        error "cannot switch to stage0 bootstrap: missing $DEFAULT_VELAC0"
    fi
    warn "$why; switching bootstrap compiler to velac0 for this build"
    BOOTSTRAP_STAGE="stage0"
    BOOTSTRAP_COMPILER="$DEFAULT_VELAC0"
    BOOTSTRAP_LABEL="velac0"
}

probe_stage1_compiler_health() {
    if [ "$BOOTSTRAP_STAGE" != "stage1" ]; then
        return
    fi
    local probe_src="src/main.vl"
    local probe_ll="$BUILD_DIR/.stage1_health_probe.ll"
    if (cd "$SCRIPT_DIR" && "$BOOTSTRAP_COMPILER" "$probe_src" > "$probe_ll"); then
        normalize_ll_target "$probe_ll"
        if ll_has_definitions "$probe_ll"; then
            rm -f "$probe_ll"
            return
        fi
    fi
    rm -f "$probe_ll"
    if [ "$AUTO_STAGE0_BOOTSTRAP" = "1" ]; then
        switch_bootstrap_to_stage0 "stage1 compiler health probe failed"
        return
    fi
    warn "stage1 compiler health probe failed; continuing strict stage1 build"
}

compile_vl_to_ll() {
    local src="$1"
    local ll="$2"
    local src_arg="$src"
    local run_dir="$SCRIPT_DIR"
    local stage1_retries="${VELA_STAGE1_RETRIES:-20}"
    local rc=0
    local stderr_log=""
    if [[ "$src" == "$SRC_DIR/"* ]]; then
        src_arg="src/${src#$SRC_DIR/}"
    fi
    if [ "$BOOTSTRAP_STAGE" = "stage1" ]; then
        local attempt=1
        while [ "$attempt" -le "$stage1_retries" ]; do
            stderr_log="$BUILD_DIR/.$(basename "$ll").attempt${attempt}.stderr.log"
            rm -f "$stderr_log"
            if (cd "$run_dir" && "$BOOTSTRAP_COMPILER" "$src_arg" > "$ll" 2> "$stderr_log"); then
                rc=0
                normalize_ll_target "$ll"
                if ll_has_expected_symbols "$src" "$ll" || ! source_has_fn_bodies "$src"; then
                    rm -f "$stderr_log"
                    return
                fi
                warn "  ${BOOTSTRAP_LABEL} produced incomplete IR for ${src}"
            else
                rc=$?
            fi
            if [ -s "$stderr_log" ]; then
                warn "  ${BOOTSTRAP_LABEL} stderr tail for ${src}:"
                tail -n 120 "$stderr_log" >&2
            fi
            rm -f "$stderr_log"
            if [ "$attempt" -lt "$stage1_retries" ]; then
                warn "  ${BOOTSTRAP_LABEL} failed for ${src} (exit ${rc}), retry ${attempt}/${stage1_retries}"
            fi
            attempt=$((attempt + 1))
        done

        if { [ "$ALLOW_STAGE0_FALLBACK" = "1" ] || [ "$AUTO_STAGE0_BOOTSTRAP" = "1" ]; } && [ -x "$DEFAULT_VELAC0" ]; then
            switch_bootstrap_to_stage0 "${BOOTSTRAP_LABEL} failed for ${src}"
            local ft_args=""
            if [ -f "$FUNC_TYPES_TSV" ]; then
                ft_args="--func-types $FUNC_TYPES_TSV"
            fi
            "$DEFAULT_VELAC0" -o "$ll" -emit llvm-ir $ft_args "$src"
            normalize_ll_target "$ll"
            FALLBACK_COUNT=$((FALLBACK_COUNT + 1))
            return
        fi
        error "bootstrap compile failed for $src with $BOOTSTRAP_COMPILER"
    else
        local ft_args=""
        if [ -f "$FUNC_TYPES_TSV" ]; then
            ft_args="--func-types $FUNC_TYPES_TSV"
        fi
        "$BOOTSTRAP_COMPILER" -o "$ll" -emit llvm-ir $ft_args "$src"
        normalize_ll_target "$ll"
    fi
}

# Create build directory
mkdir -p "$BUILD_DIR"
probe_stage1_compiler_health

info "Target triple: $TARGET_TRIPLE"
info "Bootstrap compiler: $BOOTSTRAP_COMPILER ($BOOTSTRAP_STAGE)"
if [ "$BOOTSTRAP_STAGE" = "stage1" ] && [ "$ALLOW_STAGE0_FALLBACK" = "1" ]; then
    info "Stage0 fallback enabled for failed stage1 compilations"
fi
if [ "$BOOTSTRAP_STAGE" = "stage1" ] && [ "$AUTO_STAGE0_BOOTSTRAP" = "1" ]; then
    info "Auto stage0 bootstrap enabled when stage1 health probe fails"
fi
if [ -n "$TARGET_DATALAYOUT" ]; then
    info "Target datalayout override enabled"
fi

# Source files in compilation order (dependencies first).
# Each entry is "subdir/basename" relative to $SRC_DIR.
# Modules within a phase are ordered so the core struct file comes first.

# --- stdlib0 modules (compiled by bootstrap compiler, linked before compiler sources) ---
STDLIB_SOURCES=(
)

# --- Hand-written LLVM IR runtime files (no bootstrap compilation) ---
RUNTIME_LL=(
    "runtime/entry"
    "runtime/runtime_shims"
    "runtime/platform"
    "runtime/args"
    "runtime/intrinsics"
    "runtime/panic_shims"
    "runtime/string_ops"
    "runtime/token_ctor_shims"
    "runtime/enum_codec_shims"
    "mem/arena_shims"
    "string/string_shims"
    "collections/list"
    "collections/map"
    "io/io"
)

# --- Runtime .vl files (compiled by velac0, replacing hand-written .ll) ---
RUNTIME_VL=(
    "runtime/option_result"
    "hash/hash_shims"
)

# --- Runtime .vl files requiring --runtime-abi (i64 ABI for pub functions) ---
RUNTIME_VL_ABI=(
    "mem/alloc"
    "runtime/libc"
)

# --- Compiler sources ---
SOURCES=(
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

# Step 1a: Compile stdlib0 .vl files to .ll using the bootstrap compiler
info "Compiling stdlib0 sources to LLVM IR..."
for mod in "${STDLIB_SOURCES[@]-}"; do
    [ -z "$mod" ] && continue
    src="$STDLIB_DIR/${mod}.vl"
    flat="stdlib0_${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"

    if [ ! -f "$src" ]; then
        error "stdlib0 source file not found: $src"
    fi

    info "  ${BOOTSTRAP_LABEL}: stdlib0/${mod}.vl → ${flat}.ll"
    compile_vl_to_ll "$src" "$ll"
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

# Step 1b2: Compile runtime .vl files to .ll using velac0
info "Compiling runtime .vl files..."
for mod in "${RUNTIME_VL[@]}"; do
    src="$STDLIB_DIR/${mod}.vl"
    flat="stdlib0_${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"

    if [ ! -f "$src" ]; then
        error "Runtime .vl file not found: $src"
    fi

    info "  compile: stdlib0/${mod}.vl → ${flat}.ll"
    $DEFAULT_VELAC0 "$src" > "$ll" 2>/dev/null || $DEFAULT_VELAC0 "$src" > "$ll"
    normalize_ll_target "$ll"
done

# Step 1b3: Compile runtime .vl files with --runtime-abi (i64 ABI for pub functions)
info "Compiling runtime .vl files (runtime ABI)..."
for mod in "${RUNTIME_VL_ABI[@]}"; do
    src="$STDLIB_DIR/${mod}.vl"
    flat="stdlib0_${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"

    if [ ! -f "$src" ]; then
        error "Runtime .vl file not found: $src"
    fi

    info "  compile: stdlib0/${mod}.vl → ${flat}.ll (--runtime-abi)"
    $DEFAULT_VELAC0 --runtime-abi "$src" > "$ll" 2>/dev/null || $DEFAULT_VELAC0 --runtime-abi "$src" > "$ll"
    normalize_ll_target "$ll"
done

# Step 1c: Generate cross-module function type manifest for accurate call-site types
FUNC_TYPES_TSV="$BUILD_DIR/.func_types.tsv"
info "Generating cross-module function types..."
_all_vl_sources=()
for mod in "${SOURCES[@]}"; do
    _all_vl_sources+=("$SRC_DIR/${mod}.vl")
done
for mod in "${STDLIB_SOURCES[@]-}"; do
    [ -z "$mod" ] && continue
    _all_vl_sources+=("$STDLIB_DIR/${mod}.vl")
done
# Include token/token.vl for type info (compiled separately via shims)
_all_vl_sources+=("$SRC_DIR/token/token.vl")
python3 "$SCRIPT_DIR/scripts/gen_func_types.py" "${_all_vl_sources[@]}" > "$FUNC_TYPES_TSV"
unset _all_vl_sources

# Step 1d: Compile compiler .vl sources to .ll using the bootstrap compiler
info "Compiling Vela sources to LLVM IR..."
for mod in "${SOURCES[@]}"; do
    src="$SRC_DIR/${mod}.vl"
    # Flatten subdir/file to subdir_file to avoid collisions in build/
    flat="${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"

    if [ ! -f "$src" ]; then
        error "Source file not found: $src"
    fi

    if [ "$BOOTSTRAP_STAGE" = "stage1" ] && [ "$FREEZE_STAGE1_CODEGEN" = "1" ]; then
        if [ -f "$ll" ] && { ll_has_expected_symbols "$src" "$ll" || ! source_has_fn_bodies "$src"; }; then
            info "  reuse seeded ${flat}.ll"
            continue
        fi
        seed_ll="$SEED_IR_DIR/${flat}.ll"
        if [ -f "$seed_ll" ] && { ll_has_expected_symbols "$src" "$seed_ll" || ! source_has_fn_bodies "$src"; }; then
            info "  copy seed_ir/${flat}.ll"
            cp "$seed_ll" "$ll"
            normalize_ll_target "$ll"
            continue
        fi
    fi

    info "  ${BOOTSTRAP_LABEL}: ${mod}.vl → ${flat}.ll"
    compile_vl_to_ll "$src" "$ll"
done

# Step 1e: Inject cross-module declarations so per-module llc has full symbol prototypes
collect_module_decl_manifest
inject_cross_module_decls

# Step 2: Compile all .ll files to .o using llc (stdlib0 + runtime + compiler)
info "Assembling LLVM IR to object files..."

# stdlib0 .vl-compiled modules
for mod in "${STDLIB_SOURCES[@]-}"; do
    [ -z "$mod" ] && continue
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

# Compiled runtime .vl files
for mod in "${RUNTIME_VL[@]}"; do
    flat="stdlib0_${mod//\//_}"
    ll="$BUILD_DIR/${flat}.ll"
    obj="$BUILD_DIR/${flat}.o"

    info "  llc: ${flat}.ll → ${flat}.o"
    llc -mtriple="$TARGET_TRIPLE" -filetype=obj -relocation-model=pic "$ll" -o "$obj"
done

# Compiled runtime .vl files (runtime ABI)
for mod in "${RUNTIME_VL_ABI[@]}"; do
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
for mod in "${STDLIB_SOURCES[@]-}"; do
    [ -z "$mod" ] && continue
    flat="stdlib0_${mod//\//_}"
    OBJECTS+=("$BUILD_DIR/${flat}.o")
done

# Runtime .ll objects
for mod in "${RUNTIME_LL[@]}"; do
    flat="stdlib0_${mod//\//_}"
    OBJECTS+=("$BUILD_DIR/${flat}.o")
done

# Compiled runtime .vl objects
for mod in "${RUNTIME_VL[@]}"; do
    flat="stdlib0_${mod//\//_}"
    OBJECTS+=("$BUILD_DIR/${flat}.o")
done

# Compiled runtime .vl objects (runtime ABI)
for mod in "${RUNTIME_VL_ABI[@]}"; do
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
    if [ "$FALLBACK_COUNT" -gt 0 ]; then
        warn "Used stage0 fallback for $FALLBACK_COUNT module(s)"
    fi
    ls -lh "$OUTPUT"
else
    error "Build failed — output binary not found"
fi
