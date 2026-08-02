// gen_bench.rs — Rust generator iteration benchmark (W4).
//
// Iterates 1M values from an Iterator, sums and verifies.
// Rust's impl Iterator is zero-cost (compiled to a for loop).
//
// Usage:
//   rustc -O -o gen_bench_rs gen_bench.rs --edition 2021
//   ./gen_bench_rs

use std::time::Instant;

const N: i64 = 1_000_000;

struct Counter {
    current: i64,
    end: i64,
}

impl Iterator for Counter {
    type Item = i64;
    fn next(&mut self) -> Option<i64> {
        if self.current >= self.end {
            return None;
        }
        let v = self.current;
        self.current += 1;
        Some(v)
    }
}

fn main() {
    println!("=== Rust generator iteration ===");
    let start = Instant::now();

    let counter = Counter { current: 0, end: N };
    let mut sum: i64 = 0;
    let mut count: i64 = 0;
    for v in counter {
        sum += v;
        count += 1;
    }

    let elapsed = start.elapsed();
    let expected = N * (N - 1) / 2;
    if sum != expected {
        eprintln!("FAIL: expected {}, got {}", expected, sum);
        std::process::exit(1);
    }

    let ns = elapsed.as_nanos() as i64;
    let ms = ns / 1_000_000;
    let per_value = ns / N;
    let throughput = N * 1_000_000_000 / ns;
    println!("rust_gen_values: {}", N);
    println!("rust_gen_count: {}", count);
    println!("rust_gen_time_ms: {}", ms);
    println!("rust_gen_per_value_ns: {}", per_value);
    println!("rust_gen_values_per_sec: {}", throughput);
}
