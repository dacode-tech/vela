// gen_bench.cpp — C++ generator iteration benchmark (W4).
//
// Iterates 1M values from a C++20 coroutine with co_yield, sums and verifies.
// Requires C++20 for coroutine support.
//
// Usage:
//   clang++ -O2 -std=c++20 -o gen_bench_cpp gen_bench.cpp
//   ./gen_bench_cpp

#include <chrono>
#include <cstdio>
#include <cstdint>
#include <coroutine>
#include <optional>

const int64_t N = 1000000;

// Minimal coroutine generator — yields int64_t values.
struct Generator {
    struct promise_type {
        int64_t current_value;
        std::suspend_always yield_value(int64_t v) {
            current_value = v;
            return {};
        }
        std::suspend_always initial_suspend() { return {}; }
        std::suspend_always final_suspend() noexcept { return {}; }
        Generator get_return_object() {
            return Generator{std::coroutine_handle<promise_type>::from_promise(*this)};
        }
        void return_void() {}
        void unhandled_exception() {}
    };

    std::coroutine_handle<promise_type> handle;

    bool next() {
        if (!handle || handle.done()) return false;
        handle.resume();
        return !handle.done();
    }
    int64_t value() const { return handle.promise().current_value; }
};

Generator counter(int64_t start, int64_t end) {
    for (int64_t i = start; i < end; i++) {
        co_yield i;
    }
}

int main() {
    printf("=== C++ generator iteration ===\n");
    auto start = std::chrono::high_resolution_clock::now();

    auto gen = counter(0, N);
    int64_t sum = 0;
    int64_t count = 0;
    while (gen.next()) {
        sum += gen.value();
        count++;
    }

    auto elapsed = std::chrono::high_resolution_clock::now() - start;
    int64_t expected = N * (N - 1) / 2;
    if (sum != expected) {
        fprintf(stderr, "FAIL: expected %lld, got %lld\n", (long long)expected, (long long)sum);
        return 1;
    }

    auto ns = std::chrono::duration_cast<std::chrono::nanoseconds>(elapsed).count();
    long ms = ns / 1000000;
    long per_value = ns / N;
    long throughput = N * 1000000000 / ns;
    printf("cpp_gen_values: %lld\n", (long long)N);
    printf("cpp_gen_count: %lld\n", (long long)count);
    printf("cpp_gen_time_ms: %ld\n", ms);
    printf("cpp_gen_per_value_ns: %ld\n", per_value);
    printf("cpp_gen_values_per_sec: %ld\n", throughput);

    return 0;
}
