; runtime/panic.ll — Panic handler for Vela programs
; Prints an error message to stderr and aborts the process.
; Called by bounds checks, assertion failures, and explicit panics.

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"
target triple = "arm64-apple-macosx14.0.0"

; --- External declarations (libc) ---
declare i64 @write(i32, ptr, i64)
declare void @abort() noreturn

; --- String constants ---
@.panic_prefix = private unnamed_addr constant [14 x i8] c"vela: panic: \00"
@.panic_newline = private unnamed_addr constant [2 x i8] c"\0A\00"
@.panic_bounds = private unnamed_addr constant [28 x i8] c"index out of bounds: index \00"
@.panic_overflow = private unnamed_addr constant [18 x i8] c"integer overflow\0A\00"
@.panic_unreachable = private unnamed_addr constant [13 x i8] c"unreachable\0A\00"
@.panic_assert = private unnamed_addr constant [18 x i8] c"assertion failed\0A\00"

; --- Panic with message ---
; __vela_panic(msg_ptr: *u8, msg_len: u64) -> noreturn
; Writes "vela: panic: <message>\n" to stderr, then aborts.
define void @__vela_panic(ptr %msg_ptr, i64 %msg_len) noreturn {
entry:
    ; Write prefix "vela: panic: " to stderr (fd=2)
    call i64 @write(i32 2, ptr @.panic_prefix, i64 14)

    ; Write the actual panic message
    call i64 @write(i32 2, ptr %msg_ptr, i64 %msg_len)

    ; Write trailing newline
    call i64 @write(i32 2, ptr @.panic_newline, i64 1)

    ; Abort
    call void @abort()
    unreachable
}

; --- Bounds check panic ---
; __vela_panic_bounds(index: u64, length: u64) -> noreturn
; Called when array/slice index is out of bounds.
define void @__vela_panic_bounds(i64 %index, i64 %length) noreturn {
entry:
    ; For stage1, just print a generic message. Formatting index/length
    ; as decimal would require the string conversion module.
    call i64 @write(i32 2, ptr @.panic_prefix, i64 14)
    call i64 @write(i32 2, ptr @.panic_bounds, i64 27)
    call i64 @write(i32 2, ptr @.panic_newline, i64 1)
    call void @abort()
    unreachable
}

; --- Integer overflow panic ---
; __vela_panic_overflow() -> noreturn
define void @__vela_panic_overflow() noreturn {
entry:
    call i64 @write(i32 2, ptr @.panic_prefix, i64 14)
    call i64 @write(i32 2, ptr @.panic_overflow, i64 17)
    call void @abort()
    unreachable
}

; --- Unreachable panic ---
; __vela_panic_unreachable() -> noreturn
; Called when match/switch reaches an impossible case.
define void @__vela_panic_unreachable() noreturn {
entry:
    call i64 @write(i32 2, ptr @.panic_prefix, i64 14)
    call i64 @write(i32 2, ptr @.panic_unreachable, i64 12)
    call void @abort()
    unreachable
}

; --- Assertion failure ---
; __vela_panic_assert() -> noreturn
define void @__vela_panic_assert() noreturn {
entry:
    call i64 @write(i32 2, ptr @.panic_prefix, i64 14)
    call i64 @write(i32 2, ptr @.panic_assert, i64 17)
    call void @abort()
    unreachable
}
