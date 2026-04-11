; ModuleID = 'bootstrap/stage2/src/stdlib/io.vl'
source_filename = "bootstrap/stage2/src/stdlib/io.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.2 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"IoConfig(buffer_size=\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", flush=\00" }>
@.vstr.4 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c", timeout_ms=\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"eof\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"timeout\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"closed\00" }>
@.vstr.10 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"permission\00" }>
@.vstr.11 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"not_found\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.13 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.14 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"bytes_written=\00" }>
@.vstr.15 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" flush_count=\00" }>
@.vstr.16 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" error_count=\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.20 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"bytes_written\00" }>
@.vstr.21 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.23 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"flush_count\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.26 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"error_count\00" }>
@.vstr.27 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

define i64 @IoConfig.__field_get_buffer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %buffer_size = load i64, ptr %f.ptr, align 8
  ret i64 %buffer_size
}

define i64 @IoConfig.__field_set_buffer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoConfig.__field_get_flush_on_newline(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %flush_on_newline = load i64, ptr %f.ptr, align 8
  ret i64 %flush_on_newline
}

define i64 @IoConfig.__field_set_flush_on_newline(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoConfig.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %timeout_ms = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_ms
}

define i64 @IoConfig.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteBuffer.__field_get_data(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %data = load i64, ptr %f.ptr, align 8
  ret i64 %data
}

