use std::collections::BinaryHeap;
use std::cmp::Reverse;
use std::sync::Arc;
use std::time::Instant;

use crossbeam_queue::ArrayQueue;
use tokio::runtime::Builder;
use tokio::sync::mpsc;

fn main() {
    let n: usize = 100_000;

    println!("=== Rust Async Runtime Benchmarks (N={}) ===", n);

    // Spawn+poll (tokio single-thread)
    let rt = Builder::new_current_thread().enable_all().build().unwrap();
    let start = Instant::now();
    rt.block_on(async {
        let mut handles = Vec::with_capacity(n);
        for _ in 0..n {
            handles.push(tokio::spawn(async { 42i64 }));
        }
        for h in handles {
            h.await.unwrap();
        }
    });
    let elapsed = start.elapsed();
    println!(
        "spawn_poll    N={}  elapsed={:?}  ns/op={}",
        n,
        elapsed,
        elapsed.as_nanos() / n as u128
    );

    // Channel (tokio mpsc, bounded=256)
    let start = Instant::now();
    rt.block_on(async {
        let (tx, mut rx) = mpsc::channel::<i64>(256);
        for i in 0..n as i64 {
            tx.send(i).await.unwrap();
            rx.recv().await.unwrap();
        }
    });
    let elapsed = start.elapsed();
    println!(
        "channel       N={}  elapsed={:?}  ns/op={}",
        n,
        elapsed,
        elapsed.as_nanos() / n as u128
    );

    // RunQueue (crossbeam ArrayQueue)
    let q = Arc::new(ArrayQueue::<i64>::new(256));
    let start = Instant::now();
    for i in 0..n as i64 {
        q.push(i).unwrap();
        q.pop().unwrap();
    }
    let elapsed = start.elapsed();
    println!(
        "runqueue      N={}  elapsed={:?}  ns/op={}",
        n,
        elapsed,
        elapsed.as_nanos() / n as u128
    );

    // Timer (create + cancel)
    let start = Instant::now();
    rt.block_on(async {
        for _ in 0..n {
            let sleep = tokio::time::sleep(std::time::Duration::from_secs(3600));
            tokio::pin!(sleep);
            drop(sleep);
        }
    });
    let elapsed = start.elapsed();
    println!(
        "timer         N={}  elapsed={:?}  ns/op={}",
        n,
        elapsed,
        elapsed.as_nanos() / n as u128
    );

    // BinaryHeap drain (fair comparison with Vela timer_advance):
    // Insert N items, then pop all — measures O(log N) sift-down per pop.
    let n_heap: usize = 10_000;
    let mut heap: BinaryHeap<Reverse<u64>> = BinaryHeap::with_capacity(n_heap);
    for i in 0..n_heap as u64 {
        heap.push(Reverse(i));
    }
    let start = Instant::now();
    while heap.pop().is_some() {}
    let elapsed = start.elapsed();
    println!(
        "heap_drain    N={}  elapsed={:?}  ns/op={}",
        n_heap,
        elapsed,
        elapsed.as_nanos() / n_heap as u128
    );

    // BinaryHeap push+pop (fair comparison with Vela timer_reg+advance):
    let mut heap2: BinaryHeap<Reverse<(u64, u64)>> = BinaryHeap::with_capacity(n_heap);
    for i in 0..n_heap as u64 {
        heap2.push(Reverse((i, i)));
    }
    let start = Instant::now();
    // Pop all with sift-down (same as Vela timer_advance draining)
    let mut count = 0u64;
    while heap2.pop().is_some() {
        count += 1;
    }
    let elapsed = start.elapsed();
    println!(
        "heap_drain2   N={}  elapsed={:?}  ns/op={} (tuple items)",
        n_heap,
        elapsed,
        elapsed.as_nanos() / n_heap as u128
    );
    // Use count to prevent optimization
    if count == 0 { println!("unexpected"); }

    // Crossbeam channel (best-of-breed lock-free)
    let (tx, rx) = crossbeam_channel::bounded::<i64>(256);
    let start = Instant::now();
    for i in 0..n as i64 {
        tx.send(i).unwrap();
        rx.recv().unwrap();
    }
    let elapsed = start.elapsed();
    println!(
        "channel_xbeam N={}  elapsed={:?}  ns/op={}",
        n,
        elapsed,
        elapsed.as_nanos() / n as u128
    );

    // std::thread spawn (OS threads, like Go goroutines for comparison)
    let n_threads = 10_000; // OS threads are expensive
    let start = Instant::now();
    let mut handles = Vec::with_capacity(n_threads);
    for _ in 0..n_threads {
        handles.push(std::thread::spawn(|| 42i64));
    }
    for h in handles {
        h.join().unwrap();
    }
    let elapsed = start.elapsed();
    println!(
        "spawn_thread  N={}  elapsed={:?}  ns/op={}",
        n_threads,
        elapsed,
        elapsed.as_nanos() / n_threads as u128
    );

    println!("\nDone. For detailed profiling:");
    println!("  cargo bench");
    println!("  cargo flamegraph -- (requires cargo-flamegraph)");
}
