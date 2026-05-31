; ModuleID = 'bootstrap/stage2/src/runtime/panic/unwind.vl'
source_filename = "bootstrap/stage2/src/runtime/panic/unwind.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@DEFAULT_MAX_BACKTRACE_DEPTH = constant i64 64
@UNKNOWN_FUNCTION = constant i64 0
@UNKNOWN_FILE = constant i64 0
@.vstr = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"panicked at '\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"', \00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.7 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"<unknown> [\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.9 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"  <no backtrace captured>\00" }>
@.vstr.10 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"stack backtrace:\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.12 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.13 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  <no backtrace>\00" }>
@.vstr.14 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"backtrace (compact):\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"\0A  [\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.17 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"unwinding [\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"]: \00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.21 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c" frames processed)\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"unwind [\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"]: \00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.26 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" frames total)\00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unwind\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"abort\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"halt\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"PANIC: \00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"panic: \00" }>
@.vstr.33 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"\0A       at \00" }>
@.vstr.34 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"\0A\0Astack trace (most recent call first):\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.37 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"\0A        at \00" }>
@.vstr.38 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.39 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"panic: \00" }>
@.vstr.44 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"\0A       at \00" }>
@.vstr.45 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0A\0Astack trace:\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"] (\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.54 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"panic: \00" }>
@.vstr.55 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"\0A       at \00" }>
@.vstr.56 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0A\0Astack trace:\00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.60 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"panic: \00" }>
@.vstr.61 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.62 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"\0Anote: run with VELA_BACKTRACE=1 for a backtrace\00" }>
@.vstr.63 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"panic: \00" }>
@.vstr.64 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>
@.vstr.65 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"\0Anote: panic strategy is abort -- terminating\00" }>
@.vstr.66 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"PANIC: \00" }>
@.vstr.67 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" at \00" }>

declare i64 @eprintln(i64)

define i64 @PanicStrategy.Unwind() {
entry:
  ret i64 0
}

define i64 @PanicStrategy.Abort() {
entry:
  ret i64 1
}

define i64 @PanicStrategy.Halt() {
entry:
  ret i64 2
}

define i64 @PanicInfo.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @PanicInfo.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PanicInfo.__field_get_file(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %file = load i64, ptr %f.ptr, align 8
  ret i64 %file
}

