// gen_bench.go — Go generator iteration benchmark (W4).
//
// Iterates 1M values from a goroutine+channel producer, sums and verifies.
// Go's channel+close is the idiomatic multi-value producer pattern.
//
// Usage:
//   go build -o gen_bench_go gen_bench.go
//   ./gen_bench_go

package main

import (
	"fmt"
	"time"
)

const N = int64(1000000)

func counter(out chan<- int64) {
	for i := int64(0); i < N; i++ {
		out <- i
	}
	close(out)
}

func main() {
	fmt.Println("=== Go generator iteration ===")
	start := time.Now()

	ch := make(chan int64, 256)
	go counter(ch)

	var sum int64 = 0
	var count int64 = 0
	for v := range ch {
		sum += v
		count++
	}

	elapsed := time.Since(start)
	expected := N * (N - 1) / 2
	if sum != expected {
		fmt.Printf("FAIL: expected %d, got %d\n", expected, sum)
		return
	}

	ns := elapsed.Nanoseconds()
	ms := ns / 1000000
	perValue := ns / N
	throughput := N * 1000000000 / ns
	fmt.Printf("go_gen_values: %d\n", N)
	fmt.Printf("go_gen_count: %d\n", count)
	fmt.Printf("go_gen_time_ms: %d\n", ms)
	fmt.Printf("go_gen_per_value_ns: %d\n", perValue)
	fmt.Printf("go_gen_values_per_sec: %d\n", throughput)
}
