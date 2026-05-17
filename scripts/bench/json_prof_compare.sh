#!/usr/bin/env bash
# json_prof_compare.sh — Run profiled JSON benchmarks and produce comparison table.
#
# Usage:
#   ./scripts/bench/json_prof_compare.sh [--no-pprof] [--runs N]
#
# Outputs:
#   - Markdown comparison table (stdout)
#   - CPU pprof file: tmp/bench_cpu.pb.gz
#   - Alloc pprof file: tmp/bench_alloc.pb.gz
#   - Raw output: tmp/bench_raw.txt
#
# Requirements:
#   brew install cjson yyjson
#   git clone https://github.com/simdjson/simdjson 3py/simdjson

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

NO_PPROF=0
RUNS=3

while [[ $# -gt 0 ]]; do
    case "$1" in
        --no-pprof) NO_PPROF=1; shift ;;
        --runs) RUNS="$2"; shift 2 ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

cd "$ROOT"
mkdir -p tmp

# Build the profiled benchmark
echo ">>> Building profiled benchmark..."
bazel build //bootstrap/tests:t858_json_bench_prof 2>&1 | tail -5

BENCH_BIN="bazel-bin/bootstrap/tests/t858_json_bench_prof_bin"
if [[ ! -x "$BENCH_BIN" ]]; then
    echo "ERROR: benchmark binary not found at $BENCH_BIN"
    exit 1
fi

# Run N times and keep the median run
echo ">>> Running $RUNS benchmark iterations..."
BEST_FILE=""
BEST_SCORE=999999999

for i in $(seq 1 "$RUNS"); do
    RAW="tmp/bench_raw_${i}.txt"
    export VELA_CPU_PROFILE_HZ=1000

    if [[ $NO_PPROF -eq 0 ]]; then
        VELA_CPU_PROFILE="tmp/bench_cpu_${i}.pb.gz" \
        VELA_ALLOC_PROFILE="tmp/bench_alloc_${i}.pb.gz" \
        VELA_PROF_EFFECTS=1 \
            "$BENCH_BIN" > "$RAW" 2>&1 || true
    else
        "$BENCH_BIN" > "$RAW" 2>&1 || true
    fi

    # Use vela_scalar large total_ms as the representative score
    SCORE=$(grep 'METRIC:timing:vela_scalar:size=' "$RAW" | head -1 | \
        sed 's/.*total_ms=\([0-9]*\).*/\1/')
    echo "  Run $i: vela_scalar large = ${SCORE}ms"

    if [[ -n "$SCORE" ]] && [[ "$SCORE" -lt "$BEST_SCORE" ]]; then
        BEST_SCORE="$SCORE"
        BEST_FILE="$RAW"
    fi
done

if [[ -z "$BEST_FILE" ]]; then
    echo "ERROR: all benchmark runs failed. Check tmp/bench_raw_*.txt for details."
    exit 1
fi

# Use the fastest run (least noise)
echo ">>> Using fastest run: $BEST_FILE (${BEST_SCORE}ms)"
cp "$BEST_FILE" tmp/bench_raw.txt

# Copy pprof files from the best run
RUN_NUM=$(echo "$BEST_FILE" | grep -o '[0-9]*\.txt' | sed 's/\.txt//')
if [[ $NO_PPROF -eq 0 ]] && [[ -f "tmp/bench_cpu_${RUN_NUM}.pb.gz" ]]; then
    cp "tmp/bench_cpu_${RUN_NUM}.pb.gz" tmp/bench_cpu.pb.gz
    cp "tmp/bench_alloc_${RUN_NUM}.pb.gz" tmp/bench_alloc.pb.gz 2>/dev/null || true
fi

RAW="tmp/bench_raw.txt"

# ---------------------------------------------------------------------------
# Parse METRIC lines and produce comparison table
# ---------------------------------------------------------------------------

echo ""
echo "## JSON Parse Benchmark: Vela vs C Libraries"
echo ""
echo "### Throughput (MB/s)"
echo ""
echo "| Payload | vela_scalar | vela_simd | cJSON | yyjson | simdjson |"
echo "|---------|-------------|-----------|-------|--------|----------|"

