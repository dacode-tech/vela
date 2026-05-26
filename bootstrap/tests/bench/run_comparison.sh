#!/bin/bash
# Run Vela, Go, and Rust benchmarks for comparison
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"

echo "=== Building Vela benchmarks ==="
cd "$ROOT_DIR"
bazel build //bootstrap/tests:bench_async //bootstrap/tests:bench_async_lto 2>/dev/null || echo "(Vela benchmark targets not yet available)"
VELA_BIN="bazel-bin/bootstrap/tests/bench_async_bin"
VELA_LTO_BIN="bazel-bin/bootstrap/tests/bench_async_lto_bin"

if [ -x "$VELA_BIN" ]; then
    echo ""
    echo "=== Vela Async Runtime (no LTO) ==="
    "$VELA_BIN"
fi

if [ -x "$VELA_LTO_BIN" ]; then
    echo ""
    echo "=== Vela Async Runtime (LTO) ==="
    "$VELA_LTO_BIN"
fi

echo ""
echo "=== Go Runtime (equivalent operations) ==="
cd "$SCRIPT_DIR/go"
go run main_profile.go

echo ""
echo "=== Go Benchmarks (statistical) ==="
go test -bench=. -benchmem -count=3 ./...

echo ""
echo "=== Rust Runtime (tokio + crossbeam + heap) ==="
cd "$SCRIPT_DIR/rust"
PATH="$HOME/.cargo/bin:$PATH" cargo run --release 2>&1

echo ""
echo "=== Binary Size Comparison ==="
cd "$ROOT_DIR"
printf "%-25s %10s\n" "Binary" "Size (bytes)"
printf "%-25s %10s\n" "-------" "------------"
[ -f "$VELA_BIN" ] && printf "%-25s %10d\n" "Vela (no LTO)" "$(wc -c < "$VELA_BIN")"
[ -f "$VELA_LTO_BIN" ] && printf "%-25s %10d\n" "Vela (LTO)" "$(wc -c < "$VELA_LTO_BIN")"
GO_BIN=$(cd "$SCRIPT_DIR/go" && go build -o /tmp/go_bench . 2>/dev/null && wc -c < /tmp/go_bench)
printf "%-25s %10d\n" "Go" "$GO_BIN"
RUST_BIN="$SCRIPT_DIR/rust/target/release/vela-async-bench"
[ -f "$RUST_BIN" ] && printf "%-25s %10d\n" "Rust (release)" "$(wc -c < "$RUST_BIN")"
