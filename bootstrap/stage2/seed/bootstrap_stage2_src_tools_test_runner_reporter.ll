; ModuleID = 'bootstrap/stage2/src/tools/test_runner/reporter.vl'
source_filename = "bootstrap/stage2/src/tools/test_runner/reporter.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"human\00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"json\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"junit\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tap\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".0s\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c".0\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".00\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ms\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"us\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"PASS\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"FAIL\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"SKIP\00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  PASS \00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  FAIL \00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"  SKIP \00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" tests: \00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" passed, \00" }>
@.vstr.28 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" failed, \00" }>
@.vstr.29 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" skipped (\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--- FAIL \00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.33 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"    \00" }>
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.38 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"    expected: \00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.40 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"    actual:   \00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\22\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.52 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"status\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.58 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"duration_us\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"00\00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.63 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.64 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"  <testcase name=\22\00" }>
@.vstr.65 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\22 classname=\22\00" }>
@.vstr.66 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"\22 time=\22\00" }>
@.vstr.67 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"\22>\0A    <failure message=\22test failed\22 />\0A  </testcase>\00" }>
@.vstr.68 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"skipped\00" }>
@.vstr.69 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"  <testcase name=\22\00" }>
@.vstr.70 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\22 classname=\22\00" }>
@.vstr.71 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"\22 time=\22\00" }>
@.vstr.72 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"\22>\0A    <skipped />\0A  </testcase>\00" }>
@.vstr.73 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"  <testcase name=\22\00" }>
@.vstr.74 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\22 classname=\22\00" }>
@.vstr.75 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"\22 time=\22\00" }>
@.vstr.76 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"\22 />\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ok \00" }>
@.vstr.78 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" - \00" }>
@.vstr.79 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"not ok \00" }>
@.vstr.80 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" - \00" }>
@.vstr.81 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.83 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>

declare i64 @println(i64)

define i64 @ReportFormat.ReportHuman() {
entry:
  ret i64 0
}

define i64 @ReportFormat.ReportJson() {
entry:
  ret i64 1
}

define i64 @ReportFormat.ReportJunit() {
entry:
  ret i64 2
}

define i64 @ReportFormat.ReportTap() {
entry:
  ret i64 3
}

define i64 @TestReport.__field_get_format(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %format = load i64, ptr %f.ptr, align 8
  ret i64 %format
}

define i64 @TestReport.__field_set_format(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_total(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %total = load i64, ptr %f.ptr, align 8
  ret i64 %total
}

define i64 @TestReport.__field_set_total(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_passed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %passed = load i64, ptr %f.ptr, align 8
  ret i64 %passed
}

define i64 @TestReport.__field_set_passed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_failed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %failed = load i64, ptr %f.ptr, align 8
  ret i64 %failed
}

define i64 @TestReport.__field_set_failed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_skipped(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %skipped = load i64, ptr %f.ptr, align 8
  ret i64 %skipped
}

