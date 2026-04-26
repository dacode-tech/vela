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

declare void @eprintln(ptr)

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

define i64 @PanicInfo.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @PanicInfo.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PanicInfo.__field_get_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %file = load i64, ptr %f.ptr, align 8
  ret i64 %file
}

define i64 @PanicInfo.__field_set_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PanicInfo.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @PanicInfo.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PanicInfo.__field_get_column(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %column = load i64, ptr %f.ptr, align 8
  ret i64 %column
}

define i64 @PanicInfo.__field_set_column(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_address(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %address = load i64, ptr %f.ptr, align 8
  ret i64 %address
}

define i64 @Frame.__field_set_address(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_function_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %function_name = load i64, ptr %f.ptr, align 8
  ret i64 %function_name
}

define i64 @Frame.__field_set_function_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %file = load i64, ptr %f.ptr, align 8
  ret i64 %file
}

define i64 @Frame.__field_set_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_line(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %line = load i64, ptr %f.ptr, align 8
  ret i64 %line
}

define i64 @Frame.__field_set_line(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Frame.__field_get_column(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %column = load i64, ptr %f.ptr, align 8
  ret i64 %column
}

define i64 @Frame.__field_set_column(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Backtrace.__field_get_frames(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %frames = load i64, ptr %f.ptr, align 8
  ret i64 %frames
}

define i64 @Backtrace.__field_set_frames(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Backtrace.__field_get_max_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %max_depth = load i64, ptr %f.ptr, align 8
  ret i64 %max_depth
}

define i64 @Backtrace.__field_set_max_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_info(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %info = load i64, ptr %f.ptr, align 8
  ret i64 %info
}

define i64 @UnwindContext.__field_set_info(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_strategy(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %strategy = load i64, ptr %f.ptr, align 8
  ret i64 %strategy
}

define i64 @UnwindContext.__field_set_strategy(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_backtrace(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %backtrace = load i64, ptr %f.ptr, align 8
  ret i64 %backtrace
}

define i64 @UnwindContext.__field_set_backtrace(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_is_unwinding(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_unwinding = load i64, ptr %f.ptr, align 8
  ret i64 %is_unwinding
}

define i64 @UnwindContext.__field_set_is_unwinding(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnwindContext.__field_get_frames_unwound(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %frames_unwound = load i64, ptr %f.ptr, align 8
  ret i64 %frames_unwound
}

define i64 @UnwindContext.__field_set_frames_unwound(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_panic_info(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !2 {
entry:
  %message = alloca ptr, align 8
  store ptr %0, ptr %message, align 8
  %file = alloca ptr, align 8
  store ptr %1, ptr %file, align 8
  %line = alloca i64, align 8
  store i64 %2, ptr %line, align 8
  %column = alloca i64, align 8
  store i64 %3, ptr %column, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %message1 = load ptr, ptr %message, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %message1 to i64, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %v.i64, ptr %field, align 8, !dbg !5
  %file2 = load ptr, ptr %file, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %file2 to i64, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %v.i643, ptr %field4, align 8, !dbg !5
  %line5 = load i64, ptr %line, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %line5, ptr %field6, align 8, !dbg !5
  %column7 = load i64, ptr %column, align 8, !dbg !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %column7, ptr %field8, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @panic_info_summary(ptr %0) !dbg !6 {
entry:
  %info = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %info, align 8, !dbg !5
  %info1 = load ptr, ptr %info, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !10
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %call = call ptr @panic_info_location(ptr %a.ptr), !dbg !10
  %r.nat = ptrtoint ptr %call to i64, !dbg !10
  %loc = alloca i64, align 8, !dbg !10
  store i64 %r.nat, ptr %loc, align 8, !dbg !10
    #dbg_declare(ptr %loc, !8, !DIExpression(), !11)
  %info2 = load ptr, ptr %info, align 8, !dbg !12
  %field = call i64 @PanicInfo.__field_get_message(ptr %info2), !dbg !12
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %field), !dbg !12
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !12
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !12
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !12
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %r.nat), !dbg !12
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !12
  %ret.ptr = inttoptr i64 %concat.i646 to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12
}

define ptr @panic_info_location(ptr %0) !dbg !13 {
entry:
  %info = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %info, align 8, !dbg !12
  %info1 = load ptr, ptr %info, align 8, !dbg !14
  %field = call i64 @PanicInfo.__field_get_file(ptr %info1), !dbg !14
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !14
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !14
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !14
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !14
  %info2 = load ptr, ptr %info, align 8, !dbg !14
  %field3 = call i64 @PanicInfo.__field_get_line(ptr %info2), !dbg !14
  %istr4 = call ptr @__vela_i64_to_string(i64 %field3), !dbg !14
  %istr.i645 = ptrtoint ptr %istr4 to i64, !dbg !14
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i645), !dbg !14
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !14
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !14
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !14
  %info10 = load ptr, ptr %info, align 8, !dbg !14
  %field11 = call i64 @PanicInfo.__field_get_column(ptr %info10), !dbg !14
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !14
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !14
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !14
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !14
  %ret.ptr = inttoptr i64 %concat.i6415 to ptr, !dbg !14
  ret ptr %ret.ptr, !dbg !14
}

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

define ptr @new_frame(i64 %0, ptr %1, ptr %2, i64 %3, i64 %4) !dbg !15 {
entry:
  %address = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %address, align 8, !dbg !14
  %function_name = alloca ptr, align 8, !dbg !14
  store ptr %1, ptr %function_name, align 8, !dbg !14
  %file = alloca ptr, align 8, !dbg !14
  store ptr %2, ptr %file, align 8, !dbg !14
  %line = alloca i64, align 8, !dbg !14
  store i64 %3, ptr %line, align 8, !dbg !14
  %column = alloca i64, align 8, !dbg !14
  store i64 %4, ptr %column, align 8, !dbg !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %address1 = load i64, ptr %address, align 8, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 %address1, ptr %field, align 8, !dbg !16
  %function_name2 = load ptr, ptr %function_name, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %function_name2 to i64, !dbg !16
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %v.i64, ptr %field3, align 8, !dbg !16
  %file4 = load ptr, ptr %file, align 8, !dbg !16
  %v.i645 = ptrtoint ptr %file4 to i64, !dbg !16
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 %v.i645, ptr %field6, align 8, !dbg !16
  %line7 = load i64, ptr %line, align 8, !dbg !16
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !16
  store i64 %line7, ptr %field8, align 8, !dbg !16
  %column9 = load i64, ptr %column, align 8, !dbg !16
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !16
  store i64 %column9, ptr %field10, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16
}

define ptr @unknown_frame(i64 %0) !dbg !17 {
entry:
  %address = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %address, align 8, !dbg !16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %address1 = load i64, ptr %address, align 8, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !18
  store i64 %address1, ptr %field, align 8, !dbg !18
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !18
  store i64 0, ptr %field2, align 8, !dbg !18
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !18
  store i64 0, ptr %field3, align 8, !dbg !18
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !18
  store i64 0, ptr %field4, align 8, !dbg !18
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !18
  store i64 0, ptr %field5, align 8, !dbg !18
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !18
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18
}

define i1 @frame_has_debug_info(ptr %0) !dbg !19 {
entry:
  %frame = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %frame, align 8, !dbg !18
  %frame1 = load ptr, ptr %frame, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %frame1 to i64, !dbg !18
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !18
  %function_name = load i64, ptr %field, align 8, !dbg !18
  %streq = call i64 @str_eq(i64 %function_name, i64 0), !dbg !18
  %cond = trunc i64 %streq to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i1 false, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %frame2 = load ptr, ptr %frame, align 8, !dbg !20
  %v.i643 = ptrtoint ptr %frame2 to i64, !dbg !20
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !20
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !20
  %file = load i64, ptr %field5, align 8, !dbg !20
  %streq6 = call i64 @str_eq(i64 %file, i64 0), !dbg !20
  %cond7 = trunc i64 %streq6 to i1, !dbg !20
  br i1 %cond7, label %then8, label %else9, !dbg !20

then8:                                            ; preds = %merge
  ret i1 false, !dbg !21

else9:                                            ; preds = %merge
  br label %merge10, !dbg !21

merge10:                                          ; preds = %else9
  ret i1 true, !dbg !22
}

declare i64 @str_eq(ptr, ptr)

define ptr @frame_summary(ptr %0) !dbg !23 {
entry:
  %frame = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %frame, align 8, !dbg !22
  %frame1 = load ptr, ptr %frame, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %frame1 to i64, !dbg !22
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %call = call i1 @frame_has_debug_info(ptr %a.ptr), !dbg !22
  %p.nat = zext i1 %call to i64, !dbg !22
  %cond = trunc i64 %p.nat to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  %frame2 = load ptr, ptr %frame, align 8, !dbg !24
  %field = call i64 @Frame.__field_get_function_name(ptr %frame2), !dbg !24
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !24
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !24
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !24
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !24
  %frame3 = load ptr, ptr %frame, align 8, !dbg !24
  %field4 = call i64 @Frame.__field_get_file(ptr %frame3), !dbg !24
  %istr5 = call ptr @__vela_i64_to_string(i64 %field4), !dbg !24
  %istr.i646 = ptrtoint ptr %istr5 to i64, !dbg !24
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i646), !dbg !24
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !24
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !24
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !24
  %frame11 = load ptr, ptr %frame, align 8, !dbg !24
  %field12 = call i64 @Frame.__field_get_line(ptr %frame11), !dbg !24
  %istr13 = call ptr @__vela_i64_to_string(i64 %field12), !dbg !24
  %istr.i6414 = ptrtoint ptr %istr13 to i64, !dbg !24
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 %istr.i6414), !dbg !24
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !24
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !24
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !24
  %frame19 = load ptr, ptr %frame, align 8, !dbg !24
  %field20 = call i64 @Frame.__field_get_column(ptr %frame19), !dbg !24
  %istr21 = call ptr @__vela_i64_to_string(i64 %field20), !dbg !24
  %istr.i6422 = ptrtoint ptr %istr21 to i64, !dbg !24
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 %istr.i6422), !dbg !24
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !24
  %ret.ptr = inttoptr i64 %concat.i6424 to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %frame25 = load ptr, ptr %frame, align 8, !dbg !25
  %field26 = call i64 @Frame.__field_get_address(ptr %frame25), !dbg !25
  %istr27 = call ptr @__vela_i64_to_string(i64 %field26), !dbg !25
  %istr.i6428 = ptrtoint ptr %istr27 to i64, !dbg !25
  %concat29 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 %istr.i6428), !dbg !25
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !25
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !25
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !25
  %ret.ptr33 = inttoptr i64 %concat.i6432 to ptr, !dbg !25
  ret ptr %ret.ptr33, !dbg !25
}

define ptr @new_backtrace(i64 %0) !dbg !26 {
entry:
  %max_depth = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %max_depth, align 8, !dbg !25
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %call = call i64 @List.new(), !dbg !27
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %call, ptr %field, align 8, !dbg !27
  %max_depth1 = load i64, ptr %max_depth, align 8, !dbg !27
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %max_depth1, ptr %field2, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27
}

declare i64 @List.new()

define void @backtrace_push(ptr %0, ptr %1) !dbg !28 {
entry:
  %bt = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %bt, align 8, !dbg !27
  %frame = alloca ptr, align 8, !dbg !27
  store ptr %1, ptr %frame, align 8, !dbg !27
  %count = alloca i64, align 8, !dbg !33
  store i64 0, ptr %count, align 8, !dbg !33
    #dbg_declare(ptr %count, !30, !DIExpression(), !34)
  %idx = alloca i64, align 8, !dbg !35
  store i64 0, ptr %idx, align 8, !dbg !35
    #dbg_declare(ptr %idx, !31, !DIExpression(), !36)
  %bt1 = load ptr, ptr %bt, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %bt1 to i64, !dbg !37
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %frames = load i64, ptr %field, align 8, !dbg !37
  %call = call i64 @List.len(i64 %frames), !dbg !37
  %len = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %len, align 8, !dbg !37
    #dbg_declare(ptr %len, !32, !DIExpression(), !38)
  br label %while.cond, !dbg !39

while.cond:                                       ; preds = %while.body, %entry
  %idx2 = load i64, ptr %idx, align 8, !dbg !39
  %lt = icmp slt i64 %idx2, %call, !dbg !39
  %lt.i64 = zext i1 %lt to i64, !dbg !39
  %cond = trunc i64 %lt.i64 to i1, !dbg !39
  br i1 %cond, label %while.body, label %while.end, !dbg !39

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !40
  %add = add i64 %count3, 1, !dbg !40
  store i64 %add, ptr %count, align 8, !dbg !40
  %idx4 = load i64, ptr %idx, align 8, !dbg !41
  %add5 = add i64 %idx4, 1, !dbg !41
  store i64 %add5, ptr %idx, align 8, !dbg !41
  br label %while.cond, !dbg !41

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !41
  %bt7 = load ptr, ptr %bt, align 8, !dbg !41
  %v.i648 = ptrtoint ptr %bt7 to i64, !dbg !41
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !41
  %max_depth = load i64, ptr %field10, align 8, !dbg !41
  %ge = icmp sge i64 %count6, %max_depth, !dbg !41
  %ge.i64 = zext i1 %ge to i64, !dbg !41
  %cond11 = trunc i64 %ge.i64 to i1, !dbg !41
  br i1 %cond11, label %then, label %else, !dbg !41

then:                                             ; preds = %while.end
  ret void, !dbg !42

else:                                             ; preds = %while.end
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %bt12 = load ptr, ptr %bt, align 8, !dbg !42
  %v.i6413 = ptrtoint ptr %bt12 to i64, !dbg !42
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !42
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !42
  %frames16 = load i64, ptr %field15, align 8, !dbg !42
  %frame17 = load ptr, ptr %frame, align 8, !dbg !42
  %v.i6418 = ptrtoint ptr %frame17 to i64, !dbg !42
  %call19 = call i64 @List.push(i64 %frames16, i64 %v.i6418), !dbg !42
  ret void, !dbg !42
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i64 @backtrace_depth(ptr %0) !dbg !43 {
entry:
  %bt = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %bt, align 8, !dbg !42
  %count = alloca i64, align 8, !dbg !48
  store i64 0, ptr %count, align 8, !dbg !48
    #dbg_declare(ptr %count, !45, !DIExpression(), !49)
  %idx = alloca i64, align 8, !dbg !50
  store i64 0, ptr %idx, align 8, !dbg !50
    #dbg_declare(ptr %idx, !46, !DIExpression(), !51)
  %bt1 = load ptr, ptr %bt, align 8, !dbg !52
  %v.i64 = ptrtoint ptr %bt1 to i64, !dbg !52
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !52
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !52
  %frames = load i64, ptr %field, align 8, !dbg !52
  %call = call i64 @List.len(i64 %frames), !dbg !52
  %len = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %len, align 8, !dbg !52
    #dbg_declare(ptr %len, !47, !DIExpression(), !53)
  br label %while.cond, !dbg !54

while.cond:                                       ; preds = %while.body, %entry
  %idx2 = load i64, ptr %idx, align 8, !dbg !54
  %lt = icmp slt i64 %idx2, %call, !dbg !54
  %lt.i64 = zext i1 %lt to i64, !dbg !54
  %cond = trunc i64 %lt.i64 to i1, !dbg !54
  br i1 %cond, label %while.body, label %while.end, !dbg !54

while.body:                                       ; preds = %while.cond
  %count3 = load i64, ptr %count, align 8, !dbg !55
  %add = add i64 %count3, 1, !dbg !55
  store i64 %add, ptr %count, align 8, !dbg !55
  %idx4 = load i64, ptr %idx, align 8, !dbg !56
  %add5 = add i64 %idx4, 1, !dbg !56
  store i64 %add5, ptr %idx, align 8, !dbg !56
  br label %while.cond, !dbg !56

while.end:                                        ; preds = %while.cond
  %count6 = load i64, ptr %count, align 8, !dbg !57
  ret i64 %count6, !dbg !57
}

define i1 @backtrace_is_empty(ptr %0) !dbg !58 {
entry:
  %bt = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %bt, align 8, !dbg !57
  %bt1 = load ptr, ptr %bt, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %bt1 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %frames = load i64, ptr %field, align 8, !dbg !59
  %call = call i64 @List.len(i64 %frames), !dbg !59
  %eq = icmp eq i64 %call, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !59
  ret i1 %r.i1, !dbg !59
}

define ptr @backtrace_format(ptr %0) !dbg !60 {
entry:
  %bt = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %bt, align 8, !dbg !59
  %bt1 = load ptr, ptr %bt, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %bt1 to i64, !dbg !59
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %call = call i1 @backtrace_is_empty(ptr %a.ptr), !dbg !59
  %p.nat = zext i1 %call to i64, !dbg !59
  %cond = trunc i64 %p.nat to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !68
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !68
    #dbg_declare(ptr %result, !62, !DIExpression(), !69)
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70
    #dbg_declare(ptr %i, !63, !DIExpression(), !71)
  %bt2 = load ptr, ptr %bt, align 8, !dbg !72
  %v.i643 = ptrtoint ptr %bt2 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %frames = load i64, ptr %field, align 8, !dbg !72
  %call4 = call i64 @List.len(i64 %frames), !dbg !72
  %len = alloca i64, align 8, !dbg !72
  store i64 %call4, ptr %len, align 8, !dbg !72
    #dbg_declare(ptr %len, !64, !DIExpression(), !73)
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %while.body, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !74
  %lt = icmp slt i64 %i5, %call4, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !74
  br i1 %cond6, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %bt7 = load ptr, ptr %bt, align 8, !dbg !75
  %v.i648 = ptrtoint ptr %bt7 to i64, !dbg !75
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !75
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !75
  %frames11 = load i64, ptr %field10, align 8, !dbg !75
  %i12 = load i64, ptr %i, align 8, !dbg !75
  %idx = call i64 @List.__index(i64 %frames11, i64 %i12), !dbg !75
  %f = alloca i64, align 8, !dbg !75
  store i64 %idx, ptr %f, align 8, !dbg !75
    #dbg_declare(ptr %f, !65, !DIExpression(), !76)
  %a.ptr13 = inttoptr i64 %idx to ptr, !dbg !77
  %call14 = call ptr @frame_summary(ptr %a.ptr13), !dbg !77
  %r.nat = ptrtoint ptr %call14 to i64, !dbg !77
  %summary = alloca i64, align 8, !dbg !77
  store i64 %r.nat, ptr %summary, align 8, !dbg !77
    #dbg_declare(ptr %summary, !66, !DIExpression(), !78)
  %result15 = load ptr, ptr %result, align 8, !dbg !79
  %concat = call ptr @__vela_string_concat(ptr %result15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !79
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !79
  %i16 = load i64, ptr %i, align 8, !dbg !79
  %istr = call ptr @__vela_i64_to_string(i64 %i16), !dbg !79
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !79
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !79
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !79
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !79
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !79
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %r.nat), !dbg !79
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !79
  store i64 %concat.i6422, ptr %result, align 8, !dbg !79
  %i23 = load i64, ptr %i, align 8, !dbg !80
  %add = add i64 %i23, 1, !dbg !80
  store i64 %add, ptr %i, align 8, !dbg !80
  br label %while.cond, !dbg !80

while.end:                                        ; preds = %while.cond
  %result24 = load ptr, ptr %result, align 8, !dbg !81
  %v.i6425 = ptrtoint ptr %result24 to i64, !dbg !81
  %ret.ptr = inttoptr i64 %v.i6425 to ptr, !dbg !81
  ret ptr %ret.ptr, !dbg !81
}

declare i64 @List.__index(i64, i64)

define ptr @backtrace_format_compact(ptr %0) !dbg !82 {
entry:
  %bt = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %bt, align 8, !dbg !81
  %bt1 = load ptr, ptr %bt, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %bt1 to i64, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %call = call i1 @backtrace_is_empty(ptr %a.ptr), !dbg !81
  %p.nat = zext i1 %call to i64, !dbg !81
  %cond = trunc i64 %p.nat to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !89
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !89
    #dbg_declare(ptr %result, !84, !DIExpression(), !90)
  %i = alloca i64, align 8, !dbg !91
  store i64 0, ptr %i, align 8, !dbg !91
    #dbg_declare(ptr %i, !85, !DIExpression(), !92)
  %bt2 = load ptr, ptr %bt, align 8, !dbg !93
  %v.i643 = ptrtoint ptr %bt2 to i64, !dbg !93
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !93
  %frames = load i64, ptr %field, align 8, !dbg !93
  %call4 = call i64 @List.len(i64 %frames), !dbg !93
  %len = alloca i64, align 8, !dbg !93
  store i64 %call4, ptr %len, align 8, !dbg !93
    #dbg_declare(ptr %len, !86, !DIExpression(), !94)
  br label %while.cond, !dbg !95

while.cond:                                       ; preds = %while.body, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !95
  %lt = icmp slt i64 %i5, %call4, !dbg !95
  %lt.i64 = zext i1 %lt to i64, !dbg !95
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !95
  br i1 %cond6, label %while.body, label %while.end, !dbg !95

while.body:                                       ; preds = %while.cond
  %bt7 = load ptr, ptr %bt, align 8, !dbg !96
  %v.i648 = ptrtoint ptr %bt7 to i64, !dbg !96
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !96
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !96
  %frames11 = load i64, ptr %field10, align 8, !dbg !96
  %i12 = load i64, ptr %i, align 8, !dbg !96
  %idx = call i64 @List.__index(i64 %frames11, i64 %i12), !dbg !96
  %f = alloca i64, align 8, !dbg !96
  store i64 %idx, ptr %f, align 8, !dbg !96
    #dbg_declare(ptr %f, !87, !DIExpression(), !97)
  %result13 = load ptr, ptr %result, align 8, !dbg !98
  %concat = call ptr @__vela_string_concat(ptr %result13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !98
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !98
  %field14 = call i64 @Frame.__field_get_address(i64 %idx), !dbg !98
  %istr = call ptr @__vela_i64_to_string(i64 %field14), !dbg !98
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !98
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !98
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !98
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !98
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !98
  store i64 %concat.i6418, ptr %result, align 8, !dbg !98
  %i19 = load i64, ptr %i, align 8, !dbg !99
  %add = add i64 %i19, 1, !dbg !99
  store i64 %add, ptr %i, align 8, !dbg !99
  br label %while.cond, !dbg !99

while.end:                                        ; preds = %while.cond
  %result20 = load ptr, ptr %result, align 8, !dbg !100
  %v.i6421 = ptrtoint ptr %result20 to i64, !dbg !100
  %ret.ptr = inttoptr i64 %v.i6421 to ptr, !dbg !100
  ret ptr %ret.ptr, !dbg !100
}

define ptr @new_unwind_context(ptr %0, i64 %1) !dbg !101 {
entry:
  %info = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %info, align 8, !dbg !100
  %strategy = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %strategy, align 8, !dbg !100
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !102
  %info1 = load ptr, ptr %info, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !102
  store i64 %v.i64, ptr %field, align 8, !dbg !102
  %strategy2 = load i64, ptr %strategy, align 8, !dbg !102
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !102
  store i64 %strategy2, ptr %field3, align 8, !dbg !102
  %call = call ptr @new_backtrace(i64 64), !dbg !102
  %r.nat = ptrtoint ptr %call to i64, !dbg !102
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !102
  store i64 %r.nat, ptr %field4, align 8, !dbg !102
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !102
  store i64 0, ptr %field5, align 8, !dbg !102
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !102
  store i64 0, ptr %field6, align 8, !dbg !102
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !102
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !102
  ret ptr %ret.ptr, !dbg !102
}

define void @unwind_begin(ptr %0) !dbg !103 {
entry:
  %ctx = alloca ptr, align 8, !dbg !102
  store ptr %0, ptr %ctx, align 8, !dbg !102
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !102
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !102
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !102
  %is_unwinding = load i64, ptr %field, align 8, !dbg !102
  %not.cmp = icmp eq i64 %is_unwinding, 0, !dbg !102
  %not = zext i1 %not.cmp to i64, !dbg !102
  %cond = trunc i64 %not to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

then:                                             ; preds = %entry
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !104
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !104
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !104
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !104
  store i64 1, ptr %field5, align 8, !dbg !104
  %ctx6 = load ptr, ptr %ctx, align 8, !dbg !105
  %v.i647 = ptrtoint ptr %ctx6 to i64, !dbg !105
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !105
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !105
  store i64 0, ptr %field9, align 8, !dbg !105
  br label %merge, !dbg !105

else:                                             ; preds = %entry
  br label %merge, !dbg !105

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !105
  ret void, !dbg !105
}

define void @unwind_process_frame(ptr %0, ptr %1) !dbg !106 {
entry:
  %ctx = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %ctx, align 8, !dbg !105
  %frame = alloca ptr, align 8, !dbg !105
  store ptr %1, ptr %frame, align 8, !dbg !105
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !105
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !105
  %is_unwinding = load i64, ptr %field, align 8, !dbg !105
  %not.cmp = icmp eq i64 %is_unwinding, 0, !dbg !105
  %not = zext i1 %not.cmp to i64, !dbg !105
  %cond = trunc i64 %not to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret void, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !107
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !107
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !107
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !107
  %backtrace = load i64, ptr %field5, align 8, !dbg !107
  %frame6 = load ptr, ptr %frame, align 8, !dbg !107
  %v.i647 = ptrtoint ptr %frame6 to i64, !dbg !107
  %a.ptr = inttoptr i64 %backtrace to ptr, !dbg !107
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !107
  call void @backtrace_push(ptr %a.ptr, ptr %a.ptr8), !dbg !107
  %ctx9 = load ptr, ptr %ctx, align 8, !dbg !108
  %v.i6410 = ptrtoint ptr %ctx9 to i64, !dbg !108
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !108
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 4, !dbg !108
  %frames_unwound = load i64, ptr %field12, align 8, !dbg !108
  %add = add i64 %frames_unwound, 1, !dbg !108
  %ctx13 = load ptr, ptr %ctx, align 8, !dbg !108
  %v.i6414 = ptrtoint ptr %ctx13 to i64, !dbg !108
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !108
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 4, !dbg !108
  store i64 %add, ptr %field16, align 8, !dbg !108
  ret void, !dbg !108
}

define void @unwind_complete(ptr %0) !dbg !109 {
entry:
  %ctx = alloca ptr, align 8, !dbg !108
  store ptr %0, ptr %ctx, align 8, !dbg !108
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !110
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !110
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !110
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !110
  store i64 0, ptr %field, align 8, !dbg !110
  ret void, !dbg !110
}

define i1 @unwind_is_active(ptr %0) !dbg !111 {
entry:
  %ctx = alloca ptr, align 8, !dbg !110
  store ptr %0, ptr %ctx, align 8, !dbg !110
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !112
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !112
  %is_unwinding = load i64, ptr %field, align 8, !dbg !112
  %r.i1 = trunc i64 %is_unwinding to i1, !dbg !112
  ret i1 %r.i1, !dbg !112
}

define ptr @unwind_summary(ptr %0) !dbg !113 {
entry:
  %ctx = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %ctx, align 8, !dbg !112
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !118
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !118
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !118
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !118
  %strategy = load i64, ptr %field, align 8, !dbg !118
  %a.ptr = inttoptr i64 %strategy to ptr, !dbg !118
  %call = call ptr @panic_strategy_name(ptr %a.ptr), !dbg !118
  %r.nat = ptrtoint ptr %call to i64, !dbg !118
  %strat = alloca i64, align 8, !dbg !118
  store i64 %r.nat, ptr %strat, align 8, !dbg !118
    #dbg_declare(ptr %strat, !115, !DIExpression(), !119)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !120
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !120
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !120
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !120
  %info = load i64, ptr %field5, align 8, !dbg !120
  %info6 = alloca i64, align 8, !dbg !120
  store i64 %info, ptr %info6, align 8, !dbg !120
    #dbg_declare(ptr %info6, !116, !DIExpression(), !121)
  %a.ptr7 = inttoptr i64 %info to ptr, !dbg !122
  %call8 = call ptr @panic_info_location(ptr %a.ptr7), !dbg !122
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !122
  %loc = alloca i64, align 8, !dbg !122
  store i64 %r.nat9, ptr %loc, align 8, !dbg !122
    #dbg_declare(ptr %loc, !117, !DIExpression(), !123)
  %ctx10 = load ptr, ptr %ctx, align 8, !dbg !122
  %v.i6411 = ptrtoint ptr %ctx10 to i64, !dbg !122
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !122
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !122
  %is_unwinding = load i64, ptr %field13, align 8, !dbg !122
  %cond = trunc i64 %is_unwinding to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %r.nat), !dbg !124
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !124
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !124
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !124
  %field16 = call i64 @PanicInfo.__field_get_message(i64 %info), !dbg !124
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 %field16), !dbg !124
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !124
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !124
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !124
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 %r.nat9), !dbg !124
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !124
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !124
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !124
  %ctx25 = load ptr, ptr %ctx, align 8, !dbg !124
  %field26 = call i64 @UnwindContext.__field_get_frames_unwound(ptr %ctx25), !dbg !124
  %istr = call ptr @__vela_i64_to_string(i64 %field26), !dbg !124
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !124
  %concat27 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 %istr.i64), !dbg !124
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !124
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !124
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !124
  %ret.ptr = inttoptr i64 %concat.i6430 to ptr, !dbg !124
  ret ptr %ret.ptr, !dbg !124

else:                                             ; preds = %entry
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  %concat31 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %r.nat), !dbg !125
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !125
  %concat33 = call ptr @__vela_string_concat(i64 %concat.i6432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !125
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !125
  %field35 = call i64 @PanicInfo.__field_get_message(i64 %info), !dbg !125
  %concat36 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 %field35), !dbg !125
  %concat.i6437 = ptrtoint ptr %concat36 to i64, !dbg !125
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !125
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !125
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 %r.nat9), !dbg !125
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !125
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !125
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !125
  %ctx44 = load ptr, ptr %ctx, align 8, !dbg !125
  %field45 = call i64 @UnwindContext.__field_get_frames_unwound(ptr %ctx44), !dbg !125
  %istr46 = call ptr @__vela_i64_to_string(i64 %field45), !dbg !125
  %istr.i6447 = ptrtoint ptr %istr46 to i64, !dbg !125
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 %istr.i6447), !dbg !125
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !125
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !125
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !125
  %ret.ptr52 = inttoptr i64 %concat.i6451 to ptr, !dbg !125
  ret ptr %ret.ptr52, !dbg !125
}

