; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/tier2/structural_gate.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/tier2/structural_gate.vl"
target triple = "arm64-apple-darwin24.6.0"

declare i64 @__json_simd_accel_get()

declare i64 @__json_simd_accel_set(i64)

declare i64 @json_structural_scan(i64)

declare i64 @json_structural_count(i64)

declare i64 @json_structural_get(i64, i64)

declare i64 @json_structural_char_at(i64, i64, i64)

declare i64 @json_structural_scan_simd(i64)

declare i64 @json_structural_count_simd(i64)

declare i64 @json_structural_get_simd(i64, i64)

declare i64 @json_structural_char_at_simd(i64, i64, i64)

define i64 @json_simd_accel_enable() {
entry:
  %call = call i64 @__json_simd_accel_set(i64 1)
  ret i64 0
}

define i64 @json_simd_accel_disable() {
entry:
  %call = call i64 @__json_simd_accel_set(i64 0)
  ret i64 0
}

define i64 @json_simd_accel_enabled() {
entry:
  %call = call i64 @__json_simd_accel_get()
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  ret i64 %eq.i64
}

define i64 @json_structural_scan_gated(i64 %0) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %call = call i64 @__json_simd_accel_get()
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input1 = load i64, ptr %input, align 4
  %call2 = call i64 @json_structural_scan_simd(i64 %input1)
  ret i64 %call2

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input3 = load i64, ptr %input, align 4
  %call4 = call i64 @json_structural_scan(i64 %input3)
  ret i64 %call4
}

define i64 @json_structural_count_gated(i64 %0) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %call = call i64 @__json_simd_accel_get()
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %handle1 = load i64, ptr %handle, align 4
  %call2 = call i64 @json_structural_count_simd(i64 %handle1)
  ret i64 %call2

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %handle3 = load i64, ptr %handle, align 4
  %call4 = call i64 @json_structural_count(i64 %handle3)
  ret i64 %call4
}

define i64 @json_structural_get_gated(i64 %0, i64 %1) {
entry:
  %handle = alloca i64, align 8
  store i64 %0, ptr %handle, align 4
  %idx = alloca i64, align 8
  store i64 %1, ptr %idx, align 4
  %call = call i64 @__json_simd_accel_get()
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %handle1 = load i64, ptr %handle, align 4
  %idx2 = load i64, ptr %idx, align 4
  %call3 = call i64 @json_structural_get_simd(i64 %handle1, i64 %idx2)
  ret i64 %call3

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %handle4 = load i64, ptr %handle, align 4
  %idx5 = load i64, ptr %idx, align 4
  %call6 = call i64 @json_structural_get(i64 %handle4, i64 %idx5)
  ret i64 %call6
}

define i64 @json_structural_char_at_gated(i64 %0, i64 %1, i64 %2) {
entry:
  %input = alloca i64, align 8
  store i64 %0, ptr %input, align 4
  %handle = alloca i64, align 8
  store i64 %1, ptr %handle, align 4
  %idx = alloca i64, align 8
  store i64 %2, ptr %idx, align 4
  %call = call i64 @__json_simd_accel_get()
  %eq = icmp eq i64 %call, 1
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %input1 = load i64, ptr %input, align 4
  %handle2 = load i64, ptr %handle, align 4
  %idx3 = load i64, ptr %idx, align 4
  %call4 = call i64 @json_structural_char_at_simd(i64 %input1, i64 %handle2, i64 %idx3)
  ret i64 %call4

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %input5 = load i64, ptr %input, align 4
  %handle6 = load i64, ptr %handle, align 4
  %idx7 = load i64, ptr %idx, align 4
  %call8 = call i64 @json_structural_char_at(i64 %input5, i64 %handle6, i64 %idx7)
  ret i64 %call8
}
