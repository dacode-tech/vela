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

declare i64 @println(i64)

define i64 @IoConfig.__field_get_buffer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %buffer_size = load i64, ptr %f.ptr, align 8
  ret i64 %buffer_size
}

define i64 @IoConfig.__field_set_buffer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoConfig.__field_get_flush_on_newline(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %flush_on_newline = load i64, ptr %f.ptr, align 8
  ret i64 %flush_on_newline
}

define i64 @IoConfig.__field_set_flush_on_newline(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoConfig.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %timeout_ms = load i64, ptr %f.ptr, align 8
  ret i64 %timeout_ms
}

define i64 @IoConfig.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteBuffer.__field_get_data(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %data = load i64, ptr %f.ptr, align 8
  ret i64 %data
}

define i64 @ByteBuffer.__field_set_data(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteBuffer.__field_get_position(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %position = load i64, ptr %f.ptr, align 8
  ret i64 %position
}

define i64 @ByteBuffer.__field_set_position(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ByteBuffer.__field_get_capacity(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %capacity = load i64, ptr %f.ptr, align 8
  ret i64 %capacity
}

define i64 @ByteBuffer.__field_set_capacity(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LineReader.__field_get_buffer(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %buffer = load i64, ptr %f.ptr, align 8
  ret i64 %buffer
}

define i64 @LineReader.__field_set_buffer(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LineReader.__field_get_line_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %line_count = load i64, ptr %f.ptr, align 8
  ret i64 %line_count
}

define i64 @LineReader.__field_set_line_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LineReader.__field_get_eof(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %eof = load i64, ptr %f.ptr, align 8
  ret i64 %eof
}

define i64 @LineReader.__field_set_eof(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WriteStats.__field_get_bytes_written(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %bytes_written = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_written
}

define i64 @WriteStats.__field_set_bytes_written(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WriteStats.__field_get_flush_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %flush_count = load i64, ptr %f.ptr, align 8
  ret i64 %flush_count
}

define i64 @WriteStats.__field_set_flush_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WriteStats.__field_get_error_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error_count = load i64, ptr %f.ptr, align 8
  ret i64 %error_count
}

define i64 @WriteStats.__field_set_error_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoError.__field_get_code(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %code = load i64, ptr %f.ptr, align 8
  ret i64 %code
}

define i64 @IoError.__field_set_code(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoError.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @IoError.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoResult.__field_get_success(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %success = load i64, ptr %f.ptr, align 8
  ret i64 %success
}

define i64 @IoResult.__field_set_success(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoResult.__field_get_bytes_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %bytes_count = load i64, ptr %f.ptr, align 8
  ret i64 %bytes_count
}

define i64 @IoResult.__field_set_bytes_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IoResult.__field_get_error(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %error = load i64, ptr %f.ptr, align 8
  ret i64 %error
}

define i64 @IoResult.__field_set_error(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @io_default_config() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 4096, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 1, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 30000, ptr %field2, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @io_create_config(i64 %0, i64 %1) !dbg !6 {
entry:
  %buf_size = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %buf_size, align 8, !dbg !5
  %timeout = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %timeout, align 8, !dbg !5
  %size = alloca i64, align 8, !dbg !11
  %buf_size1 = load i64, ptr %buf_size, align 8, !dbg !11, !tbaa !12
  store i64 %buf_size1, ptr %size, align 8, !dbg !11, !tbaa !12
    #dbg_declare(ptr %size, !8, !DIExpression(), !16)
  %size2 = load i64, ptr %size, align 8, !dbg !11, !tbaa !12
  %lt = icmp slt i64 %size2, 64, !dbg !11
  %lt.i64 = zext i1 %lt to i64, !dbg !11
  %cond = trunc i64 %lt.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  store i64 64, ptr %size, align 8, !dbg !17, !tbaa !12
  br label %merge, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ], !dbg !17
  %t = alloca i64, align 8, !dbg !18
  %timeout3 = load i64, ptr %timeout, align 8, !dbg !18, !tbaa !12
  store i64 %timeout3, ptr %t, align 8, !dbg !18, !tbaa !12
    #dbg_declare(ptr %t, !10, !DIExpression(), !19)
  %t4 = load i64, ptr %t, align 8, !dbg !18, !tbaa !12
  %lt5 = icmp slt i64 %t4, 0, !dbg !18
  %lt.i646 = zext i1 %lt5 to i64, !dbg !18
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !18
  br i1 %cond7, label %then8, label %else9, !dbg !18

then8:                                            ; preds = %merge
  store i64 0, ptr %t, align 8, !dbg !20, !tbaa !12
  br label %merge10, !dbg !20

else9:                                            ; preds = %merge
  br label %merge10, !dbg !20

merge10:                                          ; preds = %else9, %then8
  %ifval11 = phi i64 [ 0, %then8 ], [ 0, %else9 ], !dbg !20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %size12 = load i64, ptr %size, align 8, !dbg !21, !tbaa !12
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 %size12, ptr %field, align 8, !dbg !21
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 0, ptr %field13, align 8, !dbg !21
  %t14 = load i64, ptr %t, align 8, !dbg !21, !tbaa !12
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 %t14, ptr %field15, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  ret i64 %struct.i64, !dbg !21
}

define i64 @io_validate_config(i64 %0) !dbg !22 {
entry:
  %config = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %config, align 8, !dbg !21
  %config1 = load i64, ptr %config, align 8, !dbg !21, !tbaa !12
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !21
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !21
  %buffer_size = load i64, ptr %field, align 8, !dbg !21
  %lt = icmp slt i64 %buffer_size, 1, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 0, !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !23, !tbaa !12
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !23
  %timeout_ms = load i64, ptr %field4, align 8, !dbg !23
  %lt5 = icmp slt i64 %timeout_ms, 0, !dbg !23
  %lt.i646 = zext i1 %lt5 to i64, !dbg !23
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !23
  br i1 %cond7, label %then8, label %else9, !dbg !23

then8:                                            ; preds = %merge
  ret i64 0, !dbg !24

else9:                                            ; preds = %merge
  br label %merge10, !dbg !24

merge10:                                          ; preds = %else9
  ret i64 1, !dbg !25
}

define i64 @io_config_describe(i64 %0) !dbg !26 {
entry:
  %config = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %config, align 8, !dbg !25
  %flush_str = alloca i64, align 8, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %flush_str, align 8, !dbg !29, !tbaa !12
    #dbg_declare(ptr %flush_str, !28, !DIExpression(), !30)
  %config1 = load i64, ptr %config, align 8, !dbg !29, !tbaa !12
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  %flush_on_newline = load i64, ptr %field, align 8, !dbg !29
  %cond = trunc i64 %flush_on_newline to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %flush_str, align 8, !dbg !31, !tbaa !12
  br label %merge, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !31
  %config2 = load i64, ptr %config, align 8, !dbg !32, !tbaa !12
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !32
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !32
  %buffer_size = load i64, ptr %field4, align 8, !dbg !32
  %istr = call i64 @__vela_i64_to_string(i64 %buffer_size), !dbg !32
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %istr), !dbg !32
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !32
  %flush_str6 = load i64, ptr %flush_str, align 8, !dbg !32, !tbaa !12
  %concat7 = call i64 @__vela_string_concat(i64 %concat5, i64 %flush_str6), !dbg !32
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !32
  %config9 = load i64, ptr %config, align 8, !dbg !32, !tbaa !12
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !32
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !32
  %timeout_ms = load i64, ptr %field11, align 8, !dbg !32
  %istr12 = call i64 @__vela_i64_to_string(i64 %timeout_ms), !dbg !32
  %concat13 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr12), !dbg !32
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !32
  ret i64 %concat14, !dbg !32
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @io_buffer_create(i64 %0) !dbg !33 {
entry:
  %capacity = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %capacity, align 8, !dbg !32
  %cap = alloca i64, align 8, !dbg !36
  %capacity1 = load i64, ptr %capacity, align 8, !dbg !36, !tbaa !12
  store i64 %capacity1, ptr %cap, align 8, !dbg !36, !tbaa !12
    #dbg_declare(ptr %cap, !35, !DIExpression(), !37)
  %cap2 = load i64, ptr %cap, align 8, !dbg !36, !tbaa !12
  %lt = icmp slt i64 %cap2, 1, !dbg !36
  %lt.i64 = zext i1 %lt to i64, !dbg !36
  %cond = trunc i64 %lt.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  store i64 1, ptr %cap, align 8, !dbg !38, !tbaa !12
  br label %merge, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !38
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %call = call i64 @List.new(), !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 %call, ptr %field, align 8, !dbg !39
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 0, ptr %field3, align 8, !dbg !39
  %cap4 = load i64, ptr %cap, align 8, !dbg !39, !tbaa !12
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 %cap4, ptr %field5, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  ret i64 %struct.i64, !dbg !39
}

declare i64 @List.new()

define i64 @io_buffer_write_byte(i64 %0, i64 %1) !dbg !40 {
entry:
  %buf = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %buf, align 8, !dbg !39
  %b = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %b, align 8, !dbg !39
  %buf1 = load i64, ptr %buf, align 8, !dbg !39, !tbaa !12
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %data = load i64, ptr %field, align 8, !dbg !39
  %call = call i64 @List.len(i64 %data), !dbg !39
  %buf2 = load i64, ptr %buf, align 8, !dbg !39, !tbaa !12
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !39
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !39
  %capacity = load i64, ptr %field4, align 8, !dbg !39
  %ge = icmp sge i64 %call, %capacity, !dbg !39
  %ge.i64 = zext i1 %ge to i64, !dbg !39
  %cond = trunc i64 %ge.i64 to i1, !dbg !39
  br i1 %cond, label %then, label %else, !dbg !39

then:                                             ; preds = %entry
  ret i64 0, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %buf5 = load i64, ptr %buf, align 8, !dbg !41, !tbaa !12
  %s.ptr6 = inttoptr i64 %buf5 to ptr, !dbg !41
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !41
  %data8 = load i64, ptr %field7, align 8, !dbg !41
  %b9 = load i64, ptr %b, align 8, !dbg !41, !tbaa !12
  %call10 = call i64 @List.push(i64 %data8, i64 %b9), !dbg !41
  ret i64 1, !dbg !42
}

declare i64 @List.len(i64)

declare i64 @List.push(i64, i64)

define i64 @io_buffer_read_byte(i64 %0) !dbg !43 {
entry:
  %buf = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %buf, align 8, !dbg !42
  %buf1 = load i64, ptr %buf, align 8, !dbg !42, !tbaa !12
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !42
  %position = load i64, ptr %field, align 8, !dbg !42
  %buf2 = load i64, ptr %buf, align 8, !dbg !42, !tbaa !12
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !42
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !42
  %data = load i64, ptr %field4, align 8, !dbg !42
  %call = call i64 @List.len(i64 %data), !dbg !42
  %ge = icmp sge i64 %position, %call, !dbg !42
  %ge.i64 = zext i1 %ge to i64, !dbg !42
  %cond = trunc i64 %ge.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  ret i64 -1, !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %buf5 = load i64, ptr %buf, align 8, !dbg !47, !tbaa !12
  %s.ptr6 = inttoptr i64 %buf5 to ptr, !dbg !47
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !47
  %data8 = load i64, ptr %field7, align 8, !dbg !47
  %buf9 = load i64, ptr %buf, align 8, !dbg !47, !tbaa !12
  %s.ptr10 = inttoptr i64 %buf9 to ptr, !dbg !47
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !47
  %position12 = load i64, ptr %field11, align 8, !dbg !47
  %tget = call i64 @__typed_list_get_8(i64 %data8, i64 %position12), !dbg !47
  %val = alloca i64, align 8, !dbg !47
  store i64 %tget, ptr %val, align 8, !dbg !47
    #dbg_declare(ptr %val, !45, !DIExpression(), !48)
  %buf13 = load i64, ptr %buf, align 8, !dbg !49, !tbaa !12
  %s.ptr14 = inttoptr i64 %buf13 to ptr, !dbg !49
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !49
  %position16 = load i64, ptr %field15, align 8, !dbg !49
  %add = add i64 %position16, 1, !dbg !49
  %buf17 = load i64, ptr %buf, align 8, !dbg !49, !tbaa !12
  %s.ptr18 = inttoptr i64 %buf17 to ptr, !dbg !49
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 1, !dbg !49
  store i64 %add, ptr %field19, align 8, !dbg !49
  ret i64 %tget, !dbg !50
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @io_buffer_remaining(i64 %0) !dbg !51 {
entry:
  %buf = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %buf, align 8, !dbg !50
  %buf1 = load i64, ptr %buf, align 8, !dbg !54, !tbaa !12
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !54
  %data = load i64, ptr %field, align 8, !dbg !54
  %call = call i64 @List.len(i64 %data), !dbg !54
  %total = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %total, align 8, !dbg !54
    #dbg_declare(ptr %total, !53, !DIExpression(), !55)
  %buf2 = load i64, ptr %buf, align 8, !dbg !54, !tbaa !12
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !54
  %position = load i64, ptr %field4, align 8, !dbg !54
  %ge = icmp sge i64 %position, %call, !dbg !54
  %ge.i64 = zext i1 %ge to i64, !dbg !54
  %cond = trunc i64 %ge.i64 to i1, !dbg !54
  br i1 %cond, label %then, label %else, !dbg !54

then:                                             ; preds = %entry
  ret i64 0, !dbg !56

else:                                             ; preds = %entry
  br label %merge, !dbg !56

merge:                                            ; preds = %else
  %buf5 = load i64, ptr %buf, align 8, !dbg !57, !tbaa !12
  %s.ptr6 = inttoptr i64 %buf5 to ptr, !dbg !57
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !57
  %position8 = load i64, ptr %field7, align 8, !dbg !57
  %sub = sub i64 %call, %position8, !dbg !57
  ret i64 %sub, !dbg !57
}

define i64 @io_buffer_count(i64 %0) !dbg !58 {
entry:
  %buf = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %buf, align 8, !dbg !57
  %buf1 = load i64, ptr %buf, align 8, !dbg !59, !tbaa !12
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !59
  %data = load i64, ptr %field, align 8, !dbg !59
  %call = call i64 @List.len(i64 %data), !dbg !59
  ret i64 %call, !dbg !59
}

define i64 @io_buffer_is_empty(i64 %0) !dbg !60 {
entry:
  %buf = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %buf, align 8, !dbg !59
  %buf1 = load i64, ptr %buf, align 8, !dbg !59, !tbaa !12
  %call = call i64 @io_buffer_remaining(i64 %buf1), !dbg !59
  %eq = icmp eq i64 %call, 0, !dbg !59
  %eq.i64 = zext i1 %eq to i64, !dbg !59
  %cond = trunc i64 %eq.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret i64 1, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  ret i64 0, !dbg !62
}

define i64 @io_buffer_is_full(i64 %0) !dbg !63 {
entry:
  %buf = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %buf, align 8, !dbg !62
  %buf1 = load i64, ptr %buf, align 8, !dbg !62, !tbaa !12
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %data = load i64, ptr %field, align 8, !dbg !62
  %call = call i64 @List.len(i64 %data), !dbg !62
  %buf2 = load i64, ptr %buf, align 8, !dbg !62, !tbaa !12
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !62
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !62
  %capacity = load i64, ptr %field4, align 8, !dbg !62
  %ge = icmp sge i64 %call, %capacity, !dbg !62
  %ge.i64 = zext i1 %ge to i64, !dbg !62
  %cond = trunc i64 %ge.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret i64 1, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  ret i64 0, !dbg !65
}

define i64 @io_buffer_reset(i64 %0) !dbg !66 {
entry:
  %buf = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %buf, align 8, !dbg !65
  %call = call i64 @List.new(), !dbg !67
  %buf1 = load i64, ptr %buf, align 8, !dbg !67, !tbaa !12
  %s.ptr = inttoptr i64 %buf1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  store i64 %call, ptr %field, align 8, !dbg !67
  %buf2 = load i64, ptr %buf, align 8, !dbg !68, !tbaa !12
  %s.ptr3 = inttoptr i64 %buf2 to ptr, !dbg !68
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !68
  store i64 0, ptr %field4, align 8, !dbg !68
  ret i64 0, !dbg !68
}

define i64 @io_line_reader_create(i64 %0) !dbg !69 {
entry:
  %buf_size = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %buf_size, align 8, !dbg !68
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !70
  %buf_size1 = load i64, ptr %buf_size, align 8, !dbg !70, !tbaa !12
  %call = call i64 @io_buffer_create(i64 %buf_size1), !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !70
  store i64 %call, ptr %field, align 8, !dbg !70
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !70
  store i64 0, ptr %field2, align 8, !dbg !70
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !70
  store i64 0, ptr %field3, align 8, !dbg !70
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !70
  ret i64 %struct.i64, !dbg !70
}

define i64 @io_line_reader_feed(i64 %0, i64 %1) !dbg !71 {
entry:
  %reader = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %reader, align 8, !dbg !70
  %data = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %data, align 8, !dbg !70
  %i = alloca i64, align 8, !dbg !74
  store i64 0, ptr %i, align 8, !dbg !74, !tbaa !12
    #dbg_declare(ptr %i, !73, !DIExpression(), !75)
  br label %while.cond, !dbg !76

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !76, !tbaa !12
  %data2 = load i64, ptr %data, align 8, !dbg !76, !tbaa !12
  %call = call i64 @len(i64 %data2), !dbg !76
  %lt = icmp slt i64 %i1, %call, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond, label %while.body, label %while.end, !dbg !76

while.body:                                       ; preds = %while.cond
  %data3 = load i64, ptr %data, align 8, !dbg !76, !tbaa !12
  %i4 = load i64, ptr %i, align 8, !dbg !76, !tbaa !12
  %chr = call i64 @byte_at(i64 %data3, i64 %i4), !dbg !76
  %eq = icmp eq i64 %chr, 10, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %cond5, label %then, label %else, !dbg !76

while.end:                                        ; preds = %while.cond
  %reader12 = load i64, ptr %reader, align 8, !dbg !77, !tbaa !12
  %s.ptr13 = inttoptr i64 %reader12 to ptr, !dbg !77
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !77
  store i64 0, ptr %field14, align 8, !dbg !77
  ret i64 0, !dbg !77

then:                                             ; preds = %while.body
  %reader6 = load i64, ptr %reader, align 8, !dbg !78, !tbaa !12
  %s.ptr = inttoptr i64 %reader6 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !78
  %line_count = load i64, ptr %field, align 8, !dbg !78
  %add = add i64 %line_count, 1, !dbg !78
  %reader7 = load i64, ptr %reader, align 8, !dbg !78, !tbaa !12
  %s.ptr8 = inttoptr i64 %reader7 to ptr, !dbg !78
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !78
  store i64 %add, ptr %field9, align 8, !dbg !78
  br label %merge, !dbg !78

else:                                             ; preds = %while.body
  br label %merge, !dbg !78

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !78
  %i10 = load i64, ptr %i, align 8, !dbg !79, !tbaa !12
  %add11 = add i64 %i10, 1, !dbg !79
  store i64 %add11, ptr %i, align 8, !dbg !79, !tbaa !12
  br label %while.cond, !dbg !79
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @io_line_reader_count(i64 %0) !dbg !80 {
entry:
  %reader = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %reader, align 8, !dbg !77
  %reader1 = load i64, ptr %reader, align 8, !dbg !81, !tbaa !12
  %s.ptr = inttoptr i64 %reader1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !81
  %line_count = load i64, ptr %field, align 8, !dbg !81
  ret i64 %line_count, !dbg !81
}

define i64 @io_line_reader_set_eof(i64 %0) !dbg !82 {
entry:
  %reader = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %reader, align 8, !dbg !81
  %reader1 = load i64, ptr %reader, align 8, !dbg !83, !tbaa !12
  %s.ptr = inttoptr i64 %reader1 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !83
  store i64 1, ptr %field, align 8, !dbg !83
  ret i64 1, !dbg !83
}

define i64 @io_write_stats_create() !dbg !84 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 0, ptr %field, align 8, !dbg !85
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 0, ptr %field1, align 8, !dbg !85
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 0, ptr %field2, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  ret i64 %struct.i64, !dbg !85
}

define i64 @io_record_write(i64 %0, i64 %1) !dbg !86 {
entry:
  %stats = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %stats, align 8, !dbg !85
  %bytes = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %bytes, align 8, !dbg !85
  %stats1 = load i64, ptr %stats, align 8, !dbg !87, !tbaa !12
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !87
  %bytes_written = load i64, ptr %field, align 8, !dbg !87
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !87, !tbaa !12
  %add = add i64 %bytes_written, %bytes2, !dbg !87
  %stats3 = load i64, ptr %stats, align 8, !dbg !87, !tbaa !12
  %s.ptr4 = inttoptr i64 %stats3 to ptr, !dbg !87
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !87
  store i64 %add, ptr %field5, align 8, !dbg !87
  ret i64 %add, !dbg !87
}

define i64 @io_record_flush(i64 %0) !dbg !88 {
entry:
  %stats = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %stats, align 8, !dbg !87
  %stats1 = load i64, ptr %stats, align 8, !dbg !89, !tbaa !12
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !89
  %flush_count = load i64, ptr %field, align 8, !dbg !89
  %add = add i64 %flush_count, 1, !dbg !89
  %stats2 = load i64, ptr %stats, align 8, !dbg !89, !tbaa !12
  %s.ptr3 = inttoptr i64 %stats2 to ptr, !dbg !89
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !89
  store i64 %add, ptr %field4, align 8, !dbg !89
  ret i64 %add, !dbg !89
}

define i64 @io_record_error(i64 %0) !dbg !90 {
entry:
  %stats = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %stats, align 8, !dbg !89
  %stats1 = load i64, ptr %stats, align 8, !dbg !91, !tbaa !12
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !91
  %error_count = load i64, ptr %field, align 8, !dbg !91
  %add = add i64 %error_count, 1, !dbg !91
  %stats2 = load i64, ptr %stats, align 8, !dbg !91, !tbaa !12
  %s.ptr3 = inttoptr i64 %stats2 to ptr, !dbg !91
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !91
  store i64 %add, ptr %field4, align 8, !dbg !91
  ret i64 %add, !dbg !91
}

define i64 @io_error_name(i64 %0) !dbg !92 {
entry:
  %code = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %code, align 8, !dbg !91
  %code1 = load i64, ptr %code, align 8, !dbg !91, !tbaa !12
  %eq = icmp eq i64 %code1, 0, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %cond = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %cond, label %then, label %else, !dbg !91

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else
  %code2 = load i64, ptr %code, align 8, !dbg !93, !tbaa !12
  %eq3 = icmp eq i64 %code2, 1, !dbg !93
  %eq.i644 = zext i1 %eq3 to i64, !dbg !93
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !93
  br i1 %cond5, label %then6, label %else7, !dbg !93

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !94

else7:                                            ; preds = %merge
  br label %merge8, !dbg !94

merge8:                                           ; preds = %else7
  %code9 = load i64, ptr %code, align 8, !dbg !94, !tbaa !12
  %eq10 = icmp eq i64 %code9, 2, !dbg !94
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !94
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !94
  br i1 %cond12, label %then13, label %else14, !dbg !94

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !95

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !95

merge15:                                          ; preds = %else14
  %code16 = load i64, ptr %code, align 8, !dbg !95, !tbaa !12
  %eq17 = icmp eq i64 %code16, 3, !dbg !95
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !95
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !95
  br i1 %cond19, label %then20, label %else21, !dbg !95

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !96

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !96

merge22:                                          ; preds = %else21
  %code23 = load i64, ptr %code, align 8, !dbg !96, !tbaa !12
  %eq24 = icmp eq i64 %code23, 4, !dbg !96
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !96
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !96
  br i1 %cond26, label %then27, label %else28, !dbg !96

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !97

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !97

merge29:                                          ; preds = %else28
  %code30 = load i64, ptr %code, align 8, !dbg !97, !tbaa !12
  %eq31 = icmp eq i64 %code30, 5, !dbg !97
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !97
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !97
  br i1 %cond33, label %then34, label %else35, !dbg !97

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !98

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !98

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !99
}

define i64 @io_result_ok(i64 %0) !dbg !100 {
entry:
  %bytes = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %bytes, align 8, !dbg !99
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !101
  store i64 1, ptr %field, align 8, !dbg !101
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !101, !tbaa !12
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !101
  store i64 %bytes1, ptr %field2, align 8, !dbg !101
  %struct3 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !101
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct3, i32 0, i32 0, !dbg !101
  store i64 0, ptr %field4, align 8, !dbg !101
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct3, i32 0, i32 1, !dbg !101
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !101
  %struct.i64 = ptrtoint ptr %struct3 to i64, !dbg !101
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !101
  store i64 %struct.i64, ptr %field6, align 8, !dbg !101
  %struct.i647 = ptrtoint ptr %struct to i64, !dbg !101
  ret i64 %struct.i647, !dbg !101
}

define i64 @io_result_err(i64 %0, i64 %1) !dbg !102 {
entry:
  %code = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %code, align 8, !dbg !101
  %msg = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %msg, align 8, !dbg !101
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !103
  store i64 0, ptr %field, align 8, !dbg !103
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !103
  store i64 0, ptr %field1, align 8, !dbg !103
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !103
  %code3 = load i64, ptr %code, align 8, !dbg !103, !tbaa !12
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct2, i32 0, i32 0, !dbg !103
  store i64 %code3, ptr %field4, align 8, !dbg !103
  %msg5 = load i64, ptr %msg, align 8, !dbg !103, !tbaa !12
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct2, i32 0, i32 1, !dbg !103
  store i64 %msg5, ptr %field6, align 8, !dbg !103
  %struct.i64 = ptrtoint ptr %struct2 to i64, !dbg !103
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !103
  store i64 %struct.i64, ptr %field7, align 8, !dbg !103
  %struct.i648 = ptrtoint ptr %struct to i64, !dbg !103
  ret i64 %struct.i648, !dbg !103
}

define i64 @io_format_stats_text(i64 %0) !dbg !104 {
entry:
  %stats = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %stats, align 8, !dbg !103
  %stats1 = load i64, ptr %stats, align 8, !dbg !105, !tbaa !12
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %bytes_written = load i64, ptr %field, align 8, !dbg !105
  %istr = call i64 @__vela_i64_to_string(i64 %bytes_written), !dbg !105
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %istr), !dbg !105
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !105
  %stats3 = load i64, ptr %stats, align 8, !dbg !105, !tbaa !12
  %s.ptr4 = inttoptr i64 %stats3 to ptr, !dbg !105
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !105
  %flush_count = load i64, ptr %field5, align 8, !dbg !105
  %istr6 = call i64 @__vela_i64_to_string(i64 %flush_count), !dbg !105
  %concat7 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr6), !dbg !105
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !105
  %stats9 = load i64, ptr %stats, align 8, !dbg !105, !tbaa !12
  %s.ptr10 = inttoptr i64 %stats9 to ptr, !dbg !105
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !105
  %error_count = load i64, ptr %field11, align 8, !dbg !105
  %istr12 = call i64 @__vela_i64_to_string(i64 %error_count), !dbg !105
  %concat13 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr12), !dbg !105
  ret i64 %concat13, !dbg !105
}

define i64 @io_format_stats_json(i64 %0) !dbg !106 {
entry:
  %stats = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %stats, align 8, !dbg !105
  %q = alloca i64, align 8, !dbg !111
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !111
    #dbg_declare(ptr %q, !108, !DIExpression(), !112)
  %lb = alloca i64, align 8, !dbg !113
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !113
    #dbg_declare(ptr %lb, !109, !DIExpression(), !114)
  %rb = alloca i64, align 8, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !115
    #dbg_declare(ptr %rb, !110, !DIExpression(), !116)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !117
  %concat1 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !117
  %concat2 = call i64 @__vela_string_concat(i64 %concat1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !117
  %concat3 = call i64 @__vela_string_concat(i64 %concat2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !117
  %stats4 = load i64, ptr %stats, align 8, !dbg !117, !tbaa !12
  %s.ptr = inttoptr i64 %stats4 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !117
  %bytes_written = load i64, ptr %field, align 8, !dbg !117
  %istr = call i64 @__vela_i64_to_string(i64 %bytes_written), !dbg !117
  %concat5 = call i64 @__vela_string_concat(i64 %concat3, i64 %istr), !dbg !117
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !117
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !117
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !117
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !117
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !117
  %stats11 = load i64, ptr %stats, align 8, !dbg !117, !tbaa !12
  %s.ptr12 = inttoptr i64 %stats11 to ptr, !dbg !117
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !117
  %flush_count = load i64, ptr %field13, align 8, !dbg !117
  %istr14 = call i64 @__vela_i64_to_string(i64 %flush_count), !dbg !117
  %concat15 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr14), !dbg !117
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !117
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !117
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !117
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !117
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !117
  %stats21 = load i64, ptr %stats, align 8, !dbg !117, !tbaa !12
  %s.ptr22 = inttoptr i64 %stats21 to ptr, !dbg !117
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !117
  %error_count = load i64, ptr %field23, align 8, !dbg !117
  %istr24 = call i64 @__vela_i64_to_string(i64 %error_count), !dbg !117
  %concat25 = call i64 @__vela_string_concat(i64 %concat20, i64 %istr24), !dbg !117
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !117
  ret i64 %concat26, !dbg !117
}

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_write(i64, i64, i64)

declare i64 @__libc_strlen(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__vela_raw_cstr(i64)

define i64 @io_read_exact(i64 %0, i64 %1, i64 %2) !dbg !118 {
entry:
  %fd = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %fd, align 8, !dbg !117
  %buf = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %buf, align 8, !dbg !117
  %count = alloca i64, align 8, !dbg !117
  store i64 %2, ptr %count, align 8, !dbg !117
  %total = alloca i64, align 8, !dbg !122
  store i64 0, ptr %total, align 8, !dbg !122, !tbaa !12
    #dbg_declare(ptr %total, !120, !DIExpression(), !123)
  br label %while.cond, !dbg !124

while.cond:                                       ; preds = %merge, %entry
  %total1 = load i64, ptr %total, align 8, !dbg !124, !tbaa !12
  %count2 = load i64, ptr %count, align 8, !dbg !124, !tbaa !12
  %lt = icmp slt i64 %total1, %count2, !dbg !124
  %lt.i64 = zext i1 %lt to i64, !dbg !124
  %cond = trunc i64 %lt.i64 to i1, !dbg !124
  br i1 %cond, label %while.body, label %while.end, !dbg !124

while.body:                                       ; preds = %while.cond
  %fd3 = load i64, ptr %fd, align 8, !dbg !125, !tbaa !12
  %buf4 = load i64, ptr %buf, align 8, !dbg !125, !tbaa !12
  %total5 = load i64, ptr %total, align 8, !dbg !125, !tbaa !12
  %add = add i64 %buf4, %total5, !dbg !125
  %count6 = load i64, ptr %count, align 8, !dbg !125, !tbaa !12
  %total7 = load i64, ptr %total, align 8, !dbg !125, !tbaa !12
  %sub = sub i64 %count6, %total7, !dbg !125
  %call = call i64 @__libc_read(i64 %fd3, i64 %add, i64 %sub), !dbg !125
  %n = alloca i64, align 8, !dbg !125
  store i64 %call, ptr %n, align 8, !dbg !125
    #dbg_declare(ptr %n, !121, !DIExpression(), !126)
  %le = icmp sle i64 %call, 0, !dbg !125
  %le.i64 = zext i1 %le to i64, !dbg !125
  %cond8 = trunc i64 %le.i64 to i1, !dbg !125
  br i1 %cond8, label %then, label %else, !dbg !125

while.end:                                        ; preds = %while.cond
  %total16 = load i64, ptr %total, align 8, !dbg !127, !tbaa !12
  ret i64 %total16, !dbg !127

then:                                             ; preds = %while.body
  %eq = icmp eq i64 %call, 0, !dbg !125
  %eq.i64 = zext i1 %eq to i64, !dbg !125
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !125
  br i1 %cond9, label %then10, label %else11, !dbg !125

else:                                             ; preds = %while.body
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %total14 = load i64, ptr %total, align 8, !dbg !129, !tbaa !12
  %add15 = add i64 %total14, %call, !dbg !129
  store i64 %add15, ptr %total, align 8, !dbg !129, !tbaa !12
  br label %while.cond, !dbg !129

then10:                                           ; preds = %then
  %total13 = load i64, ptr %total, align 8, !dbg !130, !tbaa !12
  ret i64 %total13, !dbg !130

else11:                                           ; preds = %then
  br label %merge12, !dbg !130

merge12:                                          ; preds = %else11
  ret i64 -1, !dbg !128
}

define i64 @io_write_all(i64 %0, i64 %1, i64 %2) !dbg !131 {
entry:
  %fd = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %fd, align 8, !dbg !127
  %buf = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %buf, align 8, !dbg !127
  %count = alloca i64, align 8, !dbg !127
  store i64 %2, ptr %count, align 8, !dbg !127
  %total = alloca i64, align 8, !dbg !135
  store i64 0, ptr %total, align 8, !dbg !135, !tbaa !12
    #dbg_declare(ptr %total, !133, !DIExpression(), !136)
  br label %while.cond, !dbg !137

while.cond:                                       ; preds = %merge, %entry
  %total1 = load i64, ptr %total, align 8, !dbg !137, !tbaa !12
  %count2 = load i64, ptr %count, align 8, !dbg !137, !tbaa !12
  %lt = icmp slt i64 %total1, %count2, !dbg !137
  %lt.i64 = zext i1 %lt to i64, !dbg !137
  %cond = trunc i64 %lt.i64 to i1, !dbg !137
  br i1 %cond, label %while.body, label %while.end, !dbg !137

while.body:                                       ; preds = %while.cond
  %fd3 = load i64, ptr %fd, align 8, !dbg !138, !tbaa !12
  %buf4 = load i64, ptr %buf, align 8, !dbg !138, !tbaa !12
  %total5 = load i64, ptr %total, align 8, !dbg !138, !tbaa !12
  %add = add i64 %buf4, %total5, !dbg !138
  %count6 = load i64, ptr %count, align 8, !dbg !138, !tbaa !12
  %total7 = load i64, ptr %total, align 8, !dbg !138, !tbaa !12
  %sub = sub i64 %count6, %total7, !dbg !138
  %call = call i64 @__libc_write(i64 %fd3, i64 %add, i64 %sub), !dbg !138
  %n = alloca i64, align 8, !dbg !138
  store i64 %call, ptr %n, align 8, !dbg !138
    #dbg_declare(ptr %n, !134, !DIExpression(), !139)
  %le = icmp sle i64 %call, 0, !dbg !138
  %le.i64 = zext i1 %le to i64, !dbg !138
  %cond8 = trunc i64 %le.i64 to i1, !dbg !138
  br i1 %cond8, label %then, label %else, !dbg !138

while.end:                                        ; preds = %while.cond
  %total11 = load i64, ptr %total, align 8, !dbg !140, !tbaa !12
  ret i64 %total11, !dbg !140

then:                                             ; preds = %while.body
  ret i64 -1, !dbg !141

else:                                             ; preds = %while.body
  br label %merge, !dbg !141

merge:                                            ; preds = %else
  %total9 = load i64, ptr %total, align 8, !dbg !142, !tbaa !12
  %add10 = add i64 %total9, %call, !dbg !142
  store i64 %add10, ptr %total, align 8, !dbg !142, !tbaa !12
  br label %while.cond, !dbg !142
}

declare i64 @__vela_memcpy(i64, i64, i64)

define i64 @io_read_line(i64 %0) !dbg !143 {
entry:
  %fd = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %fd, align 8, !dbg !140
  %call = call i64 @__vela_page_alloc(i64 4096), !dbg !150
  %buf = alloca i64, align 8, !dbg !150
  store i64 %call, ptr %buf, align 8, !dbg !150
    #dbg_declare(ptr %buf, !145, !DIExpression(), !151)
  %eq = icmp eq i64 %call, 0, !dbg !150
  %eq.i64 = zext i1 %eq to i64, !dbg !150
  %cond = trunc i64 %eq.i64 to i1, !dbg !150
  br i1 %cond, label %then, label %else, !dbg !150

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %call1 = call i64 @__vela_page_alloc(i64 8), !dbg !153
  %tmp = alloca i64, align 8, !dbg !153
  store i64 %call1, ptr %tmp, align 8, !dbg !153
    #dbg_declare(ptr %tmp, !146, !DIExpression(), !154)
  %eq2 = icmp eq i64 %call1, 0, !dbg !153
  %eq.i643 = zext i1 %eq2 to i64, !dbg !153
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !153
  br i1 %cond4, label %then5, label %else6, !dbg !153

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !155

else6:                                            ; preds = %merge
  br label %merge7, !dbg !155

merge7:                                           ; preds = %else6
  %pos = alloca i64, align 8, !dbg !156
  store i64 0, ptr %pos, align 8, !dbg !156, !tbaa !12
    #dbg_declare(ptr %pos, !147, !DIExpression(), !157)
  br label %while.cond, !dbg !158

while.cond:                                       ; preds = %merge31, %merge7
  %pos8 = load i64, ptr %pos, align 8, !dbg !158, !tbaa !12
  %lt = icmp slt i64 %pos8, 4095, !dbg !158
  %lt.i64 = zext i1 %lt to i64, !dbg !158
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !158
  br i1 %cond9, label %while.body, label %while.end, !dbg !158

while.body:                                       ; preds = %while.cond
  %fd10 = load i64, ptr %fd, align 8, !dbg !159, !tbaa !12
  %call11 = call i64 @__libc_read(i64 %fd10, i64 %call1, i64 1), !dbg !159
  %n = alloca i64, align 8, !dbg !159
  store i64 %call11, ptr %n, align 8, !dbg !159
    #dbg_declare(ptr %n, !148, !DIExpression(), !160)
  %le = icmp sle i64 %call11, 0, !dbg !159
  %le.i64 = zext i1 %le to i64, !dbg !159
  %cond12 = trunc i64 %le.i64 to i1, !dbg !159
  br i1 %cond12, label %then13, label %else14, !dbg !159

while.end:                                        ; preds = %while.cond
  %call37 = call i64 @__vela_raw_cstr(i64 %call), !dbg !161
  ret i64 %call37, !dbg !161

then13:                                           ; preds = %while.body
  %pos16 = load i64, ptr %pos, align 8, !dbg !159, !tbaa !12
  %eq17 = icmp eq i64 %pos16, 0, !dbg !159
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !159
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !159
  br i1 %cond19, label %then20, label %else21, !dbg !159

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !162

merge15:                                          ; preds = %else14
  %call24 = call i64 @__vela_raw_cstr(i64 %call1), !dbg !163
  %tmp_str = alloca i64, align 8, !dbg !163
  store i64 %call24, ptr %tmp_str, align 8, !dbg !163
    #dbg_declare(ptr %tmp_str, !149, !DIExpression(), !164)
  %call25 = call i64 @byte_at(i64 %call24, i64 0), !dbg !163
  %eq26 = icmp eq i64 %call25, 10, !dbg !163
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !163
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !163
  br i1 %cond28, label %then29, label %else30, !dbg !163

then20:                                           ; preds = %then13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !165

else21:                                           ; preds = %then13
  br label %merge22, !dbg !165

merge22:                                          ; preds = %else21
  %call23 = call i64 @__vela_raw_cstr(i64 %call), !dbg !162
  ret i64 %call23, !dbg !162

then29:                                           ; preds = %merge15
  %call32 = call i64 @__vela_raw_cstr(i64 %call), !dbg !166
  ret i64 %call32, !dbg !166

else30:                                           ; preds = %merge15
  br label %merge31, !dbg !166

merge31:                                          ; preds = %else30
  %pos33 = load i64, ptr %pos, align 8, !dbg !166, !tbaa !12
  %add = add i64 %call, %pos33, !dbg !166
  %call34 = call i64 @__vela_memcpy(i64 %add, i64 %call1, i64 1), !dbg !166
  %pos35 = load i64, ptr %pos, align 8, !dbg !167, !tbaa !12
  %add36 = add i64 %pos35, 1, !dbg !167
  store i64 %add36, ptr %pos, align 8, !dbg !167, !tbaa !12
  br label %while.cond, !dbg !167
}

define i64 @io_write_stdout(i64 %0) !dbg !168 {
entry:
  %s = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %s, align 8, !dbg !161
  %s1 = load i64, ptr %s, align 8, !dbg !171, !tbaa !12
  %call = call i64 @__libc_strlen(i64 %s1), !dbg !171
  %len = alloca i64, align 8, !dbg !171
  store i64 %call, ptr %len, align 8, !dbg !171
    #dbg_declare(ptr %len, !170, !DIExpression(), !172)
  %s2 = load i64, ptr %s, align 8, !dbg !173, !tbaa !12
  %call3 = call i64 @io_write_all(i64 1, i64 %s2, i64 %call), !dbg !173
  ret i64 %call3, !dbg !173
}

define i64 @io_write_stderr(i64 %0) !dbg !174 {
entry:
  %s = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %s, align 8, !dbg !173
  %s1 = load i64, ptr %s, align 8, !dbg !177, !tbaa !12
  %call = call i64 @__libc_strlen(i64 %s1), !dbg !177
  %len = alloca i64, align 8, !dbg !177
  store i64 %call, ptr %len, align 8, !dbg !177
    #dbg_declare(ptr %len, !176, !DIExpression(), !178)
  %s2 = load i64, ptr %s, align 8, !dbg !179, !tbaa !12
  %call3 = call i64 @io_write_all(i64 2, i64 %s2, i64 %call), !dbg !179
  ret i64 %call3, !dbg !179
}

define i64 @io_read_stdin_line() !dbg !180 {
entry:
  %call = call i64 @io_read_line(i64 0), !dbg !181
  ret i64 %call, !dbg !181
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
!12 = !{!13, !13, i64 0}
!13 = !{!"vela_i64", !14, i64 0}
!14 = !{!"omnipotent_char", !15, i64 0}
!15 = !{!"Vela TBAA"}
!16 = !DILocation(line: 59, scope: !6)
!17 = !DILocation(line: 61, column: 14, scope: !6)
!18 = !DILocation(line: 63, column: 5, scope: !6)
!19 = !DILocation(line: 63, scope: !6)
!20 = !DILocation(line: 65, column: 11, scope: !6)
!21 = !DILocation(line: 67, column: 5, scope: !6)
!22 = distinct !DISubprogram(name: "io_validate_config", linkageName: "io_validate_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 76, column: 9, scope: !22)
!24 = !DILocation(line: 79, column: 9, scope: !22)
!25 = !DILocation(line: 81, column: 5, scope: !22)
!26 = distinct !DISubprogram(name: "io_config_describe", linkageName: "io_config_describe", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "flush_str", scope: !26, file: !1, line: 85, type: !9)
!29 = !DILocation(line: 85, column: 5, scope: !26)
!30 = !DILocation(line: 85, scope: !26)
!31 = !DILocation(line: 87, column: 19, scope: !26)
!32 = !DILocation(line: 89, column: 5, scope: !26)
!33 = distinct !DISubprogram(name: "io_buffer_create", linkageName: "io_buffer_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "cap", scope: !33, file: !1, line: 97, type: !9)
!36 = !DILocation(line: 97, column: 5, scope: !33)
!37 = !DILocation(line: 97, scope: !33)
!38 = !DILocation(line: 99, column: 13, scope: !33)
!39 = !DILocation(line: 101, column: 5, scope: !33)
!40 = distinct !DISubprogram(name: "io_buffer_write_byte", linkageName: "io_buffer_write_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 110, column: 9, scope: !40)
!42 = !DILocation(line: 113, column: 5, scope: !40)
!43 = distinct !DISubprogram(name: "io_buffer_read_byte", linkageName: "io_buffer_read_byte", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "val", scope: !43, file: !1, line: 120, type: !9)
!46 = !DILocation(line: 118, column: 9, scope: !43)
!47 = !DILocation(line: 120, column: 5, scope: !43)
!48 = !DILocation(line: 120, scope: !43)
!49 = !DILocation(line: 121, column: 18, scope: !43)
!50 = !DILocation(line: 122, column: 5, scope: !43)
!51 = distinct !DISubprogram(name: "io_buffer_remaining", linkageName: "io_buffer_remaining", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53}
!53 = !DILocalVariable(name: "total", scope: !51, file: !1, line: 126, type: !9)
!54 = !DILocation(line: 126, column: 5, scope: !51)
!55 = !DILocation(line: 126, scope: !51)
!56 = !DILocation(line: 128, column: 9, scope: !51)
!57 = !DILocation(line: 130, column: 5, scope: !51)
!58 = distinct !DISubprogram(name: "io_buffer_count", linkageName: "io_buffer_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 134, column: 5, scope: !58)
!60 = distinct !DISubprogram(name: "io_buffer_is_empty", linkageName: "io_buffer_is_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 139, column: 9, scope: !60)
!62 = !DILocation(line: 141, column: 5, scope: !60)
!63 = distinct !DISubprogram(name: "io_buffer_is_full", linkageName: "io_buffer_is_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 146, column: 9, scope: !63)
!65 = !DILocation(line: 148, column: 5, scope: !63)
!66 = distinct !DISubprogram(name: "io_buffer_reset", linkageName: "io_buffer_reset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 152, column: 14, scope: !66)
!68 = !DILocation(line: 153, column: 18, scope: !66)
!69 = distinct !DISubprogram(name: "io_line_reader_create", linkageName: "io_line_reader_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 161, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "io_line_reader_feed", linkageName: "io_line_reader_feed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "i", scope: !71, file: !1, line: 171, type: !9)
!74 = !DILocation(line: 171, column: 5, scope: !71)
!75 = !DILocation(line: 171, scope: !71)
!76 = !DILocation(line: 172, column: 5, scope: !71)
!77 = !DILocation(line: 178, column: 16, scope: !71)
!78 = !DILocation(line: 174, column: 31, scope: !71)
!79 = !DILocation(line: 176, column: 11, scope: !71)
!80 = distinct !DISubprogram(name: "io_line_reader_count", linkageName: "io_line_reader_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 182, column: 5, scope: !80)
!82 = distinct !DISubprogram(name: "io_line_reader_set_eof", linkageName: "io_line_reader_set_eof", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 186, column: 16, scope: !82)
!84 = distinct !DISubprogram(name: "io_write_stats_create", linkageName: "io_write_stats_create", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 194, column: 5, scope: !84)
!86 = distinct !DISubprogram(name: "io_record_write", linkageName: "io_record_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 202, column: 25, scope: !86)
!88 = distinct !DISubprogram(name: "io_record_flush", linkageName: "io_record_flush", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 206, column: 23, scope: !88)
!90 = distinct !DISubprogram(name: "io_record_error", linkageName: "io_record_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 210, column: 23, scope: !90)
!92 = distinct !DISubprogram(name: "io_error_name", linkageName: "io_error_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 219, column: 9, scope: !92)
!94 = !DILocation(line: 222, column: 9, scope: !92)
!95 = !DILocation(line: 225, column: 9, scope: !92)
!96 = !DILocation(line: 228, column: 9, scope: !92)
!97 = !DILocation(line: 231, column: 9, scope: !92)
!98 = !DILocation(line: 234, column: 9, scope: !92)
!99 = !DILocation(line: 236, column: 5, scope: !92)
!100 = distinct !DISubprogram(name: "io_result_ok", linkageName: "io_result_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 240, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "io_result_err", linkageName: "io_result_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 251, column: 5, scope: !102)
!104 = distinct !DISubprogram(name: "io_format_stats_text", linkageName: "io_format_stats_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 266, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "io_format_stats_json", linkageName: "io_format_stats_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110}
!108 = !DILocalVariable(name: "q", scope: !106, file: !1, line: 270, type: !9)
!109 = !DILocalVariable(name: "lb", scope: !106, file: !1, line: 273, type: !9)
!110 = !DILocalVariable(name: "rb", scope: !106, file: !1, line: 274, type: !9)
!111 = !DILocation(line: 270, column: 5, scope: !106)
!112 = !DILocation(line: 270, scope: !106)
!113 = !DILocation(line: 273, column: 5, scope: !106)
!114 = !DILocation(line: 273, scope: !106)
!115 = !DILocation(line: 274, column: 5, scope: !106)
!116 = !DILocation(line: 274, scope: !106)
!117 = !DILocation(line: 275, column: 5, scope: !106)
!118 = distinct !DISubprogram(name: "io_read_exact", linkageName: "io_read_exact", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121}
!120 = !DILocalVariable(name: "total", scope: !118, file: !1, line: 471, type: !9)
!121 = !DILocalVariable(name: "n", scope: !118, file: !1, line: 473, type: !9)
!122 = !DILocation(line: 471, column: 5, scope: !118)
!123 = !DILocation(line: 471, scope: !118)
!124 = !DILocation(line: 472, column: 5, scope: !118)
!125 = !DILocation(line: 473, column: 9, scope: !118)
!126 = !DILocation(line: 473, scope: !118)
!127 = !DILocation(line: 482, column: 5, scope: !118)
!128 = !DILocation(line: 478, column: 13, scope: !118)
!129 = !DILocation(line: 480, column: 15, scope: !118)
!130 = !DILocation(line: 476, column: 17, scope: !118)
!131 = distinct !DISubprogram(name: "io_write_all", linkageName: "io_write_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134}
!133 = !DILocalVariable(name: "total", scope: !131, file: !1, line: 488, type: !9)
!134 = !DILocalVariable(name: "n", scope: !131, file: !1, line: 490, type: !9)
!135 = !DILocation(line: 488, column: 5, scope: !131)
!136 = !DILocation(line: 488, scope: !131)
!137 = !DILocation(line: 489, column: 5, scope: !131)
!138 = !DILocation(line: 490, column: 9, scope: !131)
!139 = !DILocation(line: 490, scope: !131)
!140 = !DILocation(line: 496, column: 5, scope: !131)
!141 = !DILocation(line: 492, column: 13, scope: !131)
!142 = !DILocation(line: 494, column: 15, scope: !131)
!143 = distinct !DISubprogram(name: "io_read_line", linkageName: "io_read_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147, !148, !149}
!145 = !DILocalVariable(name: "buf", scope: !143, file: !1, line: 507, type: !9)
!146 = !DILocalVariable(name: "tmp", scope: !143, file: !1, line: 515, type: !9)
!147 = !DILocalVariable(name: "pos", scope: !143, file: !1, line: 519, type: !9)
!148 = !DILocalVariable(name: "n", scope: !143, file: !1, line: 521, type: !9)
!149 = !DILocalVariable(name: "tmp_str", scope: !143, file: !1, line: 530, type: !9)
!150 = !DILocation(line: 507, column: 5, scope: !143)
!151 = !DILocation(line: 507, scope: !143)
!152 = !DILocation(line: 509, column: 9, scope: !143)
!153 = !DILocation(line: 515, column: 5, scope: !143)
!154 = !DILocation(line: 515, scope: !143)
!155 = !DILocation(line: 517, column: 9, scope: !143)
!156 = !DILocation(line: 519, column: 5, scope: !143)
!157 = !DILocation(line: 519, scope: !143)
!158 = !DILocation(line: 520, column: 5, scope: !143)
!159 = !DILocation(line: 521, column: 9, scope: !143)
!160 = !DILocation(line: 521, scope: !143)
!161 = !DILocation(line: 539, column: 5, scope: !143)
!162 = !DILocation(line: 527, column: 13, scope: !143)
!163 = !DILocation(line: 530, column: 9, scope: !143)
!164 = !DILocation(line: 530, scope: !143)
!165 = !DILocation(line: 524, column: 17, scope: !143)
!166 = !DILocation(line: 533, column: 13, scope: !143)
!167 = !DILocation(line: 537, column: 13, scope: !143)
!168 = distinct !DISubprogram(name: "io_write_stdout", linkageName: "io_write_stdout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170}
!170 = !DILocalVariable(name: "len", scope: !168, file: !1, line: 544, type: !9)
!171 = !DILocation(line: 544, column: 5, scope: !168)
!172 = !DILocation(line: 544, scope: !168)
!173 = !DILocation(line: 545, column: 5, scope: !168)
!174 = distinct !DISubprogram(name: "io_write_stderr", linkageName: "io_write_stderr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176}
!176 = !DILocalVariable(name: "len", scope: !174, file: !1, line: 550, type: !9)
!177 = !DILocation(line: 550, column: 5, scope: !174)
!178 = !DILocation(line: 550, scope: !174)
!179 = !DILocation(line: 551, column: 5, scope: !174)
!180 = distinct !DISubprogram(name: "io_read_stdin_line", linkageName: "io_read_stdin_line", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!181 = !DILocation(line: 556, column: 5, scope: !180)
