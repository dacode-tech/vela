#!/usr/bin/env bash
# cross_lang_bench.sh — Cross-language binary size comparison in Docker.
# Builds C/C++/Rust (with and without stdlib) and compares sizes.
set -euo pipefail
mkdir -p tmp/bench

echo "═══════════════════════════════════════════════════════════════"
echo " CROSS-LANGUAGE BINARY SIZE COMPARISON (Linux ARM64, -O2)"
echo "═══════════════════════════════════════════════════════════════"

# Install Rust (minimal, takes ~30s)
if ! command -v rustc >/dev/null 2>&1; then
    echo "[setup] Installing Rust toolchain..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain 1.85.0 --profile minimal 2>/dev/null
    export PATH="$HOME/.cargo/bin:$PATH"
fi
echo "[setup] rustc: $(rustc --version)"
echo "[setup] clang: $(clang --version | head -1)"
echo ""

BENCH_DIR="scripts/bench"
OUT="tmp/bench"

for bench in loops structs heap; do
    echo "── $bench ──"

    # C with stdlib
    clang -O2 -o "$OUT/c_std" "$BENCH_DIR/bench_${bench}.c" 2>/dev/null
    s=$(wc -c < "$OUT/c_std" | tr -d " ")
    strip -o "$OUT/c_std_s" "$OUT/c_std"
    ss=$(wc -c < "$OUT/c_std_s" | tr -d " ")
    printf "  %-33s %8d B %8d B\n" "C (stdio)" "$s" "$ss"

    # C nostd
    clang -O2 -o "$OUT/c_nostd" "$BENCH_DIR/bench_${bench}_nostd.c" 2>/dev/null
    s=$(wc -c < "$OUT/c_nostd" | tr -d " ")
    strip -o "$OUT/c_nostd_s" "$OUT/c_nostd"
    ss=$(wc -c < "$OUT/c_nostd_s" | tr -d " ")
    printf "  %-33s %8d B %8d B\n" "C (nostd)" "$s" "$ss"

    # C++ with stdlib
    clang++ -O2 -std=c++17 -o "$OUT/cpp_std" "$BENCH_DIR/bench_${bench}.cpp" 2>/dev/null
    s=$(wc -c < "$OUT/cpp_std" | tr -d " ")
    strip -o "$OUT/cpp_std_s" "$OUT/cpp_std"
    ss=$(wc -c < "$OUT/cpp_std_s" | tr -d " ")
    printf "  %-33s %8d B %8d B\n" "C++ (iostream)" "$s" "$ss"

    # C++ nostd
    clang++ -O2 -std=c++17 -fno-exceptions -fno-rtti -o "$OUT/cpp_nostd" "$BENCH_DIR/bench_${bench}_nostd.cpp" 2>/dev/null
    s=$(wc -c < "$OUT/cpp_nostd" | tr -d " ")
    strip -o "$OUT/cpp_nostd_s" "$OUT/cpp_nostd"
    ss=$(wc -c < "$OUT/cpp_nostd_s" | tr -d " ")
    printf "  %-33s %8d B %8d B\n" "C++ (nostd)" "$s" "$ss"

    # Rust with std
    rustc -C opt-level=2 -o "$OUT/rs_std" "$BENCH_DIR/bench_${bench}.rs" 2>/dev/null
    s=$(wc -c < "$OUT/rs_std" | tr -d " ")
    strip -o "$OUT/rs_std_s" "$OUT/rs_std"
    ss=$(wc -c < "$OUT/rs_std_s" | tr -d " ")
    printf "  %-33s %8d B %8d B\n" "Rust (std)" "$s" "$ss"

    # Rust no_std (needs -nostartfiles on Linux since we provide our own main)
    if rustc -C opt-level=2 -C panic=abort -C link-args=-nostartfiles \
        -o "$OUT/rs_nostd" "$BENCH_DIR/bench_${bench}_nostd.rs" 2>/dev/null; then
        s=$(wc -c < "$OUT/rs_nostd" | tr -d " ")
        strip -o "$OUT/rs_nostd_s" "$OUT/rs_nostd"
        ss=$(wc -c < "$OUT/rs_nostd_s" | tr -d " ")
        printf "  %-33s %8d B %8d B\n" "Rust (no_std)" "$s" "$ss"
    else
        printf "  %-33s %8s   %8s\n" "Rust (no_std)" "FAIL" "—"
    fi

    echo ""
done

echo "═══════════════════════════════════════════════════════════════"
echo " CROSS-TARGET OBJECT SIZES — All Languages (LLVM IR → LLC)"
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

    # C
    clang -S -emit-llvm -O2 -o "$OUT/c.ll" "$BENCH_DIR/bench_${bench}_nostd.c" 2>/dev/null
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

    # C++
    clang++ -S -emit-llvm -O2 -std=c++17 -fno-exceptions -fno-rtti \
        -o "$OUT/cpp.ll" "$BENCH_DIR/bench_${bench}_nostd.cpp" 2>/dev/null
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

    # Rust (emit IR may fail for no_std, handle gracefully)
    if rustc --emit=llvm-ir -C opt-level=2 -C panic=abort \
        -o "$OUT/rs.ll" "$BENCH_DIR/bench_${bench}_nostd.rs" 2>/dev/null && [ -f "$OUT/rs.ll" ]; then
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
