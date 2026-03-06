; runtime/string_ops.ll — String operations for bootstrap stage1
; Provides:
;   @__vela_string_concat(ptr, ptr) -> ptr   — concatenate two C strings
;   @__vela_i64_to_string(i64) -> ptr        — convert i64 to decimal C string
;   @__vela_bool_to_string(i1) -> ptr        — convert bool to "true"/"false"
;
; All returned strings are heap-allocated (malloc) and null-terminated.

target datalayout = "e-m:o-i64:64-i128:128-n32:64-S128"

declare i64 @strlen(ptr)
declare ptr @malloc(i64)
declare ptr @memcpy(ptr, ptr, i64)
declare i32 @snprintf(ptr, i64, ptr, ...)
declare i32 @strcmp(ptr, ptr)

; --- Format strings ---
@.__fmt_lld = private unnamed_addr constant [5 x i8] c"%lld\00"
@.__fmt_reg = private unnamed_addr constant [8 x i8] c"%%t%lld\00"
@.__fmt_rreg = private unnamed_addr constant [8 x i8] c"%%r%lld\00"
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

; --- __vela_reg_name: convert i64 counter to LLVM SSA name "%tN" ---
define ptr @__vela_reg_name(i64 %val) {
entry:
    %buf = call ptr @malloc(i64 40)
    %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %buf, i64 40, ptr @.__fmt_reg, i64 %val)
    ret ptr %buf
}

define ptr @__vela_rreg_name(i64 %val) {
entry:
    %buf = call ptr @malloc(i64 40)
    %n = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %buf, i64 40, ptr @.__fmt_rreg, i64 %val)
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

; --- __vela_raw_cstr: normalize raw/boxed string to plain C string ---
; Accepts either a raw C-string pointer or a boxed string-like object.
; Returns a newly allocated null-terminated C string.
define ptr @__vela_raw_cstr(ptr %raw) {
entry:
    %raw_null = icmp eq ptr %raw, null
    br i1 %raw_null, label %ret_empty, label %check_raw

ret_empty:
    ret ptr @.__str_empty

check_raw:
    %raw_i64 = ptrtoint ptr %raw to i64
    %raw_gt_min = icmp sgt i64 %raw_i64, 4294967296
    %raw_lt_max = icmp slt i64 %raw_i64, 8589934592
    %raw_in_range = and i1 %raw_gt_min, %raw_lt_max
    %raw_ptr_like = and i1 %raw_in_range, true
    br i1 %raw_ptr_like, label %choose_src, label %ret_empty

choose_src:
    %raw_base_i64 = and i64 %raw_i64, -8
    %raw_base = inttoptr i64 %raw_base_i64 to ptr
    %first_word = load i64, ptr %raw_base
    %raw_plus_8 = getelementptr i64, ptr %raw_base, i64 1
    %second_word = load i64, ptr %raw_plus_8

    %fw_gt_min = icmp sgt i64 %first_word, 4294967296
    %fw_lt_max = icmp slt i64 %first_word, 8589934592
    %fw_in_range = and i1 %fw_gt_min, %fw_lt_max
    %fw_ptr_like = and i1 %fw_in_range, true

    %sw_gt_min = icmp sgt i64 %second_word, 4294967296
    %sw_lt_max = icmp slt i64 %second_word, 8589934592
    %sw_in_range = and i1 %sw_gt_min, %sw_lt_max
    %sw_ptr_like = and i1 %sw_in_range, true

    %fw_nonneg = icmp sge i64 %first_word, 0
    %fw_small = icmp slt i64 %first_word, 1048576
    %fw_len_like = and i1 %fw_nonneg, %fw_small
    %len_ptr_layout = and i1 %fw_len_like, %sw_ptr_like

    %src_from_words = select i1 %len_ptr_layout, i64 %second_word, i64 %first_word
    %word_src_ok = or i1 %fw_ptr_like, %len_ptr_layout
    %src_from_words_base = and i64 %src_from_words, -8
    %raw_base_i64_2 = and i64 %raw_i64, -8
    %src_i64 = select i1 %word_src_ok, i64 %src_from_words_base, i64 %raw_base_i64_2
    %src = inttoptr i64 %src_i64 to ptr

    %len = call i64 @strlen(ptr %src)
    %alloc_size = add i64 %len, 1
    %buf = call ptr @malloc(i64 %alloc_size)
    %copy_len = add i64 %len, 1
    call ptr @memcpy(ptr %buf, ptr %src, i64 %copy_len)
    ret ptr %buf
}

