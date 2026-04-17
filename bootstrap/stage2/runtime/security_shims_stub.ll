; runtime/security_shims_stub.ll — no-op seccomp/SIGSYS shims for non-Linux.
;
; Companion to security_shims_linux_{x86_64,aarch64}.ll. On macOS (and any
; non-Linux build) the kernel sandbox primitives (seccomp-bpf, SIGSYS via
; siginfo->si_syscall) don't exist, so the runtime intrinsics fold to no-ops.
; install/handler return success so high-level code can log "sandbox not
; enforced on this platform" without aborting; check_violation always
; returns -1 (no violation observable).
;
; Public ABI (DEC-038 sw-2):
;   i32 __vela_seccomp_install(ptr filter_words, i64 len)
;   i32 __vela_sigsys_install_handler()
;   i64 __vela_sigsys_check_violation()
;
; Plus a tiny helper used by the Vela wrapper to extract the underlying
; data buffer from a stage1 List<u64> handle (layout: {data, len, cap}):
;   i64 __vela_list_data_ptr(i64 handle)

define i32 @__vela_seccomp_install(ptr %filter_words, i64 %len) {
entry:
  ret i32 0
}

define i32 @__vela_sigsys_install_handler() {
entry:
  ret i32 0
}

define i64 @__vela_sigsys_check_violation() {
entry:
  ret i64 -1
}

; List handle layout (stage1 stdlib0/collections/list.vl): the handle is a
; pointer to {data: i64, len: i64, cap: i64}. The data field at offset 0 is
; the heap buffer holding packed sock_filter words. This helper unwraps it
; without needing a Vela-side accessor (sw-2 doesn't want to modify stage1).
define i64 @__vela_list_data_ptr(i64 %handle) {
entry:
  %p = inttoptr i64 %handle to ptr
  %d = load i64, ptr %p, align 8
  ret i64 %d
}
