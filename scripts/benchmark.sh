#!/usr/bin/env bash
# benchmark.sh — Binary size and compilation time benchmarks for Vela.
# Usage: ./scripts/benchmark.sh [--docker]
#   --docker: Run inside Docker (Linux ARM64) instead of native macOS.
#
# Output: tmp/bench/results.txt (human-readable) + tmp/bench/results.csv
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

BENCH_DIR="$ROOT/scripts/bench"
OUT="$ROOT/tmp/bench"
mkdir -p "$OUT"

DOCKER_MODE=false
if [[ "${1:-}" == "--docker" ]]; then
    DOCKER_MODE=true
fi

# Colors
RED='\033[0;31m'; GREEN='\033[0;32m'; CYAN='\033[0;36m'; NC='\033[0m'

log() { printf "${CYAN}[bench]${NC} %s\n" "$1"; }
ok()  { printf "${GREEN}  ✓${NC} %s\n" "$1"; }
err() { printf "${RED}  ✗${NC} %s\n" "$1"; }

# CSV header
CSV="$OUT/results.csv"
echo "category,name,platform,opt_level,metric,value,unit" > "$CSV"
csv() { echo "$1,$2,$3,$4,$5,$6,$7" >> "$CSV"; }

RESULTS="$OUT/results.txt"
: > "$RESULTS"
out() { echo "$1" | tee -a "$RESULTS"; }

# Detect platform
if $DOCKER_MODE; then
    PLATFORM="linux-arm64"
    CC="clang"
else
    PLATFORM="$(uname -s)-$(uname -m)"
    CC="clang"
fi

out "═══════════════════════════════════════════════════════════════"
out " Vela Binary Size & Performance Benchmarks"
out " Platform: $PLATFORM"
out " Date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
out "═══════════════════════════════════════════════════════════════"
out ""

# ─────────────────────────────────────────────────
# Section 1: Vela Compiler Binary Sizes
# ─────────────────────────────────────────────────
out "┌─────────────────────────────────────────────────────────────┐"
out "│ 1. COMPILER BINARY SIZES                                   │"
out "└─────────────────────────────────────────────────────────────┘"

measure_binary() {
    local name="$1" path="$2"
    if [[ -f "$path" ]]; then
        local size
        size=$(wc -c < "$path" | tr -d ' ')
        local size_kb=$((size / 1024))
        out "  $name: ${size_kb} KB ($size bytes)"
        csv "compiler" "$name" "$PLATFORM" "-" "binary_size" "$size" "bytes"
    else
        out "  $name: NOT BUILT"
    fi
}

# Build velac1 if needed
if [[ -f "bazel-bin/bootstrap/stage1/velac1" ]]; then
    measure_binary "velac1 (stage1)" "bazel-bin/bootstrap/stage1/velac1"
else
    log "Building velac1..."
    bazel build //bootstrap/stage1:velac1 2>/dev/null
    measure_binary "velac1 (stage1)" "bazel-bin/bootstrap/stage1/velac1"
fi

# Check for stripped version
if command -v strip >/dev/null 2>&1 && [[ -f "bazel-bin/bootstrap/stage1/velac1" ]]; then
    cp "bazel-bin/bootstrap/stage1/velac1" "$OUT/velac1_stripped"
    strip "$OUT/velac1_stripped" 2>/dev/null || true
    measure_binary "velac1 (stripped)" "$OUT/velac1_stripped"
fi

out ""

# ─────────────────────────────────────────────────
# Section 2: C Benchmark Binary Sizes
# ─────────────────────────────────────────────────
out "┌─────────────────────────────────────────────────────────────┐"
out "│ 2. C BENCHMARK BINARY SIZES (clang)                        │"
out "└─────────────────────────────────────────────────────────────┘"

C_BENCHMARKS=(bench_loops bench_structs bench_heap)

