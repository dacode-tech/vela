// spawn_bench_mt.go — Go multi-threaded async spawn benchmark (W2).
//
// Runs N=1,2,4,8 worker configurations. Each config spawns 1K tasks
// via a shared atomic counter (goroutines fetch-and-add to grab the next
// task index, add to shared atomic sum). Stdlib only (fairness rule R2).
// Verifies sum == N*(N-1)/2 for each config (fairness rule R3).
//
// Each .go file in this directory is a standalone program built
// individually: go build -o spawn_bench_mt_go spawn_bench_mt.go
// Do NOT `go build .` (multiple main packages conflict).
//
// Usage:
//   go build -o spawn_bench_mt_go spawn_bench_mt.go
//   ./spawn_bench_mt_go

package main

import (
	"fmt"
	"sync"
	"sync/atomic"
	"time"
)

const NumTasks = 1000

func runConfig(nWorkers int) int64 {
	var nextTask int64 = 0
	var sum int64 = 0

	start := time.Now()

	var wg sync.WaitGroup
	for w := 0; w < nWorkers; w++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for {
				task := atomic.AddInt64(&nextTask, 1) - 1
				if task >= int64(NumTasks) {
					return
				}
				atomic.AddInt64(&sum, task)
			}
		}()
	}
	wg.Wait()

	elapsed := time.Since(start)
	total := atomic.LoadInt64(&sum)
	expected := int64(NumTasks) * int64(NumTasks-1) / 2
	if total != expected {
		fmt.Printf("FAIL: expected %d, got %d\n", expected, total)
		return -1
	}

	report("go_mt", nWorkers, elapsed)
	return elapsed.Nanoseconds()
}

func report(prefix string, nWorkers int, elapsed time.Duration) {
	ns := elapsed.Nanoseconds()
	ms := ns / 1000000
	perTask := ns / int64(NumTasks)
	throughput := int64(NumTasks) * 1000000000 / ns
	fmt.Printf("%s_workers: %d\n", prefix, nWorkers)
	fmt.Printf("%s_tasks: %d\n", prefix, NumTasks)
	fmt.Printf("%s_completed: %d\n", prefix, NumTasks)
	fmt.Printf("%s_time_ms: %d\n", prefix, ms)
	fmt.Printf("%s_per_task_ns: %d\n", prefix, perTask)
	fmt.Printf("%s_tasks_per_sec: %d\n", prefix, throughput)
}

func main() {
	fmt.Println("=== Go MT scaling ===")
	t1 := runConfig(1)
	if t1 < 0 {
		return
	}
	t2 := runConfig(2)
	if t2 < 0 {
		return
	}
	t4 := runConfig(4)
	if t4 < 0 {
		return
	}
	t8 := runConfig(8)
	if t8 < 0 {
		return
	}

	s2 := int64(0)
	s4 := int64(0)
	s8 := int64(0)
	if t1 > 0 {
		s2 = t1 * 100 / t2
		s4 = t1 * 100 / t4
		s8 = t1 * 100 / t8
	}
	fmt.Printf("go_mt_speedup_2: %d\n", s2)
	fmt.Printf("go_mt_speedup_4: %d\n", s4)
	fmt.Printf("go_mt_speedup_8: %d\n", s8)
}
