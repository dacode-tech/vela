// bench_loops.c — Loop + arithmetic benchmark for binary size comparison.
// Equivalent to bench_loops.vl: sum of squares, factorial, FizzBuzz count.
#include <stdio.h>
#include <stdint.h>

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

int main(void) {
    printf("sum_squares(100): %lld\n", (long long)sum_of_squares(100));
    printf("factorial(12): %lld\n", (long long)factorial(12));
    printf("fizzbuzz(100): %lld\n", (long long)fizzbuzz_count(100));
    printf("collatz(27): %lld\n", (long long)collatz_steps(27));
    return 0;
}
