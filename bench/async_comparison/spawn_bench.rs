// spawn_bench.rs — Rust async spawn benchmark (std-only, no tokio).
//
// Uses std::thread + std::sync::mpsc for the multi-threaded case,
// and a simple channel throughput loop for the single-threaded case.
//
// Usage:
//   rustc -O -o spawn_bench_rs spawn_bench.rs --edition 2021
//   ./spawn_bench_rs              # single-threaded channel throughput
//   ./spawn_bench_rs --threads    # multi-threaded (OS threads)

use std::sync::mpsc;
use std::thread;
use std::time::Instant;

const N: usize = 100_000;

fn main() {
    let multi_thread = std::env::args().any(|a| a == "--threads");

    if multi_thread {
        // Multi-threaded: spawn N OS threads, each sending through a channel
        let start = Instant::now();
        let mut total: i64 = 0;

        const BATCH: usize = 10_000;
        for batch in (0..N).step_by(BATCH) {
            let end = (batch + BATCH).min(N);
            let (tx, rx) = mpsc::channel::<i64>();
            let mut handles = Vec::new();

            for i in batch..end {
                let tx = tx.clone();
                handles.push(thread::spawn(move || {
                    tx.send(i as i64).unwrap();
                }));
            }
            drop(tx);

            while let Ok(v) = rx.recv() {
                total += v;
            }
            for h in handles {
                h.join().unwrap();
            }
        }

        let elapsed = start.elapsed();
        report("rust_mt", N, total, elapsed);
    } else {
        // Single-threaded: channel throughput (no threads, just send/recv)
        let start = Instant::now();
        let mut total: i64 = 0;

        const BATCH: usize = 10_000;
        for batch in (0..N).step_by(BATCH) {
            let end = (batch + BATCH).min(N);
            let (tx, rx) = mpsc::channel::<i64>();

            for i in batch..end {
                tx.send(i as i64).unwrap();
            }
            drop(tx);

            while let Ok(v) = rx.recv() {
                total += v;
            }
        }

        let elapsed = start.elapsed();
        report("rust_st", N, total, elapsed);
    }
}

fn report(prefix: &str, n: usize, total: i64, elapsed: std::time::Duration) {
    let expected = n as i64 * (n as i64 - 1) / 2;
    if total != expected {
        eprintln!("FAIL: expected {}, got {}", expected, total);
        std::process::exit(1);
    }
    let ns = elapsed.as_nanos() as i64;
    let ms = ns / 1_000_000;
    let per_task = ns / n as i64;
    let throughput = n as i64 * 1_000_000_000 / ns;
    println!("{}_tasks: {}", prefix, n);
    println!("{}_time_ms: {}", prefix, ms);
    println!("{}_per_task_ns: {}", prefix, per_task);
    println!("{}_tasks_per_sec: {}", prefix, throughput);
}