define i64 @PanicInfo.__field_set_file(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PanicInfo.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @PanicInfo.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PanicInfo.__field_get_column(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %column = load i64, ptr %f.ptr, align 8
  ret i64 %column
}

define i64 @PanicInfo.__field_set_column(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_address(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %address = load i64, ptr %f.ptr, align 8
  ret i64 %address
}

define i64 @Frame.__field_set_address(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_function_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %function_name = load i64, ptr %f.ptr, align 8
  ret i64 %function_name
}

define i64 @Frame.__field_set_function_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_file(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %file = load i64, ptr %f.ptr, align 8
  ret i64 %file
}

define i64 @Frame.__field_set_file(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @Frame.__field_set_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_column(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %column = load i64, ptr %f.ptr, align 8
  ret i64 %column
}

define i64 @Frame.__field_set_column(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Backtrace.__field_get_frames(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %frames = load i64, ptr %f.ptr, align 8
  ret i64 %frames
}

define i64 @Backtrace.__field_set_frames(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Backtrace.__field_get_max_depth(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %max_depth = load i64, ptr %f.ptr, align 8
  ret i64 %max_depth
}

define i64 @Backtrace.__field_set_max_depth(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_info(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %info = load i64, ptr %f.ptr, align 8
  ret i64 %info
}

define i64 @UnwindContext.__field_set_info(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_strategy(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %strategy = load i64, ptr %f.ptr, align 8
  ret i64 %strategy
}

define i64 @UnwindContext.__field_set_strategy(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_backtrace(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %backtrace = load i64, ptr %f.ptr, align 8
  ret i64 %backtrace
}

define i64 @UnwindContext.__field_set_backtrace(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_is_unwinding(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_unwinding = load i64, ptr %f.ptr, align 8
  ret i64 %is_unwinding
}

define i64 @UnwindContext.__field_set_is_unwinding(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_frames_unwound(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %frames_unwound = load i64, ptr %f.ptr, align 8
  ret i64 %frames_unwound
}

define i64 @UnwindContext.__field_set_frames_unwound(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_panic_info(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !2 {
entry:
  %message = alloca i64, align 8
  store i64 %0, ptr %message, align 8
  %file = alloca i64, align 8
  store i64 %1, ptr %file, align 8
  %line = alloca i64, align 8
  store i64 %2, ptr %line, align 8
  %column = alloca i64, align 8
  store i64 %3, ptr %column, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %message1 = load i64, ptr %message, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %message1, ptr %field, align 8, !dbg !5
  %file2 = load i64, ptr %file, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %file2, ptr %field3, align 8, !dbg !5
  %line4 = load i64, ptr %line, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %line4, ptr %field5, align 8, !dbg !5
  %column6 = load i64, ptr %column, align 8, !dbg !5, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %column6, ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @panic_info_summary(i64 %0) !dbg !10 {
entry:
  %info = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %info, align 8, !dbg !5
  %info1 = load i64, ptr %info, align 8, !dbg !14, !tbaa !6
  %call = call i64 @panic_info_location(i64 %info1), !dbg !14
  %loc = alloca i64, align 8, !dbg !14
  store i64 %call, ptr %loc, align 8, !dbg !14
    #dbg_declare(ptr %loc, !12, !DIExpression(), !15)
  %info2 = load i64, ptr %info, align 8, !dbg !16, !tbaa !6
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !16
  %message = load i64, ptr %field, align 8, !dbg !16
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %message), !dbg !16
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !16
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %call), !dbg !16
  ret i64 %concat4, !dbg !16
}

define i64 @panic_info_location(i64 %0) !dbg !17 {
entry:
  %info = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %info, align 8, !dbg !16
  %info1 = load i64, ptr %info, align 8, !dbg !18, !tbaa !6
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !18
  %file = load i64, ptr %field, align 8, !dbg !18
  %concat = call i64 @__vela_string_concat(i64 %file, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !18
  %info2 = load i64, ptr %info, align 8, !dbg !18, !tbaa !6
  %s.ptr3 = inttoptr i64 %info2 to ptr, !dbg !18
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !18
  %line = load i64, ptr %field4, align 8, !dbg !18
  %istr = call i64 @__vela_i64_to_string(i64 %line), !dbg !18
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !18
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !18
  %info7 = load i64, ptr %info, align 8, !dbg !18, !tbaa !6
  %s.ptr8 = inttoptr i64 %info7 to ptr, !dbg !18
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !18
  %column = load i64, ptr %field9, align 8, !dbg !18
  %istr10 = call i64 @__vela_i64_to_string(i64 %column), !dbg !18
  %concat11 = call i64 @__vela_string_concat(i64 %concat6, i64 %istr10), !dbg !18
  ret i64 %concat11, !dbg !18
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @new_frame(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !19 {
entry:
  %address = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %address, align 8, !dbg !18
  %function_name = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %function_name, align 8, !dbg !18
  %file = alloca i64, align 8, !dbg !18
  store i64 %2, ptr %file, align 8, !dbg !18
  %line = alloca i64, align 8, !dbg !18
  store i64 %3, ptr %line, align 8, !dbg !18
  %column = alloca i64, align 8, !dbg !18
  store i64 %4, ptr %column, align 8, !dbg !18
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %address1 = load i64, ptr %address, align 8, !dbg !20, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 %address1, ptr %field, align 8, !dbg !20
  %function_name2 = load i64, ptr %function_name, align 8, !dbg !20, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 %function_name2, ptr %field3, align 8, !dbg !20
  %file4 = load i64, ptr %file, align 8, !dbg !20, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !20
  store i64 %file4, ptr %field5, align 8, !dbg !20
  %line6 = load i64, ptr %line, align 8, !dbg !20, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !20
  store i64 %line6, ptr %field7, align 8, !dbg !20
  %column8 = load i64, ptr %column, align 8, !dbg !20, !tbaa !6
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !20
  store i64 %column8, ptr %field9, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  ret i64 %struct.i64, !dbg !20
}

define i64 @unknown_frame(i64 %0) !dbg !21 {
entry:
  %address = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %address, align 8, !dbg !20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %address1 = load i64, ptr %address, align 8, !dbg !22, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %address1, ptr %field, align 8, !dbg !22
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 0, ptr %field2, align 8, !dbg !22
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 0, ptr %field3, align 8, !dbg !22
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !22
  store i64 0, ptr %field4, align 8, !dbg !22
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !22
  store i64 0, ptr %field5, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  ret i64 %struct.i64, !dbg !22
}

define i64 @frame_has_debug_info(i64 %0) !dbg !23 {
entry:
  %frame = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %frame, align 8, !dbg !22
  %frame1 = load i64, ptr %frame, align 8, !dbg !22, !tbaa !6
  %s.ptr = inttoptr i64 %frame1 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !22
  %function_name = load i64, ptr %field, align 8, !dbg !22
  %streq = call i64 @str_eq(i64 %function_name, i64 0), !dbg !22
  %cond = trunc i64 %streq to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 0, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %frame2 = load i64, ptr %frame, align 8, !dbg !24, !tbaa !6
  %s.ptr3 = inttoptr i64 %frame2 to ptr, !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !24
  %file = load i64, ptr %field4, align 8, !dbg !24
  %streq5 = call i64 @str_eq(i64 %file, i64 0), !dbg !24
  %cond6 = trunc i64 %streq5 to i1, !dbg !24
  br i1 %cond6, label %then7, label %else8, !dbg !24

then7:                                            ; preds = %merge
  ret i64 0, !dbg !25

else8:                                            ; preds = %merge
  br label %merge9, !dbg !25

merge9:                                           ; preds = %else8
  ret i64 1, !dbg !26
}

declare i64 @str_eq(i64, i64)

define i64 @frame_summary(i64 %0) !dbg !27 {
entry:
  %frame = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %frame, align 8, !dbg !26
  %frame1 = load i64, ptr %frame, align 8, !dbg !26, !tbaa !6
  %call = call i64 @frame_has_debug_info(i64 %frame1), !dbg !26
  %cond = trunc i64 %call to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  %frame2 = load i64, ptr %frame, align 8, !dbg !28, !tbaa !6
  %s.ptr = inttoptr i64 %frame2 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !28
  %function_name = load i64, ptr %field, align 8, !dbg !28
  %concat = call i64 @__vela_string_concat(i64 %function_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !28
  %frame3 = load i64, ptr %frame, align 8, !dbg !28, !tbaa !6
  %s.ptr4 = inttoptr i64 %frame3 to ptr, !dbg !28
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !28
  %file = load i64, ptr %field5, align 8, !dbg !28
  %concat6 = call i64 @__vela_string_concat(i64 %concat, i64 %file), !dbg !28
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !28
  %frame8 = load i64, ptr %frame, align 8, !dbg !28, !tbaa !6
  %s.ptr9 = inttoptr i64 %frame8 to ptr, !dbg !28
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !28
  %line = load i64, ptr %field10, align 8, !dbg !28
  %istr = call i64 @__vela_i64_to_string(i64 %line), !dbg !28
  %concat11 = call i64 @__vela_string_concat(i64 %concat7, i64 %istr), !dbg !28
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !28
  %frame13 = load i64, ptr %frame, align 8, !dbg !28, !tbaa !6
  %s.ptr14 = inttoptr i64 %frame13 to ptr, !dbg !28
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !28
  %column = load i64, ptr %field15, align 8, !dbg !28
  %istr16 = call i64 @__vela_i64_to_string(i64 %column), !dbg !28
  %concat17 = call i64 @__vela_string_concat(i64 %concat12, i64 %istr16), !dbg !28
  ret i64 %concat17, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %frame18 = load i64, ptr %frame, align 8, !dbg !29, !tbaa !6
  %s.ptr19 = inttoptr i64 %frame18 to ptr, !dbg !29
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !29
  %address = load i64, ptr %field20, align 8, !dbg !29
  %istr21 = call i64 @__vela_i64_to_string(i64 %address), !dbg !29
  %concat22 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %istr21), !dbg !29
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !29
  ret i64 %concat23, !dbg !29
}

define i64 @new_backtrace(i64 %0) !dbg !30 {
entry:
  %max_depth = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %max_depth, align 8, !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %call = call i64 @List.new(), !dbg !31
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 %call, ptr %field, align 8, !dbg !31
  %max_depth1 = load i64, ptr %max_depth, align 8, !dbg !31, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !31
  store i64 %max_depth1, ptr %field2, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  ret i64 %struct.i64, !dbg !31
}

declare i64 @List.new()

define i64 @backtrace_push(i64 %0, i64 %1) !dbg !32 {
entry:
  %bt = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %bt, align 8, !dbg !31
  %frame = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %frame, align 8, !dbg !31
  %count = alloca i64, align 8, !dbg !37
  store i64 0, ptr %count, align 8, !dbg !37, !tbaa !6
    #dbg_declare(ptr %count, !34, !DIExpression(), !38)
  %idx = alloca i64, align 8, !dbg !39
  store i64 0, ptr %idx, align 8, !dbg !39, !tbaa !6
    #dbg_declare(ptr %idx, !35, !DIExpression(), !40)
  %bt1 = load i64, ptr %bt, align 8, !dbg !41, !tbaa !6
  %s.ptr = inttoptr i64 %bt1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %frames = load i64, ptr %field, align 8, !dbg !41
  %call = call i64 @List.len(i64 %frames), !dbg !41
  %len = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %len, align 8, !dbg !41
    #dbg_declare(ptr %len, !36, !DIExpression(), !42)
  br label %while.cond, !dbg !43

while.cond:                                       ; preds = %while.body, %entry
  %idx2 = load i64, ptr %idx, align 8, !dbg !43, !tbaa !6
  %lt = icmp slt i64 %idx2, %call, !dbg !43
  %lt.i64 = zext i1 %lt to i64, !dbg !43
  %cond = trunc i64 %lt.i64 to i1, !dbg !43
  br i1 %cond, label %while.body, label %while.end, !dbg !43

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !44, !tbaa !6
  %add = add i64 %count3, 1, !dbg !44
  store i64 %add, ptr %count, align 8, !dbg !44, !tbaa !6
  %idx4 = load i64, ptr %idx, align 8, !dbg !45, !tbaa !6
  %add5 = add i64 %idx4, 1, !dbg !45
  store i64 %add5, ptr %idx, align 8, !dbg !45, !tbaa !6
  br label %while.cond, !dbg !45

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !45, !tbaa !6
  %bt7 = load i64, ptr %bt, align 8, !dbg !45, !tbaa !6
  %s.ptr8 = inttoptr i64 %bt7 to ptr, !dbg !45
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !45
  %max_depth = load i64, ptr %field9, align 8, !dbg !45
  %ge = icmp sge i64 %count6, %max_depth, !dbg !45
  %ge.i64 = zext i1 %ge to i64, !dbg !45
  %cond10 = trunc i64 %ge.i64 to i1, !dbg !45
  br i1 %cond10, label %then, label %else, !dbg !45

then:                                             ; preds = %while.end
  ret i64 0, !dbg !46

else:                                             ; preds = %while.end
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %bt11 = load i64, ptr %bt, align 8, !dbg !46, !tbaa !6
  %s.ptr12 = inttoptr i64 %bt11 to ptr, !dbg !46
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !46
  %frames14 = load i64, ptr %field13, align 8, !dbg !46
  %frame15 = load i64, ptr %frame, align 8, !dbg !46, !tbaa !6
  %call16 = call i64 @List.push(i64 %frames14, i64 %frame15), !dbg !46
  ret i64 %call16, !dbg !46
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i64 @backtrace_depth(i64 %0) !dbg !47 {
entry:
  %bt = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %bt, align 8, !dbg !46
  %count = alloca i64, align 8, !dbg !52
  store i64 0, ptr %count, align 8, !dbg !52, !tbaa !6
    #dbg_declare(ptr %count, !49, !DIExpression(), !53)
  %idx = alloca i64, align 8, !dbg !54
  store i64 0, ptr %idx, align 8, !dbg !54, !tbaa !6
    #dbg_declare(ptr %idx, !50, !DIExpression(), !55)
  %bt1 = load i64, ptr %bt, align 8, !dbg !56, !tbaa !6
  %s.ptr = inttoptr i64 %bt1 to ptr, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !56
  %frames = load i64, ptr %field, align 8, !dbg !56
  %call = call i64 @List.len(i64 %frames), !dbg !56
  %len = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %len, align 8, !dbg !56
    #dbg_declare(ptr %len, !51, !DIExpression(), !57)
  br label %while.cond, !dbg !58

while.cond:                                       ; preds = %while.body, %entry
  %idx2 = load i64, ptr %idx, align 8, !dbg !58, !tbaa !6
  %lt = icmp slt i64 %idx2, %call, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond, label %while.body, label %while.end, !dbg !58

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !59, !tbaa !6
  %add = add i64 %count3, 1, !dbg !59
  store i64 %add, ptr %count, align 8, !dbg !59, !tbaa !6
  %idx4 = load i64, ptr %idx, align 8, !dbg !60, !tbaa !6
  %add5 = add i64 %idx4, 1, !dbg !60
  store i64 %add5, ptr %idx, align 8, !dbg !60, !tbaa !6
  br label %while.cond, !dbg !60

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !61, !tbaa !6
  ret i64 %count6, !dbg !61
}

define i64 @backtrace_is_empty(i64 %0) !dbg !62 {
entry:
  %bt = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %bt, align 8, !dbg !61
  %bt1 = load i64, ptr %bt, align 8, !dbg !63, !tbaa !6
  %s.ptr = inttoptr i64 %bt1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %frames = load i64, ptr %field, align 8, !dbg !63
  %call = call i64 @List.len(i64 %frames), !dbg !63
  %eq = icmp eq i64 %call, 0, !dbg !63
  %eq.i64 = zext i1 %eq to i64, !dbg !63
  ret i64 %eq.i64, !dbg !63
}

define i64 @backtrace_format(i64 %0) !dbg !64 {
entry:
  %bt = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %bt, align 8, !dbg !63
  %bt1 = load i64, ptr %bt, align 8, !dbg !63, !tbaa !6
  %call = call i64 @backtrace_is_empty(i64 %bt1), !dbg !63
  %cond = trunc i64 %call to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !72
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !72, !tbaa !6
    #dbg_declare(ptr %result, !66, !DIExpression(), !73)
  %i = alloca i64, align 8, !dbg !74
  store i64 0, ptr %i, align 8, !dbg !74, !tbaa !6
    #dbg_declare(ptr %i, !67, !DIExpression(), !75)
  %bt2 = load i64, ptr %bt, align 8, !dbg !76, !tbaa !6
  %s.ptr = inttoptr i64 %bt2 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !76
  %frames = load i64, ptr %field, align 8, !dbg !76
  %call3 = call i64 @List.len(i64 %frames), !dbg !76
  %len = alloca i64, align 8, !dbg !76
  store i64 %call3, ptr %len, align 8, !dbg !76
    #dbg_declare(ptr %len, !68, !DIExpression(), !77)
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %while.body, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %lt = icmp slt i64 %i4, %call3, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond5, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %bt6 = load i64, ptr %bt, align 8, !dbg !79, !tbaa !6
  %s.ptr7 = inttoptr i64 %bt6 to ptr, !dbg !79
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !79
  %frames9 = load i64, ptr %field8, align 8, !dbg !79
  %i10 = load i64, ptr %i, align 8, !dbg !79, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %frames9, i64 %i10), !dbg !79
  %f = alloca i64, align 8, !dbg !79
  store i64 %tget, ptr %f, align 8, !dbg !79
    #dbg_declare(ptr %f, !69, !DIExpression(), !80)
  %call11 = call i64 @frame_summary(i64 %tget), !dbg !81
  %summary = alloca i64, align 8, !dbg !81
  store i64 %call11, ptr %summary, align 8, !dbg !81
    #dbg_declare(ptr %summary, !70, !DIExpression(), !82)
  %result12 = load i64, ptr %result, align 8, !dbg !83, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %result12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !83
  %i13 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %i13), !dbg !83
  %concat14 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !83
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !83
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 %call11), !dbg !83
  store i64 %concat16, ptr %result, align 8, !dbg !83, !tbaa !6
  %i17 = load i64, ptr %i, align 8, !dbg !84, !tbaa !6
  %add = add i64 %i17, 1, !dbg !84
  store i64 %add, ptr %i, align 8, !dbg !84, !tbaa !6
  br label %while.cond, !dbg !84

while.end:                                        ; preds = %while.cond
  %result18 = load i64, ptr %result, align 8, !dbg !85, !tbaa !6
  ret i64 %result18, !dbg !85
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @backtrace_format_compact(i64 %0) !dbg !86 {
entry:
  %bt = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %bt, align 8, !dbg !85
  %bt1 = load i64, ptr %bt, align 8, !dbg !85, !tbaa !6
  %call = call i64 @backtrace_is_empty(i64 %bt1), !dbg !85
  %cond = trunc i64 %call to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !93
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !93, !tbaa !6
    #dbg_declare(ptr %result, !88, !DIExpression(), !94)
  %i = alloca i64, align 8, !dbg !95
  store i64 0, ptr %i, align 8, !dbg !95, !tbaa !6
    #dbg_declare(ptr %i, !89, !DIExpression(), !96)
  %bt2 = load i64, ptr %bt, align 8, !dbg !97, !tbaa !6
  %s.ptr = inttoptr i64 %bt2 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !97
  %frames = load i64, ptr %field, align 8, !dbg !97
  %call3 = call i64 @List.len(i64 %frames), !dbg !97
  %len = alloca i64, align 8, !dbg !97
  store i64 %call3, ptr %len, align 8, !dbg !97
    #dbg_declare(ptr %len, !90, !DIExpression(), !98)
  br label %while.cond, !dbg !99

while.cond:                                       ; preds = %while.body, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !99, !tbaa !6
  %lt = icmp slt i64 %i4, %call3, !dbg !99
  %lt.i64 = zext i1 %lt to i64, !dbg !99
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !99
  br i1 %cond5, label %while.body, label %while.end, !dbg !99

while.body:                                       ; preds = %while.cond
  %bt6 = load i64, ptr %bt, align 8, !dbg !100, !tbaa !6
  %s.ptr7 = inttoptr i64 %bt6 to ptr, !dbg !100
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !100
  %frames9 = load i64, ptr %field8, align 8, !dbg !100
  %i10 = load i64, ptr %i, align 8, !dbg !100, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %frames9, i64 %i10), !dbg !100
  %f = alloca i64, align 8, !dbg !100
  store i64 %tget, ptr %f, align 8, !dbg !100
    #dbg_declare(ptr %f, !91, !DIExpression(), !101)
  %result11 = load i64, ptr %result, align 8, !dbg !102, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %result11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !102
  %s.ptr12 = inttoptr i64 %tget to ptr, !dbg !102
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !102
  %address = load i64, ptr %field13, align 8, !dbg !102
  %istr = call i64 @__vela_i64_to_string(i64 %address), !dbg !102
  %concat14 = call i64 @__vela_string_concat(i64 %concat, i64 %istr), !dbg !102
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !102
  store i64 %concat15, ptr %result, align 8, !dbg !102, !tbaa !6
  %i16 = load i64, ptr %i, align 8, !dbg !103, !tbaa !6
  %add = add i64 %i16, 1, !dbg !103
  store i64 %add, ptr %i, align 8, !dbg !103, !tbaa !6
  br label %while.cond, !dbg !103

while.end:                                        ; preds = %while.cond
  %result17 = load i64, ptr %result, align 8, !dbg !104, !tbaa !6
  ret i64 %result17, !dbg !104
}

define i64 @new_unwind_context(i64 %0, i64 %1) !dbg !105 {
entry:
  %info = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %info, align 8, !dbg !104
  %strategy = alloca i64, align 8, !dbg !104
  store i64 %1, ptr %strategy, align 8, !dbg !104
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !106
  %info1 = load i64, ptr %info, align 8, !dbg !106, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !106
  store i64 %info1, ptr %field, align 8, !dbg !106
  %strategy2 = load i64, ptr %strategy, align 8, !dbg !106, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !106
  store i64 %strategy2, ptr %field3, align 8, !dbg !106
  %call = call i64 @new_backtrace(i64 64), !dbg !106
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !106
  store i64 %call, ptr %field4, align 8, !dbg !106
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !106
  store i64 0, ptr %field5, align 8, !dbg !106
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !106
  store i64 0, ptr %field6, align 8, !dbg !106
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !106
  ret i64 %struct.i64, !dbg !106
}

define i64 @unwind_begin(i64 %0) !dbg !107 {
entry:
  %ctx = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %ctx, align 8, !dbg !106
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !106, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !106
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !106
  %is_unwinding = load i64, ptr %field, align 8, !dbg !106
  %not.cmp = icmp eq i64 %is_unwinding, 0, !dbg !106
  %not = zext i1 %not.cmp to i64, !dbg !106
  %cond = trunc i64 %not to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !108, !tbaa !6
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !108
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !108
  store i64 1, ptr %field4, align 8, !dbg !108
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !109, !tbaa !6
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !109
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !109
  store i64 0, ptr %field7, align 8, !dbg !109
  br label %merge, !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !109
  ret i64 %ifval, !dbg !109
}

define i64 @unwind_process_frame(i64 %0, i64 %1) !dbg !110 {
entry:
  %ctx = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %ctx, align 8, !dbg !109
  %frame = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %frame, align 8, !dbg !109
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !109, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !109
  %is_unwinding = load i64, ptr %field, align 8, !dbg !109
  %not.cmp = icmp eq i64 %is_unwinding, 0, !dbg !109
  %not = zext i1 %not.cmp to i64, !dbg !109
  %cond = trunc i64 %not to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  ret i64 0, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !111, !tbaa !6
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !111
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !111
  %backtrace = load i64, ptr %field4, align 8, !dbg !111
  %frame5 = load i64, ptr %frame, align 8, !dbg !111, !tbaa !6
  %call = call i64 @backtrace_push(i64 %backtrace, i64 %frame5), !dbg !111
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !112, !tbaa !6
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !112
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !112
  %frames_unwound = load i64, ptr %field8, align 8, !dbg !112
  %add = add i64 %frames_unwound, 1, !dbg !112
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !112, !tbaa !6
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !112
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !112
  store i64 %add, ptr %field11, align 8, !dbg !112
  ret i64 %add, !dbg !112
}

define i64 @unwind_complete(i64 %0) !dbg !113 {
entry:
  %ctx = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %ctx, align 8, !dbg !112
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !114, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !114
  store i64 0, ptr %field, align 8, !dbg !114
  ret i64 0, !dbg !114
}

define i64 @unwind_is_active(i64 %0) !dbg !115 {
entry:
  %ctx = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %ctx, align 8, !dbg !114
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !116, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !116
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !116
  %is_unwinding = load i64, ptr %field, align 8, !dbg !116
  ret i64 %is_unwinding, !dbg !116
}

define i64 @unwind_summary(i64 %0) !dbg !117 {
entry:
  %ctx = alloca i64, align 8, !dbg !116
  store i64 %0, ptr %ctx, align 8, !dbg !116
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !122, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !122
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !122
  %strategy = load i64, ptr %field, align 8, !dbg !122
  %call = call i64 @panic_strategy_name(i64 %strategy), !dbg !122
  %strat = alloca i64, align 8, !dbg !122
  store i64 %call, ptr %strat, align 8, !dbg !122
    #dbg_declare(ptr %strat, !119, !DIExpression(), !123)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !124, !tbaa !6
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !124
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !124
  %info = load i64, ptr %field4, align 8, !dbg !124
  %info5 = alloca i64, align 8, !dbg !124
  store i64 %info, ptr %info5, align 8, !dbg !124
    #dbg_declare(ptr %info5, !120, !DIExpression(), !125)
  %call6 = call i64 @panic_info_location(i64 %info), !dbg !126
  %loc = alloca i64, align 8, !dbg !126
  store i64 %call6, ptr %loc, align 8, !dbg !126
    #dbg_declare(ptr %loc, !121, !DIExpression(), !127)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !6
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !126
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !126
  %is_unwinding = load i64, ptr %field9, align 8, !dbg !126
  %cond = trunc i64 %is_unwinding to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %entry
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call), !dbg !128
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !128
  %s.ptr11 = inttoptr i64 %info to ptr, !dbg !128
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !128
  %message = load i64, ptr %field12, align 8, !dbg !128
  %concat13 = call i64 @__vela_string_concat(i64 %concat10, i64 %message), !dbg !128
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !128
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 %call6), !dbg !128
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !128
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !128, !tbaa !6
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !128
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !128
  %frames_unwound = load i64, ptr %field19, align 8, !dbg !128
  %istr = call i64 @__vela_i64_to_string(i64 %frames_unwound), !dbg !128
  %concat20 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr), !dbg !128
  %concat21 = call i64 @__vela_string_concat(i64 %concat20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !128
  ret i64 %concat21, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %concat22 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %call), !dbg !129
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !129
  %s.ptr24 = inttoptr i64 %info to ptr, !dbg !129
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !129
  %message26 = load i64, ptr %field25, align 8, !dbg !129
  %concat27 = call i64 @__vela_string_concat(i64 %concat23, i64 %message26), !dbg !129
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !129
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 %call6), !dbg !129
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !129
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !6
  %s.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !129
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 4, !dbg !129
  %frames_unwound34 = load i64, ptr %field33, align 8, !dbg !129
  %istr35 = call i64 @__vela_i64_to_string(i64 %frames_unwound34), !dbg !129
  %concat36 = call i64 @__vela_string_concat(i64 %concat30, i64 %istr35), !dbg !129
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !129
  ret i64 %concat37, !dbg !129
}

define i64 @panic_strategy_name(i64 %0) !dbg !130 {
entry:
  %strategy = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %strategy, align 8, !dbg !129
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !129, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !129
  store i64 0, ptr %match.res, align 8, !dbg !129
  %tag = and i64 %strategy1, 255, !dbg !129
  %match.cmp = icmp eq i64 %tag, 0, !dbg !129
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !129

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !131
  ret i64 %match.val, !dbg !131

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !132

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !132
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !132

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !133

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !133
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !133

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !131
}

define i64 @panic_strategy_runs_defers(i64 %0) !dbg !134 {
entry:
  %strategy = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %strategy, align 8, !dbg !131
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !131, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !131
  store i64 0, ptr %match.res, align 8, !dbg !131
  %tag = and i64 %strategy1, 255, !dbg !131
  %match.cmp = icmp eq i64 %tag, 0, !dbg !131
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !131

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !135
  ret i64 %match.val, !dbg !135

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !136

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !136
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !136

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !137

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !137
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !137

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !135
}

define i64 @panic_strategy_captures_trace(i64 %0) !dbg !138 {
entry:
  %strategy = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %strategy, align 8, !dbg !135
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !135, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  %tag = and i64 %strategy1, 255, !dbg !135
  %match.cmp = icmp eq i64 %tag, 0, !dbg !135
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !135

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !139
  ret i64 %match.val, !dbg !139

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !140

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !140
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !140

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !141

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !141
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !141

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !139
}

define i64 @panic_with_strategy(i64 %0, i64 %1) !dbg !142 {
entry:
  %info = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %info, align 8, !dbg !139
  %strategy = alloca i64, align 8, !dbg !139
  store i64 %1, ptr %strategy, align 8, !dbg !139
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !139, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !139
  store i64 0, ptr %match.res, align 8, !dbg !139
  %tag = and i64 %strategy1, 255, !dbg !139
  %match.cmp = icmp eq i64 %tag, 0, !dbg !139
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !139

match.end:                                        ; preds = %match.arm8, %match.next5, %match.arm3, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !139
  ret i64 %match.val, !dbg !139

match.arm:                                        ; preds = %entry
  %info2 = load i64, ptr %info, align 8, !dbg !139, !tbaa !6
  %call = call i64 @panic_unwind(i64 %info2), !dbg !139
  store i64 %call, ptr %match.res, align 8, !dbg !139
  br label %match.end, !dbg !139

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !139
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !139

match.arm3:                                       ; preds = %match.next
  %info6 = load i64, ptr %info, align 8, !dbg !139, !tbaa !6
  %call7 = call i64 @panic_abort(i64 %info6), !dbg !139
  store i64 %call7, ptr %match.res, align 8, !dbg !139
  br label %match.end, !dbg !139

match.next5:                                      ; preds = %match.next
  %match.cmp9 = icmp eq i64 %tag, 2, !dbg !139
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !139

match.arm8:                                       ; preds = %match.next5
  %info10 = load i64, ptr %info, align 8, !dbg !139, !tbaa !6
  %call11 = call i64 @panic_halt(i64 %info10), !dbg !139
  store i64 %call11, ptr %match.res, align 8, !dbg !139
  br label %match.end, !dbg !139
}

define i64 @panic_unwind(i64 %0) !dbg !143 {
entry:
  %info = alloca i64, align 8, !dbg !139
  store i64 %0, ptr %info, align 8, !dbg !139
  %ctx = alloca i64, align 8, !dbg !147
  %info1 = load i64, ptr %info, align 8, !dbg !147, !tbaa !6
  %call = call i64 @new_unwind_context(i64 %info1, i64 0), !dbg !147
  store i64 %call, ptr %ctx, align 8, !dbg !147, !tbaa !6
    #dbg_declare(ptr %ctx, !145, !DIExpression(), !148)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !147, !tbaa !6
  %ref = load ptr, ptr %ctx, align 8, !dbg !147, !tbaa !149
  %call3 = call i64 @unwind_begin(ptr %ref), !dbg !147
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !147, !tbaa !6
  %ref5 = load ptr, ptr %ctx, align 8, !dbg !147, !tbaa !149
  %call6 = call i64 @unwind_complete(ptr %ref5), !dbg !147
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !151, !tbaa !6
  %s.ptr = inttoptr i64 %ctx7 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !151
  %info8 = load i64, ptr %field, align 8, !dbg !151
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !151, !tbaa !6
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !151
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !151
  %backtrace = load i64, ptr %field11, align 8, !dbg !151
  %call12 = call i64 @format_panic_full(i64 %info8, i64 %backtrace), !dbg !151
  %msg = alloca i64, align 8, !dbg !151
  store i64 %call12, ptr %msg, align 8, !dbg !151
    #dbg_declare(ptr %msg, !146, !DIExpression(), !152)
  %call13 = call i64 @eprintln(i64 %call12), !dbg !151
  ret i64 %call13, !dbg !151
}

define i64 @panic_abort(i64 %0) !dbg !153 {
entry:
  %info = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %info, align 8, !dbg !151
  %ctx = alloca i64, align 8, !dbg !157
  %info1 = load i64, ptr %info, align 8, !dbg !157, !tbaa !6
  %call = call i64 @new_unwind_context(i64 %info1, i64 1), !dbg !157
  store i64 %call, ptr %ctx, align 8, !dbg !157, !tbaa !6
    #dbg_declare(ptr %ctx, !155, !DIExpression(), !158)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !157, !tbaa !6
  %ref = load ptr, ptr %ctx, align 8, !dbg !157, !tbaa !149
  %call3 = call i64 @unwind_begin(ptr %ref), !dbg !157
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !157, !tbaa !6
  %ref5 = load ptr, ptr %ctx, align 8, !dbg !157, !tbaa !149
  %call6 = call i64 @unwind_complete(ptr %ref5), !dbg !157
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !159, !tbaa !6
  %s.ptr = inttoptr i64 %ctx7 to ptr, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !159
  %info8 = load i64, ptr %field, align 8, !dbg !159
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !159, !tbaa !6
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !159
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !159
  %backtrace = load i64, ptr %field11, align 8, !dbg !159
  %call12 = call i64 @format_panic_full(i64 %info8, i64 %backtrace), !dbg !159
  %msg = alloca i64, align 8, !dbg !159
  store i64 %call12, ptr %msg, align 8, !dbg !159
    #dbg_declare(ptr %msg, !156, !DIExpression(), !160)
  %call13 = call i64 @eprintln(i64 %call12), !dbg !159
  ret i64 %call13, !dbg !159
}

define i64 @panic_halt(i64 %0) !dbg !161 {
entry:
  %info = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %info, align 8, !dbg !159
  %info1 = load i64, ptr %info, align 8, !dbg !164, !tbaa !6
  %ref = load ptr, ptr %info, align 8, !dbg !164, !tbaa !149
  %call = call i64 @panic_info_location(ptr %ref), !dbg !164
  %loc = alloca i64, align 8, !dbg !164
  store i64 %call, ptr %loc, align 8, !dbg !164
    #dbg_declare(ptr %loc, !163, !DIExpression(), !165)
  %info2 = load i64, ptr %info, align 8, !dbg !164, !tbaa !6
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !164
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  %message = load i64, ptr %field, align 8, !dbg !164
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %message), !dbg !164
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !164
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %call), !dbg !164
  %call5 = call i64 @eprintln(i64 %concat4), !dbg !164
  ret i64 %call5, !dbg !164
}

define i64 @format_panic_full(i64 %0, i64 %1) !dbg !166 {
entry:
  %info = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %info, align 8, !dbg !164
  %bt = alloca i64, align 8, !dbg !164
  store i64 %1, ptr %bt, align 8, !dbg !164
  %info1 = load i64, ptr %info, align 8, !dbg !173, !tbaa !6
  %call = call i64 @panic_info_location(i64 %info1), !dbg !173
  %loc = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %loc, align 8, !dbg !173
    #dbg_declare(ptr %loc, !168, !DIExpression(), !174)
  %result = alloca i64, align 8, !dbg !175
  %info2 = load i64, ptr %info, align 8, !dbg !175, !tbaa !6
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !175
  %message = load i64, ptr %field, align 8, !dbg !175
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %message), !dbg !175
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !175
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %call), !dbg !175
  store i64 %concat4, ptr %result, align 8, !dbg !175, !tbaa !6
    #dbg_declare(ptr %result, !169, !DIExpression(), !176)
  %bt5 = load i64, ptr %bt, align 8, !dbg !175, !tbaa !6
  %call6 = call i64 @backtrace_is_empty(i64 %bt5), !dbg !175
  %not.cmp = icmp eq i64 %call6, 0, !dbg !175
  %not = zext i1 %not.cmp to i64, !dbg !175
  %cond = trunc i64 %not to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  %result7 = load i64, ptr %result, align 8, !dbg !177, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %result7), !dbg !177
  %concat8 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !177
  store i64 %concat8, ptr %result, align 8, !dbg !177, !tbaa !6
  %i = alloca i64, align 8, !dbg !178
  store i64 0, ptr %i, align 8, !dbg !178, !tbaa !6
    #dbg_declare(ptr %i, !170, !DIExpression(), !179)
  %bt9 = load i64, ptr %bt, align 8, !dbg !180, !tbaa !6
  %s.ptr10 = inttoptr i64 %bt9 to ptr, !dbg !180
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !180
  %frames = load i64, ptr %field11, align 8, !dbg !180
  %call12 = call i64 @List.len(i64 %frames), !dbg !180
  %len = alloca i64, align 8, !dbg !180
  store i64 %call12, ptr %len, align 8, !dbg !180
    #dbg_declare(ptr %len, !171, !DIExpression(), !181)
  br label %while.cond, !dbg !182

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else, %while.end
  %ifval62 = phi i64 [ 0, %while.end ], [ 0, %else ], !dbg !183
  %result63 = load i64, ptr %result, align 8, !dbg !184, !tbaa !6
  ret i64 %result63, !dbg !184

while.cond:                                       ; preds = %merge24, %then
  %i13 = load i64, ptr %i, align 8, !dbg !182, !tbaa !6
  %lt = icmp slt i64 %i13, %call12, !dbg !182
  %lt.i64 = zext i1 %lt to i64, !dbg !182
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !182
  br i1 %cond14, label %while.body, label %while.end, !dbg !182

while.body:                                       ; preds = %while.cond
  %bt15 = load i64, ptr %bt, align 8, !dbg !185, !tbaa !6
  %s.ptr16 = inttoptr i64 %bt15 to ptr, !dbg !185
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !185
  %frames18 = load i64, ptr %field17, align 8, !dbg !185
  %i19 = load i64, ptr %i, align 8, !dbg !185, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %frames18, i64 %i19), !dbg !185
  %f = alloca i64, align 8, !dbg !185
  store i64 %tget, ptr %f, align 8, !dbg !185
    #dbg_declare(ptr %f, !172, !DIExpression(), !186)
  %call20 = call i64 @frame_has_debug_info(i64 %tget), !dbg !185
  %cond21 = trunc i64 %call20 to i1, !dbg !185
  br i1 %cond21, label %then22, label %else23, !dbg !185

while.end:                                        ; preds = %while.cond
  br label %merge, !dbg !183

then22:                                           ; preds = %while.body
  %result25 = load i64, ptr %result, align 8, !dbg !187, !tbaa !6
  %istr26 = call i64 @__vela_i64_to_string(i64 %result25), !dbg !187
  %concat27 = call i64 @__vela_string_concat(i64 %istr26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !187
  %i28 = load i64, ptr %i, align 8, !dbg !187, !tbaa !6
  %istr29 = call i64 @__vela_i64_to_string(i64 %i28), !dbg !187
  %concat30 = call i64 @__vela_string_concat(i64 %concat27, i64 %istr29), !dbg !187
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !187
  %s.ptr32 = inttoptr i64 %tget to ptr, !dbg !187
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !187
  %function_name = load i64, ptr %field33, align 8, !dbg !187
  %concat34 = call i64 @__vela_string_concat(i64 %concat31, i64 %function_name), !dbg !187
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !187
  %s.ptr36 = inttoptr i64 %tget to ptr, !dbg !187
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !187
  %file = load i64, ptr %field37, align 8, !dbg !187
  %concat38 = call i64 @__vela_string_concat(i64 %concat35, i64 %file), !dbg !187
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !187
  %s.ptr40 = inttoptr i64 %tget to ptr, !dbg !187
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 3, !dbg !187
  %line = load i64, ptr %field41, align 8, !dbg !187
  %istr42 = call i64 @__vela_i64_to_string(i64 %line), !dbg !187
  %concat43 = call i64 @__vela_string_concat(i64 %concat39, i64 %istr42), !dbg !187
  %concat44 = call i64 @__vela_string_concat(i64 %concat43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !187
  %s.ptr45 = inttoptr i64 %tget to ptr, !dbg !187
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 4, !dbg !187
  %column = load i64, ptr %field46, align 8, !dbg !187
  %istr47 = call i64 @__vela_i64_to_string(i64 %column), !dbg !187
  %concat48 = call i64 @__vela_string_concat(i64 %concat44, i64 %istr47), !dbg !187
  store i64 %concat48, ptr %result, align 8, !dbg !187, !tbaa !6
  br label %merge24, !dbg !187

else23:                                           ; preds = %while.body
  %result49 = load i64, ptr %result, align 8, !dbg !188, !tbaa !6
  %istr50 = call i64 @__vela_i64_to_string(i64 %result49), !dbg !188
  %concat51 = call i64 @__vela_string_concat(i64 %istr50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !188
  %i52 = load i64, ptr %i, align 8, !dbg !188, !tbaa !6
  %istr53 = call i64 @__vela_i64_to_string(i64 %i52), !dbg !188
  %concat54 = call i64 @__vela_string_concat(i64 %concat51, i64 %istr53), !dbg !188
  %concat55 = call i64 @__vela_string_concat(i64 %concat54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !188
  %s.ptr56 = inttoptr i64 %tget to ptr, !dbg !188
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !188
  %address = load i64, ptr %field57, align 8, !dbg !188
  %istr58 = call i64 @__vela_i64_to_string(i64 %address), !dbg !188
  %concat59 = call i64 @__vela_string_concat(i64 %concat55, i64 %istr58), !dbg !188
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !188
  store i64 %concat60, ptr %result, align 8, !dbg !188, !tbaa !6
  br label %merge24, !dbg !188

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ %concat48, %then22 ], [ %concat60, %else23 ], !dbg !188
  %i61 = load i64, ptr %i, align 8, !dbg !183, !tbaa !6
  %add = add i64 %i61, 1, !dbg !183
  store i64 %add, ptr %i, align 8, !dbg !183, !tbaa !6
  br label %while.cond, !dbg !183
}

define i64 @format_panic_line_only(i64 %0, i64 %1) !dbg !189 {
entry:
  %info = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %info, align 8, !dbg !184
  %bt = alloca i64, align 8, !dbg !184
  store i64 %1, ptr %bt, align 8, !dbg !184
  %info1 = load i64, ptr %info, align 8, !dbg !196, !tbaa !6
  %call = call i64 @panic_info_location(i64 %info1), !dbg !196
  %loc = alloca i64, align 8, !dbg !196
  store i64 %call, ptr %loc, align 8, !dbg !196
    #dbg_declare(ptr %loc, !191, !DIExpression(), !197)
  %result = alloca i64, align 8, !dbg !198
  %info2 = load i64, ptr %info, align 8, !dbg !198, !tbaa !6
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !198
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !198
  %message = load i64, ptr %field, align 8, !dbg !198
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %message), !dbg !198
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !198
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %call), !dbg !198
  store i64 %concat4, ptr %result, align 8, !dbg !198, !tbaa !6
    #dbg_declare(ptr %result, !192, !DIExpression(), !199)
  %bt5 = load i64, ptr %bt, align 8, !dbg !198, !tbaa !6
  %call6 = call i64 @backtrace_is_empty(i64 %bt5), !dbg !198
  %not.cmp = icmp eq i64 %call6, 0, !dbg !198
  %not = zext i1 %not.cmp to i64, !dbg !198
  %cond = trunc i64 %not to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

then:                                             ; preds = %entry
  %result7 = load i64, ptr %result, align 8, !dbg !200, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %result7), !dbg !200
  %concat8 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !200
  store i64 %concat8, ptr %result, align 8, !dbg !200, !tbaa !6
  %i = alloca i64, align 8, !dbg !201
  store i64 0, ptr %i, align 8, !dbg !201, !tbaa !6
    #dbg_declare(ptr %i, !193, !DIExpression(), !202)
  %bt9 = load i64, ptr %bt, align 8, !dbg !203, !tbaa !6
  %s.ptr10 = inttoptr i64 %bt9 to ptr, !dbg !203
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !203
  %frames = load i64, ptr %field11, align 8, !dbg !203
  %call12 = call i64 @List.len(i64 %frames), !dbg !203
  %len = alloca i64, align 8, !dbg !203
  store i64 %call12, ptr %len, align 8, !dbg !203
    #dbg_declare(ptr %len, !194, !DIExpression(), !204)
  br label %while.cond, !dbg !205

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else, %while.end
  %ifval60 = phi i64 [ 0, %while.end ], [ 0, %else ], !dbg !206
  %result61 = load i64, ptr %result, align 8, !dbg !207, !tbaa !6
  ret i64 %result61, !dbg !207

while.cond:                                       ; preds = %merge24, %then
  %i13 = load i64, ptr %i, align 8, !dbg !205, !tbaa !6
  %lt = icmp slt i64 %i13, %call12, !dbg !205
  %lt.i64 = zext i1 %lt to i64, !dbg !205
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !205
  br i1 %cond14, label %while.body, label %while.end, !dbg !205

while.body:                                       ; preds = %while.cond
  %bt15 = load i64, ptr %bt, align 8, !dbg !208, !tbaa !6
  %s.ptr16 = inttoptr i64 %bt15 to ptr, !dbg !208
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !208
  %frames18 = load i64, ptr %field17, align 8, !dbg !208
  %i19 = load i64, ptr %i, align 8, !dbg !208, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %frames18, i64 %i19), !dbg !208
  %f = alloca i64, align 8, !dbg !208
  store i64 %tget, ptr %f, align 8, !dbg !208
    #dbg_declare(ptr %f, !195, !DIExpression(), !209)
  %call20 = call i64 @frame_has_debug_info(i64 %tget), !dbg !208
  %cond21 = trunc i64 %call20 to i1, !dbg !208
  br i1 %cond21, label %then22, label %else23, !dbg !208

while.end:                                        ; preds = %while.cond
  br label %merge, !dbg !206

then22:                                           ; preds = %while.body
  %result25 = load i64, ptr %result, align 8, !dbg !210, !tbaa !6
  %istr26 = call i64 @__vela_i64_to_string(i64 %result25), !dbg !210
  %concat27 = call i64 @__vela_string_concat(i64 %istr26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !210
  %i28 = load i64, ptr %i, align 8, !dbg !210, !tbaa !6
  %istr29 = call i64 @__vela_i64_to_string(i64 %i28), !dbg !210
  %concat30 = call i64 @__vela_string_concat(i64 %concat27, i64 %istr29), !dbg !210
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !210
  %s.ptr32 = inttoptr i64 %tget to ptr, !dbg !210
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !210
  %address = load i64, ptr %field33, align 8, !dbg !210
  %istr34 = call i64 @__vela_i64_to_string(i64 %address), !dbg !210
  %concat35 = call i64 @__vela_string_concat(i64 %concat31, i64 %istr34), !dbg !210
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !210
  %s.ptr37 = inttoptr i64 %tget to ptr, !dbg !210
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 2, !dbg !210
  %file = load i64, ptr %field38, align 8, !dbg !210
  %concat39 = call i64 @__vela_string_concat(i64 %concat36, i64 %file), !dbg !210
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !210
  %s.ptr41 = inttoptr i64 %tget to ptr, !dbg !210
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !210
  %line = load i64, ptr %field42, align 8, !dbg !210
  %istr43 = call i64 @__vela_i64_to_string(i64 %line), !dbg !210
  %concat44 = call i64 @__vela_string_concat(i64 %concat40, i64 %istr43), !dbg !210
  %concat45 = call i64 @__vela_string_concat(i64 %concat44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !210
  store i64 %concat45, ptr %result, align 8, !dbg !210, !tbaa !6
  br label %merge24, !dbg !210

else23:                                           ; preds = %while.body
  %result46 = load i64, ptr %result, align 8, !dbg !211, !tbaa !6
  %istr47 = call i64 @__vela_i64_to_string(i64 %result46), !dbg !211
  %concat48 = call i64 @__vela_string_concat(i64 %istr47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !211
  %i49 = load i64, ptr %i, align 8, !dbg !211, !tbaa !6
  %istr50 = call i64 @__vela_i64_to_string(i64 %i49), !dbg !211
  %concat51 = call i64 @__vela_string_concat(i64 %concat48, i64 %istr50), !dbg !211
  %concat52 = call i64 @__vela_string_concat(i64 %concat51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !211
  %s.ptr53 = inttoptr i64 %tget to ptr, !dbg !211
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !211
  %address55 = load i64, ptr %field54, align 8, !dbg !211
  %istr56 = call i64 @__vela_i64_to_string(i64 %address55), !dbg !211
  %concat57 = call i64 @__vela_string_concat(i64 %concat52, i64 %istr56), !dbg !211
  %concat58 = call i64 @__vela_string_concat(i64 %concat57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !211
  store i64 %concat58, ptr %result, align 8, !dbg !211, !tbaa !6
  br label %merge24, !dbg !211

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ %concat45, %then22 ], [ %concat58, %else23 ], !dbg !211
  %i59 = load i64, ptr %i, align 8, !dbg !206, !tbaa !6
  %add = add i64 %i59, 1, !dbg !206
  store i64 %add, ptr %i, align 8, !dbg !206, !tbaa !6
  br label %while.cond, !dbg !206
}

define i64 @format_panic_address_only(i64 %0, i64 %1) !dbg !212 {
entry:
  %info = alloca i64, align 8, !dbg !207
  store i64 %0, ptr %info, align 8, !dbg !207
  %bt = alloca i64, align 8, !dbg !207
  store i64 %1, ptr %bt, align 8, !dbg !207
  %info1 = load i64, ptr %info, align 8, !dbg !219, !tbaa !6
  %call = call i64 @panic_info_location(i64 %info1), !dbg !219
  %loc = alloca i64, align 8, !dbg !219
  store i64 %call, ptr %loc, align 8, !dbg !219
    #dbg_declare(ptr %loc, !214, !DIExpression(), !220)
  %result = alloca i64, align 8, !dbg !221
  %info2 = load i64, ptr %info, align 8, !dbg !221, !tbaa !6
  %s.ptr = inttoptr i64 %info2 to ptr, !dbg !221
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !221
  %message = load i64, ptr %field, align 8, !dbg !221
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %message), !dbg !221
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !221
  %concat4 = call i64 @__vela_string_concat(i64 %concat3, i64 %call), !dbg !221
  store i64 %concat4, ptr %result, align 8, !dbg !221, !tbaa !6
    #dbg_declare(ptr %result, !215, !DIExpression(), !222)
  %bt5 = load i64, ptr %bt, align 8, !dbg !221, !tbaa !6
  %call6 = call i64 @backtrace_is_empty(i64 %bt5), !dbg !221
  %not.cmp = icmp eq i64 %call6, 0, !dbg !221
  %not = zext i1 %not.cmp to i64, !dbg !221
  %cond = trunc i64 %not to i1, !dbg !221
  br i1 %cond, label %then, label %else, !dbg !221

then:                                             ; preds = %entry
  %result7 = load i64, ptr %result, align 8, !dbg !223, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %result7), !dbg !223
  %concat8 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !223
  store i64 %concat8, ptr %result, align 8, !dbg !223, !tbaa !6
  %i = alloca i64, align 8, !dbg !224
  store i64 0, ptr %i, align 8, !dbg !224, !tbaa !6
    #dbg_declare(ptr %i, !216, !DIExpression(), !225)
  %bt9 = load i64, ptr %bt, align 8, !dbg !226, !tbaa !6
  %s.ptr10 = inttoptr i64 %bt9 to ptr, !dbg !226
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !226
  %frames = load i64, ptr %field11, align 8, !dbg !226
  %call12 = call i64 @List.len(i64 %frames), !dbg !226
  %len = alloca i64, align 8, !dbg !226
  store i64 %call12, ptr %len, align 8, !dbg !226
    #dbg_declare(ptr %len, !217, !DIExpression(), !227)
  br label %while.cond, !dbg !228

else:                                             ; preds = %entry
  br label %merge, !dbg !229

merge:                                            ; preds = %else, %while.end
  %ifval = phi i64 [ 0, %while.end ], [ 0, %else ], !dbg !229
  %result33 = load i64, ptr %result, align 8, !dbg !230, !tbaa !6
  ret i64 %result33, !dbg !230

while.cond:                                       ; preds = %while.body, %then
  %i13 = load i64, ptr %i, align 8, !dbg !228, !tbaa !6
  %lt = icmp slt i64 %i13, %call12, !dbg !228
  %lt.i64 = zext i1 %lt to i64, !dbg !228
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !228
  br i1 %cond14, label %while.body, label %while.end, !dbg !228

while.body:                                       ; preds = %while.cond
  %bt15 = load i64, ptr %bt, align 8, !dbg !231, !tbaa !6
  %s.ptr16 = inttoptr i64 %bt15 to ptr, !dbg !231
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !231
  %frames18 = load i64, ptr %field17, align 8, !dbg !231
  %i19 = load i64, ptr %i, align 8, !dbg !231, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %frames18, i64 %i19), !dbg !231
  %f = alloca i64, align 8, !dbg !231
  store i64 %tget, ptr %f, align 8, !dbg !231
    #dbg_declare(ptr %f, !218, !DIExpression(), !232)
  %result20 = load i64, ptr %result, align 8, !dbg !233, !tbaa !6
  %istr21 = call i64 @__vela_i64_to_string(i64 %result20), !dbg !233
  %concat22 = call i64 @__vela_string_concat(i64 %istr21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !233
  %i23 = load i64, ptr %i, align 8, !dbg !233, !tbaa !6
  %istr24 = call i64 @__vela_i64_to_string(i64 %i23), !dbg !233
  %concat25 = call i64 @__vela_string_concat(i64 %concat22, i64 %istr24), !dbg !233
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !233
  %s.ptr27 = inttoptr i64 %tget to ptr, !dbg !233
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !233
  %address = load i64, ptr %field28, align 8, !dbg !233
  %istr29 = call i64 @__vela_i64_to_string(i64 %address), !dbg !233
  %concat30 = call i64 @__vela_string_concat(i64 %concat26, i64 %istr29), !dbg !233
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !233
  store i64 %concat31, ptr %result, align 8, !dbg !233, !tbaa !6
  %i32 = load i64, ptr %i, align 8, !dbg !229, !tbaa !6
  %add = add i64 %i32, 1, !dbg !229
  store i64 %add, ptr %i, align 8, !dbg !229, !tbaa !6
  br label %while.cond, !dbg !229

while.end:                                        ; preds = %while.cond
  br label %merge, !dbg !229
}

define i64 @format_panic_message(i64 %0, i64 %1) !dbg !234 {
entry:
  %info = alloca i64, align 8, !dbg !230
  store i64 %0, ptr %info, align 8, !dbg !230
  %strategy = alloca i64, align 8, !dbg !230
  store i64 %1, ptr %strategy, align 8, !dbg !230
  %info1 = load i64, ptr %info, align 8, !dbg !237, !tbaa !6
  %call = call i64 @panic_info_location(i64 %info1), !dbg !237
  %loc = alloca i64, align 8, !dbg !237
  store i64 %call, ptr %loc, align 8, !dbg !237
    #dbg_declare(ptr %loc, !236, !DIExpression(), !238)
  %strategy2 = load i64, ptr %strategy, align 8, !dbg !237, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !237
  store i64 0, ptr %match.res, align 8, !dbg !237
  %tag = and i64 %strategy2, 255, !dbg !237
  %match.cmp = icmp eq i64 %tag, 0, !dbg !237
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !237

match.end:                                        ; preds = %match.next9
  %match.val = load i64, ptr %match.res, align 8, !dbg !239
  ret i64 %match.val, !dbg !239

match.arm:                                        ; preds = %entry
  %info3 = load i64, ptr %info, align 8, !dbg !240, !tbaa !6
  %s.ptr = inttoptr i64 %info3 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !240
  %message = load i64, ptr %field, align 8, !dbg !240
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %message), !dbg !240
  %concat4 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !240
  %concat5 = call i64 @__vela_string_concat(i64 %concat4, i64 %call), !dbg !240
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !240
  ret i64 %concat6, !dbg !240

match.next:                                       ; preds = %entry
  %match.cmp8 = icmp eq i64 %tag, 1, !dbg !240
  br i1 %match.cmp8, label %match.arm7, label %match.next9, !dbg !240

match.arm7:                                       ; preds = %match.next
  %info10 = load i64, ptr %info, align 8, !dbg !241, !tbaa !6
  %s.ptr11 = inttoptr i64 %info10 to ptr, !dbg !241
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !241
  %message13 = load i64, ptr %field12, align 8, !dbg !241
  %concat14 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 %message13), !dbg !241
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !241
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 %call), !dbg !241
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !241
  ret i64 %concat17, !dbg !241

match.next9:                                      ; preds = %match.next
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !241
  br i1 %match.cmp19, label %match.arm18, label %match.end, !dbg !241

match.arm18:                                      ; preds = %match.next9
  %info20 = load i64, ptr %info, align 8, !dbg !239, !tbaa !6
  %s.ptr21 = inttoptr i64 %info20 to ptr, !dbg !239
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !239
  %message23 = load i64, ptr %field22, align 8, !dbg !239
  %concat24 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 %message23), !dbg !239
  %concat25 = call i64 @__vela_string_concat(i64 %concat24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !239
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 %call), !dbg !239
  ret i64 %concat26, !dbg !239
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/panic/unwind.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_panic_info", linkageName: "new_panic_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 95, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "panic_info_summary", linkageName: "panic_info_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "loc", scope: !10, file: !1, line: 105, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 105, column: 5, scope: !10)
!15 = !DILocation(line: 105, scope: !10)
!16 = !DILocation(line: 106, column: 5, scope: !10)
!17 = distinct !DISubprogram(name: "panic_info_location", linkageName: "panic_info_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 111, column: 5, scope: !17)
!19 = distinct !DISubprogram(name: "new_frame", linkageName: "new_frame", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 120, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "unknown_frame", linkageName: "unknown_frame", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 132, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "frame_has_debug_info", linkageName: "frame_has_debug_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 145, column: 9, scope: !23)
!25 = !DILocation(line: 148, column: 9, scope: !23)
!26 = !DILocation(line: 150, column: 5, scope: !23)
!27 = distinct !DISubprogram(name: "frame_summary", linkageName: "frame_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 158, column: 9, scope: !27)
!29 = !DILocation(line: 160, column: 5, scope: !27)
!30 = distinct !DISubprogram(name: "new_backtrace", linkageName: "new_backtrace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 169, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "backtrace_push", linkageName: "backtrace_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !33)
!33 = !{!34, !35, !36}
!34 = !DILocalVariable(name: "count", scope: !32, file: !1, line: 179, type: !13)
!35 = !DILocalVariable(name: "idx", scope: !32, file: !1, line: 180, type: !13)
!36 = !DILocalVariable(name: "len", scope: !32, file: !1, line: 181, type: !13)
!37 = !DILocation(line: 179, column: 5, scope: !32)
!38 = !DILocation(line: 179, scope: !32)
!39 = !DILocation(line: 180, column: 5, scope: !32)
!40 = !DILocation(line: 180, scope: !32)
!41 = !DILocation(line: 181, column: 5, scope: !32)
!42 = !DILocation(line: 181, scope: !32)
!43 = !DILocation(line: 182, column: 5, scope: !32)
!44 = !DILocation(line: 183, column: 15, scope: !32)
!45 = !DILocation(line: 184, column: 13, scope: !32)
!46 = !DILocation(line: 187, column: 9, scope: !32)
!47 = distinct !DISubprogram(name: "backtrace_depth", linkageName: "backtrace_depth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51}
!49 = !DILocalVariable(name: "count", scope: !47, file: !1, line: 194, type: !13)
!50 = !DILocalVariable(name: "idx", scope: !47, file: !1, line: 195, type: !13)
!51 = !DILocalVariable(name: "len", scope: !47, file: !1, line: 196, type: !13)
!52 = !DILocation(line: 194, column: 5, scope: !47)
!53 = !DILocation(line: 194, scope: !47)
!54 = !DILocation(line: 195, column: 5, scope: !47)
!55 = !DILocation(line: 195, scope: !47)
!56 = !DILocation(line: 196, column: 5, scope: !47)
!57 = !DILocation(line: 196, scope: !47)
!58 = !DILocation(line: 197, column: 5, scope: !47)
!59 = !DILocation(line: 198, column: 15, scope: !47)
!60 = !DILocation(line: 199, column: 13, scope: !47)
!61 = !DILocation(line: 201, column: 5, scope: !47)
!62 = distinct !DISubprogram(name: "backtrace_is_empty", linkageName: "backtrace_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 206, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "backtrace_format", linkageName: "backtrace_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68, !69, !70}
!66 = !DILocalVariable(name: "result", scope: !64, file: !1, line: 219, type: !13)
!67 = !DILocalVariable(name: "i", scope: !64, file: !1, line: 220, type: !13)
!68 = !DILocalVariable(name: "len", scope: !64, file: !1, line: 221, type: !13)
!69 = !DILocalVariable(name: "f", scope: !64, file: !1, line: 223, type: !13)
!70 = !DILocalVariable(name: "summary", scope: !64, file: !1, line: 224, type: !13)
!71 = !DILocation(line: 217, column: 9, scope: !64)
!72 = !DILocation(line: 219, column: 5, scope: !64)
!73 = !DILocation(line: 219, scope: !64)
!74 = !DILocation(line: 220, column: 5, scope: !64)
!75 = !DILocation(line: 220, scope: !64)
!76 = !DILocation(line: 221, column: 5, scope: !64)
!77 = !DILocation(line: 221, scope: !64)
!78 = !DILocation(line: 222, column: 5, scope: !64)
!79 = !DILocation(line: 223, column: 9, scope: !64)
!80 = !DILocation(line: 223, scope: !64)
!81 = !DILocation(line: 224, column: 9, scope: !64)
!82 = !DILocation(line: 224, scope: !64)
!83 = !DILocation(line: 225, column: 16, scope: !64)
!84 = !DILocation(line: 226, column: 11, scope: !64)
!85 = !DILocation(line: 228, column: 5, scope: !64)
!86 = distinct !DISubprogram(name: "backtrace_format_compact", linkageName: "backtrace_format_compact", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90, !91}
!88 = !DILocalVariable(name: "result", scope: !86, file: !1, line: 237, type: !13)
!89 = !DILocalVariable(name: "i", scope: !86, file: !1, line: 238, type: !13)
!90 = !DILocalVariable(name: "len", scope: !86, file: !1, line: 239, type: !13)
!91 = !DILocalVariable(name: "f", scope: !86, file: !1, line: 241, type: !13)
!92 = !DILocation(line: 235, column: 9, scope: !86)
!93 = !DILocation(line: 237, column: 5, scope: !86)
!94 = !DILocation(line: 237, scope: !86)
!95 = !DILocation(line: 238, column: 5, scope: !86)
!96 = !DILocation(line: 238, scope: !86)
!97 = !DILocation(line: 239, column: 5, scope: !86)
!98 = !DILocation(line: 239, scope: !86)
!99 = !DILocation(line: 240, column: 5, scope: !86)
!100 = !DILocation(line: 241, column: 9, scope: !86)
!101 = !DILocation(line: 241, scope: !86)
!102 = !DILocation(line: 242, column: 16, scope: !86)
!103 = !DILocation(line: 243, column: 11, scope: !86)
!104 = !DILocation(line: 245, column: 5, scope: !86)
!105 = distinct !DISubprogram(name: "new_unwind_context", linkageName: "new_unwind_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!106 = !DILocation(line: 256, column: 5, scope: !105)
!107 = distinct !DISubprogram(name: "unwind_begin", linkageName: "unwind_begin", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!108 = !DILocation(line: 268, column: 26, scope: !107)
!109 = !DILocation(line: 269, column: 28, scope: !107)
!110 = distinct !DISubprogram(name: "unwind_process_frame", linkageName: "unwind_process_frame", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 278, column: 9, scope: !110)
!112 = !DILocation(line: 281, column: 24, scope: !110)
!113 = distinct !DISubprogram(name: "unwind_complete", linkageName: "unwind_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 287, column: 22, scope: !113)
!115 = distinct !DISubprogram(name: "unwind_is_active", linkageName: "unwind_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!116 = !DILocation(line: 292, column: 5, scope: !115)
!117 = distinct !DISubprogram(name: "unwind_summary", linkageName: "unwind_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119, !120, !121}
!119 = !DILocalVariable(name: "strat", scope: !117, file: !1, line: 298, type: !13)
!120 = !DILocalVariable(name: "info", scope: !117, file: !1, line: 299, type: !13)
!121 = !DILocalVariable(name: "loc", scope: !117, file: !1, line: 300, type: !13)
!122 = !DILocation(line: 298, column: 5, scope: !117)
!123 = !DILocation(line: 298, scope: !117)
!124 = !DILocation(line: 299, column: 5, scope: !117)
!125 = !DILocation(line: 299, scope: !117)
!126 = !DILocation(line: 300, column: 5, scope: !117)
!127 = !DILocation(line: 300, scope: !117)
!128 = !DILocation(line: 302, column: 9, scope: !117)
!129 = !DILocation(line: 304, column: 5, scope: !117)
!130 = distinct !DISubprogram(name: "panic_strategy_name", linkageName: "panic_strategy_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 316, column: 33, scope: !130)
!132 = !DILocation(line: 314, column: 35, scope: !130)
!133 = !DILocation(line: 315, column: 34, scope: !130)
!134 = distinct !DISubprogram(name: "panic_strategy_runs_defers", linkageName: "panic_strategy_runs_defers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 326, column: 33, scope: !134)
!136 = !DILocation(line: 324, column: 35, scope: !134)
!137 = !DILocation(line: 325, column: 34, scope: !134)
!138 = distinct !DISubprogram(name: "panic_strategy_captures_trace", linkageName: "panic_strategy_captures_trace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = !DILocation(line: 336, column: 33, scope: !138)
!140 = !DILocation(line: 334, column: 35, scope: !138)
!141 = !DILocation(line: 335, column: 34, scope: !138)
!142 = distinct !DISubprogram(name: "panic_with_strategy", linkageName: "panic_with_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = distinct !DISubprogram(name: "panic_unwind", linkageName: "panic_unwind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146}
!145 = !DILocalVariable(name: "ctx", scope: !143, file: !1, line: 359, type: !13)
!146 = !DILocalVariable(name: "msg", scope: !143, file: !1, line: 363, type: !13)
!147 = !DILocation(line: 359, column: 5, scope: !143)
!148 = !DILocation(line: 359, scope: !143)
!149 = !{!150, !150, i64 0}
!150 = !{!"vela_ptr", !8, i64 0}
!151 = !DILocation(line: 363, column: 5, scope: !143)
!152 = !DILocation(line: 363, scope: !143)
!153 = distinct !DISubprogram(name: "panic_abort", linkageName: "panic_abort", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155, !156}
!155 = !DILocalVariable(name: "ctx", scope: !153, file: !1, line: 372, type: !13)
!156 = !DILocalVariable(name: "msg", scope: !153, file: !1, line: 377, type: !13)
!157 = !DILocation(line: 372, column: 5, scope: !153)
!158 = !DILocation(line: 372, scope: !153)
!159 = !DILocation(line: 377, column: 5, scope: !153)
!160 = !DILocation(line: 377, scope: !153)
!161 = distinct !DISubprogram(name: "panic_halt", linkageName: "panic_halt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163}
!163 = !DILocalVariable(name: "loc", scope: !161, file: !1, line: 385, type: !13)
!164 = !DILocation(line: 385, column: 5, scope: !161)
!165 = !DILocation(line: 385, scope: !161)
!166 = distinct !DISubprogram(name: "format_panic_full", linkageName: "format_panic_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168, !169, !170, !171, !172}
!168 = !DILocalVariable(name: "loc", scope: !166, file: !1, line: 401, type: !13)
!169 = !DILocalVariable(name: "result", scope: !166, file: !1, line: 402, type: !13)
!170 = !DILocalVariable(name: "i", scope: !166, file: !1, line: 405, type: !13)
!171 = !DILocalVariable(name: "len", scope: !166, file: !1, line: 406, type: !13)
!172 = !DILocalVariable(name: "f", scope: !166, file: !1, line: 408, type: !13)
!173 = !DILocation(line: 401, column: 5, scope: !166)
!174 = !DILocation(line: 401, scope: !166)
!175 = !DILocation(line: 402, column: 5, scope: !166)
!176 = !DILocation(line: 402, scope: !166)
!177 = !DILocation(line: 404, column: 16, scope: !166)
!178 = !DILocation(line: 405, column: 9, scope: !166)
!179 = !DILocation(line: 405, scope: !166)
!180 = !DILocation(line: 406, column: 9, scope: !166)
!181 = !DILocation(line: 406, scope: !166)
!182 = !DILocation(line: 407, column: 9, scope: !166)
!183 = !DILocation(line: 414, column: 15, scope: !166)
!184 = !DILocation(line: 417, column: 5, scope: !166)
!185 = !DILocation(line: 408, column: 13, scope: !166)
!186 = !DILocation(line: 408, scope: !166)
!187 = !DILocation(line: 410, column: 24, scope: !166)
!188 = !DILocation(line: 412, column: 24, scope: !166)
!189 = distinct !DISubprogram(name: "format_panic_line_only", linkageName: "format_panic_line_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194, !195}
!191 = !DILocalVariable(name: "loc", scope: !189, file: !1, line: 426, type: !13)
!192 = !DILocalVariable(name: "result", scope: !189, file: !1, line: 427, type: !13)
!193 = !DILocalVariable(name: "i", scope: !189, file: !1, line: 430, type: !13)
!194 = !DILocalVariable(name: "len", scope: !189, file: !1, line: 431, type: !13)
!195 = !DILocalVariable(name: "f", scope: !189, file: !1, line: 433, type: !13)
!196 = !DILocation(line: 426, column: 5, scope: !189)
!197 = !DILocation(line: 426, scope: !189)
!198 = !DILocation(line: 427, column: 5, scope: !189)
!199 = !DILocation(line: 427, scope: !189)
!200 = !DILocation(line: 429, column: 16, scope: !189)
!201 = !DILocation(line: 430, column: 9, scope: !189)
!202 = !DILocation(line: 430, scope: !189)
!203 = !DILocation(line: 431, column: 9, scope: !189)
!204 = !DILocation(line: 431, scope: !189)
!205 = !DILocation(line: 432, column: 9, scope: !189)
!206 = !DILocation(line: 439, column: 15, scope: !189)
!207 = !DILocation(line: 442, column: 5, scope: !189)
!208 = !DILocation(line: 433, column: 13, scope: !189)
!209 = !DILocation(line: 433, scope: !189)
!210 = !DILocation(line: 435, column: 24, scope: !189)
!211 = !DILocation(line: 437, column: 24, scope: !189)
!212 = distinct !DISubprogram(name: "format_panic_address_only", linkageName: "format_panic_address_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214, !215, !216, !217, !218}
!214 = !DILocalVariable(name: "loc", scope: !212, file: !1, line: 451, type: !13)
!215 = !DILocalVariable(name: "result", scope: !212, file: !1, line: 452, type: !13)
!216 = !DILocalVariable(name: "i", scope: !212, file: !1, line: 455, type: !13)
!217 = !DILocalVariable(name: "len", scope: !212, file: !1, line: 456, type: !13)
!218 = !DILocalVariable(name: "f", scope: !212, file: !1, line: 458, type: !13)
!219 = !DILocation(line: 451, column: 5, scope: !212)
!220 = !DILocation(line: 451, scope: !212)
!221 = !DILocation(line: 452, column: 5, scope: !212)
!222 = !DILocation(line: 452, scope: !212)
!223 = !DILocation(line: 454, column: 16, scope: !212)
!224 = !DILocation(line: 455, column: 9, scope: !212)
!225 = !DILocation(line: 455, scope: !212)
!226 = !DILocation(line: 456, column: 9, scope: !212)
!227 = !DILocation(line: 456, scope: !212)
!228 = !DILocation(line: 457, column: 9, scope: !212)
!229 = !DILocation(line: 460, column: 15, scope: !212)
!230 = !DILocation(line: 463, column: 5, scope: !212)
!231 = !DILocation(line: 458, column: 13, scope: !212)
!232 = !DILocation(line: 458, scope: !212)
!233 = !DILocation(line: 459, column: 20, scope: !212)
!234 = distinct !DISubprogram(name: "format_panic_message", linkageName: "format_panic_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !235)
!235 = !{!236}
!236 = !DILocalVariable(name: "loc", scope: !234, file: !1, line: 469, type: !13)
!237 = !DILocation(line: 469, column: 5, scope: !234)
!238 = !DILocation(line: 469, scope: !234)
!239 = !DILocation(line: 478, column: 13, scope: !234)
!240 = !DILocation(line: 472, column: 13, scope: !234)
!241 = !DILocation(line: 475, column: 13, scope: !234)
