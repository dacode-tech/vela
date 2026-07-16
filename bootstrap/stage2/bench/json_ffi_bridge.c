// json_ffi_bridge.c — C bridge exposing cJSON/yyjson parse to Vela benchmarks.
// Each function takes a Vela string (char* + implicit length) and iteration count,
// runs the parse loop internally, returns total elapsed nanoseconds.
//
// Also provides accuracy-extraction functions: parse once, extract a field
// value by key, return it as a Vela string/int/bool. Used by t860 fair
// benchmark to verify C parsers produce correct values.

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

// --- Timing benchmarks (parse N times, return total ns) ---

// bench_ffi_cjson_parse — parse input N times with cJSON, return total ns.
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
    if (sink < 0) return -1;
    return elapsed;
}

// bench_ffi_yyjson_parse — parse input N times with yyjson, return total ns.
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

// --- Accuracy extraction (parse once, extract field by key) ---
// These return Vela-compatible values: string (char*), i64, or i64 (bool as 0/1).
// The Vela runtime wraps the return as needed (ptrtoint for strings).

// yyjson: parse + get string field
const char *ffi_yyjson_get_string(const char *data, long long len, const char *key) {
    yyjson_doc *doc = yyjson_read(data, (size_t)len, 0);
    if (!doc) return "";
    yyjson_val *root = yyjson_doc_get_root(doc);
    yyjson_val *val = yyjson_obj_get(root, key);
    if (!val || !yyjson_is_str(val)) { yyjson_doc_free(doc); return ""; }
    size_t str_len = yyjson_get_len(val);
    const char *str = yyjson_get_str(val);
    // Return a malloc'd copy (caller owns; Vela runtime handles as string ptr)
    char *copy = (char *)malloc(str_len + 1);
    memcpy(copy, str, str_len);
    copy[str_len] = '\0';
    yyjson_doc_free(doc);
    return copy;
}

// yyjson: parse + get int field
long long ffi_yyjson_get_int(const char *data, long long len, const char *key) {
    yyjson_doc *doc = yyjson_read(data, (size_t)len, 0);
    if (!doc) return -1;
    yyjson_val *root = yyjson_doc_get_root(doc);
    yyjson_val *val = yyjson_obj_get(root, key);
    if (!val || !yyjson_is_int(val)) { yyjson_doc_free(doc); return -1; }
    long long result = yyjson_get_sint(val);
    yyjson_doc_free(doc);
    return result;
}

// yyjson: parse + get bool field (returns 0 or 1)
long long ffi_yyjson_get_bool(const char *data, long long len, const char *key) {
    yyjson_doc *doc = yyjson_read(data, (size_t)len, 0);
    if (!doc) return -1;
    yyjson_val *root = yyjson_doc_get_root(doc);
    yyjson_val *val = yyjson_obj_get(root, key);
    if (!val || !yyjson_is_bool(val)) { yyjson_doc_free(doc); return -1; }
    long long result = yyjson_get_bool(val) ? 1 : 0;
    yyjson_doc_free(doc);
    return result;
}

// simdjson: parse + get string field
// (Uses the same C++ bridge as bench_ffi_simdjson_parse, but extracts a field)
// Declared in json_ffi_bridge_simdjson.cpp — we just declare the C-linkage wrapper here.
extern const char *ffi_simdjson_get_string(const char *, long long, const char *);
extern long long ffi_simdjson_get_int(const char *, long long, const char *);
extern long long ffi_simdjson_get_bool(const char *, long long, const char *);