define i64 @TestReport.__field_set_skipped(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_duration_us(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %duration_us = load i64, ptr %f.ptr, align 8
  ret i64 %duration_us
}

define i64 @TestReport.__field_set_duration_us(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_verbose(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %verbose = load i64, ptr %f.ptr, align 8
  ret i64 %verbose
}

define i64 @TestReport.__field_set_verbose(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_show_slow(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %show_slow = load i64, ptr %f.ptr, align 8
  ret i64 %show_slow
}

define i64 @TestReport.__field_set_show_slow(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_slow_threshold_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %slow_threshold_ms = load i64, ptr %f.ptr, align 8
  ret i64 %slow_threshold_ms
}

define i64 @TestReport.__field_set_slow_threshold_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_test_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %test_name = load i64, ptr %f.ptr, align 8
  ret i64 %test_name
}

define i64 @FailureDetail.__field_set_test_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_file_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %file_path = load i64, ptr %f.ptr, align 8
  ret i64 %file_path
}

define i64 @FailureDetail.__field_set_file_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @FailureDetail.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @FailureDetail.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_expected(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %expected = load i64, ptr %f.ptr, align 8
  ret i64 %expected
}

define i64 @FailureDetail.__field_set_expected(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_actual(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %actual = load i64, ptr %f.ptr, align 8
  ret i64 %actual
}

define i64 @FailureDetail.__field_set_actual(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_duration_us(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %duration_us = load i64, ptr %f.ptr, align 8
  ret i64 %duration_us
}

define i64 @FailureDetail.__field_set_duration_us(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_test_report(i64 %0) !dbg !2 {
entry:
  %format = alloca i64, align 8
  store i64 %0, ptr %format, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %format1 = load i64, ptr %format, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %format1, ptr %field, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 0, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 0, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field7, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 0, ptr %field8, align 8, !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 1000, ptr %field9, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @new_failure_detail(i64 %0) !dbg !10 {
entry:
  %test_name = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %test_name, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %test_name1 = load i64, ptr %test_name, align 8, !dbg !11, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %test_name1, ptr %field, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 0, ptr %field3, align 8, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !11
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !11
  store i64 0, ptr %field7, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @report_format_name(i64 %0) !dbg !12 {
entry:
  %f = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %f, align 8, !dbg !11
  %f1 = load i64, ptr %f, align 8, !dbg !11, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %f1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !13
  ret i64 %match.val, !dbg !13

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !14

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !14
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !14

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !15

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !15
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !15

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !16

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !16
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !16

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !13
}

define i64 @format_duration_us(i64 %0) !dbg !17 {
entry:
  %us = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %us, align 8, !dbg !13
  %us1 = load i64, ptr %us, align 8, !dbg !13, !tbaa !6
  %ge = icmp sge i64 %us1, 1000000, !dbg !13
  %ge.i64 = zext i1 %ge to i64, !dbg !13
  %cond = trunc i64 %ge.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  %us2 = load i64, ptr %us, align 8, !dbg !23, !tbaa !6
  %div = sdiv i64 %us2, 1000000, !dbg !23
  %secs = alloca i64, align 8, !dbg !23
  store i64 %div, ptr %secs, align 8, !dbg !23
    #dbg_declare(ptr %secs, !19, !DIExpression(), !24)
  %us3 = load i64, ptr %us, align 8, !dbg !25, !tbaa !6
  %mul = mul i64 %div, 1000000, !dbg !25
  %sub = sub i64 %us3, %mul, !dbg !25
  %div4 = sdiv i64 %sub, 1000, !dbg !25
  %frac = alloca i64, align 8, !dbg !25
  store i64 %div4, ptr %frac, align 8, !dbg !25
    #dbg_declare(ptr %frac, !21, !DIExpression(), !26)
  %eq = icmp eq i64 %div4, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond5, label %then6, label %else7, !dbg !25

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %us36 = load i64, ptr %us, align 8, !dbg !27, !tbaa !6
  %ge37 = icmp sge i64 %us36, 1000, !dbg !27
  %ge.i6438 = zext i1 %ge37 to i64, !dbg !27
  %cond39 = trunc i64 %ge.i6438 to i1, !dbg !27
  br i1 %cond39, label %then40, label %else41, !dbg !27

then6:                                            ; preds = %then
  %istr = call i64 @__vela_i64_to_string(i64 %div), !dbg !28
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !28
  ret i64 %concat, !dbg !28

else7:                                            ; preds = %then
  br label %merge8, !dbg !28

merge8:                                           ; preds = %else7
  %ge9 = icmp sge i64 %div4, 100, !dbg !28
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !28
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !28
  br i1 %cond11, label %then12, label %else13, !dbg !28

then12:                                           ; preds = %merge8
  %istr15 = call i64 @__vela_i64_to_string(i64 %div), !dbg !29
  %concat16 = call i64 @__vela_string_concat(i64 %istr15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !29
  %istr17 = call i64 @__vela_i64_to_string(i64 %div4), !dbg !29
  %concat18 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr17), !dbg !29
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !29
  ret i64 %concat19, !dbg !29

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !29

merge14:                                          ; preds = %else13
  %ge20 = icmp sge i64 %div4, 10, !dbg !29
  %ge.i6421 = zext i1 %ge20 to i64, !dbg !29
  %cond22 = trunc i64 %ge.i6421 to i1, !dbg !29
  br i1 %cond22, label %then23, label %else24, !dbg !29

then23:                                           ; preds = %merge14
  %istr26 = call i64 @__vela_i64_to_string(i64 %div), !dbg !30
  %concat27 = call i64 @__vela_string_concat(i64 %istr26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !30
  %istr28 = call i64 @__vela_i64_to_string(i64 %div4), !dbg !30
  %concat29 = call i64 @__vela_string_concat(i64 %concat27, i64 %istr28), !dbg !30
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !30
  ret i64 %concat30, !dbg !30

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !30

merge25:                                          ; preds = %else24
  %istr31 = call i64 @__vela_i64_to_string(i64 %div), !dbg !27
  %concat32 = call i64 @__vela_string_concat(i64 %istr31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !27
  %istr33 = call i64 @__vela_i64_to_string(i64 %div4), !dbg !27
  %concat34 = call i64 @__vela_string_concat(i64 %concat32, i64 %istr33), !dbg !27
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !27
  ret i64 %concat35, !dbg !27

then40:                                           ; preds = %merge
  %us43 = load i64, ptr %us, align 8, !dbg !31, !tbaa !6
  %div44 = sdiv i64 %us43, 1000, !dbg !31
  %ms = alloca i64, align 8, !dbg !31
  store i64 %div44, ptr %ms, align 8, !dbg !31
    #dbg_declare(ptr %ms, !22, !DIExpression(), !32)
  %istr45 = call i64 @__vela_i64_to_string(i64 %div44), !dbg !33
  %concat46 = call i64 @__vela_string_concat(i64 %istr45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !33
  ret i64 %concat46, !dbg !33

else41:                                           ; preds = %merge
  br label %merge42, !dbg !33

merge42:                                          ; preds = %else41
  %us47 = load i64, ptr %us, align 8, !dbg !34, !tbaa !6
  %istr48 = call i64 @__vela_i64_to_string(i64 %us47), !dbg !34
  %concat49 = call i64 @__vela_string_concat(i64 %istr48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !34
  ret i64 %concat49, !dbg !34
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @passed_marker() !dbg !35 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !36
}

define i64 @failed_marker() !dbg !37 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !38
}

define i64 @skipped_marker() !dbg !39 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !40
}

define i64 @format_test_passed(i64 %0, i64 %1) !dbg !41 {
entry:
  %name = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %name, align 8, !dbg !40
  %duration_us = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %duration_us, align 8, !dbg !40
  %duration_us1 = load i64, ptr %duration_us, align 8, !dbg !44, !tbaa !6
  %call = call i64 @format_duration_us(i64 %duration_us1), !dbg !44
  %dur = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %dur, align 8, !dbg !44
    #dbg_declare(ptr %dur, !43, !DIExpression(), !45)
  %name2 = load i64, ptr %name, align 8, !dbg !46, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %name2), !dbg !46
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !46
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %call), !dbg !46
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !46
  ret i64 %concat5, !dbg !46
}

define i64 @format_test_failed(i64 %0, i64 %1) !dbg !47 {
entry:
  %name = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %name, align 8, !dbg !46
  %message = alloca i64, align 8, !dbg !46
  store i64 %1, ptr %message, align 8, !dbg !46
  %name1 = load i64, ptr %name, align 8, !dbg !48, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %name1), !dbg !48
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !48
  %message3 = load i64, ptr %message, align 8, !dbg !48, !tbaa !6
  %concat4 = call i64 @__vela_string_concat(i64 %concat2, i64 %message3), !dbg !48
  ret i64 %concat4, !dbg !48
}

define i64 @format_test_skipped(i64 %0) !dbg !49 {
entry:
  %name = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %name, align 8, !dbg !48
  %name1 = load i64, ptr %name, align 8, !dbg !50, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %name1), !dbg !50
  ret i64 %concat, !dbg !50
}

define i64 @format_summary(i64 %0) !dbg !51 {
entry:
  %report = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %report, align 8, !dbg !50
  %report1 = load i64, ptr %report, align 8, !dbg !54, !tbaa !6
  %s.ptr = inttoptr i64 %report1 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !54
  %duration_us = load i64, ptr %field, align 8, !dbg !54
  %call = call i64 @format_duration_us(i64 %duration_us), !dbg !54
  %dur = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %dur, align 8, !dbg !54
    #dbg_declare(ptr %dur, !53, !DIExpression(), !55)
  %report2 = load i64, ptr %report, align 8, !dbg !56, !tbaa !6
  %s.ptr3 = inttoptr i64 %report2 to ptr, !dbg !56
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !56
  %total = load i64, ptr %field4, align 8, !dbg !56
  %istr = call i64 @__vela_i64_to_string(i64 %total), !dbg !56
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !56
  %report5 = load i64, ptr %report, align 8, !dbg !56, !tbaa !6
  %s.ptr6 = inttoptr i64 %report5 to ptr, !dbg !56
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !56
  %passed = load i64, ptr %field7, align 8, !dbg !56
  %istr8 = call i64 @__vela_i64_to_string(i64 %passed), !dbg !56
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 %istr8), !dbg !56
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !56
  %report11 = load i64, ptr %report, align 8, !dbg !56, !tbaa !6
  %s.ptr12 = inttoptr i64 %report11 to ptr, !dbg !56
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !56
  %failed = load i64, ptr %field13, align 8, !dbg !56
  %istr14 = call i64 @__vela_i64_to_string(i64 %failed), !dbg !56
  %concat15 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr14), !dbg !56
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !56
  %report17 = load i64, ptr %report, align 8, !dbg !56, !tbaa !6
  %s.ptr18 = inttoptr i64 %report17 to ptr, !dbg !56
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !56
  %skipped = load i64, ptr %field19, align 8, !dbg !56
  %istr20 = call i64 @__vela_i64_to_string(i64 %skipped), !dbg !56
  %concat21 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr20), !dbg !56
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !56
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 %call), !dbg !56
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !56
  ret i64 %concat24, !dbg !56
}

