// spawn_bench.cpp — C++ async spawn benchmark.
//
// Uses std::async to spawn N tasks, each returning its index.
// Single-threaded (deferred policy) for fair comparison with Vela's
// single-threaded executor.
//
// Usage:
//   clang++ -O2 -std=c++17 -o spawn_bench_cpp spawn_bench.cpp
//   ./spawn_bench_cpp

#include <future>
#include <vector>
#include <chrono>
#include <cstdio>
#include <cstdint>

const int N = 100000;

int main() {
    auto start = std::chrono::high_resolution_clock::now();

    int64_t total = 0;

    // Spawn in batches to limit concurrent futures
    const int BATCH = 10000;

    for (int batch = 0; batch < N; batch += BATCH) {
        int end = batch + BATCH;
        if (end > N) end = N;

        std::vector<std::future<int64_t>> futures;
        futures.reserve(end - batch);

        for (int i = batch; i < end; i++) {
            futures.push_back(std::async(
                std::launch::deferred,
                [i]() -> int64_t { return i; }
            ));
        }

        for (auto& f : futures) {
            total += f.get();
        }
    }

    auto elapsed = std::chrono::high_resolution_clock::now() - start;
    int64_t expected = (int64_t)N * (N - 1) / 2;

    if (total != expected) {
        fprintf(stderr, "FAIL: expected %lld, got %lld\n", (long long)expected, (long long)total);
        return 1;
    }

    auto ns = std::chrono::duration_cast<std::chrono::nanoseconds>(elapsed).count();
    long ms = ns / 1000000;
    long per_task_ns = ns / N;
    long throughput = (int64_t)N * 1000000000 / ns;

    printf("cpp_tasks: %d\n", N);
    printf("cpp_time_ms: %ld\n", ms);
    printf("cpp_per_task_ns: %ld\n", per_task_ns);
    printf("cpp_tasks_per_sec: %ld\n", throughput);

    return 0;
}