define i64 @ByteBuffer.__field_set_data(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteBuffer.__field_get_position(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %position = load i64, ptr %f.ptr, align 8
  ret i64 %position
}

define i64 @ByteBuffer.__field_set_position(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteBuffer.__field_get_capacity(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %capacity = load i64, ptr %f.ptr, align 8
  ret i64 %capacity
}

define i64 @ByteBuffer.__field_set_capacity(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LineReader.__field_get_buffer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %buffer = load i64, ptr %f.ptr, align 8
  ret i64 %buffer
}

define i64 @LineReader.__field_set_buffer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LineReader.__field_get_line_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %line_count = load i64, ptr %f.ptr, align 8
  ret i64 %line_count
}

define i64 @LineReader.__field_set_line_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LineReader.__field_get_eof(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %eof = load i64, ptr %f.ptr, align 8
  ret i64 %eof
}

define i64 @LineReader.__field_set_eof(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WriteStats.__field_get_bytes_written(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %bytes_written = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_written
}

define i64 @WriteStats.__field_set_bytes_written(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WriteStats.__field_get_flush_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %flush_count = load i64, ptr %f.ptr, align 8
  ret i64 %flush_count
}

define i64 @WriteStats.__field_set_flush_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WriteStats.__field_get_error_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %error_count = load i64, ptr %f.ptr, align 8
  ret i64 %error_count
}

define i64 @WriteStats.__field_set_error_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoError.__field_get_code(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %code = load i64, ptr %f.ptr, align 8
  ret i64 %code
}

define i64 @IoError.__field_set_code(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoError.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @IoError.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoResult.__field_get_success(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %success = load i64, ptr %f.ptr, align 8
  ret i64 %success
}

define i64 @IoResult.__field_set_success(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoResult.__field_get_bytes_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %bytes_count = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_count
}

define i64 @IoResult.__field_set_bytes_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoResult.__field_get_error(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %error = load i64, ptr %f.ptr, align 8
  ret i64 %error
}

define i64 @IoResult.__field_set_error(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @io_default_config() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 4096, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 1, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 30000, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @io_create_config(i64 %0, i64 %1) !dbg !6 {
entry:
  %buf_size = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %buf_size, align 8, !dbg !5
  %timeout = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %timeout, align 8, !dbg !5
  %size = alloca i64, align 8, !dbg !11
  %buf_size1 = load i64, ptr %buf_size, align 8, !dbg !11
  store i64 %buf_size1, ptr %size, align 8, !dbg !11
    #dbg_declare(ptr %size, !8, !DIExpression(), !12)
  %size2 = load i64, ptr %size, align 8, !dbg !11
  %lt = icmp slt i64 %size2, 64, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  store i64 64, ptr %size, align 8, !dbg !13
  br label %merge, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ], !dbg !13
  %t = alloca i64, align 8, !dbg !14
  %timeout3 = load i64, ptr %timeout, align 8, !dbg !14
  store i64 %timeout3, ptr %t, align 8, !dbg !14
    #dbg_declare(ptr %t, !10, !DIExpression(), !15)
  %t4 = load i64, ptr %t, align 8, !dbg !14
  %lt5 = icmp slt i64 %t4, 0, !dbg !14
  %lt.i646 = zext i1 %lt5 to i64, !dbg !14
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !14
  br i1 %cond7, label %then8, label %else9, !dbg !14

then8:                                            ; preds = %merge
  store i64 0, ptr %t, align 8, !dbg !16
  br label %merge10, !dbg !16

else9:                                            ; preds = %merge
  br label %merge10, !dbg !16

merge10:                                          ; preds = %else9, %then8
  %ifval11 = phi i64 [ 0, %then8 ], [ 0, %else9 ], !dbg !16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %size12 = load i64, ptr %size, align 8, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 %size12, ptr %field, align 8, !dbg !17
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 0, ptr %field13, align 8, !dbg !17
  %t14 = load i64, ptr %t, align 8, !dbg !17
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 %t14, ptr %field15, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !17
  ret ptr %ret.ptr, !dbg !17
}

define i1 @io_validate_config(ptr %0) !dbg !18 {
entry:
  %config = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %config, align 8, !dbg !17
  %config1 = load ptr, ptr %config, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !17
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !17
  %buffer_size = load i64, ptr %field, align 8, !dbg !17
  %lt = icmp slt i64 %buffer_size, 1, !dbg !17
  %lt.i64 = zext i1 %lt to i64, !dbg !17
  %cond = trunc i64 %lt.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i1 false, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !19
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !19
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !19
  %timeout_ms = load i64, ptr %field5, align 8, !dbg !19
  %lt6 = icmp slt i64 %timeout_ms, 0, !dbg !19
  %lt.i647 = zext i1 %lt6 to i64, !dbg !19
  %cond8 = trunc i64 %lt.i647 to i1, !dbg !19
  br i1 %cond8, label %then9, label %else10, !dbg !19

then9:                                            ; preds = %merge
  ret i1 false, !dbg !20

else10:                                           ; preds = %merge
  br label %merge11, !dbg !20

merge11:                                          ; preds = %else10
  ret i1 true, !dbg !21
}

define ptr @io_config_describe(ptr %0) !dbg !22 {
entry:
  %config = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %config, align 8, !dbg !21
  %flush_str = alloca ptr, align 8, !dbg !25
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %flush_str, align 8, !dbg !25
    #dbg_declare(ptr %flush_str, !24, !DIExpression(), !26)
  %config1 = load ptr, ptr %config, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !25
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %flush_on_newline = load i64, ptr %field, align 8, !dbg !25
  %cond = trunc i64 %flush_on_newline to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %flush_str, align 8, !dbg !27
  br label %merge, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !27
  %config2 = load ptr, ptr %config, align 8, !dbg !28
  %field3 = call i64 @IoConfig.__field_get_buffer_size(ptr %config2), !dbg !28
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !28
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !28
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !28
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !28
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !28
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !28
  %flush_str6 = load ptr, ptr %flush_str, align 8, !dbg !28
  %concat7 = call ptr @__vela_string_concat(i64 %concat.i645, ptr %flush_str6), !dbg !28
  %concat.i648 = ptrtoint ptr %concat7 to i64, !dbg !28
  %concat9 = call ptr @__vela_string_concat(i64 %concat.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !28
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !28
  %config11 = load ptr, ptr %config, align 8, !dbg !28
  %field12 = call i64 @IoConfig.__field_get_timeout_ms(ptr %config11), !dbg !28
  %istr13 = call ptr @__vela_i64_to_string(i64 %field12), !dbg !28
  %istr.i6414 = ptrtoint ptr %istr13 to i64, !dbg !28
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 %istr.i6414), !dbg !28
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !28
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !28
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !28
  %ret.ptr = inttoptr i64 %concat.i6418 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @io_buffer_create(i64 %0) !dbg !29 {
entry:
  %capacity = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %capacity, align 8, !dbg !28
  %cap = alloca i64, align 8, !dbg !32
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !32
  store i64 %capacity1, ptr %cap, align 8, !dbg !32
    #dbg_declare(ptr %cap, !31, !DIExpression(), !33)
  %cap2 = load i64, ptr %cap, align 8, !dbg !32
  %lt = icmp slt i64 %cap2, 1, !dbg !32
  %lt.i64 = zext i1 %lt to i64, !dbg !32
  %cond = trunc i64 %lt.i64 to i1, !dbg !32
  br i1 %cond, label %then, label %else, !dbg !32

then:                                             ; preds = %entry
  store i64 1, ptr %cap, align 8, !dbg !34
  br label %merge, !dbg !34

else:                                             ; preds = %entry
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !34
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !35
  %call = call i64 @List.new(), !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !35
  store i64 %call, ptr %field, align 8, !dbg !35
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !35
  store i64 0, ptr %field3, align 8, !dbg !35
  %cap4 = load i64, ptr %cap, align 8, !dbg !35
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !35
  store i64 %cap4, ptr %field5, align 8, !dbg !35
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !35
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35
}

declare i64 @List.new()

define i1 @io_buffer_write_byte(ptr %0, i64 %1) !dbg !36 {
entry:
  %buf = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %buf, align 8, !dbg !35
  %b = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %b, align 8, !dbg !35
  %buf1 = load ptr, ptr %buf, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !35
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %data = load i64, ptr %field, align 8, !dbg !35
  %call = call i64 @List.len(i64 %data), !dbg !35
  %buf2 = load ptr, ptr %buf, align 8, !dbg !35
  %v.i643 = ptrtoint ptr %buf2 to i64, !dbg !35
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !35
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !35
  %capacity = load i64, ptr %field5, align 8, !dbg !35
  %ge = icmp sge i64 %call, %capacity, !dbg !35
  %ge.i64 = zext i1 %ge to i64, !dbg !35
  %cond = trunc i64 %ge.i64 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  ret i1 false, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %buf6 = load ptr, ptr %buf, align 8, !dbg !37
  %v.i647 = ptrtoint ptr %buf6 to i64, !dbg !37
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !37
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !37
  %data10 = load i64, ptr %field9, align 8, !dbg !37
  %b11 = load i64, ptr %b, align 8, !dbg !37
  %call12 = call i64 @List.push(i64 %data10, i64 %b11), !dbg !37
  ret i1 true, !dbg !38
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i64 @io_buffer_read_byte(ptr %0) !dbg !39 {
entry:
  %buf = alloca ptr, align 8, !dbg !38
  store ptr %0, ptr %buf, align 8, !dbg !38
  %buf1 = load ptr, ptr %buf, align 8, !dbg !38
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !38
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !38
  %position = load i64, ptr %field, align 8, !dbg !38
  %buf2 = load ptr, ptr %buf, align 8, !dbg !38
  %v.i643 = ptrtoint ptr %buf2 to i64, !dbg !38
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !38
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !38
  %data = load i64, ptr %field5, align 8, !dbg !38
  %call = call i64 @List.len(i64 %data), !dbg !38
  %ge = icmp sge i64 %position, %call, !dbg !38
  %ge.i64 = zext i1 %ge to i64, !dbg !38
  %cond = trunc i64 %ge.i64 to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 -1, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %buf6 = load ptr, ptr %buf, align 8, !dbg !43
  %v.i647 = ptrtoint ptr %buf6 to i64, !dbg !43
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !43
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !43
  %data10 = load i64, ptr %field9, align 8, !dbg !43
  %buf11 = load ptr, ptr %buf, align 8, !dbg !43
  %v.i6412 = ptrtoint ptr %buf11 to i64, !dbg !43
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !43
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !43
  %position15 = load i64, ptr %field14, align 8, !dbg !43
  %idx = call i64 @List.__index(i64 %data10, i64 %position15), !dbg !43
  %val = alloca i64, align 8, !dbg !43
  store i64 %idx, ptr %val, align 8, !dbg !43
    #dbg_declare(ptr %val, !41, !DIExpression(), !44)
  %buf16 = load ptr, ptr %buf, align 8, !dbg !45
  %v.i6417 = ptrtoint ptr %buf16 to i64, !dbg !45
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !45
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !45
  %position20 = load i64, ptr %field19, align 8, !dbg !45
  %add = add i64 %position20, 1, !dbg !45
  %buf21 = load ptr, ptr %buf, align 8, !dbg !45
  %v.i6422 = ptrtoint ptr %buf21 to i64, !dbg !45
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !45
  %field24 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !45
  store i64 %add, ptr %field24, align 8, !dbg !45
  ret i64 %idx, !dbg !46
}

declare i64 @List.__index(i64, i64)

define i64 @io_buffer_remaining(ptr %0) !dbg !47 {
entry:
  %buf = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %buf, align 8, !dbg !46
  %buf1 = load ptr, ptr %buf, align 8, !dbg !50
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !50
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !50
  %data = load i64, ptr %field, align 8, !dbg !50
  %call = call i64 @List.len(i64 %data), !dbg !50
  %total = alloca i64, align 8, !dbg !50
  store i64 %call, ptr %total, align 8, !dbg !50
    #dbg_declare(ptr %total, !49, !DIExpression(), !51)
  %buf2 = load ptr, ptr %buf, align 8, !dbg !50
  %v.i643 = ptrtoint ptr %buf2 to i64, !dbg !50
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !50
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !50
  %position = load i64, ptr %field5, align 8, !dbg !50
  %ge = icmp sge i64 %position, %call, !dbg !50
  %ge.i64 = zext i1 %ge to i64, !dbg !50
  %cond = trunc i64 %ge.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 0, !dbg !52

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else
  %buf6 = load ptr, ptr %buf, align 8, !dbg !53
  %v.i647 = ptrtoint ptr %buf6 to i64, !dbg !53
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !53
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !53
  %position10 = load i64, ptr %field9, align 8, !dbg !53
  %sub = sub i64 %call, %position10, !dbg !53
  ret i64 %sub, !dbg !53
}

define i64 @io_buffer_count(ptr %0) !dbg !54 {
entry:
  %buf = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %buf, align 8, !dbg !53
  %buf1 = load ptr, ptr %buf, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !55
  %data = load i64, ptr %field, align 8, !dbg !55
  %call = call i64 @List.len(i64 %data), !dbg !55
  ret i64 %call, !dbg !55
}

define i1 @io_buffer_is_empty(ptr %0) !dbg !56 {
entry:
  %buf = alloca ptr, align 8, !dbg !55
  store ptr %0, ptr %buf, align 8, !dbg !55
  %buf1 = load ptr, ptr %buf, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !55
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %call = call i64 @io_buffer_remaining(ptr %a.ptr), !dbg !55
  %eq = icmp eq i64 %call, 0, !dbg !55
  %eq.i64 = zext i1 %eq to i64, !dbg !55
  %cond = trunc i64 %eq.i64 to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret i1 true, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  ret i1 false, !dbg !58
}

define i1 @io_buffer_is_full(ptr %0) !dbg !59 {
entry:
  %buf = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %buf, align 8, !dbg !58
  %buf1 = load ptr, ptr %buf, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !58
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !58
  %data = load i64, ptr %field, align 8, !dbg !58
  %call = call i64 @List.len(i64 %data), !dbg !58
  %buf2 = load ptr, ptr %buf, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %buf2 to i64, !dbg !58
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !58
  %capacity = load i64, ptr %field5, align 8, !dbg !58
  %ge = icmp sge i64 %call, %capacity, !dbg !58
  %ge.i64 = zext i1 %ge to i64, !dbg !58
  %cond = trunc i64 %ge.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  ret i1 true, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  ret i1 false, !dbg !61
}

define void @io_buffer_reset(ptr %0) !dbg !62 {
entry:
  %buf = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %buf, align 8, !dbg !61
  %call = call i64 @List.new(), !dbg !63
  %buf1 = load ptr, ptr %buf, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %buf1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  store i64 %call, ptr %field, align 8, !dbg !63
  %buf2 = load ptr, ptr %buf, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %buf2 to i64, !dbg !64
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !64
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !64
  store i64 0, ptr %field5, align 8, !dbg !64
  ret void, !dbg !64
}

define ptr @io_line_reader_create(i64 %0) !dbg !65 {
entry:
  %buf_size = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %buf_size, align 8, !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %buf_size1 = load i64, ptr %buf_size, align 8, !dbg !66
  %call = call ptr @io_buffer_create(i64 %buf_size1), !dbg !66
  %r.i64 = ptrtoint ptr %call to i64, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %r.i64, ptr %field, align 8, !dbg !66
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 0, ptr %field2, align 8, !dbg !66
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !66
  store i64 0, ptr %field3, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66
}

define void @io_line_reader_feed(ptr %0, ptr %1) !dbg !67 {
entry:
  %reader = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %reader, align 8, !dbg !66
  %data = alloca ptr, align 8, !dbg !66
  store ptr %1, ptr %data, align 8, !dbg !66
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70
    #dbg_declare(ptr %i, !69, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !72
  %data2 = load ptr, ptr %data, align 8, !dbg !72
  %v.i64 = ptrtoint ptr %data2 to i64, !dbg !72
  %call = call i64 @len(i64 %v.i64), !dbg !72
  %lt = icmp slt i64 %i1, %call, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %data3 = load ptr, ptr %data, align 8, !dbg !72
  %v.i644 = ptrtoint ptr %data3 to i64, !dbg !72
  %i5 = load i64, ptr %i, align 8, !dbg !72
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !72
  %eq = icmp eq i64 %chr, 10, !dbg !72
  %eq.i64 = zext i1 %eq to i64, !dbg !72
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !72
  br i1 %cond6, label %then, label %else, !dbg !72

while.end:                                        ; preds = %while.cond
  %reader15 = load ptr, ptr %reader, align 8, !dbg !73
  %v.i6416 = ptrtoint ptr %reader15 to i64, !dbg !73
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !73
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !73
  store i64 0, ptr %field18, align 8, !dbg !73
  ret void, !dbg !73

then:                                             ; preds = %while.body
  %reader7 = load ptr, ptr %reader, align 8, !dbg !74
  %v.i648 = ptrtoint ptr %reader7 to i64, !dbg !74
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !74
  %line_count = load i64, ptr %field, align 8, !dbg !74
  %add = add i64 %line_count, 1, !dbg !74
  %reader9 = load ptr, ptr %reader, align 8, !dbg !74
  %v.i6410 = ptrtoint ptr %reader9 to i64, !dbg !74
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !74
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !74
  store i64 %add, ptr %field12, align 8, !dbg !74
  br label %merge, !dbg !74

else:                                             ; preds = %while.body
  br label %merge, !dbg !74

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !74
  %i13 = load i64, ptr %i, align 8, !dbg !75
  %add14 = add i64 %i13, 1, !dbg !75
  store i64 %add14, ptr %i, align 8, !dbg !75
  br label %while.cond, !dbg !75
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @io_line_reader_count(ptr %0) !dbg !76 {
entry:
  %reader = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %reader, align 8, !dbg !73
  %reader1 = load ptr, ptr %reader, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %reader1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !77
  %line_count = load i64, ptr %field, align 8, !dbg !77
  ret i64 %line_count, !dbg !77
}

define void @io_line_reader_set_eof(ptr %0) !dbg !78 {
entry:
  %reader = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %reader, align 8, !dbg !77
  %reader1 = load ptr, ptr %reader, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %reader1 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 1, ptr %field, align 8, !dbg !79
  ret void, !dbg !79
}

define ptr @io_write_stats_create() !dbg !80 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 0, ptr %field, align 8, !dbg !81
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 0, ptr %field1, align 8, !dbg !81
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !81
  store i64 0, ptr %field2, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !81
  ret ptr %ret.ptr, !dbg !81
}

define void @io_record_write(ptr %0, i64 %1) !dbg !82 {
entry:
  %stats = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %stats, align 8, !dbg !81
  %bytes = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %bytes, align 8, !dbg !81
  %stats1 = load ptr, ptr %stats, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !83
  %bytes_written = load i64, ptr %field, align 8, !dbg !83
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !83
  %add = add i64 %bytes_written, %bytes2, !dbg !83
  %stats3 = load ptr, ptr %stats, align 8, !dbg !83
  %v.i644 = ptrtoint ptr %stats3 to i64, !dbg !83
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !83
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !83
  store i64 %add, ptr %field6, align 8, !dbg !83
  ret void, !dbg !83
}

define void @io_record_flush(ptr %0) !dbg !84 {
entry:
  %stats = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %stats, align 8, !dbg !83
  %stats1 = load ptr, ptr %stats, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !85
  %flush_count = load i64, ptr %field, align 8, !dbg !85
  %add = add i64 %flush_count, 1, !dbg !85
  %stats2 = load ptr, ptr %stats, align 8, !dbg !85
  %v.i643 = ptrtoint ptr %stats2 to i64, !dbg !85
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !85
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !85
  store i64 %add, ptr %field5, align 8, !dbg !85
  ret void, !dbg !85
}

define void @io_record_error(ptr %0) !dbg !86 {
entry:
  %stats = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %stats, align 8, !dbg !85
  %stats1 = load ptr, ptr %stats, align 8, !dbg !87
  %v.i64 = ptrtoint ptr %stats1 to i64, !dbg !87
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !87
  %error_count = load i64, ptr %field, align 8, !dbg !87
  %add = add i64 %error_count, 1, !dbg !87
  %stats2 = load ptr, ptr %stats, align 8, !dbg !87
  %v.i643 = ptrtoint ptr %stats2 to i64, !dbg !87
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !87
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !87
  store i64 %add, ptr %field5, align 8, !dbg !87
  ret void, !dbg !87
}

define ptr @io_error_name(i64 %0) !dbg !88 {
entry:
  %code = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %code, align 8, !dbg !87
  %code1 = load i64, ptr %code, align 8, !dbg !87
  %eq = icmp eq i64 %code1, 0, !dbg !87
  %eq.i64 = zext i1 %eq to i64, !dbg !87
  %cond = trunc i64 %eq.i64 to i1, !dbg !87
  br i1 %cond, label %then, label %else, !dbg !87

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !89
  %eq3 = icmp eq i64 %code2, 1, !dbg !89
  %eq.i644 = zext i1 %eq3 to i64, !dbg !89
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !89
  br i1 %cond5, label %then6, label %else7, !dbg !89

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !90

else7:                                            ; preds = %merge
  br label %merge8, !dbg !90

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !90
  %eq10 = icmp eq i64 %code9, 2, !dbg !90
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !90
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !90
  br i1 %cond12, label %then13, label %else14, !dbg !90

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !91

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !91

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !91
  %eq17 = icmp eq i64 %code16, 3, !dbg !91
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !91
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !91
  br i1 %cond19, label %then20, label %else21, !dbg !91

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !92

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !92

merge22:                                          ; preds = %else21
  %code23 = load i64, ptr %code, align 8, !dbg !92
  %eq24 = icmp eq i64 %code23, 4, !dbg !92
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !92
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !92
  br i1 %cond26, label %then27, label %else28, !dbg !92

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !93

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !93

merge29:                                          ; preds = %else28
  %code30 = load i64, ptr %code, align 8, !dbg !93
  %eq31 = icmp eq i64 %code30, 5, !dbg !93
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !93
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !93
  br i1 %cond33, label %then34, label %else35, !dbg !93

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !94

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !94

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !95
}

define ptr @io_result_ok(i64 %0) !dbg !96 {
entry:
  %bytes = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %bytes, align 8, !dbg !95
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !97
  store i64 1, ptr %field, align 8, !dbg !97
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !97
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !97
  store i64 %bytes1, ptr %field2, align 8, !dbg !97
  %struct3 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !97
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct3, i32 0, i32 0, !dbg !97
  store i64 0, ptr %field4, align 8, !dbg !97
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct3, i32 0, i32 1, !dbg !97
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !97
  %struct.i64 = ptrtoint ptr %struct3 to i64, !dbg !97
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !97
  store i64 %struct.i64, ptr %field6, align 8, !dbg !97
  %struct.i647 = ptrtoint ptr %struct to i64, !dbg !97
  %ret.ptr = inttoptr i64 %struct.i647 to ptr, !dbg !97
  ret ptr %ret.ptr, !dbg !97
}

define ptr @io_result_err(i64 %0, ptr %1) !dbg !98 {
entry:
  %code = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %code, align 8, !dbg !97
  %msg = alloca ptr, align 8, !dbg !97
  store ptr %1, ptr %msg, align 8, !dbg !97
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !99
  store i64 0, ptr %field, align 8, !dbg !99
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !99
  store i64 0, ptr %field1, align 8, !dbg !99
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !99
  %code3 = load i64, ptr %code, align 8, !dbg !99
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct2, i32 0, i32 0, !dbg !99
  store i64 %code3, ptr %field4, align 8, !dbg !99
  %msg5 = load ptr, ptr %msg, align 8, !dbg !99
  %v.i64 = ptrtoint ptr %msg5 to i64, !dbg !99
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct2, i32 0, i32 1, !dbg !99
  store i64 %v.i64, ptr %field6, align 8, !dbg !99
  %struct.i64 = ptrtoint ptr %struct2 to i64, !dbg !99
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !99
  store i64 %struct.i64, ptr %field7, align 8, !dbg !99
  %struct.i648 = ptrtoint ptr %struct to i64, !dbg !99
  %ret.ptr = inttoptr i64 %struct.i648 to ptr, !dbg !99
  ret ptr %ret.ptr, !dbg !99
}

define ptr @io_format_stats_text(ptr %0) !dbg !100 {
entry:
  %stats = alloca ptr, align 8, !dbg !99
  store ptr %0, ptr %stats, align 8, !dbg !99
  %stats1 = load ptr, ptr %stats, align 8, !dbg !101
  %field = call i64 @WriteStats.__field_get_bytes_written(ptr %stats1), !dbg !101
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !101
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !101
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !101
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !101
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !101
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !101
  %stats4 = load ptr, ptr %stats, align 8, !dbg !101
  %field5 = call i64 @WriteStats.__field_get_flush_count(ptr %stats4), !dbg !101
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !101
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !101
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !101
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !101
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !101
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !101
  %stats12 = load ptr, ptr %stats, align 8, !dbg !101
  %field13 = call i64 @WriteStats.__field_get_error_count(ptr %stats12), !dbg !101
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !101
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !101
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !101
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !101
  %ret.ptr = inttoptr i64 %concat.i6417 to ptr, !dbg !101
  ret ptr %ret.ptr, !dbg !101
}

define ptr @io_format_stats_json(ptr %0) !dbg !102 {
entry:
  %stats = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %stats, align 8, !dbg !101
  %q = alloca i64, align 8, !dbg !107
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !107
    #dbg_declare(ptr %q, !104, !DIExpression(), !108)
  %lb = alloca i64, align 8, !dbg !109
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !109
    #dbg_declare(ptr %lb, !105, !DIExpression(), !110)
  %rb = alloca i64, align 8, !dbg !111
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !111
    #dbg_declare(ptr %rb, !106, !DIExpression(), !112)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !113
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !113
  %concat1 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !113
  %concat.i642 = ptrtoint ptr %concat1 to i64, !dbg !113
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i642, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !113
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !113
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !113
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !113
  %stats7 = load ptr, ptr %stats, align 8, !dbg !113
  %field = call i64 @WriteStats.__field_get_bytes_written(ptr %stats7), !dbg !113
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !113
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !113
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i646, i64 %istr.i64), !dbg !113
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !113
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !113
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !113
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !113
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !113
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !113
  %stats20 = load ptr, ptr %stats, align 8, !dbg !113
  %field21 = call i64 @WriteStats.__field_get_flush_count(ptr %stats20), !dbg !113
  %istr22 = call ptr @__vela_i64_to_string(i64 %field21), !dbg !113
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !113
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6423), !dbg !113
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !113
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !113
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !113
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !113
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !113
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !113
  %stats36 = load ptr, ptr %stats, align 8, !dbg !113
  %field37 = call i64 @WriteStats.__field_get_error_count(ptr %stats36), !dbg !113
  %istr38 = call ptr @__vela_i64_to_string(i64 %field37), !dbg !113
  %istr.i6439 = ptrtoint ptr %istr38 to i64, !dbg !113
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i6439), !dbg !113
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !113
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !113
  %ret.ptr = inttoptr i64 %concat.i6443 to ptr, !dbg !113
  ret ptr %ret.ptr, !dbg !113
}

declare i64 @__libc_read(i32, ptr, i64)

declare i64 @__libc_write(i32, ptr, i64)

declare i64 @__libc_strlen(ptr)

declare ptr @__vela_page_alloc(i64)

declare ptr @__vela_raw_cstr(ptr)

define i64 @io_read_exact(i32 %0, ptr %1, i64 %2) !dbg !114 {
entry:
  %fd = alloca i64, align 8, !dbg !113
  %p.i64 = sext i32 %0 to i64, !dbg !113
  store i64 %p.i64, ptr %fd, align 8, !dbg !113
  %buf = alloca ptr, align 8, !dbg !113
  store ptr %1, ptr %buf, align 8, !dbg !113
  %count = alloca i64, align 8, !dbg !113
  store i64 %2, ptr %count, align 8, !dbg !113
  %total = alloca i64, align 8, !dbg !118
  store i64 0, ptr %total, align 8, !dbg !118
    #dbg_declare(ptr %total, !116, !DIExpression(), !119)
  br label %while.cond, !dbg !120

while.cond:                                       ; preds = %merge, %entry
  %total1 = load i64, ptr %total, align 8, !dbg !120
  %count2 = load i64, ptr %count, align 8, !dbg !120
  %lt = icmp slt i64 %total1, %count2, !dbg !120
  %lt.i64 = zext i1 %lt to i64, !dbg !120
  %cond = trunc i64 %lt.i64 to i1, !dbg !120
  br i1 %cond, label %while.body, label %while.end, !dbg !120

while.body:                                       ; preds = %while.cond
  %fd3 = load i64, ptr %fd, align 8, !dbg !121
  %buf4 = load i64, ptr %buf, align 8, !dbg !121
  %total5 = load i64, ptr %total, align 8, !dbg !121
  %add = add i64 %buf4, %total5, !dbg !121
  %count6 = load i64, ptr %count, align 8, !dbg !121
  %total7 = load i64, ptr %total, align 8, !dbg !121
  %sub = sub i64 %count6, %total7, !dbg !121
  %a.i32 = trunc i64 %fd3 to i32, !dbg !121
  %a.ptr = inttoptr i64 %add to ptr, !dbg !121
  %call = call i64 @__libc_read(i32 %a.i32, ptr %a.ptr, i64 %sub), !dbg !121
  %n = alloca i64, align 8, !dbg !121
  store i64 %call, ptr %n, align 8, !dbg !121
    #dbg_declare(ptr %n, !117, !DIExpression(), !122)
  %le = icmp sle i64 %call, 0, !dbg !121
  %le.i64 = zext i1 %le to i64, !dbg !121
  %cond8 = trunc i64 %le.i64 to i1, !dbg !121
  br i1 %cond8, label %then, label %else, !dbg !121

while.end:                                        ; preds = %while.cond
  %total16 = load i64, ptr %total, align 8, !dbg !123
  ret i64 %total16, !dbg !123

then:                                             ; preds = %while.body
  %eq = icmp eq i64 %call, 0, !dbg !121
  %eq.i64 = zext i1 %eq to i64, !dbg !121
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !121
  br i1 %cond9, label %then10, label %else11, !dbg !121

else:                                             ; preds = %while.body
  br label %merge, !dbg !124

merge:                                            ; preds = %else
  %total14 = load i64, ptr %total, align 8, !dbg !125
  %add15 = add i64 %total14, %call, !dbg !125
  store i64 %add15, ptr %total, align 8, !dbg !125
  br label %while.cond, !dbg !125

then10:                                           ; preds = %then
  %total13 = load i64, ptr %total, align 8, !dbg !126
  ret i64 %total13, !dbg !126

else11:                                           ; preds = %then
  br label %merge12, !dbg !126

merge12:                                          ; preds = %else11
  ret i64 -1, !dbg !124
}

define i64 @io_write_all(i32 %0, ptr %1, i64 %2) !dbg !127 {
entry:
  %fd = alloca i64, align 8, !dbg !123
  %p.i64 = sext i32 %0 to i64, !dbg !123
  store i64 %p.i64, ptr %fd, align 8, !dbg !123
  %buf = alloca ptr, align 8, !dbg !123
  store ptr %1, ptr %buf, align 8, !dbg !123
  %count = alloca i64, align 8, !dbg !123
  store i64 %2, ptr %count, align 8, !dbg !123
  %total = alloca i64, align 8, !dbg !131
  store i64 0, ptr %total, align 8, !dbg !131
    #dbg_declare(ptr %total, !129, !DIExpression(), !132)
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %merge, %entry
  %total1 = load i64, ptr %total, align 8, !dbg !133
  %count2 = load i64, ptr %count, align 8, !dbg !133
  %lt = icmp slt i64 %total1, %count2, !dbg !133
  %lt.i64 = zext i1 %lt to i64, !dbg !133
  %cond = trunc i64 %lt.i64 to i1, !dbg !133
  br i1 %cond, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  %fd3 = load i64, ptr %fd, align 8, !dbg !134
  %buf4 = load i64, ptr %buf, align 8, !dbg !134
  %total5 = load i64, ptr %total, align 8, !dbg !134
  %add = add i64 %buf4, %total5, !dbg !134
  %count6 = load i64, ptr %count, align 8, !dbg !134
  %total7 = load i64, ptr %total, align 8, !dbg !134
  %sub = sub i64 %count6, %total7, !dbg !134
  %a.i32 = trunc i64 %fd3 to i32, !dbg !134
  %a.ptr = inttoptr i64 %add to ptr, !dbg !134
  %call = call i64 @__libc_write(i32 %a.i32, ptr %a.ptr, i64 %sub), !dbg !134
  %n = alloca i64, align 8, !dbg !134
  store i64 %call, ptr %n, align 8, !dbg !134
    #dbg_declare(ptr %n, !130, !DIExpression(), !135)
  %le = icmp sle i64 %call, 0, !dbg !134
  %le.i64 = zext i1 %le to i64, !dbg !134
  %cond8 = trunc i64 %le.i64 to i1, !dbg !134
  br i1 %cond8, label %then, label %else, !dbg !134

while.end:                                        ; preds = %while.cond
  %total11 = load i64, ptr %total, align 8, !dbg !136
  ret i64 %total11, !dbg !136

then:                                             ; preds = %while.body
  ret i64 -1, !dbg !137

else:                                             ; preds = %while.body
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %total9 = load i64, ptr %total, align 8, !dbg !138
  %add10 = add i64 %total9, %call, !dbg !138
  store i64 %add10, ptr %total, align 8, !dbg !138
  br label %while.cond, !dbg !138
}

declare void @__vela_memcpy(ptr, ptr, i64)

define ptr @io_read_line(i32 %0) !dbg !139 {
entry:
  %fd = alloca i64, align 8, !dbg !136
  %p.i64 = sext i32 %0 to i64, !dbg !136
  store i64 %p.i64, ptr %fd, align 8, !dbg !136
  %call = call ptr @__vela_page_alloc(i64 4096), !dbg !146
  %r.i64 = ptrtoint ptr %call to i64, !dbg !146
  %buf = alloca i64, align 8, !dbg !146
  store i64 %r.i64, ptr %buf, align 8, !dbg !146
    #dbg_declare(ptr %buf, !141, !DIExpression(), !147)
  %eq = icmp eq i64 %r.i64, 0, !dbg !146
  %eq.i64 = zext i1 %eq to i64, !dbg !146
  %cond = trunc i64 %eq.i64 to i1, !dbg !146
  br i1 %cond, label %then, label %else, !dbg !146

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %call1 = call ptr @__vela_page_alloc(i64 8), !dbg !149
  %r.i642 = ptrtoint ptr %call1 to i64, !dbg !149
  %tmp = alloca i64, align 8, !dbg !149
  store i64 %r.i642, ptr %tmp, align 8, !dbg !149
    #dbg_declare(ptr %tmp, !142, !DIExpression(), !150)
  %eq3 = icmp eq i64 %r.i642, 0, !dbg !149
  %eq.i644 = zext i1 %eq3 to i64, !dbg !149
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !149
  br i1 %cond5, label %then6, label %else7, !dbg !149

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !151

else7:                                            ; preds = %merge
  br label %merge8, !dbg !151

merge8:                                           ; preds = %else7
  %pos = alloca i64, align 8, !dbg !152
  store i64 0, ptr %pos, align 8, !dbg !152
    #dbg_declare(ptr %pos, !143, !DIExpression(), !153)
  br label %while.cond, !dbg !154

while.cond:                                       ; preds = %merge37, %merge8
  %pos9 = load i64, ptr %pos, align 8, !dbg !154
  %lt = icmp slt i64 %pos9, 4095, !dbg !154
  %lt.i64 = zext i1 %lt to i64, !dbg !154
  %cond10 = trunc i64 %lt.i64 to i1, !dbg !154
  br i1 %cond10, label %while.body, label %while.end, !dbg !154

while.body:                                       ; preds = %while.cond
  %fd11 = load i64, ptr %fd, align 8, !dbg !155
  %a.i32 = trunc i64 %fd11 to i32, !dbg !155
  %a.ptr = inttoptr i64 %r.i642 to ptr, !dbg !155
  %call12 = call i64 @__libc_read(i32 %a.i32, ptr %a.ptr, i64 1), !dbg !155
  %n = alloca i64, align 8, !dbg !155
  store i64 %call12, ptr %n, align 8, !dbg !155
    #dbg_declare(ptr %n, !144, !DIExpression(), !156)
  %le = icmp sle i64 %call12, 0, !dbg !155
  %le.i64 = zext i1 %le to i64, !dbg !155
  %cond13 = trunc i64 %le.i64 to i1, !dbg !155
  br i1 %cond13, label %then14, label %else15, !dbg !155

while.end:                                        ; preds = %while.cond
  %a.ptr47 = inttoptr i64 %r.i64 to ptr, !dbg !157
  %call48 = call ptr @__vela_raw_cstr(ptr %a.ptr47), !dbg !157
  %r.i6449 = ptrtoint ptr %call48 to i64, !dbg !157
  %ret.ptr50 = inttoptr i64 %r.i6449 to ptr, !dbg !157
  ret ptr %ret.ptr50, !dbg !157

then14:                                           ; preds = %while.body
  %pos17 = load i64, ptr %pos, align 8, !dbg !155
  %eq18 = icmp eq i64 %pos17, 0, !dbg !155
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !155
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !155
  br i1 %cond20, label %then21, label %else22, !dbg !155

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !158

merge16:                                          ; preds = %else15
  %a.ptr27 = inttoptr i64 %r.i642 to ptr, !dbg !159
  %call28 = call ptr @__vela_raw_cstr(ptr %a.ptr27), !dbg !159
  %r.i6429 = ptrtoint ptr %call28 to i64, !dbg !159
  %tmp_str = alloca i64, align 8, !dbg !159
  store i64 %r.i6429, ptr %tmp_str, align 8, !dbg !159
    #dbg_declare(ptr %tmp_str, !145, !DIExpression(), !160)
  %a.ptr30 = inttoptr i64 %r.i6429 to ptr, !dbg !159
  %call31 = call i64 @byte_at(ptr %a.ptr30, i64 0), !dbg !159
  %eq32 = icmp eq i64 %call31, 10, !dbg !159
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !159
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !159
  br i1 %cond34, label %then35, label %else36, !dbg !159

then21:                                           ; preds = %then14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), !dbg !161

else22:                                           ; preds = %then14
  br label %merge23, !dbg !161

merge23:                                          ; preds = %else22
  %a.ptr24 = inttoptr i64 %r.i64 to ptr, !dbg !158
  %call25 = call ptr @__vela_raw_cstr(ptr %a.ptr24), !dbg !158
  %r.i6426 = ptrtoint ptr %call25 to i64, !dbg !158
  %ret.ptr = inttoptr i64 %r.i6426 to ptr, !dbg !158
  ret ptr %ret.ptr, !dbg !158

then35:                                           ; preds = %merge16
  %a.ptr38 = inttoptr i64 %r.i64 to ptr, !dbg !162
  %call39 = call ptr @__vela_raw_cstr(ptr %a.ptr38), !dbg !162
  %r.i6440 = ptrtoint ptr %call39 to i64, !dbg !162
  %ret.ptr41 = inttoptr i64 %r.i6440 to ptr, !dbg !162
  ret ptr %ret.ptr41, !dbg !162

else36:                                           ; preds = %merge16
  br label %merge37, !dbg !162

merge37:                                          ; preds = %else36
  %pos42 = load i64, ptr %pos, align 8, !dbg !162
  %add = add i64 %r.i64, %pos42, !dbg !162
  %a.ptr43 = inttoptr i64 %add to ptr, !dbg !162
  %a.ptr44 = inttoptr i64 %r.i642 to ptr, !dbg !162
  call void @__vela_memcpy(ptr %a.ptr43, ptr %a.ptr44, i64 1), !dbg !162
  %pos45 = load i64, ptr %pos, align 8, !dbg !163
  %add46 = add i64 %pos45, 1, !dbg !163
  store i64 %add46, ptr %pos, align 8, !dbg !163
  br label %while.cond, !dbg !163
}

