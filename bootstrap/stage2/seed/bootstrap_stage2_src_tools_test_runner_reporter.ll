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

declare void @println(ptr)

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

define i64 @TestReport.__field_get_format(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %format = load i64, ptr %f.ptr, align 8
  ret i64 %format
}

define i64 @TestReport.__field_set_format(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_total(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %total = load i64, ptr %f.ptr, align 8
  ret i64 %total
}

define i64 @TestReport.__field_set_total(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_passed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %passed = load i64, ptr %f.ptr, align 8
  ret i64 %passed
}

define i64 @TestReport.__field_set_passed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_failed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %failed = load i64, ptr %f.ptr, align 8
  ret i64 %failed
}

define i64 @TestReport.__field_set_failed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_skipped(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %skipped = load i64, ptr %f.ptr, align 8
  ret i64 %skipped
}

define i64 @TestReport.__field_set_skipped(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_duration_us(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %duration_us = load i64, ptr %f.ptr, align 8
  ret i64 %duration_us
}

define i64 @TestReport.__field_set_duration_us(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_verbose(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %verbose = load i64, ptr %f.ptr, align 8
  ret i64 %verbose
}

define i64 @TestReport.__field_set_verbose(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_show_slow(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %show_slow = load i64, ptr %f.ptr, align 8
  ret i64 %show_slow
}

define i64 @TestReport.__field_set_show_slow(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestReport.__field_get_slow_threshold_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %slow_threshold_ms = load i64, ptr %f.ptr, align 8
  ret i64 %slow_threshold_ms
}

define i64 @TestReport.__field_set_slow_threshold_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_test_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %test_name = load i64, ptr %f.ptr, align 8
  ret i64 %test_name
}

define i64 @FailureDetail.__field_set_test_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_file_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %file_path = load i64, ptr %f.ptr, align 8
  ret i64 %file_path
}

define i64 @FailureDetail.__field_set_file_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @FailureDetail.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @FailureDetail.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_expected(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %expected = load i64, ptr %f.ptr, align 8
  ret i64 %expected
}

define i64 @FailureDetail.__field_set_expected(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_actual(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %actual = load i64, ptr %f.ptr, align 8
  ret i64 %actual
}

define i64 @FailureDetail.__field_set_actual(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FailureDetail.__field_get_duration_us(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %duration_us = load i64, ptr %f.ptr, align 8
  ret i64 %duration_us
}

define i64 @FailureDetail.__field_set_duration_us(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_test_report(i64 %0) !dbg !2 {
entry:
  %format = alloca i64, align 8
  store i64 %0, ptr %format, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %format1 = load i64, ptr %format, align 8, !dbg !5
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
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @new_failure_detail(ptr %0) !dbg !6 {
entry:
  %test_name = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %test_name, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %test_name1 = load ptr, ptr %test_name, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %test_name1 to i64, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %v.i64, ptr %field, align 8, !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 0, ptr %field3, align 8, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !7
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !7
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !7
  store i64 0, ptr %field7, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @report_format_name(i64 %0) !dbg !8 {
entry:
  %f = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %f, align 8, !dbg !7
  %f1 = load i64, ptr %f, align 8, !dbg !7
  %match.res = alloca i64, align 8, !dbg !7
  store i64 0, ptr %match.res, align 8, !dbg !7
  %tag = and i64 %f1, 255, !dbg !7
  %match.cmp = icmp eq i64 %tag, 0, !dbg !7
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !7

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !10

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !10
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !10

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !11

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !11
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !11

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !12
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !12

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !9
}

define ptr @format_duration_us(i64 %0) !dbg !13 {
entry:
  %us = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %us, align 8, !dbg !9
  %us1 = load i64, ptr %us, align 8, !dbg !9
  %ge = icmp sge i64 %us1, 1000000, !dbg !9
  %ge.i64 = zext i1 %ge to i64, !dbg !9
  %cond = trunc i64 %ge.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  %us2 = load i64, ptr %us, align 8, !dbg !19
  %div = sdiv i64 %us2, 1000000, !dbg !19
  %secs = alloca i64, align 8, !dbg !19
  store i64 %div, ptr %secs, align 8, !dbg !19
    #dbg_declare(ptr %secs, !15, !DIExpression(), !20)
  %us3 = load i64, ptr %us, align 8, !dbg !21
  %mul = mul i64 %div, 1000000, !dbg !21
  %sub = sub i64 %us3, %mul, !dbg !21
  %div4 = sdiv i64 %sub, 1000, !dbg !21
  %frac = alloca i64, align 8, !dbg !21
  store i64 %div4, ptr %frac, align 8, !dbg !21
    #dbg_declare(ptr %frac, !17, !DIExpression(), !22)
  %eq = icmp eq i64 %div4, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond5, label %then6, label %else7, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %us54 = load i64, ptr %us, align 8, !dbg !23
  %ge55 = icmp sge i64 %us54, 1000, !dbg !23
  %ge.i6456 = zext i1 %ge55 to i64, !dbg !23
  %cond57 = trunc i64 %ge.i6456 to i1, !dbg !23
  br i1 %cond57, label %then58, label %else59, !dbg !23

then6:                                            ; preds = %then
  %istr = call ptr @__vela_i64_to_string(i64 %div), !dbg !24
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !24
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !24
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !24
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24

else7:                                            ; preds = %then
  br label %merge8, !dbg !24

merge8:                                           ; preds = %else7
  %ge9 = icmp sge i64 %div4, 100, !dbg !24
  %ge.i6410 = zext i1 %ge9 to i64, !dbg !24
  %cond11 = trunc i64 %ge.i6410 to i1, !dbg !24
  br i1 %cond11, label %then12, label %else13, !dbg !24

then12:                                           ; preds = %merge8
  %istr15 = call ptr @__vela_i64_to_string(i64 %div), !dbg !25
  %istr.i6416 = ptrtoint ptr %istr15 to i64, !dbg !25
  %concat17 = call ptr @__vela_string_concat(i64 %istr.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !25
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !25
  %istr19 = call ptr @__vela_i64_to_string(i64 %div4), !dbg !25
  %istr.i6420 = ptrtoint ptr %istr19 to i64, !dbg !25
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 %istr.i6420), !dbg !25
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !25
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !25
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !25
  %ret.ptr25 = inttoptr i64 %concat.i6424 to ptr, !dbg !25
  ret ptr %ret.ptr25, !dbg !25

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !25

merge14:                                          ; preds = %else13
  %ge26 = icmp sge i64 %div4, 10, !dbg !25
  %ge.i6427 = zext i1 %ge26 to i64, !dbg !25
  %cond28 = trunc i64 %ge.i6427 to i1, !dbg !25
  br i1 %cond28, label %then29, label %else30, !dbg !25

then29:                                           ; preds = %merge14
  %istr32 = call ptr @__vela_i64_to_string(i64 %div), !dbg !26
  %istr.i6433 = ptrtoint ptr %istr32 to i64, !dbg !26
  %concat34 = call ptr @__vela_string_concat(i64 %istr.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !26
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !26
  %istr36 = call ptr @__vela_i64_to_string(i64 %div4), !dbg !26
  %istr.i6437 = ptrtoint ptr %istr36 to i64, !dbg !26
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i6437), !dbg !26
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !26
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !26
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !26
  %ret.ptr42 = inttoptr i64 %concat.i6441 to ptr, !dbg !26
  ret ptr %ret.ptr42, !dbg !26

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !26

merge31:                                          ; preds = %else30
  %istr43 = call ptr @__vela_i64_to_string(i64 %div), !dbg !23
  %istr.i6444 = ptrtoint ptr %istr43 to i64, !dbg !23
  %concat45 = call ptr @__vela_string_concat(i64 %istr.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !23
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !23
  %istr47 = call ptr @__vela_i64_to_string(i64 %div4), !dbg !23
  %istr.i6448 = ptrtoint ptr %istr47 to i64, !dbg !23
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6446, i64 %istr.i6448), !dbg !23
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !23
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !23
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !23
  %ret.ptr53 = inttoptr i64 %concat.i6452 to ptr, !dbg !23
  ret ptr %ret.ptr53, !dbg !23

then58:                                           ; preds = %merge
  %us61 = load i64, ptr %us, align 8, !dbg !27
  %div62 = sdiv i64 %us61, 1000, !dbg !27
  %ms = alloca i64, align 8, !dbg !27
  store i64 %div62, ptr %ms, align 8, !dbg !27
    #dbg_declare(ptr %ms, !18, !DIExpression(), !28)
  %istr63 = call ptr @__vela_i64_to_string(i64 %div62), !dbg !29
  %istr.i6464 = ptrtoint ptr %istr63 to i64, !dbg !29
  %concat65 = call ptr @__vela_string_concat(i64 %istr.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !29
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !29
  %ret.ptr67 = inttoptr i64 %concat.i6466 to ptr, !dbg !29
  ret ptr %ret.ptr67, !dbg !29

else59:                                           ; preds = %merge
  br label %merge60, !dbg !29

merge60:                                          ; preds = %else59
  %us68 = load i64, ptr %us, align 8, !dbg !30
  %istr69 = call ptr @__vela_i64_to_string(i64 %us68), !dbg !30
  %istr.i6470 = ptrtoint ptr %istr69 to i64, !dbg !30
  %concat71 = call ptr @__vela_string_concat(i64 %istr.i6470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !30
  %concat.i6472 = ptrtoint ptr %concat71 to i64, !dbg !30
  %ret.ptr73 = inttoptr i64 %concat.i6472 to ptr, !dbg !30
  ret ptr %ret.ptr73, !dbg !30
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @passed_marker() !dbg !31 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !32
}

define ptr @failed_marker() !dbg !33 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !34
}

define ptr @skipped_marker() !dbg !35 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !36
}

define ptr @format_test_passed(ptr %0, i64 %1) !dbg !37 {
entry:
  %name = alloca ptr, align 8, !dbg !36
  store ptr %0, ptr %name, align 8, !dbg !36
  %duration_us = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %duration_us, align 8, !dbg !36
  %duration_us1 = load i64, ptr %duration_us, align 8, !dbg !40
  %call = call ptr @format_duration_us(i64 %duration_us1), !dbg !40
  %r.i64 = ptrtoint ptr %call to i64, !dbg !40
  %dur = alloca i64, align 8, !dbg !40
  store i64 %r.i64, ptr %dur, align 8, !dbg !40
    #dbg_declare(ptr %dur, !39, !DIExpression(), !41)
  %name2 = load ptr, ptr %name, align 8, !dbg !42
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %name2), !dbg !42
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !42
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !42
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !42
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %r.i64), !dbg !42
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !42
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !42
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !42
  %ret.ptr = inttoptr i64 %concat.i648 to ptr, !dbg !42
  ret ptr %ret.ptr, !dbg !42
}

define ptr @format_test_failed(ptr %0, ptr %1) !dbg !43 {
entry:
  %name = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %name, align 8, !dbg !42
  %message = alloca ptr, align 8, !dbg !42
  store ptr %1, ptr %message, align 8, !dbg !42
  %name1 = load ptr, ptr %name, align 8, !dbg !44
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %name1), !dbg !44
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !44
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !44
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !44
  %message4 = load ptr, ptr %message, align 8, !dbg !44
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i643, ptr %message4), !dbg !44
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !44
  %ret.ptr = inttoptr i64 %concat.i646 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44
}

define ptr @format_test_skipped(ptr %0) !dbg !45 {
entry:
  %name = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %name, align 8, !dbg !44
  %name1 = load ptr, ptr %name, align 8, !dbg !46
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %name1), !dbg !46
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !46
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46
}

define ptr @format_summary(ptr %0) !dbg !47 {
entry:
  %report = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %report, align 8, !dbg !46
  %report1 = load ptr, ptr %report, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %report1 to i64, !dbg !50
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !50
  %duration_us = load i64, ptr %field, align 8, !dbg !50
  %call = call ptr @format_duration_us(i64 %duration_us), !dbg !50
  %r.i64 = ptrtoint ptr %call to i64, !dbg !50
  %dur = alloca i64, align 8, !dbg !50
  store i64 %r.i64, ptr %dur, align 8, !dbg !50
    #dbg_declare(ptr %dur, !49, !DIExpression(), !51)
  %report2 = load ptr, ptr %report, align 8, !dbg !52
  %field3 = call i64 @TestReport.__field_get_total(ptr %report2), !dbg !52
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !52
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !52
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !52
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !52
  %report4 = load ptr, ptr %report, align 8, !dbg !52
  %field5 = call i64 @TestReport.__field_get_passed(ptr %report4), !dbg !52
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !52
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !52
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i647), !dbg !52
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !52
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !52
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !52
  %report12 = load ptr, ptr %report, align 8, !dbg !52
  %field13 = call i64 @TestReport.__field_get_failed(ptr %report12), !dbg !52
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !52
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !52
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !52
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !52
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !52
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !52
  %report20 = load ptr, ptr %report, align 8, !dbg !52
  %field21 = call i64 @TestReport.__field_get_skipped(ptr %report20), !dbg !52
  %istr22 = call ptr @__vela_i64_to_string(i64 %field21), !dbg !52
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !52
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6423), !dbg !52
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !52
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !52
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !52
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %r.i64), !dbg !52
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !52
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !52
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !52
  %ret.ptr = inttoptr i64 %concat.i6431 to ptr, !dbg !52
  ret ptr %ret.ptr, !dbg !52
}

