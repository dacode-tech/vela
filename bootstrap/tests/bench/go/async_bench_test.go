package async_bench

import (
	"sync"
	"testing"
	"time"
)

// BenchmarkSpawnPoll measures goroutine spawn + synchronous wait overhead.
// Vela equivalent: spawn a task that immediately returns, poll to completion.
func BenchmarkSpawnPoll(b *testing.B) {
	for i := 0; i < b.N; i++ {
		var wg sync.WaitGroup
		wg.Add(1)
		go func() {
			_ = 42
			wg.Done()
		}()
		wg.Wait()
	}
}

// BenchmarkChannel measures buffered channel send+recv throughput.
// Buffer size 256 matches Vela's ring buffer capacity.
func BenchmarkChannel(b *testing.B) {
	ch := make(chan int64, 256)
	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		ch <- int64(i)
		<-ch
	}
}

// BenchmarkChannelUnbuffered measures unbuffered channel send+recv.
// Worst case for Go: requires goroutine rendezvous.
func BenchmarkChannelUnbuffered(b *testing.B) {
	ch := make(chan int64)
	go func() {
		for {
			v, ok := <-ch
			if !ok {
				return
			}
			_ = v
		}
	}()
	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		ch <- int64(i)
	}
	b.StopTimer()
	close(ch)
}

// BenchmarkRunQueue uses a buffered channel (cap=256) as a FIFO queue
// to measure raw enqueue/dequeue throughput. Go doesn't expose its
// internal run queue, so this is the closest equivalent.
func BenchmarkRunQueue(b *testing.B) {
	q := make(chan int64, 256)
	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		q <- int64(i)
		<-q
	}
}

// BenchmarkTimer measures timer creation + stop overhead.
// Vela equivalent: inserting into and removing from the timer heap.
func BenchmarkTimer(b *testing.B) {
	for i := 0; i < b.N; i++ {
		t := time.NewTimer(time.Hour)
		t.Stop()
	}
}

// BenchmarkTimerAfterFunc measures time.AfterFunc with immediate fire.
func BenchmarkTimerAfterFunc(b *testing.B) {
	var wg sync.WaitGroup
	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		wg.Add(1)
		time.AfterFunc(0, func() {
			wg.Done()
		})
		wg.Wait()
	}
}

// BenchmarkSpawnPoll_1M stress-tests spawning 1M goroutines per iteration.
func BenchmarkSpawnPoll_1M(b *testing.B) {
	const N = 1_000_000
	for i := 0; i < b.N; i++ {
		var wg sync.WaitGroup
		wg.Add(N)
		for j := 0; j < N; j++ {
			go func() {
				_ = 42
				wg.Done()
			}()
		}
		wg.Wait()
	}
}

// BenchmarkChannelThroughput measures sustained channel throughput
// with producer and consumer in separate goroutines over 1 second.
func BenchmarkChannelThroughput(b *testing.B) {
	ch := make(chan int64, 256)
	done := make(chan struct{})

	// Consumer
	go func() {
		for range ch {
		}
		close(done)
	}()

	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		ch <- int64(i)
	}
	b.StopTimer()
	close(ch)
	<-done
}