define ptr @panic_strategy_name(i64 %0) !dbg !126 {
entry:
  %strategy = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %strategy, align 8, !dbg !125
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !125
  %match.res = alloca i64, align 8, !dbg !125
  store i64 0, ptr %match.res, align 8, !dbg !125
  %tag = and i64 %strategy1, 255, !dbg !125
  %match.cmp = icmp eq i64 %tag, 0, !dbg !125
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !125

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !127
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !127
  ret ptr %ret.ptr, !dbg !127

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !128

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !128
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !128

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !129

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !129
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !129

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !127
}

define i1 @panic_strategy_runs_defers(i64 %0) !dbg !130 {
entry:
  %strategy = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %strategy, align 8, !dbg !127
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !127
  %match.res = alloca i64, align 8, !dbg !127
  store i64 0, ptr %match.res, align 8, !dbg !127
  %tag = and i64 %strategy1, 255, !dbg !127
  %match.cmp = icmp eq i64 %tag, 0, !dbg !127
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !127

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !131
  %r.i1 = trunc i64 %match.val to i1, !dbg !131
  ret i1 %r.i1, !dbg !131

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !132

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !132
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !132

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !133

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !133
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !133

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !131
}

define i1 @panic_strategy_captures_trace(i64 %0) !dbg !134 {
entry:
  %strategy = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %strategy, align 8, !dbg !131
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !131
  %match.res = alloca i64, align 8, !dbg !131
  store i64 0, ptr %match.res, align 8, !dbg !131
  %tag = and i64 %strategy1, 255, !dbg !131
  %match.cmp = icmp eq i64 %tag, 0, !dbg !131
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !131

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !135
  %r.i1 = trunc i64 %match.val to i1, !dbg !135
  ret i1 %r.i1, !dbg !135

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !136

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !136
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !136

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !137

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !137
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !137

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !135
}