for opt in O0 O2 Os Oz; do
    out "  --- -$opt ---"
    for bench in "${C_BENCHMARKS[@]}"; do
        src="$BENCH_DIR/${bench}.c"
        bin="$OUT/${bench}_${opt}"

        if $CC "-$opt" -o "$bin" "$src" 2>/dev/null; then
            size=$(wc -c < "$bin" | tr -d ' ')
            size_kb=$((size / 1024))
            out "    ${bench}: ${size_kb} KB ($size bytes)"
            csv "c_binary" "$bench" "$PLATFORM" "$opt" "binary_size" "$size" "bytes"

            # Stripped size
            stripped="$OUT/${bench}_${opt}_stripped"
            cp "$bin" "$stripped"
            strip "$stripped" 2>/dev/null || true
            ssize=$(wc -c < "$stripped" | tr -d ' ')
            ssize_kb=$((ssize / 1024))
            out "    ${bench} (stripped): ${ssize_kb} KB ($ssize bytes)"
            csv "c_binary" "${bench}_stripped" "$PLATFORM" "$opt" "binary_size" "$ssize" "bytes"
        else
            err "    ${bench}: FAILED TO COMPILE"
        fi
    done
done
out ""

# ─────────────────────────────────────────────────
# Section 3: C → LLVM IR → Object Size (Cross-target)
# ─────────────────────────────────────────────────
out "┌─────────────────────────────────────────────────────────────┐"
out "│ 3. CROSS-TARGET OBJECT SIZES (LLVM IR → .o)                │"
out "└─────────────────────────────────────────────────────────────┘"

# Generate LLVM IR from C benchmarks
for bench in "${C_BENCHMARKS[@]}"; do
    src="$BENCH_DIR/${bench}.c"
    ir="$OUT/${bench}.ll"
    $CC -S -emit-llvm -O2 -o "$ir" "$src" 2>/dev/null || true
done

# Cross-compile with LLC to multiple targets
TARGETS=(
    "aarch64:aarch64-unknown-linux-gnu:ARM64"
    "x86-64:x86_64-unknown-linux-gnu:x86-64"
    "wasm32:wasm32-unknown-unknown:WASM32"
)

# Check if we have avr and riscv support
if command -v llc >/dev/null 2>&1; then
    LLC_CMD="llc"
elif [[ -f "/usr/local/bin/llc" ]]; then
    LLC_CMD="/usr/local/bin/llc"
elif [[ -f "/usr/bin/llc-22" ]]; then
    LLC_CMD="llc-22"
else
    LLC_CMD=""
fi

if [[ -n "$LLC_CMD" ]]; then
    # Check which targets LLC supports
    supported=$($LLC_CMD --version 2>&1 | grep -i "registered targets" -A 200 | grep -oE '^\s+\S+' || true)
    if echo "$supported" | grep -q "avr"; then
        TARGETS+=("avr:avr-unknown-unknown:AVR-8bit")
    fi
    if echo "$supported" | grep -q "riscv32"; then
        TARGETS+=("riscv32:riscv32-unknown-unknown-elf:RISC-V32")
    fi
    if echo "$supported" | grep -q "riscv64"; then
        TARGETS+=("riscv64:riscv64-unknown-unknown-elf:RISC-V64")
    fi

    for target_spec in "${TARGETS[@]}"; do
        IFS=: read -r arch triple label <<< "$target_spec"
        out "  --- $label ($triple) ---"
        for bench in "${C_BENCHMARKS[@]}"; do
            ir="$OUT/${bench}.ll"
            obj="$OUT/${bench}_${arch}.o"
            if [[ -f "$ir" ]]; then
                if $LLC_CMD -mtriple="$triple" -filetype=obj -O2 -o "$obj" "$ir" 2>/dev/null; then
                    size=$(wc -c < "$obj" | tr -d ' ')
                    out "    ${bench}.o: $size bytes"
                    csv "cross_obj" "$bench" "$label" "O2" "object_size" "$size" "bytes"
                else
                    out "    ${bench}.o: LLC FAILED for $triple"
                fi
            fi
        done
    done
else
    out "  LLC not available — skipping cross-target object sizes"
    out "  (Run with --docker to use LLVM 22 in container)"
fi
out ""

# ─────────────────────────────────────────────────
# Section 4: Vela Compilation Speed
# ─────────────────────────────────────────────────
out "┌─────────────────────────────────────────────────────────────┐"
out "│ 4. VELA COMPILATION SPEED (velac1)                         │"
out "└─────────────────────────────────────────────────────────────┘"