define ptr @format_failure_detail(ptr %0) !dbg !53 {
entry:
  %detail = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %detail, align 8, !dbg !52
  %out = alloca ptr, align 8, !dbg !56
  %detail1 = load ptr, ptr %detail, align 8, !dbg !56
  %field = call i64 @FailureDetail.__field_get_test_name(ptr %detail1), !dbg !56
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !56
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !56
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !56
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !56
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !56
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !56
  store i64 %concat.i643, ptr %out, align 8, !dbg !56
    #dbg_declare(ptr %out, !55, !DIExpression(), !57)
  %out4 = load ptr, ptr %out, align 8, !dbg !58
  %concat5 = call ptr @__vela_string_concat(ptr %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !58
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !58
  %detail7 = load ptr, ptr %detail, align 8, !dbg !58
  %field8 = call i64 @FailureDetail.__field_get_file_path(ptr %detail7), !dbg !58
  %istr9 = call ptr @__vela_i64_to_string(i64 %field8), !dbg !58
  %istr.i6410 = ptrtoint ptr %istr9 to i64, !dbg !58
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i646, i64 %istr.i6410), !dbg !58
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !58
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !58
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !58
  %detail15 = load ptr, ptr %detail, align 8, !dbg !58
  %field16 = call i64 @FailureDetail.__field_get_line(ptr %detail15), !dbg !58
  %istr17 = call ptr @__vela_i64_to_string(i64 %field16), !dbg !58
  %istr.i6418 = ptrtoint ptr %istr17 to i64, !dbg !58
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 %istr.i6418), !dbg !58
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !58
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !58
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !58
  store i64 %concat.i6422, ptr %out, align 8, !dbg !58
  %out23 = load ptr, ptr %out, align 8, !dbg !59
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !59
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !59
  %detail26 = load ptr, ptr %detail, align 8, !dbg !59
  %field27 = call i64 @FailureDetail.__field_get_message(ptr %detail26), !dbg !59
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %field27), !dbg !59
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !59
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !59
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !59
  store i64 %concat.i6431, ptr %out, align 8, !dbg !59
  %detail32 = load ptr, ptr %detail, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %detail32 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !59
  %expected = load i64, ptr %field33, align 8, !dbg !59
  %call = call i64 @len(i64 %expected), !dbg !59
  %gt = icmp sgt i64 %call, 0, !dbg !59
  %gt.i64 = zext i1 %gt to i64, !dbg !59
  %cond = trunc i64 %gt.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %out34 = load ptr, ptr %out, align 8, !dbg !60
  %concat35 = call ptr @__vela_string_concat(ptr %out34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !60
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !60
  %detail37 = load ptr, ptr %detail, align 8, !dbg !60
  %field38 = call i64 @FailureDetail.__field_get_expected(ptr %detail37), !dbg !60
  %istr39 = call ptr @__vela_i64_to_string(i64 %field38), !dbg !60
  %istr.i6440 = ptrtoint ptr %istr39 to i64, !dbg !60
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 %istr.i6440), !dbg !60
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !60
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !60
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !60
  store i64 %concat.i6444, ptr %out, align 8, !dbg !60
  %out45 = load ptr, ptr %out, align 8, !dbg !61
  %concat46 = call ptr @__vela_string_concat(ptr %out45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !61
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !61
  %detail48 = load ptr, ptr %detail, align 8, !dbg !61
  %field49 = call i64 @FailureDetail.__field_get_actual(ptr %detail48), !dbg !61
  %istr50 = call ptr @__vela_i64_to_string(i64 %field49), !dbg !61
  %istr.i6451 = ptrtoint ptr %istr50 to i64, !dbg !61
  %concat52 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 %istr.i6451), !dbg !61
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !61
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !61
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !61
  store i64 %concat.i6455, ptr %out, align 8, !dbg !61
  br label %merge, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6455, %then ], [ 0, %else ], !dbg !61
  %out56 = load ptr, ptr %out, align 8, !dbg !62
  %v.i6457 = ptrtoint ptr %out56 to i64, !dbg !62
  %ret.ptr = inttoptr i64 %v.i6457 to ptr, !dbg !62
  ret ptr %ret.ptr, !dbg !62
}

