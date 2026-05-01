; fs_helpers_linux_aarch64.ll -- Linux ARM64 struct stat / dirent layout.
;
; aarch64-Linux glibc: nlink_t is u32 (vs u64 on x86_64), so st_mode shifts.
;   struct stat: st_mode @ offset 16 (u32), st_size @ offset 48 (i64).
;   struct dirent: d_name char[256] @ offset 19 (same as x86_64).
;
; st_size at 48 is identical to x86_64 (both have 64-bit size).
; Reference: sysdeps/unix/sysv/linux/aarch64/bits/struct_stat.h
;
; Open flag constants (override fs_helpers.ll weak defaults; identical to
; x86_64 — Linux flag values are arch-independent):
;   O_WRONLY=1, O_CREAT=0x40, O_TRUNC=0x200 -> 0x241 = 577
;   O_WRONLY=1, O_CREAT=0x40, O_APPEND=0x400 -> 0x441 = 1089
@__fs_open_write_flags = global i32 577
@__fs_open_append_flags = global i32 1089

declare i32 @stat(ptr, ptr)
declare i32 @lstat(ptr, ptr)
declare ptr @readdir(ptr)
declare ptr @__errno_location()

; struct stat is 128 bytes on aarch64-Linux LP64; allocate 256 bytes for safety.

define i64 @fs_stat_size(ptr %path) {
  %buf = alloca [256 x i8], align 8
  %r = call i32 @stat(ptr %path, ptr %buf)
  %ok = icmp eq i32 %r, 0
  br i1 %ok, label %read, label %err
read:
  %p = getelementptr [256 x i8], ptr %buf, i32 0, i32 48
  %sz = load i64, ptr %p, align 8
  ret i64 %sz
err:
  ret i64 -1
}

define i64 @fs_stat_mode(ptr %path) {
  %buf = alloca [256 x i8], align 8
  %r = call i32 @stat(ptr %path, ptr %buf)
  %ok = icmp eq i32 %r, 0
  br i1 %ok, label %read, label %err
read:
  %p = getelementptr [256 x i8], ptr %buf, i32 0, i32 16
  %m32 = load i32, ptr %p, align 4
  %m64 = zext i32 %m32 to i64
  ret i64 %m64
err:
  ret i64 -1
}

define i64 @fs_stat_kind(ptr %path) {
  %buf = alloca [256 x i8], align 8
  %r = call i32 @lstat(ptr %path, ptr %buf)
  %ok = icmp eq i32 %r, 0
  br i1 %ok, label %read, label %err
read:
  %p = getelementptr [256 x i8], ptr %buf, i32 0, i32 16
  %m32 = load i32, ptr %p, align 4
  %t = and i32 %m32, 61440
  %is_reg = icmp eq i32 %t, 32768
  br i1 %is_reg, label %is_file, label %check_dir
check_dir:
  %is_dir = icmp eq i32 %t, 16384
  br i1 %is_dir, label %is_d, label %check_lnk
check_lnk:
  %is_lnk = icmp eq i32 %t, 40960
  br i1 %is_lnk, label %is_l, label %is_other
is_file:
  ret i64 0
is_d:
  ret i64 1
is_l:
  ret i64 2
is_other:
  ret i64 3
err:
  ret i64 -1
}

; fs_readdir_name(dir) -> ptr to NUL-terminated name (i64).
;   >0 = entry pointer (valid until next readdir call on same DIR*).
;    0 = EOF (readdir returned NULL with errno == 0).
;   -1 = error (readdir returned NULL with errno != 0).
;
; POSIX requires errno reset before readdir to disambiguate EOF vs error
; on a NULL return.
define i64 @fs_readdir_name(i64 %dir) {
  %p = inttoptr i64 %dir to ptr
  %errp = call ptr @__errno_location()
  store i32 0, ptr %errp, align 4
  %ent = call ptr @readdir(ptr %p)
  %is_null = icmp eq ptr %ent, null
  br i1 %is_null, label %check_err, label %ok
ok:
  ; Linux dirent: d_name at offset 19.
  %name = getelementptr i8, ptr %ent, i64 19
  %i = ptrtoint ptr %name to i64
  ret i64 %i
check_err:
  %e = load i32, ptr %errp, align 4
  %is_err = icmp ne i32 %e, 0
  br i1 %is_err, label %err, label %eof
err:
  ret i64 -1
eof:
  ret i64 0
}

define i64 @fs_errno() {
  %p = call ptr @__errno_location()
  %v = load i32, ptr %p, align 4
  %r = sext i32 %v to i64
  ret i64 %r
}
