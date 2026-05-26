#!/bin/bash
# Run both Vela and Go benchmarks for comparison
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"

echo "=== Building Vela benchmark ==="
cd "$ROOT_DIR"
bazel build //bootstrap/tests:bench_async 2>/dev/null || echo "(Vela benchmark target not yet available)"
VELA_BIN="bazel-bin/bootstrap/tests/bench_async_bin"

if [ -x "$VELA_BIN" ]; then
    echo ""
    echo "=== Vela Async Runtime ==="
    "$VELA_BIN"
else
    echo "(Skipping Vela run — binary not found)"
fi

echo ""
echo "=== Go Runtime (equivalent operations) ==="
cd "$SCRIPT_DIR/go"
go run main_profile.go

echo ""
echo "=== Go Benchmarks (statistical) ==="
go test -bench=. -benchmem -count=3 ./...

echo ""
echo "=== Rust Runtime (tokio + crossbeam) ==="
cd "$SCRIPT_DIR/rust"
cargo run --release 2>&1
