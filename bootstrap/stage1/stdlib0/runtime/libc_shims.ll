; runtime/libc_shims.ll — Thin wrappers mapping __libc_* to actual libc functions
; Stage 1 uses __libc_* names to keep source readable and allow future
; per-platform remapping without changing Vela source.

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"
target triple = "arm64-apple-macosx14.0.0"

; --- libc declarations ---
declare i32 @open(ptr, i32, i32)
declare i64 @read(i32, ptr, i64)
declare i64 @write(i32, ptr, i64)
declare i32 @close(i32)
declare i64 @lseek(i32, i64, i32)
declare void @_exit(i32) noreturn   ; POSIX _exit (avoids collision with Vela @exit wrapper)
declare ptr @getcwd(ptr, i64)
declare ptr @getenv(ptr)
declare i64 @strlen(ptr)
declare i32 @pipe(ptr)
declare i32 @fork()
declare i32 @execvp(ptr, ptr)
declare i32 @waitpid(i32, ptr, i32)
declare i32 @dup2(i32, i32)

; --- Shim definitions ---

define i32 @__libc_open(ptr %path, i32 %flags, i32 %mode) {
    %r = call i32 @open(ptr %path, i32 %flags, i32 %mode)
    ret i32 %r
}

define i64 @__libc_read(i32 %fd, ptr %buf, i64 %count) {
    %r = call i64 @read(i32 %fd, ptr %buf, i64 %count)
    ret i64 %r
}

define i64 @__libc_write(i32 %fd, ptr %buf, i64 %len) {
    %r = call i64 @write(i32 %fd, ptr %buf, i64 %len)
    ret i64 %r
}

define i32 @__libc_close(i32 %fd) {
    %r = call i32 @close(i32 %fd)
    ret i32 %r
}

define i64 @__libc_lseek(i32 %fd, i64 %offset, i32 %whence) {
    %r = call i64 @lseek(i32 %fd, i64 %offset, i32 %whence)
    ret i64 %r
}

define void @__libc_exit(i32 %code) noreturn {
    call void @_exit(i32 %code)
    unreachable
}

define ptr @__libc_getcwd(ptr %buf, i64 %size) {
    %r = call ptr @getcwd(ptr %buf, i64 %size)
    ret ptr %r
}

define ptr @__libc_getenv(ptr %name) {
    %r = call ptr @getenv(ptr %name)
    ret ptr %r
}

define i64 @__libc_strlen(ptr %s) {
    %r = call i64 @strlen(ptr %s)
    ret i64 %r
}

define i32 @__libc_pipe(ptr %fds) {
    %r = call i32 @pipe(ptr %fds)
    ret i32 %r
}

define i32 @__libc_fork() {
    %r = call i32 @fork()
    ret i32 %r
}

define i32 @__libc_execvp(ptr %file, ptr %argv) {
    %r = call i32 @execvp(ptr %file, ptr %argv)
    ret i32 %r
}

define i32 @__libc_waitpid(i32 %pid, ptr %status, i32 %options) {
    %r = call i32 @waitpid(i32 %pid, ptr %status, i32 %options)
    ret i32 %r
}

define i32 @__libc_dup2(i32 %oldfd, i32 %newfd) {
    %r = call i32 @dup2(i32 %oldfd, i32 %newfd)
    ret i32 %r
}
