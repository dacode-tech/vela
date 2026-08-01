; async/mt_shims.ll -- Function pointer provider for multi-threaded executor.
;
; velac2 cannot obtain function addresses from Vela source (no &fn syntax).
; This shim returns the address of mt_worker_main as i64, so executor_mt.vl
; can pass it to __vela_thread_create.
;
; ABI: all i64 (consistent with velac2 i64 ABI).

; mt_worker_main is defined in executor_mt.vl (pub fn -> ExternalLinkage).
declare i64 @mt_worker_main(i64)

; __vela_mt_get_worker_ptr returns the address of mt_worker_main as i64.
define i64 @__vela_mt_get_worker_ptr() {
  %p = ptrtoint ptr @mt_worker_main to i64
  ret i64 %p
}
