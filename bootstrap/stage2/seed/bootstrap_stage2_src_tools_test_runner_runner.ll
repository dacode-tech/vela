; ModuleID = 'bootstrap/stage2/src/tools/test_runner/runner.vl'
source_filename = "bootstrap/stage2/src/tools/test_runner/runner.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"inline\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"local\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fixture\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pending\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"running\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"passed\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"skipped\00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"timed_out\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"panicked\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"table\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"bench\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"normal\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"_test.vl\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c".test.vl\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".vl\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"Passed: \00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", Failed: \00" }>
@.vstr.22 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", Skipped: \00" }>

declare i64 @println(i64)

define i64 @TestKind.TestInline() {
entry:
  ret i64 0
}

define i64 @TestKind.TestLocal() {
entry:
  ret i64 1
}

define i64 @TestKind.TestFixture() {
entry:
  ret i64 2
}

define i64 @TestStatus.TestPending() {
entry:
  ret i64 0
}

define i64 @TestStatus.TestRunning() {
entry:
  ret i64 1
}

define i64 @TestStatus.TestPassed() {
entry:
  ret i64 2
}

define i64 @TestStatus.TestFailed() {
entry:
  ret i64 3
}

define i64 @TestStatus.TestSkipped() {
entry:
  ret i64 4
}

define i64 @TestStatus.TestTimedOut() {
entry:
  ret i64 5
}

define i64 @TestStatus.TestPanicked() {
entry:
  ret i64 6
}

define i64 @TestCase.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TestCase.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_file_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %file_path = load i64, ptr %f.ptr, align 8
  ret i64 %file_path
}

define i64 @TestCase.__field_set_file_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @TestCase.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @TestCase.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_flavor(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %flavor = load i64, ptr %f.ptr, align 8
  ret i64 %flavor
}

