// bench_loops_avr.c — Loop benchmark using AVR-appropriate types.
// Uses int16_t (native word pair) instead of int64_t.
#include <stdio.h>
#include <stdint.h>

static int16_t sum_of_squares(int16_t n) {
    int16_t sum = 0;
    for (int16_t i = 1; i <= n; i++) {
        sum += i * i;
    }
    return sum;
}

static int16_t factorial(int16_t n) {
    int16_t result = 1;
    for (int16_t i = 2; i <= n; i++) {
        result *= i;
    }
    return result;
}

static int16_t fizzbuzz_count(int16_t n) {
    int16_t count = 0;
    for (int16_t i = 1; i <= n; i++) {
        if (i % 15 == 0) { count++; }
        else if (i % 3 == 0) { count++; }
        else if (i % 5 == 0) { count++; }
    }
    return count;
}

static int16_t collatz_steps(int16_t n) {
    int16_t steps = 0;
    int16_t val = n;
    while (val != 1 && val > 0) {
        if (val % 2 == 0) { val = val / 2; }
        else { val = 3 * val + 1; }
        steps++;
    }
    return steps;
}

int main(void) {
    printf("sum_squares(10): %d\n", sum_of_squares(10));
    printf("factorial(7): %d\n", factorial(7));
    printf("fizzbuzz(100): %d\n", fizzbuzz_count(100));
    printf("collatz(27): %d\n", collatz_steps(27));
    return 0;
}
