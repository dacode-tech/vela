; runtime/string_ops.ll — String operations for bootstrap stage1
; Length-prefix string layout: <{ i64 len, [N x i8] data\00 }>
; String values point to DATA portion (offset +8 from allocation start).
; They are C-string compatible (null-terminated).
; Length is at (ptr - 8), i.e., getelementptr i64, ptr %s, i64 -1.

declare i64 @strlen(ptr)
declare ptr @malloc(i64)
declare ptr @memcpy(ptr, ptr, i64)
declare i32 @snprintf(ptr, i64, ptr, ...)
declare i32 @strcmp(ptr, ptr)

; --- Format strings ---
@.__fmt_lld = private unnamed_addr constant [5 x i8] c"%lld\00"
@.__fmt_reg = private unnamed_addr constant [8 x i8] c"%%t%lld\00"
@.__fmt_rreg = private unnamed_addr constant [8 x i8] c"%%r%lld\00"

; Length-prefixed string constants
@.__lps_true = private unnamed_addr constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.__lps_false = private unnamed_addr constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.__lps_empty = private unnamed_addr constant <{ i64, [1 x i8] }> <{ i64 0, [1 x i8] c"\00" }>

; --- Helper: create length-prefixed string from C data + known length ---
; Allocates 8 (length prefix) + len + 1 (null), copies data, returns ptr to data.
define internal ptr @__wrap_cstr_len(ptr %data, i64 %len) {
entry:
    %alloc_size = add i64 %len, 9
    %buf = call ptr @malloc(i64 %alloc_size)
    store i64 %len, ptr %buf
    %data_start = getelementptr i8, ptr %buf, i64 8
    call ptr @memcpy(ptr %data_start, ptr %data, i64 %len)
    %end_ptr = getelementptr i8, ptr %data_start, i64 %len
    store i8 0, ptr %end_ptr
    ret ptr %data_start
}

; --- safe_len: read LPS length with sanity check, fallback to strlen ---
; If (ptr - 8) yields a length > 10 MB, assume non-LPS and use strlen.
define internal i64 @__safe_len(ptr %s) {
entry:
    %len_ptr = getelementptr i64, ptr %s, i64 -1
    %raw = load i64, ptr %len_ptr
    %sane = icmp ult i64 %raw, 10485760
    br i1 %sane, label %use_lps, label %use_strlen
use_lps:
    ret i64 %raw
use_strlen:
    %sl = call i64 @strlen(ptr %s)
    ret i64 %sl
}

; --- __vela_string_concat: concatenate two length-prefixed strings ---
; Args are C-string-compatible data pointers. Length at (ptr - 8).
; Falls back to strlen if the length prefix looks invalid (> 10 MB).
define ptr @__vela_string_concat(ptr %a, ptr %b) {
entry:
    %a_null = icmp eq ptr %a, null
    br i1 %a_null, label %a_empty, label %a_read
a_read:
    %a_len_raw = call i64 @__safe_len(ptr %a)
    br label %a_done
a_empty:
    br label %a_done
a_done:
    %a_data = phi ptr [%a, %a_read], [getelementptr (i8, ptr @.__lps_empty, i64 8), %a_empty]
    %len_a = phi i64 [%a_len_raw, %a_read], [0, %a_empty]

    %b_null = icmp eq ptr %b, null
    br i1 %b_null, label %b_empty, label %b_read
b_read:
    %b_len_raw = call i64 @__safe_len(ptr %b)
    br label %b_done
b_empty:
    br label %b_done
b_done:
    %b_data = phi ptr [%b, %b_read], [getelementptr (i8, ptr @.__lps_empty, i64 8), %b_empty]
    %len_b = phi i64 [%b_len_raw, %b_read], [0, %b_empty]

    ; Allocate 8 (length) + total + 1 (null)
    %total = add i64 %len_a, %len_b
    %alloc_size = add i64 %total, 9
    %buf = call ptr @malloc(i64 %alloc_size)
    store i64 %total, ptr %buf
    %dst = getelementptr i8, ptr %buf, i64 8
    call ptr @memcpy(ptr %dst, ptr %a_data, i64 %len_a)
    %dst2 = getelementptr i8, ptr %dst, i64 %len_a
    call ptr @memcpy(ptr %dst2, ptr %b_data, i64 %len_b)
    %end_ptr = getelementptr i8, ptr %dst, i64 %total
    store i8 0, ptr %end_ptr
    ret ptr %dst
}

define ptr @__vela_concat2(ptr %a, ptr %b) {
entry:
    %r = call ptr @__vela_string_concat(ptr %a, ptr %b)
    ret ptr %r
}

; --- __vela_i64_to_string: convert signed i64 to length-prefixed string ---
define ptr @__vela_i64_to_string(i64 %val) {
entry:
    ; snprintf to temp buffer to get length
    %tmpbuf = call ptr @malloc(i64 24)
    %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %tmpbuf, i64 24, ptr @.__fmt_lld, i64 %val)
    %len = sext i32 %n to i64
    ; Create length-prefixed string
    %result = call ptr @__wrap_cstr_len(ptr %tmpbuf, i64 %len)
    ret ptr %result
}

; --- __vela_reg_name: "%%tN" length-prefixed string ---
define ptr @__vela_reg_name(i64 %val) {
entry:
    %tmpbuf = call ptr @malloc(i64 40)
    %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %tmpbuf, i64 40, ptr @.__fmt_reg, i64 %val)
    %len = sext i32 %n to i64
    %result = call ptr @__wrap_cstr_len(ptr %tmpbuf, i64 %len)
    ret ptr %result
}