define i64 @TestCase.__field_set_flavor(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_status(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %status = load i64, ptr %f.ptr, align 8
  ret i64 %status
}

define i64 @TestCase.__field_set_status(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_duration_us(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %duration_us = load i64, ptr %f.ptr, align 8
  ret i64 %duration_us
}

define i64 @TestCase.__field_set_duration_us(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_error_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %error_message = load i64, ptr %f.ptr, align 8
  ret i64 %error_message
}

define i64 @TestCase.__field_set_error_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_is_async(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %is_async = load i64, ptr %f.ptr, align 8
  ret i64 %is_async
}

define i64 @TestCase.__field_set_is_async(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_has_setup(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %has_setup = load i64, ptr %f.ptr, align 8
  ret i64 %has_setup
}

define i64 @TestCase.__field_set_has_setup(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_name_pattern(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name_pattern = load i64, ptr %f.ptr, align 8
  ret i64 %name_pattern
}

define i64 @TestFilter.__field_set_name_pattern(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_file_pattern(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %file_pattern = load i64, ptr %f.ptr, align 8
  ret i64 %file_pattern
}

define i64 @TestFilter.__field_set_file_pattern(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_kind_filter(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %kind_filter = load i64, ptr %f.ptr, align 8
  ret i64 %kind_filter
}

define i64 @TestFilter.__field_set_kind_filter(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_skip_bench(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %skip_bench = load i64, ptr %f.ptr, align 8
  ret i64 %skip_bench
}

define i64 @TestFilter.__field_set_skip_bench(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %timeout_ms = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_ms
}

define i64 @TestFilter.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TestSuite.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_tests(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %tests = load i64, ptr %f.ptr, align 8
  ret i64 %tests
}

define i64 @TestSuite.__field_set_tests(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_test_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %test_count = load i64, ptr %f.ptr, align 8
  ret i64 %test_count
}

define i64 @TestSuite.__field_set_test_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_passed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %passed = load i64, ptr %f.ptr, align 8
  ret i64 %passed
}

define i64 @TestSuite.__field_set_passed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_failed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %failed = load i64, ptr %f.ptr, align 8
  ret i64 %failed
}

define i64 @TestSuite.__field_set_failed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_skipped(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %skipped = load i64, ptr %f.ptr, align 8
  ret i64 %skipped
}

define i64 @TestSuite.__field_set_skipped(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_total_duration_us(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %total_duration_us = load i64, ptr %f.ptr, align 8
  ret i64 %total_duration_us
}

define i64 @TestSuite.__field_set_total_duration_us(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_test_case(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %name = alloca i64, align 8
  store i64 %0, ptr %name, align 8
  %file_path = alloca i64, align 8
  store i64 %1, ptr %file_path, align 8
  %line = alloca i64, align 8
  store i64 %2, ptr %line, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load i64, ptr %name, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %name1, ptr %field, align 8, !dbg !5
  %file_path2 = load i64, ptr %file_path, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %file_path2, ptr %field3, align 8, !dbg !5
  %line4 = load i64, ptr %line, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %line4, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field7, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 0, ptr %field8, align 8, !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field9, align 8, !dbg !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field10, align 8, !dbg !5
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 0, ptr %field11, align 8, !dbg !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !5
  store i64 0, ptr %field12, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @new_test_filter() !dbg !10 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 -1, ptr %field2, align 8, !dbg !11
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 1, ptr %field3, align 8, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 30000, ptr %field4, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define i64 @new_test_suite(i64 %0) !dbg !12 {
entry:
  %name = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %name, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %name1 = load i64, ptr %name, align 8, !dbg !13, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 %name1, ptr %field, align 8, !dbg !13
  %call = call i64 @List.new(), !dbg !13
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 %call, ptr %field2, align 8, !dbg !13
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 0, ptr %field3, align 8, !dbg !13
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 0, ptr %field4, align 8, !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 0, ptr %field5, align 8, !dbg !13
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !13
  store i64 0, ptr %field6, align 8, !dbg !13
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !13
  store i64 0, ptr %field7, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

declare i64 @List.new()

define i64 @test_kind_name(i64 %0) !dbg !14 {
entry:
  %k = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %k, align 8, !dbg !13
  %k1 = load i64, ptr %k, align 8, !dbg !13, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !13
  store i64 0, ptr %match.res, align 8, !dbg !13
  %tag = and i64 %k1, 255, !dbg !13
  %match.cmp = icmp eq i64 %tag, 0, !dbg !13
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !13

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  ret i64 %match.val, !dbg !15

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !15
}

define i64 @test_status_name(i64 %0) !dbg !18 {
entry:
  %s = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %s, align 8, !dbg !15
  %s1 = load i64, ptr %s, align 8, !dbg !15, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %s1, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 0, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  ret i64 %match.val, !dbg !19

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !22

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !22
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !22

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !23

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !23
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !23

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !24

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !24
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !24

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !25

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !25
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !25

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !19
}

define i64 @test_flavor_name(i64 %0) !dbg !26 {
entry:
  %flavor = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %flavor, align 8, !dbg !19
  %flavor1 = load i64, ptr %flavor, align 8, !dbg !19, !tbaa !6
  %eq = icmp eq i64 %flavor1, 1, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %cond = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %flavor2 = load i64, ptr %flavor, align 8, !dbg !27, !tbaa !6
  %eq3 = icmp eq i64 %flavor2, 2, !dbg !27
  %eq.i644 = zext i1 %eq3 to i64, !dbg !27
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !27
  br i1 %cond5, label %then6, label %else7, !dbg !27

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !28

else7:                                            ; preds = %merge
  br label %merge8, !dbg !28

merge8:                                           ; preds = %else7
  %flavor9 = load i64, ptr %flavor, align 8, !dbg !28, !tbaa !6
  %eq10 = icmp eq i64 %flavor9, 3, !dbg !28
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !28
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !28
  br i1 %cond12, label %then13, label %else14, !dbg !28

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !29

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !29

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !30
}

define internal i64 @ends_with(i64 %0, i64 %1) !dbg !31 {
entry:
  %s = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %s, align 8, !dbg !30
  %suffix = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %suffix, align 8, !dbg !30
  %s1 = load i64, ptr %s, align 8, !dbg !30, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !30
  %suffix2 = load i64, ptr %suffix, align 8, !dbg !30, !tbaa !6
  %call3 = call i64 @len(i64 %suffix2), !dbg !30
  %lt = icmp slt i64 %call, %call3, !dbg !30
  %lt.i64 = zext i1 %lt to i64, !dbg !30
  %cond = trunc i64 %lt.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  ret i64 0, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %s4 = load i64, ptr %s, align 8, !dbg !36, !tbaa !6
  %call5 = call i64 @len(i64 %s4), !dbg !36
  %suffix6 = load i64, ptr %suffix, align 8, !dbg !36, !tbaa !6
  %call7 = call i64 @len(i64 %suffix6), !dbg !36
  %sub = sub i64 %call5, %call7, !dbg !36
  %start = alloca i64, align 8, !dbg !36
  store i64 %sub, ptr %start, align 8, !dbg !36
    #dbg_declare(ptr %start, !33, !DIExpression(), !37)
  %s8 = load i64, ptr %s, align 8, !dbg !38, !tbaa !6
  %s9 = load i64, ptr %s, align 8, !dbg !38, !tbaa !6
  %call10 = call i64 @len(i64 %s9), !dbg !38
  %call11 = call i64 @slice(i64 %s8, i64 %sub, i64 %call10), !dbg !38
  %suffix12 = load i64, ptr %suffix, align 8, !dbg !38, !tbaa !6
  %streq = call i64 @str_eq(i64 %call11, i64 %suffix12), !dbg !38
  ret i64 %streq, !dbg !38
}

declare i64 @len(i64)

declare i64 @slice(i64, i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @contains_substr(i64 %0, i64 %1) !dbg !39 {
entry:
  %haystack = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %haystack, align 8, !dbg !38
  %needle = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %needle, align 8, !dbg !38
  %needle1 = load i64, ptr %needle, align 8, !dbg !38, !tbaa !6
  %call = call i64 @len(i64 %needle1), !dbg !38
  %eq = icmp eq i64 %call, 0, !dbg !38
  %eq.i64 = zext i1 %eq to i64, !dbg !38
  %cond = trunc i64 %eq.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 1, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %haystack2 = load i64, ptr %haystack, align 8, !dbg !43, !tbaa !6
  %call3 = call i64 @len(i64 %haystack2), !dbg !43
  %needle4 = load i64, ptr %needle, align 8, !dbg !43, !tbaa !6
  %call5 = call i64 @len(i64 %needle4), !dbg !43
  %lt = icmp slt i64 %call3, %call5, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond6, label %then7, label %else8, !dbg !43

then7:                                            ; preds = %merge
  ret i64 0, !dbg !44

else8:                                            ; preds = %merge
  br label %merge9, !dbg !44

merge9:                                           ; preds = %else8
  %haystack10 = load i64, ptr %haystack, align 8, !dbg !45, !tbaa !6
  %call11 = call i64 @len(i64 %haystack10), !dbg !45
  %needle12 = load i64, ptr %needle, align 8, !dbg !45, !tbaa !6
  %call13 = call i64 @len(i64 %needle12), !dbg !45
  %sub = sub i64 %call11, %call13, !dbg !45
  %add = add i64 %sub, 1, !dbg !45
  %limit = alloca i64, align 8, !dbg !45
  store i64 %add, ptr %limit, align 8, !dbg !45
    #dbg_declare(ptr %limit, !41, !DIExpression(), !46)
  %i = alloca i64, align 8, !dbg !47
  store i64 0, ptr %i, align 8, !dbg !47, !tbaa !6
    #dbg_declare(ptr %i, !42, !DIExpression(), !48)
  br label %while.cond, !dbg !49

while.cond:                                       ; preds = %merge29, %merge9
  %i14 = load i64, ptr %i, align 8, !dbg !49, !tbaa !6
  %lt15 = icmp slt i64 %i14, %add, !dbg !49
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !49
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !49
  br i1 %cond17, label %while.body, label %while.end, !dbg !49

while.body:                                       ; preds = %while.cond
  %haystack18 = load i64, ptr %haystack, align 8, !dbg !49, !tbaa !6
  %i19 = load i64, ptr %i, align 8, !dbg !49, !tbaa !6
  %i20 = load i64, ptr %i, align 8, !dbg !49, !tbaa !6
  %needle21 = load i64, ptr %needle, align 8, !dbg !49, !tbaa !6
  %call22 = call i64 @len(i64 %needle21), !dbg !49
  %add23 = add i64 %i20, %call22, !dbg !49
  %call24 = call i64 @slice(i64 %haystack18, i64 %i19, i64 %add23), !dbg !49
  %needle25 = load i64, ptr %needle, align 8, !dbg !49, !tbaa !6
  %streq = call i64 @str_eq(i64 %call24, i64 %needle25), !dbg !49
  %cond26 = trunc i64 %streq to i1, !dbg !49
  br i1 %cond26, label %then27, label %else28, !dbg !49

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !50

then27:                                           ; preds = %while.body
  ret i64 1, !dbg !51

else28:                                           ; preds = %while.body
  br label %merge29, !dbg !51

merge29:                                          ; preds = %else28
  %i30 = load i64, ptr %i, align 8, !dbg !52, !tbaa !6
  %add31 = add i64 %i30, 1, !dbg !52
  store i64 %add31, ptr %i, align 8, !dbg !52, !tbaa !6
  br label %while.cond, !dbg !52
}

define i64 @is_test_file(i64 %0) !dbg !53 {
entry:
  %path = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %path, align 8, !dbg !50
  %path1 = load i64, ptr %path, align 8, !dbg !54, !tbaa !6
  %call = call i64 @ends_with(i64 %path1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !54
  ret i64 %call, !dbg !54
}

define i64 @is_fixture_file(i64 %0) !dbg !55 {
entry:
  %path = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %path, align 8, !dbg !54
  %path1 = load i64, ptr %path, align 8, !dbg !56, !tbaa !6
  %call = call i64 @ends_with(i64 %path1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !56
  ret i64 %call, !dbg !56
}

define i64 @is_source_file(i64 %0) !dbg !57 {
entry:
  %path = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %path, align 8, !dbg !56
  %path1 = load i64, ptr %path, align 8, !dbg !56, !tbaa !6
  %call = call i64 @ends_with(i64 %path1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !56
  %not.cmp = icmp eq i64 %call, 0, !dbg !56
  %not = zext i1 %not.cmp to i64, !dbg !56
  %cond = trunc i64 %not to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  ret i64 0, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !58, !tbaa !6
  %call3 = call i64 @is_test_file(i64 %path2), !dbg !58
  %cond4 = trunc i64 %call3 to i1, !dbg !58
  br i1 %cond4, label %then5, label %else6, !dbg !58

then5:                                            ; preds = %merge
  ret i64 0, !dbg !59

else6:                                            ; preds = %merge
  br label %merge7, !dbg !59

merge7:                                           ; preds = %else6
  %path8 = load i64, ptr %path, align 8, !dbg !59, !tbaa !6
  %call9 = call i64 @is_fixture_file(i64 %path8), !dbg !59
  %cond10 = trunc i64 %call9 to i1, !dbg !59
  br i1 %cond10, label %then11, label %else12, !dbg !59

then11:                                           ; preds = %merge7
  ret i64 0, !dbg !60

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !60

merge13:                                          ; preds = %else12
  ret i64 1, !dbg !61
}

define i64 @classify_test_file(i64 %0) !dbg !62 {
entry:
  %path = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %path, align 8, !dbg !61
  %path1 = load i64, ptr %path, align 8, !dbg !61, !tbaa !6
  %call = call i64 @is_fixture_file(i64 %path1), !dbg !61
  %cond = trunc i64 %call to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i64 2, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %path2 = load i64, ptr %path, align 8, !dbg !63, !tbaa !6
  %call3 = call i64 @is_test_file(i64 %path2), !dbg !63
  %cond4 = trunc i64 %call3 to i1, !dbg !63
  br i1 %cond4, label %then5, label %else6, !dbg !63

then5:                                            ; preds = %merge
  ret i64 1, !dbg !64

else6:                                            ; preds = %merge
  br label %merge7, !dbg !64

merge7:                                           ; preds = %else6
  ret i64 0, !dbg !65
}

define i64 @matches_filter(i64 %0, i64 %1) !dbg !66 {
entry:
  %tc = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %tc, align 8, !dbg !65
  %filter = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %filter, align 8, !dbg !65
  %filter1 = load i64, ptr %filter, align 8, !dbg !65, !tbaa !6
  %s.ptr = inttoptr i64 %filter1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !65
  %name_pattern = load i64, ptr %field, align 8, !dbg !65
  %call = call i64 @len(i64 %name_pattern), !dbg !65
  %gt = icmp sgt i64 %call, 0, !dbg !65
  %gt.i64 = zext i1 %gt to i64, !dbg !65
  %cond = trunc i64 %gt.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  %tc2 = load i64, ptr %tc, align 8, !dbg !65, !tbaa !6
  %s.ptr3 = inttoptr i64 %tc2 to ptr, !dbg !65
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !65
  %name = load i64, ptr %field4, align 8, !dbg !65
  %filter5 = load i64, ptr %filter, align 8, !dbg !65, !tbaa !6
  %s.ptr6 = inttoptr i64 %filter5 to ptr, !dbg !65
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !65
  %name_pattern8 = load i64, ptr %field7, align 8, !dbg !65
  %call9 = call i64 @contains_substr(i64 %name, i64 %name_pattern8), !dbg !65
  %not.cmp = icmp eq i64 %call9, 0, !dbg !65
  %not = zext i1 %not.cmp to i64, !dbg !65
  %cond10 = trunc i64 %not to i1, !dbg !65
  br i1 %cond10, label %then11, label %else12, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else, %merge13
  %ifval = phi i64 [ 0, %merge13 ], [ 0, %else ], !dbg !69
  %filter14 = load i64, ptr %filter, align 8, !dbg !69, !tbaa !6
  %s.ptr15 = inttoptr i64 %filter14 to ptr, !dbg !69
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !69
  %file_pattern = load i64, ptr %field16, align 8, !dbg !69
  %call17 = call i64 @len(i64 %file_pattern), !dbg !69
  %gt18 = icmp sgt i64 %call17, 0, !dbg !69
  %gt.i6419 = zext i1 %gt18 to i64, !dbg !69
  %cond20 = trunc i64 %gt.i6419 to i1, !dbg !69
  br i1 %cond20, label %then21, label %else22, !dbg !69

then11:                                           ; preds = %then
  ret i64 0, !dbg !69

else12:                                           ; preds = %then
  br label %merge13, !dbg !69

merge13:                                          ; preds = %else12
  br label %merge, !dbg !69

then21:                                           ; preds = %merge
  %tc24 = load i64, ptr %tc, align 8, !dbg !69, !tbaa !6
  %s.ptr25 = inttoptr i64 %tc24 to ptr, !dbg !69
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !69
  %file_path = load i64, ptr %field26, align 8, !dbg !69
  %filter27 = load i64, ptr %filter, align 8, !dbg !69, !tbaa !6
  %s.ptr28 = inttoptr i64 %filter27 to ptr, !dbg !69
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !69
  %file_pattern30 = load i64, ptr %field29, align 8, !dbg !69
  %call31 = call i64 @contains_substr(i64 %file_path, i64 %file_pattern30), !dbg !69
  %not.cmp32 = icmp eq i64 %call31, 0, !dbg !69
  %not33 = zext i1 %not.cmp32 to i64, !dbg !69
  %cond34 = trunc i64 %not33 to i1, !dbg !69
  br i1 %cond34, label %then35, label %else36, !dbg !69

else22:                                           ; preds = %merge
  br label %merge23, !dbg !70

merge23:                                          ; preds = %else22, %merge37
  %ifval38 = phi i64 [ 0, %merge37 ], [ 0, %else22 ], !dbg !70
  %filter39 = load i64, ptr %filter, align 8, !dbg !70, !tbaa !6
  %s.ptr40 = inttoptr i64 %filter39 to ptr, !dbg !70
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !70
  %kind_filter = load i64, ptr %field41, align 8, !dbg !70
  %ge = icmp sge i64 %kind_filter, 0, !dbg !70
  %ge.i64 = zext i1 %ge to i64, !dbg !70
  %cond42 = trunc i64 %ge.i64 to i1, !dbg !70
  br i1 %cond42, label %then43, label %else44, !dbg !70

then35:                                           ; preds = %then21
  ret i64 0, !dbg !70

else36:                                           ; preds = %then21
  br label %merge37, !dbg !70

merge37:                                          ; preds = %else36
  br label %merge23, !dbg !70

then43:                                           ; preds = %merge23
  %tc46 = load i64, ptr %tc, align 8, !dbg !71, !tbaa !6
  %s.ptr47 = inttoptr i64 %tc46 to ptr, !dbg !71
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !71
  %kind = load i64, ptr %field48, align 8, !dbg !71
  %call49 = call i64 @test_kind_ordinal(i64 %kind), !dbg !71
  %kind_val = alloca i64, align 8, !dbg !71
  store i64 %call49, ptr %kind_val, align 8, !dbg !71
    #dbg_declare(ptr %kind_val, !68, !DIExpression(), !72)
  %filter50 = load i64, ptr %filter, align 8, !dbg !71, !tbaa !6
  %s.ptr51 = inttoptr i64 %filter50 to ptr, !dbg !71
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !71
  %kind_filter53 = load i64, ptr %field52, align 8, !dbg !71
  %eq = icmp eq i64 %call49, %kind_filter53, !dbg !71
  %eq.i64 = zext i1 %eq to i64, !dbg !71
  %cond54 = trunc i64 %eq.i64 to i1, !dbg !71
  br i1 %cond54, label %then55, label %else56, !dbg !71

else44:                                           ; preds = %merge23
  br label %merge45, !dbg !73

merge45:                                          ; preds = %else44
  ret i64 1, !dbg !74

then55:                                           ; preds = %then43
  ret i64 1, !dbg !75

else56:                                           ; preds = %then43
  br label %merge57, !dbg !75

merge57:                                          ; preds = %else56
  ret i64 0, !dbg !73
}

define internal i64 @test_kind_ordinal(i64 %0) !dbg !76 {
entry:
  %k = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %k, align 8, !dbg !77
  %k1 = load i64, ptr %k, align 8, !dbg !77, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !77
  store i64 0, ptr %match.res, align 8, !dbg !77
  %tag = and i64 %k1, 255, !dbg !77
  %match.cmp = icmp eq i64 %tag, 0, !dbg !77
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !77

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !79
  ret i64 %match.val, !dbg !79

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !80

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !80
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !80

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !81

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !81
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !81

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !79
}

define i64 @should_skip_test(i64 %0, i64 %1) !dbg !78 {
entry:
  %tc = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %tc, align 8, !dbg !74
  %filter = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %filter, align 8, !dbg !74
  %filter1 = load i64, ptr %filter, align 8, !dbg !74, !tbaa !6
  %s.ptr = inttoptr i64 %filter1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !74
  %skip_bench = load i64, ptr %field, align 8, !dbg !74
  %cond = trunc i64 %skip_bench to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  %tc2 = load i64, ptr %tc, align 8, !dbg !74, !tbaa !6
  %s.ptr3 = inttoptr i64 %tc2 to ptr, !dbg !74
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !74
  %flavor = load i64, ptr %field4, align 8, !dbg !74
  %eq = icmp eq i64 %flavor, 3, !dbg !74
  %eq.i64 = zext i1 %eq to i64, !dbg !74
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !74
  br i1 %cond5, label %then6, label %else7, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else, %merge8
  %ifval = phi i64 [ 0, %merge8 ], [ 0, %else ], !dbg !82
  %tc9 = load i64, ptr %tc, align 8, !dbg !82, !tbaa !6
  %filter10 = load i64, ptr %filter, align 8, !dbg !82, !tbaa !6
  %call = call i64 @matches_filter(i64 %tc9, i64 %filter10), !dbg !82
  %not.cmp = icmp eq i64 %call, 0, !dbg !82
  %not = zext i1 %not.cmp to i64, !dbg !82
  %cond11 = trunc i64 %not to i1, !dbg !82
  br i1 %cond11, label %then12, label %else13, !dbg !82

then6:                                            ; preds = %then
  ret i64 1, !dbg !82

else7:                                            ; preds = %then
  br label %merge8, !dbg !82

merge8:                                           ; preds = %else7
  br label %merge, !dbg !82

then12:                                           ; preds = %merge
  ret i64 1, !dbg !83

else13:                                           ; preds = %merge
  br label %merge14, !dbg !83

merge14:                                          ; preds = %else13
  ret i64 0, !dbg !77
}

define i64 @update_suite_stats(i64 %0, i64 %1) !dbg !84 {
entry:
  %suite = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %suite, align 8, !dbg !79
  %status = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %status, align 8, !dbg !79
  %suite1 = load i64, ptr %suite, align 8, !dbg !85, !tbaa !6
  %s.ptr = inttoptr i64 %suite1 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !85
  %test_count = load i64, ptr %field, align 8, !dbg !85
  %add = add i64 %test_count, 1, !dbg !85
  %suite2 = load i64, ptr %suite, align 8, !dbg !85, !tbaa !6
  %s.ptr3 = inttoptr i64 %suite2 to ptr, !dbg !85
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !85
  store i64 %add, ptr %field4, align 8, !dbg !85
  %status5 = load i64, ptr %status, align 8, !dbg !85, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !85
  store i64 0, ptr %match.res, align 8, !dbg !85
  %tag = and i64 %status5, 255, !dbg !85
  %match.cmp = icmp eq i64 %tag, 2, !dbg !85
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !85

match.end:                                        ; preds = %match.arm55, %match.arm45, %match.arm34, %match.arm23, %match.arm13, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !86
  ret i64 %match.val, !dbg !86

match.arm:                                        ; preds = %entry
  %suite6 = load i64, ptr %suite, align 8, !dbg !87, !tbaa !6
  %s.ptr7 = inttoptr i64 %suite6 to ptr, !dbg !87
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !87
  %passed = load i64, ptr %field8, align 8, !dbg !87
  %add9 = add i64 %passed, 1, !dbg !87
  %suite10 = load i64, ptr %suite, align 8, !dbg !87, !tbaa !6
  %s.ptr11 = inttoptr i64 %suite10 to ptr, !dbg !87
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !87
  store i64 %add9, ptr %field12, align 8, !dbg !87
  store i64 %add9, ptr %match.res, align 8, !dbg !87
  br label %match.end, !dbg !87

match.next:                                       ; preds = %entry
  %match.cmp14 = icmp eq i64 %tag, 3, !dbg !87
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !87

match.arm13:                                      ; preds = %match.next
  %suite16 = load i64, ptr %suite, align 8, !dbg !88, !tbaa !6
  %s.ptr17 = inttoptr i64 %suite16 to ptr, !dbg !88
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !88
  %failed = load i64, ptr %field18, align 8, !dbg !88
  %add19 = add i64 %failed, 1, !dbg !88
  %suite20 = load i64, ptr %suite, align 8, !dbg !88, !tbaa !6
  %s.ptr21 = inttoptr i64 %suite20 to ptr, !dbg !88
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 4, !dbg !88
  store i64 %add19, ptr %field22, align 8, !dbg !88
  store i64 %add19, ptr %match.res, align 8, !dbg !88
  br label %match.end, !dbg !88

match.next15:                                     ; preds = %match.next
  %match.cmp24 = icmp eq i64 %tag, 5, !dbg !88
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !88

match.arm23:                                      ; preds = %match.next15
  %suite26 = load i64, ptr %suite, align 8, !dbg !89, !tbaa !6
  %s.ptr27 = inttoptr i64 %suite26 to ptr, !dbg !89
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 4, !dbg !89
  %failed29 = load i64, ptr %field28, align 8, !dbg !89
  %add30 = add i64 %failed29, 1, !dbg !89
  %suite31 = load i64, ptr %suite, align 8, !dbg !89, !tbaa !6
  %s.ptr32 = inttoptr i64 %suite31 to ptr, !dbg !89
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 4, !dbg !89
  store i64 %add30, ptr %field33, align 8, !dbg !89
  store i64 %add30, ptr %match.res, align 8, !dbg !89
  br label %match.end, !dbg !89

match.next25:                                     ; preds = %match.next15
  %match.cmp35 = icmp eq i64 %tag, 6, !dbg !89
  br i1 %match.cmp35, label %match.arm34, label %match.next36, !dbg !89

match.arm34:                                      ; preds = %match.next25
  %suite37 = load i64, ptr %suite, align 8, !dbg !90, !tbaa !6
  %s.ptr38 = inttoptr i64 %suite37 to ptr, !dbg !90
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 4, !dbg !90
  %failed40 = load i64, ptr %field39, align 8, !dbg !90
  %add41 = add i64 %failed40, 1, !dbg !90
  %suite42 = load i64, ptr %suite, align 8, !dbg !90, !tbaa !6
  %s.ptr43 = inttoptr i64 %suite42 to ptr, !dbg !90
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 4, !dbg !90
  store i64 %add41, ptr %field44, align 8, !dbg !90
  store i64 %add41, ptr %match.res, align 8, !dbg !90
  br label %match.end, !dbg !90

match.next36:                                     ; preds = %match.next25
  %match.cmp46 = icmp eq i64 %tag, 4, !dbg !90
  br i1 %match.cmp46, label %match.arm45, label %match.next47, !dbg !90

match.arm45:                                      ; preds = %match.next36
  %suite48 = load i64, ptr %suite, align 8, !dbg !86, !tbaa !6
  %s.ptr49 = inttoptr i64 %suite48 to ptr, !dbg !86
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 5, !dbg !86
  %skipped = load i64, ptr %field50, align 8, !dbg !86
  %add51 = add i64 %skipped, 1, !dbg !86
  %suite52 = load i64, ptr %suite, align 8, !dbg !86, !tbaa !6
  %s.ptr53 = inttoptr i64 %suite52 to ptr, !dbg !86
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 5, !dbg !86
  store i64 %add51, ptr %field54, align 8, !dbg !86
  store i64 %add51, ptr %match.res, align 8, !dbg !86
  br label %match.end, !dbg !86

match.next47:                                     ; preds = %match.next36
  br label %match.arm55, !dbg !86

match.arm55:                                      ; preds = %match.next47
  br label %match.end, !dbg !86
}

define i64 @suite_passed(i64 %0) !dbg !91 {
entry:
  %suite = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %suite, align 8, !dbg !86
  %suite1 = load i64, ptr %suite, align 8, !dbg !92, !tbaa !6
  %s.ptr = inttoptr i64 %suite1 to ptr, !dbg !92
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !92
  %failed = load i64, ptr %field, align 8, !dbg !92
  %eq = icmp eq i64 %failed, 0, !dbg !92
  %eq.i64 = zext i1 %eq to i64, !dbg !92
  ret i64 %eq.i64, !dbg !92
}

define i64 @suite_summary(i64 %0) !dbg !93 {
entry:
  %suite = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %suite, align 8, !dbg !92
  %suite1 = load i64, ptr %suite, align 8, !dbg !94, !tbaa !6
  %s.ptr = inttoptr i64 %suite1 to ptr, !dbg !94
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !94
  %passed = load i64, ptr %field, align 8, !dbg !94
  %istr = call i64 @__vela_i64_to_string(i64 %passed), !dbg !94
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr), !dbg !94
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !94
  %suite3 = load i64, ptr %suite, align 8, !dbg !94, !tbaa !6
  %s.ptr4 = inttoptr i64 %suite3 to ptr, !dbg !94
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !94
  %failed = load i64, ptr %field5, align 8, !dbg !94
  %istr6 = call i64 @__vela_i64_to_string(i64 %failed), !dbg !94
  %concat7 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr6), !dbg !94
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !94
  %suite9 = load i64, ptr %suite, align 8, !dbg !94, !tbaa !6
  %s.ptr10 = inttoptr i64 %suite9 to ptr, !dbg !94
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 5, !dbg !94
  %skipped = load i64, ptr %field11, align 8, !dbg !94
  %istr12 = call i64 @__vela_i64_to_string(i64 %skipped), !dbg !94
  %concat13 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr12), !dbg !94
  ret i64 %concat13, !dbg !94
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @default_timeout_ms() !dbg !95 {
entry:
  ret i64 30000, !dbg !96
}

define i64 @max_parallel_tests() !dbg !97 {
entry:
  ret i64 8, !dbg !98
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/test_runner/runner.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_test_case", linkageName: "new_test_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 62, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "new_test_filter", linkageName: "new_test_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 77, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "new_test_suite", linkageName: "new_test_suite", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 87, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "test_kind_name", linkageName: "test_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 104, column: 35, scope: !14)
!16 = !DILocation(line: 102, column: 34, scope: !14)
!17 = !DILocation(line: 103, column: 33, scope: !14)
!18 = distinct !DISubprogram(name: "test_status_name", linkageName: "test_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 116, column: 38, scope: !18)
!20 = !DILocation(line: 110, column: 37, scope: !18)
!21 = !DILocation(line: 111, column: 37, scope: !18)
!22 = !DILocation(line: 112, column: 36, scope: !18)
!23 = !DILocation(line: 113, column: 36, scope: !18)
!24 = !DILocation(line: 114, column: 37, scope: !18)
!25 = !DILocation(line: 115, column: 38, scope: !18)
!26 = distinct !DISubprogram(name: "test_flavor_name", linkageName: "test_flavor_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 121, column: 22, scope: !26)
!28 = !DILocation(line: 122, column: 22, scope: !26)
!29 = !DILocation(line: 123, column: 22, scope: !26)
!30 = !DILocation(line: 124, column: 5, scope: !26)
!31 = distinct !DISubprogram(name: "ends_with", linkageName: "ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !32)
!32 = !{!33}
!33 = !DILocalVariable(name: "start", scope: !31, file: !1, line: 131, type: !34)
!34 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!35 = !DILocation(line: 130, column: 33, scope: !31)
!36 = !DILocation(line: 131, column: 5, scope: !31)
!37 = !DILocation(line: 131, scope: !31)
!38 = !DILocation(line: 132, column: 5, scope: !31)
!39 = distinct !DISubprogram(name: "contains_substr", linkageName: "contains_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42}
!41 = !DILocalVariable(name: "limit", scope: !39, file: !1, line: 138, type: !34)
!42 = !DILocalVariable(name: "i", scope: !39, file: !1, line: 139, type: !34)
!43 = !DILocation(line: 136, column: 28, scope: !39)
!44 = !DILocation(line: 137, column: 40, scope: !39)
!45 = !DILocation(line: 138, column: 5, scope: !39)
!46 = !DILocation(line: 138, scope: !39)
!47 = !DILocation(line: 139, column: 5, scope: !39)
!48 = !DILocation(line: 139, scope: !39)
!49 = !DILocation(line: 140, column: 5, scope: !39)
!50 = !DILocation(line: 146, column: 5, scope: !39)
!51 = !DILocation(line: 142, column: 13, scope: !39)
!52 = !DILocation(line: 144, column: 11, scope: !39)
!53 = distinct !DISubprogram(name: "is_test_file", linkageName: "is_test_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 152, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "is_fixture_file", linkageName: "is_fixture_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 156, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "is_source_file", linkageName: "is_source_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 160, column: 37, scope: !57)
!59 = !DILocation(line: 161, column: 29, scope: !57)
!60 = !DILocation(line: 162, column: 32, scope: !57)
!61 = !DILocation(line: 163, column: 5, scope: !57)
!62 = distinct !DISubprogram(name: "classify_test_file", linkageName: "classify_test_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 167, column: 32, scope: !62)
!64 = !DILocation(line: 168, column: 29, scope: !62)
!65 = !DILocation(line: 169, column: 5, scope: !62)
!66 = distinct !DISubprogram(name: "matches_filter", linkageName: "matches_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68}
!68 = !DILocalVariable(name: "kind_val", scope: !66, file: !1, line: 186, type: !34)
!69 = !DILocation(line: 177, column: 13, scope: !66)
!70 = !DILocation(line: 182, column: 13, scope: !66)
!71 = !DILocation(line: 186, column: 9, scope: !66)
!72 = !DILocation(line: 186, scope: !66)
!73 = !DILocation(line: 188, column: 9, scope: !66)
!74 = !DILocation(line: 190, column: 5, scope: !66)
!75 = !DILocation(line: 187, column: 45, scope: !66)
!76 = distinct !DISubprogram(name: "test_kind_ordinal", linkageName: "test_kind_ordinal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 200, column: 5, scope: !78)
!78 = distinct !DISubprogram(name: "should_skip_test", linkageName: "should_skip_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 207, column: 35, scope: !76)
!80 = !DILocation(line: 205, column: 34, scope: !76)
!81 = !DILocation(line: 206, column: 33, scope: !76)
!82 = !DILocation(line: 195, column: 29, scope: !78)
!83 = !DILocation(line: 198, column: 9, scope: !78)
!84 = distinct !DISubprogram(name: "update_suite_stats", linkageName: "update_suite_stats", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 214, column: 22, scope: !84)
!86 = !DILocation(line: 220, column: 51, scope: !84)
!87 = !DILocation(line: 216, column: 49, scope: !84)
!88 = !DILocation(line: 217, column: 49, scope: !84)
!89 = !DILocation(line: 218, column: 51, scope: !84)
!90 = !DILocation(line: 219, column: 51, scope: !84)
!91 = distinct !DISubprogram(name: "suite_passed", linkageName: "suite_passed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 226, column: 5, scope: !91)
!93 = distinct !DISubprogram(name: "suite_summary", linkageName: "suite_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 230, column: 5, scope: !93)
!95 = distinct !DISubprogram(name: "default_timeout_ms", linkageName: "default_timeout_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 236, column: 5, scope: !95)
!97 = distinct !DISubprogram(name: "max_parallel_tests", linkageName: "max_parallel_tests", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 240, column: 5, scope: !97)
