; runtime/args.ll — argc/argv storage and accessors
; entry.ll calls __vela_store_args before main() to save command-line args.
; os.vl calls __vela_get_argc / __vela_get_argv to retrieve them.

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"
target triple = "arm64-apple-macosx14.0.0"

@__vela_argc = internal global i32 0
@__vela_argv = internal global ptr null

; Called by entry.ll to store argc/argv at startup
define void @__vela_store_args(i32 %argc, ptr %argv) {
    store i32 %argc, ptr @__vela_argc
    store ptr %argv, ptr @__vela_argv
    ret void
}

; Returns the stored argc
define i32 @__vela_get_argc() {
    %r = load i32, ptr @__vela_argc
    ret i32 %r
}

; Returns the stored argv (ptr to array of C strings)
define ptr @__vela_get_argv() {
    %r = load ptr, ptr @__vela_argv
    ret ptr %r
}

; Returns a pointer to the null-terminated C string at argv[index].
; Used by os.args() because velac0 cannot compile pointer-to-pointer indexing.
define ptr @__vela_get_arg_cstr(i32 %index) {
    %argv = load ptr, ptr @__vela_argv
    %idx64 = sext i32 %index to i64
    %slot = getelementptr ptr, ptr %argv, i64 %idx64
    %str = load ptr, ptr %slot
    ret ptr %str
}
