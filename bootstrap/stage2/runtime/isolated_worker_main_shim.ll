; runtime/isolated_worker_main_shim.ll -- pf-4d-B weak fallback for
; codegen-emitted dispatcher.
;
; When @isolated blocks exist, codegen/ffi_isolated_worker.vl emits a
; strong definition of @__vela_isolated_worker_main_for_mid that routes
; each mid to the corresponding worker_main_<mid> function. This weak
; fallback resolves the symbol for binaries with no @isolated blocks
; (including the velac2 compiler itself).

declare void @_exit(i32)

; Weak fallback: returns 1 ("unknown mid — no @isolated blocks").
define weak i64 @__vela_isolated_worker_main_for_mid(i64 %mid) {
entry:
  ret i64 1
}

; Process exit without atexit handlers (CF-2 fix). Used by
; __vela_isolated_worker_dispatch to avoid double-closing inherited
; shmem/eventfd handles.
define void @__vela_proc_exit(i32 %rc) {
entry:
  call void @_exit(i32 %rc)
  unreachable
}
