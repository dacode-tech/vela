; string/string_shims.ll — bootstrap string helpers (raw C-string model)
; Params use ptr for string args (typed ABI); non-typed callers pass i64,
; LLVM opaque pointers handle the mismatch transparently.

; target datalayout removed — LLC infers from host target

declare i64 @strlen(ptr)
declare i32 @memcmp(ptr, ptr, i64)
declare ptr @malloc(i64)
declare ptr @memcpy(ptr, ptr, i64)

@.__str_empty = private unnamed_addr constant [1 x i8] c"\00"

define i64 @len(ptr %self) {
entry:
    %is_null = icmp eq ptr %self, null
    br i1 %is_null, label %ret0, label %check_low
check_low:
    ; Guard against small integers misinterpreted as pointers (e.g. enum tags).
    ; Addresses below 4096 are never valid user-space pointers.
    %addr = ptrtoint ptr %self to i64
    %is_low = icmp ult i64 %addr, 4096
    br i1 %is_low, label %ret0, label %do_len
do_len:
    %n = call i64 @strlen(ptr %self)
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
    %n = call i64 @strlen(ptr %self)
    %oob = icmp uge i64 %index, %n
    br i1 %oob, label %ret0, label %read
read:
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
    %n = call i64 @strlen(ptr %self)
    %s_oob = icmp ugt i64 %start, %n
    %s = select i1 %s_oob, i64 %n, i64 %start
    %e_oob = icmp ugt i64 %end, %n
    %e0 = select i1 %e_oob, i64 %n, i64 %end
    %e_lt_s = icmp ult i64 %e0, %s
    %e = select i1 %e_lt_s, i64 %s, i64 %e0
    %count = sub i64 %e, %s
    %buf_sz = add i64 %count, 1
    %buf = call ptr @malloc(i64 %buf_sz)
    %src = getelementptr i8, ptr %self, i64 %s
    call ptr @memcpy(ptr %buf, ptr %src, i64 %count)
    %term = getelementptr i8, ptr %buf, i64 %count
    store i8 0, ptr %term
    ret ptr %buf
ret_empty:
    ret ptr @.__str_empty
}

define i64 @eq(ptr %a, ptr %b) {
entry:
    ; Guard both pointers against low addresses (enum tags misinterpreted as ptrs)
    %a_is_null = icmp eq ptr %a, null
    %a_addr = ptrtoint ptr %a to i64
    %a_is_low = icmp ult i64 %a_addr, 4096
    %a_bad = or i1 %a_is_null, %a_is_low
    %a_ptr = select i1 %a_bad, ptr @.__str_empty, ptr %a
    %b_is_null = icmp eq ptr %b, null
    %b_addr = ptrtoint ptr %b to i64
    %b_is_low = icmp ult i64 %b_addr, 4096
    %b_bad = or i1 %b_is_null, %b_is_low
    %b_ptr = select i1 %b_bad, ptr @.__str_empty, ptr %b
    %an = call i64 @strlen(ptr %a_ptr)
    %bn = call i64 @strlen(ptr %b_ptr)
    %same_len = icmp eq i64 %an, %bn
    br i1 %same_len, label %cmp, label %ret_false
cmp:
    %m = call i32 @memcmp(ptr %a_ptr, ptr %b_ptr, i64 %an)
    %ok = icmp eq i32 %m, 0
    %r = zext i1 %ok to i64
    ret i64 %r
ret_false:
    ret i64 0
}
