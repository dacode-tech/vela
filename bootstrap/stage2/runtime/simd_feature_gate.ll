; simd_feature_gate.ll — Global flag for SIMD JSON acceleration.
; Default 0 (off). Set to 1 to enable SIMD structural indexer.

@__json_simd_accel_flag = internal global i64 0

define i64 @__json_simd_accel_get() {
    %val = load i64, ptr @__json_simd_accel_flag
    ret i64 %val
}

define void @__json_simd_accel_set(i64 %val) {
    store i64 %val, ptr @__json_simd_accel_flag
    ret void
}
