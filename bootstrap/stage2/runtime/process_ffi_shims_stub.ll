; runtime/process_ffi_shims_stub.ll — process / IPC FFI stubs (macOS / non-Linux).
;
; DEC-039 sw-4 (pf-1). Companion to the Linux per-arch shims. macOS lacks
; memfd_create / eventfd2 and uses a different sandbox model than seccomp,
; so spawning a worker process via this ABI is unsupported on macOS today.
;
; Stub behavior:
;   * fork / execve / waitpid / kill / memfd_create / mmap_shared_rw /
;     eventfd_* — return -1 (or NULL for the mmap pointer); callers in
;     pf-2 surface ProcessFfiError.IpcFailure.
;   * no_new_privs — return 0 (no-op success; macOS uses sandbox_init).
;   * setrlimit / ftruncate / munmap / close / dup2 — call libc directly,
;     they all exist on macOS with identical signatures.
;
; Public ABI is documented in process_ffi_shims_linux_x86_64.ll.
;
; ── Design rationale (per DEC-039 sw-4 review) ────────────────────────────
; Even though fork/execve/waitpid/kill/mmap are POSIX and would work on
; macOS, this shim deliberately stubs them to -1/NULL because the higher-
; level Process-Isolated FFI feature (DEC-039) requires seccomp-bpf for
; sandbox enforcement, which is Linux-only. Allowing a partially-working
; spawn on macOS would create a security footgun: a worker process would
; load untrusted C code with no kernel-level sandbox, exactly the
; situation @isolated is designed to prevent. Failing closed at fork()
; lets the Vela layer report ProcessFfiError.IpcFailure with a clear
; "process-isolated FFI requires Linux" diagnostic.
;
; The portable POSIX ops we DO pass through (setrlimit, ftruncate, munmap,
; close, dup2) are utility primitives that the Vela layer might use for
; reasons unrelated to spawning, so passthrough is harmless.
; ──────────────────────────────────────────────────────────────────────────

declare i32 @setrlimit(i32, ptr)
declare i32 @ftruncate(i32, i64)
declare i32 @munmap(ptr, i64)
declare i32 @close(i32)
declare i32 @dup2(i32, i32)

define i32 @__vela_proc_fork() {
entry:
  ret i32 -1
}

define i32 @__vela_proc_execve(ptr %path, ptr %argv, ptr %envp) {
entry:
  ret i32 -1
}

; Encode ret_pid = -1 in low32, status = 0 in high32 → 0x00000000_FFFFFFFF.
define i64 @__vela_proc_waitpid(i32 %pid, i32 %options) {
entry:
  ret i64 4294967295
}

define i32 @__vela_proc_kill(i32 %pid, i32 %sig) {
entry:
  ret i32 -1
}

define i32 @__vela_proc_no_new_privs() {
entry:
  ret i32 0
}

define i32 @__vela_proc_setrlimit(i32 %resource, i64 %soft, i64 %hard) {
entry:
  %rlim = alloca i8, i64 16, align 8
  store i64 %soft, ptr %rlim, align 8
  %hard_slot = getelementptr inbounds i8, ptr %rlim, i64 8
  store i64 %hard, ptr %hard_slot, align 8
  %r = call i32 @setrlimit(i32 %resource, ptr %rlim)
  ret i32 %r
}

define i32 @__vela_memfd_create(ptr %name, i32 %flags) {
entry:
  ret i32 -1
}

define i32 @__vela_ftruncate(i32 %fd, i64 %size) {
entry:
  %r = call i32 @ftruncate(i32 %fd, i64 %size)
  ret i32 %r
}

define ptr @__vela_mmap_shared_rw(i32 %fd, i64 %size) {
entry:
  ret ptr null
}

define i32 @__vela_munmap(ptr %addr, i64 %size) {
entry:
  %r = call i32 @munmap(ptr %addr, i64 %size)
  ret i32 %r
}

define i32 @__vela_eventfd_create(i32 %initval, i32 %flags) {
entry:
  ret i32 -1
}

define i64 @__vela_eventfd_signal(i32 %fd, i64 %val) {
entry:
  ret i64 -1
}

define i64 @__vela_eventfd_wait(i32 %fd) {
entry:
  ret i64 -1
}

define i32 @__vela_close(i32 %fd) {
entry:
  %r = call i32 @close(i32 %fd)
  ret i32 %r
}

define i32 @__vela_dup2(i32 %oldfd, i32 %newfd) {
entry:
  %r = call i32 @dup2(i32 %oldfd, i32 %newfd)
  ret i32 %r
}

; ---------- DEC-039 pf-4d: worker re-exec / dispatch helpers (stub) ----------
; macOS: stage2 worker isolation isn't supported. The hook always reports
; "not handled" so test_entry falls through to user_main as before.

declare i64 @write(i32, ptr, i64)

define i32 @__vela_isolated_argv_is_worker_mode(i64 %argv_addr) {
entry:
  ret i32 0
}

define i64 @__vela_isolated_argv_get_mid(i64 %argv_addr) {
entry:
  ret i64 0
}

define void @__vela_eventfd_signal_fd(i32 %fd, i64 %val) {
entry:
  %slot = alloca i64, align 8
  store i64 %val, ptr %slot, align 8
  %r = call i64 @write(i32 %fd, ptr %slot, i64 8)
  ret void
}

define i64 @__vela_pf_build_worker_argv(ptr %path, i64 %mid) {
entry:
  ret i64 0
}

; ---------- pf-4d-B: worker-side IPC helpers (stub) ----------
; macOS: worker isolation not supported. All stubs return error / no-op.
; Offsets tightly coupled to marshal.vl — see linux shims for docs.

define i64 @__vela_iso_worker_recv_setup() {
entry:
  ret i64 -1
}

define i64 @__vela_iso_worker_wait_request() {
entry:
  ret i64 -1
}

define i64 @__vela_iso_worker_read_fn_id(i64 %shmem) {
entry:
  ret i64 0
}

define i64 @__vela_iso_worker_read_arg(i64 %shmem, i64 %i) {
entry:
  ret i64 0
}

define void @__vela_iso_worker_write_reply(i64 %shmem, i64 %value, i64 %error_code) {
entry:
  ret void
}

define void @__vela_iso_worker_signal_reply() {
entry:
  ret void
}
