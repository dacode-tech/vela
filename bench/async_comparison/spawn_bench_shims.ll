; spawn_bench_shims.ll — Standalone shims for bench/async_comparison/spawn_bench.vl
;
; Provides the passthrough poll fn + pointer getter so the Vela spawn bench
; can be compiled and linked without the Bazel test runtime. Mirrors the
; pattern in bootstrap/tests/velac2/test_executor_provider.ll.
;
; Compile alongside spawn_bench.vl:
;   velac2 spawn_bench.vl -o spawn_bench.ll
;   clang++ -O2 spawn_bench.ll spawn_bench_shims.ll -o spawn_bench_vl

; ===========================================================================
; Test poll function: returns task_data unchanged (passthrough)
; Signature: fn(task_data: i64, waker_ptr: i64) -> i64
; ===========================================================================
define i64 @test_exec_poll_passthrough(i64 %task_data, i64 %waker_ptr) {
entry:
  ret i64 %task_data
}

; ===========================================================================
; Address getter — returns function pointer as i64
; ===========================================================================
define i64 @get_test_exec_poll_passthrough_ptr() {
entry:
  %ptr = ptrtoint ptr @test_exec_poll_passthrough to i64
  ret i64 %ptr
}
