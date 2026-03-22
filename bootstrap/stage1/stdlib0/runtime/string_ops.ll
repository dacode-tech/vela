; runtime/string_ops.ll — String operations for bootstrap stage1
; Provides:
;   @__vela_string_concat(ptr, ptr) -> ptr   — concatenate two C strings
;   @__vela_i64_to_string(i64) -> ptr        — convert i64 to decimal C string
;   @__vela_bool_to_string(i1) -> ptr        — convert bool to "true"/"false"
;
; All returned strings are heap-allocated (malloc) and null-terminated.

; target datalayout removed — LLC infers from host target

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

define ptr @__vela_concat2(ptr %a, ptr %b) {
entry:
    %r = call ptr @__vela_string_concat(ptr %a, ptr %b)
    ret ptr %r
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
    ; Accept any user-space pointer in 48-bit canonical range (0x1000..0xFFFFFFFFFFFF).
    ; Covers macOS (~47-bit VA) and Linux ARM64/x86-64 (48-bit VA with ASLR).
    %raw_i64 = ptrtoint ptr %raw to i64
    %raw_gt_min = icmp ugt i64 %raw_i64, 4095
    %raw_lt_max = icmp ult i64 %raw_i64, 281474976710655
    %raw_in_range = and i1 %raw_gt_min, %raw_lt_max
    br i1 %raw_in_range, label %try_direct, label %ret_empty

try_direct:
    ; First try using raw directly as a C string — check if first byte is printable
    %fb_ptr = getelementptr i8, ptr %raw, i64 0
    %fb = load i8, ptr %fb_ptr
    ; If first byte is null, this is a valid empty C string — return empty
    %fb_is_null = icmp eq i8 %fb, 0
    br i1 %fb_is_null, label %ret_empty, label %check_printable

check_printable:
    %fb_i32 = zext i8 %fb to i32
    %fb_printable = icmp sge i32 %fb_i32, 32
    %fb_ascii = icmp sle i32 %fb_i32, 126
    %fb_ok = and i1 %fb_printable, %fb_ascii
    br i1 %fb_ok, label %copy_raw, label %try_deref

copy_raw:
    ; Raw pointer is a valid C string — copy it
    %len_raw = call i64 @strlen(ptr %raw)
    %as_raw = add i64 %len_raw, 1
    %buf_raw = call ptr @malloc(i64 %as_raw)
    call ptr @memcpy(ptr %buf_raw, ptr %raw, i64 %as_raw)
    ret ptr %buf_raw

try_deref:
    ; First byte not printable — maybe it's a boxed string struct
    ; Check alignment first
    %raw_low3 = and i64 %raw_i64, 7
    %raw_aligned = icmp eq i64 %raw_low3, 0
    br i1 %raw_aligned, label %load_words, label %ret_empty

load_words:
    %first_word = load i64, ptr %raw
    %raw_plus_8 = getelementptr i64, ptr %raw, i64 1
    %second_word = load i64, ptr %raw_plus_8

    ; Try first word as pointer
    %fw_gt = icmp ugt i64 %first_word, 4095
    %fw_lt = icmp ult i64 %first_word, 281474976710655
    %fw_ok = and i1 %fw_gt, %fw_lt

    ; Try {len, ptr} layout: first word small non-neg, second word ptr-like
    %sw_gt = icmp ugt i64 %second_word, 4095
    %sw_lt = icmp ult i64 %second_word, 281474976710655
    %sw_ok = and i1 %sw_gt, %sw_lt
    %fw_nonneg = icmp sge i64 %first_word, 0
    %fw_small = icmp slt i64 %first_word, 1048576
    %fw_len_like = and i1 %fw_nonneg, %fw_small
    %len_ptr_layout = and i1 %fw_len_like, %sw_ok

    %src_from_words = select i1 %len_ptr_layout, i64 %second_word, i64 %first_word
    %word_src_valid = or i1 %fw_ok, %len_ptr_layout
    %src_i64 = select i1 %word_src_valid, i64 %src_from_words, i64 %raw_i64
    %src = inttoptr i64 %src_i64 to ptr
    br i1 %word_src_valid, label %copy_src, label %ret_empty

copy_src:
    %len = call i64 @strlen(ptr %src)
    %alloc_size = add i64 %len, 1
    %buf = call ptr @malloc(i64 %alloc_size)
    call ptr @memcpy(ptr %buf, ptr %src, i64 %alloc_size)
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
    ; Strings in the bootstrap compiler are always C strings (null-terminated
    ; byte pointers). No heuristic boxing detection needed — just scan bytes.
    ; Accept any non-null pointer in 48-bit canonical range (macOS + Linux ARM64).
    %raw_i64 = ptrtoint ptr %raw to i64
    %raw_gt_min = icmp ugt i64 %raw_i64, 4095
    %raw_lt_max = icmp ult i64 %raw_i64, 281474976710655
    %raw_in_range = and i1 %raw_gt_min, %raw_lt_max
    br i1 %raw_in_range, label %scan_start, label %ret_empty

scan_start:
    ; Check if first byte is an identifier character; if not, the pointer
    ; might be a boxed string struct {ptr, len} or {len, ptr}.
    %first_byte_ptr = getelementptr i8, ptr %raw, i64 0
    %first_byte = load i8, ptr %first_byte_ptr
    %fb_i32 = zext i8 %first_byte to i32

    ; Is first byte an identifier char? [A-Za-z_]
    %fb_is_us = icmp eq i32 %fb_i32, 95
    %fb_up_lo = icmp sge i32 %fb_i32, 65
    %fb_up_hi = icmp sle i32 %fb_i32, 90
    %fb_is_up = and i1 %fb_up_lo, %fb_up_hi
    %fb_lo_lo = icmp sge i32 %fb_i32, 97
    %fb_lo_hi = icmp sle i32 %fb_i32, 122
    %fb_is_lo = and i1 %fb_lo_lo, %fb_lo_hi
    %fb_is_alpha = or i1 %fb_is_up, %fb_is_lo
    %fb_is_ident = or i1 %fb_is_us, %fb_is_alpha
    br i1 %fb_is_ident, label %len_loop, label %try_deref

try_deref:
    ; First byte not an ident char — might be a boxed string.
    ; Try loading first word as a pointer and check that.
    %raw_low3 = and i64 %raw_i64, 7
    %raw_aligned = icmp eq i64 %raw_low3, 0
    br i1 %raw_aligned, label %try_deref2, label %ret_empty

try_deref2:
    %first_word = load i64, ptr %raw
    %fw_gt = icmp ugt i64 %first_word, 4095
    %fw_lt = icmp ult i64 %first_word, 281474976710655
    %fw_ok = and i1 %fw_gt, %fw_lt
    br i1 %fw_ok, label %use_deref, label %ret_empty

use_deref:
    %deref_ptr = inttoptr i64 %first_word to ptr
    %db_ptr = getelementptr i8, ptr %deref_ptr, i64 0
    %db = load i8, ptr %db_ptr
    %db_i32 = zext i8 %db to i32
    %db_is_us = icmp eq i32 %db_i32, 95
    %db_up_lo = icmp sge i32 %db_i32, 65
    %db_up_hi = icmp sle i32 %db_i32, 90
    %db_is_up = and i1 %db_up_lo, %db_up_hi
    %db_lo_lo = icmp sge i32 %db_i32, 97
    %db_lo_hi = icmp sle i32 %db_i32, 122
    %db_is_lo = and i1 %db_lo_lo, %db_lo_hi
    %db_is_alpha = or i1 %db_is_up, %db_is_lo
    %db_is_ident = or i1 %db_is_us, %db_is_alpha
    ; If deref leads to ident, scan from there; else try second word
    br i1 %db_is_ident, label %len_loop_deref, label %try_second_word

try_second_word:
    ; Maybe layout is {len, ptr} — try second word
    %raw_plus_8 = getelementptr i64, ptr %raw, i64 1
    %second_word = load i64, ptr %raw_plus_8
    %sw_gt = icmp ugt i64 %second_word, 4095
    %sw_lt = icmp ult i64 %second_word, 281474976710655
    %sw_ok = and i1 %sw_gt, %sw_lt
    br i1 %sw_ok, label %use_second, label %ret_empty

use_second:
    %sw_ptr = inttoptr i64 %second_word to ptr
    %sb_ptr = getelementptr i8, ptr %sw_ptr, i64 0
    %sb = load i8, ptr %sb_ptr
    %sb_i32 = zext i8 %sb to i32
    %sb_is_us = icmp eq i32 %sb_i32, 95
    %sb_up_lo = icmp sge i32 %sb_i32, 65
    %sb_up_hi = icmp sle i32 %sb_i32, 90
    %sb_is_up = and i1 %sb_up_lo, %sb_up_hi
    %sb_lo_lo = icmp sge i32 %sb_i32, 97
    %sb_lo_hi = icmp sle i32 %sb_i32, 122
    %sb_is_lo = and i1 %sb_lo_lo, %sb_lo_hi
    %sb_is_alpha = or i1 %sb_is_up, %sb_is_lo
    %sb_is_ident = or i1 %sb_is_us, %sb_is_alpha
    br i1 %sb_is_ident, label %len_loop_sw, label %ret_empty

len_loop_deref:
    ; Scan from dereferenced first word
    %id = phi i64 [0, %use_deref], [%id_next, %len_advance_d]
    %chd_ptr = getelementptr i8, ptr %deref_ptr, i64 %id
    %chd = load i8, ptr %chd_ptr
    %chd_i = zext i8 %chd to i32
    %d_is_us = icmp eq i32 %chd_i, 95
    %d_dig_lo = icmp sge i32 %chd_i, 48
    %d_dig_hi = icmp sle i32 %chd_i, 57
    %d_is_dig = and i1 %d_dig_lo, %d_dig_hi
    %d_up_lo = icmp sge i32 %chd_i, 65
    %d_up_hi = icmp sle i32 %chd_i, 90
    %d_is_up = and i1 %d_up_lo, %d_up_hi
    %d_lo_lo = icmp sge i32 %chd_i, 97
    %d_lo_hi = icmp sle i32 %chd_i, 122
    %d_is_lo = and i1 %d_lo_lo, %d_lo_hi
    %d_is_alpha = or i1 %d_is_up, %d_is_lo
    %d_is_ident = or i1 %d_is_us, %d_is_dig
    %d_is_ident2 = or i1 %d_is_ident, %d_is_alpha
    br i1 %d_is_ident2, label %len_advance_d, label %alloc_d
len_advance_d:
    %id_next = add i64 %id, 1
    br label %len_loop_deref
alloc_d:
    %as_d = add i64 %id, 1
    %buf_d = call ptr @malloc(i64 %as_d)
    call ptr @memcpy(ptr %buf_d, ptr %deref_ptr, i64 %id)
    %end_d = getelementptr i8, ptr %buf_d, i64 %id
    store i8 0, ptr %end_d
    ret ptr %buf_d

len_loop_sw:
    ; Scan from second word pointer
    %is = phi i64 [0, %use_second], [%is_next, %len_advance_s]
    %chs_ptr = getelementptr i8, ptr %sw_ptr, i64 %is
    %chs = load i8, ptr %chs_ptr
    %chs_i = zext i8 %chs to i32
    %s_is_us = icmp eq i32 %chs_i, 95
    %s_dig_lo = icmp sge i32 %chs_i, 48
    %s_dig_hi = icmp sle i32 %chs_i, 57
    %s_is_dig = and i1 %s_dig_lo, %s_dig_hi
    %s_up_lo = icmp sge i32 %chs_i, 65
    %s_up_hi = icmp sle i32 %chs_i, 90
    %s_is_up = and i1 %s_up_lo, %s_up_hi
    %s_lo_lo = icmp sge i32 %chs_i, 97
    %s_lo_hi = icmp sle i32 %chs_i, 122
    %s_is_lo = and i1 %s_lo_lo, %s_lo_hi
    %s_is_alpha = or i1 %s_is_up, %s_is_lo
    %s_is_ident = or i1 %s_is_us, %s_is_dig
    %s_is_ident2 = or i1 %s_is_ident, %s_is_alpha
    br i1 %s_is_ident2, label %len_advance_s, label %alloc_s
len_advance_s:
    %is_next = add i64 %is, 1
    br label %len_loop_sw
alloc_s:
    %as_s = add i64 %is, 1
    %buf_s = call ptr @malloc(i64 %as_s)
    call ptr @memcpy(ptr %buf_s, ptr %sw_ptr, i64 %is)
    %end_s = getelementptr i8, ptr %buf_s, i64 %is
    store i8 0, ptr %end_s
    ret ptr %buf_s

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
    %alloc_size = add i64 %i, 1
    %buf = call ptr @malloc(i64 %alloc_size)
    call ptr @memcpy(ptr %buf, ptr %raw, i64 %i)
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

; --- str_eq: content-based string equality ---
; Compares two Vela strings (ptr to null-terminated C strings) by content.
; Handles null pointers: null == null is true, null == non-null is false.
; Returns i64 1 for equal, 0 for not equal (matches Vela bool convention).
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