VELAC1="bazel-bin/bootstrap/stage1/velac1"
if [[ ! -x "$VELAC1" ]]; then
    log "velac1 not found, building..."
    bazel build //bootstrap/stage1:velac1 2>/dev/null
fi

if [[ -x "$VELAC1" ]]; then
    # Representative test files (small to large)
    TEST_FILES=(
        "bootstrap/tests/stage2/t401_lexer.vl"
        "bootstrap/tests/stage2/t405_checker.vl"
        "bootstrap/tests/stage2/t443_arena_bump.vl"
        "bootstrap/tests/stage2/t446_sync_primitives.vl"
        "bootstrap/tests/stage2/t441_seccomp_rules.vl"
    )

    # Larger source files for throughput measurement
    SRC_FILES=(
        "bootstrap/stage2/src/parser/parser.vl"
        "bootstrap/stage2/src/checker/checker.vl"
        "bootstrap/stage2/src/codegen/codegen.vl"
        "bootstrap/stage2/src/types/types.vl"
    )

    out "  --- Test Files (individual) ---"
    for f in "${TEST_FILES[@]}"; do
        if [[ -f "$f" ]]; then
            name=$(basename "$f")
            lines=$(wc -l < "$f" | tr -d ' ')

            # Time 5 runs, take median
            times=()
            for i in $(seq 1 5); do
                t0=$(python3 -c 'import time; print(time.time())')
                "$VELAC1" "$f" -o "$OUT/bench_out.ll" 2>/dev/null || true
                t1=$(python3 -c 'import time; print(time.time())')
                ms=$(python3 -c "print(int(($t1 - $t0) * 1000))")
                times+=("$ms")
            done
            # Sort and take median
            sorted=($(printf '%s\n' "${times[@]}" | sort -n))
            median="${sorted[2]}"
            out "    ${name} (${lines} LOC): ${median}ms"
            csv "compile_time" "$name" "$PLATFORM" "-" "compile_ms" "$median" "ms"
            csv "compile_time" "$name" "$PLATFORM" "-" "loc" "$lines" "lines"
        fi
    done

    out ""
    out "  --- Source Files (throughput) ---"
    for f in "${SRC_FILES[@]}"; do
        if [[ -f "$f" ]]; then
            name=$(basename "$f")
            lines=$(wc -l < "$f" | tr -d ' ')

            times=()
            for i in $(seq 1 5); do
                t0=$(python3 -c 'import time; print(time.time())')
                "$VELAC1" "$f" -o "$OUT/bench_out.ll" 2>/dev/null || true
                t1=$(python3 -c 'import time; print(time.time())')
                ms=$(python3 -c "print(int(($t1 - $t0) * 1000))")
                times+=("$ms")
            done
            sorted=($(printf '%s\n' "${times[@]}" | sort -n))
            median="${sorted[2]}"
            loc_per_sec=$((lines * 1000 / (median > 0 ? median : 1)))
            out "    ${name} (${lines} LOC): ${median}ms (${loc_per_sec} LOC/s)"
            csv "compile_time" "$name" "$PLATFORM" "-" "compile_ms" "$median" "ms"
            csv "compile_time" "$name" "$PLATFORM" "-" "loc" "$lines" "lines"
            csv "compile_time" "$name" "$PLATFORM" "-" "throughput" "$loc_per_sec" "LOC/s"
        fi
    done

    out ""
    out "  --- Full stage2 batch compilation ---"
    src_count=$(find bootstrap/stage2/src -name '*.vl' | wc -l | tr -d ' ')
    total_lines=$(find bootstrap/stage2/src -name '*.vl' -exec cat {} + | wc -l | tr -d ' ')
    t0=$(python3 -c 'import time; print(time.time())')
    find bootstrap/stage2/src -name '*.vl' | while read -r f; do
        "$VELAC1" "$f" -o "$OUT/bench_out.ll" 2>/dev/null || true
    done
    t1=$(python3 -c 'import time; print(time.time())')
    total_ms=$(python3 -c "print(int(($t1 - $t0) * 1000))")
    avg_ms=$((total_ms / (src_count > 0 ? src_count : 1)))
    total_loc_per_sec=$((total_lines * 1000 / (total_ms > 0 ? total_ms : 1)))
    out "    ${src_count} files, ${total_lines} LOC: ${total_ms}ms total (${avg_ms}ms avg, ${total_loc_per_sec} LOC/s)"
    csv "compile_time" "full_stage2" "$PLATFORM" "-" "total_ms" "$total_ms" "ms"
    csv "compile_time" "full_stage2" "$PLATFORM" "-" "file_count" "$src_count" "files"
    csv "compile_time" "full_stage2" "$PLATFORM" "-" "total_loc" "$total_lines" "lines"
    csv "compile_time" "full_stage2" "$PLATFORM" "-" "avg_ms" "$avg_ms" "ms/file"
    csv "compile_time" "full_stage2" "$PLATFORM" "-" "throughput" "$total_loc_per_sec" "LOC/s"
