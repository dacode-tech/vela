; fs_helpers_darwin.ll -- macOS struct stat / struct dirent layout.
;
; macOS arm64 (default 64-bit inode):
;   struct stat: st_mode is u16 @ offset 4, st_size is i64 @ offset 96.
;   struct dirent: d_name char[1024] @ offset 21.
;
; Open flag constants (override fs_helpers.ll defaults for macOS):
;   O_WRONLY=1, O_CREAT=0x200, O_TRUNC=0x400 -> 0x601 = 1537
;   O_WRONLY=1, O_CREAT=0x200, O_APPEND=0x8  -> 0x209 = 521
@__fs_open_write_flags = global i32 1537
@__fs_open_append_flags = global i32 521

; Override mod_create_file flags for macOS (from fmt_helpers.ll weak defaults):
;   O_WRONLY|O_CREAT|O_TRUNC = 1|512|1024 = 1537
;   O_WRONLY|O_CREAT|O_EXCL  = 1|512|2048 = 2561
@__mod_create_file_flags = global i32 1537
@__mod_create_file_excl_flags = global i32 2561

declare i32 @stat(ptr, ptr)
declare i32 @lstat(ptr, ptr)
declare ptr @readdir(ptr)
declare ptr @__error()

; Internal: stat(path, buf) — returns 0/-1, buf is caller-provided 256 bytes.
; Helpers below allocate a 256-byte alloca, call stat, then read fields.

; fs_stat_size(path) -> i64 size, or -1 on error.
define i64 @fs_stat_size(ptr %path) {
  %buf = alloca [256 x i8], align 8
  %r = call i32 @stat(ptr %path, ptr %buf)
  %ok = icmp eq i32 %r, 0
  br i1 %ok, label %read, label %err
read:
  %p = getelementptr [256 x i8], ptr %buf, i32 0, i32 96
  %sz = load i64, ptr %p, align 8
  ret i64 %sz
err:
  ret i64 -1
}

; fs_stat_mode(path) -> i64 mode (full st_mode incl. type bits), -1 on error.
define i64 @fs_stat_mode(ptr %path) {
  %buf = alloca [256 x i8], align 8
  %r = call i32 @stat(ptr %path, ptr %buf)
  %ok = icmp eq i32 %r, 0
  br i1 %ok, label %read, label %err
read:
  %p = getelementptr [256 x i8], ptr %buf, i32 0, i32 4
  %m16 = load i16, ptr %p, align 2
  %m64 = zext i16 %m16 to i64
  ret i64 %m64
err:
  ret i64 -1
}

; fs_stat_kind(path) -> 0=file, 1=dir, 2=symlink, 3=other, -1=error.
; Uses lstat so symlinks themselves are reported.
define i64 @fs_stat_kind(ptr %path) {
  %buf = alloca [256 x i8], align 8
  %r = call i32 @lstat(ptr %path, ptr %buf)
  %ok = icmp eq i32 %r, 0
  br i1 %ok, label %read, label %err
read:
  %p = getelementptr [256 x i8], ptr %buf, i32 0, i32 4
  %m16 = load i16, ptr %p, align 2
  %m32 = zext i16 %m16 to i32
  ; S_IFMT = 0o170000 = 0xF000; type = mode & S_IFMT
  %t = and i32 %m32, 61440
  ; S_IFREG = 0x8000, S_IFDIR = 0x4000, S_IFLNK = 0xA000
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
; when readdir returns NULL.
define i64 @fs_readdir_name(i64 %dir) {
  %p = inttoptr i64 %dir to ptr
  %errp = call ptr @__error()
  store i32 0, ptr %errp, align 4
  %ent = call ptr @readdir(ptr %p)
  %is_null = icmp eq ptr %ent, null
  br i1 %is_null, label %check_err, label %ok
ok:
  ; macOS dirent: d_name at offset 21
  %name = getelementptr i8, ptr %ent, i64 21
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

; fs_errno() -> current errno value.
define i64 @fs_errno() {
  %p = call ptr @__error()
  %v = load i32, ptr %p, align 4
  %r = sext i32 %v to i64
  ret i64 %r
}