declare i64 @len(ptr)

define internal ptr @escape_json_str(ptr %0) !dbg !63 {
entry:
  %s = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %s, align 8, !dbg !62
  %out = alloca ptr, align 8, !dbg !69
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !69
    #dbg_declare(ptr %out, !65, !DIExpression(), !70)
  %i = alloca i64, align 8, !dbg !71
  store i64 0, ptr %i, align 8, !dbg !71
    #dbg_declare(ptr %i, !66, !DIExpression(), !72)
  br label %while.cond, !dbg !73

while.cond:                                       ; preds = %merge32, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !73
  %s2 = load ptr, ptr %s, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !73
  %call = call i64 @len(i64 %v.i64), !dbg !73
  %lt = icmp slt i64 %i1, %call, !dbg !73
  %lt.i64 = zext i1 %lt to i64, !dbg !73
  %cond = trunc i64 %lt.i64 to i1, !dbg !73
  br i1 %cond, label %while.body, label %while.end, !dbg !73

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !74
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !74
  %i5 = load i64, ptr %i, align 8, !dbg !74
  %i6 = load i64, ptr %i, align 8, !dbg !74
  %add = add i64 %i6, 1, !dbg !74
  %call7 = call ptr @slice(i64 %v.i644, i64 %i5, i64 %add), !dbg !74
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !74
  %ch = alloca i64, align 8, !dbg !74
  store i64 %r.i64, ptr %ch, align 8, !dbg !74
    #dbg_declare(ptr %ch, !67, !DIExpression(), !75)
  %escaped = alloca i64, align 8, !dbg !76
  store i64 0, ptr %escaped, align 8, !dbg !76
    #dbg_declare(ptr %escaped, !68, !DIExpression(), !77)
  %streq = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !76
  %cond8 = trunc i64 %streq to i1, !dbg !76
  br i1 %cond8, label %then, label %else, !dbg !76

while.end:                                        ; preds = %while.cond
  %out39 = load ptr, ptr %out, align 8, !dbg !78
  %v.i6440 = ptrtoint ptr %out39 to i64, !dbg !78
  %ret.ptr = inttoptr i64 %v.i6440 to ptr, !dbg !78
  ret ptr %ret.ptr, !dbg !78

then:                                             ; preds = %while.body
  %out9 = load ptr, ptr %out, align 8, !dbg !79
  %concat = call ptr @__vela_string_concat(ptr %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !79
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !79
  store i64 %concat.i64, ptr %out, align 8, !dbg !79
  store i64 1, ptr %escaped, align 8, !dbg !80
  br label %merge, !dbg !80

else:                                             ; preds = %while.body
  br label %merge, !dbg !80

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !80
  %streq10 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !80
  %cond11 = trunc i64 %streq10 to i1, !dbg !80
  br i1 %cond11, label %then12, label %else13, !dbg !80

then12:                                           ; preds = %merge
  %out15 = load ptr, ptr %out, align 8, !dbg !81
  %concat16 = call ptr @__vela_string_concat(ptr %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !81
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !81
  store i64 %concat.i6417, ptr %out, align 8, !dbg !81
  store i64 1, ptr %escaped, align 8, !dbg !82
  br label %merge14, !dbg !82

else13:                                           ; preds = %merge
  br label %merge14, !dbg !82

merge14:                                          ; preds = %else13, %then12
  %ifval18 = phi i64 [ 1, %then12 ], [ 0, %else13 ], !dbg !82
  %streq19 = call i64 @str_eq(i64 %r.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !82
  %cond20 = trunc i64 %streq19 to i1, !dbg !82
  br i1 %cond20, label %then21, label %else22, !dbg !82

then21:                                           ; preds = %merge14
  %out24 = load ptr, ptr %out, align 8, !dbg !83
  %concat25 = call ptr @__vela_string_concat(ptr %out24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !83
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !83
  store i64 %concat.i6426, ptr %out, align 8, !dbg !83
  store i64 1, ptr %escaped, align 8, !dbg !84
  br label %merge23, !dbg !84

else22:                                           ; preds = %merge14
  br label %merge23, !dbg !84

merge23:                                          ; preds = %else22, %then21
  %ifval27 = phi i64 [ 1, %then21 ], [ 0, %else22 ], !dbg !84
  %escaped28 = load i64, ptr %escaped, align 8, !dbg !84
  %not.cmp = icmp eq i64 %escaped28, 0, !dbg !84
  %not = zext i1 %not.cmp to i64, !dbg !84
  %cond29 = trunc i64 %not to i1, !dbg !84
  br i1 %cond29, label %then30, label %else31, !dbg !84

then30:                                           ; preds = %merge23
  %out33 = load ptr, ptr %out, align 8, !dbg !85
  %concat34 = call ptr @__vela_string_concat(ptr %out33, i64 %r.i64), !dbg !85
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !85
  store i64 %concat.i6435, ptr %out, align 8, !dbg !85
  br label %merge32, !dbg !85

else31:                                           ; preds = %merge23
  br label %merge32, !dbg !85

merge32:                                          ; preds = %else31, %then30
  %ifval36 = phi i64 [ %concat.i6435, %then30 ], [ 0, %else31 ], !dbg !85
  %i37 = load i64, ptr %i, align 8, !dbg !86
  %add38 = add i64 %i37, 1, !dbg !86
  store i64 %add38, ptr %i, align 8, !dbg !86
  br label %while.cond, !dbg !86
}

declare ptr @slice(ptr, i64, i64)

declare i64 @str_eq(ptr, ptr)

define ptr @format_json_test(ptr %0, ptr %1, i64 %2) !dbg !87 {
entry:
  %name = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %name, align 8, !dbg !78
  %status = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %status, align 8, !dbg !78
  %duration_us = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %duration_us, align 8, !dbg !78
  %lb = alloca i64, align 8, !dbg !94
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !94
    #dbg_declare(ptr %lb, !89, !DIExpression(), !95)
  %rb = alloca i64, align 8, !dbg !96
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !96
    #dbg_declare(ptr %rb, !90, !DIExpression(), !97)
  %q = alloca i64, align 8, !dbg !98
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !98
    #dbg_declare(ptr %q, !91, !DIExpression(), !99)
  %name1 = load ptr, ptr %name, align 8, !dbg !100
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !100
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !100
  %call = call ptr @escape_json_str(ptr %a.ptr), !dbg !100
  %r.i64 = ptrtoint ptr %call to i64, !dbg !100
  %esc_name = alloca i64, align 8, !dbg !100
  store i64 %r.i64, ptr %esc_name, align 8, !dbg !100
    #dbg_declare(ptr %esc_name, !92, !DIExpression(), !101)
  %status2 = load ptr, ptr %status, align 8, !dbg !102
  %v.i643 = ptrtoint ptr %status2 to i64, !dbg !102
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !102
  %call5 = call ptr @escape_json_str(ptr %a.ptr4), !dbg !102
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !102
  %esc_status = alloca i64, align 8, !dbg !102
  store i64 %r.i646, ptr %esc_status, align 8, !dbg !102
    #dbg_declare(ptr %esc_status, !93, !DIExpression(), !103)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !104
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !104
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !104
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !104
  %concat11 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !104
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !104
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 %r.i64), !dbg !104
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !104
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !104
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !104
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !104
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !104
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !104
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6426, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !104
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !104
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %r.i646), !dbg !104
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !104
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !104
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !104
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !104
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !104
  %concat41 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !104
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !104
  %duration_us45 = load i64, ptr %duration_us, align 8, !dbg !104
  %istr = call ptr @__vela_i64_to_string(i64 %duration_us45), !dbg !104
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !104
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 %istr.i64), !dbg !104
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !104
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !104
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !104
  %ret.ptr = inttoptr i64 %concat.i6449 to ptr, !dbg !104
  ret ptr %ret.ptr, !dbg !104
}

define ptr @format_junit_test(ptr %0, ptr %1, i64 %2, ptr %3) !dbg !105 {
entry:
  %name = alloca ptr, align 8, !dbg !104
  store ptr %0, ptr %name, align 8, !dbg !104
  %classname = alloca ptr, align 8, !dbg !104
  store ptr %1, ptr %classname, align 8, !dbg !104
  %duration_us = alloca i64, align 8, !dbg !104
  store i64 %2, ptr %duration_us, align 8, !dbg !104
  %status = alloca ptr, align 8, !dbg !104
  store ptr %3, ptr %status, align 8, !dbg !104
  %duration_us1 = load i64, ptr %duration_us, align 8, !dbg !111
  %div = sdiv i64 %duration_us1, 1000000, !dbg !111
  %secs = alloca i64, align 8, !dbg !111
  store i64 %div, ptr %secs, align 8, !dbg !111
    #dbg_declare(ptr %secs, !107, !DIExpression(), !112)
  %duration_us2 = load i64, ptr %duration_us, align 8, !dbg !113
  %mul = mul i64 %div, 1000000, !dbg !113
  %sub = sub i64 %duration_us2, %mul, !dbg !113
  %div3 = sdiv i64 %sub, 1000, !dbg !113
  %frac = alloca i64, align 8, !dbg !113
  store i64 %div3, ptr %frac, align 8, !dbg !113
    #dbg_declare(ptr %frac, !108, !DIExpression(), !114)
  %frac_str = alloca ptr, align 8, !dbg !115
  %istr = call ptr @__vela_i64_to_string(i64 %div3), !dbg !115
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !115
  store i64 %istr.i64, ptr %frac_str, align 8, !dbg !115
    #dbg_declare(ptr %frac_str, !109, !DIExpression(), !116)
  %lt = icmp slt i64 %div3, 100, !dbg !115
  %lt.i64 = zext i1 %lt to i64, !dbg !115
  %cond = trunc i64 %lt.i64 to i1, !dbg !115
  br i1 %cond, label %then, label %else, !dbg !115

then:                                             ; preds = %entry
  %istr4 = call ptr @__vela_i64_to_string(i64 %div3), !dbg !117
  %istr.i645 = ptrtoint ptr %istr4 to i64, !dbg !117
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %istr.i645), !dbg !117
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !117
  store i64 %concat.i64, ptr %frac_str, align 8, !dbg !117
  br label %merge, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !117
  %lt6 = icmp slt i64 %div3, 10, !dbg !117
  %lt.i647 = zext i1 %lt6 to i64, !dbg !117
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !117
  br i1 %cond8, label %then9, label %else10, !dbg !117

then9:                                            ; preds = %merge
  %istr12 = call ptr @__vela_i64_to_string(i64 %div3), !dbg !118
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !118
  %concat14 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 %istr.i6413), !dbg !118
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !118
  store i64 %concat.i6415, ptr %frac_str, align 8, !dbg !118
  br label %merge11, !dbg !118

