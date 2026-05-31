; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/toml_lex.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/toml_lex.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected quoted string\00" }>
@.vstr.8 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected quoted string\00" }>
@.vstr.9 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"multi-line strings are not supported\00" }>
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"unterminated escape sequence\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\09\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0D\00" }>
@.vstr.15 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"unsupported escape sequence\00" }>
@.vstr.16 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"unterminated string\00" }>
@.vstr.17 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"unterminated string\00" }>
@.vstr.18 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"unterminated string\00" }>
@.vstr.19 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"expected key\00" }>
@.vstr.20 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"invalid bare key\00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"expected key\00" }>
@.vstr.22 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"unexpected character after key\00" }>
@.vstr.23 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"expected key after '.'\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>

declare i64 @__vela_string_concat(i64, i64)

define i64 @TomlTextParse.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @TomlTextParse.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlTextParse.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @TomlTextParse.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlTextParse.__field_get_end(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %end = load i64, ptr %f.ptr, align 8
  ret i64 %end
}

define i64 @TomlTextParse.__field_set_end(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlTextParse.__field_get_err_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %err_line = load i64, ptr %f.ptr, align 8
  ret i64 %err_line
}

define i64 @TomlTextParse.__field_set_err_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlTextParse.__field_get_err_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %err_col = load i64, ptr %f.ptr, align 8
  ret i64 %err_col
}

define i64 @TomlTextParse.__field_set_err_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlTextParse.__field_get_err_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %err_msg = load i64, ptr %f.ptr, align 8
  ret i64 %err_msg
}

define i64 @TomlTextParse.__field_set_err_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlPartsParse.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %ok = load i64, ptr %f.ptr, align 8
  ret i64 %ok
}

define i64 @TomlPartsParse.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlPartsParse.__field_get_parts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %parts = load i64, ptr %f.ptr, align 8
  ret i64 %parts
}

define i64 @TomlPartsParse.__field_set_parts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlPartsParse.__field_get_end(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %end = load i64, ptr %f.ptr, align 8
  ret i64 %end
}

