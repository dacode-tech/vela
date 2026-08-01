// spawn_bench.go — Go async spawn benchmark.
//
// Spawns N goroutines, each sending its index through a channel.
// Measures wall-clock time and throughput. Single-threaded (GOMAXPROCS=1)
// for fair comparison with Vela's single-threaded executor.
//
// Usage:
//   go build -o spawn_bench_go spawn_bench.go
//   GOMAXPROCS=1 ./spawn_bench_go
//   GOMAXPROCS=$(nproc) ./spawn_bench_go   # multi-threaded

package main

import (
	"fmt"
	"runtime"
	"sync"
	"time"
)

const N = 100000

func main() {
	procs := runtime.GOMAXPROCS(0)
	fmt.Printf("go_gomaxprocs: %d\n", procs)

	// Warm up
	runtime.GC()

	start := time.Now()

	// Spawn N goroutines, each sending index through a channel
	// Batch size to limit concurrent goroutines (memory)
	const batchSize = 10000
	var total int64 = 0

	for batch := 0; batch < N; batch += batchSize {
		end := batch + batchSize
		if end > N {
			end = N
		}

		ch := make(chan int64, batchSize)
		var wg sync.WaitGroup
		wg.Add(end - batch)

		for i := batch; i < end; i++ {
			go func(v int64) {
				ch <- v
				wg.Done()
			}(int64(i))
		}

		// Receive and sum
		go func() {
			wg.Wait()
			close(ch)
		}()

		for v := range ch {
			total += v
		}
	}

	elapsed := time.Since(start)
	expected := int64(N) * int64(N-1) / 2

	if total != expected {
		fmt.Printf("FAIL: expected %d, got %d\n", expected, total)
		return
	}

	ms := elapsed.Milliseconds()
	perTaskNs := elapsed.Nanoseconds() / N
	throughput := int64(N) * 1000000000 / elapsed.Nanoseconds()

	fmt.Printf("go_tasks: %d\n", N)
	fmt.Printf("go_time_ms: %d\n", ms)
	fmt.Printf("go_per_task_ns: %d\n", perTaskNs)
	fmt.Printf("go_tasks_per_sec: %d\n", throughput)

	// Memory stats
	var m runtime.MemStats
	runtime.ReadMemStats(&m)
	fmt.Printf("go_mem_alloc_kb: %d\n", m.Alloc/1024)
	fmt.Printf("go_mem_sys_kb: %d\n", m.Sys/1024)
	fmt.Printf("go_mem_total_alloc_kb: %d\n", m.TotalAlloc/1024)
	fmt.Printf("go_gc_count: %d\n", m.NumGC)
}
