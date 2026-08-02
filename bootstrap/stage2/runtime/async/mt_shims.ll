; async/mt_shims.ll -- Function pointer provider for multi-threaded executor.
;
; velac2 cannot obtain function addresses from Vela source (no &fn syntax).
; This shim returns the address of mt_worker_main as i64, so executor_mt.vl
; can pass it to __vela_thread_create.
;
; ABI: all i64 (consistent with velac2 i64 ABI).
;
; mt_worker_main is defined as a WEAK symbol here so that:
;   - Tests linking stage2_lib (which has executor_mt.vl's strong pub fn
;     mt_worker_main) get the real definition.
;   - Tests NOT linking stage2_lib get this stub (returns 0), avoiding
;     a dyld "symbol not found" error at load time. The stub is never
;     called because executor_mt_new (the only caller of
;     __vela_mt_get_worker_ptr) is also not linked.

; Weak stub — overridden by executor_mt.vl's strong definition when linked.
define weak i64 @mt_worker_main(i64 %arg) {
  ret i64 0
}

; __vela_mt_get_worker_ptr returns the address of mt_worker_main as i64.
define i64 @__vela_mt_get_worker_ptr() {
  %p = ptrtoint ptr @mt_worker_main to i64
  ret i64 %p
}