define i64 @TomlPartsParse.__field_set_end(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlPartsParse.__field_get_err_line(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %err_line = load i64, ptr %f.ptr, align 8
  ret i64 %err_line
}

define i64 @TomlPartsParse.__field_set_err_line(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlPartsParse.__field_get_err_col(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %err_col = load i64, ptr %f.ptr, align 8
  ret i64 %err_col
}

define i64 @TomlPartsParse.__field_set_err_col(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TomlPartsParse.__field_get_err_msg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %err_msg = load i64, ptr %f.ptr, align 8
  ret i64 %err_msg
}

define i64 @TomlPartsParse.__field_set_err_msg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @text_ok(i64 %0, i64 %1) !dbg !2 {
entry:
  %value = alloca i64, align 8
  store i64 %0, ptr %value, align 8
  %end = alloca i64, align 8
  store i64 %1, ptr %end, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 1, ptr %field, align 8, !dbg !5
  %value1 = load i64, ptr %value, align 8, !dbg !5, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %value1, ptr %field2, align 8, !dbg !5
  %end3 = load i64, ptr %end, align 8, !dbg !5, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %end3, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define internal i64 @text_err(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %line = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %line, align 8, !dbg !5
  %col = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %col, align 8, !dbg !5
  %msg = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %msg, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 0, ptr %field, align 8, !dbg !11
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field1, align 8, !dbg !11
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 0, ptr %field2, align 8, !dbg !11
  %line3 = load i64, ptr %line, align 8, !dbg !11, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %line3, ptr %field4, align 8, !dbg !11
  %col5 = load i64, ptr %col, align 8, !dbg !11, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 %col5, ptr %field6, align 8, !dbg !11
  %msg7 = load i64, ptr %msg, align 8, !dbg !11, !tbaa !6
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 %msg7, ptr %field8, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i64, !dbg !11
}

define internal i64 @parts_ok(i64 %0, i64 %1) !dbg !12 {
entry:
  %parts = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %parts, align 8, !dbg !11
  %end = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %end, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 1, ptr %field, align 8, !dbg !13
  %parts1 = load i64, ptr %parts, align 8, !dbg !13, !tbaa !6
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 %parts1, ptr %field2, align 8, !dbg !13
  %end3 = load i64, ptr %end, align 8, !dbg !13, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 %end3, ptr %field4, align 8, !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 0, ptr %field5, align 8, !dbg !13
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 0, ptr %field6, align 8, !dbg !13
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !13
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

define internal i64 @parts_err(i64 %0, i64 %1, i64 %2) !dbg !14 {
entry:
  %line = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %line, align 8, !dbg !13
  %col = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %col, align 8, !dbg !13
  %msg = alloca i64, align 8, !dbg !13
  store i64 %2, ptr %msg, align 8, !dbg !13
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 0, ptr %field, align 8, !dbg !15
  %call = call i64 @List.new(), !dbg !15
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 %call, ptr %field1, align 8, !dbg !15
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 0, ptr %field2, align 8, !dbg !15
  %line3 = load i64, ptr %line, align 8, !dbg !15, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 %line3, ptr %field4, align 8, !dbg !15
  %col5 = load i64, ptr %col, align 8, !dbg !15, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 %col5, ptr %field6, align 8, !dbg !15
  %msg7 = load i64, ptr %msg, align 8, !dbg !15, !tbaa !6
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !15
  store i64 %msg7, ptr %field8, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

declare i64 @List.new()

define internal i64 @scat(i64 %0, i64 %1) !dbg !16 {
entry:
  %a = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %a, align 8, !dbg !15
  %b = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %b, align 8, !dbg !15
  %a1 = load i64, ptr %a, align 8, !dbg !17, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !17, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !17
  ret i64 %call, !dbg !17
}

define i64 @toml_lex_is_ws(i64 %0) !dbg !18 {
entry:
  %b = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %b, align 8, !dbg !17
  %b1 = load i64, ptr %b, align 8, !dbg !17, !tbaa !6
  %eq = icmp eq i64 %b1, 32, !dbg !17
  %eq.i64 = zext i1 %eq to i64, !dbg !17
  %cond = trunc i64 %eq.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i64 1, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !19, !tbaa !6
  %eq3 = icmp eq i64 %b2, 9, !dbg !19
  %eq.i644 = zext i1 %eq3 to i64, !dbg !19
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !19
  br i1 %cond5, label %then6, label %else7, !dbg !19

then6:                                            ; preds = %merge
  ret i64 1, !dbg !20

else7:                                            ; preds = %merge
  br label %merge8, !dbg !20

merge8:                                           ; preds = %else7
  ret i64 0, !dbg !21
}

define i64 @toml_lex_is_digit(i64 %0) !dbg !22 {
entry:
  %b = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %b, align 8, !dbg !21
  %b1 = load i64, ptr %b, align 8, !dbg !21, !tbaa !6
  %ge = icmp sge i64 %b1, 48, !dbg !21
  %ge.i64 = zext i1 %ge to i64, !dbg !21
  %cond = trunc i64 %ge.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !21, !tbaa !6
  %le = icmp sle i64 %b2, 57, !dbg !21
  %le.i64 = zext i1 %le to i64, !dbg !21
  %cond3 = trunc i64 %le.i64 to i1, !dbg !21
  br i1 %cond3, label %then4, label %else5, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !23
  ret i64 0, !dbg !24

then4:                                            ; preds = %then
  ret i64 1, !dbg !23

else5:                                            ; preds = %then
  br label %merge6, !dbg !23

merge6:                                           ; preds = %else5
  br label %merge, !dbg !23
}

define i64 @toml_lex_is_alpha(i64 %0) !dbg !25 {
entry:
  %b = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %b, align 8, !dbg !24
  %b1 = load i64, ptr %b, align 8, !dbg !24, !tbaa !6
  %ge = icmp sge i64 %b1, 65, !dbg !24
  %ge.i64 = zext i1 %ge to i64, !dbg !24
  %cond = trunc i64 %ge.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  %b2 = load i64, ptr %b, align 8, !dbg !24, !tbaa !6
  %le = icmp sle i64 %b2, 90, !dbg !24
  %le.i64 = zext i1 %le to i64, !dbg !24
  %cond3 = trunc i64 %le.i64 to i1, !dbg !24
  br i1 %cond3, label %then4, label %else5, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !26
  %b7 = load i64, ptr %b, align 8, !dbg !26, !tbaa !6
  %ge8 = icmp sge i64 %b7, 97, !dbg !26
  %ge.i649 = zext i1 %ge8 to i64, !dbg !26
  %cond10 = trunc i64 %ge.i649 to i1, !dbg !26
  br i1 %cond10, label %then11, label %else12, !dbg !26

then4:                                            ; preds = %then
  ret i64 1, !dbg !26

else5:                                            ; preds = %then
  br label %merge6, !dbg !26

merge6:                                           ; preds = %else5
  br label %merge, !dbg !26

then11:                                           ; preds = %merge
  %b14 = load i64, ptr %b, align 8, !dbg !26, !tbaa !6
  %le15 = icmp sle i64 %b14, 122, !dbg !26
  %le.i6416 = zext i1 %le15 to i64, !dbg !26
  %cond17 = trunc i64 %le.i6416 to i1, !dbg !26
  br i1 %cond17, label %then18, label %else19, !dbg !26

else12:                                           ; preds = %merge
  br label %merge13, !dbg !27

merge13:                                          ; preds = %else12, %merge20
  %ifval21 = phi i64 [ 0, %merge20 ], [ 0, %else12 ], !dbg !27
  ret i64 0, !dbg !28

then18:                                           ; preds = %then11
  ret i64 1, !dbg !27

else19:                                           ; preds = %then11
  br label %merge20, !dbg !27

merge20:                                          ; preds = %else19
  br label %merge13, !dbg !27
}

define i64 @toml_lex_is_bare_key_char(i64 %0) !dbg !29 {
entry:
  %b = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %b, align 8, !dbg !28
  %b1 = load i64, ptr %b, align 8, !dbg !28, !tbaa !6
  %call = call i64 @toml_lex_is_alpha(i64 %b1), !dbg !28
  %cond = trunc i64 %call to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  ret i64 1, !dbg !30

else:                                             ; preds = %entry
  br label %merge, !dbg !30

merge:                                            ; preds = %else
  %b2 = load i64, ptr %b, align 8, !dbg !30, !tbaa !6
  %call3 = call i64 @toml_lex_is_digit(i64 %b2), !dbg !30
  %cond4 = trunc i64 %call3 to i1, !dbg !30
  br i1 %cond4, label %then5, label %else6, !dbg !30

then5:                                            ; preds = %merge
  ret i64 1, !dbg !31

else6:                                            ; preds = %merge
  br label %merge7, !dbg !31

merge7:                                           ; preds = %else6
  %b8 = load i64, ptr %b, align 8, !dbg !31, !tbaa !6
  %eq = icmp eq i64 %b8, 45, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond9, label %then10, label %else11, !dbg !31

then10:                                           ; preds = %merge7
  ret i64 1, !dbg !32

else11:                                           ; preds = %merge7
  br label %merge12, !dbg !32

merge12:                                          ; preds = %else11
  %b13 = load i64, ptr %b, align 8, !dbg !32, !tbaa !6
  %eq14 = icmp eq i64 %b13, 95, !dbg !32
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !32
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !32
  br i1 %cond16, label %then17, label %else18, !dbg !32

then17:                                           ; preds = %merge12
  ret i64 1, !dbg !33

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !33

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !34
}

define i64 @toml_lex_trim(i64 %0) !dbg !35 {
entry:
  %text = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %text, align 8, !dbg !34
  %text1 = load i64, ptr %text, align 8, !dbg !41, !tbaa !6
  %call = call i64 @len(i64 %text1), !dbg !41
  %n = alloca i64, align 8, !dbg !41
  store i64 %call, ptr %n, align 8, !dbg !41
    #dbg_declare(ptr %n, !37, !DIExpression(), !42)
  %eq = icmp eq i64 %call, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %start = alloca i64, align 8, !dbg !44
  store i64 0, ptr %start, align 8, !dbg !44, !tbaa !6
    #dbg_declare(ptr %start, !39, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %merge10, %merge
  %start2 = load i64, ptr %start, align 8, !dbg !46, !tbaa !6
  %lt = icmp slt i64 %start2, %call, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond3, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %text4 = load i64, ptr %text, align 8, !dbg !46, !tbaa !6
  %start5 = load i64, ptr %start, align 8, !dbg !46, !tbaa !6
  %chr = call i64 @byte_at(i64 %text4, i64 %start5), !dbg !46
  %call6 = call i64 @toml_lex_is_ws(i64 %chr), !dbg !46
  %not.cmp = icmp eq i64 %call6, 0, !dbg !46
  %not = zext i1 %not.cmp to i64, !dbg !46
  %cond7 = trunc i64 %not to i1, !dbg !46
  br i1 %cond7, label %then8, label %else9, !dbg !46

while.end:                                        ; preds = %then8, %while.cond
  %start12 = load i64, ptr %start, align 8, !dbg !47, !tbaa !6
  %ge = icmp sge i64 %start12, %call, !dbg !47
  %ge.i64 = zext i1 %ge to i64, !dbg !47
  %cond13 = trunc i64 %ge.i64 to i1, !dbg !47
  br i1 %cond13, label %then14, label %else15, !dbg !47

then8:                                            ; preds = %while.body
  br label %while.end, !dbg !48

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !48

merge10:                                          ; preds = %else9, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else9 ], !dbg !48
  %start11 = load i64, ptr %start, align 8, !dbg !47, !tbaa !6
  %add = add i64 %start11, 1, !dbg !47
  store i64 %add, ptr %start, align 8, !dbg !47, !tbaa !6
  br label %while.cond, !dbg !47

post.break:                                       ; No predecessors!
  br label %merge10, !dbg !48

then14:                                           ; preds = %while.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !49

else15:                                           ; preds = %while.end
  br label %merge16, !dbg !49

merge16:                                          ; preds = %else15
  %end = alloca i64, align 8, !dbg !50
  %sub = sub i64 %call, 1, !dbg !50
  store i64 %sub, ptr %end, align 8, !dbg !50, !tbaa !6
    #dbg_declare(ptr %end, !40, !DIExpression(), !51)
  br label %while.cond17, !dbg !52

while.cond17:                                     ; preds = %merge34, %merge16
  %end20 = load i64, ptr %end, align 8, !dbg !52, !tbaa !6
  %start21 = load i64, ptr %start, align 8, !dbg !52, !tbaa !6
  %ge22 = icmp sge i64 %end20, %start21, !dbg !52
  %ge.i6423 = zext i1 %ge22 to i64, !dbg !52
  %cond24 = trunc i64 %ge.i6423 to i1, !dbg !52
  br i1 %cond24, label %while.body18, label %while.end19, !dbg !52

while.body18:                                     ; preds = %while.cond17
  %text25 = load i64, ptr %text, align 8, !dbg !52, !tbaa !6
  %end26 = load i64, ptr %end, align 8, !dbg !52, !tbaa !6
  %chr27 = call i64 @byte_at(i64 %text25, i64 %end26), !dbg !52
  %call28 = call i64 @toml_lex_is_ws(i64 %chr27), !dbg !52
  %not.cmp29 = icmp eq i64 %call28, 0, !dbg !52
  %not30 = zext i1 %not.cmp29 to i64, !dbg !52
  %cond31 = trunc i64 %not30 to i1, !dbg !52
  br i1 %cond31, label %then32, label %else33, !dbg !52

while.end19:                                      ; preds = %while.cond17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !53

then32:                                           ; preds = %while.body18
  %text35 = load i64, ptr %text, align 8, !dbg !54, !tbaa !6
  %start36 = load i64, ptr %start, align 8, !dbg !54, !tbaa !6
  %end37 = load i64, ptr %end, align 8, !dbg !54, !tbaa !6
  %add38 = add i64 %end37, 1, !dbg !54
  %call39 = call i64 @slice(i64 %text35, i64 %start36, i64 %add38), !dbg !54
  ret i64 %call39, !dbg !54

else33:                                           ; preds = %while.body18
  br label %merge34, !dbg !54

merge34:                                          ; preds = %else33
  %end40 = load i64, ptr %end, align 8, !dbg !55, !tbaa !6
  %sub41 = sub i64 %end40, 1, !dbg !55
  store i64 %sub41, ptr %end, align 8, !dbg !55, !tbaa !6
  br label %while.cond17, !dbg !55
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @toml_lex_first_non_ws(i64 %0) !dbg !56 {
entry:
  %text = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %text, align 8, !dbg !53
  %text1 = load i64, ptr %text, align 8, !dbg !60, !tbaa !6
  %call = call i64 @len(i64 %text1), !dbg !60
  %n = alloca i64, align 8, !dbg !60
  store i64 %call, ptr %n, align 8, !dbg !60
    #dbg_declare(ptr %n, !58, !DIExpression(), !61)
  %i = alloca i64, align 8, !dbg !62
  store i64 0, ptr %i, align 8, !dbg !62, !tbaa !6
    #dbg_declare(ptr %i, !59, !DIExpression(), !63)
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  %text3 = load i64, ptr %text, align 8, !dbg !64, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %chr = call i64 @byte_at(i64 %text3, i64 %i4), !dbg !64
  %call5 = call i64 @toml_lex_is_ws(i64 %chr), !dbg !64
  %not.cmp = icmp eq i64 %call5, 0, !dbg !64
  %not = zext i1 %not.cmp to i64, !dbg !64
  %cond6 = trunc i64 %not to i1, !dbg !64
  br i1 %cond6, label %then, label %else, !dbg !64

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !65

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !66, !tbaa !6
  ret i64 %i7, !dbg !66

else:                                             ; preds = %while.body
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %add = add i64 %i8, 1, !dbg !67
  store i64 %add, ptr %i, align 8, !dbg !67, !tbaa !6
  br label %while.cond, !dbg !67
}

define i64 @toml_lex_strip_comment(i64 %0) !dbg !68 {
entry:
  %line = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %line, align 8, !dbg !65
  %line1 = load i64, ptr %line, align 8, !dbg !76, !tbaa !6
  %call = call i64 @len(i64 %line1), !dbg !76
  %n = alloca i64, align 8, !dbg !76
  store i64 %call, ptr %n, align 8, !dbg !76
    #dbg_declare(ptr %n, !70, !DIExpression(), !77)
  %eq = icmp eq i64 %call, 0, !dbg !76
  %eq.i64 = zext i1 %eq to i64, !dbg !76
  %cond = trunc i64 %eq.i64 to i1, !dbg !76
  br i1 %cond, label %then, label %else, !dbg !76

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %in_basic = alloca i64, align 8, !dbg !79
  store i64 0, ptr %in_basic, align 8, !dbg !79, !tbaa !6
    #dbg_declare(ptr %in_basic, !71, !DIExpression(), !80)
  %in_literal = alloca i64, align 8, !dbg !81
  store i64 0, ptr %in_literal, align 8, !dbg !81, !tbaa !6
    #dbg_declare(ptr %in_literal, !72, !DIExpression(), !82)
  %escape = alloca i64, align 8, !dbg !83
  store i64 0, ptr %escape, align 8, !dbg !83, !tbaa !6
    #dbg_declare(ptr %escape, !73, !DIExpression(), !84)
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85, !tbaa !6
    #dbg_declare(ptr %i, !74, !DIExpression(), !86)
  br label %while.cond, !dbg !87

while.cond:                                       ; preds = %merge10, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !87, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !87
  %lt.i64 = zext i1 %lt to i64, !dbg !87
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !87
  br i1 %cond3, label %while.body, label %while.end, !dbg !87

while.body:                                       ; preds = %while.cond
  %line4 = load i64, ptr %line, align 8, !dbg !88, !tbaa !6
  %i5 = load i64, ptr %i, align 8, !dbg !88, !tbaa !6
  %chr = call i64 @byte_at(i64 %line4, i64 %i5), !dbg !88
  %ch = alloca i64, align 8, !dbg !88
  store i64 %chr, ptr %ch, align 8, !dbg !88
    #dbg_declare(ptr %ch, !75, !DIExpression(), !89)
  %in_basic6 = load i64, ptr %in_basic, align 8, !dbg !88, !tbaa !6
  %cond7 = trunc i64 %in_basic6 to i1, !dbg !88
  br i1 %cond7, label %then8, label %else9, !dbg !88

while.end:                                        ; preds = %while.cond
  %line69 = load i64, ptr %line, align 8, !dbg !90, !tbaa !6
  %call70 = call i64 @toml_lex_trim(i64 %line69), !dbg !90
  ret i64 %call70, !dbg !90

then8:                                            ; preds = %while.body
  %escape11 = load i64, ptr %escape, align 8, !dbg !88, !tbaa !6
  %cond12 = trunc i64 %escape11 to i1, !dbg !88
  br i1 %cond12, label %then13, label %else14, !dbg !88

else9:                                            ; preds = %while.body
  %in_literal30 = load i64, ptr %in_literal, align 8, !dbg !91, !tbaa !6
  %cond31 = trunc i64 %in_literal30 to i1, !dbg !91
  br i1 %cond31, label %then32, label %else33, !dbg !91

merge10:                                          ; preds = %merge34, %merge15
  %ifval67 = phi i64 [ %ifval29, %merge15 ], [ %ifval66, %merge34 ], !dbg !92
  %i68 = load i64, ptr %i, align 8, !dbg !93, !tbaa !6
  %add = add i64 %i68, 1, !dbg !93
  store i64 %add, ptr %i, align 8, !dbg !93, !tbaa !6
  br label %while.cond, !dbg !93

then13:                                           ; preds = %then8
  store i64 0, ptr %escape, align 8, !dbg !94, !tbaa !6
  br label %merge15, !dbg !94

else14:                                           ; preds = %then8
  %eq16 = icmp eq i64 %chr, 92, !dbg !94
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !94
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !94
  br i1 %cond18, label %then19, label %else20, !dbg !94

merge15:                                          ; preds = %merge21, %then13
  %ifval29 = phi i64 [ 0, %then13 ], [ %ifval28, %merge21 ], !dbg !91
  br label %merge10, !dbg !91

then19:                                           ; preds = %else14
  store i64 1, ptr %escape, align 8, !dbg !95, !tbaa !6
  br label %merge21, !dbg !95

else20:                                           ; preds = %else14
  %eq22 = icmp eq i64 %chr, 34, !dbg !95
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !95
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !95
  br i1 %cond24, label %then25, label %else26, !dbg !95

merge21:                                          ; preds = %merge27, %then19
  %ifval28 = phi i64 [ 1, %then19 ], [ %ifval, %merge27 ], !dbg !91
  br label %merge15, !dbg !91

then25:                                           ; preds = %else20
  store i64 0, ptr %in_basic, align 8, !dbg !91, !tbaa !6
  br label %merge27, !dbg !91

else26:                                           ; preds = %else20
  br label %merge27, !dbg !91

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ 0, %then25 ], [ 0, %else26 ], !dbg !91
  br label %merge21, !dbg !91

then32:                                           ; preds = %else9
  %eq35 = icmp eq i64 %chr, 39, !dbg !91
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !91
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !91
  br i1 %cond37, label %then38, label %else39, !dbg !91

else33:                                           ; preds = %else9
  %eq42 = icmp eq i64 %chr, 35, !dbg !96
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !96
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !96
  br i1 %cond44, label %then45, label %else46, !dbg !96

merge34:                                          ; preds = %merge64, %merge40
  %ifval66 = phi i64 [ %ifval41, %merge40 ], [ %ifval65, %merge64 ], !dbg !92
  br label %merge10, !dbg !92

then38:                                           ; preds = %then32
  store i64 0, ptr %in_literal, align 8, !dbg !96, !tbaa !6
  br label %merge40, !dbg !96

else39:                                           ; preds = %then32
  br label %merge40, !dbg !96

merge40:                                          ; preds = %else39, %then38
  %ifval41 = phi i64 [ 0, %then38 ], [ 0, %else39 ], !dbg !96
  br label %merge34, !dbg !96

then45:                                           ; preds = %else33
  %line48 = load i64, ptr %line, align 8, !dbg !97, !tbaa !6
  %i49 = load i64, ptr %i, align 8, !dbg !97, !tbaa !6
  %call50 = call i64 @slice(i64 %line48, i64 0, i64 %i49), !dbg !97
  %call51 = call i64 @toml_lex_trim(i64 %call50), !dbg !97
  ret i64 %call51, !dbg !97

else46:                                           ; preds = %else33
  br label %merge47, !dbg !97

merge47:                                          ; preds = %else46
  %eq52 = icmp eq i64 %chr, 34, !dbg !97
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !97
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !97
  br i1 %cond54, label %then55, label %else56, !dbg !97

then55:                                           ; preds = %merge47
  store i64 1, ptr %in_basic, align 8, !dbg !98, !tbaa !6
  br label %merge57, !dbg !98

else56:                                           ; preds = %merge47
  br label %merge57, !dbg !98

merge57:                                          ; preds = %else56, %then55
  %ifval58 = phi i64 [ 1, %then55 ], [ 0, %else56 ], !dbg !98
  %eq59 = icmp eq i64 %chr, 39, !dbg !98
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !98
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !98
  br i1 %cond61, label %then62, label %else63, !dbg !98

then62:                                           ; preds = %merge57
  store i64 1, ptr %in_literal, align 8, !dbg !92, !tbaa !6
  br label %merge64, !dbg !92

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !92

merge64:                                          ; preds = %else63, %then62
  %ifval65 = phi i64 [ 1, %then62 ], [ 0, %else63 ], !dbg !92
  br label %merge34, !dbg !92
}

define i64 @toml_lex_parse_quoted(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !99 {
entry:
  %text = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %text, align 8, !dbg !90
  %start = alloca i64, align 8, !dbg !90
  store i64 %1, ptr %start, align 8, !dbg !90
  %line = alloca i64, align 8, !dbg !90
  store i64 %2, ptr %line, align 8, !dbg !90
  %col = alloca i64, align 8, !dbg !90
  store i64 %3, ptr %col, align 8, !dbg !90
  %text1 = load i64, ptr %text, align 8, !dbg !107, !tbaa !6
  %call = call i64 @len(i64 %text1), !dbg !107
  %n = alloca i64, align 8, !dbg !107
  store i64 %call, ptr %n, align 8, !dbg !107
    #dbg_declare(ptr %n, !101, !DIExpression(), !108)
  %start2 = load i64, ptr %start, align 8, !dbg !107, !tbaa !6
  %ge = icmp sge i64 %start2, %call, !dbg !107
  %ge.i64 = zext i1 %ge to i64, !dbg !107
  %cond = trunc i64 %ge.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  %line3 = load i64, ptr %line, align 8, !dbg !109, !tbaa !6
  %col4 = load i64, ptr %col, align 8, !dbg !109, !tbaa !6
  %call5 = call i64 @text_err(i64 %line3, i64 %col4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !109
  ret i64 %call5, !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %text6 = load i64, ptr %text, align 8, !dbg !110, !tbaa !6
  %start7 = load i64, ptr %start, align 8, !dbg !110, !tbaa !6
  %chr = call i64 @byte_at(i64 %text6, i64 %start7), !dbg !110
  %quote = alloca i64, align 8, !dbg !110
  store i64 %chr, ptr %quote, align 8, !dbg !110
    #dbg_declare(ptr %quote, !102, !DIExpression(), !111)
  %ne = icmp ne i64 %chr, 34, !dbg !110
  %ne.i64 = zext i1 %ne to i64, !dbg !110
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !110
  br i1 %cond8, label %then9, label %else10, !dbg !110

then9:                                            ; preds = %merge
  %ne12 = icmp ne i64 %chr, 39, !dbg !110
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !110
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !110
  br i1 %cond14, label %then15, label %else16, !dbg !110

else10:                                           ; preds = %merge
  br label %merge11, !dbg !112

merge11:                                          ; preds = %else10, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 0, %else10 ], !dbg !112
  %start21 = load i64, ptr %start, align 8, !dbg !112, !tbaa !6
  %add = add i64 %start21, 2, !dbg !112
  %lt = icmp slt i64 %add, %call, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond22 = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond22, label %then23, label %else24, !dbg !112

then15:                                           ; preds = %then9
  %line18 = load i64, ptr %line, align 8, !dbg !112, !tbaa !6
  %col19 = load i64, ptr %col, align 8, !dbg !112, !tbaa !6
  %call20 = call i64 @text_err(i64 %line18, i64 %col19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !112
  ret i64 %call20, !dbg !112

else16:                                           ; preds = %then9
  br label %merge17, !dbg !112

merge17:                                          ; preds = %else16
  br label %merge11, !dbg !112

then23:                                           ; preds = %merge11
  %text26 = load i64, ptr %text, align 8, !dbg !112, !tbaa !6
  %start27 = load i64, ptr %start, align 8, !dbg !112, !tbaa !6
  %add28 = add i64 %start27, 1, !dbg !112
  %chr29 = call i64 @byte_at(i64 %text26, i64 %add28), !dbg !112
  %eq = icmp eq i64 %chr29, %chr, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond30 = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond30, label %then31, label %else32, !dbg !112

else24:                                           ; preds = %merge11
  br label %merge25, !dbg !113

merge25:                                          ; preds = %else24, %merge33
  %ifval48 = phi i64 [ %ifval47, %merge33 ], [ 0, %else24 ], !dbg !113
  %out = alloca i64, align 8, !dbg !114
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !114, !tbaa !6
    #dbg_declare(ptr %out, !103, !DIExpression(), !115)
  %i = alloca i64, align 8, !dbg !116
  %start49 = load i64, ptr %start, align 8, !dbg !116, !tbaa !6
  %add50 = add i64 %start49, 1, !dbg !116
  store i64 %add50, ptr %i, align 8, !dbg !116, !tbaa !6
    #dbg_declare(ptr %i, !104, !DIExpression(), !117)
  br label %while.cond, !dbg !118

then31:                                           ; preds = %then23
  %text34 = load i64, ptr %text, align 8, !dbg !112, !tbaa !6
  %start35 = load i64, ptr %start, align 8, !dbg !112, !tbaa !6
  %add36 = add i64 %start35, 2, !dbg !112
  %chr37 = call i64 @byte_at(i64 %text34, i64 %add36), !dbg !112
  %eq38 = icmp eq i64 %chr37, %chr, !dbg !112
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !112
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !112
  br i1 %cond40, label %then41, label %else42, !dbg !112

else32:                                           ; preds = %then23
  br label %merge33, !dbg !113

merge33:                                          ; preds = %else32, %merge43
  %ifval47 = phi i64 [ 0, %merge43 ], [ 0, %else32 ], !dbg !113
  br label %merge25, !dbg !113

then41:                                           ; preds = %then31
  %line44 = load i64, ptr %line, align 8, !dbg !113, !tbaa !6
  %col45 = load i64, ptr %col, align 8, !dbg !113, !tbaa !6
  %call46 = call i64 @text_err(i64 %line44, i64 %col45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !113
  ret i64 %call46, !dbg !113

else42:                                           ; preds = %then31
  br label %merge43, !dbg !113

merge43:                                          ; preds = %else42
  br label %merge33, !dbg !113

while.cond:                                       ; preds = %merge63, %merge25
  %i51 = load i64, ptr %i, align 8, !dbg !118, !tbaa !6
  %lt52 = icmp slt i64 %i51, %call, !dbg !118
  %lt.i6453 = zext i1 %lt52 to i64, !dbg !118
  %cond54 = trunc i64 %lt.i6453 to i1, !dbg !118
  br i1 %cond54, label %while.body, label %while.end, !dbg !118

while.body:                                       ; preds = %while.cond
  %text55 = load i64, ptr %text, align 8, !dbg !119, !tbaa !6
  %i56 = load i64, ptr %i, align 8, !dbg !119, !tbaa !6
  %chr57 = call i64 @byte_at(i64 %text55, i64 %i56), !dbg !119
  %ch = alloca i64, align 8, !dbg !119
  store i64 %chr57, ptr %ch, align 8, !dbg !119
    #dbg_declare(ptr %ch, !105, !DIExpression(), !120)
  %eq58 = icmp eq i64 %chr, 34, !dbg !119
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !119
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !119
  br i1 %cond60, label %then61, label %else62, !dbg !119

while.end:                                        ; preds = %while.cond
  %line219 = load i64, ptr %line, align 8, !dbg !121, !tbaa !6
  %col220 = load i64, ptr %col, align 8, !dbg !121, !tbaa !6
  %call221 = call i64 @text_err(i64 %line219, i64 %col220, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !121
  ret i64 %call221, !dbg !121

then61:                                           ; preds = %while.body
  %eq64 = icmp eq i64 %chr57, 92, !dbg !119
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !119
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !119
  br i1 %cond66, label %then67, label %else68, !dbg !119

else62:                                           ; preds = %while.body
  %eq186 = icmp eq i64 %chr57, 39, !dbg !122
  %eq.i64187 = zext i1 %eq186 to i64, !dbg !122
  %cond188 = trunc i64 %eq.i64187 to i1, !dbg !122
  br i1 %cond188, label %then189, label %else190, !dbg !122

merge63:                                          ; preds = %merge201, %merge69
  %ifval218 = phi i64 [ %ifval185, %merge69 ], [ %add217, %merge201 ], !dbg !123
  br label %while.cond, !dbg !123

then67:                                           ; preds = %then61
  %i70 = load i64, ptr %i, align 8, !dbg !119, !tbaa !6
  %add71 = add i64 %i70, 1, !dbg !119
  %ge72 = icmp sge i64 %add71, %call, !dbg !119
  %ge.i6473 = zext i1 %ge72 to i64, !dbg !119
  %cond74 = trunc i64 %ge.i6473 to i1, !dbg !119
  br i1 %cond74, label %then75, label %else76, !dbg !119

else68:                                           ; preds = %then61
  %eq153 = icmp eq i64 %chr57, 34, !dbg !124
  %eq.i64154 = zext i1 %eq153 to i64, !dbg !124
  %cond155 = trunc i64 %eq.i64154 to i1, !dbg !124
  br i1 %cond155, label %then156, label %else157, !dbg !124

merge69:                                          ; preds = %merge158, %merge93
  %ifval185 = phi i64 [ %add152, %merge93 ], [ %add184, %merge158 ], !dbg !122
  br label %merge63, !dbg !122

then75:                                           ; preds = %then67
  %line78 = load i64, ptr %line, align 8, !dbg !125, !tbaa !6
  %col79 = load i64, ptr %col, align 8, !dbg !125, !tbaa !6
  %i80 = load i64, ptr %i, align 8, !dbg !125, !tbaa !6
  %add81 = add i64 %col79, %i80, !dbg !125
  %start82 = load i64, ptr %start, align 8, !dbg !125, !tbaa !6
  %sub = sub i64 %add81, %start82, !dbg !125
  %call83 = call i64 @text_err(i64 %line78, i64 %sub, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !125
  ret i64 %call83, !dbg !125

else76:                                           ; preds = %then67
  br label %merge77, !dbg !125

merge77:                                          ; preds = %else76
  %text84 = load i64, ptr %text, align 8, !dbg !126, !tbaa !6
  %i85 = load i64, ptr %i, align 8, !dbg !126, !tbaa !6
  %add86 = add i64 %i85, 1, !dbg !126
  %chr87 = call i64 @byte_at(i64 %text84, i64 %add86), !dbg !126
  %esc = alloca i64, align 8, !dbg !126
  store i64 %chr87, ptr %esc, align 8, !dbg !126
    #dbg_declare(ptr %esc, !106, !DIExpression(), !127)
  %eq88 = icmp eq i64 %chr87, 92, !dbg !126
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !126
  %cond90 = trunc i64 %eq.i6489 to i1, !dbg !126
  br i1 %cond90, label %then91, label %else92, !dbg !126

then91:                                           ; preds = %merge77
  %out94 = load i64, ptr %out, align 8, !dbg !128, !tbaa !6
  %text95 = load i64, ptr %text, align 8, !dbg !128, !tbaa !6
  %i96 = load i64, ptr %i, align 8, !dbg !128, !tbaa !6
  %add97 = add i64 %i96, 1, !dbg !128
  %i98 = load i64, ptr %i, align 8, !dbg !128, !tbaa !6
  %add99 = add i64 %i98, 2, !dbg !128
  %call100 = call i64 @slice(i64 %text95, i64 %add97, i64 %add99), !dbg !128
  %call101 = call i64 @scat(i64 %out94, i64 %call100), !dbg !128
  store i64 %call101, ptr %out, align 8, !dbg !128, !tbaa !6
  br label %merge93, !dbg !128

else92:                                           ; preds = %merge77
  %eq102 = icmp eq i64 %chr87, 34, !dbg !128
  %eq.i64103 = zext i1 %eq102 to i64, !dbg !128
  %cond104 = trunc i64 %eq.i64103 to i1, !dbg !128
  br i1 %cond104, label %then105, label %else106, !dbg !128

merge93:                                          ; preds = %merge107, %then91
  %ifval150 = phi i64 [ %call101, %then91 ], [ %ifval149, %merge107 ], !dbg !129
  %i151 = load i64, ptr %i, align 8, !dbg !124, !tbaa !6
  %add152 = add i64 %i151, 2, !dbg !124
  store i64 %add152, ptr %i, align 8, !dbg !124, !tbaa !6
  br label %merge69, !dbg !124

then105:                                          ; preds = %else92
  %out108 = load i64, ptr %out, align 8, !dbg !130, !tbaa !6
  %text109 = load i64, ptr %text, align 8, !dbg !130, !tbaa !6
  %i110 = load i64, ptr %i, align 8, !dbg !130, !tbaa !6
  %add111 = add i64 %i110, 1, !dbg !130
  %i112 = load i64, ptr %i, align 8, !dbg !130, !tbaa !6
  %add113 = add i64 %i112, 2, !dbg !130
  %call114 = call i64 @slice(i64 %text109, i64 %add111, i64 %add113), !dbg !130
  %call115 = call i64 @scat(i64 %out108, i64 %call114), !dbg !130
  store i64 %call115, ptr %out, align 8, !dbg !130, !tbaa !6
  br label %merge107, !dbg !130

else106:                                          ; preds = %else92
  %eq116 = icmp eq i64 %chr87, 110, !dbg !130
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !130
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !130
  br i1 %cond118, label %then119, label %else120, !dbg !130

merge107:                                         ; preds = %merge121, %then105
  %ifval149 = phi i64 [ %call115, %then105 ], [ %ifval148, %merge121 ], !dbg !129
  br label %merge93, !dbg !129

then119:                                          ; preds = %else106
  %out122 = load i64, ptr %out, align 8, !dbg !131, !tbaa !6
  %call123 = call i64 @scat(i64 %out122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !131
  store i64 %call123, ptr %out, align 8, !dbg !131, !tbaa !6
  br label %merge121, !dbg !131

else120:                                          ; preds = %else106
  %eq124 = icmp eq i64 %chr87, 116, !dbg !131
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !131
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !131
  br i1 %cond126, label %then127, label %else128, !dbg !131

merge121:                                         ; preds = %merge129, %then119
  %ifval148 = phi i64 [ %call123, %then119 ], [ %ifval147, %merge129 ], !dbg !129
  br label %merge107, !dbg !129

then127:                                          ; preds = %else120
  %out130 = load i64, ptr %out, align 8, !dbg !132, !tbaa !6
  %call131 = call i64 @scat(i64 %out130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !132
  store i64 %call131, ptr %out, align 8, !dbg !132, !tbaa !6
  br label %merge129, !dbg !132

else128:                                          ; preds = %else120
  %eq132 = icmp eq i64 %chr87, 114, !dbg !132
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !132
  %cond134 = trunc i64 %eq.i64133 to i1, !dbg !132
  br i1 %cond134, label %then135, label %else136, !dbg !132

merge129:                                         ; preds = %merge137, %then127
  %ifval147 = phi i64 [ %call131, %then127 ], [ %call139, %merge137 ], !dbg !129
  br label %merge121, !dbg !129

then135:                                          ; preds = %else128
  %out138 = load i64, ptr %out, align 8, !dbg !133, !tbaa !6
  %call139 = call i64 @scat(i64 %out138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !133
  store i64 %call139, ptr %out, align 8, !dbg !133, !tbaa !6
  br label %merge137, !dbg !133

else136:                                          ; preds = %else128
  %line140 = load i64, ptr %line, align 8, !dbg !129, !tbaa !6
  %col141 = load i64, ptr %col, align 8, !dbg !129, !tbaa !6
  %i142 = load i64, ptr %i, align 8, !dbg !129, !tbaa !6
  %add143 = add i64 %col141, %i142, !dbg !129
  %start144 = load i64, ptr %start, align 8, !dbg !129, !tbaa !6
  %sub145 = sub i64 %add143, %start144, !dbg !129
  %call146 = call i64 @text_err(i64 %line140, i64 %sub145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !129
  ret i64 %call146, !dbg !129

merge137:                                         ; preds = %then135
  br label %merge129, !dbg !129

then156:                                          ; preds = %else68
  %out159 = load i64, ptr %out, align 8, !dbg !134, !tbaa !6
  %i160 = load i64, ptr %i, align 8, !dbg !134, !tbaa !6
  %add161 = add i64 %i160, 1, !dbg !134
  %call162 = call i64 @text_ok(i64 %out159, i64 %add161), !dbg !134
  ret i64 %call162, !dbg !134

else157:                                          ; preds = %else68
  %eq163 = icmp eq i64 %chr57, 10, !dbg !134
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !134
  %cond165 = trunc i64 %eq.i64164 to i1, !dbg !134
  br i1 %cond165, label %then166, label %else167, !dbg !134

merge158:                                         ; preds = %merge168
  br label %merge69, !dbg !122

then166:                                          ; preds = %else157
  %line169 = load i64, ptr %line, align 8, !dbg !135, !tbaa !6
  %col170 = load i64, ptr %col, align 8, !dbg !135, !tbaa !6
  %i171 = load i64, ptr %i, align 8, !dbg !135, !tbaa !6
  %add172 = add i64 %col170, %i171, !dbg !135
  %start173 = load i64, ptr %start, align 8, !dbg !135, !tbaa !6
  %sub174 = sub i64 %add172, %start173, !dbg !135
  %call175 = call i64 @text_err(i64 %line169, i64 %sub174, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !135
  ret i64 %call175, !dbg !135

else167:                                          ; preds = %else157
  %out176 = load i64, ptr %out, align 8, !dbg !136, !tbaa !6
  %text177 = load i64, ptr %text, align 8, !dbg !136, !tbaa !6
  %i178 = load i64, ptr %i, align 8, !dbg !136, !tbaa !6
  %i179 = load i64, ptr %i, align 8, !dbg !136, !tbaa !6
  %add180 = add i64 %i179, 1, !dbg !136
  %call181 = call i64 @slice(i64 %text177, i64 %i178, i64 %add180), !dbg !136
  %call182 = call i64 @scat(i64 %out176, i64 %call181), !dbg !136
  store i64 %call182, ptr %out, align 8, !dbg !136, !tbaa !6
  %i183 = load i64, ptr %i, align 8, !dbg !122, !tbaa !6
  %add184 = add i64 %i183, 1, !dbg !122
  store i64 %add184, ptr %i, align 8, !dbg !122, !tbaa !6
  br label %merge168, !dbg !122

merge168:                                         ; preds = %else167
  br label %merge158, !dbg !122

then189:                                          ; preds = %else62
  %out192 = load i64, ptr %out, align 8, !dbg !137, !tbaa !6
  %i193 = load i64, ptr %i, align 8, !dbg !137, !tbaa !6
  %add194 = add i64 %i193, 1, !dbg !137
  %call195 = call i64 @text_ok(i64 %out192, i64 %add194), !dbg !137
  ret i64 %call195, !dbg !137

else190:                                          ; preds = %else62
  br label %merge191, !dbg !137

merge191:                                         ; preds = %else190
  %eq196 = icmp eq i64 %chr57, 10, !dbg !137
  %eq.i64197 = zext i1 %eq196 to i64, !dbg !137
  %cond198 = trunc i64 %eq.i64197 to i1, !dbg !137
  br i1 %cond198, label %then199, label %else200, !dbg !137

then199:                                          ; preds = %merge191
  %line202 = load i64, ptr %line, align 8, !dbg !138, !tbaa !6
  %col203 = load i64, ptr %col, align 8, !dbg !138, !tbaa !6
  %i204 = load i64, ptr %i, align 8, !dbg !138, !tbaa !6
  %add205 = add i64 %col203, %i204, !dbg !138
  %start206 = load i64, ptr %start, align 8, !dbg !138, !tbaa !6
  %sub207 = sub i64 %add205, %start206, !dbg !138
  %call208 = call i64 @text_err(i64 %line202, i64 %sub207, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !138
  ret i64 %call208, !dbg !138

else200:                                          ; preds = %merge191
  br label %merge201, !dbg !138

merge201:                                         ; preds = %else200
  %out209 = load i64, ptr %out, align 8, !dbg !139, !tbaa !6
  %text210 = load i64, ptr %text, align 8, !dbg !139, !tbaa !6
  %i211 = load i64, ptr %i, align 8, !dbg !139, !tbaa !6
  %i212 = load i64, ptr %i, align 8, !dbg !139, !tbaa !6
  %add213 = add i64 %i212, 1, !dbg !139
  %call214 = call i64 @slice(i64 %text210, i64 %i211, i64 %add213), !dbg !139
  %call215 = call i64 @scat(i64 %out209, i64 %call214), !dbg !139
  store i64 %call215, ptr %out, align 8, !dbg !139, !tbaa !6
  %i216 = load i64, ptr %i, align 8, !dbg !123, !tbaa !6
  %add217 = add i64 %i216, 1, !dbg !123
  store i64 %add217, ptr %i, align 8, !dbg !123, !tbaa !6
  br label %merge63, !dbg !123
}

define i64 @toml_lex_parse_key_atom(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !140 {
entry:
  %text = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %text, align 8, !dbg !121
  %start = alloca i64, align 8, !dbg !121
  store i64 %1, ptr %start, align 8, !dbg !121
  %line = alloca i64, align 8, !dbg !121
  store i64 %2, ptr %line, align 8, !dbg !121
  %col = alloca i64, align 8, !dbg !121
  store i64 %3, ptr %col, align 8, !dbg !121
  %text1 = load i64, ptr %text, align 8, !dbg !145, !tbaa !6
  %call = call i64 @len(i64 %text1), !dbg !145
  %n = alloca i64, align 8, !dbg !145
  store i64 %call, ptr %n, align 8, !dbg !145
    #dbg_declare(ptr %n, !142, !DIExpression(), !146)
  %start2 = load i64, ptr %start, align 8, !dbg !145, !tbaa !6
  %ge = icmp sge i64 %start2, %call, !dbg !145
  %ge.i64 = zext i1 %ge to i64, !dbg !145
  %cond = trunc i64 %ge.i64 to i1, !dbg !145
  br i1 %cond, label %then, label %else, !dbg !145

then:                                             ; preds = %entry
  %line3 = load i64, ptr %line, align 8, !dbg !147, !tbaa !6
  %col4 = load i64, ptr %col, align 8, !dbg !147, !tbaa !6
  %call5 = call i64 @text_err(i64 %line3, i64 %col4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !147
  ret i64 %call5, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %text6 = load i64, ptr %text, align 8, !dbg !148, !tbaa !6
  %start7 = load i64, ptr %start, align 8, !dbg !148, !tbaa !6
  %chr = call i64 @byte_at(i64 %text6, i64 %start7), !dbg !148
  %ch = alloca i64, align 8, !dbg !148
  store i64 %chr, ptr %ch, align 8, !dbg !148
    #dbg_declare(ptr %ch, !143, !DIExpression(), !149)
  %eq = icmp eq i64 %chr, 34, !dbg !148
  %eq.i64 = zext i1 %eq to i64, !dbg !148
  %or.l = trunc i64 %eq.i64 to i1, !dbg !148
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !148

or.rhs:                                           ; preds = %merge
  %eq8 = icmp eq i64 %chr, 39, !dbg !148
  %eq.i649 = zext i1 %eq8 to i64, !dbg !148
  br label %or.merge, !dbg !148

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i649, %or.rhs ], !dbg !148
  %cond10 = trunc i64 %or to i1, !dbg !148
  br i1 %cond10, label %then11, label %else12, !dbg !148

then11:                                           ; preds = %or.merge
  %text14 = load i64, ptr %text, align 8, !dbg !150, !tbaa !6
  %start15 = load i64, ptr %start, align 8, !dbg !150, !tbaa !6
  %line16 = load i64, ptr %line, align 8, !dbg !150, !tbaa !6
  %col17 = load i64, ptr %col, align 8, !dbg !150, !tbaa !6
  %call18 = call i64 @toml_lex_parse_quoted(i64 %text14, i64 %start15, i64 %line16, i64 %col17), !dbg !150
  ret i64 %call18, !dbg !150

else12:                                           ; preds = %or.merge
  br label %merge13, !dbg !150

merge13:                                          ; preds = %else12
  %call19 = call i64 @toml_lex_is_bare_key_char(i64 %chr), !dbg !150
  %not.cmp = icmp eq i64 %call19, 0, !dbg !150
  %not = zext i1 %not.cmp to i64, !dbg !150
  %cond20 = trunc i64 %not to i1, !dbg !150
  br i1 %cond20, label %then21, label %else22, !dbg !150

then21:                                           ; preds = %merge13
  %line24 = load i64, ptr %line, align 8, !dbg !151, !tbaa !6
  %col25 = load i64, ptr %col, align 8, !dbg !151, !tbaa !6
  %call26 = call i64 @text_err(i64 %line24, i64 %col25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !151
  ret i64 %call26, !dbg !151

else22:                                           ; preds = %merge13
  br label %merge23, !dbg !151

merge23:                                          ; preds = %else22
  %i = alloca i64, align 8, !dbg !152
  %start27 = load i64, ptr %start, align 8, !dbg !152, !tbaa !6
  store i64 %start27, ptr %i, align 8, !dbg !152, !tbaa !6
    #dbg_declare(ptr %i, !144, !DIExpression(), !153)
  br label %while.cond, !dbg !154

while.cond:                                       ; preds = %merge39, %merge23
  %i28 = load i64, ptr %i, align 8, !dbg !154, !tbaa !6
  %lt = icmp slt i64 %i28, %call, !dbg !154
  %lt.i64 = zext i1 %lt to i64, !dbg !154
  %cond29 = trunc i64 %lt.i64 to i1, !dbg !154
  br i1 %cond29, label %while.body, label %while.end, !dbg !154

while.body:                                       ; preds = %while.cond
  %text30 = load i64, ptr %text, align 8, !dbg !154, !tbaa !6
  %i31 = load i64, ptr %i, align 8, !dbg !154, !tbaa !6
  %chr32 = call i64 @byte_at(i64 %text30, i64 %i31), !dbg !154
  %call33 = call i64 @toml_lex_is_bare_key_char(i64 %chr32), !dbg !154
  %not.cmp34 = icmp eq i64 %call33, 0, !dbg !154
  %not35 = zext i1 %not.cmp34 to i64, !dbg !154
  %cond36 = trunc i64 %not35 to i1, !dbg !154
  br i1 %cond36, label %then37, label %else38, !dbg !154

while.end:                                        ; preds = %then37, %while.cond
  %text41 = load i64, ptr %text, align 8, !dbg !155, !tbaa !6
  %start42 = load i64, ptr %start, align 8, !dbg !155, !tbaa !6
  %i43 = load i64, ptr %i, align 8, !dbg !155, !tbaa !6
  %call44 = call i64 @slice(i64 %text41, i64 %start42, i64 %i43), !dbg !155
  %i45 = load i64, ptr %i, align 8, !dbg !155, !tbaa !6
  %call46 = call i64 @text_ok(i64 %call44, i64 %i45), !dbg !155
  ret i64 %call46, !dbg !155

then37:                                           ; preds = %while.body
  br label %while.end, !dbg !156

else38:                                           ; preds = %while.body
  br label %merge39, !dbg !156

merge39:                                          ; preds = %else38, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else38 ], !dbg !156
  %i40 = load i64, ptr %i, align 8, !dbg !157, !tbaa !6
  %add = add i64 %i40, 1, !dbg !157
  store i64 %add, ptr %i, align 8, !dbg !157, !tbaa !6
  br label %while.cond, !dbg !157

post.break:                                       ; No predecessors!
  br label %merge39, !dbg !156
}

define i64 @toml_lex_parse_key_path(i64 %0, i64 %1, i64 %2) !dbg !158 {
entry:
  %text = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %text, align 8, !dbg !155
  %line = alloca i64, align 8, !dbg !155
  store i64 %1, ptr %line, align 8, !dbg !155
  %base_col = alloca i64, align 8, !dbg !155
  store i64 %2, ptr %base_col, align 8, !dbg !155
  %text1 = load i64, ptr %text, align 8, !dbg !164, !tbaa !6
  %call = call i64 @len(i64 %text1), !dbg !164
  %n = alloca i64, align 8, !dbg !164
  store i64 %call, ptr %n, align 8, !dbg !164
    #dbg_declare(ptr %n, !160, !DIExpression(), !165)
  %pos = alloca i64, align 8, !dbg !166
  %text2 = load i64, ptr %text, align 8, !dbg !166, !tbaa !6
  %call3 = call i64 @toml_lex_first_non_ws(i64 %text2), !dbg !166
  store i64 %call3, ptr %pos, align 8, !dbg !166, !tbaa !6
    #dbg_declare(ptr %pos, !161, !DIExpression(), !167)
  %parts = alloca i64, align 8, !dbg !168
  %call4 = call i64 @List.new(), !dbg !168
  store i64 %call4, ptr %parts, align 8, !dbg !168, !tbaa !6
    #dbg_declare(ptr %parts, !162, !DIExpression(), !169)
  %pos5 = load i64, ptr %pos, align 8, !dbg !168, !tbaa !6
  %ge = icmp sge i64 %pos5, %call, !dbg !168
  %ge.i64 = zext i1 %ge to i64, !dbg !168
  %cond = trunc i64 %ge.i64 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %entry
  %line6 = load i64, ptr %line, align 8, !dbg !170, !tbaa !6
  %base_col7 = load i64, ptr %base_col, align 8, !dbg !170, !tbaa !6
  %call8 = call i64 @parts_err(i64 %line6, i64 %base_col7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !170
  ret i64 %call8, !dbg !170

else:                                             ; preds = %entry
  br label %merge, !dbg !170

merge:                                            ; preds = %else
  br label %while.cond, !dbg !171

while.cond:                                       ; preds = %merge99, %merge
  br i1 true, label %while.body, label %while.end, !dbg !171

while.body:                                       ; preds = %while.cond
  %text9 = load i64, ptr %text, align 8, !dbg !172, !tbaa !6
  %pos10 = load i64, ptr %pos, align 8, !dbg !172, !tbaa !6
  %line11 = load i64, ptr %line, align 8, !dbg !172, !tbaa !6
  %base_col12 = load i64, ptr %base_col, align 8, !dbg !172, !tbaa !6
  %pos13 = load i64, ptr %pos, align 8, !dbg !172, !tbaa !6
  %add = add i64 %base_col12, %pos13, !dbg !172
  %call14 = call i64 @toml_lex_parse_key_atom(i64 %text9, i64 %pos10, i64 %line11, i64 %add), !dbg !172
  %atom = alloca i64, align 8, !dbg !172
  store i64 %call14, ptr %atom, align 8, !dbg !172
    #dbg_declare(ptr %atom, !163, !DIExpression(), !173)
  %s.ptr = inttoptr i64 %call14 to ptr, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !172
  %ok = load i64, ptr %field, align 8, !dbg !172
  %not.cmp = icmp eq i64 %ok, 0, !dbg !172
  %not = zext i1 %not.cmp to i64, !dbg !172
  %cond15 = trunc i64 %not to i1, !dbg !172
  br i1 %cond15, label %then16, label %else17, !dbg !172

while.end:                                        ; preds = %while.cond
  %parts105 = load i64, ptr %parts, align 8, !dbg !174, !tbaa !6
  %pos106 = load i64, ptr %pos, align 8, !dbg !174, !tbaa !6
  %call107 = call i64 @parts_ok(i64 %parts105, i64 %pos106), !dbg !174
  ret i64 %call107, !dbg !174

then16:                                           ; preds = %while.body
  %s.ptr19 = inttoptr i64 %call14 to ptr, !dbg !175
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !175
  %err_line = load i64, ptr %field20, align 8, !dbg !175
  %s.ptr21 = inttoptr i64 %call14 to ptr, !dbg !175
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 4, !dbg !175
  %err_col = load i64, ptr %field22, align 8, !dbg !175
  %s.ptr23 = inttoptr i64 %call14 to ptr, !dbg !175
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !175
  %err_msg = load i64, ptr %field24, align 8, !dbg !175
  %call25 = call i64 @parts_err(i64 %err_line, i64 %err_col, i64 %err_msg), !dbg !175
  ret i64 %call25, !dbg !175

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !175

merge18:                                          ; preds = %else17
  %parts26 = load i64, ptr %parts, align 8, !dbg !175, !tbaa !6
  %s.ptr27 = inttoptr i64 %call14 to ptr, !dbg !175
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !175
  %value = load i64, ptr %field28, align 8, !dbg !175
  %call29 = call i64 @List.push(i64 %parts26, i64 %value), !dbg !175
  %s.ptr30 = inttoptr i64 %call14 to ptr, !dbg !176
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !176
  %end = load i64, ptr %field31, align 8, !dbg !176
  store i64 %end, ptr %pos, align 8, !dbg !176, !tbaa !6
  br label %while.cond32, !dbg !177

while.cond32:                                     ; preds = %merge45, %merge18
  %pos35 = load i64, ptr %pos, align 8, !dbg !177, !tbaa !6
  %lt = icmp slt i64 %pos35, %call, !dbg !177
  %lt.i64 = zext i1 %lt to i64, !dbg !177
  %cond36 = trunc i64 %lt.i64 to i1, !dbg !177
  br i1 %cond36, label %while.body33, label %while.end34, !dbg !177

while.body33:                                     ; preds = %while.cond32
  %text37 = load i64, ptr %text, align 8, !dbg !177, !tbaa !6
  %pos38 = load i64, ptr %pos, align 8, !dbg !177, !tbaa !6
  %chr = call i64 @byte_at(i64 %text37, i64 %pos38), !dbg !177
  %call39 = call i64 @toml_lex_is_ws(i64 %chr), !dbg !177
  %not.cmp40 = icmp eq i64 %call39, 0, !dbg !177
  %not41 = zext i1 %not.cmp40 to i64, !dbg !177
  %cond42 = trunc i64 %not41 to i1, !dbg !177
  br i1 %cond42, label %then43, label %else44, !dbg !177

while.end34:                                      ; preds = %then43, %while.cond32
  %pos48 = load i64, ptr %pos, align 8, !dbg !178, !tbaa !6
  %ge49 = icmp sge i64 %pos48, %call, !dbg !178
  %ge.i6450 = zext i1 %ge49 to i64, !dbg !178
  %cond51 = trunc i64 %ge.i6450 to i1, !dbg !178
  br i1 %cond51, label %then52, label %else53, !dbg !178

then43:                                           ; preds = %while.body33
  br label %while.end34, !dbg !179

else44:                                           ; preds = %while.body33
  br label %merge45, !dbg !179

merge45:                                          ; preds = %else44, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else44 ], !dbg !179
  %pos46 = load i64, ptr %pos, align 8, !dbg !178, !tbaa !6
  %add47 = add i64 %pos46, 1, !dbg !178
  store i64 %add47, ptr %pos, align 8, !dbg !178, !tbaa !6
  br label %while.cond32, !dbg !178

post.break:                                       ; No predecessors!
  br label %merge45, !dbg !179

then52:                                           ; preds = %while.end34
  %parts55 = load i64, ptr %parts, align 8, !dbg !180, !tbaa !6
  %pos56 = load i64, ptr %pos, align 8, !dbg !180, !tbaa !6
  %call57 = call i64 @parts_ok(i64 %parts55, i64 %pos56), !dbg !180
  ret i64 %call57, !dbg !180

else53:                                           ; preds = %while.end34
  br label %merge54, !dbg !180

merge54:                                          ; preds = %else53
  %text58 = load i64, ptr %text, align 8, !dbg !180, !tbaa !6
  %pos59 = load i64, ptr %pos, align 8, !dbg !180, !tbaa !6
  %chr60 = call i64 @byte_at(i64 %text58, i64 %pos59), !dbg !180
  %ne = icmp ne i64 %chr60, 46, !dbg !180
  %ne.i64 = zext i1 %ne to i64, !dbg !180
  %cond61 = trunc i64 %ne.i64 to i1, !dbg !180
  br i1 %cond61, label %then62, label %else63, !dbg !180

then62:                                           ; preds = %merge54
  %line65 = load i64, ptr %line, align 8, !dbg !181, !tbaa !6
  %base_col66 = load i64, ptr %base_col, align 8, !dbg !181, !tbaa !6
  %pos67 = load i64, ptr %pos, align 8, !dbg !181, !tbaa !6
  %add68 = add i64 %base_col66, %pos67, !dbg !181
  %call69 = call i64 @parts_err(i64 %line65, i64 %add68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !181
  ret i64 %call69, !dbg !181

else63:                                           ; preds = %merge54
  br label %merge64, !dbg !181

merge64:                                          ; preds = %else63
  %pos70 = load i64, ptr %pos, align 8, !dbg !182, !tbaa !6
  %add71 = add i64 %pos70, 1, !dbg !182
  store i64 %add71, ptr %pos, align 8, !dbg !182, !tbaa !6
  br label %while.cond72, !dbg !183

while.cond72:                                     ; preds = %merge88, %merge64
  %pos75 = load i64, ptr %pos, align 8, !dbg !183, !tbaa !6
  %lt76 = icmp slt i64 %pos75, %call, !dbg !183
  %lt.i6477 = zext i1 %lt76 to i64, !dbg !183
  %cond78 = trunc i64 %lt.i6477 to i1, !dbg !183
  br i1 %cond78, label %while.body73, label %while.end74, !dbg !183

while.body73:                                     ; preds = %while.cond72
  %text79 = load i64, ptr %text, align 8, !dbg !183, !tbaa !6
  %pos80 = load i64, ptr %pos, align 8, !dbg !183, !tbaa !6
  %chr81 = call i64 @byte_at(i64 %text79, i64 %pos80), !dbg !183
  %call82 = call i64 @toml_lex_is_ws(i64 %chr81), !dbg !183
  %not.cmp83 = icmp eq i64 %call82, 0, !dbg !183
  %not84 = zext i1 %not.cmp83 to i64, !dbg !183
  %cond85 = trunc i64 %not84 to i1, !dbg !183
  br i1 %cond85, label %then86, label %else87, !dbg !183

while.end74:                                      ; preds = %then86, %while.cond72
  %pos93 = load i64, ptr %pos, align 8, !dbg !184, !tbaa !6
  %ge94 = icmp sge i64 %pos93, %call, !dbg !184
  %ge.i6495 = zext i1 %ge94 to i64, !dbg !184
  %cond96 = trunc i64 %ge.i6495 to i1, !dbg !184
  br i1 %cond96, label %then97, label %else98, !dbg !184

then86:                                           ; preds = %while.body73
  br label %while.end74, !dbg !185

else87:                                           ; preds = %while.body73
  br label %merge88, !dbg !185

merge88:                                          ; preds = %else87, %post.break89
  %ifval90 = phi i64 [ 0, %post.break89 ], [ 0, %else87 ], !dbg !185
  %pos91 = load i64, ptr %pos, align 8, !dbg !184, !tbaa !6
  %add92 = add i64 %pos91, 1, !dbg !184
  store i64 %add92, ptr %pos, align 8, !dbg !184, !tbaa !6
  br label %while.cond72, !dbg !184

post.break89:                                     ; No predecessors!
  br label %merge88, !dbg !185

then97:                                           ; preds = %while.end74
  %line100 = load i64, ptr %line, align 8, !dbg !186, !tbaa !6
  %base_col101 = load i64, ptr %base_col, align 8, !dbg !186, !tbaa !6
  %pos102 = load i64, ptr %pos, align 8, !dbg !186, !tbaa !6
  %add103 = add i64 %base_col101, %pos102, !dbg !186
  %call104 = call i64 @parts_err(i64 %line100, i64 %add103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !186
  ret i64 %call104, !dbg !186

else98:                                           ; preds = %while.end74
  br label %merge99, !dbg !186

merge99:                                          ; preds = %else98
  br label %while.cond, !dbg !186
}

declare i64 @List.push(i64, i64)

define i64 @toml_lex_join_parts(i64 %0) !dbg !187 {
entry:
  %parts = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %parts, align 8, !dbg !174
  %parts1 = load i64, ptr %parts, align 8, !dbg !193, !tbaa !6
  %call = call i64 @List.len(i64 %parts1), !dbg !193
  %n = alloca i64, align 8, !dbg !193
  store i64 %call, ptr %n, align 8, !dbg !193
    #dbg_declare(ptr %n, !189, !DIExpression(), !194)
  %out = alloca i64, align 8, !dbg !195
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !195, !tbaa !6
    #dbg_declare(ptr %out, !190, !DIExpression(), !196)
  %i = alloca i64, align 8, !dbg !197
  store i64 0, ptr %i, align 8, !dbg !197, !tbaa !6
    #dbg_declare(ptr %i, !191, !DIExpression(), !198)
  br label %while.cond, !dbg !199

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !199, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !199
  %lt.i64 = zext i1 %lt to i64, !dbg !199
  %cond = trunc i64 %lt.i64 to i1, !dbg !199
  br i1 %cond, label %while.body, label %while.end, !dbg !199

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !199, !tbaa !6
  %gt = icmp sgt i64 %i3, 0, !dbg !199
  %gt.i64 = zext i1 %gt to i64, !dbg !199
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !199
  br i1 %cond4, label %then, label %else, !dbg !199

while.end:                                        ; preds = %while.cond
  %out12 = load i64, ptr %out, align 8, !dbg !200, !tbaa !6
  ret i64 %out12, !dbg !200

then:                                             ; preds = %while.body
  %out5 = load i64, ptr %out, align 8, !dbg !201, !tbaa !6
  %call6 = call i64 @scat(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !201
  store i64 %call6, ptr %out, align 8, !dbg !201, !tbaa !6
  br label %merge, !dbg !201

else:                                             ; preds = %while.body
  br label %merge, !dbg !201

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !201
  %parts7 = load i64, ptr %parts, align 8, !dbg !202, !tbaa !6
  %i8 = load i64, ptr %i, align 8, !dbg !202, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %parts7, i64 %i8), !dbg !202
  %part = alloca i64, align 8, !dbg !202
  store i64 %tget, ptr %part, align 8, !dbg !202
    #dbg_declare(ptr %part, !192, !DIExpression(), !203)
  %out9 = load i64, ptr %out, align 8, !dbg !204, !tbaa !6
  %call10 = call i64 @scat(i64 %out9, i64 %tget), !dbg !204
  store i64 %call10, ptr %out, align 8, !dbg !204, !tbaa !6
  %i11 = load i64, ptr %i, align 8, !dbg !205, !tbaa !6
  %add = add i64 %i11, 1, !dbg !205
  store i64 %add, ptr %i, align 8, !dbg !205, !tbaa !6
  br label %while.cond, !dbg !205
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @toml_lex_find_equals(i64 %0) !dbg !206 {
entry:
  %text = alloca i64, align 8, !dbg !200
  store i64 %0, ptr %text, align 8, !dbg !200
  %text1 = load i64, ptr %text, align 8, !dbg !216, !tbaa !6
  %call = call i64 @len(i64 %text1), !dbg !216
  %n = alloca i64, align 8, !dbg !216
  store i64 %call, ptr %n, align 8, !dbg !216
    #dbg_declare(ptr %n, !208, !DIExpression(), !217)
  %in_basic = alloca i64, align 8, !dbg !218
  store i64 0, ptr %in_basic, align 8, !dbg !218, !tbaa !6
    #dbg_declare(ptr %in_basic, !209, !DIExpression(), !219)
  %in_literal = alloca i64, align 8, !dbg !220
  store i64 0, ptr %in_literal, align 8, !dbg !220, !tbaa !6
    #dbg_declare(ptr %in_literal, !210, !DIExpression(), !221)
  %escape = alloca i64, align 8, !dbg !222
  store i64 0, ptr %escape, align 8, !dbg !222, !tbaa !6
    #dbg_declare(ptr %escape, !211, !DIExpression(), !223)
  %array_depth = alloca i64, align 8, !dbg !224
  store i64 0, ptr %array_depth, align 8, !dbg !224, !tbaa !6
    #dbg_declare(ptr %array_depth, !212, !DIExpression(), !225)
  %table_depth = alloca i64, align 8, !dbg !226
  store i64 0, ptr %table_depth, align 8, !dbg !226, !tbaa !6
    #dbg_declare(ptr %table_depth, !213, !DIExpression(), !227)
  %i = alloca i64, align 8, !dbg !228
  store i64 0, ptr %i, align 8, !dbg !228, !tbaa !6
    #dbg_declare(ptr %i, !214, !DIExpression(), !229)
  br label %while.cond, !dbg !230

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !230, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !230
  %lt.i64 = zext i1 %lt to i64, !dbg !230
  %cond = trunc i64 %lt.i64 to i1, !dbg !230
  br i1 %cond, label %while.body, label %while.end, !dbg !230

while.body:                                       ; preds = %while.cond
  %text3 = load i64, ptr %text, align 8, !dbg !231, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !231, !tbaa !6
  %chr = call i64 @byte_at(i64 %text3, i64 %i4), !dbg !231
  %ch = alloca i64, align 8, !dbg !231
  store i64 %chr, ptr %ch, align 8, !dbg !231
    #dbg_declare(ptr %ch, !215, !DIExpression(), !232)
  %in_basic5 = load i64, ptr %in_basic, align 8, !dbg !231, !tbaa !6
  %cond6 = trunc i64 %in_basic5 to i1, !dbg !231
  br i1 %cond6, label %then, label %else, !dbg !231

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !233

then:                                             ; preds = %while.body
  %escape7 = load i64, ptr %escape, align 8, !dbg !231, !tbaa !6
  %cond8 = trunc i64 %escape7 to i1, !dbg !231
  br i1 %cond8, label %then9, label %else10, !dbg !231

else:                                             ; preds = %while.body
  %in_literal24 = load i64, ptr %in_literal, align 8, !dbg !234, !tbaa !6
  %cond25 = trunc i64 %in_literal24 to i1, !dbg !234
  br i1 %cond25, label %then26, label %else27, !dbg !234

merge:                                            ; preds = %merge28, %merge11
  %ifval122 = phi i64 [ %ifval23, %merge11 ], [ %ifval121, %merge28 ], !dbg !235
  %i123 = load i64, ptr %i, align 8, !dbg !236, !tbaa !6
  %add124 = add i64 %i123, 1, !dbg !236
  store i64 %add124, ptr %i, align 8, !dbg !236, !tbaa !6
  br label %while.cond, !dbg !236

then9:                                            ; preds = %then
  store i64 0, ptr %escape, align 8, !dbg !237, !tbaa !6
  br label %merge11, !dbg !237

else10:                                           ; preds = %then
  %eq = icmp eq i64 %chr, 92, !dbg !237
  %eq.i64 = zext i1 %eq to i64, !dbg !237
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !237
  br i1 %cond12, label %then13, label %else14, !dbg !237

merge11:                                          ; preds = %merge15, %then9
  %ifval23 = phi i64 [ 0, %then9 ], [ %ifval22, %merge15 ], !dbg !234
  br label %merge, !dbg !234

then13:                                           ; preds = %else10
  store i64 1, ptr %escape, align 8, !dbg !238, !tbaa !6
  br label %merge15, !dbg !238

else14:                                           ; preds = %else10
  %eq16 = icmp eq i64 %chr, 34, !dbg !238
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !238
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !238
  br i1 %cond18, label %then19, label %else20, !dbg !238

merge15:                                          ; preds = %merge21, %then13
  %ifval22 = phi i64 [ 1, %then13 ], [ %ifval, %merge21 ], !dbg !234
  br label %merge11, !dbg !234

then19:                                           ; preds = %else14
  store i64 0, ptr %in_basic, align 8, !dbg !234, !tbaa !6
  br label %merge21, !dbg !234

else20:                                           ; preds = %else14
  br label %merge21, !dbg !234

merge21:                                          ; preds = %else20, %then19
  %ifval = phi i64 [ 0, %then19 ], [ 0, %else20 ], !dbg !234
  br label %merge15, !dbg !234

then26:                                           ; preds = %else
  %eq29 = icmp eq i64 %chr, 39, !dbg !234
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !234
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !234
  br i1 %cond31, label %then32, label %else33, !dbg !234

else27:                                           ; preds = %else
  %eq36 = icmp eq i64 %chr, 34, !dbg !239
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !239
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !239
  br i1 %cond38, label %then39, label %else40, !dbg !239

merge28:                                          ; preds = %merge41, %merge34
  %ifval121 = phi i64 [ %ifval35, %merge34 ], [ %ifval120, %merge41 ], !dbg !235
  br label %merge, !dbg !235

then32:                                           ; preds = %then26
  store i64 0, ptr %in_literal, align 8, !dbg !239, !tbaa !6
  br label %merge34, !dbg !239

else33:                                           ; preds = %then26
  br label %merge34, !dbg !239

merge34:                                          ; preds = %else33, %then32
  %ifval35 = phi i64 [ 0, %then32 ], [ 0, %else33 ], !dbg !239
  br label %merge28, !dbg !239

then39:                                           ; preds = %else27
  store i64 1, ptr %in_basic, align 8, !dbg !240, !tbaa !6
  br label %merge41, !dbg !240

else40:                                           ; preds = %else27
  %eq42 = icmp eq i64 %chr, 39, !dbg !240
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !240
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !240
  br i1 %cond44, label %then45, label %else46, !dbg !240

merge41:                                          ; preds = %merge47, %then39
  %ifval120 = phi i64 [ 1, %then39 ], [ %ifval119, %merge47 ], !dbg !235
  br label %merge28, !dbg !235

then45:                                           ; preds = %else40
  store i64 1, ptr %in_literal, align 8, !dbg !241, !tbaa !6
  br label %merge47, !dbg !241

else46:                                           ; preds = %else40
  %eq48 = icmp eq i64 %chr, 91, !dbg !241
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !241
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !241
  br i1 %cond50, label %then51, label %else52, !dbg !241

merge47:                                          ; preds = %merge53, %then45
  %ifval119 = phi i64 [ 1, %then45 ], [ %ifval118, %merge53 ], !dbg !235
  br label %merge41, !dbg !235

then51:                                           ; preds = %else46
  %array_depth54 = load i64, ptr %array_depth, align 8, !dbg !242, !tbaa !6
  %add = add i64 %array_depth54, 1, !dbg !242
  store i64 %add, ptr %array_depth, align 8, !dbg !242, !tbaa !6
  br label %merge53, !dbg !242

else52:                                           ; preds = %else46
  %eq55 = icmp eq i64 %chr, 93, !dbg !242
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !242
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !242
  br i1 %cond57, label %then58, label %else59, !dbg !242

merge53:                                          ; preds = %merge60, %then51
  %ifval118 = phi i64 [ %add, %then51 ], [ %ifval117, %merge60 ], !dbg !235
  br label %merge47, !dbg !235

then58:                                           ; preds = %else52
  %array_depth61 = load i64, ptr %array_depth, align 8, !dbg !242, !tbaa !6
  %gt = icmp sgt i64 %array_depth61, 0, !dbg !242
  %gt.i64 = zext i1 %gt to i64, !dbg !242
  %cond62 = trunc i64 %gt.i64 to i1, !dbg !242
  br i1 %cond62, label %then63, label %else64, !dbg !242

else59:                                           ; preds = %else52
  %eq68 = icmp eq i64 %chr, 123, !dbg !243
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !243
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !243
  br i1 %cond70, label %then71, label %else72, !dbg !243

merge60:                                          ; preds = %merge73, %merge65
  %ifval117 = phi i64 [ %ifval67, %merge65 ], [ %ifval116, %merge73 ], !dbg !235
  br label %merge53, !dbg !235

then63:                                           ; preds = %then58
  %array_depth66 = load i64, ptr %array_depth, align 8, !dbg !243, !tbaa !6
  %sub = sub i64 %array_depth66, 1, !dbg !243
  store i64 %sub, ptr %array_depth, align 8, !dbg !243, !tbaa !6
  br label %merge65, !dbg !243

else64:                                           ; preds = %then58
  br label %merge65, !dbg !243

merge65:                                          ; preds = %else64, %then63
  %ifval67 = phi i64 [ %sub, %then63 ], [ 0, %else64 ], !dbg !243
  br label %merge60, !dbg !243

then71:                                           ; preds = %else59
  %table_depth74 = load i64, ptr %table_depth, align 8, !dbg !244, !tbaa !6
  %add75 = add i64 %table_depth74, 1, !dbg !244
  store i64 %add75, ptr %table_depth, align 8, !dbg !244, !tbaa !6
  br label %merge73, !dbg !244

else72:                                           ; preds = %else59
  %eq76 = icmp eq i64 %chr, 125, !dbg !244
  %eq.i6477 = zext i1 %eq76 to i64, !dbg !244
  %cond78 = trunc i64 %eq.i6477 to i1, !dbg !244
  br i1 %cond78, label %then79, label %else80, !dbg !244

merge73:                                          ; preds = %merge81, %then71
  %ifval116 = phi i64 [ %add75, %then71 ], [ %ifval115, %merge81 ], !dbg !235
  br label %merge60, !dbg !235

then79:                                           ; preds = %else72
  %table_depth82 = load i64, ptr %table_depth, align 8, !dbg !244, !tbaa !6
  %gt83 = icmp sgt i64 %table_depth82, 0, !dbg !244
  %gt.i6484 = zext i1 %gt83 to i64, !dbg !244
  %cond85 = trunc i64 %gt.i6484 to i1, !dbg !244
  br i1 %cond85, label %then86, label %else87, !dbg !244

else80:                                           ; preds = %else72
  %eq92 = icmp eq i64 %chr, 61, !dbg !245
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !245
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !245
  br i1 %cond94, label %then95, label %else96, !dbg !245

merge81:                                          ; preds = %merge97, %merge88
  %ifval115 = phi i64 [ %ifval91, %merge88 ], [ %ifval114, %merge97 ], !dbg !235
  br label %merge73, !dbg !235

then86:                                           ; preds = %then79
  %table_depth89 = load i64, ptr %table_depth, align 8, !dbg !245, !tbaa !6
  %sub90 = sub i64 %table_depth89, 1, !dbg !245
  store i64 %sub90, ptr %table_depth, align 8, !dbg !245, !tbaa !6
  br label %merge88, !dbg !245

else87:                                           ; preds = %then79
  br label %merge88, !dbg !245

merge88:                                          ; preds = %else87, %then86
  %ifval91 = phi i64 [ %sub90, %then86 ], [ 0, %else87 ], !dbg !245
  br label %merge81, !dbg !245

then95:                                           ; preds = %else80
  %array_depth98 = load i64, ptr %array_depth, align 8, !dbg !245, !tbaa !6
  %eq99 = icmp eq i64 %array_depth98, 0, !dbg !245
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !245
  %cond101 = trunc i64 %eq.i64100 to i1, !dbg !245
  br i1 %cond101, label %then102, label %else103, !dbg !245

else96:                                           ; preds = %else80
  br label %merge97, !dbg !235

merge97:                                          ; preds = %else96, %merge104
  %ifval114 = phi i64 [ %ifval113, %merge104 ], [ 0, %else96 ], !dbg !235
  br label %merge81, !dbg !235

then102:                                          ; preds = %then95
  %table_depth105 = load i64, ptr %table_depth, align 8, !dbg !245, !tbaa !6
  %eq106 = icmp eq i64 %table_depth105, 0, !dbg !245
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !245
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !245
  br i1 %cond108, label %then109, label %else110, !dbg !245

else103:                                          ; preds = %then95
  br label %merge104, !dbg !235

merge104:                                         ; preds = %else103, %merge111
  %ifval113 = phi i64 [ 0, %merge111 ], [ 0, %else103 ], !dbg !235
  br label %merge97, !dbg !235

then109:                                          ; preds = %then102
  %i112 = load i64, ptr %i, align 8, !dbg !235, !tbaa !6
  ret i64 %i112, !dbg !235

else110:                                          ; preds = %then102
  br label %merge111, !dbg !235

merge111:                                         ; preds = %else110
  br label %merge104, !dbg !235
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/toml_lex.vl", directory: ".")
!2 = distinct !DISubprogram(name: "text_ok", linkageName: "text_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 39, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "text_err", linkageName: "text_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 43, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "parts_ok", linkageName: "parts_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 47, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "parts_err", linkageName: "parts_err", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 51, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 54, column: 40, scope: !16)
!18 = distinct !DISubprogram(name: "toml_lex_is_ws", linkageName: "toml_lex_is_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 59, column: 18, scope: !18)
!20 = !DILocation(line: 60, column: 17, scope: !18)
!21 = !DILocation(line: 61, column: 5, scope: !18)
!22 = distinct !DISubprogram(name: "toml_lex_is_digit", linkageName: "toml_lex_is_digit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 66, column: 22, scope: !22)
!24 = !DILocation(line: 68, column: 5, scope: !22)
!25 = distinct !DISubprogram(name: "toml_lex_is_alpha", linkageName: "toml_lex_is_alpha", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 73, column: 22, scope: !25)
!27 = !DILocation(line: 76, column: 23, scope: !25)
!28 = !DILocation(line: 78, column: 5, scope: !25)
!29 = distinct !DISubprogram(name: "toml_lex_is_bare_key_char", linkageName: "toml_lex_is_bare_key_char", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 82, column: 31, scope: !29)
!31 = !DILocation(line: 83, column: 31, scope: !29)
!32 = !DILocation(line: 84, column: 18, scope: !29)
!33 = !DILocation(line: 85, column: 18, scope: !29)
!34 = !DILocation(line: 86, column: 5, scope: !29)
!35 = distinct !DISubprogram(name: "toml_lex_trim", linkageName: "toml_lex_trim", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !39, !40}
!37 = !DILocalVariable(name: "n", scope: !35, file: !1, line: 92, type: !38)
!38 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!39 = !DILocalVariable(name: "start", scope: !35, file: !1, line: 94, type: !38)
!40 = !DILocalVariable(name: "end", scope: !35, file: !1, line: 100, type: !38)
!41 = !DILocation(line: 92, column: 5, scope: !35)
!42 = !DILocation(line: 92, scope: !35)
!43 = !DILocation(line: 93, column: 17, scope: !35)
!44 = !DILocation(line: 94, column: 5, scope: !35)
!45 = !DILocation(line: 94, scope: !35)
!46 = !DILocation(line: 95, column: 5, scope: !35)
!47 = !DILocation(line: 97, column: 15, scope: !35)
!48 = !DILocation(line: 96, column: 46, scope: !35)
!49 = !DILocation(line: 99, column: 21, scope: !35)
!50 = !DILocation(line: 100, column: 5, scope: !35)
!51 = !DILocation(line: 100, scope: !35)
!52 = !DILocation(line: 101, column: 5, scope: !35)
!53 = !DILocation(line: 105, column: 5, scope: !35)
!54 = !DILocation(line: 102, column: 44, scope: !35)
!55 = !DILocation(line: 103, column: 13, scope: !35)
!56 = distinct !DISubprogram(name: "toml_lex_first_non_ws", linkageName: "toml_lex_first_non_ws", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59}
!58 = !DILocalVariable(name: "n", scope: !56, file: !1, line: 109, type: !38)
!59 = !DILocalVariable(name: "i", scope: !56, file: !1, line: 110, type: !38)
!60 = !DILocation(line: 109, column: 5, scope: !56)
!61 = !DILocation(line: 109, scope: !56)
!62 = !DILocation(line: 110, column: 5, scope: !56)
!63 = !DILocation(line: 110, scope: !56)
!64 = !DILocation(line: 111, column: 5, scope: !56)
!65 = !DILocation(line: 115, column: 5, scope: !56)
!66 = !DILocation(line: 112, column: 42, scope: !56)
!67 = !DILocation(line: 113, column: 11, scope: !56)
!68 = distinct !DISubprogram(name: "toml_lex_strip_comment", linkageName: "toml_lex_strip_comment", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70, !71, !72, !73, !74, !75}
!70 = !DILocalVariable(name: "n", scope: !68, file: !1, line: 120, type: !38)
!71 = !DILocalVariable(name: "in_basic", scope: !68, file: !1, line: 122, type: !38)
!72 = !DILocalVariable(name: "in_literal", scope: !68, file: !1, line: 123, type: !38)
!73 = !DILocalVariable(name: "escape", scope: !68, file: !1, line: 124, type: !38)
!74 = !DILocalVariable(name: "i", scope: !68, file: !1, line: 125, type: !38)
!75 = !DILocalVariable(name: "ch", scope: !68, file: !1, line: 127, type: !38)
!76 = !DILocation(line: 120, column: 5, scope: !68)
!77 = !DILocation(line: 120, scope: !68)
!78 = !DILocation(line: 121, column: 17, scope: !68)
!79 = !DILocation(line: 122, column: 5, scope: !68)
!80 = !DILocation(line: 122, scope: !68)
!81 = !DILocation(line: 123, column: 5, scope: !68)
!82 = !DILocation(line: 123, scope: !68)
!83 = !DILocation(line: 124, column: 5, scope: !68)
!84 = !DILocation(line: 124, scope: !68)
!85 = !DILocation(line: 125, column: 5, scope: !68)
!86 = !DILocation(line: 125, scope: !68)
!87 = !DILocation(line: 126, column: 5, scope: !68)
!88 = !DILocation(line: 127, column: 9, scope: !68)
!89 = !DILocation(line: 127, scope: !68)
!90 = !DILocation(line: 145, column: 5, scope: !68)
!91 = !DILocation(line: 134, column: 26, scope: !68)
!92 = !DILocation(line: 141, column: 38, scope: !68)
!93 = !DILocation(line: 143, column: 11, scope: !68)
!94 = !DILocation(line: 130, column: 24, scope: !68)
!95 = !DILocation(line: 132, column: 24, scope: !68)
!96 = !DILocation(line: 137, column: 38, scope: !68)
!97 = !DILocation(line: 139, column: 27, scope: !68)
!98 = !DILocation(line: 140, column: 36, scope: !68)
!99 = distinct !DISubprogram(name: "toml_lex_parse_quoted", linkageName: "toml_lex_parse_quoted", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103, !104, !105, !106}
!101 = !DILocalVariable(name: "n", scope: !99, file: !1, line: 151, type: !38)
!102 = !DILocalVariable(name: "quote", scope: !99, file: !1, line: 153, type: !38)
!103 = !DILocalVariable(name: "out", scope: !99, file: !1, line: 164, type: !38)
!104 = !DILocalVariable(name: "i", scope: !99, file: !1, line: 165, type: !38)
!105 = !DILocalVariable(name: "ch", scope: !99, file: !1, line: 167, type: !38)
!106 = !DILocalVariable(name: "esc", scope: !99, file: !1, line: 171, type: !38)
!107 = !DILocation(line: 151, column: 5, scope: !99)
!108 = !DILocation(line: 151, scope: !99)
!109 = !DILocation(line: 152, column: 21, scope: !99)
!110 = !DILocation(line: 153, column: 5, scope: !99)
!111 = !DILocation(line: 153, scope: !99)
!112 = !DILocation(line: 155, column: 26, scope: !99)
!113 = !DILocation(line: 160, column: 17, scope: !99)
!114 = !DILocation(line: 164, column: 5, scope: !99)
!115 = !DILocation(line: 164, scope: !99)
!116 = !DILocation(line: 165, column: 5, scope: !99)
!117 = !DILocation(line: 165, scope: !99)
!118 = !DILocation(line: 166, column: 5, scope: !99)
!119 = !DILocation(line: 167, column: 9, scope: !99)
!120 = !DILocation(line: 167, scope: !99)
!121 = !DILocation(line: 201, column: 5, scope: !99)
!122 = !DILocation(line: 192, column: 19, scope: !99)
!123 = !DILocation(line: 198, column: 15, scope: !99)
!124 = !DILocation(line: 185, column: 19, scope: !99)
!125 = !DILocation(line: 170, column: 33, scope: !99)
!126 = !DILocation(line: 171, column: 17, scope: !99)
!127 = !DILocation(line: 171, scope: !99)
!128 = !DILocation(line: 173, column: 25, scope: !99)
!129 = !DILocation(line: 183, column: 21, scope: !99)
!130 = !DILocation(line: 175, column: 25, scope: !99)
!131 = !DILocation(line: 177, column: 25, scope: !99)
!132 = !DILocation(line: 179, column: 25, scope: !99)
!133 = !DILocation(line: 181, column: 25, scope: !99)
!134 = !DILocation(line: 187, column: 17, scope: !99)
!135 = !DILocation(line: 189, column: 17, scope: !99)
!136 = !DILocation(line: 191, column: 21, scope: !99)
!137 = !DILocation(line: 195, column: 27, scope: !99)
!138 = !DILocation(line: 196, column: 27, scope: !99)
!139 = !DILocation(line: 197, column: 17, scope: !99)
!140 = distinct !DISubprogram(name: "toml_lex_parse_key_atom", linkageName: "toml_lex_parse_key_atom", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !141)
!141 = !{!142, !143, !144}
!142 = !DILocalVariable(name: "n", scope: !140, file: !1, line: 205, type: !38)
!143 = !DILocalVariable(name: "ch", scope: !140, file: !1, line: 207, type: !38)
!144 = !DILocalVariable(name: "i", scope: !140, file: !1, line: 210, type: !38)
!145 = !DILocation(line: 205, column: 5, scope: !140)
!146 = !DILocation(line: 205, scope: !140)
!147 = !DILocation(line: 206, column: 21, scope: !140)
!148 = !DILocation(line: 207, column: 5, scope: !140)
!149 = !DILocation(line: 207, scope: !140)
!150 = !DILocation(line: 208, column: 31, scope: !140)
!151 = !DILocation(line: 209, column: 44, scope: !140)
!152 = !DILocation(line: 210, column: 5, scope: !140)
!153 = !DILocation(line: 210, scope: !140)
!154 = !DILocation(line: 211, column: 5, scope: !140)
!155 = !DILocation(line: 215, column: 5, scope: !140)
!156 = !DILocation(line: 212, column: 53, scope: !140)
!157 = !DILocation(line: 213, column: 11, scope: !140)
!158 = distinct !DISubprogram(name: "toml_lex_parse_key_path", linkageName: "toml_lex_parse_key_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !159)
!159 = !{!160, !161, !162, !163}
!160 = !DILocalVariable(name: "n", scope: !158, file: !1, line: 220, type: !38)
!161 = !DILocalVariable(name: "pos", scope: !158, file: !1, line: 221, type: !38)
!162 = !DILocalVariable(name: "parts", scope: !158, file: !1, line: 222, type: !38)
!163 = !DILocalVariable(name: "atom", scope: !158, file: !1, line: 225, type: !38)
!164 = !DILocation(line: 220, column: 5, scope: !158)
!165 = !DILocation(line: 220, scope: !158)
!166 = !DILocation(line: 221, column: 5, scope: !158)
!167 = !DILocation(line: 221, scope: !158)
!168 = !DILocation(line: 222, column: 5, scope: !158)
!169 = !DILocation(line: 222, scope: !158)
!170 = !DILocation(line: 223, column: 19, scope: !158)
!171 = !DILocation(line: 224, column: 5, scope: !158)
!172 = !DILocation(line: 225, column: 9, scope: !158)
!173 = !DILocation(line: 225, scope: !158)
!174 = !DILocation(line: 244, column: 5, scope: !158)
!175 = !DILocation(line: 226, column: 26, scope: !158)
!176 = !DILocation(line: 228, column: 13, scope: !158)
!177 = !DILocation(line: 229, column: 9, scope: !158)
!178 = !DILocation(line: 231, column: 17, scope: !158)
!179 = !DILocation(line: 230, column: 48, scope: !158)
!180 = !DILocation(line: 233, column: 23, scope: !158)
!181 = !DILocation(line: 235, column: 13, scope: !158)
!182 = !DILocation(line: 237, column: 13, scope: !158)
!183 = !DILocation(line: 238, column: 9, scope: !158)
!184 = !DILocation(line: 240, column: 17, scope: !158)
!185 = !DILocation(line: 239, column: 48, scope: !158)
!186 = !DILocation(line: 242, column: 23, scope: !158)
!187 = distinct !DISubprogram(name: "toml_lex_join_parts", linkageName: "toml_lex_join_parts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189, !190, !191, !192}
!189 = !DILocalVariable(name: "n", scope: !187, file: !1, line: 248, type: !38)
!190 = !DILocalVariable(name: "out", scope: !187, file: !1, line: 249, type: !38)
!191 = !DILocalVariable(name: "i", scope: !187, file: !1, line: 250, type: !38)
!192 = !DILocalVariable(name: "part", scope: !187, file: !1, line: 253, type: !38)
!193 = !DILocation(line: 248, column: 5, scope: !187)
!194 = !DILocation(line: 248, scope: !187)
!195 = !DILocation(line: 249, column: 5, scope: !187)
!196 = !DILocation(line: 249, scope: !187)
!197 = !DILocation(line: 250, column: 5, scope: !187)
!198 = !DILocation(line: 250, scope: !187)
!199 = !DILocation(line: 251, column: 5, scope: !187)
!200 = !DILocation(line: 257, column: 5, scope: !187)
!201 = !DILocation(line: 252, column: 24, scope: !187)
!202 = !DILocation(line: 253, column: 9, scope: !187)
!203 = !DILocation(line: 253, scope: !187)
!204 = !DILocation(line: 254, column: 13, scope: !187)
!205 = !DILocation(line: 255, column: 11, scope: !187)
!206 = distinct !DISubprogram(name: "toml_lex_find_equals", linkageName: "toml_lex_find_equals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209, !210, !211, !212, !213, !214, !215}
!208 = !DILocalVariable(name: "n", scope: !206, file: !1, line: 262, type: !38)
!209 = !DILocalVariable(name: "in_basic", scope: !206, file: !1, line: 263, type: !38)
!210 = !DILocalVariable(name: "in_literal", scope: !206, file: !1, line: 264, type: !38)
!211 = !DILocalVariable(name: "escape", scope: !206, file: !1, line: 265, type: !38)
!212 = !DILocalVariable(name: "array_depth", scope: !206, file: !1, line: 266, type: !38)
!213 = !DILocalVariable(name: "table_depth", scope: !206, file: !1, line: 267, type: !38)
!214 = !DILocalVariable(name: "i", scope: !206, file: !1, line: 268, type: !38)
!215 = !DILocalVariable(name: "ch", scope: !206, file: !1, line: 270, type: !38)
!216 = !DILocation(line: 262, column: 5, scope: !206)
!217 = !DILocation(line: 262, scope: !206)
!218 = !DILocation(line: 263, column: 5, scope: !206)
!219 = !DILocation(line: 263, scope: !206)
!220 = !DILocation(line: 264, column: 5, scope: !206)
!221 = !DILocation(line: 264, scope: !206)
!222 = !DILocation(line: 265, column: 5, scope: !206)
!223 = !DILocation(line: 265, scope: !206)
!224 = !DILocation(line: 266, column: 5, scope: !206)
!225 = !DILocation(line: 266, scope: !206)
!226 = !DILocation(line: 267, column: 5, scope: !206)
!227 = !DILocation(line: 267, scope: !206)
!228 = !DILocation(line: 268, column: 5, scope: !206)
!229 = !DILocation(line: 268, scope: !206)
!230 = !DILocation(line: 269, column: 5, scope: !206)
!231 = !DILocation(line: 270, column: 9, scope: !206)
!232 = !DILocation(line: 270, scope: !206)
!233 = !DILocation(line: 302, column: 5, scope: !206)
!234 = !DILocation(line: 277, column: 26, scope: !206)
!235 = !DILocation(line: 296, column: 43, scope: !206)
!236 = !DILocation(line: 300, column: 11, scope: !206)
!237 = !DILocation(line: 273, column: 24, scope: !206)
!238 = !DILocation(line: 275, column: 24, scope: !206)
!239 = !DILocation(line: 280, column: 38, scope: !206)
!240 = !DILocation(line: 283, column: 26, scope: !206)
!241 = !DILocation(line: 285, column: 28, scope: !206)
!242 = !DILocation(line: 287, column: 29, scope: !206)
!243 = !DILocation(line: 289, column: 50, scope: !206)
!244 = !DILocation(line: 291, column: 29, scope: !206)
!245 = !DILocation(line: 293, column: 50, scope: !206)