define void @panic_with_strategy(ptr %0, i64 %1) !dbg !138 {
entry:
  %info = alloca ptr, align 8, !dbg !135
  store ptr %0, ptr %info, align 8, !dbg !135
  %strategy = alloca i64, align 8, !dbg !135
  store i64 %1, ptr %strategy, align 8, !dbg !135
  %strategy1 = load i64, ptr %strategy, align 8, !dbg !135
  %match.res = alloca i64, align 8, !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  %tag = and i64 %strategy1, 255, !dbg !135
  %match.cmp = icmp eq i64 %tag, 0, !dbg !135
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !135

match.end:                                        ; preds = %match.arm9, %match.next5, %match.arm3, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !135
  ret void, !dbg !135

match.arm:                                        ; preds = %entry
  %info2 = load ptr, ptr %info, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %info2 to i64, !dbg !135
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  call void @panic_unwind(ptr %a.ptr), !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 1, !dbg !135
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !135

match.arm3:                                       ; preds = %match.next
  %info6 = load ptr, ptr %info, align 8, !dbg !135
  %v.i647 = ptrtoint ptr %info6 to i64, !dbg !135
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !135
  call void @panic_abort(ptr %a.ptr8), !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135

match.next5:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 2, !dbg !135
  br i1 %match.cmp10, label %match.arm9, label %match.end, !dbg !135

match.arm9:                                       ; preds = %match.next5
  %info11 = load ptr, ptr %info, align 8, !dbg !135
  %v.i6412 = ptrtoint ptr %info11 to i64, !dbg !135
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !135
  call void @panic_halt(ptr %a.ptr13), !dbg !135
  store i64 0, ptr %match.res, align 8, !dbg !135
  br label %match.end, !dbg !135
}