define i64 @io_write_stdout(ptr %0) !dbg !164 {
entry:
  %s = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %s, align 8, !dbg !157
  %s1 = load ptr, ptr %s, align 8, !dbg !167
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !167
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !167
  %call = call i64 @__libc_strlen(ptr %a.ptr), !dbg !167
  %len = alloca i64, align 8, !dbg !167
  store i64 %call, ptr %len, align 8, !dbg !167
    #dbg_declare(ptr %len, !166, !DIExpression(), !168)
  %s2 = load ptr, ptr %s, align 8, !dbg !169
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !169
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !169
  %call5 = call i64 @io_write_all(i32 1, ptr %a.ptr4, i64 %call), !dbg !169
  ret i64 %call5, !dbg !169
}

define i64 @io_write_stderr(ptr %0) !dbg !170 {
entry:
  %s = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %s, align 8, !dbg !169
  %s1 = load ptr, ptr %s, align 8, !dbg !173
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !173
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !173
  %call = call i64 @__libc_strlen(ptr %a.ptr), !dbg !173
  %len = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %len, align 8, !dbg !173
    #dbg_declare(ptr %len, !172, !DIExpression(), !174)
  %s2 = load ptr, ptr %s, align 8, !dbg !175
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !175
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !175
  %call5 = call i64 @io_write_all(i32 2, ptr %a.ptr4, i64 %call), !dbg !175
  ret i64 %call5, !dbg !175
}

