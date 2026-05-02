; fs_helpers.ll -- Portable libc filesystem syscall wrappers (p33-A1).
;
; Provides primitives used by stdlib/fs_io.vl. All functions accept/return
; i64 for velac1/velac2 ABI compatibility (see net_helpers.ll for the same
; convention). Strings are passed as ptr — Vela strings are NUL-terminated
; length-prefixed buffers, so the data pointer is a valid C string.
;
; Platform-specific helpers (struct stat layout, errno location, dirent
; d_name offset) live in fs_helpers_darwin.ll / fs_helpers_linux.ll and
; are selected via Bazel platform select.

; --- libc declarations ---
declare i32 @open(ptr, i32, ...)
declare i32 @close(i32)
declare i64 @read(i32, ptr, i64)
declare i64 @write(i32, ptr, i64)
declare i32 @unlink(ptr)
declare i32 @rmdir(ptr)
declare i32 @rename(ptr, ptr)
declare i32 @mkdir(ptr, i32)
declare i32 @access(ptr, i32)
declare ptr @realpath(ptr, ptr)
declare ptr @opendir(ptr)
declare i32 @closedir(ptr)
declare i64 @lseek(i32, i64, i32)
declare ptr @malloc(i64)
declare void @free(ptr)
declare i64 @strlen(ptr)
declare ptr @memcpy(ptr, ptr, i64)
declare i32 @getpid()
declare ptr @__vela_string_from_ptr_len(ptr, i64)
declare ptr @__vela_raw_cstr(ptr)

; --- Open flag constants encoded into helper-specific functions ---
; fs_open_read(path) -> fd or -1
; Linux: O_RDONLY = 0
; macOS: O_RDONLY = 0
; (identical on both platforms)
define i64 @fs_open_read(ptr %path) {
  %fd = call i32 (ptr, i32, ...) @open(ptr %path, i32 0)
  %r = sext i32 %fd to i64
  ret i64 %r
}

; fs_open_write(path, mode) -> fd or -1
; Opens with O_WRONLY | O_CREAT | O_TRUNC.
; Linux: O_WRONLY=1, O_CREAT=0x40 (64), O_TRUNC=0x200 (512) -> 0x241 (577)
; macOS: O_WRONLY=1, O_CREAT=0x200 (512), O_TRUNC=0x400 (1024) -> 0x601 (1537)
; Choose at link time via fs_helpers_<platform>.ll providing the constant
; through @__fs_open_write_flags. Default here for the case where the
; platform symbol is missing (treat as Linux flags).
@__fs_open_write_flags = weak global i32 577
@__fs_open_append_flags = weak global i32 1089  ; Linux: O_WRONLY|O_CREAT|O_APPEND (1|64|1024)

define i64 @fs_open_write(ptr %path, i64 %mode) {
  %flags = load i32, ptr @__fs_open_write_flags
  %m32 = trunc i64 %mode to i32
  %fd = call i32 (ptr, i32, ...) @open(ptr %path, i32 %flags, i32 %m32)
  %r = sext i32 %fd to i64
  ret i64 %r
}

define i64 @fs_open_append(ptr %path, i64 %mode) {
  %flags = load i32, ptr @__fs_open_append_flags
  %m32 = trunc i64 %mode to i32
  %fd = call i32 (ptr, i32, ...) @open(ptr %path, i32 %flags, i32 %m32)
  %r = sext i32 %fd to i64
  ret i64 %r
}