define void @panic_unwind(i64 %0) !dbg !139 {
entry:
  %info = alloca ptr, align 8, !dbg !135
  store i64 %0, ptr %info, align 8, !dbg !135
  %ctx = alloca ptr, align 8, !dbg !143
  %info1 = load ptr, ptr %info, align 8, !dbg !143
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !143
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !143
  %call = call ptr @new_unwind_context(ptr %a.ptr, ptr null), !dbg !143
  %r.nat = ptrtoint ptr %call to i64, !dbg !143
  store i64 %r.nat, ptr %ctx, align 8, !dbg !143
    #dbg_declare(ptr %ctx, !141, !DIExpression(), !144)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !143
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !143
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !143
  call void @unwind_begin(ptr %a.ptr4), !dbg !143
  %ctx5 = load ptr, ptr %ctx, align 8, !dbg !143
  %v.i646 = ptrtoint ptr %ctx5 to i64, !dbg !143
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !143
  call void @unwind_complete(ptr %a.ptr7), !dbg !143
  %ctx8 = load ptr, ptr %ctx, align 8, !dbg !145
  %v.i649 = ptrtoint ptr %ctx8 to i64, !dbg !145
  %s.ptr = inttoptr i64 %v.i649 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !145
  %info10 = load i64, ptr %field, align 8, !dbg !145
  %ctx11 = load ptr, ptr %ctx, align 8, !dbg !145
  %v.i6412 = ptrtoint ptr %ctx11 to i64, !dbg !145
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !145
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !145
  %backtrace = load i64, ptr %field14, align 8, !dbg !145
  %a.ptr15 = inttoptr i64 %info10 to ptr, !dbg !145
  %a.ptr16 = inttoptr i64 %backtrace to ptr, !dbg !145
  %call17 = call ptr @format_panic_full(ptr %a.ptr15, ptr %a.ptr16), !dbg !145
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !145
  %msg = alloca i64, align 8, !dbg !145
  store i64 %r.nat18, ptr %msg, align 8, !dbg !145
    #dbg_declare(ptr %msg, !142, !DIExpression(), !146)
  %a.ptr19 = inttoptr i64 %r.nat18 to ptr, !dbg !145
  call void @eprintln(ptr %a.ptr19), !dbg !145
  ret void, !dbg !145
}

define void @panic_abort(i64 %0) !dbg !147 {
entry:
  %info = alloca ptr, align 8, !dbg !145
  store i64 %0, ptr %info, align 8, !dbg !145
  %ctx = alloca ptr, align 8, !dbg !151
  %info1 = load ptr, ptr %info, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !151
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !151
  %call = call ptr @new_unwind_context(ptr %a.ptr, ptr inttoptr (i64 1 to ptr)), !dbg !151
  %r.nat = ptrtoint ptr %call to i64, !dbg !151
  store i64 %r.nat, ptr %ctx, align 8, !dbg !151
    #dbg_declare(ptr %ctx, !149, !DIExpression(), !152)
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !151
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !151
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !151
  call void @unwind_begin(ptr %a.ptr4), !dbg !151
  %ctx5 = load ptr, ptr %ctx, align 8, !dbg !151
  %v.i646 = ptrtoint ptr %ctx5 to i64, !dbg !151
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !151
  call void @unwind_complete(ptr %a.ptr7), !dbg !151
  %ctx8 = load ptr, ptr %ctx, align 8, !dbg !153
  %v.i649 = ptrtoint ptr %ctx8 to i64, !dbg !153
  %s.ptr = inttoptr i64 %v.i649 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !153
  %info10 = load i64, ptr %field, align 8, !dbg !153
  %ctx11 = load ptr, ptr %ctx, align 8, !dbg !153
  %v.i6412 = ptrtoint ptr %ctx11 to i64, !dbg !153
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !153
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !153
  %backtrace = load i64, ptr %field14, align 8, !dbg !153
  %a.ptr15 = inttoptr i64 %info10 to ptr, !dbg !153
  %a.ptr16 = inttoptr i64 %backtrace to ptr, !dbg !153
  %call17 = call ptr @format_panic_full(ptr %a.ptr15, ptr %a.ptr16), !dbg !153
  %r.nat18 = ptrtoint ptr %call17 to i64, !dbg !153
  %msg = alloca i64, align 8, !dbg !153
  store i64 %r.nat18, ptr %msg, align 8, !dbg !153
    #dbg_declare(ptr %msg, !150, !DIExpression(), !154)
  %a.ptr19 = inttoptr i64 %r.nat18 to ptr, !dbg !153
  call void @eprintln(ptr %a.ptr19), !dbg !153
  ret void, !dbg !153
}

define void @panic_halt(i64 %0) !dbg !155 {
entry:
  %info = alloca ptr, align 8, !dbg !153
  store i64 %0, ptr %info, align 8, !dbg !153
  %info1 = load ptr, ptr %info, align 8, !dbg !158
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !158
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !158
  %call = call ptr @panic_info_location(ptr %a.ptr), !dbg !158
  %r.nat = ptrtoint ptr %call to i64, !dbg !158
  %loc = alloca i64, align 8, !dbg !158
  store i64 %r.nat, ptr %loc, align 8, !dbg !158
    #dbg_declare(ptr %loc, !157, !DIExpression(), !159)
  %info2 = load ptr, ptr %info, align 8, !dbg !158
  %field = call i64 @PanicInfo.__field_get_message(ptr %info2), !dbg !158
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %field), !dbg !158
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !158
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !158
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !158
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %r.nat), !dbg !158
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !158
  %a.ptr7 = inttoptr i64 %concat.i646 to ptr, !dbg !158
  call void @eprintln(ptr %a.ptr7), !dbg !158
  ret void, !dbg !158
}