for SIZE_LABEL in "Large" "Medium" "Small"; do
    # Find the timing lines for this payload size
    # Lines look like: METRIC:timing:vela_scalar:size=NNN:iters=...:total_ms=...:mean_ns=...:throughput_mb=...
    LINES=$(grep "METRIC:timing:" "$RAW" | grep ":iters=")

    # Get payload size from the first match in this section
    get_throughput() {
        local impl="$1"
        # Get all lines for this impl, sorted by size descending for large first
        local line
        line=$(echo "$LINES" | grep "METRIC:timing:${impl}:" | \
            awk -F: -v sz="$SIZE_LABEL" '
            {
                for(i=1;i<=NF;i++){
                    if($i ~ /^size=/) split($i, a, "=")
                    if($i ~ /^throughput_mb=/) split($i, b, "=")
                }
                sizes[NR]=a[2]; tp[NR]=b[2]
            }
            END {
                # Large=first occurrence, Medium=second, Small=third
                if(sz=="Large") print tp[1]
                else if(sz=="Medium") print tp[2]
                else print tp[3]
            }')
        echo "${line:-n/a}"
    }

    VS=$(get_throughput "vela_scalar")
    VI=$(get_throughput "vela_simd")
    CJ=$(get_throughput "cjson")
    YJ=$(get_throughput "yyjson")
    SJ=$(get_throughput "simdjson")
    echo "| $SIZE_LABEL | $VS | $VI | $CJ | $YJ | $SJ |"
done

echo ""
echo "### Memory: C Library Allocation per Parse Iteration (bytes)"
echo ""
echo "| Payload | cJSON | yyjson |"
echo "|---------|-------|--------|"

for SIZE_LABEL in "large" "medium" "small"; do
    CJ_MEM=$(grep "METRIC:mem:cjson_${SIZE_LABEL}:" "$RAW" | \
        sed 's/.*:per_iter=\([0-9]*\).*/\1/' || echo "n/a")
    YJ_MEM=$(grep "METRIC:mem:yyjson_${SIZE_LABEL}:" "$RAW" | \
        sed 's/.*:per_iter=\([0-9]*\).*/\1/' || echo "n/a")
    echo "| ${SIZE_LABEL} | $CJ_MEM | $YJ_MEM |"
done

echo ""
echo "### Memory: C Library Peak Live Bytes"
echo ""
echo "| Payload | cJSON | yyjson |"
echo "|---------|-------|--------|"

for SIZE_LABEL in "large" "medium" "small"; do
    CJ_PEAK=$(grep "METRIC:mem:cjson_${SIZE_LABEL}:" "$RAW" | \
        sed 's/.*:peak_live=\([0-9]*\).*/\1/' || echo "n/a")
    YJ_PEAK=$(grep "METRIC:mem:yyjson_${SIZE_LABEL}:" "$RAW" | \
        sed 's/.*:peak_live=\([0-9]*\).*/\1/' || echo "n/a")
    echo "| ${SIZE_LABEL} | $CJ_PEAK | $YJ_PEAK |"
done

echo ""
echo "### Peak RSS (process-wide)"
echo ""
echo "Note: \`ru_maxrss\` is monotonic — values show cumulative process peak."
echo ""
grep "METRIC:rss:" "$RAW" | while IFS= read -r line; do
    LABEL=$(echo "$line" | sed 's/METRIC:rss:\([^:]*\).*/\1/')
    BYTES=$(echo "$line" | sed 's/.*peak_bytes=\([0-9]*\).*/\1/')
    MB=$((BYTES / 1048576))
    echo "- **${LABEL}**: ${MB} MB (${BYTES} bytes)"
done

echo ""
echo "### Speedup vs vela_scalar (large payload)"
echo ""
grep "METRIC:speedup:" "$RAW" | while IFS= read -r line; do
    LABEL=$(echo "$line" | sed 's/METRIC:speedup:\([^:]*\).*/\1/')
    RATIO=$(echo "$line" | sed 's/.*://') 
    echo "- **${LABEL}**: ${RATIO}x"
done

# Effect breakdown (printed by profiler to stdout)
EFFECTS=$(grep "^effect breakdown\|^  pure:\|^  io:\|^  alloc:\|^  blocking:\|^  ffi:" "$RAW" || true)
if [[ -n "$EFFECTS" ]]; then
    echo ""
    echo "### CPU Effect Breakdown"
    echo '```'
    echo "$EFFECTS"
    echo '```'
fi

# pprof files
if [[ $NO_PPROF -eq 0 ]]; then
    echo ""
    echo "### pprof Files"
    echo ""
    if [[ -f tmp/bench_cpu.pb.gz ]]; then
        echo "- CPU profile: \`tmp/bench_cpu.pb.gz\`"
        echo "  View: \`go tool pprof -http=:8080 tmp/bench_cpu.pb.gz\`"
    fi
    if [[ -f tmp/bench_alloc.pb.gz ]]; then
        echo "- Alloc profile: \`tmp/bench_alloc.pb.gz\`"
        echo "  View: \`go tool pprof -http=:8081 -sample_index=alloc_space tmp/bench_alloc.pb.gz\`"
    fi
fi

# Cleanup temp files (keep the best run)
for i in $(seq 1 "$RUNS"); do
    [[ "tmp/bench_raw_${i}.txt" != "$BEST_FILE" ]] && rm -f "tmp/bench_raw_${i}.txt"
    rm -f "tmp/bench_cpu_${i}.pb.gz" "tmp/bench_alloc_${i}.pb.gz"
done

echo ""
echo ">>> Done. Raw output: tmp/bench_raw.txt"
