; runtime/process_ffi_shims_darwin.ll — process FFI shims (macOS / Darwin).
;
; Implements fork/execve/waitpid/kill using real POSIX libc calls so that
; `vela mod build` can spawn compiler subprocesses on macOS.
;
; DEC-039 @isolated FFI features (memfd_create, eventfd, mmap_shared_rw,
; worker re-exec) remain stubbed — they require Linux-specific kernel
; primitives (seccomp-bpf, memfd). If process-isolated FFI is needed on
; macOS, a future revision can use sandbox_init(3) + shared memory.
;
; ABI matches velac2 declarations (from typed-ABI codegen):
;   declare i64 @__vela_proc_fork()
;   declare i64 @__vela_proc_execve(ptr, i64, i64)
;   declare i64 @__vela_proc_waitpid(i64, i64)
;   declare i64 @__vela_proc_kill(i64, i64)

declare i32 @fork()
declare i32 @execve(ptr, ptr, ptr)
declare i32 @waitpid(i32, ptr, i32)
declare i32 @kill(i32, i32)
declare i32 @setrlimit(i32, ptr)
declare i32 @ftruncate(i32, i64)
declare i32 @munmap(ptr, i64)
declare i32 @close(i32)
declare i32 @dup2(i32, i32)
declare i64 @write(i32, ptr, i64)
declare ptr @malloc(i64)

; ---- Process spawning (real implementations) ----

; Returns i64: sext of fork() result so Vela's `if pid < 0` works correctly.
define i64 @__vela_proc_fork() {
entry:
  %r = call i32 @fork()
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; execve: path is a Vela string (LPS pointer = C-string-compatible ptr).
; argv/envp are passed as i64 holding pointer addresses from Vela u64.
; If envp is 0 (null), execve inherits empty environment (OK for compiler invocations).
define i64 @__vela_proc_execve(ptr %path, i64 %argv_i64, i64 %envp_i64) {
entry:
  %argv = inttoptr i64 %argv_i64 to ptr
  %envp = inttoptr i64 %envp_i64 to ptr
  %r = call i32 @execve(ptr %path, ptr %argv, ptr %envp)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; Pack waitpid result: high32 = raw status word, low32 = returned pid (or -1).
; pid is passed as u64 from Vela; truncate to i32 for waitpid.
define i64 @__vela_proc_waitpid(i64 %pid_i64, i64 %options_i64) {
entry:
  %pid = trunc i64 %pid_i64 to i32
  %options = trunc i64 %options_i64 to i32
  %status_slot = alloca i32, align 4
  store i32 0, ptr %status_slot, align 4
  %r = call i32 @waitpid(i32 %pid, ptr %status_slot, i32 %options)
  %r_i64 = sext i32 %r to i64
  %r_lo = and i64 %r_i64, 4294967295
  %status = load i32, ptr %status_slot, align 4
  %status_z = zext i32 %status to i64
  %status_hi = shl i64 %status_z, 32
  %packed = or i64 %status_hi, %r_lo
  ret i64 %packed
}

define i64 @__vela_proc_kill(i64 %pid_i64, i64 %sig_i64) {
entry:
  %pid = trunc i64 %pid_i64 to i32
  %sig = trunc i64 %sig_i64 to i32
  %r = call i32 @kill(i32 %pid, i32 %sig)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; ---- POSIX utilities (pass-through) ----

define i32 @__vela_proc_no_new_privs() {
entry:
  ; macOS doesn't have prctl(PR_SET_NO_NEW_PRIVS). No-op.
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

define i32 @__vela_ftruncate(i32 %fd, i64 %size) {
entry:
  %r = call i32 @ftruncate(i32 %fd, i64 %size)
  ret i32 %r
}

define i32 @__vela_munmap(ptr %addr, i64 %size) {
entry:
  %r = call i32 @munmap(ptr %addr, i64 %size)
  ret i32 %r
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

; ---- Linux-only stubs (memfd, eventfd, shared mmap, worker isolation) ----

define i32 @__vela_memfd_create(ptr %name, i32 %flags) {
entry:
  ret i32 -1
}

define ptr @__vela_mmap_shared_rw(i32 %fd, i64 %size) {
entry:
  ret ptr null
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

; ---- DEC-039 pf-4d: worker re-exec / dispatch helpers (stub) ----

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

; ---- pf-4d-B: worker-side IPC helpers (stub) ----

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