define ptr @format_panic_full(ptr %0, ptr %1) !dbg !160 {
entry:
  %info = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %info, align 8, !dbg !158
  %bt = alloca ptr, align 8, !dbg !158
  store ptr %1, ptr %bt, align 8, !dbg !158
  %info1 = load ptr, ptr %info, align 8, !dbg !167
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !167
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !167
  %call = call ptr @panic_info_location(ptr %a.ptr), !dbg !167
  %r.nat = ptrtoint ptr %call to i64, !dbg !167
  %loc = alloca i64, align 8, !dbg !167
  store i64 %r.nat, ptr %loc, align 8, !dbg !167
    #dbg_declare(ptr %loc, !162, !DIExpression(), !168)
  %result = alloca ptr, align 8, !dbg !169
  %info2 = load ptr, ptr %info, align 8, !dbg !169
  %field = call i64 @PanicInfo.__field_get_message(ptr %info2), !dbg !169
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %field), !dbg !169
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !169
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !169
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !169
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %r.nat), !dbg !169
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !169
  store i64 %concat.i646, ptr %result, align 8, !dbg !169
    #dbg_declare(ptr %result, !163, !DIExpression(), !170)
  %bt7 = load ptr, ptr %bt, align 8, !dbg !169
  %v.i648 = ptrtoint ptr %bt7 to i64, !dbg !169
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !169
  %call10 = call i1 @backtrace_is_empty(ptr %a.ptr9), !dbg !169
  %p.nat = zext i1 %call10 to i64, !dbg !169
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !169
  %not = zext i1 %not.cmp to i64, !dbg !169
  %cond = trunc i64 %not to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

then:                                             ; preds = %entry
  %result11 = load ptr, ptr %result, align 8, !dbg !171
  %concat12 = call ptr @__vela_string_concat(ptr %result11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !171
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !171
  store i64 %concat.i6413, ptr %result, align 8, !dbg !171
  %i = alloca i64, align 8, !dbg !172
  store i64 0, ptr %i, align 8, !dbg !172
    #dbg_declare(ptr %i, !164, !DIExpression(), !173)
  %bt14 = load ptr, ptr %bt, align 8, !dbg !174
  %v.i6415 = ptrtoint ptr %bt14 to i64, !dbg !174
  %s.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !174
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !174
  %frames = load i64, ptr %field16, align 8, !dbg !174
  %call17 = call i64 @List.len(i64 %frames), !dbg !174
  %len = alloca i64, align 8, !dbg !174
  store i64 %call17, ptr %len, align 8, !dbg !174
    #dbg_declare(ptr %len, !165, !DIExpression(), !175)
  br label %while.cond, !dbg !176

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else, %while.end
  %ifval85 = phi i64 [ 0, %while.end ], [ 0, %else ], !dbg !177
  %result86 = load ptr, ptr %result, align 8, !dbg !178
  %v.i6487 = ptrtoint ptr %result86 to i64, !dbg !178
  %ret.ptr = inttoptr i64 %v.i6487 to ptr, !dbg !178
  ret ptr %ret.ptr, !dbg !178

while.cond:                                       ; preds = %merge32, %then
  %i18 = load i64, ptr %i, align 8, !dbg !176
  %lt = icmp slt i64 %i18, %call17, !dbg !176
  %lt.i64 = zext i1 %lt to i64, !dbg !176
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !176
  br i1 %cond19, label %while.body, label %while.end, !dbg !176

while.body:                                       ; preds = %while.cond
  %bt20 = load ptr, ptr %bt, align 8, !dbg !179
  %v.i6421 = ptrtoint ptr %bt20 to i64, !dbg !179
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !179
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !179
  %frames24 = load i64, ptr %field23, align 8, !dbg !179
  %i25 = load i64, ptr %i, align 8, !dbg !179
  %idx = call i64 @List.__index(i64 %frames24, i64 %i25), !dbg !179
  %f = alloca i64, align 8, !dbg !179
  store i64 %idx, ptr %f, align 8, !dbg !179
    #dbg_declare(ptr %f, !166, !DIExpression(), !180)
  %a.ptr26 = inttoptr i64 %idx to ptr, !dbg !179
  %call27 = call i1 @frame_has_debug_info(ptr %a.ptr26), !dbg !179
  %p.nat28 = zext i1 %call27 to i64, !dbg !179
  %cond29 = trunc i64 %p.nat28 to i1, !dbg !179
  br i1 %cond29, label %then30, label %else31, !dbg !179

while.end:                                        ; preds = %while.cond
  br label %merge, !dbg !177

then30:                                           ; preds = %while.body
  %result33 = load ptr, ptr %result, align 8, !dbg !181
  %concat34 = call ptr @__vela_string_concat(ptr %result33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !181
  %i36 = load i64, ptr %i, align 8, !dbg !181
  %istr = call ptr @__vela_i64_to_string(i64 %i36), !dbg !181
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !181
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i64), !dbg !181
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !181
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !181
  %field41 = call i64 @Frame.__field_get_function_name(i64 %idx), !dbg !181
  %istr42 = call ptr @__vela_i64_to_string(i64 %field41), !dbg !181
  %istr.i6443 = ptrtoint ptr %istr42 to i64, !dbg !181
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 %istr.i6443), !dbg !181
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !181
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !181
  %field48 = call i64 @Frame.__field_get_file(i64 %idx), !dbg !181
  %istr49 = call ptr @__vela_i64_to_string(i64 %field48), !dbg !181
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !181
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 %istr.i6450), !dbg !181
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !181
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !181
  %field55 = call i64 @Frame.__field_get_line(i64 %idx), !dbg !181
  %istr56 = call ptr @__vela_i64_to_string(i64 %field55), !dbg !181
  %istr.i6457 = ptrtoint ptr %istr56 to i64, !dbg !181
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 %istr.i6457), !dbg !181
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !181
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !181
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !181
  %field62 = call i64 @Frame.__field_get_column(i64 %idx), !dbg !181
  %istr63 = call ptr @__vela_i64_to_string(i64 %field62), !dbg !181
  %istr.i6464 = ptrtoint ptr %istr63 to i64, !dbg !181
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 %istr.i6464), !dbg !181
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !181
  store i64 %concat.i6466, ptr %result, align 8, !dbg !181
  br label %merge32, !dbg !181

else31:                                           ; preds = %while.body
  %result67 = load ptr, ptr %result, align 8, !dbg !182
  %concat68 = call ptr @__vela_string_concat(ptr %result67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !182
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !182
  %i70 = load i64, ptr %i, align 8, !dbg !182
  %istr71 = call ptr @__vela_i64_to_string(i64 %i70), !dbg !182
  %istr.i6472 = ptrtoint ptr %istr71 to i64, !dbg !182
  %concat73 = call ptr @__vela_string_concat(i64 %concat.i6469, i64 %istr.i6472), !dbg !182
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !182
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !182
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !182
  %field77 = call i64 @Frame.__field_get_address(i64 %idx), !dbg !182
  %istr78 = call ptr @__vela_i64_to_string(i64 %field77), !dbg !182
  %istr.i6479 = ptrtoint ptr %istr78 to i64, !dbg !182
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 %istr.i6479), !dbg !182
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !182
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !182
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !182
  store i64 %concat.i6483, ptr %result, align 8, !dbg !182
  br label %merge32, !dbg !182

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %concat.i6466, %then30 ], [ %concat.i6483, %else31 ], !dbg !182
  %i84 = load i64, ptr %i, align 8, !dbg !177
  %add = add i64 %i84, 1, !dbg !177
  store i64 %add, ptr %i, align 8, !dbg !177
  br label %while.cond, !dbg !177
}