else
    out "  velac1 not available — skipping compilation speed tests"
fi
out ""

# ─────────────────────────────────────────────────
# Section 5: Generated IR Size
# ─────────────────────────────────────────────────
out "┌─────────────────────────────────────────────────────────────┐"
out "│ 5. GENERATED LLVM IR SIZE (velac1 output)                  │"
out "└─────────────────────────────────────────────────────────────┘"

if [[ -x "$VELAC1" ]]; then
    for f in "${TEST_FILES[@]}" "${SRC_FILES[@]}"; do
        if [[ -f "$f" ]]; then
            name=$(basename "$f")
            ir_out="$OUT/${name%.vl}.ll"
            "$VELAC1" "$f" -o "$ir_out" 2>/dev/null || true
            if [[ -f "$ir_out" ]]; then
                src_lines=$(wc -l < "$f" | tr -d ' ')
                ir_lines=$(wc -l < "$ir_out" | tr -d ' ')
                ir_bytes=$(wc -c < "$ir_out" | tr -d ' ')
                ratio=$((ir_lines * 100 / (src_lines > 0 ? src_lines : 1)))
                out "    ${name}: ${src_lines} → ${ir_lines} IR lines (${ratio}% expansion, ${ir_bytes} bytes)"
                csv "ir_size" "$name" "$PLATFORM" "-" "src_lines" "$src_lines" "lines"
                csv "ir_size" "$name" "$PLATFORM" "-" "ir_lines" "$ir_lines" "lines"
                csv "ir_size" "$name" "$PLATFORM" "-" "ir_bytes" "$ir_bytes" "bytes"
                csv "ir_size" "$name" "$PLATFORM" "-" "expansion_pct" "$ratio" "percent"
            fi
        fi
    done
fi
out ""

# ─────────────────────────────────────────────────
# Section 6: C Compilation Speed (for comparison)
# ─────────────────────────────────────────────────
out "┌─────────────────────────────────────────────────────────────┐"
out "│ 6. C COMPILATION SPEED (clang, for comparison)             │"
out "└─────────────────────────────────────────────────────────────┘"

for bench in "${C_BENCHMARKS[@]}"; do
    src="$BENCH_DIR/${bench}.c"
    lines=$(wc -l < "$src" | tr -d ' ')

    for opt in O0 O2; do
        times=()
        for i in $(seq 1 5); do
            t0=$(python3 -c 'import time; print(time.time())')
            $CC "-$opt" -o "$OUT/bench_c_out" "$src" 2>/dev/null
            t1=$(python3 -c 'import time; print(time.time())')
            ms=$(python3 -c "print(int(($t1 - $t0) * 1000))")
            times+=("$ms")
        done
        sorted=($(printf '%s\n' "${times[@]}" | sort -n))
        median="${sorted[2]}"
        out "    ${bench}.c (${lines} LOC, -$opt): ${median}ms"
        csv "c_compile" "$bench" "$PLATFORM" "$opt" "compile_ms" "$median" "ms"
    done
done
out ""

out "═══════════════════════════════════════════════════════════════"
out " Results saved to: $OUT/results.txt"
out " CSV data saved to: $OUT/results.csv"
out "═══════════════════════════════════════════════════════════════"