else10:                                           ; preds = %merge
  br label %merge11, !dbg !118

merge11:                                          ; preds = %else10, %then9
  %ifval16 = phi i64 [ %concat.i6415, %then9 ], [ 0, %else10 ], !dbg !118
  %time_str = alloca ptr, align 8, !dbg !119
  %istr17 = call ptr @__vela_i64_to_string(i64 %div), !dbg !119
  %istr.i6418 = ptrtoint ptr %istr17 to i64, !dbg !119
  %concat19 = call ptr @__vela_string_concat(i64 %istr.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !119
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !119
  %frac_str21 = load ptr, ptr %frac_str, align 8, !dbg !119
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6420, ptr %frac_str21), !dbg !119
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !119
  store i64 %concat.i6423, ptr %time_str, align 8, !dbg !119
    #dbg_declare(ptr %time_str, !110, !DIExpression(), !120)
  %status24 = load ptr, ptr %status, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %status24 to i64, !dbg !119
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !119
  %cond25 = trunc i64 %streq to i1, !dbg !119
  br i1 %cond25, label %then26, label %else27, !dbg !119

then26:                                           ; preds = %merge11
  %name29 = load ptr, ptr %name, align 8, !dbg !121
  %concat30 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), ptr %name29), !dbg !121
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !121
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !121
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !121
  %classname34 = load ptr, ptr %classname, align 8, !dbg !121
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6433, ptr %classname34), !dbg !121
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !121
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !121
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !121
  %time_str39 = load ptr, ptr %time_str, align 8, !dbg !121
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6438, ptr %time_str39), !dbg !121
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !121
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !121
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !121
  %ret.ptr = inttoptr i64 %concat.i6443 to ptr, !dbg !121
  ret ptr %ret.ptr, !dbg !121