define ptr @format_panic_line_only(ptr %0, ptr %1) !dbg !183 {
entry:
  %info = alloca ptr, align 8, !dbg !178
  store ptr %0, ptr %info, align 8, !dbg !178
  %bt = alloca ptr, align 8, !dbg !178
  store ptr %1, ptr %bt, align 8, !dbg !178
  %info1 = load ptr, ptr %info, align 8, !dbg !190
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !190
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !190
  %call = call ptr @panic_info_location(ptr %a.ptr), !dbg !190
  %r.nat = ptrtoint ptr %call to i64, !dbg !190
  %loc = alloca i64, align 8, !dbg !190
  store i64 %r.nat, ptr %loc, align 8, !dbg !190
    #dbg_declare(ptr %loc, !185, !DIExpression(), !191)
  %result = alloca ptr, align 8, !dbg !192
  %info2 = load ptr, ptr %info, align 8, !dbg !192
  %field = call i64 @PanicInfo.__field_get_message(ptr %info2), !dbg !192
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %field), !dbg !192
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !192
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !192
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !192
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %r.nat), !dbg !192
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !192
  store i64 %concat.i646, ptr %result, align 8, !dbg !192
    #dbg_declare(ptr %result, !186, !DIExpression(), !193)
  %bt7 = load ptr, ptr %bt, align 8, !dbg !192
  %v.i648 = ptrtoint ptr %bt7 to i64, !dbg !192
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !192
  %call10 = call i1 @backtrace_is_empty(ptr %a.ptr9), !dbg !192
  %p.nat = zext i1 %call10 to i64, !dbg !192
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !192
  %not = zext i1 %not.cmp to i64, !dbg !192
  %cond = trunc i64 %not to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  %result11 = load ptr, ptr %result, align 8, !dbg !194
  %concat12 = call ptr @__vela_string_concat(ptr %result11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !194
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !194
  store i64 %concat.i6413, ptr %result, align 8, !dbg !194
  %i = alloca i64, align 8, !dbg !195
  store i64 0, ptr %i, align 8, !dbg !195
    #dbg_declare(ptr %i, !187, !DIExpression(), !196)
  %bt14 = load ptr, ptr %bt, align 8, !dbg !197
  %v.i6415 = ptrtoint ptr %bt14 to i64, !dbg !197
  %s.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !197
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !197
  %frames = load i64, ptr %field16, align 8, !dbg !197
  %call17 = call i64 @List.len(i64 %frames), !dbg !197
  %len = alloca i64, align 8, !dbg !197
  store i64 %call17, ptr %len, align 8, !dbg !197
    #dbg_declare(ptr %len, !188, !DIExpression(), !198)
  br label %while.cond, !dbg !199

else:                                             ; preds = %entry
  br label %merge, !dbg !200

merge:                                            ; preds = %else, %while.end
  %ifval80 = phi i64 [ 0, %while.end ], [ 0, %else ], !dbg !200
  %result81 = load ptr, ptr %result, align 8, !dbg !201
  %v.i6482 = ptrtoint ptr %result81 to i64, !dbg !201
  %ret.ptr = inttoptr i64 %v.i6482 to ptr, !dbg !201
  ret ptr %ret.ptr, !dbg !201

while.cond:                                       ; preds = %merge32, %then
  %i18 = load i64, ptr %i, align 8, !dbg !199
  %lt = icmp slt i64 %i18, %call17, !dbg !199
  %lt.i64 = zext i1 %lt to i64, !dbg !199
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !199
  br i1 %cond19, label %while.body, label %while.end, !dbg !199

while.body:                                       ; preds = %while.cond
  %bt20 = load ptr, ptr %bt, align 8, !dbg !202
  %v.i6421 = ptrtoint ptr %bt20 to i64, !dbg !202
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !202
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !202
  %frames24 = load i64, ptr %field23, align 8, !dbg !202
  %i25 = load i64, ptr %i, align 8, !dbg !202
  %idx = call i64 @List.__index(i64 %frames24, i64 %i25), !dbg !202
  %f = alloca i64, align 8, !dbg !202
  store i64 %idx, ptr %f, align 8, !dbg !202
    #dbg_declare(ptr %f, !189, !DIExpression(), !203)
  %a.ptr26 = inttoptr i64 %idx to ptr, !dbg !202
  %call27 = call i1 @frame_has_debug_info(ptr %a.ptr26), !dbg !202
  %p.nat28 = zext i1 %call27 to i64, !dbg !202
  %cond29 = trunc i64 %p.nat28 to i1, !dbg !202
  br i1 %cond29, label %then30, label %else31, !dbg !202

while.end:                                        ; preds = %while.cond
  br label %merge, !dbg !200

then30:                                           ; preds = %while.body
  %result33 = load ptr, ptr %result, align 8, !dbg !204
  %concat34 = call ptr @__vela_string_concat(ptr %result33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !204
  %i36 = load i64, ptr %i, align 8, !dbg !204
  %istr = call ptr @__vela_i64_to_string(i64 %i36), !dbg !204
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !204
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i64), !dbg !204
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !204
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !204
  %field41 = call i64 @Frame.__field_get_address(i64 %idx), !dbg !204
  %istr42 = call ptr @__vela_i64_to_string(i64 %field41), !dbg !204
  %istr.i6443 = ptrtoint ptr %istr42 to i64, !dbg !204
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6440, i64 %istr.i6443), !dbg !204
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !204
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !204
  %field48 = call i64 @Frame.__field_get_file(i64 %idx), !dbg !204
  %istr49 = call ptr @__vela_i64_to_string(i64 %field48), !dbg !204
  %istr.i6450 = ptrtoint ptr %istr49 to i64, !dbg !204
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 %istr.i6450), !dbg !204
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !204
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !204
  %field55 = call i64 @Frame.__field_get_line(i64 %idx), !dbg !204
  %istr56 = call ptr @__vela_i64_to_string(i64 %field55), !dbg !204
  %istr.i6457 = ptrtoint ptr %istr56 to i64, !dbg !204
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 %istr.i6457), !dbg !204
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !204
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !204
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !204
  store i64 %concat.i6461, ptr %result, align 8, !dbg !204
  br label %merge32, !dbg !204

else31:                                           ; preds = %while.body
  %result62 = load ptr, ptr %result, align 8, !dbg !205
  %concat63 = call ptr @__vela_string_concat(ptr %result62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !205
  %i65 = load i64, ptr %i, align 8, !dbg !205
  %istr66 = call ptr @__vela_i64_to_string(i64 %i65), !dbg !205
  %istr.i6467 = ptrtoint ptr %istr66 to i64, !dbg !205
  %concat68 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 %istr.i6467), !dbg !205
  %concat.i6469 = ptrtoint ptr %concat68 to i64, !dbg !205
  %concat70 = call ptr @__vela_string_concat(i64 %concat.i6469, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6471 = ptrtoint ptr %concat70 to i64, !dbg !205
  %field72 = call i64 @Frame.__field_get_address(i64 %idx), !dbg !205
  %istr73 = call ptr @__vela_i64_to_string(i64 %field72), !dbg !205
  %istr.i6474 = ptrtoint ptr %istr73 to i64, !dbg !205
  %concat75 = call ptr @__vela_string_concat(i64 %concat.i6471, i64 %istr.i6474), !dbg !205
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !205
  %concat77 = call ptr @__vela_string_concat(i64 %concat.i6476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !205
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !205
  store i64 %concat.i6478, ptr %result, align 8, !dbg !205
  br label %merge32, !dbg !205

merge32:                                          ; preds = %else31, %then30
  %ifval = phi i64 [ %concat.i6461, %then30 ], [ %concat.i6478, %else31 ], !dbg !205
  %i79 = load i64, ptr %i, align 8, !dbg !200
  %add = add i64 %i79, 1, !dbg !200
  store i64 %add, ptr %i, align 8, !dbg !200
  br label %while.cond, !dbg !200
}

define ptr @format_panic_address_only(ptr %0, ptr %1) !dbg !206 {
entry:
  %info = alloca ptr, align 8, !dbg !201
  store ptr %0, ptr %info, align 8, !dbg !201
  %bt = alloca ptr, align 8, !dbg !201
  store ptr %1, ptr %bt, align 8, !dbg !201
  %info1 = load ptr, ptr %info, align 8, !dbg !213
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !213
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !213
  %call = call ptr @panic_info_location(ptr %a.ptr), !dbg !213
  %r.nat = ptrtoint ptr %call to i64, !dbg !213
  %loc = alloca i64, align 8, !dbg !213
  store i64 %r.nat, ptr %loc, align 8, !dbg !213
    #dbg_declare(ptr %loc, !208, !DIExpression(), !214)
  %result = alloca ptr, align 8, !dbg !215
  %info2 = load ptr, ptr %info, align 8, !dbg !215
  %field = call i64 @PanicInfo.__field_get_message(ptr %info2), !dbg !215
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 %field), !dbg !215
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !215
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !215
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !215
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 %r.nat), !dbg !215
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !215
  store i64 %concat.i646, ptr %result, align 8, !dbg !215
    #dbg_declare(ptr %result, !209, !DIExpression(), !216)
  %bt7 = load ptr, ptr %bt, align 8, !dbg !215
  %v.i648 = ptrtoint ptr %bt7 to i64, !dbg !215
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !215
  %call10 = call i1 @backtrace_is_empty(ptr %a.ptr9), !dbg !215
  %p.nat = zext i1 %call10 to i64, !dbg !215
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !215
  %not = zext i1 %not.cmp to i64, !dbg !215
  %cond = trunc i64 %not to i1, !dbg !215
  br i1 %cond, label %then, label %else, !dbg !215

then:                                             ; preds = %entry
  %result11 = load ptr, ptr %result, align 8, !dbg !217
  %concat12 = call ptr @__vela_string_concat(ptr %result11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !217
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !217
  store i64 %concat.i6413, ptr %result, align 8, !dbg !217
  %i = alloca i64, align 8, !dbg !218
  store i64 0, ptr %i, align 8, !dbg !218
    #dbg_declare(ptr %i, !210, !DIExpression(), !219)
  %bt14 = load ptr, ptr %bt, align 8, !dbg !220
  %v.i6415 = ptrtoint ptr %bt14 to i64, !dbg !220
  %s.ptr = inttoptr i64 %v.i6415 to ptr, !dbg !220
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !220
  %frames = load i64, ptr %field16, align 8, !dbg !220
  %call17 = call i64 @List.len(i64 %frames), !dbg !220
  %len = alloca i64, align 8, !dbg !220
  store i64 %call17, ptr %len, align 8, !dbg !220
    #dbg_declare(ptr %len, !211, !DIExpression(), !221)
  br label %while.cond, !dbg !222

else:                                             ; preds = %entry
  br label %merge, !dbg !223

merge:                                            ; preds = %else, %while.end
  %ifval = phi i64 [ 0, %while.end ], [ 0, %else ], !dbg !223
  %result42 = load ptr, ptr %result, align 8, !dbg !224
  %v.i6443 = ptrtoint ptr %result42 to i64, !dbg !224
  %ret.ptr = inttoptr i64 %v.i6443 to ptr, !dbg !224
  ret ptr %ret.ptr, !dbg !224

while.cond:                                       ; preds = %while.body, %then
  %i18 = load i64, ptr %i, align 8, !dbg !222
  %lt = icmp slt i64 %i18, %call17, !dbg !222
  %lt.i64 = zext i1 %lt to i64, !dbg !222
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !222
  br i1 %cond19, label %while.body, label %while.end, !dbg !222

while.body:                                       ; preds = %while.cond
  %bt20 = load ptr, ptr %bt, align 8, !dbg !225
  %v.i6421 = ptrtoint ptr %bt20 to i64, !dbg !225
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !225
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !225
  %frames24 = load i64, ptr %field23, align 8, !dbg !225
  %i25 = load i64, ptr %i, align 8, !dbg !225
  %idx = call i64 @List.__index(i64 %frames24, i64 %i25), !dbg !225
  %f = alloca i64, align 8, !dbg !225
  store i64 %idx, ptr %f, align 8, !dbg !225
    #dbg_declare(ptr %f, !212, !DIExpression(), !226)
  %result26 = load ptr, ptr %result, align 8, !dbg !227
  %concat27 = call ptr @__vela_string_concat(ptr %result26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !227
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !227
  %i29 = load i64, ptr %i, align 8, !dbg !227
  %istr = call ptr @__vela_i64_to_string(i64 %i29), !dbg !227
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !227
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 %istr.i64), !dbg !227
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !227
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !227
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !227
  %field34 = call i64 @Frame.__field_get_address(i64 %idx), !dbg !227
  %istr35 = call ptr @__vela_i64_to_string(i64 %field34), !dbg !227
  %istr.i6436 = ptrtoint ptr %istr35 to i64, !dbg !227
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6436), !dbg !227
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !227
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !227
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !227
  store i64 %concat.i6440, ptr %result, align 8, !dbg !227
  %i41 = load i64, ptr %i, align 8, !dbg !223
  %add = add i64 %i41, 1, !dbg !223
  store i64 %add, ptr %i, align 8, !dbg !223
  br label %while.cond, !dbg !223

