#!/usr/bin/env bash
# vela_vs_all.sh — Compare Vela LLVM IR object sizes against C/C++/Rust.
# Runs in Docker (needs LLVM 22 LLC + Rust toolchain).
set -euo pipefail
mkdir -p tmp/bench

# Install Rust if needed
if ! command -v rustc >/dev/null 2>&1; then
    echo "[setup] Installing Rust..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain 1.85.0 --profile minimal 2>/dev/null
    export PATH="$HOME/.cargo/bin:$PATH"
fi

VELAC1=bazel-bin/bootstrap/stage1/velac1
OUT=tmp/bench
BENCH=scripts/bench

# Build velac1 if needed
if [ ! -x "$VELAC1" ]; then
    echo "[setup] Building velac1..."
    bazel build //bootstrap/stage1:velac1 --disk_cache= 2>/dev/null
fi

echo "═══════════════════════════════════════════════════════════════"
echo " VELA vs C vs C++ vs Rust — LLVM IR Object Size Comparison"
echo " Platform: $(uname -m), LLVM $(llc --version 2>&1 | head -2 | tail -1 | tr -s ' ')"
echo "═══════════════════════════════════════════════════════════════"
echo ""

TARGETS="aarch64-unknown-linux-gnu:ARM64 x86_64-unknown-linux-gnu:x86-64 wasm32-unknown-unknown:WASM32 avr-unknown-unknown:AVR"

for bench in loops structs heap; do
    echo "── $bench ──"
    printf "  %-18s" "Language"
    for tp in $TARGETS; do
        label=$(echo "$tp" | cut -d: -f2)
        printf " %8s" "$label"
    done
    echo ""

    # Vela → LLVM IR
    "$VELAC1" "$BENCH/bench_${bench}.vl" > "$OUT/vl.ll" 2>/dev/null || true
    printf "  %-18s" "Vela"
    for tp in $TARGETS; do
        triple=$(echo "$tp" | cut -d: -f1)
        if llc -mtriple="$triple" -filetype=obj -O2 -o "$OUT/obj.o" "$OUT/vl.ll" 2>/dev/null; then
            s=$(wc -c < "$OUT/obj.o" | tr -d " ")
            printf " %7d B" "$s"
        else
            printf " %8s" "FAIL"
        fi
    done
    echo ""

    # C (nostd)
    clang -S -emit-llvm -O2 -o "$OUT/c.ll" "$BENCH/bench_${bench}_nostd.c" 2>/dev/null
    printf "  %-18s" "C (nostd)"
    for tp in $TARGETS; do
        triple=$(echo "$tp" | cut -d: -f1)
        if llc -mtriple="$triple" -filetype=obj -O2 -o "$OUT/obj.o" "$OUT/c.ll" 2>/dev/null; then
            s=$(wc -c < "$OUT/obj.o" | tr -d " ")
            printf " %7d B" "$s"
        else
            printf " %8s" "FAIL"
        fi
    done
    echo ""

    # C++ (nostd)
    clang++ -S -emit-llvm -O2 -std=c++17 -fno-exceptions -fno-rtti \
        -o "$OUT/cpp.ll" "$BENCH/bench_${bench}_nostd.cpp" 2>/dev/null
    printf "  %-18s" "C++ (nostd)"
    for tp in $TARGETS; do
        triple=$(echo "$tp" | cut -d: -f1)
        if llc -mtriple="$triple" -filetype=obj -O2 -o "$OUT/obj.o" "$OUT/cpp.ll" 2>/dev/null; then
            s=$(wc -c < "$OUT/obj.o" | tr -d " ")
            printf " %7d B" "$s"
        else
            printf " %8s" "FAIL"
        fi
    done
    echo ""

    # Rust (no_std)
    if rustc --emit=llvm-ir -C opt-level=2 -C panic=abort \
        -o "$OUT/rs.ll" "$BENCH/bench_${bench}_nostd.rs" 2>/dev/null && [ -f "$OUT/rs.ll" ]; then
        printf "  %-18s" "Rust (no_std)"
        for tp in $TARGETS; do
            triple=$(echo "$tp" | cut -d: -f1)
            if llc -mtriple="$triple" -filetype=obj -O2 -o "$OUT/obj.o" "$OUT/rs.ll" 2>/dev/null; then
                s=$(wc -c < "$OUT/obj.o" | tr -d " ")
                printf " %7d B" "$s"
            else
                printf " %8s" "FAIL"
            fi
        done
        echo ""
    else
        printf "  %-18s" "Rust (no_std)"
        for tp in $TARGETS; do printf " %8s" "—"; done
        echo ""
    fi

    echo ""
done

# Also show IR line counts for comparison
echo "═══════════════════════════════════════════════════════════════"
echo " LLVM IR Line Counts (source → IR expansion)"
echo "═══════════════════════════════════════════════════════════════"
echo ""
printf "  %-18s %8s %8s %8s\n" "Language" "loops" "structs" "heap"

for bench in loops structs heap; do
    "$VELAC1" "$BENCH/bench_${bench}.vl" > "$OUT/vl_${bench}.ll" 2>/dev/null || true
    clang -S -emit-llvm -O2 -o "$OUT/c_${bench}.ll" "$BENCH/bench_${bench}_nostd.c" 2>/dev/null
    clang++ -S -emit-llvm -O2 -std=c++17 -fno-exceptions -fno-rtti \
        -o "$OUT/cpp_${bench}.ll" "$BENCH/bench_${bench}_nostd.cpp" 2>/dev/null
    rustc --emit=llvm-ir -C opt-level=2 -C panic=abort \
        -o "$OUT/rs_${bench}.ll" "$BENCH/bench_${bench}_nostd.rs" 2>/dev/null || true
done

for lang in "Vela:vl" "C:c" "C++:cpp" "Rust:rs"; do
    label=$(echo "$lang" | cut -d: -f1)
    prefix=$(echo "$lang" | cut -d: -f2)
    printf "  %-18s" "$label"
    for bench in loops structs heap; do
        f="$OUT/${prefix}_${bench}.ll"
        if [ -f "$f" ]; then
            lines=$(wc -l < "$f" | tr -d " ")
            printf " %8d" "$lines"
        else
            printf " %8s" "—"
        fi
    done
    echo ""
done
echo ""

# Source line counts
echo "  Source LOC:"
for bench in loops structs heap; do
    vl=$(wc -l < "$BENCH/bench_${bench}.vl" | tr -d " ")
    c=$(wc -l < "$BENCH/bench_${bench}_nostd.c" | tr -d " ")
    cpp=$(wc -l < "$BENCH/bench_${bench}_nostd.cpp" | tr -d " ")
    rs=$(wc -l < "$BENCH/bench_${bench}_nostd.rs" | tr -d " ")
    printf "    %-10s Vela:%3d  C:%3d  C++:%3d  Rust:%3d\n" "$bench" "$vl" "$c" "$cpp" "$rs"
done
