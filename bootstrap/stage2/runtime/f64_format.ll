; runtime/f64_format.ll — f64 to string conversion for Vela runtime.
; Uses libc snprintf with %.17g for correct round-trip representation.
; NaN and ±Inf produce "null" (JSON-safe).

declare ptr @malloc(i64)
declare void @free(ptr)
declare ptr @memcpy(ptr, ptr, i64)
declare i32 @snprintf(ptr, i64, ptr, ...)
declare double @llvm.fabs.f64(double)

@.__fmt_f64 = private unnamed_addr constant [6 x i8] c"%.17g\00"
@.__lps_null = private unnamed_addr constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>

define internal ptr @__vela_f64_wrap_cstr_len(ptr %data, i64 %len) {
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

define ptr @__vela_f64_to_string(double %val) {
entry:
    %is_nan = fcmp uno double %val, %val
    br i1 %is_nan, label %ret_null, label %check_inf

check_inf:
    %abs = call double @llvm.fabs.f64(double %val)
    %is_inf = fcmp oeq double %abs, 0x7FF0000000000000
    br i1 %is_inf, label %ret_null, label %format

ret_null:
    ret ptr getelementptr (i8, ptr @.__lps_null, i64 8)

format:
    %tmpbuf = call ptr @malloc(i64 64)
    %written = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %tmpbuf, i64 64, ptr @.__fmt_f64, double %val)
    %write_failed = icmp slt i32 %written, 0
    br i1 %write_failed, label %ret_null, label %copy

copy:
    %len = sext i32 %written to i64
    %result = call ptr @__vela_f64_wrap_cstr_len(ptr %tmpbuf, i64 %len)
    call void @free(ptr %tmpbuf)
    ret ptr %result
}

; i64-ABI shim: velac2_bootstrap (bridge) compiles f64 parameters as i64
; (everything-is-i64 ABI). This shim bitcasts the i64 to double and delegates
; to the real __vela_f64_to_string(double), returning i64 (ptrtoint ptr → i64)
; so bridge-compiled code (stage2_lib) can call f64_to_string correctly.
define i64 @__vela_f64_to_string_i64(i64 %val) {
entry:
    %d = bitcast i64 %val to double
    %result.ptr = call ptr @__vela_f64_to_string(double %d)
    %result.i64 = ptrtoint ptr %result.ptr to i64
    ret i64 %result.i64
}

; strtod shim: parse a C string to f64, return as i64 bit pattern.
; Used by parse_float_literal to avoid broken f64 arithmetic in the
; bridge's i64 ABI (where f64 mul/div are compiled as i64 mul/sdiv,
; causing overflow/division-by-zero on x86-64).
declare double @strtod(ptr, ptr)
define i64 @__vela_strtod(ptr %s) {
entry:
    %d = call double @strtod(ptr %s, ptr null)
    %i = bitcast double %d to i64
    ret i64 %i
}
