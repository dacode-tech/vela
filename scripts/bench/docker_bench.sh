#!/usr/bin/env bash
# docker_bench.sh — Cross-target benchmark runner for Docker Linux ARM64.
set -e
mkdir -p tmp/bench

echo "=== LLVM TARGETS ==="
llc --version 2>&1 | grep -A200 "Registered Targets:" | head -50

echo ""
echo "=== C BENCHMARK CROSS-TARGET OBJECT SIZES ==="
for bench in bench_loops bench_structs bench_heap; do
    echo ""
    echo "--- $bench ---"
    clang -S -emit-llvm -O2 -o "tmp/bench/${bench}.ll" "scripts/bench/${bench}.c"

    for triple in \
        "aarch64-unknown-linux-gnu ARM64" \
        "x86_64-unknown-linux-gnu x86-64" \
        "wasm32-unknown-unknown WASM32" \
        "riscv32-unknown-unknown-elf RISC-V32" \
        "riscv64-unknown-unknown-elf RISC-V64" \
        "avr-unknown-unknown AVR-8bit"; do
        arch=$(echo "$triple" | cut -d' ' -f1)
        label=$(echo "$triple" | cut -d' ' -f2)
        obj="tmp/bench/${bench}_${label}.o"
        if llc -mtriple="$arch" -filetype=obj -O2 -o "$obj" "tmp/bench/${bench}.ll" 2>/dev/null; then
            size=$(wc -c < "$obj" | tr -d " ")
            printf "  %-10s %6d bytes\n" "$label:" "$size"
        else
            printf "  %-10s FAILED\n" "$label:"
        fi
    done
done

echo ""
echo "=== C BINARY SIZES (Linux ARM64, native) ==="
for bench in bench_loops bench_structs bench_heap; do
    for opt in O0 O2 Os; do
        bin="tmp/bench/${bench}_linux_${opt}"
        clang "-$opt" -o "$bin" "scripts/bench/${bench}.c" 2>/dev/null
        size=$(wc -c < "$bin" | tr -d " ")
        stripped="tmp/bench/${bench}_linux_${opt}_s"
        cp "$bin" "$stripped"
        strip "$stripped"
        ssize=$(wc -c < "$stripped" | tr -d " ")
        printf "  %-30s %6d bytes (stripped: %d)\n" "${bench} -$opt:" "$size" "$ssize"
    done
done

echo ""
echo "=== AVR-SIZED BENCHMARKS (8/16-bit types) ==="
echo "Comparing i64 vs i8/i16 object sizes on AVR target:"
echo ""
for bench in bench_loops bench_structs bench_heap; do
    src64="scripts/bench/${bench}.c"
    srcavr="scripts/bench/${bench}_avr.c"
    ir64="tmp/bench/${bench}_i64_avr.ll"
    iravr="tmp/bench/${bench}_i8i16_avr.ll"
    obj64="tmp/bench/${bench}_i64_avr.o"
    objavr="tmp/bench/${bench}_i8i16_avr.o"

    clang -S -emit-llvm -O2 -o "$ir64" "$src64" 2>/dev/null
    clang -S -emit-llvm -O2 -o "$iravr" "$srcavr" 2>/dev/null

    s64="FAIL"
    savr="FAIL"
    if llc -mtriple=avr-unknown-unknown -filetype=obj -O2 -o "$obj64" "$ir64" 2>/dev/null; then
        s64=$(wc -c < "$obj64" | tr -d " ")
    fi
    if llc -mtriple=avr-unknown-unknown -filetype=obj -O2 -o "$objavr" "$iravr" 2>/dev/null; then
        savr=$(wc -c < "$objavr" | tr -d " ")
    fi
    if [ "$s64" != "FAIL" ] && [ "$savr" != "FAIL" ]; then
        pct=$((savr * 100 / s64))
        printf "  %-16s i64: %6d bytes  i8/i16: %6d bytes  (%d%% of i64)\n" "$bench:" "$s64" "$savr" "$pct"
    else
        printf "  %-16s i64: %s  i8/i16: %s\n" "$bench:" "$s64" "$savr"
    fi
done

echo ""
echo "--- All targets with AVR-sized types ---"
for bench in bench_loops_avr bench_structs_avr bench_heap_avr; do
    clang -S -emit-llvm -O2 -o "tmp/bench/${bench}.ll" "scripts/bench/${bench}.c" 2>/dev/null
    for triple in \
        "aarch64-unknown-linux-gnu ARM64" \
        "x86_64-unknown-linux-gnu x86-64" \
        "wasm32-unknown-unknown WASM32" \
        "riscv32-unknown-unknown-elf RISC-V32" \
        "avr-unknown-unknown AVR-8bit"; do
        arch=$(echo "$triple" | cut -d' ' -f1)
        label=$(echo "$triple" | cut -d' ' -f2)
        obj="tmp/bench/${bench}_${label}.o"
        if llc -mtriple="$arch" -filetype=obj -O2 -o "$obj" "tmp/bench/${bench}.ll" 2>/dev/null; then
            size=$(wc -c < "$obj" | tr -d " ")
            printf "  %-20s %-10s %6d bytes\n" "$bench:" "$label" "$size"
        fi
    done
done

echo ""
echo "=== VELAC1 BINARY SIZE (Linux) ==="
bazel build //bootstrap/stage1:velac1 --disk_cache= 2>/dev/null
ls -la bazel-bin/bootstrap/stage1/velac1

echo ""
echo "=== VELA COMPILATION SPEED (Linux) ==="
VELAC1=bazel-bin/bootstrap/stage1/velac1
count=$(find bootstrap/stage2/src -name "*.vl" | wc -l | tr -d " ")
total_loc=$(find bootstrap/stage2/src -name "*.vl" -exec cat {} + | wc -l | tr -d " ")

# Warm up
"$VELAC1" bootstrap/stage2/src/types/types.vl > /dev/null 2>&1 || true

# Time batch
start=$(python3 -c 'import time; print(time.time())')
find bootstrap/stage2/src -name "*.vl" | while read -r f; do
    "$VELAC1" "$f" > /dev/null 2>&1 || true
done
end=$(python3 -c 'import time; print(time.time())')
ms=$(python3 -c "print(int(($end - $start) * 1000))")
avg=$((ms / count))
lps=$((total_loc * 1000 / ms))
echo "  $count files, $total_loc LOC: ${ms}ms total (${avg}ms avg, ${lps} LOC/s)"

# Time individual files
for f in bootstrap/stage2/src/parser/parser.vl bootstrap/stage2/src/checker/checker.vl bootstrap/stage2/src/codegen/codegen.vl; do
    name=$(basename "$f")
    loc=$(wc -l < "$f" | tr -d " ")
    best=999999
    for i in 1 2 3 4 5; do
        s=$(python3 -c 'import time; print(time.time())')
        "$VELAC1" "$f" > /dev/null 2>&1 || true
        e=$(python3 -c 'import time; print(time.time())')
        this_ms=$(python3 -c "print(int(($e - $s) * 1000))")
        if [ "$this_ms" -lt "$best" ]; then
            best=$this_ms
        fi
    done
    echo "  $name ($loc LOC): ${best}ms (best of 5)"
done