define ptr @__vela_rreg_name(i64 %val) {
entry:
    %tmpbuf = call ptr @malloc(i64 40)
    %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %tmpbuf, i64 40, ptr @.__fmt_rreg, i64 %val)
    %len = sext i32 %n to i64
    %result = call ptr @__wrap_cstr_len(ptr %tmpbuf, i64 %len)
    ret ptr %result
}

; --- __vela_bool_to_string: "true"/"false" ---
define ptr @__vela_bool_to_string(i1 %val) {
entry:
    br i1 %val, label %is_true, label %is_false
is_true:
    ret ptr getelementptr (i8, ptr @.__lps_true, i64 8)
is_false:
    ret ptr getelementptr (i8, ptr @.__lps_false, i64 8)
}

; --- __vela_string_from_ptr_len: create length-prefixed string from raw data + length ---
define ptr @__vela_string_from_ptr_len(ptr %base, i64 %len) {
entry:
    %base_null = icmp eq ptr %base, null
    br i1 %base_null, label %null_case, label %copy_case
null_case:
    ret ptr getelementptr (i8, ptr @.__lps_empty, i64 8)
copy_case:
    %result = call ptr @__wrap_cstr_len(ptr %base, i64 %len)
    ret ptr %result
}

; --- __vela_raw_cstr: wrap a raw C-string in length-prefixed format ---
; In the length-prefix model, this just calls strlen + __wrap_cstr_len.
; No auto-detection needed — all Vela strings are already C-string compatible.
define ptr @__vela_raw_cstr(ptr %raw) {
entry:
    %raw_null = icmp eq ptr %raw, null
    br i1 %raw_null, label %ret_empty, label %wrap
ret_empty:
    ret ptr getelementptr (i8, ptr @.__lps_empty, i64 8)
wrap:
    %len = call i64 @strlen(ptr %raw)
    %result = call ptr @__wrap_cstr_len(ptr %raw, i64 %len)
    ret ptr %result
}

; --- __vela_string_data_ptr: identity in length-prefix model ---
; Defined in string_shims.ll; declared here for reference.
declare ptr @__vela_string_data_ptr(ptr)

; --- __vela_ident_cstr: extract identifier text from string ---
; String is already a C-string. Scan for ident chars, copy, return length-prefixed.
define ptr @__vela_ident_cstr(ptr %raw) {
entry:
    %raw_null = icmp eq ptr %raw, null
    br i1 %raw_null, label %ret_empty, label %scan_start
ret_empty:
    ret ptr getelementptr (i8, ptr @.__lps_empty, i64 8)
scan_start:
    br label %len_loop
len_loop:
    %i = phi i64 [0, %scan_start], [%i_next, %len_advance]
    %ch_ptr = getelementptr i8, ptr %raw, i64 %i
    %ch = load i8, ptr %ch_ptr
    %ch_i = zext i8 %ch to i32
    %is_us = icmp eq i32 %ch_i, 95
    %is_digit_lo = icmp sge i32 %ch_i, 48
    %is_digit_hi = icmp sle i32 %ch_i, 57
    %is_digit = and i1 %is_digit_lo, %is_digit_hi
    %is_up_lo = icmp sge i32 %ch_i, 65
    %is_up_hi = icmp sle i32 %ch_i, 90
    %is_up = and i1 %is_up_lo, %is_up_hi
    %is_lo_lo = icmp sge i32 %ch_i, 97
    %is_lo_hi = icmp sle i32 %ch_i, 122
    %is_lo = and i1 %is_lo_lo, %is_lo_hi
    %is_alpha = or i1 %is_up, %is_lo
    %is_ident = or i1 %is_us, %is_digit
    %is_ident2 = or i1 %is_ident, %is_alpha
    br i1 %is_ident2, label %len_advance, label %alloc
len_advance:
    %i_next = add i64 %i, 1
    br label %len_loop
alloc:
    %icmp_zero = icmp eq i64 %i, 0
    br i1 %icmp_zero, label %ret_empty, label %do_alloc
do_alloc:
    %result = call ptr @__wrap_cstr_len(ptr %raw, i64 %i)
    ret ptr %result
}

; --- __vela_ident_eq: compare identifier text from two strings ---
define i1 @__vela_ident_eq(ptr %a, ptr %b) {
entry:
    %ac = call ptr @__vela_ident_cstr(ptr %a)
    %bc = call ptr @__vela_ident_cstr(ptr %b)
    %cmp = call i32 @strcmp(ptr %ac, ptr %bc)
    %eq = icmp eq i32 %cmp, 0
    ret i1 %eq
}

; --- str_eq: content-based string equality ---
; Both args are C-string data pointers (length-prefix layout).
define linkonce_odr i64 @str_eq(ptr %a, ptr %b) {
entry:
    %a_null = icmp eq ptr %a, null
    %b_null = icmp eq ptr %b, null
    %both_null = and i1 %a_null, %b_null
    br i1 %both_null, label %ret_true, label %check_one_null
check_one_null:
    %either_null = or i1 %a_null, %b_null
    br i1 %either_null, label %ret_false, label %compare
compare:
    %cmp = call i32 @strcmp(ptr %a, ptr %b)
    %eq = icmp eq i32 %cmp, 0
    br i1 %eq, label %ret_true, label %ret_false
ret_true:
    ret i64 1
ret_false:
    ret i64 0
}