define i64 @fs_close(i64 %fd) {
  %fd32 = trunc i64 %fd to i32
  %r = call i32 @close(i32 %fd32)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

define i64 @fs_read(i64 %fd, ptr %buf, i64 %count) {
  %fd32 = trunc i64 %fd to i32
  %n = call i64 @read(i32 %fd32, ptr %buf, i64 %count)
  ret i64 %n
}

define i64 @fs_write(i64 %fd, ptr %buf, i64 %count) {
  %fd32 = trunc i64 %fd to i32
  %n = call i64 @write(i32 %fd32, ptr %buf, i64 %count)
  ret i64 %n
}

define i64 @fs_unlink(ptr %path) {
  %r = call i32 @unlink(ptr %path)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; fs_rmdir(path) -> 0 on success, -1 on error.
; Used by cache_driver lockdir scheme — rmdir(2) succeeds only on empty
; directories, providing a natural pair to mkdir-based locking.
define i64 @fs_rmdir(ptr %path) {
  %r = call i32 @rmdir(ptr %path)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

define i64 @fs_rename(ptr %old, ptr %new) {
  %r = call i32 @rename(ptr %old, ptr %new)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

define i64 @fs_mkdir(ptr %path, i64 %mode) {
  %m = trunc i64 %mode to i32
  %r = call i32 @mkdir(ptr %path, i32 %m)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; fs_access_exists(path) -> 1 if exists, 0 otherwise.
define i64 @fs_access_exists(ptr %path) {
  %r = call i32 @access(ptr %path, i32 0)  ; F_OK = 0
  %ok = icmp eq i32 %r, 0
  br i1 %ok, label %yes, label %no
yes:
  ret i64 1
no:
  ret i64 0
}

; fs_lseek_end(fd) -> file size (offset after seeking to end), -1 on error.
; SEEK_END = 2 on both Linux and macOS.
define i64 @fs_lseek_end(i64 %fd) {
  %fd32 = trunc i64 %fd to i32
  %off = call i64 @lseek(i32 %fd32, i64 0, i32 2)
  ret i64 %off
}

; fs_lseek_set(fd, off) -> off or -1
define i64 @fs_lseek_set(i64 %fd, i64 %off) {
  %fd32 = trunc i64 %fd to i32
  %r = call i64 @lseek(i32 %fd32, i64 %off, i32 0)
  ret i64 %r
}

; fs_realpath(path) -> malloc'd C-string ptr, 0 on error.
; realpath(path, NULL) — POSIX 2008 — allocates a new buffer.
define i64 @fs_realpath(ptr %path) {
  %p = call ptr @realpath(ptr %path, ptr null)
  %i = ptrtoint ptr %p to i64
  ret i64 %i
}

; fs_opendir(path) -> DIR* (i64), 0 on error.
define i64 @fs_opendir(ptr %path) {
  %d = call ptr @opendir(ptr %path)
  %i = ptrtoint ptr %d to i64
  ret i64 %i
}

define i64 @fs_closedir(i64 %dir) {
  %p = inttoptr i64 %dir to ptr
  %r = call i32 @closedir(ptr %p)
  %r64 = sext i32 %r to i64
  ret i64 %r64
}

; fs_buf_alloc(size) -> ptr (i64). Heap allocation for I/O buffers.
define i64 @fs_buf_alloc(i64 %size) {
  %p = call ptr @malloc(i64 %size)
  %i = ptrtoint ptr %p to i64
  ret i64 %i
}

define void @fs_buf_free(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  call void @free(ptr %p)
  ret void
}

; fs_buf_store_byte(addr, value) -> void
define void @fs_buf_store_byte(i64 %addr, i64 %val) {
  %p = inttoptr i64 %addr to ptr
  %v8 = trunc i64 %val to i8
  store i8 %v8, ptr %p
  ret void
}

; fs_cstr_strlen(addr) -> length excluding NUL
define i64 @fs_cstr_strlen(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  %n = call i64 @strlen(ptr %p)
  ret i64 %n
}

; fs_buf_memcpy(dst_addr, src_addr, size) -> void
define void @fs_buf_memcpy(i64 %dst, i64 %src, i64 %size) {
  %d = inttoptr i64 %dst to ptr
  %s = inttoptr i64 %src to ptr
  call ptr @memcpy(ptr %d, ptr %s, i64 %size)
  ret void
}

; fs_make_string(addr, len) -> Vela string
; Wraps a raw byte buffer of known length into a length-prefixed Vela string
; (copies; caller still owns the source buffer).
define ptr @fs_make_string(i64 %addr, i64 %len) {
  %p = inttoptr i64 %addr to ptr
  %s = call ptr @__vela_string_from_ptr_len(ptr %p, i64 %len)
  ret ptr %s
}

; fs_cstr_to_string(addr) -> Vela string (calls strlen, copies).
define ptr @fs_cstr_to_string(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  %s = call ptr @__vela_raw_cstr(ptr %p)
  ret ptr %s
}

; fs_libc_free(addr) -> void. Frees a pointer returned by libc malloc/realpath.
; Distinct from fs_buf_free purely for documentation; both call free(3).
define void @fs_libc_free(i64 %addr) {
  %p = inttoptr i64 %addr to ptr
  call void @free(ptr %p)
  ret void
}

; fs_getpid() -> current process id (i64).
define i64 @fs_getpid() {
  %p = call i32 @getpid()
  %r = sext i32 %p to i64
  ret i64 %r
}
