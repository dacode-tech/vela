// bench_yyjson.c — yyjson parse benchmark
// Usage: bench_yyjson <json_file> [iterations]
// Reads file, parses N times with yyjson, reports timing.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <yyjson.h>

static long long clock_ns(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (long long)ts.tv_sec * 1000000000LL + ts.tv_nsec;
}

static char *read_file(const char *path, size_t *out_len) {
    FILE *f = fopen(path, "rb");
    if (!f) { perror(path); return NULL; }
    fseek(f, 0, SEEK_END);
    long len = ftell(f);
    fseek(f, 0, SEEK_SET);
    char *buf = malloc(len + 1);
    fread(buf, 1, len, f);
    buf[len] = '\0';
    fclose(f);
    *out_len = (size_t)len;
    return buf;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <json_file> [iterations]\n", argv[0]);
        return 1;
    }
    int iters = (argc >= 3) ? atoi(argv[2]) : 1000;

    size_t len = 0;
    char *data = read_file(argv[1], &len);
    if (!data) return 1;

    printf("yyjson benchmark: %s (%zu bytes, %d iterations)\n", argv[1], len, iters);

    // Warmup
    for (int i = 0; i < iters / 10; i++) {
        yyjson_doc *doc = yyjson_read(data, len, 0);
        if (doc) yyjson_doc_free(doc);
    }

    // Benchmark
    long long start = clock_ns();
    int sink = 0;
    for (int i = 0; i < iters; i++) {
        yyjson_doc *doc = yyjson_read(data, len, 0);
        if (doc) {
            sink++;
            yyjson_doc_free(doc);
        }
    }
    long long elapsed = clock_ns() - start;

    long long ns_per_iter = elapsed / iters;
    long long throughput = (elapsed > 0) ? (long long)len * iters * 1000 / elapsed : 0;

    printf("yyjson         size=%zuB  iters=%d  total=%lldms  mean=%lldns  throughput=%lldMB/s\n",
           len, iters, elapsed / 1000000, ns_per_iter, throughput);

    if (sink < 0) printf("unreachable\n");
    free(data);
    return 0;
}
