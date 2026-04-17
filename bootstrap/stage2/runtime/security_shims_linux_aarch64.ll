; runtime/security_shims_linux_aarch64.ll — seccomp-bpf + SIGSYS shims (Linux/aarch64).
;
; DEC-038 (sw-2). Installs a seccomp BPF filter into the kernel and wires a
; SIGSYS handler that records the offending syscall nr in a thread-local slot.
;
; Public ABI:
;   i32 __vela_seccomp_install(ptr filter_words, i64 len)
;   i32 __vela_sigsys_install_handler()
;   i64 __vela_sigsys_check_violation()
;
; Helpers:
;   i64 __vela_list_data_ptr(i64 handle)   ; unwrap stage1 List<u64> buffer ptr
;
; Architecture: aarch64. __NR_seccomp = 277. (See security_shims_linux_x86_64.ll
; for the x86_64 variant; only the syscall number changes.)
;
; Layout assumptions (Linux 64-bit):
;   * struct sock_fprog { u16 len; ptr filter; }            — pad to 16 bytes
;   * struct sigaction:
;       0   .. 8     sa_sigaction (function pointer)
;       8   .. 136   sa_mask      (sigset_t = 128 B on glibc and musl)
;       136 .. 140   sa_flags     (i32, with SA_SIGINFO=4)
;       140 ..       sa_restorer  (unused; we leave it NULL)
;     We allocate 256 zero-init bytes for safety.
;   * siginfo_t for SIGSYS:
;       0  signo (i32)  | 4  errno (i32) | 8  code (i32)   (12B + 4 pad = 16)
;       16 si_call_addr (ptr, 8B)
;       24 si_syscall   (i32)
;       28 si_arch      (u32)
;
; TODO(sw-3): Surface errno on prctl/seccomp failure if richer diagnostics
; become necessary. Currently returns -1 on prctl failure and passes through
; the libc syscall return on seccomp failure.

; ---------- libc / kernel decls ----------
declare i32 @prctl(i32, i64, i64, i64, i64)
declare i64 @syscall(i64, ...)
declare i32 @sigaction(i32, ptr, ptr)
declare ptr @memset(ptr, i32, i64)

; ---------- constants ----------
; PR_SET_NO_NEW_PRIVS = 38
; SECCOMP_SET_MODE_FILTER = 1
; SIGSYS = 31 (Linux)
; SA_SIGINFO = 4
; __NR_seccomp (aarch64) = 277

; ---------- TLS state for SIGSYS handler ----------
; Per-thread last-violation slot. -1 = no violation pending; otherwise the
; recorded syscall nr (sign-extended from i32). Atomic seq_cst access keeps
; the signal handler async-signal-safe: a single naturally-aligned i64 store
; lowers to a single instruction on x86_64 / aarch64 plus the appropriate
; fences, and avoids the POSIX prohibition on calling pthread_setspecific
; from a signal handler.
; initialexec TLS model: AS-safe access (single tpidr_el0 + offset load on
; aarch64) with no TLS descriptor callback. Required because the SIGSYS
; handler reads/writes this slot and TLS descriptor calls are not
; async-signal-safe. Restricts this object to static linking into the
; executable, which is how velac2 ships.
@__vela_sigsys_violation = thread_local(initialexec) global i64 -1, align 8

; =====================================================================
; i64 __vela_list_data_ptr(i64 handle)
;   stage1 List<u64> handle layout: {data, len, cap}; data is at offset 0.
; =====================================================================
define i64 @__vela_list_data_ptr(i64 %handle) {
entry:
  %p = inttoptr i64 %handle to ptr
  %d = load i64, ptr %p, align 8
  ret i64 %d
}

; =====================================================================
; i32 __vela_seccomp_install(ptr filter_words, i64 len)
; =====================================================================
define i32 @__vela_seccomp_install(ptr %filter_words, i64 %len) {
entry:
  ; Truncate len to u16 (kernel BPF program max = 65535 instructions).
  %len_u16 = trunc i64 %len to i16

  ; Build sock_fprog on stack: { i16 len, ptr filter } padded to 16 B.
  %fprog = alloca i8, i64 16, align 8
  store i16 %len_u16, ptr %fprog, align 8
  %filter_slot = getelementptr inbounds i8, ptr %fprog, i64 8
  store ptr %filter_words, ptr %filter_slot, align 8

  ; PR_SET_NO_NEW_PRIVS — required for non-root SECCOMP_SET_MODE_FILTER.
  %nnp = call i32 @prctl(i32 38, i64 1, i64 0, i64 0, i64 0)
  %nnp_ok = icmp eq i32 %nnp, 0
  br i1 %nnp_ok, label %do_seccomp, label %fail_nnp

fail_nnp:
  ; Surface a generic -EPERM-ish failure. Real errno would require
  ; __errno_location which is glibc-internal; -1 is enough for callers.
  ret i32 -1

do_seccomp:
  ; syscall(__NR_seccomp=277, SECCOMP_SET_MODE_FILTER=1, flags=0, &fprog)
  %r = call i64 (i64, ...) @syscall(i64 277, i64 1, i64 0, ptr %fprog)
  %r_i32 = trunc i64 %r to i32
  ret i32 %r_i32
}

; =====================================================================
; void __vela_sigsys_handler(i32 signum, ptr siginfo, ptr ucontext)
;   Async-signal-safe: only reads siginfo and performs a single atomic
;   store to a thread-local i64. No libc calls.
; =====================================================================
define internal void @__vela_sigsys_handler(i32 %signum, ptr %siginfo, ptr %uctx) {
entry:
  ; si_syscall lives at byte offset 24 in siginfo_t for SIGSYS.
  %p_nr = getelementptr inbounds i8, ptr %siginfo, i64 24
  %nr32 = load i32, ptr %p_nr, align 4
  %nr64 = sext i32 %nr32 to i64
  store atomic i64 %nr64, ptr @__vela_sigsys_violation seq_cst, align 8
  ret void
}

; =====================================================================
; i32 __vela_sigsys_install_handler()
; =====================================================================
define i32 @__vela_sigsys_install_handler() {
entry:
  ; --- Build struct sigaction (256 zero bytes; layout per file header). ---
  %sa = alloca i8, i64 256, align 16
  call ptr @memset(ptr %sa, i32 0, i64 256)

  ; sa_sigaction at offset 0
  store ptr @__vela_sigsys_handler, ptr %sa, align 8

  ; sa_flags = SA_SIGINFO (4) at offset 136. Both glibc and musl on
  ; x86_64/aarch64 use a 128-byte sigset_t for source compat (only the
  ; first 8 bytes are consumed by the kernel), so sa_flags is at 136
  ; under every libc we ship against.
  %flags_glibc = getelementptr inbounds i8, ptr %sa, i64 136
  store i32 4, ptr %flags_glibc, align 4

  ; sigaction(SIGSYS=31, &sa, NULL)
  %sr = call i32 @sigaction(i32 31, ptr %sa, ptr null)
  ret i32 %sr
}

; =====================================================================
; i64 __vela_sigsys_check_violation()
;   Reads + clears the per-thread last-violation slot. Returns -1 if none.
; =====================================================================
define i64 @__vela_sigsys_check_violation() {
entry:
  %v = load atomic i64, ptr @__vela_sigsys_violation seq_cst, align 8
  store atomic i64 -1, ptr @__vela_sigsys_violation seq_cst, align 8
  ret i64 %v
}
