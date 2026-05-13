// json_ffi_bridge.c — C bridge exposing cJSON/yyjson parse to Vela benchmarks.
// Each function takes a Vela string (char* + implicit length) and iteration count,
// runs the parse loop internally, returns total elapsed nanoseconds.

#include <time.h>
#include <string.h>
#include <cjson/cJSON.h>
#include <yyjson.h>

static long long bridge_clock_ns(void) {
    struct timespec ts;
#ifdef __APPLE__
    clock_gettime(6, &ts);  // CLOCK_MONOTONIC = 6 on macOS
#else
    clock_gettime(1, &ts);  // CLOCK_MONOTONIC = 1 on Linux
#endif
    return (long long)ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

// bench_ffi_cjson_parse — parse input N times with cJSON, return total ns.
// Returns -1 if any parse fails.
long long bench_ffi_cjson_parse(const char *data, long long len, long long iters) {
    long long start = bridge_clock_ns();
    int sink = 0;
    for (long long i = 0; i < iters; i++) {
        cJSON *j = cJSON_ParseWithLength(data, (size_t)len);
        if (!j) return -1;
        sink++;
        cJSON_Delete(j);
    }
    long long elapsed = bridge_clock_ns() - start;
    if (sink < 0) return -1;  // prevent DCE
    return elapsed;
}

// bench_ffi_yyjson_parse — parse input N times with yyjson, return total ns.
// Returns -1 if any parse fails.
long long bench_ffi_yyjson_parse(const char *data, long long len, long long iters) {
    long long start = bridge_clock_ns();
    int sink = 0;
    for (long long i = 0; i < iters; i++) {
        yyjson_doc *doc = yyjson_read(data, (size_t)len, 0);
        if (!doc) return -1;
        sink++;
        yyjson_doc_free(doc);
    }
    long long elapsed = bridge_clock_ns() - start;
    if (sink < 0) return -1;
    return elapsed;
}
