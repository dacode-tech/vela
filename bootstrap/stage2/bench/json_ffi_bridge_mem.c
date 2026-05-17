// json_ffi_bridge_mem.c — Memory-tracking extension for JSON FFI benchmark bridge.
//
// Wraps malloc/free to count total bytes allocated and peak live bytes during
// a benchmark run. Provides bridge_alloc_reset() / bridge_alloc_stats() to
// read stats from Vela, and bridge_get_rusage_maxrss() for peak RSS.
//
// Compile alongside json_ffi_bridge.c — the malloc wrappers apply to all C
// allocations in the same translation unit (cJSON, yyjson use standard malloc).

#include <sys/resource.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

// ---------------------------------------------------------------------------
// Allocation tracking via malloc interposition
// ---------------------------------------------------------------------------

// Stats: [0] = total_alloc_bytes, [1] = total_free_bytes, [2] = peak_live_bytes,
//        [3] = alloc_count, [4] = free_count, [5] = current_live_bytes
static long long _alloc_stats[6];
static int _tracking_enabled = 0;

// We use a simple approach: track allocation sizes by storing them in a
// header before each allocation. This works with standard malloc.
#define HEADER_SIZE 16  // aligned to 16 bytes for safety

static void *tracked_malloc(size_t size) {
    if (!_tracking_enabled) return malloc(size);
    void *raw = malloc(size + HEADER_SIZE);
    if (!raw) return NULL;
    // Store size in header
    *((size_t *)raw) = size;
    _alloc_stats[0] += (long long)size;
    _alloc_stats[3]++;
    _alloc_stats[5] += (long long)size;
    if (_alloc_stats[5] > _alloc_stats[2]) {
        _alloc_stats[2] = _alloc_stats[5];
    }
    return (char *)raw + HEADER_SIZE;
}

static void tracked_free(void *ptr) {
    if (!ptr) return;
    if (!_tracking_enabled) { free(ptr); return; }
    void *raw = (char *)ptr - HEADER_SIZE;
    size_t size = *((size_t *)raw);
    _alloc_stats[1] += (long long)size;
    _alloc_stats[4]++;
    _alloc_stats[5] -= (long long)size;
    free(raw);
}

static void *tracked_realloc(void *ptr, size_t new_size) {
    if (!_tracking_enabled) return realloc(ptr, new_size);
    if (!ptr) return tracked_malloc(new_size);
    if (new_size == 0) { tracked_free(ptr); return NULL; }
    void *raw = (char *)ptr - HEADER_SIZE;
    size_t old_size = *((size_t *)raw);
    void *new_raw = realloc(raw, new_size + HEADER_SIZE);
    if (!new_raw) return NULL;
    *((size_t *)new_raw) = new_size;
    _alloc_stats[0] += (long long)new_size;
    _alloc_stats[1] += (long long)old_size;
    _alloc_stats[5] += (long long)new_size - (long long)old_size;
    if (_alloc_stats[5] > _alloc_stats[2]) {
        _alloc_stats[2] = _alloc_stats[5];
    }
    return (char *)new_raw + HEADER_SIZE;
}

// ---------------------------------------------------------------------------
// Tracked C benchmark wrappers (same API as json_ffi_bridge.c)
// ---------------------------------------------------------------------------

#include <time.h>
#include <cjson/cJSON.h>
#include <yyjson.h>

static long long mem_clock_ns(void) {
    struct timespec ts;
#ifdef __APPLE__
    clock_gettime(6, &ts);
#else
    clock_gettime(1, &ts);
#endif
    return (long long)ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

// Install hooks for cJSON (it supports custom allocator)
static cJSON_Hooks tracked_hooks;
static int hooks_installed = 0;

static void ensure_cjson_hooks(void) {
    if (hooks_installed) return;
    tracked_hooks.malloc_fn = tracked_malloc;
    tracked_hooks.free_fn = tracked_free;
    cJSON_InitHooks(&tracked_hooks);
    hooks_installed = 1;
}

// bench_ffi_cjson_parse_mem — cJSON with malloc tracking
long long bench_ffi_cjson_parse_mem(const char *data, long long len, long long iters) {
    ensure_cjson_hooks();
    _tracking_enabled = 1;
    memset(_alloc_stats, 0, sizeof(_alloc_stats));
    long long start = mem_clock_ns();
    int sink = 0;
    for (long long i = 0; i < iters; i++) {
        cJSON *j = cJSON_ParseWithLength(data, (size_t)len);
        if (!j) { _tracking_enabled = 0; return -1; }
        sink++;
        cJSON_Delete(j);
    }
    long long elapsed = mem_clock_ns() - start;
    _tracking_enabled = 0;
    if (sink < 0) return -1;
    return elapsed;
}

// yyjson allocator wrappers (takes ctx as first arg)
static void *yy_tracked_malloc(void *ctx, size_t size) {
    (void)ctx;
    return tracked_malloc(size);
}

static void *yy_tracked_realloc(void *ctx, void *ptr, size_t old_size, size_t new_size) {
    (void)ctx;
    (void)old_size;
    if (!ptr) return tracked_malloc(new_size);
    if (new_size == 0) { tracked_free(ptr); return NULL; }
    // tracked_realloc handles size tracking
    return tracked_realloc(ptr, new_size);
}

static void yy_tracked_free(void *ctx, void *ptr) {
    (void)ctx;
    tracked_free(ptr);
}

// bench_ffi_yyjson_parse_mem — yyjson with malloc tracking
// yyjson supports custom allocator too
long long bench_ffi_yyjson_parse_mem(const char *data, long long len, long long iters) {
    yyjson_alc alc;
    alc.malloc = yy_tracked_malloc;
    alc.realloc = yy_tracked_realloc;
    alc.free = yy_tracked_free;
    alc.ctx = NULL;

    _tracking_enabled = 1;
    memset(_alloc_stats, 0, sizeof(_alloc_stats));
    long long start = mem_clock_ns();
    int sink = 0;
    for (long long i = 0; i < iters; i++) {
        yyjson_doc *doc = yyjson_read_opts((char *)data, (size_t)len, 0, &alc, NULL);
        if (!doc) { _tracking_enabled = 0; return -1; }
        sink++;
        yyjson_doc_free(doc);
    }
    long long elapsed = mem_clock_ns() - start;
    _tracking_enabled = 0;
    if (sink < 0) return -1;
    return elapsed;
}

// ---------------------------------------------------------------------------
// Stats API
// ---------------------------------------------------------------------------

// Reset allocation stats
void bridge_alloc_reset(void) {
    memset(_alloc_stats, 0, sizeof(_alloc_stats));
}

// Get allocation stats. Returns pointer to 6-element array:
// [total_alloc_bytes, total_free_bytes, peak_live_bytes,
//  alloc_count, free_count, current_live_bytes]
long long *bridge_alloc_stats(void) {
    return _alloc_stats;
}

// Get a specific stat by index (0-5), callable from Vela
long long bridge_alloc_stat(long long index) {
    if (index < 0 || index > 5) return -1;
    return _alloc_stats[index];
}

// Get peak RSS in bytes from getrusage
long long bridge_get_rusage_maxrss(void) {
    struct rusage ru;
    getrusage(RUSAGE_SELF, &ru);
    // macOS returns bytes, Linux returns KB
#ifdef __APPLE__
    return (long long)ru.ru_maxrss;
#else
    return (long long)ru.ru_maxrss * 1024;
#endif
}
