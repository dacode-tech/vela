; runtime/process_ffi_shims_linux_x86_64.ll — process / IPC FFI shims (Linux x86_64).
;
; DEC-039 sw-4 (pf-1). Stable C-ABI symbols that the Vela process_ffi layer
; (pf-2) calls to fork worker processes, set up shared-memory rings via
; memfd+mmap, and synchronize through eventfds.
;
; Public ABI:
;   i32  __vela_proc_fork()
;   i32  __vela_proc_execve(ptr path, ptr argv, ptr envp)
;   i64  __vela_proc_waitpid(i32 pid, i32 options)   ; high32=status, low32=ret pid
;   i32  __vela_proc_kill(i32 pid, i32 sig)
;   i32  __vela_proc_no_new_privs()
;   i32  __vela_proc_setrlimit(i32 resource, i64 soft, i64 hard)
;   i32  __vela_memfd_create(ptr name, i32 flags)
;   i32  __vela_ftruncate(i32 fd, i64 size)
;   ptr  __vela_mmap_shared_rw(i32 fd, i64 size)
;   i32  __vela_munmap(ptr addr, i64 size)
;   i32  __vela_eventfd_create(i32 initval, i32 flags)
;   i64  __vela_eventfd_signal(i32 fd, i64 val)
;   i64  __vela_eventfd_wait(i32 fd)
;   i32  __vela_close(i32 fd)
;   i32  __vela_dup2(i32 oldfd, i32 newfd)
;
; Architecture: x86_64. Syscall numbers used directly:
;   __NR_memfd_create = 319
;   __NR_eventfd2     = 290
; Everything else goes through libc.

; ---------- libc / kernel decls ----------
declare i32 @fork()
declare i32 @execve(ptr, ptr, ptr)
declare i32 @waitpid(i32, ptr, i32)
declare i32 @kill(i32, i32)
declare i32 @prctl(i32, i64, i64, i64, i64)
declare i32 @setrlimit(i32, ptr)
declare i32 @ftruncate(i32, i64)
declare ptr @mmap(ptr, i64, i32, i32, i32, i64)
declare i32 @munmap(ptr, i64)
declare i32 @close(i32)
declare i32 @dup2(i32, i32)
declare i64 @write(i32, ptr, i64)
declare i64 @read(i32, ptr, i64)
declare i64 @syscall(i64, ...)

; =====================================================================
; i32 __vela_proc_fork()
; =====================================================================
define i32 @__vela_proc_fork() {
entry:
  %r = call i32 @fork()
  ret i32 %r
}

; =====================================================================
; i32 __vela_proc_execve(ptr path, ptr argv, ptr envp)
; =====================================================================
define i32 @__vela_proc_execve(ptr %path, ptr %argv, ptr %envp) {
entry:
  %r = call i32 @execve(ptr %path, ptr %argv, ptr %envp)
  ret i32 %r
}

