; fmt_helpers.ll — String helpers for vela fmt / mod
; velac2 doesn't process escape sequences in string literals,
; so "\n" compiles to literal backslash-n. These helpers provide
; real control characters.
; Typed ABI: string-returning functions return ptr; non-typed callers
; receive i64 via LLVM opaque pointer coercion.

@.newline_str = private constant [2 x i8] c"\0A\00"
@.dquote_str = private constant [2 x i8] c"\22\00"
@.lbrace_str = private constant [2 x i8] c"\7B\00"
@.rbrace_str = private constant [2 x i8] c"\7D\00"

define ptr @fmt_newline_str() {
  ret ptr @.newline_str
}

define ptr @fmt_dquote_str() {
  ret ptr @.dquote_str
}

define ptr @fmt_lbrace_str() {
  ret ptr @.lbrace_str
}

define ptr @fmt_rbrace_str() {
  ret ptr @.rbrace_str
}

; CRLF pair (\r\n) and double CRLF for LSP framing
@.crlf_str = private constant [3 x i8] c"\0D\0A\00"
@.crlf2_str = private constant [5 x i8] c"\0D\0A\0D\0A\00"
@.tab_str = private constant [2 x i8] c"\09\00"
@.cr_str = private constant [2 x i8] c"\0D\00"
@.bs_str = private constant [2 x i8] c"\5C\00"
@.fslash_str = private constant [2 x i8] c"\2F\00"

define ptr @fmt_crlf_str() {
  ret ptr @.crlf_str
}

define ptr @fmt_crlf2_str() {
  ret ptr @.crlf2_str
}

define ptr @fmt_tab_str() {
  ret ptr @.tab_str
}

define ptr @fmt_cr_str() {
  ret ptr @.cr_str
}

define ptr @fmt_backslash_str() {
  ret ptr @.bs_str
}

define ptr @fmt_fslash_str() {
  ret ptr @.fslash_str
}

; JSON escape helpers: backspace (\b = 0x08) and formfeed (\f = 0x0C)
@.backspace_str = private constant [2 x i8] c"\08\00"
@.formfeed_str = private constant [2 x i8] c"\0C\00"

define ptr @fmt_backspace_str() {
  ret ptr @.backspace_str
}

define ptr @fmt_formfeed_str() {
  ret ptr @.formfeed_str
}

; Create a file with O_WRONLY|O_CREAT|O_TRUNC and mode 0644.
; Platform-specific flags via weak globals (same pattern as fs_helpers.ll).
; Linux: O_WRONLY|O_CREAT|O_TRUNC = 1|64|512 = 577
; macOS: O_WRONLY|O_CREAT|O_TRUNC = 1|512|1024 = 1537
; The weak default is Linux; macOS override in fs_helpers_darwin.ll.
declare i32 @open(ptr, i32, ...)

@__mod_create_file_flags = weak global i32 577
@__mod_create_file_excl_flags = weak global i32 193

define i64 @mod_create_file(ptr %path) {
  %flags = load i32, ptr @__mod_create_file_flags
  %fd = call i32 (ptr, i32, ...) @open(ptr %path, i32 %flags, i32 420)
  %r = sext i32 %fd to i64
  ret i64 %r
}

; Create a new file atomically with O_WRONLY|O_CREAT|O_EXCL and mode 0644.
; Fails if the file already exists (returns -1), preventing TOCTOU races.
; Linux: O_WRONLY|O_CREAT|O_EXCL = 1|64|128 = 193
; macOS: O_WRONLY|O_CREAT|O_EXCL = 1|512|2048 = 2561
define i64 @mod_create_file_excl(ptr %path) {
  %flags = load i32, ptr @__mod_create_file_excl_flags
  %fd = call i32 (ptr, i32, ...) @open(ptr %path, i32 %flags, i32 420)
  %r = sext i32 %fd to i64
  ret i64 %r
}

; Store a single byte at buf[offset]. Truncates val to i8.
; Needed because Vela's *(ptr + offset) = val stores i64 (8 bytes),
; which corrupts adjacent memory during byte-by-byte copies.
define void @__vela_store_byte(ptr %buf, i64 %offset, i64 %val) {
  %addr = getelementptr i8, ptr %buf, i64 %offset
  %byte = trunc i64 %val to i8
  store i8 %byte, ptr %addr
  ret void
}