while.end:                                        ; preds = %while.cond
  br label %merge, !dbg !223
}

define ptr @format_panic_message(ptr %0, i64 %1) !dbg !228 {
entry:
  %info = alloca ptr, align 8, !dbg !224
  store ptr %0, ptr %info, align 8, !dbg !224
  %strategy = alloca i64, align 8, !dbg !224
  store i64 %1, ptr %strategy, align 8, !dbg !224
  %info1 = load ptr, ptr %info, align 8, !dbg !231
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !231
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !231
  %call = call ptr @panic_info_location(ptr %a.ptr), !dbg !231
  %r.nat = ptrtoint ptr %call to i64, !dbg !231
  %loc = alloca i64, align 8, !dbg !231
  store i64 %r.nat, ptr %loc, align 8, !dbg !231
    #dbg_declare(ptr %loc, !230, !DIExpression(), !232)
  %strategy2 = load i64, ptr %strategy, align 8, !dbg !231
  %match.res = alloca i64, align 8, !dbg !231
  store i64 0, ptr %match.res, align 8, !dbg !231
  %tag = and i64 %strategy2, 255, !dbg !231
  %match.cmp = icmp eq i64 %tag, 0, !dbg !231
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !231

match.end:                                        ; preds = %match.next12
  %match.val = load i64, ptr %match.res, align 8, !dbg !233
  %ret.ptr35 = inttoptr i64 %match.val to ptr, !dbg !233
  ret ptr %ret.ptr35, !dbg !233

match.arm:                                        ; preds = %entry
  %info3 = load ptr, ptr %info, align 8, !dbg !234
  %field = call i64 @PanicInfo.__field_get_message(ptr %info3), !dbg !234
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 %field), !dbg !234
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !234
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !234
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !234
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 %r.nat), !dbg !234
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !234
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !234
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !234
  %ret.ptr = inttoptr i64 %concat.i649 to ptr, !dbg !234
  ret ptr %ret.ptr, !dbg !234

match.next:                                       ; preds = %entry
  %match.cmp11 = icmp eq i64 %tag, 1, !dbg !234
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !234