else27:                                           ; preds = %merge11
  br label %merge28, !dbg !121

merge28:                                          ; preds = %else27
  %status44 = load ptr, ptr %status, align 8, !dbg !121
  %v.i6445 = ptrtoint ptr %status44 to i64, !dbg !121
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !121
  %cond47 = trunc i64 %streq46 to i1, !dbg !121
  br i1 %cond47, label %then48, label %else49, !dbg !121

then48:                                           ; preds = %merge28
  %name51 = load ptr, ptr %name, align 8, !dbg !122
  %concat52 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), ptr %name51), !dbg !122
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !122
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6453, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !122
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !122
  %classname56 = load ptr, ptr %classname, align 8, !dbg !122
  %concat57 = call ptr @__vela_string_concat(i64 %concat.i6455, ptr %classname56), !dbg !122
  %concat.i6458 = ptrtoint ptr %concat57 to i64, !dbg !122
  %concat59 = call ptr @__vela_string_concat(i64 %concat.i6458, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !122
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !122
  %time_str61 = load ptr, ptr %time_str, align 8, !dbg !122
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6460, ptr %time_str61), !dbg !122
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !122
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !122
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !122
  %ret.ptr66 = inttoptr i64 %concat.i6465 to ptr, !dbg !122
  ret ptr %ret.ptr66, !dbg !122

