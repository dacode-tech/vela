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

declare void @println(ptr)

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

define i64 @TestCase.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TestCase.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_file_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %file_path = load i64, ptr %f.ptr, align 8
  ret i64 %file_path
}

define i64 @TestCase.__field_set_file_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @TestCase.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @TestCase.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_flavor(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %flavor = load i64, ptr %f.ptr, align 8
  ret i64 %flavor
}

define i64 @TestCase.__field_set_flavor(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_status(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %status = load i64, ptr %f.ptr, align 8
  ret i64 %status
}

define i64 @TestCase.__field_set_status(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_duration_us(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %duration_us = load i64, ptr %f.ptr, align 8
  ret i64 %duration_us
}

define i64 @TestCase.__field_set_duration_us(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_error_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %error_message = load i64, ptr %f.ptr, align 8
  ret i64 %error_message
}

define i64 @TestCase.__field_set_error_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_is_async(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %is_async = load i64, ptr %f.ptr, align 8
  ret i64 %is_async
}

define i64 @TestCase.__field_set_is_async(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestCase.__field_get_has_setup(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %has_setup = load i64, ptr %f.ptr, align 8
  ret i64 %has_setup
}

define i64 @TestCase.__field_set_has_setup(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_name_pattern(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name_pattern = load i64, ptr %f.ptr, align 8
  ret i64 %name_pattern
}

define i64 @TestFilter.__field_set_name_pattern(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_file_pattern(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %file_pattern = load i64, ptr %f.ptr, align 8
  ret i64 %file_pattern
}

define i64 @TestFilter.__field_set_file_pattern(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_kind_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %kind_filter = load i64, ptr %f.ptr, align 8
  ret i64 %kind_filter
}

define i64 @TestFilter.__field_set_kind_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_skip_bench(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %skip_bench = load i64, ptr %f.ptr, align 8
  ret i64 %skip_bench
}

define i64 @TestFilter.__field_set_skip_bench(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestFilter.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %timeout_ms = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_ms
}

define i64 @TestFilter.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TestSuite.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_tests(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %tests = load i64, ptr %f.ptr, align 8
  ret i64 %tests
}

define i64 @TestSuite.__field_set_tests(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_test_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %test_count = load i64, ptr %f.ptr, align 8
  ret i64 %test_count
}

define i64 @TestSuite.__field_set_test_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_passed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %passed = load i64, ptr %f.ptr, align 8
  ret i64 %passed
}

define i64 @TestSuite.__field_set_passed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_failed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %failed = load i64, ptr %f.ptr, align 8
  ret i64 %failed
}

define i64 @TestSuite.__field_set_failed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_skipped(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %skipped = load i64, ptr %f.ptr, align 8
  ret i64 %skipped
}

define i64 @TestSuite.__field_set_skipped(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestSuite.__field_get_total_duration_us(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %total_duration_us = load i64, ptr %f.ptr, align 8
  ret i64 %total_duration_us
}

define i64 @TestSuite.__field_set_total_duration_us(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_test_case(ptr %0, ptr %1, i64 %2) !dbg !2 {
entry:
  %name = alloca ptr, align 8
  store ptr %0, ptr %name, align 8
  %file_path = alloca ptr, align 8
  store ptr %1, ptr %file_path, align 8
  %line = alloca i64, align 8
  store i64 %2, ptr %line, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load ptr, ptr %name, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %v.i64, ptr %field, align 8, !dbg !5
  %file_path2 = load ptr, ptr %file_path, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %file_path2 to i64, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %v.i643, ptr %field4, align 8, !dbg !5
  %line5 = load i64, ptr %line, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %line5, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field7, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field8, align 8, !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 0, ptr %field9, align 8, !dbg !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field10, align 8, !dbg !5
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 0, ptr %field12, align 8, !dbg !5
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !5
  store i64 0, ptr %field13, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @new_test_filter() !dbg !6 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !7
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 -1, ptr %field2, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 1, ptr %field3, align 8, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 30000, ptr %field4, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @new_test_suite(ptr %0) !dbg !8 {
entry:
  %name = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %name, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %name1 = load ptr, ptr %name, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 %v.i64, ptr %field, align 8, !dbg !9
  %call = call i64 @List.new(), !dbg !9
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 %call, ptr %field2, align 8, !dbg !9
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 0, ptr %field3, align 8, !dbg !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 0, ptr %field4, align 8, !dbg !9
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !9
  store i64 0, ptr %field5, align 8, !dbg !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !9
  store i64 0, ptr %field6, align 8, !dbg !9
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !9
  store i64 0, ptr %field7, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

declare i64 @List.new()

define ptr @test_kind_name(i64 %0) !dbg !10 {
entry:
  %k = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %k, align 8, !dbg !9
  %k1 = load i64, ptr %k, align 8, !dbg !9
  %match.res = alloca i64, align 8, !dbg !9
  store i64 0, ptr %match.res, align 8, !dbg !9
  %tag = and i64 %k1, 255, !dbg !9
  %match.cmp = icmp eq i64 %tag, 0, !dbg !9
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !9

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !11
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !12

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !12
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !12

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !13

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !13
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !13

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !11
}

define ptr @test_status_name(i64 %0) !dbg !14 {
entry:
  %s = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %s, align 8, !dbg !11
  %s1 = load i64, ptr %s, align 8, !dbg !11
  %match.res = alloca i64, align 8, !dbg !11
  store i64 0, ptr %match.res, align 8, !dbg !11
  %tag = and i64 %s1, 255, !dbg !11
  %match.cmp = icmp eq i64 %tag, 0, !dbg !11
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !11

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !15
  ret ptr %ret.ptr, !dbg !15

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !18
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !18

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !19
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !19

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !20
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !20

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !21
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !21

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !15
}

define ptr @test_flavor_name(i64 %0) !dbg !22 {
entry:
  %flavor = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %flavor, align 8, !dbg !15
  %flavor1 = load i64, ptr %flavor, align 8, !dbg !15
  %eq = icmp eq i64 %flavor1, 1, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %flavor2 = load i64, ptr %flavor, align 8, !dbg !23
  %eq3 = icmp eq i64 %flavor2, 2, !dbg !23
  %eq.i644 = zext i1 %eq3 to i64, !dbg !23
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !23
  br i1 %cond5, label %then6, label %else7, !dbg !23

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !24

else7:                                            ; preds = %merge
  br label %merge8, !dbg !24

merge8:                                           ; preds = %else7
  %flavor9 = load i64, ptr %flavor, align 8, !dbg !24
  %eq10 = icmp eq i64 %flavor9, 3, !dbg !24
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !24
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !24
  br i1 %cond12, label %then13, label %else14, !dbg !24

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !25

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !25

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !26
}

define internal i1 @ends_with(ptr %0, ptr %1) !dbg !27 {
entry:
  %s = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %s, align 8, !dbg !26
  %suffix = alloca ptr, align 8, !dbg !26
  store ptr %1, ptr %suffix, align 8, !dbg !26
  %s1 = load ptr, ptr %s, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !26
  %call = call i64 @len(i64 %v.i64), !dbg !26
  %suffix2 = load ptr, ptr %suffix, align 8, !dbg !26
  %v.i643 = ptrtoint ptr %suffix2 to i64, !dbg !26
  %call4 = call i64 @len(i64 %v.i643), !dbg !26
  %lt = icmp slt i64 %call, %call4, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  ret i1 false, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %s5 = load ptr, ptr %s, align 8, !dbg !32
  %v.i646 = ptrtoint ptr %s5 to i64, !dbg !32
  %call7 = call i64 @len(i64 %v.i646), !dbg !32
  %suffix8 = load ptr, ptr %suffix, align 8, !dbg !32
  %v.i649 = ptrtoint ptr %suffix8 to i64, !dbg !32
  %call10 = call i64 @len(i64 %v.i649), !dbg !32
  %sub = sub i64 %call7, %call10, !dbg !32
  %start = alloca i64, align 8, !dbg !32
  store i64 %sub, ptr %start, align 8, !dbg !32
    #dbg_declare(ptr %start, !29, !DIExpression(), !33)
  %s11 = load ptr, ptr %s, align 8, !dbg !34
  %v.i6412 = ptrtoint ptr %s11 to i64, !dbg !34
  %s13 = load ptr, ptr %s, align 8, !dbg !34
  %v.i6414 = ptrtoint ptr %s13 to i64, !dbg !34
  %call15 = call i64 @len(i64 %v.i6414), !dbg !34
  %call16 = call ptr @slice(i64 %v.i6412, i64 %sub, i64 %call15), !dbg !34
  %r.i64 = ptrtoint ptr %call16 to i64, !dbg !34
  %suffix17 = load ptr, ptr %suffix, align 8, !dbg !34
  %v.i6418 = ptrtoint ptr %suffix17 to i64, !dbg !34
  %streq = call i64 @str_eq(i64 %r.i64, i64 %v.i6418), !dbg !34
  %r.i1 = trunc i64 %streq to i1, !dbg !34
  ret i1 %r.i1, !dbg !34
}

declare i64 @len(ptr)

declare ptr @slice(ptr, i64, i64)

declare i64 @str_eq(ptr, ptr)

define internal i1 @contains_substr(ptr %0, ptr %1) !dbg !35 {
entry:
  %haystack = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %haystack, align 8, !dbg !34
  %needle = alloca ptr, align 8, !dbg !34
  store ptr %1, ptr %needle, align 8, !dbg !34
  %needle1 = load ptr, ptr %needle, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %needle1 to i64, !dbg !34
  %call = call i64 @len(i64 %v.i64), !dbg !34
  %eq = icmp eq i64 %call, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i1 true, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %haystack2 = load ptr, ptr %haystack, align 8, !dbg !39
  %v.i643 = ptrtoint ptr %haystack2 to i64, !dbg !39
  %call4 = call i64 @len(i64 %v.i643), !dbg !39
  %needle5 = load ptr, ptr %needle, align 8, !dbg !39
  %v.i646 = ptrtoint ptr %needle5 to i64, !dbg !39
  %call7 = call i64 @len(i64 %v.i646), !dbg !39
  %lt = icmp slt i64 %call4, %call7, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond8, label %then9, label %else10, !dbg !39

then9:                                            ; preds = %merge
  ret i1 false, !dbg !40

else10:                                           ; preds = %merge
  br label %merge11, !dbg !40

merge11:                                          ; preds = %else10
  %haystack12 = load ptr, ptr %haystack, align 8, !dbg !41
  %v.i6413 = ptrtoint ptr %haystack12 to i64, !dbg !41
  %call14 = call i64 @len(i64 %v.i6413), !dbg !41
  %needle15 = load ptr, ptr %needle, align 8, !dbg !41
  %v.i6416 = ptrtoint ptr %needle15 to i64, !dbg !41
  %call17 = call i64 @len(i64 %v.i6416), !dbg !41
  %sub = sub i64 %call14, %call17, !dbg !41
  %add = add i64 %sub, 1, !dbg !41
  %limit = alloca i64, align 8, !dbg !41
  store i64 %add, ptr %limit, align 8, !dbg !41
    #dbg_declare(ptr %limit, !37, !DIExpression(), !42)
  %i = alloca i64, align 8, !dbg !43
  store i64 0, ptr %i, align 8, !dbg !43
    #dbg_declare(ptr %i, !38, !DIExpression(), !44)
  br label %while.cond, !dbg !45

while.cond:                                       ; preds = %merge36, %merge11
  %i18 = load i64, ptr %i, align 8, !dbg !45
  %lt19 = icmp slt i64 %i18, %add, !dbg !45
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !45
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !45
  br i1 %cond21, label %while.body, label %while.end, !dbg !45

while.body:                                       ; preds = %while.cond
  %haystack22 = load ptr, ptr %haystack, align 8, !dbg !45
  %v.i6423 = ptrtoint ptr %haystack22 to i64, !dbg !45
  %i24 = load i64, ptr %i, align 8, !dbg !45
  %i25 = load i64, ptr %i, align 8, !dbg !45
  %needle26 = load ptr, ptr %needle, align 8, !dbg !45
  %v.i6427 = ptrtoint ptr %needle26 to i64, !dbg !45
  %call28 = call i64 @len(i64 %v.i6427), !dbg !45
  %add29 = add i64 %i25, %call28, !dbg !45
  %call30 = call ptr @slice(i64 %v.i6423, i64 %i24, i64 %add29), !dbg !45
  %r.i64 = ptrtoint ptr %call30 to i64, !dbg !45
  %needle31 = load ptr, ptr %needle, align 8, !dbg !45
  %v.i6432 = ptrtoint ptr %needle31 to i64, !dbg !45
  %streq = call i64 @str_eq(i64 %r.i64, i64 %v.i6432), !dbg !45
  %cond33 = trunc i64 %streq to i1, !dbg !45
  br i1 %cond33, label %then34, label %else35, !dbg !45

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !46

then34:                                           ; preds = %while.body
  ret i1 true, !dbg !47

else35:                                           ; preds = %while.body
  br label %merge36, !dbg !47

merge36:                                          ; preds = %else35
  %i37 = load i64, ptr %i, align 8, !dbg !48
  %add38 = add i64 %i37, 1, !dbg !48
  store i64 %add38, ptr %i, align 8, !dbg !48
  br label %while.cond, !dbg !48
}

define i1 @is_test_file(ptr %0) !dbg !49 {
entry:
  %path = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %path, align 8, !dbg !46
  %path1 = load ptr, ptr %path, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !50
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !50
  %call = call i1 @ends_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !50
  %p.i64 = zext i1 %call to i64, !dbg !50
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !50
  ret i1 %r.i1, !dbg !50
}

define i1 @is_fixture_file(ptr %0) !dbg !51 {
entry:
  %path = alloca ptr, align 8, !dbg !50
  store ptr %0, ptr %path, align 8, !dbg !50
  %path1 = load ptr, ptr %path, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !52
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %call = call i1 @ends_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !52
  %p.i64 = zext i1 %call to i64, !dbg !52
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !52
  ret i1 %r.i1, !dbg !52
}

define i1 @is_source_file(ptr %0) !dbg !53 {
entry:
  %path = alloca ptr, align 8, !dbg !52
  store ptr %0, ptr %path, align 8, !dbg !52
  %path1 = load ptr, ptr %path, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !52
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %call = call i1 @ends_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !52
  %p.i64 = zext i1 %call to i64, !dbg !52
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !52
  %not = zext i1 %not.cmp to i64, !dbg !52
  %cond = trunc i64 %not to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i1 false, !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %path2 = load ptr, ptr %path, align 8, !dbg !54
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !54
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !54
  %call5 = call i1 @is_test_file(ptr %a.ptr4), !dbg !54
  %p.i646 = zext i1 %call5 to i64, !dbg !54
  %cond7 = trunc i64 %p.i646 to i1, !dbg !54
  br i1 %cond7, label %then8, label %else9, !dbg !54

then8:                                            ; preds = %merge
  ret i1 false, !dbg !55

else9:                                            ; preds = %merge
  br label %merge10, !dbg !55

merge10:                                          ; preds = %else9
  %path11 = load ptr, ptr %path, align 8, !dbg !55
  %v.i6412 = ptrtoint ptr %path11 to i64, !dbg !55
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !55
  %call14 = call i1 @is_fixture_file(ptr %a.ptr13), !dbg !55
  %p.i6415 = zext i1 %call14 to i64, !dbg !55
  %cond16 = trunc i64 %p.i6415 to i1, !dbg !55
  br i1 %cond16, label %then17, label %else18, !dbg !55

then17:                                           ; preds = %merge10
  ret i1 false, !dbg !56

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !56

merge19:                                          ; preds = %else18
  ret i1 true, !dbg !57
}

define i64 @classify_test_file(ptr %0) !dbg !58 {
entry:
  %path = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %path, align 8, !dbg !57
  %path1 = load ptr, ptr %path, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !57
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !57
  %call = call i1 @is_fixture_file(ptr %a.ptr), !dbg !57
  %p.i64 = zext i1 %call to i64, !dbg !57
  %cond = trunc i64 %p.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  ret i64 2, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  %path2 = load ptr, ptr %path, align 8, !dbg !59
  %v.i643 = ptrtoint ptr %path2 to i64, !dbg !59
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !59
  %call5 = call i1 @is_test_file(ptr %a.ptr4), !dbg !59
  %p.i646 = zext i1 %call5 to i64, !dbg !59
  %cond7 = trunc i64 %p.i646 to i1, !dbg !59
  br i1 %cond7, label %then8, label %else9, !dbg !59

then8:                                            ; preds = %merge
  ret i64 1, !dbg !60

else9:                                            ; preds = %merge
  br label %merge10, !dbg !60

merge10:                                          ; preds = %else9
  ret i64 0, !dbg !61
}

define i1 @matches_filter(ptr %0, ptr %1) !dbg !62 {
entry:
  %tc = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %tc, align 8, !dbg !61
  %filter = alloca ptr, align 8, !dbg !61
  store ptr %1, ptr %filter, align 8, !dbg !61
  %filter1 = load ptr, ptr %filter, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %filter1 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !61
  %name_pattern = load i64, ptr %field, align 8, !dbg !61
  %call = call i64 @len(i64 %name_pattern), !dbg !61
  %gt = icmp sgt i64 %call, 0, !dbg !61
  %gt.i64 = zext i1 %gt to i64, !dbg !61
  %cond = trunc i64 %gt.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  %tc2 = load ptr, ptr %tc, align 8, !dbg !61
  %v.i643 = ptrtoint ptr %tc2 to i64, !dbg !61
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !61
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !61
  %name = load i64, ptr %field5, align 8, !dbg !61
  %filter6 = load ptr, ptr %filter, align 8, !dbg !61
  %v.i647 = ptrtoint ptr %filter6 to i64, !dbg !61
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !61
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !61
  %name_pattern10 = load i64, ptr %field9, align 8, !dbg !61
  %a.ptr = inttoptr i64 %name to ptr, !dbg !61
  %a.ptr11 = inttoptr i64 %name_pattern10 to ptr, !dbg !61
  %call12 = call i1 @contains_substr(ptr %a.ptr, ptr %a.ptr11), !dbg !61
  %p.i64 = zext i1 %call12 to i64, !dbg !61
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !61
  %not = zext i1 %not.cmp to i64, !dbg !61
  %cond13 = trunc i64 %not to i1, !dbg !61
  br i1 %cond13, label %then14, label %else15, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else, %merge16
  %ifval = phi i64 [ 0, %merge16 ], [ 0, %else ], !dbg !65
  %filter17 = load ptr, ptr %filter, align 8, !dbg !65
  %v.i6418 = ptrtoint ptr %filter17 to i64, !dbg !65
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !65
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !65
  %file_pattern = load i64, ptr %field20, align 8, !dbg !65
  %call21 = call i64 @len(i64 %file_pattern), !dbg !65
  %gt22 = icmp sgt i64 %call21, 0, !dbg !65
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !65
  %cond24 = trunc i64 %gt.i6423 to i1, !dbg !65
  br i1 %cond24, label %then25, label %else26, !dbg !65

then14:                                           ; preds = %then
  ret i1 false, !dbg !65

else15:                                           ; preds = %then
  br label %merge16, !dbg !65

merge16:                                          ; preds = %else15
  br label %merge, !dbg !65

then25:                                           ; preds = %merge
  %tc28 = load ptr, ptr %tc, align 8, !dbg !65
  %v.i6429 = ptrtoint ptr %tc28 to i64, !dbg !65
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !65
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !65
  %file_path = load i64, ptr %field31, align 8, !dbg !65
  %filter32 = load ptr, ptr %filter, align 8, !dbg !65
  %v.i6433 = ptrtoint ptr %filter32 to i64, !dbg !65
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !65
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !65
  %file_pattern36 = load i64, ptr %field35, align 8, !dbg !65
  %a.ptr37 = inttoptr i64 %file_path to ptr, !dbg !65
  %a.ptr38 = inttoptr i64 %file_pattern36 to ptr, !dbg !65
  %call39 = call i1 @contains_substr(ptr %a.ptr37, ptr %a.ptr38), !dbg !65
  %p.i6440 = zext i1 %call39 to i64, !dbg !65
  %not.cmp41 = icmp eq i64 %p.i6440, 0, !dbg !65
  %not42 = zext i1 %not.cmp41 to i64, !dbg !65
  %cond43 = trunc i64 %not42 to i1, !dbg !65
  br i1 %cond43, label %then44, label %else45, !dbg !65

else26:                                           ; preds = %merge
  br label %merge27, !dbg !66

merge27:                                          ; preds = %else26, %merge46
  %ifval47 = phi i64 [ 0, %merge46 ], [ 0, %else26 ], !dbg !66
  %filter48 = load ptr, ptr %filter, align 8, !dbg !66
  %v.i6449 = ptrtoint ptr %filter48 to i64, !dbg !66
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !66
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !66
  %kind_filter = load i64, ptr %field51, align 8, !dbg !66
  %ge = icmp sge i64 %kind_filter, 0, !dbg !66
  %ge.i64 = zext i1 %ge to i64, !dbg !66
  %cond52 = trunc i64 %ge.i64 to i1, !dbg !66
  br i1 %cond52, label %then53, label %else54, !dbg !66

then44:                                           ; preds = %then25
  ret i1 false, !dbg !66

else45:                                           ; preds = %then25
  br label %merge46, !dbg !66

merge46:                                          ; preds = %else45
  br label %merge27, !dbg !66

then53:                                           ; preds = %merge27
  %tc56 = load ptr, ptr %tc, align 8, !dbg !67
  %v.i6457 = ptrtoint ptr %tc56 to i64, !dbg !67
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !67
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 3, !dbg !67
  %kind = load i64, ptr %field59, align 8, !dbg !67
  %a.ptr60 = inttoptr i64 %kind to ptr, !dbg !67
  %call61 = call i64 @test_kind_ordinal(ptr %a.ptr60), !dbg !67
  %kind_val = alloca i64, align 8, !dbg !67
  store i64 %call61, ptr %kind_val, align 8, !dbg !67
    #dbg_declare(ptr %kind_val, !64, !DIExpression(), !68)
  %filter62 = load ptr, ptr %filter, align 8, !dbg !67
  %v.i6463 = ptrtoint ptr %filter62 to i64, !dbg !67
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !67
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !67
  %kind_filter66 = load i64, ptr %field65, align 8, !dbg !67
  %eq = icmp eq i64 %call61, %kind_filter66, !dbg !67
  %eq.i64 = zext i1 %eq to i64, !dbg !67
  %cond67 = trunc i64 %eq.i64 to i1, !dbg !67
  br i1 %cond67, label %then68, label %else69, !dbg !67

else54:                                           ; preds = %merge27
  br label %merge55, !dbg !69

merge55:                                          ; preds = %else54
  ret i1 true, !dbg !70

then68:                                           ; preds = %then53
  ret i1 true, !dbg !71

else69:                                           ; preds = %then53
  br label %merge70, !dbg !71

merge70:                                          ; preds = %else69
  ret i1 false, !dbg !69
}

define internal i64 @test_kind_ordinal(i64 %0) !dbg !72 {
entry:
  %k = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %k, align 8, !dbg !73
  %k1 = load i64, ptr %k, align 8, !dbg !73
  %match.res = alloca i64, align 8, !dbg !73
  store i64 0, ptr %match.res, align 8, !dbg !73
  %tag = and i64 %k1, 255, !dbg !73
  %match.cmp = icmp eq i64 %tag, 0, !dbg !73
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !73

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !75
  ret i64 %match.val, !dbg !75

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !76

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !76
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !76

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !77

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !77
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !77

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !75
}

define i1 @should_skip_test(ptr %0, ptr %1) !dbg !74 {
entry:
  %tc = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %tc, align 8, !dbg !70
  %filter = alloca ptr, align 8, !dbg !70
  store ptr %1, ptr %filter, align 8, !dbg !70
  %filter1 = load ptr, ptr %filter, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %filter1 to i64, !dbg !70
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !70
  %skip_bench = load i64, ptr %field, align 8, !dbg !70
  %cond = trunc i64 %skip_bench to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  %tc2 = load ptr, ptr %tc, align 8, !dbg !70
  %v.i643 = ptrtoint ptr %tc2 to i64, !dbg !70
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !70
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !70
  %flavor = load i64, ptr %field5, align 8, !dbg !70
  %eq = icmp eq i64 %flavor, 3, !dbg !70
  %eq.i64 = zext i1 %eq to i64, !dbg !70
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !70
  br i1 %cond6, label %then7, label %else8, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !78
  %tc10 = load ptr, ptr %tc, align 8, !dbg !78
  %v.i6411 = ptrtoint ptr %tc10 to i64, !dbg !78
  %filter12 = load ptr, ptr %filter, align 8, !dbg !78
  %v.i6413 = ptrtoint ptr %filter12 to i64, !dbg !78
  %a.ptr = inttoptr i64 %v.i6411 to ptr, !dbg !78
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !78
  %call = call i1 @matches_filter(ptr %a.ptr, ptr %a.ptr14), !dbg !78
  %p.i64 = zext i1 %call to i64, !dbg !78
  %not.cmp = icmp eq i64 %p.i64, 0, !dbg !78
  %not = zext i1 %not.cmp to i64, !dbg !78
  %cond15 = trunc i64 %not to i1, !dbg !78
  br i1 %cond15, label %then16, label %else17, !dbg !78

then7:                                            ; preds = %then
  ret i1 true, !dbg !78

else8:                                            ; preds = %then
  br label %merge9, !dbg !78

merge9:                                           ; preds = %else8
  br label %merge, !dbg !78

then16:                                           ; preds = %merge
  ret i1 true, !dbg !79

else17:                                           ; preds = %merge
  br label %merge18, !dbg !79

merge18:                                          ; preds = %else17
  ret i1 false, !dbg !73
}

define void @update_suite_stats(ptr %0, i64 %1) !dbg !80 {
entry:
  %suite = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %suite, align 8, !dbg !75
  %status = alloca i64, align 8, !dbg !75
  store i64 %1, ptr %status, align 8, !dbg !75
  %suite1 = load ptr, ptr %suite, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %suite1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !81
  %test_count = load i64, ptr %field, align 8, !dbg !81
  %add = add i64 %test_count, 1, !dbg !81
  %suite2 = load ptr, ptr %suite, align 8, !dbg !81
  %v.i643 = ptrtoint ptr %suite2 to i64, !dbg !81
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !81
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !81
  store i64 %add, ptr %field5, align 8, !dbg !81
  %status6 = load i64, ptr %status, align 8, !dbg !81
  %match.res = alloca i64, align 8, !dbg !81
  store i64 0, ptr %match.res, align 8, !dbg !81
  %tag = and i64 %status6, 255, !dbg !81
  %match.cmp = icmp eq i64 %tag, 2, !dbg !81
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !81

match.end:                                        ; preds = %match.arm66, %match.arm54, %match.arm41, %match.arm28, %match.arm16, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !82
  ret void, !dbg !82

match.arm:                                        ; preds = %entry
  %suite7 = load ptr, ptr %suite, align 8, !dbg !83
  %v.i648 = ptrtoint ptr %suite7 to i64, !dbg !83
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !83
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !83
  %passed = load i64, ptr %field10, align 8, !dbg !83
  %add11 = add i64 %passed, 1, !dbg !83
  %suite12 = load ptr, ptr %suite, align 8, !dbg !83
  %v.i6413 = ptrtoint ptr %suite12 to i64, !dbg !83
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !83
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !83
  store i64 %add11, ptr %field15, align 8, !dbg !83
  store i64 %add11, ptr %match.res, align 8, !dbg !83
  br label %match.end, !dbg !83

match.next:                                       ; preds = %entry
  %match.cmp17 = icmp eq i64 %tag, 3, !dbg !83
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !83

match.arm16:                                      ; preds = %match.next
  %suite19 = load ptr, ptr %suite, align 8, !dbg !84
  %v.i6420 = ptrtoint ptr %suite19 to i64, !dbg !84
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !84
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 4, !dbg !84
  %failed = load i64, ptr %field22, align 8, !dbg !84
  %add23 = add i64 %failed, 1, !dbg !84
  %suite24 = load ptr, ptr %suite, align 8, !dbg !84
  %v.i6425 = ptrtoint ptr %suite24 to i64, !dbg !84
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !84
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 4, !dbg !84
  store i64 %add23, ptr %field27, align 8, !dbg !84
  store i64 %add23, ptr %match.res, align 8, !dbg !84
  br label %match.end, !dbg !84

match.next18:                                     ; preds = %match.next
  %match.cmp29 = icmp eq i64 %tag, 5, !dbg !84
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !84

match.arm28:                                      ; preds = %match.next18
  %suite31 = load ptr, ptr %suite, align 8, !dbg !85
  %v.i6432 = ptrtoint ptr %suite31 to i64, !dbg !85
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !85
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !85
  %failed35 = load i64, ptr %field34, align 8, !dbg !85
  %add36 = add i64 %failed35, 1, !dbg !85
  %suite37 = load ptr, ptr %suite, align 8, !dbg !85
  %v.i6438 = ptrtoint ptr %suite37 to i64, !dbg !85
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !85
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !85
  store i64 %add36, ptr %field40, align 8, !dbg !85
  store i64 %add36, ptr %match.res, align 8, !dbg !85
  br label %match.end, !dbg !85

match.next30:                                     ; preds = %match.next18
  %match.cmp42 = icmp eq i64 %tag, 6, !dbg !85
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !85

match.arm41:                                      ; preds = %match.next30
  %suite44 = load ptr, ptr %suite, align 8, !dbg !86
  %v.i6445 = ptrtoint ptr %suite44 to i64, !dbg !86
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !86
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 4, !dbg !86
  %failed48 = load i64, ptr %field47, align 8, !dbg !86
  %add49 = add i64 %failed48, 1, !dbg !86
  %suite50 = load ptr, ptr %suite, align 8, !dbg !86
  %v.i6451 = ptrtoint ptr %suite50 to i64, !dbg !86
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !86
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 4, !dbg !86
  store i64 %add49, ptr %field53, align 8, !dbg !86
  store i64 %add49, ptr %match.res, align 8, !dbg !86
  br label %match.end, !dbg !86

match.next43:                                     ; preds = %match.next30
  %match.cmp55 = icmp eq i64 %tag, 4, !dbg !86
  br i1 %match.cmp55, label %match.arm54, label %match.next56, !dbg !86

match.arm54:                                      ; preds = %match.next43
  %suite57 = load ptr, ptr %suite, align 8, !dbg !82
  %v.i6458 = ptrtoint ptr %suite57 to i64, !dbg !82
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !82
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 5, !dbg !82
  %skipped = load i64, ptr %field60, align 8, !dbg !82
  %add61 = add i64 %skipped, 1, !dbg !82
  %suite62 = load ptr, ptr %suite, align 8, !dbg !82
  %v.i6463 = ptrtoint ptr %suite62 to i64, !dbg !82
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !82
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 5, !dbg !82
  store i64 %add61, ptr %field65, align 8, !dbg !82
  store i64 %add61, ptr %match.res, align 8, !dbg !82
  br label %match.end, !dbg !82

match.next56:                                     ; preds = %match.next43
  br label %match.arm66, !dbg !82

match.arm66:                                      ; preds = %match.next56
  br label %match.end, !dbg !82
}

define i1 @suite_passed(ptr %0) !dbg !87 {
entry:
  %suite = alloca ptr, align 8, !dbg !82
  store ptr %0, ptr %suite, align 8, !dbg !82
  %suite1 = load ptr, ptr %suite, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %suite1 to i64, !dbg !88
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !88
  %failed = load i64, ptr %field, align 8, !dbg !88
  %eq = icmp eq i64 %failed, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !88
  ret i1 %r.i1, !dbg !88
}

define ptr @suite_summary(ptr %0) !dbg !89 {
entry:
  %suite = alloca ptr, align 8, !dbg !88
  store ptr %0, ptr %suite, align 8, !dbg !88
  %suite1 = load ptr, ptr %suite, align 8, !dbg !90
  %field = call i64 @TestSuite.__field_get_passed(ptr %suite1), !dbg !90
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !90
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !90
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !90
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !90
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !90
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !90
  %suite4 = load ptr, ptr %suite, align 8, !dbg !90
  %field5 = call i64 @TestSuite.__field_get_failed(ptr %suite4), !dbg !90
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !90
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !90
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !90
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !90
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !90
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !90
  %suite12 = load ptr, ptr %suite, align 8, !dbg !90
  %field13 = call i64 @TestSuite.__field_get_skipped(ptr %suite12), !dbg !90
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !90
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !90
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !90
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !90
  %ret.ptr = inttoptr i64 %concat.i6417 to ptr, !dbg !90
  ret ptr %ret.ptr, !dbg !90
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @default_timeout_ms() !dbg !91 {
entry:
  ret i64 30000, !dbg !92
}

define i64 @max_parallel_tests() !dbg !93 {
entry:
  ret i64 8, !dbg !94
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/test_runner/runner.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_test_case", linkageName: "new_test_case", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 62, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "new_test_filter", linkageName: "new_test_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 77, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "new_test_suite", linkageName: "new_test_suite", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 87, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "test_kind_name", linkageName: "test_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 104, column: 35, scope: !10)
!12 = !DILocation(line: 102, column: 34, scope: !10)
!13 = !DILocation(line: 103, column: 33, scope: !10)
!14 = distinct !DISubprogram(name: "test_status_name", linkageName: "test_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 116, column: 38, scope: !14)
!16 = !DILocation(line: 110, column: 37, scope: !14)
!17 = !DILocation(line: 111, column: 37, scope: !14)
!18 = !DILocation(line: 112, column: 36, scope: !14)
!19 = !DILocation(line: 113, column: 36, scope: !14)
!20 = !DILocation(line: 114, column: 37, scope: !14)
!21 = !DILocation(line: 115, column: 38, scope: !14)
!22 = distinct !DISubprogram(name: "test_flavor_name", linkageName: "test_flavor_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 121, column: 22, scope: !22)
!24 = !DILocation(line: 122, column: 22, scope: !22)
!25 = !DILocation(line: 123, column: 22, scope: !22)
!26 = !DILocation(line: 124, column: 5, scope: !22)
!27 = distinct !DISubprogram(name: "ends_with", linkageName: "ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "start", scope: !27, file: !1, line: 131, type: !30)
!30 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!31 = !DILocation(line: 130, column: 33, scope: !27)
!32 = !DILocation(line: 131, column: 5, scope: !27)
!33 = !DILocation(line: 131, scope: !27)
!34 = !DILocation(line: 132, column: 5, scope: !27)
!35 = distinct !DISubprogram(name: "contains_substr", linkageName: "contains_substr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38}
!37 = !DILocalVariable(name: "limit", scope: !35, file: !1, line: 138, type: !30)
!38 = !DILocalVariable(name: "i", scope: !35, file: !1, line: 139, type: !30)
!39 = !DILocation(line: 136, column: 28, scope: !35)
!40 = !DILocation(line: 137, column: 40, scope: !35)
!41 = !DILocation(line: 138, column: 5, scope: !35)
!42 = !DILocation(line: 138, scope: !35)
!43 = !DILocation(line: 139, column: 5, scope: !35)
!44 = !DILocation(line: 139, scope: !35)
!45 = !DILocation(line: 140, column: 5, scope: !35)
!46 = !DILocation(line: 146, column: 5, scope: !35)
!47 = !DILocation(line: 142, column: 13, scope: !35)
!48 = !DILocation(line: 144, column: 11, scope: !35)
!49 = distinct !DISubprogram(name: "is_test_file", linkageName: "is_test_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 152, column: 5, scope: !49)
!51 = distinct !DISubprogram(name: "is_fixture_file", linkageName: "is_fixture_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 156, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "is_source_file", linkageName: "is_source_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 160, column: 37, scope: !53)
!55 = !DILocation(line: 161, column: 29, scope: !53)
!56 = !DILocation(line: 162, column: 32, scope: !53)
!57 = !DILocation(line: 163, column: 5, scope: !53)
!58 = distinct !DISubprogram(name: "classify_test_file", linkageName: "classify_test_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 167, column: 32, scope: !58)
!60 = !DILocation(line: 168, column: 29, scope: !58)
!61 = !DILocation(line: 169, column: 5, scope: !58)
!62 = distinct !DISubprogram(name: "matches_filter", linkageName: "matches_filter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64}
!64 = !DILocalVariable(name: "kind_val", scope: !62, file: !1, line: 186, type: !30)
!65 = !DILocation(line: 177, column: 13, scope: !62)
!66 = !DILocation(line: 182, column: 13, scope: !62)
!67 = !DILocation(line: 186, column: 9, scope: !62)
!68 = !DILocation(line: 186, scope: !62)
!69 = !DILocation(line: 188, column: 9, scope: !62)
!70 = !DILocation(line: 190, column: 5, scope: !62)
!71 = !DILocation(line: 187, column: 45, scope: !62)
!72 = distinct !DISubprogram(name: "test_kind_ordinal", linkageName: "test_kind_ordinal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 200, column: 5, scope: !74)
!74 = distinct !DISubprogram(name: "should_skip_test", linkageName: "should_skip_test", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 207, column: 35, scope: !72)
!76 = !DILocation(line: 205, column: 34, scope: !72)
!77 = !DILocation(line: 206, column: 33, scope: !72)
!78 = !DILocation(line: 195, column: 29, scope: !74)
!79 = !DILocation(line: 198, column: 9, scope: !74)
!80 = distinct !DISubprogram(name: "update_suite_stats", linkageName: "update_suite_stats", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 214, column: 22, scope: !80)
!82 = !DILocation(line: 220, column: 51, scope: !80)
!83 = !DILocation(line: 216, column: 49, scope: !80)
!84 = !DILocation(line: 217, column: 49, scope: !80)
!85 = !DILocation(line: 218, column: 51, scope: !80)
!86 = !DILocation(line: 219, column: 51, scope: !80)
!87 = distinct !DISubprogram(name: "suite_passed", linkageName: "suite_passed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!88 = !DILocation(line: 226, column: 5, scope: !87)
!89 = distinct !DISubprogram(name: "suite_summary", linkageName: "suite_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 230, column: 5, scope: !89)
!91 = distinct !DISubprogram(name: "default_timeout_ms", linkageName: "default_timeout_ms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 236, column: 5, scope: !91)
!93 = distinct !DISubprogram(name: "max_parallel_tests", linkageName: "max_parallel_tests", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 240, column: 5, scope: !93)
