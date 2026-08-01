// spawn_bench_mt.cpp — C++ multi-threaded async spawn benchmark (W2).
//
// Runs N=1,2,4,8 worker configurations. Each config spawns 1K tasks
// via a shared atomic counter (worker threads fetch_add to grab the next
// task index, add to shared atomic sum). Stdlib only (fairness rule R2).
// Verifies sum == N*(N-1)/2 for each config (fairness rule R3).
//
// Usage:
//   clang++ -O2 -std=c++17 -pthread -o spawn_bench_mt_cpp spawn_bench_mt.cpp
//   ./spawn_bench_mt_cpp

#include <atomic>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <thread>
#include <vector>

const int64_t N = 1000;

int64_t run_config(int n_workers) {
    std::atomic<int64_t> next_task{0};
    std::atomic<int64_t> sum{0};

    auto start = std::chrono::high_resolution_clock::now();

    std::vector<std::thread> workers;
    for (int w = 0; w < n_workers; w++) {
        workers.emplace_back([&]() {
            while (true) {
                int64_t task = next_task.fetch_add(1, std::memory_order_relaxed);
                if (task >= N) {
                    return;
                }
                sum.fetch_add(task, std::memory_order_relaxed);
            }
        });
    }
    for (auto& t : workers) {
        t.join();
    }

    auto elapsed = std::chrono::high_resolution_clock::now() - start;
    int64_t total = sum.load(std::memory_order_relaxed);
    int64_t expected = N * (N - 1) / 2;

    if (total != expected) {
        fprintf(stderr, "FAIL: expected %lld, got %lld\n", (long long)expected, (long long)total);
        return -1;
    }

    auto ns = std::chrono::duration_cast<std::chrono::nanoseconds>(elapsed).count();
    long ms = ns / 1000000;
    long per_task_ns = ns / N;
    long throughput = N * 1000000000 / ns;

    printf("cpp_mt_workers: %d\n", n_workers);
    printf("cpp_mt_tasks: %lld\n", (long long)N);
    printf("cpp_mt_completed: %lld\n", (long long)N);
    printf("cpp_mt_time_ms: %ld\n", ms);
    printf("cpp_mt_per_task_ns: %ld\n", per_task_ns);
    printf("cpp_mt_tasks_per_sec: %ld\n", throughput);

    return ns;
}

int main() {
    printf("=== C++ MT scaling ===\n");
    int64_t t1 = run_config(1);
    if (t1 < 0) return 1;
    int64_t t2 = run_config(2);
    if (t2 < 0) return 1;
    int64_t t4 = run_config(4);
    if (t4 < 0) return 1;
    int64_t t8 = run_config(8);
    if (t8 < 0) return 1;

    int64_t s2 = (t1 > 0) ? t1 * 100 / t2 : 0;
    int64_t s4 = (t1 > 0) ? t1 * 100 / t4 : 0;
    int64_t s8 = (t1 > 0) ? t1 * 100 / t8 : 0;
    printf("cpp_mt_speedup_2: %lld\n", (long long)s2);
    printf("cpp_mt_speedup_4: %lld\n", (long long)s4);
    printf("cpp_mt_speedup_8: %lld\n", (long long)s8);

    return 0;
}
