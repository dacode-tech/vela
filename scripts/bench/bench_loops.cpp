// bench_loops.cpp — Loop benchmark in C++ with stdlib.
#include <cstdint>
#include <iostream>

static int64_t sum_of_squares(int64_t n) {
    int64_t sum = 0;
    for (int64_t i = 1; i <= n; i++) {
        sum += i * i;
    }
    return sum;
}

static int64_t factorial(int64_t n) {
    int64_t result = 1;
    for (int64_t i = 2; i <= n; i++) {
        result *= i;
    }
    return result;
}

static int64_t fizzbuzz_count(int64_t n) {
    int64_t count = 0;
    for (int64_t i = 1; i <= n; i++) {
        if (i % 15 == 0) { count++; }
        else if (i % 3 == 0) { count++; }
        else if (i % 5 == 0) { count++; }
    }
    return count;
}

static int64_t collatz_steps(int64_t n) {
    int64_t steps = 0;
    int64_t val = n;
    while (val != 1 && val > 0) {
        if (val % 2 == 0) { val = val / 2; }
        else { val = 3 * val + 1; }
        steps++;
    }
    return steps;
}

int main() {
    std::cout << "sum_squares(100): " << sum_of_squares(100) << "\n";
    std::cout << "factorial(12): " << factorial(12) << "\n";
    std::cout << "fizzbuzz(100): " << fizzbuzz_count(100) << "\n";
    std::cout << "collatz(27): " << collatz_steps(27) << "\n";
    return 0;
}
