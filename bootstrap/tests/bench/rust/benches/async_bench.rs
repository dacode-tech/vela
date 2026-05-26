use std::sync::Arc;

use criterion::{black_box, criterion_group, criterion_main, Criterion};
use crossbeam_queue::ArrayQueue;
use tokio::runtime::Builder;
use tokio::sync::mpsc;

fn bench_spawn_poll(c: &mut Criterion) {
    let rt = Builder::new_current_thread().enable_all().build().unwrap();

    c.bench_function("spawn_poll_tokio", |b| {
        b.iter(|| {
            rt.block_on(async {
                let handle = tokio::spawn(async { black_box(42i64) });
                handle.await.unwrap()
            })
        })
    });
}

fn bench_channel(c: &mut Criterion) {
    let rt = Builder::new_current_thread().enable_all().build().unwrap();

    c.bench_function("channel_tokio_256", |b| {
        b.iter(|| {
            rt.block_on(async {
                let (tx, mut rx) = mpsc::channel::<i64>(256);
                tx.send(black_box(42)).await.unwrap();
                rx.recv().await.unwrap()
            })
        })
    });
}

fn bench_runqueue(c: &mut Criterion) {
    let q = Arc::new(ArrayQueue::<i64>::new(256));

    c.bench_function("runqueue_crossbeam", |b| {
        b.iter(|| {
            q.push(black_box(42)).unwrap();
            q.pop().unwrap()
        })
    });
}

fn bench_timer(c: &mut Criterion) {
    let rt = Builder::new_current_thread().enable_all().build().unwrap();

    c.bench_function("timer_tokio_create_cancel", |b| {
        b.iter(|| {
            rt.block_on(async {
                let sleep = tokio::time::sleep(std::time::Duration::from_secs(3600));
                tokio::pin!(sleep);
                drop(sleep);
            })
        })
    });
}

// Batch versions (N=1000 per iteration, criterion handles repetition)
fn bench_spawn_poll_batch(c: &mut Criterion) {
    let rt = Builder::new_current_thread().enable_all().build().unwrap();
    let n = 1000;

    c.bench_function("spawn_poll_batch_1000", |b| {
        b.iter(|| {
            rt.block_on(async {
                let mut handles = Vec::with_capacity(n);
                for _ in 0..n {
                    handles.push(tokio::spawn(async { black_box(42i64) }));
                }
                for h in handles {
                    h.await.unwrap();
                }
            })
        })
    });
}

fn bench_channel_batch(c: &mut Criterion) {
    let rt = Builder::new_current_thread().enable_all().build().unwrap();

    c.bench_function("channel_batch_1000", |b| {
        b.iter(|| {
            rt.block_on(async {
                let (tx, mut rx) = mpsc::channel::<i64>(256);
                for i in 0..1000i64 {
                    tx.send(i).await.unwrap();
                    rx.recv().await.unwrap();
                }
            })
        })
    });
}

fn bench_runqueue_batch(c: &mut Criterion) {
    let q = Arc::new(ArrayQueue::<i64>::new(256));

    c.bench_function("runqueue_batch_1000", |b| {
        b.iter(|| {
            for i in 0..1000i64 {
                q.push(i).unwrap();
            }
            for _ in 0..1000 {
                q.pop().unwrap();
            }
        })
    });
}

// OS thread spawn for comparison
fn bench_spawn_std_thread(c: &mut Criterion) {
    c.bench_function("spawn_std_thread", |b| {
        b.iter(|| {
            let h = std::thread::spawn(|| black_box(42i64));
            h.join().unwrap()
        })
    });
}

// Crossbeam channel (best-of-breed lock-free)
fn bench_channel_crossbeam(c: &mut Criterion) {
    c.bench_function("channel_crossbeam_256", |b| {
        let (tx, rx) = crossbeam_channel::bounded::<i64>(256);
        b.iter(|| {
            tx.send(black_box(42)).unwrap();
            rx.recv().unwrap()
        })
    });
}

// std::sync::mpsc channels
fn bench_channel_std(c: &mut Criterion) {
    c.bench_function("channel_std_unbounded", |b| {
        b.iter(|| {
            let (tx, rx) = std::sync::mpsc::channel::<i64>();
            tx.send(black_box(42)).unwrap();
            rx.recv().unwrap()
        })
    });

    c.bench_function("channel_std_bounded", |b| {
        b.iter(|| {
            let (tx, rx) = std::sync::mpsc::sync_channel::<i64>(256);
            tx.send(black_box(42)).unwrap();
            rx.recv().unwrap()
        })
    });
}

criterion_group!(
    benches,
    bench_spawn_poll,
    bench_channel,
    bench_runqueue,
    bench_timer,
    bench_spawn_poll_batch,
    bench_channel_batch,
    bench_runqueue_batch,
    bench_spawn_std_thread,
    bench_channel_crossbeam,
    bench_channel_std,
);
criterion_main!(benches);