; --- __vela_ident_cstr: normalize identifier-like text to a C string ---
; Accepts either:
;   1) raw C-string pointer beginning at identifier text, or
;   2) boxed string object whose first word points to text.
; Returns a newly allocated null-terminated identifier slice [A-Za-z0-9_]*.
define ptr @__vela_ident_cstr(ptr %raw) {
entry:
    %raw_null = icmp eq ptr %raw, null
    br i1 %raw_null, label %ret_empty, label %check_raw

ret_empty:
    ret ptr @.__str_empty

check_raw:
    %raw_i64 = ptrtoint ptr %raw to i64
    %raw_gt_min = icmp sgt i64 %raw_i64, 4294967296
    %raw_lt_max = icmp slt i64 %raw_i64, 8589934592
    %raw_in_range = and i1 %raw_gt_min, %raw_lt_max
    %raw_low_bits = and i64 %raw_i64, 7
    %raw_aligned = icmp eq i64 %raw_low_bits, 0
    %raw_ptr_like = and i1 %raw_in_range, %raw_aligned
    br i1 %raw_ptr_like, label %choose_src, label %ret_empty

choose_src:
    %first_word = load i64, ptr %raw
    %raw_plus_8 = getelementptr i64, ptr %raw, i64 1
    %second_word = load i64, ptr %raw_plus_8

    ; Detect pointer-like words in user-space canonical range.
    %fw_gt_min = icmp sgt i64 %first_word, 4294967296
    %fw_lt_max = icmp slt i64 %first_word, 8589934592
    %fw_in_range = and i1 %fw_gt_min, %fw_lt_max
    %fw_low_bits = and i64 %first_word, 7
    %fw_aligned = icmp eq i64 %fw_low_bits, 0
    %fw_ptr_like = and i1 %fw_in_range, %fw_aligned

    %sw_gt_min = icmp sgt i64 %second_word, 4294967296
    %sw_lt_max = icmp slt i64 %second_word, 8589934592
    %sw_in_range = and i1 %sw_gt_min, %sw_lt_max
    %sw_low_bits = and i64 %second_word, 7
    %sw_aligned = icmp eq i64 %sw_low_bits, 0
    %sw_ptr_like = and i1 %sw_in_range, %sw_aligned

    ; Handle possible string struct layout {len, ptr}.
    %fw_nonneg = icmp sge i64 %first_word, 0
    %fw_small = icmp slt i64 %first_word, 4096
    %fw_len_like = and i1 %fw_nonneg, %fw_small
    %len_ptr_layout = and i1 %fw_len_like, %sw_ptr_like
    %src_from_words = select i1 %len_ptr_layout, i64 %second_word, i64 %first_word
    %word_src_ok = or i1 %fw_ptr_like, %len_ptr_layout
    %src_i64 = select i1 %word_src_ok, i64 %src_from_words, i64 %raw_i64
    %src = inttoptr i64 %src_i64 to ptr

    br label %len_loop

len_loop:
    %i = phi i64 [0, %choose_src], [%i_next, %len_advance]
    %ch_ptr = getelementptr i8, ptr %src, i64 %i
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
    %alloc_size = add i64 %i, 1
    %buf = call ptr @malloc(i64 %alloc_size)
    call ptr @memcpy(ptr %buf, ptr %src, i64 %i)
    %end = getelementptr i8, ptr %buf, i64 %i
    store i8 0, ptr %end
    ret ptr %buf
}

; --- __vela_ident_eq: compare identifier-like text from two raw string values ---
define i1 @__vela_ident_eq(ptr %a, ptr %b) {
entry:
    %ac = call ptr @__vela_ident_cstr(ptr %a)
    %bc = call ptr @__vela_ident_cstr(ptr %b)
    %cmp = call i32 @strcmp(ptr %ac, ptr %bc)
    %eq = icmp eq i32 %cmp, 0
    ret i1 %eq
}
