// json_ffi_bridge_simdjson.cpp — C++ bridge exposing simdjson parse to Vela.
// Uses the simdjson amalgamation (3py/simdjson/singleheader/).
// Reuses the parser across iterations (simdjson best practice).
//
// NOTE: simdjson.cpp (implementation) is compiled separately and linked
// together via partial link in the genrule.

#include "simdjson.h"
#include <time.h>

static long long bridge_clock_ns(void) {
    struct timespec ts;
#ifdef __APPLE__
    clock_gettime((clockid_t)6, &ts);
#else
    clock_gettime((clockid_t)1, &ts);
#endif
    return (long long)ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

extern "C" {

// bench_ffi_simdjson_parse — parse input N times with simdjson, return total ns.
// Returns -1 if any parse fails.
long long bench_ffi_simdjson_parse(const char *data, long long len, long long iters) {
    simdjson::dom::parser parser;
    long long start = bridge_clock_ns();
    int sink = 0;
    for (long long i = 0; i < iters; i++) {
        auto result = parser.parse(data, (size_t)len);
        if (result.error()) return -1;
        sink++;
    }
    long long elapsed = bridge_clock_ns() - start;
    if (sink < 0) return -1;
    return elapsed;
}

}  // extern "C"
