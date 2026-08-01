// spawn_bench_mt.rs — Rust multi-threaded async spawn benchmark (W2).
//
// Runs N=1,2,4,8 worker configurations. Each config spawns 1K tasks
// via a shared atomic counter (workers fetch_add to grab the next task
// index, add to shared atomic sum). Stdlib only — no tokio (fairness R2).
// Verifies sum == N*(N-1)/2 for each config (fairness rule R3).
//
// The atomic-counter pattern is the stdlib-only equivalent of Vela's
// executor_mt: N workers pull from a shared work source, "execute"
// (return the index), sum results. The overhead difference (Vela's
// slot+poll dispatch vs Rust's atomic fetch) is what W2 measures.
//
// Usage:
//   rustc -O -o spawn_bench_mt_rs spawn_bench_mt.rs --edition 2021
//   ./spawn_bench_mt_rs

use std::sync::atomic::{AtomicI64, Ordering};
use std::thread;
use std::time::Instant;

const N: i64 = 1_000;

fn run_config(n_workers: usize) -> i64 {
    let next_task = AtomicI64::new(0);
    let sum = AtomicI64::new(0);

    let start = Instant::now();

    thread::scope(|s| {
        for _ in 0..n_workers {
            let next_task = &next_task;
            let sum = &sum;
            s.spawn(move || {
                loop {
                    let task = next_task.fetch_add(1, Ordering::Relaxed);
                    if task >= N {
                        break;
                    }
                    sum.fetch_add(task, Ordering::Relaxed);
                }
            });
        }
    });

    let elapsed = start.elapsed();
    let total = sum.load(Ordering::Relaxed);
    let expected = N * (N - 1) / 2;

    if total != expected {
        eprintln!("FAIL: expected {}, got {}", expected, total);
        std::process::exit(1);
    }

    report("rust_mt", n_workers, elapsed);
    elapsed.as_nanos() as i64
}

fn report(prefix: &str, n_workers: usize, elapsed: std::time::Duration) {
    let ns = elapsed.as_nanos() as i64;
    let ms = ns / 1_000_000;
    let per_task = ns / N;
    let throughput = N * 1_000_000_000 / ns;
    println!("{}_workers: {}", prefix, n_workers);
    println!("{}_tasks: {}", prefix, N);
    println!("{}_completed: {}", prefix, N);
    println!("{}_time_ms: {}", prefix, ms);
    println!("{}_per_task_ns: {}", prefix, per_task);
    println!("{}_tasks_per_sec: {}", prefix, throughput);
}

fn main() {
    println!("=== Rust MT scaling ===");
    let t1 = run_config(1);
    let t2 = run_config(2);
    let t4 = run_config(4);
    let t8 = run_config(8);

    let s2 = if t1 > 0 { t1 * 100 / t2 } else { 0 };
    let s4 = if t1 > 0 { t1 * 100 / t4 } else { 0 };
    let s8 = if t1 > 0 { t1 * 100 / t8 } else { 0 };
    println!("rust_mt_speedup_2: {}", s2);
    println!("rust_mt_speedup_4: {}", s4);
    println!("rust_mt_speedup_8: {}", s8);
}
