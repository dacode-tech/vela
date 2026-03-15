; string/string_shims.ll — bootstrap string helpers (raw C-string model)

; target datalayout removed — LLC infers from host target

declare i64 @strlen(ptr)
declare i32 @memcmp(ptr, ptr, i64)
declare ptr @malloc(i64)
declare ptr @memcpy(ptr, ptr, i64)

@.__str_empty = private unnamed_addr constant [1 x i8] c"\00"

define i64 @len(i64 %self) {
entry:
    %is_null = icmp eq i64 %self, 0
    br i1 %is_null, label %ret0, label %do_len
do_len:
    %p = inttoptr i64 %self to ptr
    %n = call i64 @strlen(ptr %p)
    ret i64 %n
ret0:
    ret i64 0
}

define i64 @is_empty(i64 %self) {
entry:
    %n = call i64 @len(i64 %self)
    %z = icmp eq i64 %n, 0
    %r = zext i1 %z to i64
    ret i64 %r
}

define i64 @byte_at(i64 %self, i64 %index) {
entry:
    %is_null = icmp eq i64 %self, 0
    br i1 %is_null, label %ret0, label %bounds
bounds:
    %p = inttoptr i64 %self to ptr
    %n = call i64 @strlen(ptr %p)
    %oob = icmp uge i64 %index, %n
    br i1 %oob, label %ret0, label %read
read:
    %q = getelementptr i8, ptr %p, i64 %index
    %b = load i8, ptr %q
    %bz = zext i8 %b to i64
    ret i64 %bz
ret0:
    ret i64 0
}

define i64 @slice(i64 %self, i64 %start, i64 %end) {
entry:
    %is_null = icmp eq i64 %self, 0
    br i1 %is_null, label %ret_empty, label %calc
calc:
    %p = inttoptr i64 %self to ptr
    %n = call i64 @strlen(ptr %p)
    %s_oob = icmp ugt i64 %start, %n
    %s = select i1 %s_oob, i64 %n, i64 %start
    %e_oob = icmp ugt i64 %end, %n
    %e0 = select i1 %e_oob, i64 %n, i64 %end
    %e_lt_s = icmp ult i64 %e0, %s
    %e = select i1 %e_lt_s, i64 %s, i64 %e0
    %count = sub i64 %e, %s
    %buf_sz = add i64 %count, 1
    %buf = call ptr @malloc(i64 %buf_sz)
    %src = getelementptr i8, ptr %p, i64 %s
    call ptr @memcpy(ptr %buf, ptr %src, i64 %count)
    %term = getelementptr i8, ptr %buf, i64 %count
    store i8 0, ptr %term
    %out = ptrtoint ptr %buf to i64
    ret i64 %out
ret_empty:
    %ep = ptrtoint ptr @.__str_empty to i64
    ret i64 %ep
}

define i64 @eq(i64 %a, i64 %b) {
entry:
    %a_is_null = icmp eq i64 %a, 0
    %a_raw = inttoptr i64 %a to ptr
    %a_ptr = select i1 %a_is_null, ptr @.__str_empty, ptr %a_raw
    %b_is_null = icmp eq i64 %b, 0
    %b_raw = inttoptr i64 %b to ptr
    %b_ptr = select i1 %b_is_null, ptr @.__str_empty, ptr %b_raw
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