define ptr @io_read_stdin_line() !dbg !176 {
entry:
  %call = call ptr @io_read_line(i32 0), !dbg !177
  %r.i64 = ptrtoint ptr %call to i64, !dbg !177
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !177
  ret ptr %ret.ptr, !dbg !177
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/io.vl", directory: ".")
!2 = distinct !DISubprogram(name: "io_default_config", linkageName: "io_default_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 51, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "io_create_config", linkageName: "io_create_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10}
!8 = !DILocalVariable(name: "size", scope: !6, file: !1, line: 59, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "t", scope: !6, file: !1, line: 63, type: !9)
!11 = !DILocation(line: 59, column: 5, scope: !6)
!12 = !DILocation(line: 59, scope: !6)
!13 = !DILocation(line: 61, column: 14, scope: !6)
!14 = !DILocation(line: 63, column: 5, scope: !6)
!15 = !DILocation(line: 63, scope: !6)
!16 = !DILocation(line: 65, column: 11, scope: !6)
!17 = !DILocation(line: 67, column: 5, scope: !6)
!18 = distinct !DISubprogram(name: "io_validate_config", linkageName: "io_validate_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 76, column: 9, scope: !18)
!20 = !DILocation(line: 79, column: 9, scope: !18)
!21 = !DILocation(line: 81, column: 5, scope: !18)
!22 = distinct !DISubprogram(name: "io_config_describe", linkageName: "io_config_describe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24}
!24 = !DILocalVariable(name: "flush_str", scope: !22, file: !1, line: 85, type: !9)
!25 = !DILocation(line: 85, column: 5, scope: !22)
!26 = !DILocation(line: 85, scope: !22)
!27 = !DILocation(line: 87, column: 19, scope: !22)
!28 = !DILocation(line: 89, column: 5, scope: !22)
!29 = distinct !DISubprogram(name: "io_buffer_create", linkageName: "io_buffer_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "cap", scope: !29, file: !1, line: 97, type: !9)
!32 = !DILocation(line: 97, column: 5, scope: !29)
!33 = !DILocation(line: 97, scope: !29)
!34 = !DILocation(line: 99, column: 13, scope: !29)
!35 = !DILocation(line: 101, column: 5, scope: !29)
!36 = distinct !DISubprogram(name: "io_buffer_write_byte", linkageName: "io_buffer_write_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 110, column: 9, scope: !36)
!38 = !DILocation(line: 113, column: 5, scope: !36)
!39 = distinct !DISubprogram(name: "io_buffer_read_byte", linkageName: "io_buffer_read_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "val", scope: !39, file: !1, line: 120, type: !9)
!42 = !DILocation(line: 118, column: 9, scope: !39)
!43 = !DILocation(line: 120, column: 5, scope: !39)
!44 = !DILocation(line: 120, scope: !39)
!45 = !DILocation(line: 121, column: 18, scope: !39)
!46 = !DILocation(line: 122, column: 5, scope: !39)
!47 = distinct !DISubprogram(name: "io_buffer_remaining", linkageName: "io_buffer_remaining", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49}
!49 = !DILocalVariable(name: "total", scope: !47, file: !1, line: 126, type: !9)
!50 = !DILocation(line: 126, column: 5, scope: !47)
!51 = !DILocation(line: 126, scope: !47)
!52 = !DILocation(line: 128, column: 9, scope: !47)
!53 = !DILocation(line: 130, column: 5, scope: !47)
!54 = distinct !DISubprogram(name: "io_buffer_count", linkageName: "io_buffer_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 134, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "io_buffer_is_empty", linkageName: "io_buffer_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 139, column: 9, scope: !56)
!58 = !DILocation(line: 141, column: 5, scope: !56)
!59 = distinct !DISubprogram(name: "io_buffer_is_full", linkageName: "io_buffer_is_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 146, column: 9, scope: !59)
!61 = !DILocation(line: 148, column: 5, scope: !59)
!62 = distinct !DISubprogram(name: "io_buffer_reset", linkageName: "io_buffer_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 152, column: 14, scope: !62)
!64 = !DILocation(line: 153, column: 18, scope: !62)
!65 = distinct !DISubprogram(name: "io_line_reader_create", linkageName: "io_line_reader_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 161, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "io_line_reader_feed", linkageName: "io_line_reader_feed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !68)
!68 = !{!69}
!69 = !DILocalVariable(name: "i", scope: !67, file: !1, line: 171, type: !9)
!70 = !DILocation(line: 171, column: 5, scope: !67)
!71 = !DILocation(line: 171, scope: !67)
!72 = !DILocation(line: 172, column: 5, scope: !67)
!73 = !DILocation(line: 178, column: 16, scope: !67)
!74 = !DILocation(line: 174, column: 31, scope: !67)
!75 = !DILocation(line: 176, column: 11, scope: !67)
!76 = distinct !DISubprogram(name: "io_line_reader_count", linkageName: "io_line_reader_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 182, column: 5, scope: !76)
!78 = distinct !DISubprogram(name: "io_line_reader_set_eof", linkageName: "io_line_reader_set_eof", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!79 = !DILocation(line: 186, column: 16, scope: !78)
!80 = distinct !DISubprogram(name: "io_write_stats_create", linkageName: "io_write_stats_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 194, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "io_record_write", linkageName: "io_record_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 202, column: 25, scope: !82)
!84 = distinct !DISubprogram(name: "io_record_flush", linkageName: "io_record_flush", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 206, column: 23, scope: !84)
!86 = distinct !DISubprogram(name: "io_record_error", linkageName: "io_record_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 210, column: 23, scope: !86)
!88 = distinct !DISubprogram(name: "io_error_name", linkageName: "io_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 219, column: 9, scope: !88)
!90 = !DILocation(line: 222, column: 9, scope: !88)
!91 = !DILocation(line: 225, column: 9, scope: !88)
!92 = !DILocation(line: 228, column: 9, scope: !88)
!93 = !DILocation(line: 231, column: 9, scope: !88)
!94 = !DILocation(line: 234, column: 9, scope: !88)
!95 = !DILocation(line: 236, column: 5, scope: !88)
!96 = distinct !DISubprogram(name: "io_result_ok", linkageName: "io_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 240, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "io_result_err", linkageName: "io_result_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 251, column: 5, scope: !98)
!100 = distinct !DISubprogram(name: "io_format_stats_text", linkageName: "io_format_stats_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 266, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "io_format_stats_json", linkageName: "io_format_stats_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106}
!104 = !DILocalVariable(name: "q", scope: !102, file: !1, line: 270, type: !9)
!105 = !DILocalVariable(name: "lb", scope: !102, file: !1, line: 273, type: !9)
!106 = !DILocalVariable(name: "rb", scope: !102, file: !1, line: 274, type: !9)
!107 = !DILocation(line: 270, column: 5, scope: !102)
!108 = !DILocation(line: 270, scope: !102)
!109 = !DILocation(line: 273, column: 5, scope: !102)
!110 = !DILocation(line: 273, scope: !102)
!111 = !DILocation(line: 274, column: 5, scope: !102)
!112 = !DILocation(line: 274, scope: !102)
!113 = !DILocation(line: 275, column: 5, scope: !102)
!114 = distinct !DISubprogram(name: "io_read_exact", linkageName: "io_read_exact", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117}
!116 = !DILocalVariable(name: "total", scope: !114, file: !1, line: 471, type: !9)
!117 = !DILocalVariable(name: "n", scope: !114, file: !1, line: 473, type: !9)
!118 = !DILocation(line: 471, column: 5, scope: !114)
!119 = !DILocation(line: 471, scope: !114)
!120 = !DILocation(line: 472, column: 5, scope: !114)
!121 = !DILocation(line: 473, column: 9, scope: !114)
!122 = !DILocation(line: 473, scope: !114)
!123 = !DILocation(line: 482, column: 5, scope: !114)
!124 = !DILocation(line: 478, column: 13, scope: !114)
!125 = !DILocation(line: 480, column: 15, scope: !114)
!126 = !DILocation(line: 476, column: 17, scope: !114)
!127 = distinct !DISubprogram(name: "io_write_all", linkageName: "io_write_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130}
!129 = !DILocalVariable(name: "total", scope: !127, file: !1, line: 488, type: !9)
!130 = !DILocalVariable(name: "n", scope: !127, file: !1, line: 490, type: !9)
!131 = !DILocation(line: 488, column: 5, scope: !127)
!132 = !DILocation(line: 488, scope: !127)
!133 = !DILocation(line: 489, column: 5, scope: !127)
!134 = !DILocation(line: 490, column: 9, scope: !127)
!135 = !DILocation(line: 490, scope: !127)
!136 = !DILocation(line: 496, column: 5, scope: !127)
!137 = !DILocation(line: 492, column: 13, scope: !127)
!138 = !DILocation(line: 494, column: 15, scope: !127)
!139 = distinct !DISubprogram(name: "io_read_line", linkageName: "io_read_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142, !143, !144, !145}
!141 = !DILocalVariable(name: "buf", scope: !139, file: !1, line: 507, type: !9)
!142 = !DILocalVariable(name: "tmp", scope: !139, file: !1, line: 515, type: !9)
!143 = !DILocalVariable(name: "pos", scope: !139, file: !1, line: 519, type: !9)
!144 = !DILocalVariable(name: "n", scope: !139, file: !1, line: 521, type: !9)
!145 = !DILocalVariable(name: "tmp_str", scope: !139, file: !1, line: 530, type: !9)
!146 = !DILocation(line: 507, column: 5, scope: !139)
!147 = !DILocation(line: 507, scope: !139)
!148 = !DILocation(line: 509, column: 9, scope: !139)
!149 = !DILocation(line: 515, column: 5, scope: !139)
!150 = !DILocation(line: 515, scope: !139)
!151 = !DILocation(line: 517, column: 9, scope: !139)
!152 = !DILocation(line: 519, column: 5, scope: !139)
!153 = !DILocation(line: 519, scope: !139)
!154 = !DILocation(line: 520, column: 5, scope: !139)
!155 = !DILocation(line: 521, column: 9, scope: !139)
!156 = !DILocation(line: 521, scope: !139)
!157 = !DILocation(line: 539, column: 5, scope: !139)
!158 = !DILocation(line: 527, column: 13, scope: !139)
!159 = !DILocation(line: 530, column: 9, scope: !139)
!160 = !DILocation(line: 530, scope: !139)
!161 = !DILocation(line: 524, column: 17, scope: !139)
!162 = !DILocation(line: 533, column: 13, scope: !139)
!163 = !DILocation(line: 537, column: 13, scope: !139)
!164 = distinct !DISubprogram(name: "io_write_stdout", linkageName: "io_write_stdout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166}
!166 = !DILocalVariable(name: "len", scope: !164, file: !1, line: 544, type: !9)
!167 = !DILocation(line: 544, column: 5, scope: !164)
!168 = !DILocation(line: 544, scope: !164)
!169 = !DILocation(line: 545, column: 5, scope: !164)
!170 = distinct !DISubprogram(name: "io_write_stderr", linkageName: "io_write_stderr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172}
!172 = !DILocalVariable(name: "len", scope: !170, file: !1, line: 550, type: !9)
!173 = !DILocation(line: 550, column: 5, scope: !170)
!174 = !DILocation(line: 550, scope: !170)
!175 = !DILocation(line: 551, column: 5, scope: !170)
!176 = distinct !DISubprogram(name: "io_read_stdin_line", linkageName: "io_read_stdin_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!177 = !DILocation(line: 556, column: 5, scope: !176)
