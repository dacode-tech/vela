; runtime/args.ll — argc/argv storage and accessors
; entry.ll calls __vela_store_args before main() to save command-line args.
; os.vl calls __vela_get_argc / __vela_get_argv to retrieve them.
; Returns length-prefixed string pointers (C-string compatible, length at ptr-8).

declare i64 @strlen(ptr)
declare ptr @malloc(i64)
declare ptr @memcpy(ptr, ptr, i64)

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

; Returns a length-prefixed string wrapping argv[index].
; Copies the C-string data into a new allocation with length prefix.
define ptr @__vela_get_arg_cstr(i32 %index) {
    %argv = load ptr, ptr @__vela_argv
    %idx64 = sext i32 %index to i64
    %slot = getelementptr ptr, ptr %argv, i64 %idx64
    %str = load ptr, ptr %slot
    %len = call i64 @strlen(ptr %str)
    ; Allocate 8 (length) + len + 1 (null)
    %alloc_size = add i64 %len, 9
    %buf = call ptr @malloc(i64 %alloc_size)
    store i64 %len, ptr %buf
    %data_start = getelementptr i8, ptr %buf, i64 8
    %copy_len = add i64 %len, 1
    call ptr @memcpy(ptr %data_start, ptr %str, i64 %copy_len)
    ret ptr %data_start
}