; =====================================================================
; i64 __vela_proc_waitpid(i32 pid, i32 options)
;   Packs into i64: (status << 32) | (ret_pid & 0xFFFFFFFF).
;   On waitpid failure (ret == -1), low32 = -1 and high32 = 0.
; =====================================================================
define i64 @__vela_proc_waitpid(i32 %pid, i32 %options) {
entry:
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

; =====================================================================
; i32 __vela_proc_kill(i32 pid, i32 sig)
; =====================================================================
define i32 @__vela_proc_kill(i32 %pid, i32 %sig) {
entry:
  %r = call i32 @kill(i32 %pid, i32 %sig)
  ret i32 %r
}

; =====================================================================
; i32 __vela_proc_no_new_privs()
;   prctl(PR_SET_NO_NEW_PRIVS=38, 1, 0, 0, 0)
; =====================================================================
define i32 @__vela_proc_no_new_privs() {
entry:
  %r = call i32 @prctl(i32 38, i64 1, i64 0, i64 0, i64 0)
  ret i32 %r
}

; =====================================================================
; i32 __vela_proc_setrlimit(i32 resource, i64 soft, i64 hard)
;   struct rlimit { rlim_t rlim_cur; rlim_t rlim_max; } — both u64 on Linux.
; =====================================================================
define i32 @__vela_proc_setrlimit(i32 %resource, i64 %soft, i64 %hard) {
entry:
  %rlim = alloca i8, i64 16, align 8
  store i64 %soft, ptr %rlim, align 8
  %hard_slot = getelementptr inbounds i8, ptr %rlim, i64 8
  store i64 %hard, ptr %hard_slot, align 8
  %r = call i32 @setrlimit(i32 %resource, ptr %rlim)
  ret i32 %r
}

; =====================================================================
; i32 __vela_memfd_create(ptr name, i32 flags)
;   syscall(__NR_memfd_create=319, name, flags)
; =====================================================================
define i32 @__vela_memfd_create(ptr %name, i32 %flags) {
entry:
  %flags_i64 = sext i32 %flags to i64
  %r = call i64 (i64, ...) @syscall(i64 319, ptr %name, i64 %flags_i64)
  %r_i32 = trunc i64 %r to i32
  ret i32 %r_i32
}

; =====================================================================
; i32 __vela_ftruncate(i32 fd, i64 size)
; =====================================================================
define i32 @__vela_ftruncate(i32 %fd, i64 %size) {
entry:
  %r = call i32 @ftruncate(i32 %fd, i64 %size)
  ret i32 %r
}

; =====================================================================
; ptr __vela_mmap_shared_rw(i32 fd, i64 size)
;   mmap(NULL, size, PROT_READ|PROT_WRITE=3, MAP_SHARED=1, fd, 0).
;   Returns NULL on MAP_FAILED ((void*)-1).
; =====================================================================
define ptr @__vela_mmap_shared_rw(i32 %fd, i64 %size) {
entry:
  %p = call ptr @mmap(ptr null, i64 %size, i32 3, i32 1, i32 %fd, i64 0)
  %p_i = ptrtoint ptr %p to i64
  %failed = icmp eq i64 %p_i, -1
  br i1 %failed, label %fail, label %ok
fail:
  ret ptr null
ok:
  ret ptr %p
}

; =====================================================================
; i32 __vela_munmap(ptr addr, i64 size)
; =====================================================================
define i32 @__vela_munmap(ptr %addr, i64 %size) {
entry:
  %r = call i32 @munmap(ptr %addr, i64 %size)
  ret i32 %r
}

; =====================================================================
; i32 __vela_eventfd_create(i32 initval, i32 flags)
;   syscall(__NR_eventfd2=290, initval, flags)
; =====================================================================
define i32 @__vela_eventfd_create(i32 %initval, i32 %flags) {
entry:
  %iv = sext i32 %initval to i64
  %fl = sext i32 %flags to i64
  %r = call i64 (i64, ...) @syscall(i64 290, i64 %iv, i64 %fl)
  %r_i32 = trunc i64 %r to i32
  ret i32 %r_i32
}

; =====================================================================
; i64 __vela_eventfd_signal(i32 fd, i64 val)
;   write(fd, &val, 8). Returns write() return value.
; =====================================================================
define i64 @__vela_eventfd_signal(i32 %fd, i64 %val) {
entry:
  %slot = alloca i64, align 8
  store i64 %val, ptr %slot, align 8
  %r = call i64 @write(i32 %fd, ptr %slot, i64 8)
  ret i64 %r
}

; =====================================================================
; i64 __vela_eventfd_wait(i32 fd)
;   read(fd, &val, 8); returns the i64 value (or -1 on error).
; =====================================================================
define i64 @__vela_eventfd_wait(i32 %fd) {
entry:
  %slot = alloca i64, align 8
  store i64 0, ptr %slot, align 8
  %r = call i64 @read(i32 %fd, ptr %slot, i64 8)
  %ok = icmp eq i64 %r, 8
  br i1 %ok, label %got, label %fail
got:
  %v = load i64, ptr %slot, align 8
  ret i64 %v
fail:
  ret i64 -1
}

; =====================================================================
; i32 __vela_close(i32 fd)
; =====================================================================
define i32 @__vela_close(i32 %fd) {
entry:
  %r = call i32 @close(i32 %fd)
  ret i32 %r
}

; =====================================================================
; i32 __vela_dup2(i32 oldfd, i32 newfd)
; =====================================================================
define i32 @__vela_dup2(i32 %oldfd, i32 %newfd) {
entry:
  %r = call i32 @dup2(i32 %oldfd, i32 %newfd)
  ret i32 %r
}
declare i32 @strcmp(ptr, ptr)
declare i64 @strtoull(ptr, ptr, i32)
declare i32 @snprintf(ptr, i64, ptr, ...)

@.__pf_wm_lit  = private unnamed_addr constant [14 x i8] c"--worker-mode\00"
@.__pf_fmt_lu  = private unnamed_addr constant [4 x i8]  c"%lu\00"

; Returns 1 if argv[1] equals "--worker-mode" (cstring), else 0.
; argv_addr is a u64 holding the address of the argv array (ptr to ptr).
define i32 @__vela_isolated_argv_is_worker_mode(i64 %argv_addr) {
entry:
  %argv = inttoptr i64 %argv_addr to ptr
  %s1_ptr = getelementptr ptr, ptr %argv, i64 1
  %a1 = load ptr, ptr %s1_ptr
  %is_null = icmp eq ptr %a1, null
  br i1 %is_null, label %nope, label %do_cmp
do_cmp:
  %r = call i32 @strcmp(ptr %a1, ptr @.__pf_wm_lit)
  %eq = icmp eq i32 %r, 0
  %r32 = zext i1 %eq to i32
  ret i32 %r32
nope:
  ret i32 0
}

; Parses argv[2] as a base-10 u64 (atoi-like). Returns 0 on parse failure.
define i64 @__vela_isolated_argv_get_mid(i64 %argv_addr) {
entry:
  %argv = inttoptr i64 %argv_addr to ptr
  %s2_ptr = getelementptr ptr, ptr %argv, i64 2
  %a2 = load ptr, ptr %s2_ptr
  %is_null = icmp eq ptr %a2, null
  br i1 %is_null, label %zero, label %do_parse
do_parse:
  %v = call i64 @strtoull(ptr %a2, ptr null, i32 10)
  ret i64 %v
zero:
  ret i64 0
}

; Writes 8-byte LE val to fd. Used to signal an eventfd from the worker
; stub when no Vela WorkerHandle is available (worker has only the dup2'd
; integer fds 3/4/5).
define void @__vela_eventfd_signal_fd(i32 %fd, i64 %val) {
entry:
  %slot = alloca i64, align 8
  store i64 %val, ptr %slot, align 8
  %r = call i64 @write(i32 %fd, ptr %slot, i64 8)
  ret void
}

; Builds a 4-slot argv array [path, "--worker-mode", "<mid>", NULL] on the
; heap. Returns the address of the argv array. mid_buf is also heap-
; allocated; both leak on exec failure (child path; OS reclaims on _exit).
define i64 @__vela_pf_build_worker_argv(ptr %path, i64 %mid) {
entry:
  %argv = call ptr @malloc(i64 32)
  %mid_buf = call ptr @malloc(i64 24)
  call i32 (ptr, i64, ptr, ...) @snprintf(ptr %mid_buf, i64 24, ptr @.__pf_fmt_lu, i64 %mid)
  store ptr %path, ptr %argv, align 8
  %s1 = getelementptr ptr, ptr %argv, i64 1
  store ptr @.__pf_wm_lit, ptr %s1, align 8
  %s2 = getelementptr ptr, ptr %argv, i64 2
  store ptr %mid_buf, ptr %s2, align 8
  %s3 = getelementptr ptr, ptr %argv, i64 3
  store ptr null, ptr %s3, align 8
  %addr = ptrtoint ptr %argv to i64
  ret i64 %addr
}

declare ptr @malloc(i64)

; ---------- pf-4d-B: worker-side IPC helpers ----------
; These helpers mirror the marshal.vl wire format. Offsets are tightly
; coupled to marshal.vl constants:
;   HEADER_SIZE = 32 (magic:8, fn_id:8, n_params:8, status:8)
;   RESULTS_REGION_OFFSET = 2048
;   MARSHAL_REPLY_MAGIC = 0x56454C4146494344
;   TAG_U64 = 0
; If marshal.vl wire format changes, these MUST change together.

; i64 @__vela_iso_worker_recv_setup() — mmap fd 3 (shmem), 64KB.
; Returns shmem base addr as i64, or -1 on failure.
define i64 @__vela_iso_worker_recv_setup() {
entry:
  ; mmap(NULL, 65536, PROT_READ|PROT_WRITE=3, MAP_SHARED=1, fd=3, offset=0)
  %p = call ptr @mmap(ptr null, i64 65536, i32 3, i32 1, i32 3, i64 0)
  %p_i = ptrtoint ptr %p to i64
  %failed = icmp eq i64 %p_i, -1
  br i1 %failed, label %fail, label %ok
fail:
  ret i64 -1
ok:
  ret i64 %p_i
}

; i64 @__vela_iso_worker_wait_request() — read 8 bytes from fd 4 (eventfd).
; Returns 0 on success, -1 on failure/EOF.
define i64 @__vela_iso_worker_wait_request() {
entry:
  %slot = alloca i64, align 8
  store i64 0, ptr %slot, align 8
  %r = call i64 @read(i32 4, ptr %slot, i64 8)
  %ok = icmp eq i64 %r, 8
  br i1 %ok, label %got, label %fail
got:
  ret i64 0
fail:
  ret i64 -1
}

; i64 @__vela_iso_worker_read_fn_id(i64 %shmem) — load fn_id at offset 8.
define i64 @__vela_iso_worker_read_fn_id(i64 %shmem) {
entry:
  %base = inttoptr i64 %shmem to ptr
  %fn_ptr = getelementptr i8, ptr %base, i64 8
  %fn_id = load i64, ptr %fn_ptr, align 8
  ret i64 %fn_id
}

; i64 @__vela_iso_worker_read_arg(i64 %shmem, i64 %i) — read arg value.
; Layout: args start at offset 32 (HEADER_SIZE), each arg is [tag:8, value:8].
; Returns value at offset 32 + i*16 + 8.
define i64 @__vela_iso_worker_read_arg(i64 %shmem, i64 %i) {
entry:
  %base = inttoptr i64 %shmem to ptr
  %off0 = mul i64 %i, 16
  %off1 = add i64 %off0, 40
  %arg_ptr = getelementptr i8, ptr %base, i64 %off1
  %val = load i64, ptr %arg_ptr, align 8
  ret i64 %val
}

; void @__vela_iso_worker_write_reply(i64 %shmem, i64 %value, i64 %error_code)
; Writes reply into shmem per marshal_decode_result layout.
define void @__vela_iso_worker_write_reply(i64 %shmem, i64 %value, i64 %error_code) {
entry:
  %base = inttoptr i64 %shmem to ptr
  ; status at offset 24
  %status_ptr = getelementptr i8, ptr %base, i64 24
  store i64 %error_code, ptr %status_ptr, align 8
  ; reply magic at RESULTS_REGION_OFFSET (2048)
  %magic_ptr = getelementptr i8, ptr %base, i64 2048
  ; MARSHAL_REPLY_MAGIC = 0x56454C4146494344 ("VELAFICD" LE) = 6216458703890629444
  store i64 6216458703890629444, ptr %magic_ptr, align 8
  ; result_count at 2056
  %cnt_ptr = getelementptr i8, ptr %base, i64 2056
  store i64 1, ptr %cnt_ptr, align 8
  ; tag at 2064 (TAG_U64 = 0)
  %tag_ptr = getelementptr i8, ptr %base, i64 2064
  store i64 0, ptr %tag_ptr, align 8
  ; value at 2072
  %val_ptr = getelementptr i8, ptr %base, i64 2072
  store i64 %value, ptr %val_ptr, align 8
  ret void
}

; void @__vela_iso_worker_signal_reply() — write 8 bytes (1) to fd 5.
define void @__vela_iso_worker_signal_reply() {
entry:
  %slot = alloca i64, align 8
  store i64 1, ptr %slot, align 8
  %r = call i64 @write(i32 5, ptr %slot, i64 8)
  ret void
}
