; io/io.ll — Bootstrap I/O functions (hand-written LLVM IR)
; These accept C-string pointers (null-terminated) rather than Vela
; string structs, because velac0 emits string literals as C strings
; and cannot construct {ptr, len} structs.
;
; Replaces the velac0-compiled io.vl for stage1 bootstrap only.

; target datalayout removed — LLC infers from host target

; --- libc declarations ---
declare i64 @strlen(ptr)
declare i64 @write(i32, ptr, i64)

; --- Newline constant ---
@.io_newline = private unnamed_addr constant [1 x i8] c"\0A"

; print(s: ptr) — write C string to stdout, no newline
define void @print(ptr %s) {
entry:
    %is_null = icmp eq ptr %s, null
    br i1 %is_null, label %done, label %write_str

write_str:
    %len = call i64 @strlen(ptr %s)
    call i64 @write(i32 1, ptr %s, i64 %len)
    br label %done

done:
    ret void
}

; print_raw_i64(value: i64) — interpret integer as C-string pointer and print
define void @print_raw_i64(i64 %value) {
entry:
    %s = inttoptr i64 %value to ptr
    call void @print(ptr %s)
    ret void
}

; println(s: ptr) — write C string to stdout, then newline
define void @println(ptr %s) {
entry:
    %is_null = icmp eq ptr %s, null
    br i1 %is_null, label %just_nl, label %write_str

write_str:
    %len = call i64 @strlen(ptr %s)
    call i64 @write(i32 1, ptr %s, i64 %len)
    br label %just_nl

just_nl:
    call i64 @write(i32 1, ptr @.io_newline, i64 1)
    ret void
}

; eprint(s: ptr) — write C string to stderr, no newline
define void @eprint(ptr %s) {
entry:
    %is_null = icmp eq ptr %s, null
    br i1 %is_null, label %done, label %write_str

write_str:
    %len = call i64 @strlen(ptr %s)
    call i64 @write(i32 2, ptr %s, i64 %len)
    br label %done

done:
    ret void
}

; eprintln(s: ptr) — write C string to stderr, then newline
define void @eprintln(ptr %s) {
entry:
    %is_null = icmp eq ptr %s, null
    br i1 %is_null, label %just_nl, label %write_str

write_str:
    %len = call i64 @strlen(ptr %s)
    call i64 @write(i32 2, ptr %s, i64 %len)
    br label %just_nl

just_nl:
    call i64 @write(i32 2, ptr @.io_newline, i64 1)
    ret void
}

; print_i64(value: i64) — print integer as decimal to stdout
; Uses stack buffer for digit conversion.
define void @print_i64(i64 %value) {
entry:
    ; 20 bytes is enough for any i64 decimal + sign
    %buf = alloca [21 x i8]
    %is_neg = icmp slt i64 %value, 0
    br i1 %is_neg, label %negative, label %positive

negative:
    %abs = sub i64 0, %value
    br label %convert

positive:
    %pos = phi i64 [ %value, %entry ]
    br label %convert

convert:
    %val = phi i64 [ %abs, %negative ], [ %pos, %positive ]
    %neg = phi i1 [ true, %negative ], [ false, %positive ]
    ; Write digits in reverse starting from end of buffer
    %end_ptr = getelementptr [21 x i8], ptr %buf, i64 0, i64 20
    store i8 0, ptr %end_ptr ; null terminator
    br label %digit_loop

digit_loop:
    %v = phi i64 [ %val, %convert ], [ %next_v, %digit_loop ]
    %p = phi ptr [ %end_ptr, %convert ], [ %prev_p, %digit_loop ]
    %digit = urem i64 %v, 10
    %ch = add i64 %digit, 48 ; '0'
    %byte = trunc i64 %ch to i8
    %prev_p = getelementptr i8, ptr %p, i64 -1
    store i8 %byte, ptr %prev_p
    %next_v = udiv i64 %v, 10
    %done = icmp eq i64 %next_v, 0
    br i1 %done, label %maybe_sign, label %digit_loop

maybe_sign:
    br i1 %neg, label %add_sign, label %print_it

add_sign:
    %sign_p = getelementptr i8, ptr %prev_p, i64 -1
    store i8 45, ptr %sign_p ; '-'
    br label %print_it

print_it:
    %start = phi ptr [ %sign_p, %add_sign ], [ %prev_p, %maybe_sign ]
    %slen = call i64 @strlen(ptr %start)
    call i64 @write(i32 1, ptr %start, i64 %slen)
    ret void
}

; print_u64(value: u64) — print unsigned integer as decimal to stdout
define void @print_u64(i64 %value) {
entry:
    %buf = alloca [21 x i8]
    %end_ptr = getelementptr [21 x i8], ptr %buf, i64 0, i64 20
    store i8 0, ptr %end_ptr
    br label %digit_loop

digit_loop:
    %v = phi i64 [ %value, %entry ], [ %next_v, %digit_loop ]
    %p = phi ptr [ %end_ptr, %entry ], [ %prev_p, %digit_loop ]
    %digit = urem i64 %v, 10
    %ch = add i64 %digit, 48
    %byte = trunc i64 %ch to i8
    %prev_p = getelementptr i8, ptr %p, i64 -1
    store i8 %byte, ptr %prev_p
    %next_v = udiv i64 %v, 10
    %done = icmp eq i64 %next_v, 0
    br i1 %done, label %print_it, label %digit_loop

print_it:
    %slen = call i64 @strlen(ptr %prev_p)
    call i64 @write(i32 1, ptr %prev_p, i64 %slen)
    ret void
}
