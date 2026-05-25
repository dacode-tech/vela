//go:build ignore

package main

import (
	"fmt"
	"os"
	"runtime/pprof"
	"sync"
	"time"
)

func main() {
	// CPU profile
	f, _ := os.Create("cpu.prof")
	pprof.StartCPUProfile(f)
	defer pprof.StopCPUProfile()

	N := 100000

	// Spawn+poll
	start := time.Now()
	var wg sync.WaitGroup
	for i := 0; i < N; i++ {
		wg.Add(1)
		go func() {
			_ = 42
			wg.Done()
		}()
	}
	wg.Wait()
	fmt.Printf("spawn_poll    N=%d  elapsed=%v  ns/op=%d\n", N, time.Since(start), time.Since(start).Nanoseconds()/int64(N))

	// Channel (buffered, cap=256)
	ch := make(chan int64, 256)
	start = time.Now()
	for i := 0; i < N; i++ {
		ch <- int64(i)
		<-ch
	}
	fmt.Printf("channel       N=%d  elapsed=%v  ns/op=%d\n", N, time.Since(start), time.Since(start).Nanoseconds()/int64(N))

	// Channel (unbuffered)
	uch := make(chan int64)
	start = time.Now()
	go func() {
		for i := 0; i < N; i++ {
			uch <- int64(i)
		}
	}()
	for i := 0; i < N; i++ {
		<-uch
	}
	fmt.Printf("chan_unbuf    N=%d  elapsed=%v  ns/op=%d\n", N, time.Since(start), time.Since(start).Nanoseconds()/int64(N))

	// Timer create+stop
	start = time.Now()
	for i := 0; i < N; i++ {
		t := time.NewTimer(time.Hour)
		t.Stop()
	}
	fmt.Printf("timer         N=%d  elapsed=%v  ns/op=%d\n", N, time.Since(start), time.Since(start).Nanoseconds()/int64(N))

	// Run queue simulation (buffered channel as FIFO)
	q := make(chan int64, 256)
	start = time.Now()
	for i := 0; i < N; i++ {
		q <- int64(i)
		<-q
	}
	fmt.Printf("run_queue     N=%d  elapsed=%v  ns/op=%d\n", N, time.Since(start), time.Since(start).Nanoseconds()/int64(N))

	// Memory profile
	mf, _ := os.Create("mem.prof")
	pprof.WriteHeapProfile(mf)
	mf.Close()

	fmt.Println("\nProfiles written: cpu.prof, mem.prof")
	fmt.Println("View with: go tool pprof cpu.prof")
}