else49:                                           ; preds = %merge28
  br label %merge50, !dbg !122

merge50:                                          ; preds = %else49
  %name67 = load ptr, ptr %name, align 8, !dbg !123
  %concat68 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), ptr %name67), !dbg !123
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !123
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6469, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !123
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !123
  %classname72 = load ptr, ptr %classname, align 8, !dbg !123
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6471, ptr %classname72), !dbg !123
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !123
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !123
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !123
  %time_str77 = load ptr, ptr %time_str, align 8, !dbg !123
  %concat78 = call ptr @__vela_string_concat(i64 %concat.i6476, ptr %time_str77), !dbg !123
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !123
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !123
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !123
  %ret.ptr82 = inttoptr i64 %concat.i6481 to ptr, !dbg !123
  ret ptr %ret.ptr82, !dbg !123
}

define ptr @format_tap_line(i64 %0, ptr %1, i1 %2) !dbg !124 {
entry:
  %index = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %index, align 8, !dbg !123
  %name = alloca ptr, align 8, !dbg !123
  store ptr %1, ptr %name, align 8, !dbg !123
  %passed = alloca i64, align 8, !dbg !123
  %p.i64 = zext i1 %2 to i64, !dbg !123
  store i64 %p.i64, ptr %passed, align 8, !dbg !123
  %passed1 = load i64, ptr %passed, align 8, !dbg !123
  %cond = trunc i64 %passed1 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  %index2 = load i64, ptr %index, align 8, !dbg !125
  %istr = call ptr @__vela_i64_to_string(i64 %index2), !dbg !125
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !125
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !125
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !125
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !125
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !125
  %name5 = load ptr, ptr %name, align 8, !dbg !125
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i644, ptr %name5), !dbg !125
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !125
  %ret.ptr = inttoptr i64 %concat.i647 to ptr, !dbg !125
  ret ptr %ret.ptr, !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %index8 = load i64, ptr %index, align 8, !dbg !126
  %istr9 = call ptr @__vela_i64_to_string(i64 %index8), !dbg !126
  %istr.i6410 = ptrtoint ptr %istr9 to i64, !dbg !126
  %concat11 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 %istr.i6410), !dbg !126
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !126
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6412, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !126
  %name15 = load ptr, ptr %name, align 8, !dbg !126
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6414, ptr %name15), !dbg !126
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !126
  %ret.ptr18 = inttoptr i64 %concat.i6417 to ptr, !dbg !126
  ret ptr %ret.ptr18, !dbg !126
}

