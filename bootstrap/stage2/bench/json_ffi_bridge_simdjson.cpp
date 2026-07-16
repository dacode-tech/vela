// json_ffi_bridge_simdjson.cpp — C++ bridge exposing simdjson parse to Vela.
// Uses the simdjson amalgamation (3py/simdjson/singleheader/).
// Reuses the parser across iterations (simdjson best practice).
//
// NOTE: simdjson.cpp (implementation) is compiled separately and linked
// together via partial link in the genrule.

#include "simdjson.h"
#include <time.h>
#include <string.h>
#include <stdlib.h>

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

// --- Accuracy extraction: parse once, extract field by key ---

const char *ffi_simdjson_get_string(const char *data, long long len, const char *key) {
    simdjson::dom::parser parser;
    auto result = parser.parse(data, (size_t)len);
    if (result.error()) return "";
    auto obj = result.value().get_object();
    if (obj.error()) return "";
    auto val = obj[key].get_string();
    if (val.error()) return "";
    auto sv = val.value();
    const char *str = sv.data();
    size_t slen = sv.size();
    char *copy = (char *)malloc(slen + 1);
    memcpy(copy, str, slen);
    copy[slen] = '\0';
    return copy;
}

long long ffi_simdjson_get_int(const char *data, long long len, const char *key) {
    simdjson::dom::parser parser;
    auto result = parser.parse(data, (size_t)len);
    if (result.error()) return -1;
    auto obj = result.value().get_object();
    if (obj.error()) return -1;
    auto val = obj[key].get_int64();
    if (val.error()) return -1;
    return val.value();
}

long long ffi_simdjson_get_bool(const char *data, long long len, const char *key) {
    simdjson::dom::parser parser;
    auto result = parser.parse(data, (size_t)len);
    if (result.error()) return -1;
    auto obj = result.value().get_object();
    if (obj.error()) return -1;
    auto val = obj[key].get_bool();
    if (val.error()) return -1;
    return val.value() ? 1 : 0;
}

}  // extern "C"