match.arm10:                                      ; preds = %match.next
  %info13 = load ptr, ptr %info, align 8, !dbg !235
  %field14 = call i64 @PanicInfo.__field_get_message(ptr %info13), !dbg !235
  %concat15 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 %field14), !dbg !235
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !235
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !235
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !235
  %concat19 = call ptr @__vela_string_concat(i64 %concat.i6418, i64 %r.nat), !dbg !235
  %concat.i6420 = ptrtoint ptr %concat19 to i64, !dbg !235
  %concat21 = call ptr @__vela_string_concat(i64 %concat.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !235
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !235
  %ret.ptr23 = inttoptr i64 %concat.i6422 to ptr, !dbg !235
  ret ptr %ret.ptr23, !dbg !235

match.next12:                                     ; preds = %match.next
  %match.cmp25 = icmp eq i64 %tag, 2, !dbg !235
  br i1 %match.cmp25, label %match.arm24, label %match.end, !dbg !235

match.arm24:                                      ; preds = %match.next12
  %info26 = load ptr, ptr %info, align 8, !dbg !233
  %field27 = call i64 @PanicInfo.__field_get_message(ptr %info26), !dbg !233
  %concat28 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 %field27), !dbg !233
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !233
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !233
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !233
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 %r.nat), !dbg !233
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !233
  %ret.ptr34 = inttoptr i64 %concat.i6433 to ptr, !dbg !233
  ret ptr %ret.ptr34, !dbg !233
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/runtime/panic/unwind.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_panic_info", linkageName: "new_panic_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 95, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "panic_info_summary", linkageName: "panic_info_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "loc", scope: !6, file: !1, line: 105, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 105, column: 5, scope: !6)
!11 = !DILocation(line: 105, scope: !6)
!12 = !DILocation(line: 106, column: 5, scope: !6)
!13 = distinct !DISubprogram(name: "panic_info_location", linkageName: "panic_info_location", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 111, column: 5, scope: !13)
!15 = distinct !DISubprogram(name: "new_frame", linkageName: "new_frame", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 120, column: 5, scope: !15)
!17 = distinct !DISubprogram(name: "unknown_frame", linkageName: "unknown_frame", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 132, column: 5, scope: !17)
!19 = distinct !DISubprogram(name: "frame_has_debug_info", linkageName: "frame_has_debug_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 145, column: 9, scope: !19)
!21 = !DILocation(line: 148, column: 9, scope: !19)
!22 = !DILocation(line: 150, column: 5, scope: !19)
!23 = distinct !DISubprogram(name: "frame_summary", linkageName: "frame_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 158, column: 9, scope: !23)
!25 = !DILocation(line: 160, column: 5, scope: !23)
!26 = distinct !DISubprogram(name: "new_backtrace", linkageName: "new_backtrace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 169, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "backtrace_push", linkageName: "backtrace_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32}
!30 = !DILocalVariable(name: "count", scope: !28, file: !1, line: 179, type: !9)
!31 = !DILocalVariable(name: "idx", scope: !28, file: !1, line: 180, type: !9)
!32 = !DILocalVariable(name: "len", scope: !28, file: !1, line: 181, type: !9)
!33 = !DILocation(line: 179, column: 5, scope: !28)
!34 = !DILocation(line: 179, scope: !28)
!35 = !DILocation(line: 180, column: 5, scope: !28)
!36 = !DILocation(line: 180, scope: !28)
!37 = !DILocation(line: 181, column: 5, scope: !28)
!38 = !DILocation(line: 181, scope: !28)
!39 = !DILocation(line: 182, column: 5, scope: !28)
!40 = !DILocation(line: 183, column: 15, scope: !28)
!41 = !DILocation(line: 184, column: 13, scope: !28)
!42 = !DILocation(line: 187, column: 9, scope: !28)
!43 = distinct !DISubprogram(name: "backtrace_depth", linkageName: "backtrace_depth", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45, !46, !47}
!45 = !DILocalVariable(name: "count", scope: !43, file: !1, line: 194, type: !9)
!46 = !DILocalVariable(name: "idx", scope: !43, file: !1, line: 195, type: !9)
!47 = !DILocalVariable(name: "len", scope: !43, file: !1, line: 196, type: !9)
!48 = !DILocation(line: 194, column: 5, scope: !43)
!49 = !DILocation(line: 194, scope: !43)
!50 = !DILocation(line: 195, column: 5, scope: !43)
!51 = !DILocation(line: 195, scope: !43)
!52 = !DILocation(line: 196, column: 5, scope: !43)
!53 = !DILocation(line: 196, scope: !43)
!54 = !DILocation(line: 197, column: 5, scope: !43)
!55 = !DILocation(line: 198, column: 15, scope: !43)
!56 = !DILocation(line: 199, column: 13, scope: !43)
!57 = !DILocation(line: 201, column: 5, scope: !43)
!58 = distinct !DISubprogram(name: "backtrace_is_empty", linkageName: "backtrace_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 206, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "backtrace_format", linkageName: "backtrace_format", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66}
!62 = !DILocalVariable(name: "result", scope: !60, file: !1, line: 219, type: !9)
!63 = !DILocalVariable(name: "i", scope: !60, file: !1, line: 220, type: !9)
!64 = !DILocalVariable(name: "len", scope: !60, file: !1, line: 221, type: !9)
!65 = !DILocalVariable(name: "f", scope: !60, file: !1, line: 223, type: !9)
!66 = !DILocalVariable(name: "summary", scope: !60, file: !1, line: 224, type: !9)
!67 = !DILocation(line: 217, column: 9, scope: !60)
!68 = !DILocation(line: 219, column: 5, scope: !60)
!69 = !DILocation(line: 219, scope: !60)
!70 = !DILocation(line: 220, column: 5, scope: !60)
!71 = !DILocation(line: 220, scope: !60)
!72 = !DILocation(line: 221, column: 5, scope: !60)
!73 = !DILocation(line: 221, scope: !60)
!74 = !DILocation(line: 222, column: 5, scope: !60)
!75 = !DILocation(line: 223, column: 9, scope: !60)
!76 = !DILocation(line: 223, scope: !60)
!77 = !DILocation(line: 224, column: 9, scope: !60)
!78 = !DILocation(line: 224, scope: !60)
!79 = !DILocation(line: 225, column: 16, scope: !60)
!80 = !DILocation(line: 226, column: 11, scope: !60)
!81 = !DILocation(line: 228, column: 5, scope: !60)
!82 = distinct !DISubprogram(name: "backtrace_format_compact", linkageName: "backtrace_format_compact", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85, !86, !87}
!84 = !DILocalVariable(name: "result", scope: !82, file: !1, line: 237, type: !9)
!85 = !DILocalVariable(name: "i", scope: !82, file: !1, line: 238, type: !9)
!86 = !DILocalVariable(name: "len", scope: !82, file: !1, line: 239, type: !9)
!87 = !DILocalVariable(name: "f", scope: !82, file: !1, line: 241, type: !9)
!88 = !DILocation(line: 235, column: 9, scope: !82)
!89 = !DILocation(line: 237, column: 5, scope: !82)
!90 = !DILocation(line: 237, scope: !82)
!91 = !DILocation(line: 238, column: 5, scope: !82)
!92 = !DILocation(line: 238, scope: !82)
!93 = !DILocation(line: 239, column: 5, scope: !82)
!94 = !DILocation(line: 239, scope: !82)
!95 = !DILocation(line: 240, column: 5, scope: !82)
!96 = !DILocation(line: 241, column: 9, scope: !82)
!97 = !DILocation(line: 241, scope: !82)
!98 = !DILocation(line: 242, column: 16, scope: !82)
!99 = !DILocation(line: 243, column: 11, scope: !82)
!100 = !DILocation(line: 245, column: 5, scope: !82)
!101 = distinct !DISubprogram(name: "new_unwind_context", linkageName: "new_unwind_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!102 = !DILocation(line: 256, column: 5, scope: !101)
!103 = distinct !DISubprogram(name: "unwind_begin", linkageName: "unwind_begin", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!104 = !DILocation(line: 268, column: 26, scope: !103)
!105 = !DILocation(line: 269, column: 28, scope: !103)
!106 = distinct !DISubprogram(name: "unwind_process_frame", linkageName: "unwind_process_frame", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 278, column: 9, scope: !106)
!108 = !DILocation(line: 281, column: 24, scope: !106)
!109 = distinct !DISubprogram(name: "unwind_complete", linkageName: "unwind_complete", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 287, column: 22, scope: !109)
!111 = distinct !DISubprogram(name: "unwind_is_active", linkageName: "unwind_is_active", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!112 = !DILocation(line: 292, column: 5, scope: !111)
!113 = distinct !DISubprogram(name: "unwind_summary", linkageName: "unwind_summary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116, !117}
!115 = !DILocalVariable(name: "strat", scope: !113, file: !1, line: 298, type: !9)
!116 = !DILocalVariable(name: "info", scope: !113, file: !1, line: 299, type: !9)
!117 = !DILocalVariable(name: "loc", scope: !113, file: !1, line: 300, type: !9)
!118 = !DILocation(line: 298, column: 5, scope: !113)
!119 = !DILocation(line: 298, scope: !113)
!120 = !DILocation(line: 299, column: 5, scope: !113)
!121 = !DILocation(line: 299, scope: !113)
!122 = !DILocation(line: 300, column: 5, scope: !113)
!123 = !DILocation(line: 300, scope: !113)
!124 = !DILocation(line: 302, column: 9, scope: !113)
!125 = !DILocation(line: 304, column: 5, scope: !113)
!126 = distinct !DISubprogram(name: "panic_strategy_name", linkageName: "panic_strategy_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 316, column: 33, scope: !126)
!128 = !DILocation(line: 314, column: 35, scope: !126)
!129 = !DILocation(line: 315, column: 34, scope: !126)
!130 = distinct !DISubprogram(name: "panic_strategy_runs_defers", linkageName: "panic_strategy_runs_defers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 326, column: 33, scope: !130)
!132 = !DILocation(line: 324, column: 35, scope: !130)
!133 = !DILocation(line: 325, column: 34, scope: !130)
!134 = distinct !DISubprogram(name: "panic_strategy_captures_trace", linkageName: "panic_strategy_captures_trace", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 336, column: 33, scope: !134)
!136 = !DILocation(line: 334, column: 35, scope: !134)
!137 = !DILocation(line: 335, column: 34, scope: !134)
!138 = distinct !DISubprogram(name: "panic_with_strategy", linkageName: "panic_with_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!139 = distinct !DISubprogram(name: "panic_unwind", linkageName: "panic_unwind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142}
!141 = !DILocalVariable(name: "ctx", scope: !139, file: !1, line: 359, type: !9)
!142 = !DILocalVariable(name: "msg", scope: !139, file: !1, line: 363, type: !9)
!143 = !DILocation(line: 359, column: 5, scope: !139)
!144 = !DILocation(line: 359, scope: !139)
!145 = !DILocation(line: 363, column: 5, scope: !139)
!146 = !DILocation(line: 363, scope: !139)
!147 = distinct !DISubprogram(name: "panic_abort", linkageName: "panic_abort", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149, !150}
!149 = !DILocalVariable(name: "ctx", scope: !147, file: !1, line: 372, type: !9)
!150 = !DILocalVariable(name: "msg", scope: !147, file: !1, line: 377, type: !9)
!151 = !DILocation(line: 372, column: 5, scope: !147)
!152 = !DILocation(line: 372, scope: !147)
!153 = !DILocation(line: 377, column: 5, scope: !147)
!154 = !DILocation(line: 377, scope: !147)
!155 = distinct !DISubprogram(name: "panic_halt", linkageName: "panic_halt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157}
!157 = !DILocalVariable(name: "loc", scope: !155, file: !1, line: 385, type: !9)
!158 = !DILocation(line: 385, column: 5, scope: !155)
!159 = !DILocation(line: 385, scope: !155)
!160 = distinct !DISubprogram(name: "format_panic_full", linkageName: "format_panic_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166}
!162 = !DILocalVariable(name: "loc", scope: !160, file: !1, line: 401, type: !9)
!163 = !DILocalVariable(name: "result", scope: !160, file: !1, line: 402, type: !9)
!164 = !DILocalVariable(name: "i", scope: !160, file: !1, line: 405, type: !9)
!165 = !DILocalVariable(name: "len", scope: !160, file: !1, line: 406, type: !9)
!166 = !DILocalVariable(name: "f", scope: !160, file: !1, line: 408, type: !9)
!167 = !DILocation(line: 401, column: 5, scope: !160)
!168 = !DILocation(line: 401, scope: !160)
!169 = !DILocation(line: 402, column: 5, scope: !160)
!170 = !DILocation(line: 402, scope: !160)
!171 = !DILocation(line: 404, column: 16, scope: !160)
!172 = !DILocation(line: 405, column: 9, scope: !160)
!173 = !DILocation(line: 405, scope: !160)
!174 = !DILocation(line: 406, column: 9, scope: !160)
!175 = !DILocation(line: 406, scope: !160)
!176 = !DILocation(line: 407, column: 9, scope: !160)
!177 = !DILocation(line: 414, column: 15, scope: !160)
!178 = !DILocation(line: 417, column: 5, scope: !160)
!179 = !DILocation(line: 408, column: 13, scope: !160)
!180 = !DILocation(line: 408, scope: !160)
!181 = !DILocation(line: 410, column: 24, scope: !160)
!182 = !DILocation(line: 412, column: 24, scope: !160)
!183 = distinct !DISubprogram(name: "format_panic_line_only", linkageName: "format_panic_line_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !184)
!184 = !{!185, !186, !187, !188, !189}
!185 = !DILocalVariable(name: "loc", scope: !183, file: !1, line: 426, type: !9)
!186 = !DILocalVariable(name: "result", scope: !183, file: !1, line: 427, type: !9)
!187 = !DILocalVariable(name: "i", scope: !183, file: !1, line: 430, type: !9)
!188 = !DILocalVariable(name: "len", scope: !183, file: !1, line: 431, type: !9)
!189 = !DILocalVariable(name: "f", scope: !183, file: !1, line: 433, type: !9)
!190 = !DILocation(line: 426, column: 5, scope: !183)
!191 = !DILocation(line: 426, scope: !183)
!192 = !DILocation(line: 427, column: 5, scope: !183)
!193 = !DILocation(line: 427, scope: !183)
!194 = !DILocation(line: 429, column: 16, scope: !183)
!195 = !DILocation(line: 430, column: 9, scope: !183)
!196 = !DILocation(line: 430, scope: !183)
!197 = !DILocation(line: 431, column: 9, scope: !183)
!198 = !DILocation(line: 431, scope: !183)
!199 = !DILocation(line: 432, column: 9, scope: !183)
!200 = !DILocation(line: 439, column: 15, scope: !183)
!201 = !DILocation(line: 442, column: 5, scope: !183)
!202 = !DILocation(line: 433, column: 13, scope: !183)
!203 = !DILocation(line: 433, scope: !183)
!204 = !DILocation(line: 435, column: 24, scope: !183)
!205 = !DILocation(line: 437, column: 24, scope: !183)
!206 = distinct !DISubprogram(name: "format_panic_address_only", linkageName: "format_panic_address_only", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210, !211, !212}
!208 = !DILocalVariable(name: "loc", scope: !206, file: !1, line: 451, type: !9)
!209 = !DILocalVariable(name: "result", scope: !206, file: !1, line: 452, type: !9)
!210 = !DILocalVariable(name: "i", scope: !206, file: !1, line: 455, type: !9)
!211 = !DILocalVariable(name: "len", scope: !206, file: !1, line: 456, type: !9)
!212 = !DILocalVariable(name: "f", scope: !206, file: !1, line: 458, type: !9)
!213 = !DILocation(line: 451, column: 5, scope: !206)
!214 = !DILocation(line: 451, scope: !206)
!215 = !DILocation(line: 452, column: 5, scope: !206)
!216 = !DILocation(line: 452, scope: !206)
!217 = !DILocation(line: 454, column: 16, scope: !206)
!218 = !DILocation(line: 455, column: 9, scope: !206)
!219 = !DILocation(line: 455, scope: !206)
!220 = !DILocation(line: 456, column: 9, scope: !206)
!221 = !DILocation(line: 456, scope: !206)
!222 = !DILocation(line: 457, column: 9, scope: !206)
!223 = !DILocation(line: 460, column: 15, scope: !206)
!224 = !DILocation(line: 463, column: 5, scope: !206)
!225 = !DILocation(line: 458, column: 13, scope: !206)
!226 = !DILocation(line: 458, scope: !206)
!227 = !DILocation(line: 459, column: 20, scope: !206)
!228 = distinct !DISubprogram(name: "format_panic_message", linkageName: "format_panic_message", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230}
!230 = !DILocalVariable(name: "loc", scope: !228, file: !1, line: 469, type: !9)
!231 = !DILocation(line: 469, column: 5, scope: !228)
!232 = !DILocation(line: 469, scope: !228)
!233 = !DILocation(line: 478, column: 13, scope: !228)
!234 = !DILocation(line: 472, column: 13, scope: !228)
!235 = !DILocation(line: 475, column: 13, scope: !228)
