; fmt_helpers.ll — String helpers for vela fmt / mod
; velac2 doesn't process escape sequences in string literals,
; so "\n" compiles to literal backslash-n. These helpers provide
; real control characters.

@.newline_str = private constant [2 x i8] c"\0A\00"
@.dquote_str = private constant [2 x i8] c"\22\00"
@.lbrace_str = private constant [2 x i8] c"\7B\00"
@.rbrace_str = private constant [2 x i8] c"\7D\00"

define i64 @fmt_newline_str() {
  ret i64 ptrtoint (ptr @.newline_str to i64)
}

define i64 @fmt_dquote_str() {
  ret i64 ptrtoint (ptr @.dquote_str to i64)
}

define i64 @fmt_lbrace_str() {
  ret i64 ptrtoint (ptr @.lbrace_str to i64)
}

define i64 @fmt_rbrace_str() {
  ret i64 ptrtoint (ptr @.rbrace_str to i64)
}

; Create a file with O_WRONLY|O_CREAT|O_TRUNC and mode 0644.
; Proper i32 argument passing to open() avoids i64 ABI mode corruption.
declare i32 @open(ptr, i32, ...)

define i64 @mod_create_file(i64 %path) {
  %p = inttoptr i64 %path to ptr
  %fd = call i32 (ptr, i32, ...) @open(ptr %p, i32 1537, i32 420)
  %r = sext i32 %fd to i64
  ret i64 %r
}

; Create a new file atomically with O_WRONLY|O_CREAT|O_EXCL and mode 0644.
; Fails if the file already exists (returns -1), preventing TOCTOU races.
; O_WRONLY=1, O_CREAT=512, O_EXCL=2048 → 1|512|2048 = 2561
define i64 @mod_create_file_excl(i64 %path) {
  %p = inttoptr i64 %path to ptr
  %fd = call i32 (ptr, i32, ...) @open(ptr %p, i32 2561, i32 420)
  %r = sext i32 %fd to i64
  ret i64 %r
}