define i1 @is_slow_test(i64 %0, i64 %1) !dbg !127 {
entry:
  %duration_us = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %duration_us, align 8, !dbg !126
  %threshold_ms = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %threshold_ms, align 8, !dbg !126
  %threshold_ms1 = load i64, ptr %threshold_ms, align 8, !dbg !130
  %mul = mul i64 %threshold_ms1, 1000, !dbg !130
  %threshold_us = alloca i64, align 8, !dbg !130
  store i64 %mul, ptr %threshold_us, align 8, !dbg !130
    #dbg_declare(ptr %threshold_us, !129, !DIExpression(), !131)
  %duration_us2 = load i64, ptr %duration_us, align 8, !dbg !132
  %ge = icmp sge i64 %duration_us2, %mul, !dbg !132
  %ge.i64 = zext i1 %ge to i64, !dbg !132
  %r.i1 = trunc i64 %ge.i64 to i1, !dbg !132
  ret i1 %r.i1, !dbg !132
}

define ptr @format_progress(i64 %0, i64 %1) !dbg !133 {
entry:
  %done = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %done, align 8, !dbg !132
  %total = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %total, align 8, !dbg !132
  %done1 = load i64, ptr %done, align 8, !dbg !134
  %istr = call ptr @__vela_i64_to_string(i64 %done1), !dbg !134
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !134
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !134
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !134
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !134
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !134
  %total4 = load i64, ptr %total, align 8, !dbg !134
  %istr5 = call ptr @__vela_i64_to_string(i64 %total4), !dbg !134
  %istr.i646 = ptrtoint ptr %istr5 to i64, !dbg !134
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i646), !dbg !134
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !134
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !134
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !134
  %ret.ptr = inttoptr i64 %concat.i6410 to ptr, !dbg !134
  ret ptr %ret.ptr, !dbg !134
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/test_runner/reporter.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_test_report", linkageName: "new_test_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 43, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "new_failure_detail", linkageName: "new_failure_detail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 57, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "report_format_name", linkageName: "report_format_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 75, column: 37, scope: !8)
!10 = !DILocation(line: 72, column: 39, scope: !8)
!11 = !DILocation(line: 73, column: 38, scope: !8)
!12 = !DILocation(line: 74, column: 39, scope: !8)
!13 = distinct !DISubprogram(name: "format_duration_us", linkageName: "format_duration_us", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!14 = !{!15, !17, !18}
!15 = !DILocalVariable(name: "secs", scope: !13, file: !1, line: 83, type: !16)
!16 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!17 = !DILocalVariable(name: "frac", scope: !13, file: !1, line: 84, type: !16)
!18 = !DILocalVariable(name: "ms", scope: !13, file: !1, line: 97, type: !16)
!19 = !DILocation(line: 83, column: 9, scope: !13)
!20 = !DILocation(line: 83, scope: !13)
!21 = !DILocation(line: 84, column: 9, scope: !13)
!22 = !DILocation(line: 84, scope: !13)
!23 = !DILocation(line: 94, column: 9, scope: !13)
!24 = !DILocation(line: 86, column: 13, scope: !13)
!25 = !DILocation(line: 89, column: 13, scope: !13)
!26 = !DILocation(line: 92, column: 13, scope: !13)
!27 = !DILocation(line: 97, column: 9, scope: !13)
!28 = !DILocation(line: 97, scope: !13)
!29 = !DILocation(line: 98, column: 9, scope: !13)
!30 = !DILocation(line: 100, column: 5, scope: !13)
!31 = distinct !DISubprogram(name: "passed_marker", linkageName: "passed_marker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 106, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "failed_marker", linkageName: "failed_marker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 110, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "skipped_marker", linkageName: "skipped_marker", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 114, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "format_test_passed", linkageName: "format_test_passed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "dur", scope: !37, file: !1, line: 120, type: !16)
!40 = !DILocation(line: 120, column: 5, scope: !37)
!41 = !DILocation(line: 120, scope: !37)
!42 = !DILocation(line: 121, column: 5, scope: !37)
!43 = distinct !DISubprogram(name: "format_test_failed", linkageName: "format_test_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 125, column: 5, scope: !43)
!45 = distinct !DISubprogram(name: "format_test_skipped", linkageName: "format_test_skipped", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 129, column: 5, scope: !45)
!47 = distinct !DISubprogram(name: "format_summary", linkageName: "format_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49}
!49 = !DILocalVariable(name: "dur", scope: !47, file: !1, line: 133, type: !16)
!50 = !DILocation(line: 133, column: 5, scope: !47)
!51 = !DILocation(line: 133, scope: !47)
!52 = !DILocation(line: 134, column: 5, scope: !47)
!53 = distinct !DISubprogram(name: "format_failure_detail", linkageName: "format_failure_detail", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !54)
!54 = !{!55}
!55 = !DILocalVariable(name: "out", scope: !53, file: !1, line: 138, type: !16)
!56 = !DILocation(line: 138, column: 5, scope: !53)
!57 = !DILocation(line: 138, scope: !53)
!58 = !DILocation(line: 139, column: 9, scope: !53)
!59 = !DILocation(line: 140, column: 9, scope: !53)
!60 = !DILocation(line: 142, column: 13, scope: !53)
!61 = !DILocation(line: 143, column: 13, scope: !53)
!62 = !DILocation(line: 145, column: 5, scope: !53)
!63 = distinct !DISubprogram(name: "escape_json_str", linkageName: "escape_json_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67, !68}
!65 = !DILocalVariable(name: "out", scope: !63, file: !1, line: 151, type: !16)
!66 = !DILocalVariable(name: "i", scope: !63, file: !1, line: 152, type: !16)
!67 = !DILocalVariable(name: "ch", scope: !63, file: !1, line: 154, type: !16)
!68 = !DILocalVariable(name: "escaped", scope: !63, file: !1, line: 155, type: !16)
!69 = !DILocation(line: 151, column: 5, scope: !63)
!70 = !DILocation(line: 151, scope: !63)
!71 = !DILocation(line: 152, column: 5, scope: !63)
!72 = !DILocation(line: 152, scope: !63)
!73 = !DILocation(line: 153, column: 5, scope: !63)
!74 = !DILocation(line: 154, column: 9, scope: !63)
!75 = !DILocation(line: 154, scope: !63)
!76 = !DILocation(line: 155, column: 9, scope: !63)
!77 = !DILocation(line: 155, scope: !63)
!78 = !DILocation(line: 173, column: 5, scope: !63)
!79 = !DILocation(line: 157, column: 17, scope: !63)
!80 = !DILocation(line: 158, column: 21, scope: !63)
!81 = !DILocation(line: 161, column: 17, scope: !63)
!82 = !DILocation(line: 162, column: 21, scope: !63)
!83 = !DILocation(line: 165, column: 17, scope: !63)
!84 = !DILocation(line: 166, column: 21, scope: !63)
!85 = !DILocation(line: 169, column: 17, scope: !63)
!86 = !DILocation(line: 171, column: 11, scope: !63)
!87 = distinct !DISubprogram(name: "format_json_test", linkageName: "format_json_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92, !93}
!89 = !DILocalVariable(name: "lb", scope: !87, file: !1, line: 177, type: !16)
!90 = !DILocalVariable(name: "rb", scope: !87, file: !1, line: 178, type: !16)
!91 = !DILocalVariable(name: "q", scope: !87, file: !1, line: 179, type: !16)
!92 = !DILocalVariable(name: "esc_name", scope: !87, file: !1, line: 182, type: !16)
!93 = !DILocalVariable(name: "esc_status", scope: !87, file: !1, line: 183, type: !16)
!94 = !DILocation(line: 177, column: 5, scope: !87)
!95 = !DILocation(line: 177, scope: !87)
!96 = !DILocation(line: 178, column: 5, scope: !87)
!97 = !DILocation(line: 178, scope: !87)
!98 = !DILocation(line: 179, column: 5, scope: !87)
!99 = !DILocation(line: 179, scope: !87)
!100 = !DILocation(line: 182, column: 5, scope: !87)
!101 = !DILocation(line: 182, scope: !87)
!102 = !DILocation(line: 183, column: 5, scope: !87)
!103 = !DILocation(line: 183, scope: !87)
!104 = !DILocation(line: 184, column: 5, scope: !87)
!105 = distinct !DISubprogram(name: "format_junit_test", linkageName: "format_junit_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109, !110}
!107 = !DILocalVariable(name: "secs", scope: !105, file: !1, line: 190, type: !16)
!108 = !DILocalVariable(name: "frac", scope: !105, file: !1, line: 191, type: !16)
!109 = !DILocalVariable(name: "frac_str", scope: !105, file: !1, line: 192, type: !16)
!110 = !DILocalVariable(name: "time_str", scope: !105, file: !1, line: 199, type: !16)
!111 = !DILocation(line: 190, column: 5, scope: !105)
!112 = !DILocation(line: 190, scope: !105)
!113 = !DILocation(line: 191, column: 5, scope: !105)
!114 = !DILocation(line: 191, scope: !105)
!115 = !DILocation(line: 192, column: 5, scope: !105)
!116 = !DILocation(line: 192, scope: !105)
!117 = !DILocation(line: 194, column: 18, scope: !105)
!118 = !DILocation(line: 197, column: 18, scope: !105)
!119 = !DILocation(line: 199, column: 5, scope: !105)
!120 = !DILocation(line: 199, scope: !105)
!121 = !DILocation(line: 201, column: 9, scope: !105)
!122 = !DILocation(line: 204, column: 9, scope: !105)
!123 = !DILocation(line: 206, column: 5, scope: !105)
!124 = distinct !DISubprogram(name: "format_tap_line", linkageName: "format_tap_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 213, column: 9, scope: !124)
!126 = !DILocation(line: 215, column: 5, scope: !124)
!127 = distinct !DISubprogram(name: "is_slow_test", linkageName: "is_slow_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129}
!129 = !DILocalVariable(name: "threshold_us", scope: !127, file: !1, line: 221, type: !16)
!130 = !DILocation(line: 221, column: 5, scope: !127)
!131 = !DILocation(line: 221, scope: !127)
!132 = !DILocation(line: 222, column: 5, scope: !127)
!133 = distinct !DISubprogram(name: "format_progress", linkageName: "format_progress", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 228, column: 5, scope: !133)
