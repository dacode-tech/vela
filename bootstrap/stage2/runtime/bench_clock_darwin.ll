; bench_clock_darwin.ll — Monotonic nanosecond clock for macOS.
; Uses clock_gettime(CLOCK_MONOTONIC=6) returning {i64 sec, i64 nsec}.

declare i32 @clock_gettime(i32, ptr)

define i64 @__vela_clock_ns() {
entry:
    %ts = alloca [16 x i8], align 8
    %rc = call i32 @clock_gettime(i32 6, ptr %ts)
    %sec = load i64, ptr %ts, align 8
    %nsec_ptr = getelementptr i8, ptr %ts, i64 8
    %nsec = load i64, ptr %nsec_ptr, align 8
    %sec_ns = mul i64 %sec, 1000000000
    %total = add i64 %sec_ns, %nsec
    ret i64 %total
}