define i64 @format_failure_detail(i64 %0) !dbg !57 {
entry:
  %detail = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %detail, align 8, !dbg !56
  %out = alloca i64, align 8, !dbg !60
  %detail1 = load i64, ptr %detail, align 8, !dbg !60, !tbaa !6
  %s.ptr = inttoptr i64 %detail1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !60
  %test_name = load i64, ptr %field, align 8, !dbg !60
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %test_name), !dbg !60
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !60
  store i64 %concat2, ptr %out, align 8, !dbg !60, !tbaa !6
    #dbg_declare(ptr %out, !59, !DIExpression(), !61)
  %out3 = load i64, ptr %out, align 8, !dbg !62, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %out3), !dbg !62
  %concat4 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !62
  %detail5 = load i64, ptr %detail, align 8, !dbg !62, !tbaa !6
  %s.ptr6 = inttoptr i64 %detail5 to ptr, !dbg !62
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !62
  %file_path = load i64, ptr %field7, align 8, !dbg !62
  %concat8 = call i64 @__vela_string_concat(i64 %concat4, i64 %file_path), !dbg !62
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !62
  %detail10 = load i64, ptr %detail, align 8, !dbg !62, !tbaa !6
  %s.ptr11 = inttoptr i64 %detail10 to ptr, !dbg !62
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !62
  %line = load i64, ptr %field12, align 8, !dbg !62
  %istr13 = call i64 @__vela_i64_to_string(i64 %line), !dbg !62
  %concat14 = call i64 @__vela_string_concat(i64 %concat9, i64 %istr13), !dbg !62
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !62
  store i64 %concat15, ptr %out, align 8, !dbg !62, !tbaa !6
  %out16 = load i64, ptr %out, align 8, !dbg !63, !tbaa !6
  %istr17 = call i64 @__vela_i64_to_string(i64 %out16), !dbg !63
  %concat18 = call i64 @__vela_string_concat(i64 %istr17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !63
  %detail19 = load i64, ptr %detail, align 8, !dbg !63, !tbaa !6
  %s.ptr20 = inttoptr i64 %detail19 to ptr, !dbg !63
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !63
  %message = load i64, ptr %field21, align 8, !dbg !63
  %concat22 = call i64 @__vela_string_concat(i64 %concat18, i64 %message), !dbg !63
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !63
  store i64 %concat23, ptr %out, align 8, !dbg !63, !tbaa !6
  %detail24 = load i64, ptr %detail, align 8, !dbg !63, !tbaa !6
  %s.ptr25 = inttoptr i64 %detail24 to ptr, !dbg !63
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 4, !dbg !63
  %expected = load i64, ptr %field26, align 8, !dbg !63
  %call = call i64 @len(i64 %expected), !dbg !63
  %gt = icmp sgt i64 %call, 0, !dbg !63
  %gt.i64 = zext i1 %gt to i64, !dbg !63
  %cond = trunc i64 %gt.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %out27 = load i64, ptr %out, align 8, !dbg !64, !tbaa !6
  %istr28 = call i64 @__vela_i64_to_string(i64 %out27), !dbg !64
  %concat29 = call i64 @__vela_string_concat(i64 %istr28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !64
  %detail30 = load i64, ptr %detail, align 8, !dbg !64, !tbaa !6
  %s.ptr31 = inttoptr i64 %detail30 to ptr, !dbg !64
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !64
  %expected33 = load i64, ptr %field32, align 8, !dbg !64
  %concat34 = call i64 @__vela_string_concat(i64 %concat29, i64 %expected33), !dbg !64
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !64
  store i64 %concat35, ptr %out, align 8, !dbg !64, !tbaa !6
  %out36 = load i64, ptr %out, align 8, !dbg !65, !tbaa !6
  %istr37 = call i64 @__vela_i64_to_string(i64 %out36), !dbg !65
  %concat38 = call i64 @__vela_string_concat(i64 %istr37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !65
  %detail39 = load i64, ptr %detail, align 8, !dbg !65, !tbaa !6
  %s.ptr40 = inttoptr i64 %detail39 to ptr, !dbg !65
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 5, !dbg !65
  %actual = load i64, ptr %field41, align 8, !dbg !65
  %concat42 = call i64 @__vela_string_concat(i64 %concat38, i64 %actual), !dbg !65
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !65
  store i64 %concat43, ptr %out, align 8, !dbg !65, !tbaa !6
  br label %merge, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat43, %then ], [ 0, %else ], !dbg !65
  %out44 = load i64, ptr %out, align 8, !dbg !66, !tbaa !6
  ret i64 %out44, !dbg !66
}

declare i64 @len(i64)

define internal i64 @escape_json_str(i64 %0) !dbg !67 {
entry:
  %s = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %s, align 8, !dbg !66
  %out = alloca i64, align 8, !dbg !73
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !73, !tbaa !6
    #dbg_declare(ptr %out, !69, !DIExpression(), !74)
  %i = alloca i64, align 8, !dbg !75
  store i64 0, ptr %i, align 8, !dbg !75, !tbaa !6
    #dbg_declare(ptr %i, !70, !DIExpression(), !76)
  br label %while.cond, !dbg !77

while.cond:                                       ; preds = %merge29, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !77, !tbaa !6
  %s2 = load i64, ptr %s, align 8, !dbg !77, !tbaa !6
  %call = call i64 @len(i64 %s2), !dbg !77
  %lt = icmp slt i64 %i1, %call, !dbg !77
  %lt.i64 = zext i1 %lt to i64, !dbg !77
  %cond = trunc i64 %lt.i64 to i1, !dbg !77
  br i1 %cond, label %while.body, label %while.end, !dbg !77

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !78, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %add = add i64 %i5, 1, !dbg !78
  %call6 = call i64 @slice(i64 %s3, i64 %i4, i64 %add), !dbg !78
  %ch = alloca i64, align 8, !dbg !78
  store i64 %call6, ptr %ch, align 8, !dbg !78
    #dbg_declare(ptr %ch, !71, !DIExpression(), !79)
  %escaped = alloca i64, align 8, !dbg !80
  store i64 0, ptr %escaped, align 8, !dbg !80, !tbaa !6
    #dbg_declare(ptr %escaped, !72, !DIExpression(), !81)
  %streq = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !80
  %cond7 = trunc i64 %streq to i1, !dbg !80
  br i1 %cond7, label %then, label %else, !dbg !80

while.end:                                        ; preds = %while.cond
  %out35 = load i64, ptr %out, align 8, !dbg !82, !tbaa !6
  ret i64 %out35, !dbg !82

then:                                             ; preds = %while.body
  %out8 = load i64, ptr %out, align 8, !dbg !83, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %out8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !83
  store i64 %concat, ptr %out, align 8, !dbg !83, !tbaa !6
  store i64 1, ptr %escaped, align 8, !dbg !84, !tbaa !6
  br label %merge, !dbg !84

else:                                             ; preds = %while.body
  br label %merge, !dbg !84

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !84
  %streq9 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !84
  %cond10 = trunc i64 %streq9 to i1, !dbg !84
  br i1 %cond10, label %then11, label %else12, !dbg !84

then11:                                           ; preds = %merge
  %out14 = load i64, ptr %out, align 8, !dbg !85, !tbaa !6
  %concat15 = call i64 @__vela_string_concat(i64 %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !85
  store i64 %concat15, ptr %out, align 8, !dbg !85, !tbaa !6
  store i64 1, ptr %escaped, align 8, !dbg !86, !tbaa !6
  br label %merge13, !dbg !86

else12:                                           ; preds = %merge
  br label %merge13, !dbg !86

merge13:                                          ; preds = %else12, %then11
  %ifval16 = phi i64 [ 1, %then11 ], [ 0, %else12 ], !dbg !86
  %streq17 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !86
  %cond18 = trunc i64 %streq17 to i1, !dbg !86
  br i1 %cond18, label %then19, label %else20, !dbg !86

then19:                                           ; preds = %merge13
  %out22 = load i64, ptr %out, align 8, !dbg !87, !tbaa !6
  %concat23 = call i64 @__vela_string_concat(i64 %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !87
  store i64 %concat23, ptr %out, align 8, !dbg !87, !tbaa !6
  store i64 1, ptr %escaped, align 8, !dbg !88, !tbaa !6
  br label %merge21, !dbg !88

else20:                                           ; preds = %merge13
  br label %merge21, !dbg !88

merge21:                                          ; preds = %else20, %then19
  %ifval24 = phi i64 [ 1, %then19 ], [ 0, %else20 ], !dbg !88
  %escaped25 = load i64, ptr %escaped, align 8, !dbg !88, !tbaa !6
  %not.cmp = icmp eq i64 %escaped25, 0, !dbg !88
  %not = zext i1 %not.cmp to i64, !dbg !88
  %cond26 = trunc i64 %not to i1, !dbg !88
  br i1 %cond26, label %then27, label %else28, !dbg !88

then27:                                           ; preds = %merge21
  %out30 = load i64, ptr %out, align 8, !dbg !89, !tbaa !6
  %concat31 = call i64 @__vela_string_concat(i64 %out30, i64 %call6), !dbg !89
  store i64 %concat31, ptr %out, align 8, !dbg !89, !tbaa !6
  br label %merge29, !dbg !89

else28:                                           ; preds = %merge21
  br label %merge29, !dbg !89

merge29:                                          ; preds = %else28, %then27
  %ifval32 = phi i64 [ %concat31, %then27 ], [ 0, %else28 ], !dbg !89
  %i33 = load i64, ptr %i, align 8, !dbg !90, !tbaa !6
  %add34 = add i64 %i33, 1, !dbg !90
  store i64 %add34, ptr %i, align 8, !dbg !90, !tbaa !6
  br label %while.cond, !dbg !90
}

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @format_json_test(i64 %0, i64 %1, i64 %2) !dbg !91 {
entry:
  %name = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %name, align 8, !dbg !82
  %status = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %status, align 8, !dbg !82
  %duration_us = alloca i64, align 8, !dbg !82
  store i64 %2, ptr %duration_us, align 8, !dbg !82
  %lb = alloca i64, align 8, !dbg !98
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !98
    #dbg_declare(ptr %lb, !93, !DIExpression(), !99)
  %rb = alloca i64, align 8, !dbg !100
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !100
    #dbg_declare(ptr %rb, !94, !DIExpression(), !101)
  %q = alloca i64, align 8, !dbg !102
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !102
    #dbg_declare(ptr %q, !95, !DIExpression(), !103)
  %name1 = load i64, ptr %name, align 8, !dbg !104, !tbaa !6
  %call = call i64 @escape_json_str(i64 %name1), !dbg !104
  %esc_name = alloca i64, align 8, !dbg !104
  store i64 %call, ptr %esc_name, align 8, !dbg !104
    #dbg_declare(ptr %esc_name, !96, !DIExpression(), !105)
  %status2 = load i64, ptr %status, align 8, !dbg !106, !tbaa !6
  %call3 = call i64 @escape_json_str(i64 %status2), !dbg !106
  %esc_status = alloca i64, align 8, !dbg !106
  store i64 %call3, ptr %esc_status, align 8, !dbg !106
    #dbg_declare(ptr %esc_status, !97, !DIExpression(), !107)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !108
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !108
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 %call), !dbg !108
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !108
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !108
  %concat13 = call i64 @__vela_string_concat(i64 %concat12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !108
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 %call3), !dbg !108
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !108
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !108
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !108
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !108
  %duration_us23 = load i64, ptr %duration_us, align 8, !dbg !108, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %duration_us23), !dbg !108
  %concat24 = call i64 @__vela_string_concat(i64 %concat22, i64 %istr), !dbg !108
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !108
  ret i64 %concat25, !dbg !108
}

define i64 @format_junit_test(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !109 {
entry:
  %name = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %name, align 8, !dbg !108
  %classname = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %classname, align 8, !dbg !108
  %duration_us = alloca i64, align 8, !dbg !108
  store i64 %2, ptr %duration_us, align 8, !dbg !108
  %status = alloca i64, align 8, !dbg !108
  store i64 %3, ptr %status, align 8, !dbg !108
  %duration_us1 = load i64, ptr %duration_us, align 8, !dbg !115, !tbaa !6
  %div = sdiv i64 %duration_us1, 1000000, !dbg !115
  %secs = alloca i64, align 8, !dbg !115
  store i64 %div, ptr %secs, align 8, !dbg !115
    #dbg_declare(ptr %secs, !111, !DIExpression(), !116)
  %duration_us2 = load i64, ptr %duration_us, align 8, !dbg !117, !tbaa !6
  %mul = mul i64 %div, 1000000, !dbg !117
  %sub = sub i64 %duration_us2, %mul, !dbg !117
  %div3 = sdiv i64 %sub, 1000, !dbg !117
  %frac = alloca i64, align 8, !dbg !117
  store i64 %div3, ptr %frac, align 8, !dbg !117
    #dbg_declare(ptr %frac, !112, !DIExpression(), !118)
  %frac_str = alloca i64, align 8, !dbg !119
  %istr = call i64 @__vela_i64_to_string(i64 %div3), !dbg !119
  store i64 %istr, ptr %frac_str, align 8, !dbg !119, !tbaa !6
    #dbg_declare(ptr %frac_str, !113, !DIExpression(), !120)
  %lt = icmp slt i64 %div3, 100, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %cond = trunc i64 %lt.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  %istr4 = call i64 @__vela_i64_to_string(i64 %div3), !dbg !121
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %istr4), !dbg !121
  store i64 %concat, ptr %frac_str, align 8, !dbg !121, !tbaa !6
  br label %merge, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !121
  %lt5 = icmp slt i64 %div3, 10, !dbg !121
  %lt.i646 = zext i1 %lt5 to i64, !dbg !121
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !121
  br i1 %cond7, label %then8, label %else9, !dbg !121

then8:                                            ; preds = %merge
  %istr11 = call i64 @__vela_i64_to_string(i64 %div3), !dbg !122
  %concat12 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %istr11), !dbg !122
  store i64 %concat12, ptr %frac_str, align 8, !dbg !122, !tbaa !6
  br label %merge10, !dbg !122

else9:                                            ; preds = %merge
  br label %merge10, !dbg !122

merge10:                                          ; preds = %else9, %then8
  %ifval13 = phi i64 [ %concat12, %then8 ], [ 0, %else9 ], !dbg !122
  %time_str = alloca i64, align 8, !dbg !123
  %istr14 = call i64 @__vela_i64_to_string(i64 %div), !dbg !123
  %concat15 = call i64 @__vela_string_concat(i64 %istr14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !123
  %frac_str16 = load i64, ptr %frac_str, align 8, !dbg !123, !tbaa !6
  %istr17 = call i64 @__vela_i64_to_string(i64 %frac_str16), !dbg !123
  %concat18 = call i64 @__vela_string_concat(i64 %concat15, i64 %istr17), !dbg !123
  store i64 %concat18, ptr %time_str, align 8, !dbg !123, !tbaa !6
    #dbg_declare(ptr %time_str, !114, !DIExpression(), !124)
  %status19 = load i64, ptr %status, align 8, !dbg !123, !tbaa !6
  %streq = call i64 @str_eq(i64 %status19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !123
  %cond20 = trunc i64 %streq to i1, !dbg !123
  br i1 %cond20, label %then21, label %else22, !dbg !123

then21:                                           ; preds = %merge10
  %name24 = load i64, ptr %name, align 8, !dbg !125, !tbaa !6
  %concat25 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 %name24), !dbg !125
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !125
  %classname27 = load i64, ptr %classname, align 8, !dbg !125, !tbaa !6
  %concat28 = call i64 @__vela_string_concat(i64 %concat26, i64 %classname27), !dbg !125
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !125
  %time_str30 = load i64, ptr %time_str, align 8, !dbg !125, !tbaa !6
  %istr31 = call i64 @__vela_i64_to_string(i64 %time_str30), !dbg !125
  %concat32 = call i64 @__vela_string_concat(i64 %concat29, i64 %istr31), !dbg !125
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !125
  ret i64 %concat33, !dbg !125

else22:                                           ; preds = %merge10
  br label %merge23, !dbg !125

merge23:                                          ; preds = %else22
  %status34 = load i64, ptr %status, align 8, !dbg !125, !tbaa !6
  %streq35 = call i64 @str_eq(i64 %status34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !125
  %cond36 = trunc i64 %streq35 to i1, !dbg !125
  br i1 %cond36, label %then37, label %else38, !dbg !125

then37:                                           ; preds = %merge23
  %name40 = load i64, ptr %name, align 8, !dbg !126, !tbaa !6
  %concat41 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 %name40), !dbg !126
  %concat42 = call i64 @__vela_string_concat(i64 %concat41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !126
  %classname43 = load i64, ptr %classname, align 8, !dbg !126, !tbaa !6
  %concat44 = call i64 @__vela_string_concat(i64 %concat42, i64 %classname43), !dbg !126
  %concat45 = call i64 @__vela_string_concat(i64 %concat44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !126
  %time_str46 = load i64, ptr %time_str, align 8, !dbg !126, !tbaa !6
  %istr47 = call i64 @__vela_i64_to_string(i64 %time_str46), !dbg !126
  %concat48 = call i64 @__vela_string_concat(i64 %concat45, i64 %istr47), !dbg !126
  %concat49 = call i64 @__vela_string_concat(i64 %concat48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !126
  ret i64 %concat49, !dbg !126

else38:                                           ; preds = %merge23
  br label %merge39, !dbg !126

merge39:                                          ; preds = %else38
  %name50 = load i64, ptr %name, align 8, !dbg !127, !tbaa !6
  %concat51 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 %name50), !dbg !127
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !127
  %classname53 = load i64, ptr %classname, align 8, !dbg !127, !tbaa !6
  %concat54 = call i64 @__vela_string_concat(i64 %concat52, i64 %classname53), !dbg !127
  %concat55 = call i64 @__vela_string_concat(i64 %concat54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !127
  %time_str56 = load i64, ptr %time_str, align 8, !dbg !127, !tbaa !6
  %istr57 = call i64 @__vela_i64_to_string(i64 %time_str56), !dbg !127
  %concat58 = call i64 @__vela_string_concat(i64 %concat55, i64 %istr57), !dbg !127
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !127
  ret i64 %concat59, !dbg !127
}

define i64 @format_tap_line(i64 %0, i64 %1, i64 %2) !dbg !128 {
entry:
  %index = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %index, align 8, !dbg !127
  %name = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %name, align 8, !dbg !127
  %passed = alloca i64, align 8, !dbg !127
  store i64 %2, ptr %passed, align 8, !dbg !127
  %passed1 = load i64, ptr %passed, align 8, !dbg !127, !tbaa !6
  %cond = trunc i64 %passed1 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  %index2 = load i64, ptr %index, align 8, !dbg !129, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %index2), !dbg !129
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 %istr), !dbg !129
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !129
  %name4 = load i64, ptr %name, align 8, !dbg !129, !tbaa !6
  %concat5 = call i64 @__vela_string_concat(i64 %concat3, i64 %name4), !dbg !129
  ret i64 %concat5, !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %index6 = load i64, ptr %index, align 8, !dbg !130, !tbaa !6
  %istr7 = call i64 @__vela_i64_to_string(i64 %index6), !dbg !130
  %concat8 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 %istr7), !dbg !130
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !130
  %name10 = load i64, ptr %name, align 8, !dbg !130, !tbaa !6
  %concat11 = call i64 @__vela_string_concat(i64 %concat9, i64 %name10), !dbg !130
  ret i64 %concat11, !dbg !130
}

define i64 @is_slow_test(i64 %0, i64 %1) !dbg !131 {
entry:
  %duration_us = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %duration_us, align 8, !dbg !130
  %threshold_ms = alloca i64, align 8, !dbg !130
  store i64 %1, ptr %threshold_ms, align 8, !dbg !130
  %threshold_ms1 = load i64, ptr %threshold_ms, align 8, !dbg !134, !tbaa !6
  %mul = mul i64 %threshold_ms1, 1000, !dbg !134
  %threshold_us = alloca i64, align 8, !dbg !134
  store i64 %mul, ptr %threshold_us, align 8, !dbg !134
    #dbg_declare(ptr %threshold_us, !133, !DIExpression(), !135)
  %duration_us2 = load i64, ptr %duration_us, align 8, !dbg !136, !tbaa !6
  %ge = icmp sge i64 %duration_us2, %mul, !dbg !136
  %ge.i64 = zext i1 %ge to i64, !dbg !136
  ret i64 %ge.i64, !dbg !136
}

define i64 @format_progress(i64 %0, i64 %1) !dbg !137 {
entry:
  %done = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %done, align 8, !dbg !136
  %total = alloca i64, align 8, !dbg !136
  store i64 %1, ptr %total, align 8, !dbg !136
  %done1 = load i64, ptr %done, align 8, !dbg !138, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %done1), !dbg !138
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 %istr), !dbg !138
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !138
  %total3 = load i64, ptr %total, align 8, !dbg !138, !tbaa !6
  %istr4 = call i64 @__vela_i64_to_string(i64 %total3), !dbg !138
  %concat5 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr4), !dbg !138
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !138
  ret i64 %concat6, !dbg !138
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/test_runner/reporter.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_test_report", linkageName: "new_test_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 43, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "new_failure_detail", linkageName: "new_failure_detail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 57, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "report_format_name", linkageName: "report_format_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 75, column: 37, scope: !12)
!14 = !DILocation(line: 72, column: 39, scope: !12)
!15 = !DILocation(line: 73, column: 38, scope: !12)
!16 = !DILocation(line: 74, column: 39, scope: !12)
!17 = distinct !DISubprogram(name: "format_duration_us", linkageName: "format_duration_us", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19, !21, !22}
!19 = !DILocalVariable(name: "secs", scope: !17, file: !1, line: 83, type: !20)
!20 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!21 = !DILocalVariable(name: "frac", scope: !17, file: !1, line: 84, type: !20)
!22 = !DILocalVariable(name: "ms", scope: !17, file: !1, line: 97, type: !20)
!23 = !DILocation(line: 83, column: 9, scope: !17)
!24 = !DILocation(line: 83, scope: !17)
!25 = !DILocation(line: 84, column: 9, scope: !17)
!26 = !DILocation(line: 84, scope: !17)
!27 = !DILocation(line: 94, column: 9, scope: !17)
!28 = !DILocation(line: 86, column: 13, scope: !17)
!29 = !DILocation(line: 89, column: 13, scope: !17)
!30 = !DILocation(line: 92, column: 13, scope: !17)
!31 = !DILocation(line: 97, column: 9, scope: !17)
!32 = !DILocation(line: 97, scope: !17)
!33 = !DILocation(line: 98, column: 9, scope: !17)
!34 = !DILocation(line: 100, column: 5, scope: !17)
!35 = distinct !DISubprogram(name: "passed_marker", linkageName: "passed_marker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 106, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "failed_marker", linkageName: "failed_marker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 110, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "skipped_marker", linkageName: "skipped_marker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 114, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "format_test_passed", linkageName: "format_test_passed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "dur", scope: !41, file: !1, line: 120, type: !20)
!44 = !DILocation(line: 120, column: 5, scope: !41)
!45 = !DILocation(line: 120, scope: !41)
!46 = !DILocation(line: 121, column: 5, scope: !41)
!47 = distinct !DISubprogram(name: "format_test_failed", linkageName: "format_test_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 125, column: 5, scope: !47)
!49 = distinct !DISubprogram(name: "format_test_skipped", linkageName: "format_test_skipped", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 129, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "format_summary", linkageName: "format_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53}
!53 = !DILocalVariable(name: "dur", scope: !51, file: !1, line: 133, type: !20)
!54 = !DILocation(line: 133, column: 5, scope: !51)
!55 = !DILocation(line: 133, scope: !51)
!56 = !DILocation(line: 134, column: 5, scope: !51)
!57 = distinct !DISubprogram(name: "format_failure_detail", linkageName: "format_failure_detail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !58)
!58 = !{!59}
!59 = !DILocalVariable(name: "out", scope: !57, file: !1, line: 138, type: !20)
!60 = !DILocation(line: 138, column: 5, scope: !57)
!61 = !DILocation(line: 138, scope: !57)
!62 = !DILocation(line: 139, column: 9, scope: !57)
!63 = !DILocation(line: 140, column: 9, scope: !57)
!64 = !DILocation(line: 142, column: 13, scope: !57)
!65 = !DILocation(line: 143, column: 13, scope: !57)
!66 = !DILocation(line: 145, column: 5, scope: !57)
!67 = distinct !DISubprogram(name: "escape_json_str", linkageName: "escape_json_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69, !70, !71, !72}
!69 = !DILocalVariable(name: "out", scope: !67, file: !1, line: 151, type: !20)
!70 = !DILocalVariable(name: "i", scope: !67, file: !1, line: 152, type: !20)
!71 = !DILocalVariable(name: "ch", scope: !67, file: !1, line: 154, type: !20)
!72 = !DILocalVariable(name: "escaped", scope: !67, file: !1, line: 155, type: !20)
!73 = !DILocation(line: 151, column: 5, scope: !67)
!74 = !DILocation(line: 151, scope: !67)
!75 = !DILocation(line: 152, column: 5, scope: !67)
!76 = !DILocation(line: 152, scope: !67)
!77 = !DILocation(line: 153, column: 5, scope: !67)
!78 = !DILocation(line: 154, column: 9, scope: !67)
!79 = !DILocation(line: 154, scope: !67)
!80 = !DILocation(line: 155, column: 9, scope: !67)
!81 = !DILocation(line: 155, scope: !67)
!82 = !DILocation(line: 173, column: 5, scope: !67)
!83 = !DILocation(line: 157, column: 17, scope: !67)
!84 = !DILocation(line: 158, column: 21, scope: !67)
!85 = !DILocation(line: 161, column: 17, scope: !67)
!86 = !DILocation(line: 162, column: 21, scope: !67)
!87 = !DILocation(line: 165, column: 17, scope: !67)
!88 = !DILocation(line: 166, column: 21, scope: !67)
!89 = !DILocation(line: 169, column: 17, scope: !67)
!90 = !DILocation(line: 171, column: 11, scope: !67)
!91 = distinct !DISubprogram(name: "format_json_test", linkageName: "format_json_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96, !97}
!93 = !DILocalVariable(name: "lb", scope: !91, file: !1, line: 177, type: !20)
!94 = !DILocalVariable(name: "rb", scope: !91, file: !1, line: 178, type: !20)
!95 = !DILocalVariable(name: "q", scope: !91, file: !1, line: 179, type: !20)
!96 = !DILocalVariable(name: "esc_name", scope: !91, file: !1, line: 182, type: !20)
!97 = !DILocalVariable(name: "esc_status", scope: !91, file: !1, line: 183, type: !20)
!98 = !DILocation(line: 177, column: 5, scope: !91)
!99 = !DILocation(line: 177, scope: !91)
!100 = !DILocation(line: 178, column: 5, scope: !91)
!101 = !DILocation(line: 178, scope: !91)
!102 = !DILocation(line: 179, column: 5, scope: !91)
!103 = !DILocation(line: 179, scope: !91)
!104 = !DILocation(line: 182, column: 5, scope: !91)
!105 = !DILocation(line: 182, scope: !91)
!106 = !DILocation(line: 183, column: 5, scope: !91)
!107 = !DILocation(line: 183, scope: !91)
!108 = !DILocation(line: 184, column: 5, scope: !91)
!109 = distinct !DISubprogram(name: "format_junit_test", linkageName: "format_junit_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111, !112, !113, !114}
!111 = !DILocalVariable(name: "secs", scope: !109, file: !1, line: 190, type: !20)
!112 = !DILocalVariable(name: "frac", scope: !109, file: !1, line: 191, type: !20)
!113 = !DILocalVariable(name: "frac_str", scope: !109, file: !1, line: 192, type: !20)
!114 = !DILocalVariable(name: "time_str", scope: !109, file: !1, line: 199, type: !20)
!115 = !DILocation(line: 190, column: 5, scope: !109)
!116 = !DILocation(line: 190, scope: !109)
!117 = !DILocation(line: 191, column: 5, scope: !109)
!118 = !DILocation(line: 191, scope: !109)
!119 = !DILocation(line: 192, column: 5, scope: !109)
!120 = !DILocation(line: 192, scope: !109)
!121 = !DILocation(line: 194, column: 18, scope: !109)
!122 = !DILocation(line: 197, column: 18, scope: !109)
!123 = !DILocation(line: 199, column: 5, scope: !109)
!124 = !DILocation(line: 199, scope: !109)
!125 = !DILocation(line: 201, column: 9, scope: !109)
!126 = !DILocation(line: 204, column: 9, scope: !109)
!127 = !DILocation(line: 206, column: 5, scope: !109)
!128 = distinct !DISubprogram(name: "format_tap_line", linkageName: "format_tap_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 213, column: 9, scope: !128)
!130 = !DILocation(line: 215, column: 5, scope: !128)
!131 = distinct !DISubprogram(name: "is_slow_test", linkageName: "is_slow_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133}
!133 = !DILocalVariable(name: "threshold_us", scope: !131, file: !1, line: 221, type: !20)
!134 = !DILocation(line: 221, column: 5, scope: !131)
!135 = !DILocation(line: 221, scope: !131)
!136 = !DILocation(line: 222, column: 5, scope: !131)
!137 = distinct !DISubprogram(name: "format_progress", linkageName: "format_progress", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 228, column: 5, scope: !137)
