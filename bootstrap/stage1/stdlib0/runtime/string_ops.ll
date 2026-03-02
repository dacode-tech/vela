; runtime/string_ops.ll — String operations for bootstrap stage1
; Provides:
;   @__vela_string_concat(ptr, ptr) -> ptr   — concatenate two C strings
;   @__vela_i64_to_string(i64) -> ptr        — convert i64 to decimal C string
;   @__vela_bool_to_string(i1) -> ptr        — convert bool to "true"/"false"
;
; All returned strings are heap-allocated (malloc) and null-terminated.

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"
target triple = "arm64-apple-macosx14.0.0"

declare i64 @strlen(ptr)
declare ptr @malloc(i64)
declare ptr @memcpy(ptr, ptr, i64)
declare i32 @snprintf(ptr, i64, ptr, ...)

; --- Format strings ---
@.__fmt_lld = private unnamed_addr constant [5 x i8] c"%lld\00"
@.__str_true = private unnamed_addr constant [5 x i8] c"true\00"
@.__str_false = private unnamed_addr constant [6 x i8] c"false\00"
@.__str_empty = private unnamed_addr constant [1 x i8] c"\00"
@.__str_null = private unnamed_addr constant [7 x i8] c"(null)\00"

; --- __vela_string_concat: concatenate two null-terminated strings ---
; Returns a new malloc'd null-terminated string.
; Handles null pointers gracefully (treats null as empty string).
define ptr @__vela_string_concat(ptr %a, ptr %b) {
entry:
    ; Handle null pointers
    %a_null = icmp eq ptr %a, null
    %a_safe = select i1 %a_null, ptr @.__str_empty, ptr %a
    %b_null = icmp eq ptr %b, null
    %b_safe = select i1 %b_null, ptr @.__str_empty, ptr %b

    %len_a = call i64 @strlen(ptr %a_safe)
    %len_b = call i64 @strlen(ptr %b_safe)
    %total = add i64 %len_a, %len_b
    %alloc_size = add i64 %total, 1       ; +1 for null terminator
    %buf = call ptr @malloc(i64 %alloc_size)

    ; Copy first string
    call ptr @memcpy(ptr %buf, ptr %a_safe, i64 %len_a)

    ; Copy second string (including null terminator)
    %dst = getelementptr i8, ptr %buf, i64 %len_a
    %copy_len = add i64 %len_b, 1
    call ptr @memcpy(ptr %dst, ptr %b_safe, i64 %copy_len)

    ret ptr %buf
}

; --- __vela_i64_to_string: convert signed 64-bit integer to decimal string ---
define ptr @__vela_i64_to_string(i64 %val) {
entry:
    %buf = call ptr @malloc(i64 24)
    %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %buf, i64 24, ptr @.__fmt_lld, i64 %val)
    ret ptr %buf
}

; --- __vela_bool_to_string: convert i1 to "true" or "false" ---
define ptr @__vela_bool_to_string(i1 %val) {
entry:
    br i1 %val, label %is_true, label %is_false
is_true:
    ret ptr @.__str_true
is_false:
    ret ptr @.__str_false
}

; --- __vela_string_from_ptr_len: create a C string from a base pointer and length ---
; Allocates len+1 bytes, copies len bytes from base, null-terminates.
; Used by string struct literals (e.g., string{ ptr: X, len: Y }) in C-string mode.
; Handles null base pointer gracefully (returns empty string).
define ptr @__vela_string_from_ptr_len(ptr %base, i64 %len) {
entry:
    %base_null = icmp eq ptr %base, null
    br i1 %base_null, label %null_case, label %copy_case
null_case:
    ret ptr @.__str_empty
copy_case:
    %alloc_size = add i64 %len, 1
    %buf = call ptr @malloc(i64 %alloc_size)
    call ptr @memcpy(ptr %buf, ptr %base, i64 %len)
    %end_ptr = getelementptr i8, ptr %buf, i64 %len
    store i8 0, ptr %end_ptr
    ret ptr %buf
}
