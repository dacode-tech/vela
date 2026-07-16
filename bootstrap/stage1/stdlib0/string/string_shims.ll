; string/string_shims.ll — bootstrap string helpers (length-prefix model)
; String values are C-string-compatible data pointers.
; Length is at (ptr - 8), i.e., getelementptr i64, ptr %s, i64 -1.

declare i64 @strlen(ptr)
declare i64 @atoll(ptr)
declare i32 @memcmp(ptr, ptr, i64)
declare ptr @malloc(i64)
declare ptr @memcpy(ptr, ptr, i64)

@.__lps_empty = private unnamed_addr constant <{ i64, [1 x i8] }> <{ i64 0, [1 x i8] c"\00" }>

; __vela_string_data_ptr: identity in length-prefix model (string IS data ptr)
define ptr @__vela_string_data_ptr(ptr %vs) {
entry:
    ret ptr %vs
}

define i64 @len(ptr %self) {
entry:
    %is_null = icmp eq ptr %self, null
    br i1 %is_null, label %ret0, label %check_low
check_low:
    %addr = ptrtoint ptr %self to i64
    %is_low = icmp ult i64 %addr, 4096
    br i1 %is_low, label %ret0, label %do_len
do_len:
    %len_ptr = getelementptr i64, ptr %self, i64 -1
    %n = load i64, ptr %len_ptr
    ret i64 %n
ret0:
    ret i64 0
}

define i64 @is_empty(ptr %self) {
entry:
    %n = call i64 @len(ptr %self)
    %z = icmp eq i64 %n, 0
    %r = zext i1 %z to i64
    ret i64 %r
}

define i64 @byte_at(ptr %self, i64 %index) {
entry:
    %is_null = icmp eq ptr %self, null
    br i1 %is_null, label %ret0, label %check_low_ba
check_low_ba:
    %addr_ba = ptrtoint ptr %self to i64
    %is_low_ba = icmp ult i64 %addr_ba, 4096
    br i1 %is_low_ba, label %ret0, label %bounds
bounds:
    %len_ptr = getelementptr i64, ptr %self, i64 -1
    %n = load i64, ptr %len_ptr
    %oob = icmp uge i64 %index, %n
    br i1 %oob, label %ret0, label %read
read:
    ; String value IS the data pointer, read byte directly
    %q = getelementptr i8, ptr %self, i64 %index
    %b = load i8, ptr %q
    %bz = zext i8 %b to i64
    ret i64 %bz
ret0:
    ret i64 0
}

define ptr @slice(ptr %self, i64 %start, i64 %end) {
entry:
    %is_null = icmp eq ptr %self, null
    br i1 %is_null, label %ret_empty, label %check_low_sl
check_low_sl:
    %addr_sl = ptrtoint ptr %self to i64
    %is_low_sl = icmp ult i64 %addr_sl, 4096
    br i1 %is_low_sl, label %ret_empty, label %calc
calc:
    %len_ptr = getelementptr i64, ptr %self, i64 -1
    %n = load i64, ptr %len_ptr
    %s_oob = icmp ugt i64 %start, %n
    %s = select i1 %s_oob, i64 %n, i64 %start
    %e_oob = icmp ugt i64 %end, %n
    %e0 = select i1 %e_oob, i64 %n, i64 %end
    %e_lt_s = icmp ult i64 %e0, %s
    %e = select i1 %e_lt_s, i64 %s, i64 %e0
    %count = sub i64 %e, %s
    ; Allocate length-prefixed string: 8 (len) + count + 1 (null)
    %alloc_size = add i64 %count, 9
    %buf = call ptr @malloc(i64 %alloc_size)
    store i64 %count, ptr %buf
    %data_start = getelementptr i8, ptr %buf, i64 8
    %src = getelementptr i8, ptr %self, i64 %s
    call ptr @memcpy(ptr %data_start, ptr %src, i64 %count)
    %end_ptr = getelementptr i8, ptr %data_start, i64 %count
    store i8 0, ptr %end_ptr
    ret ptr %data_start
ret_empty:
    ret ptr getelementptr (i8, ptr @.__lps_empty, i64 8)
}

define i64 @eq(ptr %a, ptr %b) {
entry:
    ; Guard pointers
    %a_is_null = icmp eq ptr %a, null
    %a_addr = ptrtoint ptr %a to i64
    %a_is_low = icmp ult i64 %a_addr, 4096
    %a_bad = or i1 %a_is_null, %a_is_low
    %a_ptr = select i1 %a_bad, ptr getelementptr (i8, ptr @.__lps_empty, i64 8), ptr %a
    %b_is_null = icmp eq ptr %b, null
    %b_addr = ptrtoint ptr %b to i64
    %b_is_low = icmp ult i64 %b_addr, 4096
    %b_bad = or i1 %b_is_null, %b_is_low
    %b_ptr = select i1 %b_bad, ptr getelementptr (i8, ptr @.__lps_empty, i64 8), ptr %b
    ; Read lengths from (ptr - 8)
    %a_len_ptr = getelementptr i64, ptr %a_ptr, i64 -1
    %an = load i64, ptr %a_len_ptr
    %b_len_ptr = getelementptr i64, ptr %b_ptr, i64 -1
    %bn = load i64, ptr %b_len_ptr
    %same_len = icmp eq i64 %an, %bn
    br i1 %same_len, label %cmp, label %ret_false
cmp:
    ; Data pointers ARE the string values — compare directly
    %m = call i32 @memcmp(ptr %a_ptr, ptr %b_ptr, i64 %an)
    %ok = icmp eq i32 %m, 0
    %r = zext i1 %ok to i64
    ret i64 %r
ret_false:
    ret i64 0
}

; __vela_string_to_i64: parse a Vela string as a decimal integer.
; Uses libc atoll (Vela strings are null-terminated).
define i64 @__vela_string_to_i64(ptr %s) {
    %r = call i64 @atoll(ptr %s)
    ret i64 %r
}

; __vela_json_unquote: strip surrounding double-quotes from a JSON string token.
; If the string starts and ends with '"', returns a new string with quotes removed.
; Otherwise returns the original string unchanged.
define ptr @__vela_json_unquote(ptr %s) {
    %len_ptr = getelementptr i64, ptr %s, i64 -1
    %len = load i64, ptr %len_ptr
    %too_short = icmp slt i64 %len, 2
    br i1 %too_short, label %ret_orig, label %check_first

check_first:
    %first = load i8, ptr %s
    %is_quote = icmp eq i8 %first, 34
    br i1 %is_quote, label %check_last, label %ret_orig

check_last:
    %last_idx = sub i64 %len, 1
    %last_ptr = getelementptr i8, ptr %s, i64 %last_idx
    %last = load i8, ptr %last_ptr
    %is_end_quote = icmp eq i8 %last, 34
    br i1 %is_end_quote, label %unquote, label %ret_orig

unquote:
    %new_len = sub i64 %len, 2
    %src = getelementptr i8, ptr %s, i64 1
    %alloc = add i64 %new_len, 9
    %buf = call ptr @malloc(i64 %alloc)
    store i64 %new_len, ptr %buf
    %data = getelementptr i8, ptr %buf, i64 8
    call ptr @memcpy(ptr %data, ptr %src, i64 %new_len)
    %term = getelementptr i8, ptr %data, i64 %new_len
    store i8 0, ptr %term
    ret ptr %data

ret_orig:
    ret ptr %s
}
