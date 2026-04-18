; runtime/isolated_dispatch_shims.ll -- DEC-039 pf-4c stub runtime for
; @isolated FFI dispatch entry points.
;
; codegen/ffi_isolated.vl emits calls to these symbols at every
; @isolated foreign call site (and at __vela_user_main entry, for the
; per-module register call). The full dispatch implementation lives in
; src/runtime/security/isolated_dispatch.vl (Vela), but that file
; depends on List<u64> / volatile shims that aren't part of the
; userland runtime link set today, so we ship these as no-op shims
; until pf-4d wires the real worker round-trip.
;
; Contracts (must match codegen/ffi_isolated.vl + isolated_dispatch.vl):
;
;   void __vela_isolated_register_module(i64 mid, i64 pool, i64 restart,
;                                         i64 timeout_ms, i64 max_mem)
;       Records per-module config. Stub: no-op.
;
;   void __vela_iso_pack_arg(i64 args_addr, i64 i, i64 tag, i64 val)
;       Packs one (tag, value) pair into args_addr at slot i.
;       Stub: writes the (tag, val) pair so the caller's load (or a
;       future real dispatcher reading the buffer) sees consistent data.
;
;   i64 __vela_isolated_dispatch_call(i64 mid, i64 fid, i64 n_args,
;                                      i64 args_addr, i64 out_addr)
;       Stub: writes 0 to out_addr (when non-zero) so the caller's
;       `load i64, ptr %out` returns a defined value, then returns
;       -7 (ISO_ERR_NO_WORKER) -- pf-4d will replace this with the
;       real worker round-trip.

; void @__vela_isolated_register_module(i64, i64, i64, i64, i64)
define void @__vela_isolated_register_module(i64 %mid, i64 %pool,
                                              i64 %restart, i64 %timeout,
                                              i64 %maxmem) {
entry:
  ret void
}

; void @__vela_iso_pack_arg(i64 args_addr, i64 i, i64 tag, i64 val)
define void @__vela_iso_pack_arg(i64 %args_addr, i64 %i,
                                  i64 %tag, i64 %val) {
entry:
  %args_ptr = inttoptr i64 %args_addr to ptr
  ; offset = i * 16
  %off = mul i64 %i, 16
  %tag_addr = getelementptr i8, ptr %args_ptr, i64 %off
  store volatile i64 %tag, ptr %tag_addr
  %off_v = add i64 %off, 8
  %val_addr = getelementptr i8, ptr %args_ptr, i64 %off_v
  store volatile i64 %val, ptr %val_addr
  ret void
}

; i64 @__vela_isolated_dispatch_call(i64 mid, i64 fid, i64 n_args,
;                                     i64 args_addr, i64 out_addr)
define i64 @__vela_isolated_dispatch_call(i64 %mid, i64 %fid, i64 %n_args,
                                           i64 %args_addr, i64 %out_addr) {
entry:
  %is_null = icmp eq i64 %out_addr, 0
  br i1 %is_null, label %ret, label %store

store:
  %out_ptr = inttoptr i64 %out_addr to ptr
  store volatile i64 0, ptr %out_ptr
  br label %ret

ret:
  ; -7 = ISO_ERR_NO_WORKER (mirrors marshal_call.vl ERR_NO_WORKER).
  ret i64 -7
}

; ---------- pf-4d-A worker hook stub ----------
; Always returns 0 ("not a worker invocation") so test_entry falls
; through to user_main. Real impl lives in
; src/runtime/security/isolated_dispatch.vl and ships in stage2_lib.
define i32 @__vela_isolated_worker_dispatch(i32 %argc, i64 %argv, i64 %out_rc) {
entry:
  ret i32 0
}
