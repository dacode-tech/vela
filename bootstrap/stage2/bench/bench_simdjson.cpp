// bench_simdjson.cpp — simdjson parse benchmark
// Usage: bench_simdjson <json_file> [iterations]
// Reads file, parses N times with simdjson (On Demand), reports timing.

#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>

// Use the single-header amalgamation from 3py/simdjson
#include "simdjson.h"

static long long clock_ns() {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (long long)ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <json_file> [iterations]\n", argv[0]);
        return 1;
    }
    int iters = (argc >= 3) ? atoi(argv[2]) : 1000;

    // Load file via simdjson's padded_string
    auto result = simdjson::padded_string::load(argv[1]);
    if (result.error()) {
        fprintf(stderr, "Failed to load %s: %s\n", argv[1],
                simdjson::error_message(result.error()));
        return 1;
    }
    simdjson::padded_string &json = result.value();

    printf("simdjson benchmark: %s (%zu bytes, %d iterations)\n",
           argv[1], json.size(), iters);

    simdjson::dom::parser parser;

    // Warmup
    for (int i = 0; i < iters / 10; i++) {
        auto doc = parser.parse(json);
        (void)doc;
    }

    // Benchmark
    long long start = clock_ns();
    int sink = 0;
    for (int i = 0; i < iters; i++) {
        auto doc = parser.parse(json);
        if (!doc.error()) sink++;
    }
    long long elapsed = clock_ns() - start;

    long long ns_per_iter = elapsed / iters;
    long long throughput = (elapsed > 0)
        ? (long long)json.size() * iters * 1000 / elapsed : 0;

    printf("simdjson       size=%zuB  iters=%d  total=%lldms  mean=%lldns  throughput=%lldMB/s\n",
           json.size(), iters, elapsed / 1000000, ns_per_iter, throughput);

    if (sink < 0) printf("unreachable\n");
    return 0;
}
