; FFI boundary-check shims (DEC-037 Phase D).
;
; These stubs let the compiler emit `call @__vela_check_ptr_readable` at
; every FFI call-site without crashing at runtime. They always return
; "safe" (i1 1 / void). Phase F will replace them with real probes:
;   * mprotect-aware page probe
;   * canary / stack-guard verification
;   * optional trap-on-failure → __vela_panic_ffi_violation
;
; Naming follows the __vela_ compiler-intrinsic convention
; (memory P-LIVE-046 / "intrinsic naming").

define i1 @__vela_check_ptr_readable(ptr %p, i64 %size) {
entry:
  ret i1 1
}

define void @__vela_check_canary(ptr %p) {
entry:
  ret void
}
