; ModuleID = 'bootstrap/stage2/src/parser/parser.vl'
source_filename = "bootstrap/stage2/src/parser/parser.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Decl = type { i8, i64 }

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"expected \00" }>
@.vstr.1 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"token_name(kind)}\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c", got \00" }>
@.vstr.3 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.4 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"expected newline or }, got \00" }>
@.vstr.5 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"token_name(self.cur_kind())}\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"pos.format()}\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": error: \00" }>
@.vstr.8 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"type parameter parser exceeded step budget\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.10 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected type parameter name\00" }>
@.vstr.11 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected type bound\00" }>
@.vstr.12 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected type bound\00" }>
@.vstr.13 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"where clause parser exceeded step budget\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.15 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected where clause type name\00" }>
@.vstr.16 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected type bound\00" }>
@.vstr.17 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected type bound\00" }>
@.vstr.18 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"parameter parser exceeded step budget\00" }>
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Self\00" }>
@.vstr.20 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"invalid self parameter type\00" }>
@.vstr.21 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"self\00" }>
@.vstr.22 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"invalid parameter\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.24 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"invalid parameter type\00" }>
@.vstr.25 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected ':' in parameter\00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"when\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.28 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"unknown feature in when condition\00" }>
@.vstr.29 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected feature name string\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"debug\00" }>
@.vstr.31 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unsupported when condition\00" }>
@.vstr.32 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected condition after 'when'\00" }>
@.vstr.33 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"vela: warning: cannot open config file\00" }>
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"vela: warning: config file is empty\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"features\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.41 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.42 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.43 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>

declare void @eprintln(ptr)

declare i64 @str_eq(ptr, ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare i32 @__vela_get_argc()

declare ptr @__vela_get_arg_cstr(i32)

declare i32 @__libc_open(ptr, i32, i32)

declare i64 @__libc_read(i32, ptr, i64)

declare i32 @__libc_close(i32)

declare i64 @__libc_lseek(i32, i64, i32)

declare ptr @__vela_page_alloc(i64)

declare ptr @__vela_raw_cstr(ptr)

define i64 @Parser.__field_get_tokens(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %tokens = load i64, ptr %f.ptr, align 8
  ret i64 %tokens
}

define i64 @Parser.__field_set_tokens(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @Parser.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @Parser.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_num_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %num_errors = load i64, ptr %f.ptr, align 8
  ret i64 %num_errors
}

define i64 @Parser.__field_set_num_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_filename(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %filename = load i64, ptr %f.ptr, align 8
  ret i64 %filename
}

define i64 @Parser.__field_set_filename(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_step_budget(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %step_budget = load i64, ptr %f.ptr, align 8
  ret i64 %step_budget
}

define i64 @Parser.__field_set_step_budget(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_steps(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %steps = load i64, ptr %f.ptr, align 8
  ret i64 %steps
}

define i64 @Parser.__field_set_steps(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_pending_annotations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %pending_annotations = load i64, ptr %f.ptr, align 8
  ret i64 %pending_annotations
}

define i64 @Parser.__field_set_pending_annotations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Parser.new(ptr %0, ptr %1) !dbg !2 {
entry:
  %source = alloca ptr, align 8
  store ptr %0, ptr %source, align 8
  %filename = alloca ptr, align 8
  store ptr %1, ptr %filename, align 8
  %lex = alloca i64, align 8, !dbg !9
  %source1 = load ptr, ptr %source, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %source1 to i64, !dbg !9
  %filename2 = load ptr, ptr %filename, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %filename2 to i64, !dbg !9
  %call = call i64 @Lexer.new(i64 %v.i64, i64 %v.i643), !dbg !9
  store i64 %call, ptr %lex, align 8, !dbg !9
    #dbg_declare(ptr %lex, !6, !DIExpression(), !10)
  %lex4 = load i64, ptr %lex, align 8, !dbg !11
  %call5 = call i64 @Lexer.tokenize(i64 %lex4), !dbg !11
  %tokens = alloca i64, align 8, !dbg !11
  store i64 %call5, ptr %tokens, align 8, !dbg !11
    #dbg_declare(ptr %tokens, !8, !DIExpression(), !12)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 %call5, ptr %field, align 8, !dbg !13
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 0, ptr %field6, align 8, !dbg !13
  %call7 = call i64 @List.new(), !dbg !13
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 %call7, ptr %field8, align 8, !dbg !13
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 0, ptr %field9, align 8, !dbg !13
  %filename10 = load ptr, ptr %filename, align 8, !dbg !13
  %v.i6411 = ptrtoint ptr %filename10 to i64, !dbg !13
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 %v.i6411, ptr %field12, align 8, !dbg !13
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !13
  store i64 200000, ptr %field13, align 8, !dbg !13
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !13
  store i64 0, ptr %field14, align 8, !dbg !13
  %call15 = call i64 @List.new(), !dbg !13
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !13
  store i64 %call15, ptr %field16, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !13
  ret ptr %ret.ptr, !dbg !13
}

declare i64 @Lexer.new(i64, i64)

declare i64 @Lexer.tokenize(i64)

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @Parser.cur(ptr %0) !dbg !14 {
entry:
  %self = alloca ptr, align 8, !dbg !13
  store ptr %0, ptr %self, align 8, !dbg !13
  %self1 = load ptr, ptr %self, align 8, !dbg !13
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !13
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !13
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !13
  %pos = load i64, ptr %field, align 8, !dbg !13
  %self2 = load ptr, ptr %self, align 8, !dbg !13
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !13
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !13
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !13
  %tokens = load i64, ptr %field5, align 8, !dbg !13
  %call = call i64 @List.len(i64 %tokens), !dbg !13
  %ge = icmp sge i64 %pos, %call, !dbg !13
  %ge.i64 = zext i1 %ge to i64, !dbg !13
  %cond = trunc i64 %ge.i64 to i1, !dbg !13
  br i1 %cond, label %then, label %else, !dbg !13

then:                                             ; preds = %entry
  %call6 = call i64 @Pos.unknown(), !dbg !15
  %call7 = call i64 @Token.eof(i64 %call6), !dbg !15
  ret i64 %call7, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %self8 = load ptr, ptr %self, align 8, !dbg !16
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !16
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !16
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !16
  %tokens12 = load i64, ptr %field11, align 8, !dbg !16
  %self13 = load ptr, ptr %self, align 8, !dbg !16
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !16
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !16
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !16
  %pos17 = load i64, ptr %field16, align 8, !dbg !16
  %idx = call i64 @List.__index(i64 %tokens12, i64 %pos17), !dbg !16
  ret i64 %idx, !dbg !16
}

declare i64 @List.len(i64)

declare i64 @Token.eof(i64)

declare i64 @Pos.unknown()

declare i64 @List.__index(i64, i64)

define i64 @Parser.cur_kind(ptr %0) !dbg !17 {
entry:
  %self = alloca ptr, align 8, !dbg !16
  store ptr %0, ptr %self, align 8, !dbg !16
  %self1 = load ptr, ptr %self, align 8, !dbg !18
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !18
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !18
  %call = call i64 @Parser.cur(ptr %a.ptr), !dbg !18
  %call2 = call i64 @Token.__field_get_kind(i64 %call), !dbg !18
  ret i64 %call2, !dbg !18
}

declare i64 @Token.__field_get_kind(i64)

define i64 @Parser.cur_pos(ptr %0) !dbg !19 {
entry:
  %self = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %self, align 8, !dbg !18
  %self1 = load ptr, ptr %self, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !20
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %call = call i64 @Parser.cur(ptr %a.ptr), !dbg !20
  %call2 = call i64 @Token.__field_get_pos(i64 %call), !dbg !20
  ret i64 %call2, !dbg !20
}

declare i64 @Token.__field_get_pos(i64)

define i64 @Parser.peek(ptr %0) !dbg !21 {
entry:
  %self = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %self, align 8, !dbg !20
  %p = alloca i64, align 8, !dbg !25
  %self1 = load ptr, ptr %self, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !25
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !25
  %pos = load i64, ptr %field, align 8, !dbg !25
  %add = add i64 %pos, 1, !dbg !25
  store i64 %add, ptr %p, align 8, !dbg !25
    #dbg_declare(ptr %p, !23, !DIExpression(), !26)
  br label %while.cond, !dbg !27

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !27
  %self3 = load ptr, ptr %self, align 8, !dbg !27
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !27
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !27
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !27
  %tokens = load i64, ptr %field6, align 8, !dbg !27
  %call = call i64 @List.len(i64 %tokens), !dbg !27
  %lt = icmp slt i64 %p2, %call, !dbg !27
  %lt.i64 = zext i1 %lt to i64, !dbg !27
  %cond = trunc i64 %lt.i64 to i1, !dbg !27
  br i1 %cond, label %while.body, label %while.end, !dbg !27

while.body:                                       ; preds = %while.cond
  %self7 = load ptr, ptr %self, align 8, !dbg !28
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !28
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !28
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !28
  %tokens11 = load i64, ptr %field10, align 8, !dbg !28
  %p12 = load i64, ptr %p, align 8, !dbg !28
  %idx = call i64 @List.__index(i64 %tokens11, i64 %p12), !dbg !28
  %t = alloca i64, align 8, !dbg !28
  store i64 %idx, ptr %t, align 8, !dbg !28
    #dbg_declare(ptr %t, !24, !DIExpression(), !29)
  %call13 = call i64 @Token.__field_get_kind(i64 %idx), !dbg !28
  %etag = call i64 @TokenKind.Newline(), !dbg !28
  %ne = icmp ne i64 %call13, %etag, !dbg !28
  %ne.i64 = zext i1 %ne to i64, !dbg !28
  %cond14 = trunc i64 %ne.i64 to i1, !dbg !28
  br i1 %cond14, label %then, label %else, !dbg !28

while.end:                                        ; preds = %while.cond
  %call15 = call i64 @Pos.unknown(), !dbg !30
  %call16 = call i64 @Token.eof(i64 %call15), !dbg !30
  ret i64 %call16, !dbg !30

then:                                             ; preds = %while.body
  ret i64 %idx, !dbg !31

else:                                             ; preds = %while.body
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %cur = load i64, ptr %p, align 8, !dbg !32
  %addaug = add i64 %cur, 1, !dbg !32
  store i64 %addaug, ptr %p, align 8, !dbg !32
  br label %while.cond, !dbg !32
}

declare i64 @TokenKind.Newline()

define i64 @Parser.advance(ptr %0) !dbg !33 {
entry:
  %self = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %self, align 8, !dbg !30
  %self1 = load ptr, ptr %self, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !36
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  %call = call i64 @Parser.cur(ptr %a.ptr), !dbg !36
  %t = alloca i64, align 8, !dbg !36
  store i64 %call, ptr %t, align 8, !dbg !36
    #dbg_declare(ptr %t, !35, !DIExpression(), !37)
  %self2 = load ptr, ptr %self, align 8, !dbg !36
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !36
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !36
  %pos = load i64, ptr %field, align 8, !dbg !36
  %self4 = load ptr, ptr %self, align 8, !dbg !36
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !36
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !36
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !36
  %tokens = load i64, ptr %field7, align 8, !dbg !36
  %call8 = call i64 @List.len(i64 %tokens), !dbg !36
  %lt = icmp slt i64 %pos, %call8, !dbg !36
  %lt.i64 = zext i1 %lt to i64, !dbg !36
  %cond = trunc i64 %lt.i64 to i1, !dbg !36
  br i1 %cond, label %then, label %else, !dbg !36

then:                                             ; preds = %entry
  %self9 = load ptr, ptr %self, align 8, !dbg !38
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !38
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !38
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !38
  %fcur = load i64, ptr %field12, align 8, !dbg !38
  %addaug = add i64 %fcur, 1, !dbg !38
  store i64 %addaug, ptr %field12, align 8, !dbg !38
  br label %merge, !dbg !38

else:                                             ; preds = %entry
  br label %merge, !dbg !38

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !38
  %self13 = load ptr, ptr %self, align 8, !dbg !39
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !39
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !39
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 6, !dbg !39
  %fcur17 = load i64, ptr %field16, align 8, !dbg !39
  %addaug18 = add i64 %fcur17, 1, !dbg !39
  store i64 %addaug18, ptr %field16, align 8, !dbg !39
  ret i64 %call, !dbg !40
}

define i64 @Parser.advance_pos(ptr %0) !dbg !41 {
entry:
  %self = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %self, align 8, !dbg !40
  %self1 = load ptr, ptr %self, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !42
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  %call = call i64 @Parser.advance(ptr %a.ptr), !dbg !42
  %call2 = call i64 @Token.__field_get_pos(i64 %call), !dbg !42
  ret i64 %call2, !dbg !42
}

define ptr @Parser.advance_lexeme(ptr %0) !dbg !43 {
entry:
  %self = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %self, align 8, !dbg !42
  %self1 = load ptr, ptr %self, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !44
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %call = call i64 @Parser.advance(ptr %a.ptr), !dbg !44
  %call2 = call i64 @Token.__field_get_lexeme(i64 %call), !dbg !44
  %ret.ptr = inttoptr i64 %call2 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44
}

declare i64 @Token.__field_get_lexeme(i64)

define i1 @Parser.check(ptr %0, i64 %1) !dbg !45 {
entry:
  %self = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %self, align 8, !dbg !44
  %kind = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %kind, align 8, !dbg !44
  %self1 = load ptr, ptr %self, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !46
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  %call = call i64 @Parser.cur_kind(ptr %a.ptr), !dbg !46
  %kind2 = load i64, ptr %kind, align 8, !dbg !46
  %eq = icmp eq i64 %call, %kind2, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !46
  ret i1 %r.i1, !dbg !46
}

define i1 @Parser.is_effect_ident(ptr %0) !dbg !47 {
entry:
  %self = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %self, align 8, !dbg !46
  %self1 = load ptr, ptr %self, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !46
  %etag = call i64 @TokenKind.Ident(), !dbg !46
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  %a.ptr2 = inttoptr i64 %etag to ptr, !dbg !46
  %call = call i1 @Parser.check(ptr %a.ptr, ptr %a.ptr2), !dbg !46
  %p.nat = zext i1 %call to i64, !dbg !46
  %eq = icmp eq i64 %p.nat, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret i1 false, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %self3 = load ptr, ptr %self, align 8, !dbg !67
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !67
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !67
  %call6 = call i64 @Parser.cur(ptr %a.ptr5), !dbg !67
  %call7 = call i64 @Token.__field_get_lexeme(i64 %call6), !dbg !67
  %lex = alloca i64, align 8, !dbg !67
  store i64 %call7, ptr %lex, align 8, !dbg !67
    #dbg_declare(ptr %lex, !49, !DIExpression(), !68)
  %a.ptr8 = inttoptr i64 %call7 to ptr, !dbg !69
  %call9 = call i64 @strlen(ptr %a.ptr8), !dbg !69
  %len = alloca i64, align 8, !dbg !69
  store i64 %call9, ptr %len, align 8, !dbg !69
    #dbg_declare(ptr %len, !50, !DIExpression(), !70)
  %eq10 = icmp eq i64 %call9, 2, !dbg !69
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !69
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !69
  br i1 %cond12, label %then13, label %else14, !dbg !69

then13:                                           ; preds = %merge
  %a.ptr16 = inttoptr i64 %call7 to ptr, !dbg !71
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 0), !dbg !71
  %c0 = alloca i64, align 8, !dbg !71
  store i64 %call17, ptr %c0, align 8, !dbg !71
    #dbg_declare(ptr %c0, !51, !DIExpression(), !72)
  %a.ptr18 = inttoptr i64 %call7 to ptr, !dbg !73
  %call19 = call i64 @byte_at(ptr %a.ptr18, i64 1), !dbg !73
  %c1 = alloca i64, align 8, !dbg !73
  store i64 %call19, ptr %c1, align 8, !dbg !73
    #dbg_declare(ptr %c1, !52, !DIExpression(), !74)
  %eq20 = icmp eq i64 %call17, 105, !dbg !73
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !73
  %and.l = trunc i64 %eq.i6421 to i1, !dbg !73
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !73

else14:                                           ; preds = %merge
  br label %merge15, !dbg !75

merge15:                                          ; preds = %else14, %merge27
  %ifval = phi i64 [ 0, %merge27 ], [ 0, %else14 ], !dbg !75
  %eq28 = icmp eq i64 %call9, 5, !dbg !75
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !75
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !75
  br i1 %cond30, label %then31, label %else32, !dbg !75

and.rhs:                                          ; preds = %then13
  %eq22 = icmp eq i64 %call19, 111, !dbg !73
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !73
  %and.r = trunc i64 %eq.i6423 to i1, !dbg !73
  br label %and.merge, !dbg !73

and.merge:                                        ; preds = %and.rhs, %then13
  %and = phi i64 [ 0, %then13 ], [ %eq.i6423, %and.rhs ], !dbg !73
  %cond24 = trunc i64 %and to i1, !dbg !73
  br i1 %cond24, label %then25, label %else26, !dbg !73

then25:                                           ; preds = %and.merge
  ret i1 true, !dbg !75

else26:                                           ; preds = %and.merge
  br label %merge27, !dbg !75

merge27:                                          ; preds = %else26
  br label %merge15, !dbg !75

then31:                                           ; preds = %merge15
  %a.ptr34 = inttoptr i64 %call7 to ptr, !dbg !76
  %call35 = call i64 @byte_at(ptr %a.ptr34, i64 0), !dbg !76
  %c036 = alloca i64, align 8, !dbg !76
  store i64 %call35, ptr %c036, align 8, !dbg !76
    #dbg_declare(ptr %c036, !53, !DIExpression(), !77)
  %a.ptr37 = inttoptr i64 %call7 to ptr, !dbg !78
  %call38 = call i64 @byte_at(ptr %a.ptr37, i64 1), !dbg !78
  %c139 = alloca i64, align 8, !dbg !78
  store i64 %call38, ptr %c139, align 8, !dbg !78
    #dbg_declare(ptr %c139, !54, !DIExpression(), !79)
  %a.ptr40 = inttoptr i64 %call7 to ptr, !dbg !80
  %call41 = call i64 @byte_at(ptr %a.ptr40, i64 2), !dbg !80
  %c2 = alloca i64, align 8, !dbg !80
  store i64 %call41, ptr %c2, align 8, !dbg !80
    #dbg_declare(ptr %c2, !55, !DIExpression(), !81)
  %a.ptr42 = inttoptr i64 %call7 to ptr, !dbg !82
  %call43 = call i64 @byte_at(ptr %a.ptr42, i64 3), !dbg !82
  %c3 = alloca i64, align 8, !dbg !82
  store i64 %call43, ptr %c3, align 8, !dbg !82
    #dbg_declare(ptr %c3, !56, !DIExpression(), !83)
  %a.ptr44 = inttoptr i64 %call7 to ptr, !dbg !84
  %call45 = call i64 @byte_at(ptr %a.ptr44, i64 4), !dbg !84
  %c4 = alloca i64, align 8, !dbg !84
  store i64 %call45, ptr %c4, align 8, !dbg !84
    #dbg_declare(ptr %c4, !57, !DIExpression(), !85)
  %eq46 = icmp eq i64 %call35, 97, !dbg !84
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !84
  %and.l48 = trunc i64 %eq.i6447 to i1, !dbg !84
  br i1 %and.l48, label %and.rhs49, label %and.merge50, !dbg !84

else32:                                           ; preds = %merge15
  br label %merge33, !dbg !86

merge33:                                          ; preds = %else32, %merge113
  %ifval114 = phi i64 [ 0, %merge113 ], [ 0, %else32 ], !dbg !86
  %eq115 = icmp eq i64 %call9, 8, !dbg !86
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !86
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !86
  br i1 %cond117, label %then118, label %else119, !dbg !86

and.rhs49:                                        ; preds = %then31
  %eq51 = icmp eq i64 %call38, 115, !dbg !84
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !84
  %and.r53 = trunc i64 %eq.i6452 to i1, !dbg !84
  br label %and.merge50, !dbg !84

and.merge50:                                      ; preds = %and.rhs49, %then31
  %and54 = phi i64 [ 0, %then31 ], [ %eq.i6452, %and.rhs49 ], !dbg !84
  %and.l55 = trunc i64 %and54 to i1, !dbg !84
  br i1 %and.l55, label %and.rhs56, label %and.merge57, !dbg !84

and.rhs56:                                        ; preds = %and.merge50
  %eq58 = icmp eq i64 %call41, 121, !dbg !84
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !84
  %and.r60 = trunc i64 %eq.i6459 to i1, !dbg !84
  br label %and.merge57, !dbg !84

and.merge57:                                      ; preds = %and.rhs56, %and.merge50
  %and61 = phi i64 [ 0, %and.merge50 ], [ %eq.i6459, %and.rhs56 ], !dbg !84
  %and.l62 = trunc i64 %and61 to i1, !dbg !84
  br i1 %and.l62, label %and.rhs63, label %and.merge64, !dbg !84

and.rhs63:                                        ; preds = %and.merge57
  %eq65 = icmp eq i64 %call43, 110, !dbg !84
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !84
  %and.r67 = trunc i64 %eq.i6466 to i1, !dbg !84
  br label %and.merge64, !dbg !84

and.merge64:                                      ; preds = %and.rhs63, %and.merge57
  %and68 = phi i64 [ 0, %and.merge57 ], [ %eq.i6466, %and.rhs63 ], !dbg !84
  %and.l69 = trunc i64 %and68 to i1, !dbg !84
  br i1 %and.l69, label %and.rhs70, label %and.merge71, !dbg !84

and.rhs70:                                        ; preds = %and.merge64
  %eq72 = icmp eq i64 %call45, 99, !dbg !84
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !84
  %and.r74 = trunc i64 %eq.i6473 to i1, !dbg !84
  br label %and.merge71, !dbg !84

and.merge71:                                      ; preds = %and.rhs70, %and.merge64
  %and75 = phi i64 [ 0, %and.merge64 ], [ %eq.i6473, %and.rhs70 ], !dbg !84
  %cond76 = trunc i64 %and75 to i1, !dbg !84
  br i1 %cond76, label %then77, label %else78, !dbg !84

then77:                                           ; preds = %and.merge71
  ret i1 true, !dbg !87

else78:                                           ; preds = %and.merge71
  br label %merge79, !dbg !87

merge79:                                          ; preds = %else78
  %eq80 = icmp eq i64 %call35, 97, !dbg !87
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !87
  %and.l82 = trunc i64 %eq.i6481 to i1, !dbg !87
  br i1 %and.l82, label %and.rhs83, label %and.merge84, !dbg !87

and.rhs83:                                        ; preds = %merge79
  %eq85 = icmp eq i64 %call38, 108, !dbg !87
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !87
  %and.r87 = trunc i64 %eq.i6486 to i1, !dbg !87
  br label %and.merge84, !dbg !87

and.merge84:                                      ; preds = %and.rhs83, %merge79
  %and88 = phi i64 [ 0, %merge79 ], [ %eq.i6486, %and.rhs83 ], !dbg !87
  %and.l89 = trunc i64 %and88 to i1, !dbg !87
  br i1 %and.l89, label %and.rhs90, label %and.merge91, !dbg !87

and.rhs90:                                        ; preds = %and.merge84
  %eq92 = icmp eq i64 %call41, 108, !dbg !87
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !87
  %and.r94 = trunc i64 %eq.i6493 to i1, !dbg !87
  br label %and.merge91, !dbg !87

and.merge91:                                      ; preds = %and.rhs90, %and.merge84
  %and95 = phi i64 [ 0, %and.merge84 ], [ %eq.i6493, %and.rhs90 ], !dbg !87
  %and.l96 = trunc i64 %and95 to i1, !dbg !87
  br i1 %and.l96, label %and.rhs97, label %and.merge98, !dbg !87

and.rhs97:                                        ; preds = %and.merge91
  %eq99 = icmp eq i64 %call43, 111, !dbg !87
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !87
  %and.r101 = trunc i64 %eq.i64100 to i1, !dbg !87
  br label %and.merge98, !dbg !87

and.merge98:                                      ; preds = %and.rhs97, %and.merge91
  %and102 = phi i64 [ 0, %and.merge91 ], [ %eq.i64100, %and.rhs97 ], !dbg !87
  %and.l103 = trunc i64 %and102 to i1, !dbg !87
  br i1 %and.l103, label %and.rhs104, label %and.merge105, !dbg !87

and.rhs104:                                       ; preds = %and.merge98
  %eq106 = icmp eq i64 %call45, 99, !dbg !87
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !87
  %and.r108 = trunc i64 %eq.i64107 to i1, !dbg !87
  br label %and.merge105, !dbg !87

and.merge105:                                     ; preds = %and.rhs104, %and.merge98
  %and109 = phi i64 [ 0, %and.merge98 ], [ %eq.i64107, %and.rhs104 ], !dbg !87
  %cond110 = trunc i64 %and109 to i1, !dbg !87
  br i1 %cond110, label %then111, label %else112, !dbg !87

then111:                                          ; preds = %and.merge105
  ret i1 true, !dbg !86

else112:                                          ; preds = %and.merge105
  br label %merge113, !dbg !86

merge113:                                         ; preds = %else112
  br label %merge33, !dbg !86

then118:                                          ; preds = %merge33
  %a.ptr121 = inttoptr i64 %call7 to ptr, !dbg !88
  %call122 = call i64 @byte_at(ptr %a.ptr121, i64 0), !dbg !88
  %c0123 = alloca i64, align 8, !dbg !88
  store i64 %call122, ptr %c0123, align 8, !dbg !88
    #dbg_declare(ptr %c0123, !58, !DIExpression(), !89)
  %a.ptr124 = inttoptr i64 %call7 to ptr, !dbg !90
  %call125 = call i64 @byte_at(ptr %a.ptr124, i64 1), !dbg !90
  %c1126 = alloca i64, align 8, !dbg !90
  store i64 %call125, ptr %c1126, align 8, !dbg !90
    #dbg_declare(ptr %c1126, !59, !DIExpression(), !91)
  %a.ptr127 = inttoptr i64 %call7 to ptr, !dbg !92
  %call128 = call i64 @byte_at(ptr %a.ptr127, i64 2), !dbg !92
  %c2129 = alloca i64, align 8, !dbg !92
  store i64 %call128, ptr %c2129, align 8, !dbg !92
    #dbg_declare(ptr %c2129, !60, !DIExpression(), !93)
  %a.ptr130 = inttoptr i64 %call7 to ptr, !dbg !94
  %call131 = call i64 @byte_at(ptr %a.ptr130, i64 3), !dbg !94
  %c3132 = alloca i64, align 8, !dbg !94
  store i64 %call131, ptr %c3132, align 8, !dbg !94
    #dbg_declare(ptr %c3132, !61, !DIExpression(), !95)
  %a.ptr133 = inttoptr i64 %call7 to ptr, !dbg !96
  %call134 = call i64 @byte_at(ptr %a.ptr133, i64 4), !dbg !96
  %c4135 = alloca i64, align 8, !dbg !96
  store i64 %call134, ptr %c4135, align 8, !dbg !96
    #dbg_declare(ptr %c4135, !62, !DIExpression(), !97)
  %a.ptr136 = inttoptr i64 %call7 to ptr, !dbg !98
  %call137 = call i64 @byte_at(ptr %a.ptr136, i64 5), !dbg !98
  %c5 = alloca i64, align 8, !dbg !98
  store i64 %call137, ptr %c5, align 8, !dbg !98
    #dbg_declare(ptr %c5, !63, !DIExpression(), !99)
  %a.ptr138 = inttoptr i64 %call7 to ptr, !dbg !100
  %call139 = call i64 @byte_at(ptr %a.ptr138, i64 6), !dbg !100
  %c6 = alloca i64, align 8, !dbg !100
  store i64 %call139, ptr %c6, align 8, !dbg !100
    #dbg_declare(ptr %c6, !64, !DIExpression(), !101)
  %a.ptr140 = inttoptr i64 %call7 to ptr, !dbg !102
  %call141 = call i64 @byte_at(ptr %a.ptr140, i64 7), !dbg !102
  %c7 = alloca i64, align 8, !dbg !102
  store i64 %call141, ptr %c7, align 8, !dbg !102
    #dbg_declare(ptr %c7, !65, !DIExpression(), !103)
  %eq142 = icmp eq i64 %call122, 98, !dbg !102
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !102
  %and.l144 = trunc i64 %eq.i64143 to i1, !dbg !102
  br i1 %and.l144, label %and.rhs145, label %and.merge146, !dbg !102

else119:                                          ; preds = %merge33
  br label %merge120, !dbg !104

merge120:                                         ; preds = %else119, %merge196
  %ifval197 = phi i64 [ 0, %merge196 ], [ 0, %else119 ], !dbg !104
  ret i1 false, !dbg !105

and.rhs145:                                       ; preds = %then118
  %eq147 = icmp eq i64 %call125, 108, !dbg !102
  %eq.i64148 = zext i1 %eq147 to i64, !dbg !102
  %and.r149 = trunc i64 %eq.i64148 to i1, !dbg !102
  br label %and.merge146, !dbg !102

and.merge146:                                     ; preds = %and.rhs145, %then118
  %and150 = phi i64 [ 0, %then118 ], [ %eq.i64148, %and.rhs145 ], !dbg !102
  %and.l151 = trunc i64 %and150 to i1, !dbg !102
  br i1 %and.l151, label %and.rhs152, label %and.merge153, !dbg !102

and.rhs152:                                       ; preds = %and.merge146
  %eq154 = icmp eq i64 %call128, 111, !dbg !102
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !102
  %and.r156 = trunc i64 %eq.i64155 to i1, !dbg !102
  br label %and.merge153, !dbg !102

and.merge153:                                     ; preds = %and.rhs152, %and.merge146
  %and157 = phi i64 [ 0, %and.merge146 ], [ %eq.i64155, %and.rhs152 ], !dbg !102
  %and.l158 = trunc i64 %and157 to i1, !dbg !102
  br i1 %and.l158, label %and.rhs159, label %and.merge160, !dbg !102

and.rhs159:                                       ; preds = %and.merge153
  %eq161 = icmp eq i64 %call131, 99, !dbg !102
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !102
  %and.r163 = trunc i64 %eq.i64162 to i1, !dbg !102
  br label %and.merge160, !dbg !102

and.merge160:                                     ; preds = %and.rhs159, %and.merge153
  %and164 = phi i64 [ 0, %and.merge153 ], [ %eq.i64162, %and.rhs159 ], !dbg !102
  %and.l165 = trunc i64 %and164 to i1, !dbg !102
  br i1 %and.l165, label %and.rhs166, label %and.merge167, !dbg !102

and.rhs166:                                       ; preds = %and.merge160
  %eq168 = icmp eq i64 %call134, 107, !dbg !102
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !102
  %and.r170 = trunc i64 %eq.i64169 to i1, !dbg !102
  br label %and.merge167, !dbg !102

and.merge167:                                     ; preds = %and.rhs166, %and.merge160
  %and171 = phi i64 [ 0, %and.merge160 ], [ %eq.i64169, %and.rhs166 ], !dbg !102
  %and.l172 = trunc i64 %and171 to i1, !dbg !102
  br i1 %and.l172, label %and.rhs173, label %and.merge174, !dbg !102

and.rhs173:                                       ; preds = %and.merge167
  %eq175 = icmp eq i64 %call137, 105, !dbg !102
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !102
  %and.r177 = trunc i64 %eq.i64176 to i1, !dbg !102
  br label %and.merge174, !dbg !102

and.merge174:                                     ; preds = %and.rhs173, %and.merge167
  %and178 = phi i64 [ 0, %and.merge167 ], [ %eq.i64176, %and.rhs173 ], !dbg !102
  %and.l179 = trunc i64 %and178 to i1, !dbg !102
  br i1 %and.l179, label %and.rhs180, label %and.merge181, !dbg !102

and.rhs180:                                       ; preds = %and.merge174
  %eq182 = icmp eq i64 %call139, 110, !dbg !102
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !102
  %and.r184 = trunc i64 %eq.i64183 to i1, !dbg !102
  br label %and.merge181, !dbg !102

and.merge181:                                     ; preds = %and.rhs180, %and.merge174
  %and185 = phi i64 [ 0, %and.merge174 ], [ %eq.i64183, %and.rhs180 ], !dbg !102
  %and.l186 = trunc i64 %and185 to i1, !dbg !102
  br i1 %and.l186, label %and.rhs187, label %and.merge188, !dbg !102

and.rhs187:                                       ; preds = %and.merge181
  %eq189 = icmp eq i64 %call141, 103, !dbg !102
  %eq.i64190 = zext i1 %eq189 to i64, !dbg !102
  %and.r191 = trunc i64 %eq.i64190 to i1, !dbg !102
  br label %and.merge188, !dbg !102

and.merge188:                                     ; preds = %and.rhs187, %and.merge181
  %and192 = phi i64 [ 0, %and.merge181 ], [ %eq.i64190, %and.rhs187 ], !dbg !102
  %cond193 = trunc i64 %and192 to i1, !dbg !102
  br i1 %cond193, label %then194, label %else195, !dbg !102

then194:                                          ; preds = %and.merge188
  ret i1 true, !dbg !104

else195:                                          ; preds = %and.merge188
  br label %merge196, !dbg !104

merge196:                                         ; preds = %else195
  br label %merge120, !dbg !104
}

declare i64 @TokenKind.Ident()

define i64 @Parser.expect(ptr %0, i64 %1) !dbg !106 {
entry:
  %self = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %self, align 8, !dbg !105
  %kind = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %kind, align 8, !dbg !105
  %self1 = load ptr, ptr %self, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !105
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %call = call i64 @Parser.cur_kind(ptr %a.ptr), !dbg !105
  %kind2 = load i64, ptr %kind, align 8, !dbg !105
  %eq = icmp eq i64 %call, %kind2, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  %self3 = load ptr, ptr %self, align 8, !dbg !107
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !107
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !107
  %call6 = call i64 @Parser.advance(ptr %a.ptr5), !dbg !107
  ret i64 %call6, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %self7 = load ptr, ptr %self, align 8, !dbg !107
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !107
  %self9 = load ptr, ptr %self, align 8, !dbg !107
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !107
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !107
  %call12 = call i64 @Parser.cur_pos(ptr %a.ptr11), !dbg !107
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !107
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !107
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !107
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !107
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6414, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !107
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !107
  %a.ptr17 = inttoptr i64 %v.i648 to ptr, !dbg !107
  %a.ptr18 = inttoptr i64 %call12 to ptr, !dbg !107
  %a.ptr19 = inttoptr i64 %concat.i6416 to ptr, !dbg !107
  call void @Parser.error(ptr %a.ptr17, ptr %a.ptr18, ptr %a.ptr19), !dbg !107
  %self20 = load ptr, ptr %self, align 8, !dbg !108
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !108
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !108
  %call23 = call i64 @Parser.advance(ptr %a.ptr22), !dbg !108
  ret i64 %call23, !dbg !108
}

define void @Parser.error(ptr %0, i64 %1, ptr %2) !dbg !109 {
entry:
  %self = alloca ptr, align 8, !dbg !112
  store ptr %0, ptr %self, align 8, !dbg !112
  %pos = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %pos, align 8, !dbg !112
  %msg = alloca ptr, align 8, !dbg !112
  store ptr %2, ptr %msg, align 8, !dbg !112
  %self1 = load ptr, ptr %self, align 8, !dbg !114
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !114
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !114
  %fcur = load i64, ptr %field, align 8, !dbg !114
  %addaug = add i64 %fcur, 1, !dbg !114
  store i64 %addaug, ptr %field, align 8, !dbg !114
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !115
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !115
  %msg2 = load ptr, ptr %msg, align 8, !dbg !115
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %msg2), !dbg !115
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !115
  %formatted = alloca i64, align 8, !dbg !115
  store i64 %concat.i644, ptr %formatted, align 8, !dbg !115
    #dbg_declare(ptr %formatted, !111, !DIExpression(), !116)
  %self5 = load ptr, ptr %self, align 8, !dbg !115
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !115
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !115
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !115
  %errors = load i64, ptr %field8, align 8, !dbg !115
  %call = call i64 @List.push(i64 %errors, i64 %concat.i644), !dbg !115
  %a.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !115
  call void @eprintln(ptr %a.ptr), !dbg !115
  ret void, !dbg !115
}

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @Parser.expect_pos(ptr %0, i64 %1) !dbg !117 {
entry:
  %self = alloca ptr, align 8, !dbg !108
  store ptr %0, ptr %self, align 8, !dbg !108
  %kind = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %kind, align 8, !dbg !108
  %self1 = load ptr, ptr %self, align 8, !dbg !120
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !120
  %kind2 = load i64, ptr %kind, align 8, !dbg !120
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !120
  %a.ptr3 = inttoptr i64 %kind2 to ptr, !dbg !120
  %call = call i64 @Parser.expect(ptr %a.ptr, ptr %a.ptr3), !dbg !120
  %tok = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %tok, align 8, !dbg !120
    #dbg_declare(ptr %tok, !119, !DIExpression(), !121)
  %xm.ptr = inttoptr i64 %call to ptr, !dbg !122
  %fget = call i64 @Token.__field_get_pos(ptr %xm.ptr), !dbg !122
  ret i64 %fget, !dbg !122
}

define ptr @Parser.expect_lexeme(ptr %0, i64 %1) !dbg !123 {
entry:
  %self = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %self, align 8, !dbg !122
  %kind = alloca i64, align 8, !dbg !122
  store i64 %1, ptr %kind, align 8, !dbg !122
  %self1 = load ptr, ptr %self, align 8, !dbg !126
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !126
  %kind2 = load i64, ptr %kind, align 8, !dbg !126
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !126
  %a.ptr3 = inttoptr i64 %kind2 to ptr, !dbg !126
  %call = call i64 @Parser.expect(ptr %a.ptr, ptr %a.ptr3), !dbg !126
  %tok = alloca i64, align 8, !dbg !126
  store i64 %call, ptr %tok, align 8, !dbg !126
    #dbg_declare(ptr %tok, !125, !DIExpression(), !127)
  %xm.ptr = inttoptr i64 %call to ptr, !dbg !128
  %fget = call i64 @Token.__field_get_lexeme(ptr %xm.ptr), !dbg !128
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !128
  ret ptr %ret.ptr, !dbg !128
}

define void @Parser.skip_newlines(ptr %0) !dbg !129 {
entry:
  %self = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %self, align 8, !dbg !128
  br label %while.cond, !dbg !130

while.cond:                                       ; preds = %while.body, %entry
  %self1 = load ptr, ptr %self, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !130
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !130
  %call = call i64 @Parser.cur_kind(ptr %a.ptr), !dbg !130
  %etag = call i64 @TokenKind.Newline(), !dbg !130
  %eq = icmp eq i64 %call, %etag, !dbg !130
  %eq.i64 = zext i1 %eq to i64, !dbg !130
  %cond = trunc i64 %eq.i64 to i1, !dbg !130
  br i1 %cond, label %while.body, label %while.end, !dbg !130

while.body:                                       ; preds = %while.cond
  %self2 = load ptr, ptr %self, align 8, !dbg !130
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !130
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !130
  %call5 = call i64 @Parser.advance(ptr %a.ptr4), !dbg !130
  br label %while.cond, !dbg !130

while.end:                                        ; preds = %while.cond
  ret void, !dbg !130
}

define void @Parser.expect_newline(ptr %0) !dbg !131 {
entry:
  %self = alloca ptr, align 8, !dbg !130
  store ptr %0, ptr %self, align 8, !dbg !130
  %self1 = load ptr, ptr %self, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !130
  %etag = call i64 @TokenKind.Newline(), !dbg !130
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !130
  %a.ptr2 = inttoptr i64 %etag to ptr, !dbg !130
  %call = call i1 @Parser.check(ptr %a.ptr, ptr %a.ptr2), !dbg !130
  %p.nat = zext i1 %call to i64, !dbg !130
  %or.l = trunc i64 %p.nat to i1, !dbg !130
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !130

or.rhs:                                           ; preds = %entry
  %self3 = load ptr, ptr %self, align 8, !dbg !130
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !130
  %etag5 = call i64 @TokenKind.EOF(), !dbg !130
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !130
  %a.ptr7 = inttoptr i64 %etag5 to ptr, !dbg !130
  %call8 = call i1 @Parser.check(ptr %a.ptr6, ptr %a.ptr7), !dbg !130
  %p.nat9 = zext i1 %call8 to i64, !dbg !130
  br label %or.merge, !dbg !130

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.nat9, %or.rhs ], !dbg !130
  %or.l10 = trunc i64 %or to i1, !dbg !130
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !130

or.rhs11:                                         ; preds = %or.merge
  %self13 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !130
  %etag15 = call i64 @TokenKind.RBrace(), !dbg !130
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !130
  %a.ptr17 = inttoptr i64 %etag15 to ptr, !dbg !130
  %call18 = call i1 @Parser.check(ptr %a.ptr16, ptr %a.ptr17), !dbg !130
  %p.nat19 = zext i1 %call18 to i64, !dbg !130
  br label %or.merge12, !dbg !130

or.merge12:                                       ; preds = %or.rhs11, %or.merge
  %or20 = phi i64 [ 1, %or.merge ], [ %p.nat19, %or.rhs11 ], !dbg !130
  %cond = trunc i64 %or20 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %or.merge12
  %self21 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !130
  %etag23 = call i64 @TokenKind.Newline(), !dbg !130
  %a.ptr24 = inttoptr i64 %v.i6422 to ptr, !dbg !130
  %a.ptr25 = inttoptr i64 %etag23 to ptr, !dbg !130
  %call26 = call i1 @Parser.check(ptr %a.ptr24, ptr %a.ptr25), !dbg !130
  %p.nat27 = zext i1 %call26 to i64, !dbg !130
  %cond28 = trunc i64 %p.nat27 to i1, !dbg !130
  br i1 %cond28, label %then29, label %else30, !dbg !130

else:                                             ; preds = %or.merge12
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %self36 = load ptr, ptr %self, align 8, !dbg !132
  %v.i6437 = ptrtoint ptr %self36 to i64, !dbg !132
  %self38 = load ptr, ptr %self, align 8, !dbg !132
  %v.i6439 = ptrtoint ptr %self38 to i64, !dbg !132
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !132
  %call41 = call i64 @Parser.cur_pos(ptr %a.ptr40), !dbg !132
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !132
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !132
  %a.ptr42 = inttoptr i64 %v.i6437 to ptr, !dbg !132
  %a.ptr43 = inttoptr i64 %call41 to ptr, !dbg !132
  %a.ptr44 = inttoptr i64 %concat.i64 to ptr, !dbg !132
  call void @Parser.error(ptr %a.ptr42, ptr %a.ptr43, ptr %a.ptr44), !dbg !132
  ret void, !dbg !132

then29:                                           ; preds = %then
  %self32 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !130
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !130
  %call35 = call i64 @Parser.advance(ptr %a.ptr34), !dbg !130
  br label %merge31, !dbg !130

else30:                                           ; preds = %then
  br label %merge31, !dbg !130

merge31:                                          ; preds = %else30, %then29
  %ifval = phi i64 [ %call35, %then29 ], [ 0, %else30 ], !dbg !130
  ret void, !dbg !132
}

declare i64 @TokenKind.EOF()

declare i64 @TokenKind.RBrace()

define i1 @Parser.at_end(ptr %0) !dbg !113 {
entry:
  %self = alloca ptr, align 8, !dbg !132
  store ptr %0, ptr %self, align 8, !dbg !132
  %self1 = load ptr, ptr %self, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !112
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !112
  %call = call i64 @Parser.cur_kind(ptr %a.ptr), !dbg !112
  %etag = call i64 @TokenKind.EOF(), !dbg !112
  %eq = icmp eq i64 %call, %etag, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !112
  ret i1 %r.i1, !dbg !112
}

declare i64 @List.push(i64, i64)

define i32 @Parser.error_count(ptr %0) !dbg !133 {
entry:
  %self = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %self, align 8, !dbg !115
  %self1 = load ptr, ptr %self, align 8, !dbg !134
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !134
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !134
  %num_errors = load i64, ptr %field, align 8, !dbg !134
  %r.i32 = trunc i64 %num_errors to i32, !dbg !134
  ret i32 %r.i32, !dbg !134
}

define ptr @Parser.get_errors(ptr %0) !dbg !135 {
entry:
  %self = alloca ptr, align 8, !dbg !134
  store ptr %0, ptr %self, align 8, !dbg !134
  %self1 = load ptr, ptr %self, align 8, !dbg !136
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !136
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !136
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !136
  %errors = load i64, ptr %field, align 8, !dbg !136
  %ret.ptr = inttoptr i64 %errors to ptr, !dbg !136
  ret ptr %ret.ptr, !dbg !136
}

define i64 @Parser.token_count(ptr %0) !dbg !137 {
entry:
  %self = alloca ptr, align 8, !dbg !136
  store ptr %0, ptr %self, align 8, !dbg !136
  %self1 = load ptr, ptr %self, align 8, !dbg !138
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !138
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !138
  %tokens = load i64, ptr %field, align 8, !dbg !138
  %call = call i64 @List.len(i64 %tokens), !dbg !138
  ret i64 %call, !dbg !138
}

define i64 @Parser.pos_value(ptr %0) !dbg !139 {
entry:
  %self = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %self, align 8, !dbg !138
  %self1 = load ptr, ptr %self, align 8, !dbg !140
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !140
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !140
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !140
  %pos = load i64, ptr %field, align 8, !dbg !140
  ret i64 %pos, !dbg !140
}

define ptr @Parser.filename_ref(ptr %0) !dbg !141 {
entry:
  %self = alloca ptr, align 8, !dbg !140
  store ptr %0, ptr %self, align 8, !dbg !140
  %self1 = load ptr, ptr %self, align 8, !dbg !142
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !142
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !142
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !142
  %filename = load i64, ptr %field, align 8, !dbg !142
  %ret.ptr = inttoptr i64 %filename to ptr, !dbg !142
  ret ptr %ret.ptr, !dbg !142
}

define i64 @Parser.peek_kind(ptr %0) !dbg !143 {
entry:
  %self = alloca ptr, align 8, !dbg !142
  store ptr %0, ptr %self, align 8, !dbg !142
  %self1 = load ptr, ptr %self, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !144
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !144
  %call = call i64 @Parser.peek(ptr %a.ptr), !dbg !144
  %call2 = call i64 @Token.__field_get_kind(i64 %call), !dbg !144
  ret i64 %call2, !dbg !144
}

define ptr @Parser.parse_type_params(ptr %0) !dbg !145 {
entry:
  %self = alloca ptr, align 8, !dbg !144
  store ptr %0, ptr %self, align 8, !dbg !144
  %params = alloca i64, align 8, !dbg !153
  %call = call i64 @List.new(), !dbg !153
  store i64 %call, ptr %params, align 8, !dbg !153
    #dbg_declare(ptr %params, !147, !DIExpression(), !154)
  %self1 = load ptr, ptr %self, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !153
  %etag = call i64 @TokenKind.Lt(), !dbg !153
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !153
  %a.ptr2 = inttoptr i64 %etag to ptr, !dbg !153
  %call3 = call i1 @Parser.check(ptr %a.ptr, ptr %a.ptr2), !dbg !153
  %p.nat = zext i1 %call3 to i64, !dbg !153
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !153
  %not = zext i1 %not.cmp to i64, !dbg !153
  %cond = trunc i64 %not to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  %params4 = load i64, ptr %params, align 8, !dbg !155
  %ret.ptr = inttoptr i64 %params4 to ptr, !dbg !155
  ret ptr %ret.ptr, !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %self5 = load ptr, ptr %self, align 8, !dbg !155
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !155
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !155
  %call8 = call i64 @Parser.advance(ptr %a.ptr7), !dbg !155
  %steps = alloca i64, align 8, !dbg !156
  store i64 0, ptr %steps, align 8, !dbg !156
    #dbg_declare(ptr %steps, !148, !DIExpression(), !157)
  br label %while.cond, !dbg !158

while.cond:                                       ; preds = %merge120, %merge
  %self9 = load ptr, ptr %self, align 8, !dbg !158
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !158
  %etag11 = call i64 @TokenKind.Gt(), !dbg !158
  %a.ptr12 = inttoptr i64 %v.i6410 to ptr, !dbg !158
  %a.ptr13 = inttoptr i64 %etag11 to ptr, !dbg !158
  %call14 = call i1 @Parser.check(ptr %a.ptr12, ptr %a.ptr13), !dbg !158
  %p.nat15 = zext i1 %call14 to i64, !dbg !158
  %not.cmp16 = icmp eq i64 %p.nat15, 0, !dbg !158
  %not17 = zext i1 %not.cmp16 to i64, !dbg !158
  %and.l = trunc i64 %not17 to i1, !dbg !158
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !158

while.body:                                       ; preds = %and.merge
  %steps26 = load i64, ptr %steps, align 8, !dbg !158
  %ge = icmp sge i64 %steps26, 256, !dbg !158
  %ge.i64 = zext i1 %ge to i64, !dbg !158
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !158
  br i1 %cond27, label %then28, label %else29, !dbg !158

while.end:                                        ; preds = %then59, %then28, %and.merge
  %self203 = load ptr, ptr %self, align 8, !dbg !159
  %v.i64204 = ptrtoint ptr %self203 to i64, !dbg !159
  %etag205 = call i64 @TokenKind.Gt(), !dbg !159
  %a.ptr206 = inttoptr i64 %v.i64204 to ptr, !dbg !159
  %a.ptr207 = inttoptr i64 %etag205 to ptr, !dbg !159
  %call208 = call i64 @Parser.expect(ptr %a.ptr206, ptr %a.ptr207), !dbg !159
  %params209 = load i64, ptr %params, align 8, !dbg !160
  %ret.ptr210 = inttoptr i64 %params209 to ptr, !dbg !160
  ret ptr %ret.ptr210, !dbg !160

and.rhs:                                          ; preds = %while.cond
  %self18 = load ptr, ptr %self, align 8, !dbg !158
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !158
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !158
  %call21 = call i1 @Parser.at_end(ptr %a.ptr20), !dbg !158
  %p.nat22 = zext i1 %call21 to i64, !dbg !158
  %not.cmp23 = icmp eq i64 %p.nat22, 0, !dbg !158
  %not24 = zext i1 %not.cmp23 to i64, !dbg !158
  %and.r = trunc i64 %not24 to i1, !dbg !158
  br label %and.merge, !dbg !158

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not24, %and.rhs ], !dbg !158
  %cond25 = trunc i64 %and to i1, !dbg !158
  br i1 %cond25, label %while.body, label %while.end, !dbg !158

then28:                                           ; preds = %while.body
  %self31 = load ptr, ptr %self, align 8, !dbg !158
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !158
  %self33 = load ptr, ptr %self, align 8, !dbg !158
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !158
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !158
  %call36 = call i64 @Parser.cur_pos(ptr %a.ptr35), !dbg !158
  %a.ptr37 = inttoptr i64 %v.i6432 to ptr, !dbg !158
  %a.ptr38 = inttoptr i64 %call36 to ptr, !dbg !158
  call void @Parser.error(ptr %a.ptr37, ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !158
  br label %while.end, !dbg !161

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !161

merge30:                                          ; preds = %else29, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else29 ], !dbg !161
  %cur = load i64, ptr %steps, align 8, !dbg !162
  %addaug = add i64 %cur, 1, !dbg !162
  store i64 %addaug, ptr %steps, align 8, !dbg !162
  %params39 = load i64, ptr %params, align 8, !dbg !162
  %call40 = call i64 @List.len(i64 %params39), !dbg !162
  %gt = icmp sgt i64 %call40, 0, !dbg !162
  %gt.i64 = zext i1 %gt to i64, !dbg !162
  %cond41 = trunc i64 %gt.i64 to i1, !dbg !162
  br i1 %cond41, label %then42, label %else43, !dbg !162

post.break:                                       ; No predecessors!
  br label %merge30, !dbg !161

then42:                                           ; preds = %merge30
  %self45 = load ptr, ptr %self, align 8, !dbg !162
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !162
  %etag47 = call i64 @TokenKind.Comma(), !dbg !162
  %a.ptr48 = inttoptr i64 %v.i6446 to ptr, !dbg !162
  %a.ptr49 = inttoptr i64 %etag47 to ptr, !dbg !162
  %call50 = call i64 @Parser.expect(ptr %a.ptr48, ptr %a.ptr49), !dbg !162
  %self51 = load ptr, ptr %self, align 8, !dbg !162
  %v.i6452 = ptrtoint ptr %self51 to i64, !dbg !162
  %etag53 = call i64 @TokenKind.Gt(), !dbg !162
  %a.ptr54 = inttoptr i64 %v.i6452 to ptr, !dbg !162
  %a.ptr55 = inttoptr i64 %etag53 to ptr, !dbg !162
  %call56 = call i1 @Parser.check(ptr %a.ptr54, ptr %a.ptr55), !dbg !162
  %p.nat57 = zext i1 %call56 to i64, !dbg !162
  %cond58 = trunc i64 %p.nat57 to i1, !dbg !162
  br i1 %cond58, label %then59, label %else60, !dbg !162

else43:                                           ; preds = %merge30
  br label %merge44, !dbg !163

merge44:                                          ; preds = %else43, %merge61
  %ifval64 = phi i64 [ %ifval63, %merge61 ], [ 0, %else43 ], !dbg !163
  %self65 = load ptr, ptr %self, align 8, !dbg !164
  %v.i6466 = ptrtoint ptr %self65 to i64, !dbg !164
  %a.ptr67 = inttoptr i64 %v.i6466 to ptr, !dbg !164
  %call68 = call i64 @Parser.cur_pos(ptr %a.ptr67), !dbg !164
  %name_pos = alloca i64, align 8, !dbg !164
  store i64 %call68, ptr %name_pos, align 8, !dbg !164
    #dbg_declare(ptr %name_pos, !149, !DIExpression(), !165)
  %name = alloca ptr, align 8, !dbg !166
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !166
    #dbg_declare(ptr %name, !150, !DIExpression(), !167)
  %self69 = load ptr, ptr %self, align 8, !dbg !166
  %v.i6470 = ptrtoint ptr %self69 to i64, !dbg !166
  %etag71 = call i64 @TokenKind.Ident(), !dbg !166
  %a.ptr72 = inttoptr i64 %v.i6470 to ptr, !dbg !166
  %a.ptr73 = inttoptr i64 %etag71 to ptr, !dbg !166
  %call74 = call i1 @Parser.check(ptr %a.ptr72, ptr %a.ptr73), !dbg !166
  %p.nat75 = zext i1 %call74 to i64, !dbg !166
  %cond76 = trunc i64 %p.nat75 to i1, !dbg !166
  br i1 %cond76, label %then77, label %else78, !dbg !166

then59:                                           ; preds = %then42
  br label %while.end, !dbg !163

else60:                                           ; preds = %then42
  br label %merge61, !dbg !163

merge61:                                          ; preds = %else60, %post.break62
  %ifval63 = phi i64 [ 0, %post.break62 ], [ 0, %else60 ], !dbg !163
  br label %merge44, !dbg !163

post.break62:                                     ; No predecessors!
  br label %merge61, !dbg !163

then77:                                           ; preds = %merge44
  %self80 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !168
  %a.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !168
  %call83 = call ptr @Parser.advance_lexeme(ptr %a.ptr82), !dbg !168
  %r.nat = ptrtoint ptr %call83 to i64, !dbg !168
  store i64 %r.nat, ptr %name, align 8, !dbg !168
  br label %merge79, !dbg !168

else78:                                           ; preds = %merge44
  %self84 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6485 = ptrtoint ptr %self84 to i64, !dbg !168
  %self86 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6487 = ptrtoint ptr %self86 to i64, !dbg !168
  %a.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !168
  %call89 = call i64 @Parser.cur_pos(ptr %a.ptr88), !dbg !168
  %a.ptr90 = inttoptr i64 %v.i6485 to ptr, !dbg !168
  %a.ptr91 = inttoptr i64 %call89 to ptr, !dbg !168
  call void @Parser.error(ptr %a.ptr90, ptr %a.ptr91, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !168
  %self92 = load ptr, ptr %self, align 8, !dbg !168
  %v.i6493 = ptrtoint ptr %self92 to i64, !dbg !168
  %a.ptr94 = inttoptr i64 %v.i6493 to ptr, !dbg !168
  %call95 = call i1 @Parser.at_end(ptr %a.ptr94), !dbg !168
  %p.nat96 = zext i1 %call95 to i64, !dbg !168
  %not.cmp97 = icmp eq i64 %p.nat96, 0, !dbg !168
  %not98 = zext i1 %not.cmp97 to i64, !dbg !168
  %cond99 = trunc i64 %not98 to i1, !dbg !168
  br i1 %cond99, label %then100, label %else101, !dbg !168

merge79:                                          ; preds = %merge102, %then77
  %ifval108 = phi i64 [ %r.nat, %then77 ], [ %ifval107, %merge102 ], !dbg !168
  %bounds = alloca i64, align 8, !dbg !169
  %call109 = call i64 @List.new(), !dbg !169
  store i64 %call109, ptr %bounds, align 8, !dbg !169
    #dbg_declare(ptr %bounds, !151, !DIExpression(), !170)
  %self110 = load ptr, ptr %self, align 8, !dbg !169
  %v.i64111 = ptrtoint ptr %self110 to i64, !dbg !169
  %etag112 = call i64 @TokenKind.Colon(), !dbg !169
  %a.ptr113 = inttoptr i64 %v.i64111 to ptr, !dbg !169
  %a.ptr114 = inttoptr i64 %etag112 to ptr, !dbg !169
  %call115 = call i1 @Parser.check(ptr %a.ptr113, ptr %a.ptr114), !dbg !169
  %p.nat116 = zext i1 %call115 to i64, !dbg !169
  %cond117 = trunc i64 %p.nat116 to i1, !dbg !169
  br i1 %cond117, label %then118, label %else119, !dbg !169

then100:                                          ; preds = %else78
  %self103 = load ptr, ptr %self, align 8, !dbg !168
  %v.i64104 = ptrtoint ptr %self103 to i64, !dbg !168
  %a.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !168
  %call106 = call i64 @Parser.advance(ptr %a.ptr105), !dbg !168
  br label %merge102, !dbg !168

else101:                                          ; preds = %else78
  br label %merge102, !dbg !168

merge102:                                         ; preds = %else101, %then100
  %ifval107 = phi i64 [ %call106, %then100 ], [ 0, %else101 ], !dbg !168
  br label %merge79, !dbg !168

then118:                                          ; preds = %merge79
  %self121 = load ptr, ptr %self, align 8, !dbg !169
  %v.i64122 = ptrtoint ptr %self121 to i64, !dbg !169
  %a.ptr123 = inttoptr i64 %v.i64122 to ptr, !dbg !169
  %call124 = call i64 @Parser.advance(ptr %a.ptr123), !dbg !169
  %self125 = load ptr, ptr %self, align 8, !dbg !169
  %v.i64126 = ptrtoint ptr %self125 to i64, !dbg !169
  %a.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !169
  %call128 = call i1 @Parser.is_type_start_token(ptr %a.ptr127), !dbg !169
  %p.nat129 = zext i1 %call128 to i64, !dbg !169
  %cond130 = trunc i64 %p.nat129 to i1, !dbg !169
  br i1 %cond130, label %then131, label %else132, !dbg !169

else119:                                          ; preds = %merge79
  br label %merge120, !dbg !159

merge120:                                         ; preds = %else119, %merge133
  %ifval195 = phi i64 [ %ifval194, %merge133 ], [ 0, %else119 ], !dbg !159
  %params196 = load i64, ptr %params, align 8, !dbg !159
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !159
  %name197 = load ptr, ptr %name, align 8, !dbg !159
  %v.i64198 = ptrtoint ptr %name197 to i64, !dbg !159
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !159
  store i64 %v.i64198, ptr %field, align 8, !dbg !159
  %field199 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !159
  store i64 %call68, ptr %field199, align 8, !dbg !159
  %bounds200 = load i64, ptr %bounds, align 8, !dbg !159
  %field201 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !159
  store i64 %bounds200, ptr %field201, align 8, !dbg !159
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !159
  %call202 = call i64 @List.push(i64 %params196, i64 %struct.i64), !dbg !159
  br label %while.cond, !dbg !159

then131:                                          ; preds = %then118
  %bounds134 = load i64, ptr %bounds, align 8, !dbg !169
  %self135 = load ptr, ptr %self, align 8, !dbg !169
  %v.i64136 = ptrtoint ptr %self135 to i64, !dbg !169
  %call137 = call i64 @Parser.parse_type(i64 %v.i64136), !dbg !169
  %call138 = call i64 @List.push(i64 %bounds134, i64 %call137), !dbg !169
  %bound_steps = alloca i64, align 8, !dbg !171
  store i64 0, ptr %bound_steps, align 8, !dbg !171
    #dbg_declare(ptr %bound_steps, !152, !DIExpression(), !172)
  br label %while.cond139, !dbg !173

else132:                                          ; preds = %then118
  %self186 = load ptr, ptr %self, align 8, !dbg !159
  %v.i64187 = ptrtoint ptr %self186 to i64, !dbg !159
  %self188 = load ptr, ptr %self, align 8, !dbg !159
  %v.i64189 = ptrtoint ptr %self188 to i64, !dbg !159
  %a.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !159
  %call191 = call i64 @Parser.cur_pos(ptr %a.ptr190), !dbg !159
  %a.ptr192 = inttoptr i64 %v.i64187 to ptr, !dbg !159
  %a.ptr193 = inttoptr i64 %call191 to ptr, !dbg !159
  call void @Parser.error(ptr %a.ptr192, ptr %a.ptr193, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !159
  br label %merge133, !dbg !159

merge133:                                         ; preds = %else132, %while.end141
  %ifval194 = phi i64 [ 0, %while.end141 ], [ 0, %else132 ], !dbg !159
  br label %merge120, !dbg !159

while.cond139:                                    ; preds = %merge168, %then131
  %self142 = load ptr, ptr %self, align 8, !dbg !173
  %v.i64143 = ptrtoint ptr %self142 to i64, !dbg !173
  %etag144 = call i64 @TokenKind.Plus(), !dbg !173
  %a.ptr145 = inttoptr i64 %v.i64143 to ptr, !dbg !173
  %a.ptr146 = inttoptr i64 %etag144 to ptr, !dbg !173
  %call147 = call i1 @Parser.check(ptr %a.ptr145, ptr %a.ptr146), !dbg !173
  %p.nat148 = zext i1 %call147 to i64, !dbg !173
  %and.l149 = trunc i64 %p.nat148 to i1, !dbg !173
  br i1 %and.l149, label %and.rhs150, label %and.merge151, !dbg !173

while.body140:                                    ; preds = %and.merge151
  %self156 = load ptr, ptr %self, align 8, !dbg !173
  %v.i64157 = ptrtoint ptr %self156 to i64, !dbg !173
  %a.ptr158 = inttoptr i64 %v.i64157 to ptr, !dbg !173
  %call159 = call i64 @Parser.advance(ptr %a.ptr158), !dbg !173
  %self160 = load ptr, ptr %self, align 8, !dbg !173
  %v.i64161 = ptrtoint ptr %self160 to i64, !dbg !173
  %a.ptr162 = inttoptr i64 %v.i64161 to ptr, !dbg !173
  %call163 = call i1 @Parser.is_type_start_token(ptr %a.ptr162), !dbg !173
  %p.nat164 = zext i1 %call163 to i64, !dbg !173
  %cond165 = trunc i64 %p.nat164 to i1, !dbg !173
  br i1 %cond165, label %then166, label %else167, !dbg !173

while.end141:                                     ; preds = %else167, %and.merge151
  br label %merge133, !dbg !159

and.rhs150:                                       ; preds = %while.cond139
  %bound_steps152 = load i64, ptr %bound_steps, align 8, !dbg !173
  %lt = icmp slt i64 %bound_steps152, 64, !dbg !173
  %lt.i64 = zext i1 %lt to i64, !dbg !173
  %and.r153 = trunc i64 %lt.i64 to i1, !dbg !173
  br label %and.merge151, !dbg !173

and.merge151:                                     ; preds = %and.rhs150, %while.cond139
  %and154 = phi i64 [ 0, %while.cond139 ], [ %lt.i64, %and.rhs150 ], !dbg !173
  %cond155 = trunc i64 %and154 to i1, !dbg !173
  br i1 %cond155, label %while.body140, label %while.end141, !dbg !173

then166:                                          ; preds = %while.body140
  %bounds169 = load i64, ptr %bounds, align 8, !dbg !173
  %self170 = load ptr, ptr %self, align 8, !dbg !173
  %v.i64171 = ptrtoint ptr %self170 to i64, !dbg !173
  %call172 = call i64 @Parser.parse_type(i64 %v.i64171), !dbg !173
  %call173 = call i64 @List.push(i64 %bounds169, i64 %call172), !dbg !173
  br label %merge168, !dbg !173

else167:                                          ; preds = %while.body140
  %self174 = load ptr, ptr %self, align 8, !dbg !173
  %v.i64175 = ptrtoint ptr %self174 to i64, !dbg !173
  %self176 = load ptr, ptr %self, align 8, !dbg !173
  %v.i64177 = ptrtoint ptr %self176 to i64, !dbg !173
  %a.ptr178 = inttoptr i64 %v.i64177 to ptr, !dbg !173
  %call179 = call i64 @Parser.cur_pos(ptr %a.ptr178), !dbg !173
  %a.ptr180 = inttoptr i64 %v.i64175 to ptr, !dbg !173
  %a.ptr181 = inttoptr i64 %call179 to ptr, !dbg !173
  call void @Parser.error(ptr %a.ptr180, ptr %a.ptr181, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !173
  br label %while.end141, !dbg !174

merge168:                                         ; preds = %post.break182, %then166
  %ifval183 = phi i64 [ %call173, %then166 ], [ 0, %post.break182 ], !dbg !174
  %cur184 = load i64, ptr %bound_steps, align 8, !dbg !159
  %addaug185 = add i64 %cur184, 1, !dbg !159
  store i64 %addaug185, ptr %bound_steps, align 8, !dbg !159
  br label %while.cond139, !dbg !159

post.break182:                                    ; No predecessors!
  br label %merge168, !dbg !174
}

declare i64 @TokenKind.Lt()

declare i64 @TokenKind.Gt()

declare i64 @TokenKind.Comma()

declare i64 @TokenKind.Colon()

define i1 @Parser.is_type_start_token(ptr %0) !dbg !175 {
entry:
  %self = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %self, align 8, !dbg !176
  %self1 = load ptr, ptr %self, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !186
  %etag = call i64 @TokenKind.Ident(), !dbg !186
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %a.ptr2 = inttoptr i64 %etag to ptr, !dbg !186
  %call = call i1 @Parser.check(ptr %a.ptr, ptr %a.ptr2), !dbg !186
  %p.nat = zext i1 %call to i64, !dbg !186
  %or.l = trunc i64 %p.nat to i1, !dbg !186
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !186

or.rhs:                                           ; preds = %entry
  %self3 = load ptr, ptr %self, align 8, !dbg !186
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !186
  %etag5 = call i64 @TokenKind.Amp(), !dbg !186
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !186
  %a.ptr7 = inttoptr i64 %etag5 to ptr, !dbg !186
  %call8 = call i1 @Parser.check(ptr %a.ptr6, ptr %a.ptr7), !dbg !186
  %p.nat9 = zext i1 %call8 to i64, !dbg !186
  br label %or.merge, !dbg !186

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.nat9, %or.rhs ], !dbg !186
  %or.l10 = trunc i64 %or to i1, !dbg !186
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !186

or.rhs11:                                         ; preds = %or.merge
  %self13 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !186
  %etag15 = call i64 @TokenKind.LBracket(), !dbg !186
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !186
  %a.ptr17 = inttoptr i64 %etag15 to ptr, !dbg !186
  %call18 = call i1 @Parser.check(ptr %a.ptr16, ptr %a.ptr17), !dbg !186
  %p.nat19 = zext i1 %call18 to i64, !dbg !186
  br label %or.merge12, !dbg !186

or.merge12:                                       ; preds = %or.rhs11, %or.merge
  %or20 = phi i64 [ 1, %or.merge ], [ %p.nat19, %or.rhs11 ], !dbg !186
  %or.l21 = trunc i64 %or20 to i1, !dbg !186
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !186

or.rhs22:                                         ; preds = %or.merge12
  %self24 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !186
  %etag26 = call i64 @TokenKind.KwFn(), !dbg !186
  %a.ptr27 = inttoptr i64 %v.i6425 to ptr, !dbg !186
  %a.ptr28 = inttoptr i64 %etag26 to ptr, !dbg !186
  %call29 = call i1 @Parser.check(ptr %a.ptr27, ptr %a.ptr28), !dbg !186
  %p.nat30 = zext i1 %call29 to i64, !dbg !186
  br label %or.merge23, !dbg !186

or.merge23:                                       ; preds = %or.rhs22, %or.merge12
  %or31 = phi i64 [ 1, %or.merge12 ], [ %p.nat30, %or.rhs22 ], !dbg !186
  %or.l32 = trunc i64 %or31 to i1, !dbg !186
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !186

or.rhs33:                                         ; preds = %or.merge23
  %self35 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6436 = ptrtoint ptr %self35 to i64, !dbg !186
  %etag37 = call i64 @TokenKind.Star(), !dbg !186
  %a.ptr38 = inttoptr i64 %v.i6436 to ptr, !dbg !186
  %a.ptr39 = inttoptr i64 %etag37 to ptr, !dbg !186
  %call40 = call i1 @Parser.check(ptr %a.ptr38, ptr %a.ptr39), !dbg !186
  %p.nat41 = zext i1 %call40 to i64, !dbg !186
  br label %or.merge34, !dbg !186

or.merge34:                                       ; preds = %or.rhs33, %or.merge23
  %or42 = phi i64 [ 1, %or.merge23 ], [ %p.nat41, %or.rhs33 ], !dbg !186
  %r.i1 = trunc i64 %or42 to i1, !dbg !186
  ret i1 %r.i1, !dbg !186
}

declare i64 @Parser.parse_type(i64)

declare i64 @TokenKind.Plus()

define ptr @Parser.parse_where_clauses(ptr %0) !dbg !187 {
entry:
  %self = alloca ptr, align 8, !dbg !160
  store ptr %0, ptr %self, align 8, !dbg !160
  %clauses = alloca i64, align 8, !dbg !195
  %call = call i64 @List.new(), !dbg !195
  store i64 %call, ptr %clauses, align 8, !dbg !195
    #dbg_declare(ptr %clauses, !189, !DIExpression(), !196)
  %self1 = load ptr, ptr %self, align 8, !dbg !195
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !195
  %etag = call i64 @TokenKind.KwWhere(), !dbg !195
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !195
  %a.ptr2 = inttoptr i64 %etag to ptr, !dbg !195
  %call3 = call i1 @Parser.check(ptr %a.ptr, ptr %a.ptr2), !dbg !195
  %p.nat = zext i1 %call3 to i64, !dbg !195
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !195
  %not = zext i1 %not.cmp to i64, !dbg !195
  %cond = trunc i64 %not to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %entry
  %clauses4 = load i64, ptr %clauses, align 8, !dbg !197
  %ret.ptr = inttoptr i64 %clauses4 to ptr, !dbg !197
  ret ptr %ret.ptr, !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %self5 = load ptr, ptr %self, align 8, !dbg !197
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !197
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !197
  %call8 = call i64 @Parser.advance(ptr %a.ptr7), !dbg !197
  %steps = alloca i64, align 8, !dbg !198
  store i64 0, ptr %steps, align 8, !dbg !198
    #dbg_declare(ptr %steps, !190, !DIExpression(), !199)
  br label %while.cond, !dbg !200

while.cond:                                       ; preds = %merge165, %merge
  %self9 = load ptr, ptr %self, align 8, !dbg !200
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !200
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !200
  %call12 = call i1 @Parser.at_end(ptr %a.ptr11), !dbg !200
  %p.nat13 = zext i1 %call12 to i64, !dbg !200
  %not.cmp14 = icmp eq i64 %p.nat13, 0, !dbg !200
  %not15 = zext i1 %not.cmp14 to i64, !dbg !200
  %cond16 = trunc i64 %not15 to i1, !dbg !200
  br i1 %cond16, label %while.body, label %while.end, !dbg !200

while.body:                                       ; preds = %while.cond
  %steps17 = load i64, ptr %steps, align 8, !dbg !200
  %ge = icmp sge i64 %steps17, 256, !dbg !200
  %ge.i64 = zext i1 %ge to i64, !dbg !200
  %cond18 = trunc i64 %ge.i64 to i1, !dbg !200
  br i1 %cond18, label %then19, label %else20, !dbg !200

while.end:                                        ; preds = %then163, %then19, %while.cond
  %clauses172 = load i64, ptr %clauses, align 8, !dbg !201
  %ret.ptr173 = inttoptr i64 %clauses172 to ptr, !dbg !201
  ret ptr %ret.ptr173, !dbg !201

then19:                                           ; preds = %while.body
  %self22 = load ptr, ptr %self, align 8, !dbg !200
  %v.i6423 = ptrtoint ptr %self22 to i64, !dbg !200
  %self24 = load ptr, ptr %self, align 8, !dbg !200
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !200
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !200
  %call27 = call i64 @Parser.cur_pos(ptr %a.ptr26), !dbg !200
  %a.ptr28 = inttoptr i64 %v.i6423 to ptr, !dbg !200
  %a.ptr29 = inttoptr i64 %call27 to ptr, !dbg !200
  call void @Parser.error(ptr %a.ptr28, ptr %a.ptr29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !200
  br label %while.end, !dbg !202

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !202

merge21:                                          ; preds = %else20, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else20 ], !dbg !202
  %cur = load i64, ptr %steps, align 8, !dbg !203
  %addaug = add i64 %cur, 1, !dbg !203
  store i64 %addaug, ptr %steps, align 8, !dbg !203
  %self30 = load ptr, ptr %self, align 8, !dbg !204
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !204
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !204
  %call33 = call i64 @Parser.cur_pos(ptr %a.ptr32), !dbg !204
  %clause_pos = alloca i64, align 8, !dbg !204
  store i64 %call33, ptr %clause_pos, align 8, !dbg !204
    #dbg_declare(ptr %clause_pos, !191, !DIExpression(), !205)
  %type_name = alloca ptr, align 8, !dbg !206
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !206
    #dbg_declare(ptr %type_name, !192, !DIExpression(), !207)
  %self34 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6435 = ptrtoint ptr %self34 to i64, !dbg !206
  %etag36 = call i64 @TokenKind.Ident(), !dbg !206
  %a.ptr37 = inttoptr i64 %v.i6435 to ptr, !dbg !206
  %a.ptr38 = inttoptr i64 %etag36 to ptr, !dbg !206
  %call39 = call i1 @Parser.check(ptr %a.ptr37, ptr %a.ptr38), !dbg !206
  %p.nat40 = zext i1 %call39 to i64, !dbg !206
  %cond41 = trunc i64 %p.nat40 to i1, !dbg !206
  br i1 %cond41, label %then42, label %else43, !dbg !206

post.break:                                       ; No predecessors!
  br label %merge21, !dbg !202

then42:                                           ; preds = %merge21
  %self45 = load ptr, ptr %self, align 8, !dbg !208
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !208
  %a.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !208
  %call48 = call ptr @Parser.advance_lexeme(ptr %a.ptr47), !dbg !208
  %r.nat = ptrtoint ptr %call48 to i64, !dbg !208
  store i64 %r.nat, ptr %type_name, align 8, !dbg !208
  br label %merge44, !dbg !208

else43:                                           ; preds = %merge21
  %self49 = load ptr, ptr %self, align 8, !dbg !208
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !208
  %self51 = load ptr, ptr %self, align 8, !dbg !208
  %v.i6452 = ptrtoint ptr %self51 to i64, !dbg !208
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !208
  %call54 = call i64 @Parser.cur_pos(ptr %a.ptr53), !dbg !208
  %a.ptr55 = inttoptr i64 %v.i6450 to ptr, !dbg !208
  %a.ptr56 = inttoptr i64 %call54 to ptr, !dbg !208
  call void @Parser.error(ptr %a.ptr55, ptr %a.ptr56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !208
  %self57 = load ptr, ptr %self, align 8, !dbg !208
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !208
  %a.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !208
  %call60 = call i1 @Parser.at_end(ptr %a.ptr59), !dbg !208
  %p.nat61 = zext i1 %call60 to i64, !dbg !208
  %not.cmp62 = icmp eq i64 %p.nat61, 0, !dbg !208
  %not63 = zext i1 %not.cmp62 to i64, !dbg !208
  %cond64 = trunc i64 %not63 to i1, !dbg !208
  br i1 %cond64, label %then65, label %else66, !dbg !208

merge44:                                          ; preds = %merge67, %then42
  %ifval73 = phi i64 [ %r.nat, %then42 ], [ %ifval72, %merge67 ], !dbg !208
  %self74 = load ptr, ptr %self, align 8, !dbg !208
  %v.i6475 = ptrtoint ptr %self74 to i64, !dbg !208
  %etag76 = call i64 @TokenKind.Colon(), !dbg !208
  %a.ptr77 = inttoptr i64 %v.i6475 to ptr, !dbg !208
  %a.ptr78 = inttoptr i64 %etag76 to ptr, !dbg !208
  %call79 = call i64 @Parser.expect(ptr %a.ptr77, ptr %a.ptr78), !dbg !208
  %bounds = alloca i64, align 8, !dbg !209
  %call80 = call i64 @List.new(), !dbg !209
  store i64 %call80, ptr %bounds, align 8, !dbg !209
    #dbg_declare(ptr %bounds, !193, !DIExpression(), !210)
  %self81 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6482 = ptrtoint ptr %self81 to i64, !dbg !209
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !209
  %call84 = call i1 @Parser.is_type_start_token(ptr %a.ptr83), !dbg !209
  %p.nat85 = zext i1 %call84 to i64, !dbg !209
  %cond86 = trunc i64 %p.nat85 to i1, !dbg !209
  br i1 %cond86, label %then87, label %else88, !dbg !209

then65:                                           ; preds = %else43
  %self68 = load ptr, ptr %self, align 8, !dbg !208
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !208
  %a.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !208
  %call71 = call i64 @Parser.advance(ptr %a.ptr70), !dbg !208
  br label %merge67, !dbg !208

else66:                                           ; preds = %else43
  br label %merge67, !dbg !208

merge67:                                          ; preds = %else66, %then65
  %ifval72 = phi i64 [ %call71, %then65 ], [ 0, %else66 ], !dbg !208
  br label %merge44, !dbg !208

then87:                                           ; preds = %merge44
  %bounds90 = load i64, ptr %bounds, align 8, !dbg !209
  %self91 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6492 = ptrtoint ptr %self91 to i64, !dbg !209
  %call93 = call i64 @Parser.parse_type(i64 %v.i6492), !dbg !209
  %call94 = call i64 @List.push(i64 %bounds90, i64 %call93), !dbg !209
  %bound_steps = alloca i64, align 8, !dbg !211
  store i64 0, ptr %bound_steps, align 8, !dbg !211
    #dbg_declare(ptr %bound_steps, !194, !DIExpression(), !212)
  br label %while.cond95, !dbg !213

else88:                                           ; preds = %merge44
  %self137 = load ptr, ptr %self, align 8, !dbg !214
  %v.i64138 = ptrtoint ptr %self137 to i64, !dbg !214
  %self139 = load ptr, ptr %self, align 8, !dbg !214
  %v.i64140 = ptrtoint ptr %self139 to i64, !dbg !214
  %a.ptr141 = inttoptr i64 %v.i64140 to ptr, !dbg !214
  %call142 = call i64 @Parser.cur_pos(ptr %a.ptr141), !dbg !214
  %a.ptr143 = inttoptr i64 %v.i64138 to ptr, !dbg !214
  %a.ptr144 = inttoptr i64 %call142 to ptr, !dbg !214
  call void @Parser.error(ptr %a.ptr143, ptr %a.ptr144, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !214
  br label %merge89, !dbg !214

merge89:                                          ; preds = %else88, %while.end97
  %ifval145 = phi i64 [ 0, %while.end97 ], [ 0, %else88 ], !dbg !214
  %clauses146 = load i64, ptr %clauses, align 8, !dbg !214
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !214
  %type_name147 = load ptr, ptr %type_name, align 8, !dbg !214
  %v.i64148 = ptrtoint ptr %type_name147 to i64, !dbg !214
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !214
  store i64 %v.i64148, ptr %field, align 8, !dbg !214
  %field149 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !214
  store i64 %call33, ptr %field149, align 8, !dbg !214
  %bounds150 = load i64, ptr %bounds, align 8, !dbg !214
  %field151 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !214
  store i64 %bounds150, ptr %field151, align 8, !dbg !214
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !214
  %call152 = call i64 @List.push(i64 %clauses146, i64 %struct.i64), !dbg !214
  %self153 = load ptr, ptr %self, align 8, !dbg !214
  %v.i64154 = ptrtoint ptr %self153 to i64, !dbg !214
  %etag155 = call i64 @TokenKind.Comma(), !dbg !214
  %a.ptr156 = inttoptr i64 %v.i64154 to ptr, !dbg !214
  %a.ptr157 = inttoptr i64 %etag155 to ptr, !dbg !214
  %call158 = call i1 @Parser.check(ptr %a.ptr156, ptr %a.ptr157), !dbg !214
  %p.nat159 = zext i1 %call158 to i64, !dbg !214
  %not.cmp160 = icmp eq i64 %p.nat159, 0, !dbg !214
  %not161 = zext i1 %not.cmp160 to i64, !dbg !214
  %cond162 = trunc i64 %not161 to i1, !dbg !214
  br i1 %cond162, label %then163, label %else164, !dbg !214

while.cond95:                                     ; preds = %merge119, %then87
  %self98 = load ptr, ptr %self, align 8, !dbg !213
  %v.i6499 = ptrtoint ptr %self98 to i64, !dbg !213
  %etag100 = call i64 @TokenKind.Plus(), !dbg !213
  %a.ptr101 = inttoptr i64 %v.i6499 to ptr, !dbg !213
  %a.ptr102 = inttoptr i64 %etag100 to ptr, !dbg !213
  %call103 = call i1 @Parser.check(ptr %a.ptr101, ptr %a.ptr102), !dbg !213
  %p.nat104 = zext i1 %call103 to i64, !dbg !213
  %and.l = trunc i64 %p.nat104 to i1, !dbg !213
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !213

while.body96:                                     ; preds = %and.merge
  %self107 = load ptr, ptr %self, align 8, !dbg !213
  %v.i64108 = ptrtoint ptr %self107 to i64, !dbg !213
  %a.ptr109 = inttoptr i64 %v.i64108 to ptr, !dbg !213
  %call110 = call i64 @Parser.advance(ptr %a.ptr109), !dbg !213
  %self111 = load ptr, ptr %self, align 8, !dbg !213
  %v.i64112 = ptrtoint ptr %self111 to i64, !dbg !213
  %a.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !213
  %call114 = call i1 @Parser.is_type_start_token(ptr %a.ptr113), !dbg !213
  %p.nat115 = zext i1 %call114 to i64, !dbg !213
  %cond116 = trunc i64 %p.nat115 to i1, !dbg !213
  br i1 %cond116, label %then117, label %else118, !dbg !213

while.end97:                                      ; preds = %else118, %and.merge
  br label %merge89, !dbg !214

and.rhs:                                          ; preds = %while.cond95
  %bound_steps105 = load i64, ptr %bound_steps, align 8, !dbg !213
  %lt = icmp slt i64 %bound_steps105, 64, !dbg !213
  %lt.i64 = zext i1 %lt to i64, !dbg !213
  %and.r = trunc i64 %lt.i64 to i1, !dbg !213
  br label %and.merge, !dbg !213

and.merge:                                        ; preds = %and.rhs, %while.cond95
  %and = phi i64 [ 0, %while.cond95 ], [ %lt.i64, %and.rhs ], !dbg !213
  %cond106 = trunc i64 %and to i1, !dbg !213
  br i1 %cond106, label %while.body96, label %while.end97, !dbg !213

then117:                                          ; preds = %while.body96
  %bounds120 = load i64, ptr %bounds, align 8, !dbg !213
  %self121 = load ptr, ptr %self, align 8, !dbg !213
  %v.i64122 = ptrtoint ptr %self121 to i64, !dbg !213
  %call123 = call i64 @Parser.parse_type(i64 %v.i64122), !dbg !213
  %call124 = call i64 @List.push(i64 %bounds120, i64 %call123), !dbg !213
  br label %merge119, !dbg !213

else118:                                          ; preds = %while.body96
  %self125 = load ptr, ptr %self, align 8, !dbg !213
  %v.i64126 = ptrtoint ptr %self125 to i64, !dbg !213
  %self127 = load ptr, ptr %self, align 8, !dbg !213
  %v.i64128 = ptrtoint ptr %self127 to i64, !dbg !213
  %a.ptr129 = inttoptr i64 %v.i64128 to ptr, !dbg !213
  %call130 = call i64 @Parser.cur_pos(ptr %a.ptr129), !dbg !213
  %a.ptr131 = inttoptr i64 %v.i64126 to ptr, !dbg !213
  %a.ptr132 = inttoptr i64 %call130 to ptr, !dbg !213
  call void @Parser.error(ptr %a.ptr131, ptr %a.ptr132, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !213
  br label %while.end97, !dbg !215

merge119:                                         ; preds = %post.break133, %then117
  %ifval134 = phi i64 [ %call124, %then117 ], [ 0, %post.break133 ], !dbg !215
  %cur135 = load i64, ptr %bound_steps, align 8, !dbg !214
  %addaug136 = add i64 %cur135, 1, !dbg !214
  store i64 %addaug136, ptr %bound_steps, align 8, !dbg !214
  br label %while.cond95, !dbg !214

post.break133:                                    ; No predecessors!
  br label %merge119, !dbg !215

then163:                                          ; preds = %merge89
  br label %while.end, !dbg !216

else164:                                          ; preds = %merge89
  br label %merge165, !dbg !216

merge165:                                         ; preds = %else164, %post.break166
  %ifval167 = phi i64 [ 0, %post.break166 ], [ 0, %else164 ], !dbg !216
  %self168 = load ptr, ptr %self, align 8, !dbg !216
  %v.i64169 = ptrtoint ptr %self168 to i64, !dbg !216
  %a.ptr170 = inttoptr i64 %v.i64169 to ptr, !dbg !216
  %call171 = call i64 @Parser.advance(ptr %a.ptr170), !dbg !216
  br label %while.cond, !dbg !216

post.break166:                                    ; No predecessors!
  br label %merge165, !dbg !216
}

declare i64 @TokenKind.KwWhere()

define ptr @Parser.parse_params(ptr %0) !dbg !177 {
entry:
  %self = alloca ptr, align 8, !dbg !201
  store ptr %0, ptr %self, align 8, !dbg !201
  %params = alloca i64, align 8, !dbg !217
  %call = call i64 @List.new(), !dbg !217
  store i64 %call, ptr %params, align 8, !dbg !217
    #dbg_declare(ptr %params, !179, !DIExpression(), !218)
  %self1 = load ptr, ptr %self, align 8, !dbg !217
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !217
  %etag = call i64 @TokenKind.RParen(), !dbg !217
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !217
  %a.ptr2 = inttoptr i64 %etag to ptr, !dbg !217
  %call3 = call i1 @Parser.check(ptr %a.ptr, ptr %a.ptr2), !dbg !217
  %p.nat = zext i1 %call3 to i64, !dbg !217
  %cond = trunc i64 %p.nat to i1, !dbg !217
  br i1 %cond, label %then, label %else, !dbg !217

then:                                             ; preds = %entry
  %params4 = load i64, ptr %params, align 8, !dbg !219
  %ret.ptr = inttoptr i64 %params4 to ptr, !dbg !219
  ret ptr %ret.ptr, !dbg !219

else:                                             ; preds = %entry
  br label %merge, !dbg !219

merge:                                            ; preds = %else
  %param_steps = alloca i64, align 8, !dbg !220
  store i64 0, ptr %param_steps, align 8, !dbg !220
    #dbg_declare(ptr %param_steps, !180, !DIExpression(), !221)
  br label %while.cond, !dbg !222

while.cond:                                       ; preds = %merge278, %merge207, %merge99, %merge
  %self5 = load ptr, ptr %self, align 8, !dbg !222
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !222
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !222
  %call8 = call i1 @Parser.at_end(ptr %a.ptr7), !dbg !222
  %p.nat9 = zext i1 %call8 to i64, !dbg !222
  %not.cmp = icmp eq i64 %p.nat9, 0, !dbg !222
  %not = zext i1 %not.cmp to i64, !dbg !222
  %cond10 = trunc i64 %not to i1, !dbg !222
  br i1 %cond10, label %while.body, label %while.end, !dbg !222

while.body:                                       ; preds = %while.cond
  %self11 = load ptr, ptr %self, align 8, !dbg !222
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !222
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !222
  call void @Parser.skip_newlines(ptr %a.ptr13), !dbg !222
  %self14 = load ptr, ptr %self, align 8, !dbg !222
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !222
  %etag16 = call i64 @TokenKind.RParen(), !dbg !222
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !222
  %a.ptr18 = inttoptr i64 %etag16 to ptr, !dbg !222
  %call19 = call i1 @Parser.check(ptr %a.ptr17, ptr %a.ptr18), !dbg !222
  %p.nat20 = zext i1 %call19 to i64, !dbg !222
  %cond21 = trunc i64 %p.nat20 to i1, !dbg !222
  br i1 %cond21, label %then22, label %else23, !dbg !222

while.end:                                        ; preds = %then205, %then63, %then27, %then22, %while.cond
  %params298 = load i64, ptr %params, align 8, !dbg !176
  %ret.ptr299 = inttoptr i64 %params298 to ptr, !dbg !176
  ret ptr %ret.ptr299, !dbg !176

then22:                                           ; preds = %while.body
  br label %while.end, !dbg !223

else23:                                           ; preds = %while.body
  br label %merge24, !dbg !223

merge24:                                          ; preds = %else23, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else23 ], !dbg !223
  %param_steps25 = load i64, ptr %param_steps, align 8, !dbg !223
  %ge = icmp sge i64 %param_steps25, 512, !dbg !223
  %ge.i64 = zext i1 %ge to i64, !dbg !223
  %cond26 = trunc i64 %ge.i64 to i1, !dbg !223
  br i1 %cond26, label %then27, label %else28, !dbg !223

post.break:                                       ; No predecessors!
  br label %merge24, !dbg !223

then27:                                           ; preds = %merge24
  %self30 = load ptr, ptr %self, align 8, !dbg !223
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !223
  %self32 = load ptr, ptr %self, align 8, !dbg !223
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !223
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !223
  %call35 = call i64 @Parser.cur_pos(ptr %a.ptr34), !dbg !223
  %a.ptr36 = inttoptr i64 %v.i6431 to ptr, !dbg !223
  %a.ptr37 = inttoptr i64 %call35 to ptr, !dbg !223
  call void @Parser.error(ptr %a.ptr36, ptr %a.ptr37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !223
  br label %while.end, !dbg !224

else28:                                           ; preds = %merge24
  br label %merge29, !dbg !224

merge29:                                          ; preds = %else28, %post.break38
  %ifval39 = phi i64 [ 0, %post.break38 ], [ 0, %else28 ], !dbg !224
  %cur = load i64, ptr %param_steps, align 8, !dbg !225
  %addaug = add i64 %cur, 1, !dbg !225
  store i64 %addaug, ptr %param_steps, align 8, !dbg !225
  %params40 = load i64, ptr %params, align 8, !dbg !225
  %call41 = call i64 @List.len(i64 %params40), !dbg !225
  %gt = icmp sgt i64 %call41, 0, !dbg !225
  %gt.i64 = zext i1 %gt to i64, !dbg !225
  %cond42 = trunc i64 %gt.i64 to i1, !dbg !225
  br i1 %cond42, label %then43, label %else44, !dbg !225

post.break38:                                     ; No predecessors!
  br label %merge29, !dbg !224

then43:                                           ; preds = %merge29
  %self46 = load ptr, ptr %self, align 8, !dbg !225
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !225
  %etag48 = call i64 @TokenKind.Comma(), !dbg !225
  %a.ptr49 = inttoptr i64 %v.i6447 to ptr, !dbg !225
  %a.ptr50 = inttoptr i64 %etag48 to ptr, !dbg !225
  %call51 = call i64 @Parser.expect(ptr %a.ptr49, ptr %a.ptr50), !dbg !225
  %self52 = load ptr, ptr %self, align 8, !dbg !225
  %v.i6453 = ptrtoint ptr %self52 to i64, !dbg !225
  %a.ptr54 = inttoptr i64 %v.i6453 to ptr, !dbg !225
  call void @Parser.skip_newlines(ptr %a.ptr54), !dbg !225
  %self55 = load ptr, ptr %self, align 8, !dbg !225
  %v.i6456 = ptrtoint ptr %self55 to i64, !dbg !225
  %etag57 = call i64 @TokenKind.RParen(), !dbg !225
  %a.ptr58 = inttoptr i64 %v.i6456 to ptr, !dbg !225
  %a.ptr59 = inttoptr i64 %etag57 to ptr, !dbg !225
  %call60 = call i1 @Parser.check(ptr %a.ptr58, ptr %a.ptr59), !dbg !225
  %p.nat61 = zext i1 %call60 to i64, !dbg !225
  %cond62 = trunc i64 %p.nat61 to i1, !dbg !225
  br i1 %cond62, label %then63, label %else64, !dbg !225

else44:                                           ; preds = %merge29
  br label %merge45, !dbg !226

merge45:                                          ; preds = %else44, %merge65
  %ifval68 = phi i64 [ %ifval67, %merge65 ], [ 0, %else44 ], !dbg !226
  %self69 = load ptr, ptr %self, align 8, !dbg !227
  %v.i6470 = ptrtoint ptr %self69 to i64, !dbg !227
  %a.ptr71 = inttoptr i64 %v.i6470 to ptr, !dbg !227
  %call72 = call i64 @Parser.cur_pos(ptr %a.ptr71), !dbg !227
  %param_pos = alloca i64, align 8, !dbg !227
  store i64 %call72, ptr %param_pos, align 8, !dbg !227
    #dbg_declare(ptr %param_pos, !181, !DIExpression(), !228)
  %self73 = load ptr, ptr %self, align 8, !dbg !227
  %v.i6474 = ptrtoint ptr %self73 to i64, !dbg !227
  %etag75 = call i64 @TokenKind.KwSelf(), !dbg !227
  %a.ptr76 = inttoptr i64 %v.i6474 to ptr, !dbg !227
  %a.ptr77 = inttoptr i64 %etag75 to ptr, !dbg !227
  %call78 = call i1 @Parser.check(ptr %a.ptr76, ptr %a.ptr77), !dbg !227
  %p.nat79 = zext i1 %call78 to i64, !dbg !227
  %cond80 = trunc i64 %p.nat79 to i1, !dbg !227
  br i1 %cond80, label %then81, label %else82, !dbg !227

then63:                                           ; preds = %then43
  br label %while.end, !dbg !226

else64:                                           ; preds = %then43
  br label %merge65, !dbg !226

merge65:                                          ; preds = %else64, %post.break66
  %ifval67 = phi i64 [ 0, %post.break66 ], [ 0, %else64 ], !dbg !226
  br label %merge45, !dbg !226

post.break66:                                     ; No predecessors!
  br label %merge65, !dbg !226

then81:                                           ; preds = %merge45
  %self84 = load ptr, ptr %self, align 8, !dbg !227
  %v.i6485 = ptrtoint ptr %self84 to i64, !dbg !227
  %a.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !227
  %call87 = call i64 @Parser.advance(ptr %a.ptr86), !dbg !227
  %self_type = alloca ptr, align 8, !dbg !229
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !229
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !229
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !229
  %field88 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !229
  store i64 %call72, ptr %field88, align 8, !dbg !229
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !229
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !229
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !229
  store i64 %enum.i64, ptr %self_type, align 8, !dbg !229
    #dbg_declare(ptr %self_type, !182, !DIExpression(), !230)
  %self89 = load ptr, ptr %self, align 8, !dbg !229
  %v.i6490 = ptrtoint ptr %self89 to i64, !dbg !229
  %etag91 = call i64 @TokenKind.Colon(), !dbg !229
  %a.ptr92 = inttoptr i64 %v.i6490 to ptr, !dbg !229
  %a.ptr93 = inttoptr i64 %etag91 to ptr, !dbg !229
  %call94 = call i1 @Parser.check(ptr %a.ptr92, ptr %a.ptr93), !dbg !229
  %p.nat95 = zext i1 %call94 to i64, !dbg !229
  %cond96 = trunc i64 %p.nat95 to i1, !dbg !229
  br i1 %cond96, label %then97, label %else98, !dbg !229

else82:                                           ; preds = %merge45
  br label %merge83, !dbg !231

merge83:                                          ; preds = %else82, %post.cont
  %ifval137 = phi i64 [ 0, %post.cont ], [ 0, %else82 ], !dbg !231
  %self138 = load ptr, ptr %self, align 8, !dbg !231
  %v.i64139 = ptrtoint ptr %self138 to i64, !dbg !231
  %etag140 = call i64 @TokenKind.Ident(), !dbg !231
  %a.ptr141 = inttoptr i64 %v.i64139 to ptr, !dbg !231
  %a.ptr142 = inttoptr i64 %etag140 to ptr, !dbg !231
  %call143 = call i1 @Parser.check(ptr %a.ptr141, ptr %a.ptr142), !dbg !231
  %p.nat144 = zext i1 %call143 to i64, !dbg !231
  %not.cmp145 = icmp eq i64 %p.nat144, 0, !dbg !231
  %not146 = zext i1 %not.cmp145 to i64, !dbg !231
  %cond147 = trunc i64 %not146 to i1, !dbg !231
  br i1 %cond147, label %then148, label %else149, !dbg !231

then97:                                           ; preds = %then81
  %self100 = load ptr, ptr %self, align 8, !dbg !229
  %v.i64101 = ptrtoint ptr %self100 to i64, !dbg !229
  %a.ptr102 = inttoptr i64 %v.i64101 to ptr, !dbg !229
  %call103 = call i64 @Parser.advance(ptr %a.ptr102), !dbg !229
  %self104 = load ptr, ptr %self, align 8, !dbg !229
  %v.i64105 = ptrtoint ptr %self104 to i64, !dbg !229
  %a.ptr106 = inttoptr i64 %v.i64105 to ptr, !dbg !229
  %call107 = call i1 @Parser.is_type_start_token(ptr %a.ptr106), !dbg !229
  %p.nat108 = zext i1 %call107 to i64, !dbg !229
  %cond109 = trunc i64 %p.nat108 to i1, !dbg !229
  br i1 %cond109, label %then110, label %else111, !dbg !229

else98:                                           ; preds = %then81
  br label %merge99, !dbg !232

merge99:                                          ; preds = %else98, %merge112
  %ifval125 = phi i64 [ %ifval124, %merge112 ], [ 0, %else98 ], !dbg !232
  %params126 = load i64, ptr %params, align 8, !dbg !232
  %struct127 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !232
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct127, i32 0, i32 0, !dbg !232
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %field128, align 8, !dbg !232
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct127, i32 0, i32 1, !dbg !232
  store i64 %call72, ptr %field129, align 8, !dbg !232
  %self_type130 = load ptr, ptr %self_type, align 8, !dbg !232
  %v.i64131 = ptrtoint ptr %self_type130 to i64, !dbg !232
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct127, i32 0, i32 2, !dbg !232
  store i64 %v.i64131, ptr %field132, align 8, !dbg !232
  %etag133 = call i64 @Option.None(), !dbg !232
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct127, i32 0, i32 3, !dbg !232
  store i64 %etag133, ptr %field134, align 8, !dbg !232
  %struct.i64135 = ptrtoint ptr %struct127 to i64, !dbg !232
  %call136 = call i64 @List.push(i64 %params126, i64 %struct.i64135), !dbg !232
  br label %while.cond, !dbg !231

then110:                                          ; preds = %then97
  %self113 = load ptr, ptr %self, align 8, !dbg !232
  %v.i64114 = ptrtoint ptr %self113 to i64, !dbg !232
  %call115 = call i64 @Parser.parse_type(i64 %v.i64114), !dbg !232
  store i64 %call115, ptr %self_type, align 8, !dbg !232
  br label %merge112, !dbg !232

else111:                                          ; preds = %then97
  %self116 = load ptr, ptr %self, align 8, !dbg !232
  %v.i64117 = ptrtoint ptr %self116 to i64, !dbg !232
  %self118 = load ptr, ptr %self, align 8, !dbg !232
  %v.i64119 = ptrtoint ptr %self118 to i64, !dbg !232
  %a.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !232
  %call121 = call i64 @Parser.cur_pos(ptr %a.ptr120), !dbg !232
  %a.ptr122 = inttoptr i64 %v.i64117 to ptr, !dbg !232
  %a.ptr123 = inttoptr i64 %call121 to ptr, !dbg !232
  call void @Parser.error(ptr %a.ptr122, ptr %a.ptr123, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !232
  br label %merge112, !dbg !232

merge112:                                         ; preds = %else111, %then110
  %ifval124 = phi i64 [ %call115, %then110 ], [ 0, %else111 ], !dbg !232
  br label %merge99, !dbg !232

post.cont:                                        ; No predecessors!
  br label %merge83, !dbg !231

then148:                                          ; preds = %merge83
  %self151 = load ptr, ptr %self, align 8, !dbg !231
  %v.i64152 = ptrtoint ptr %self151 to i64, !dbg !231
  %self153 = load ptr, ptr %self, align 8, !dbg !231
  %v.i64154 = ptrtoint ptr %self153 to i64, !dbg !231
  %a.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !231
  %call156 = call i64 @Parser.cur_pos(ptr %a.ptr155), !dbg !231
  %a.ptr157 = inttoptr i64 %v.i64152 to ptr, !dbg !231
  %a.ptr158 = inttoptr i64 %call156 to ptr, !dbg !231
  call void @Parser.error(ptr %a.ptr157, ptr %a.ptr158, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !231
  br label %while.cond159, !dbg !233

else149:                                          ; preds = %merge83
  br label %merge150, !dbg !234

merge150:                                         ; preds = %else149, %post.cont210
  %ifval211 = phi i64 [ 0, %post.cont210 ], [ 0, %else149 ], !dbg !234
  %self212 = load ptr, ptr %self, align 8, !dbg !235
  %v.i64213 = ptrtoint ptr %self212 to i64, !dbg !235
  %a.ptr214 = inttoptr i64 %v.i64213 to ptr, !dbg !235
  %call215 = call ptr @Parser.advance_lexeme(ptr %a.ptr214), !dbg !235
  %r.nat = ptrtoint ptr %call215 to i64, !dbg !235
  %name = alloca i64, align 8, !dbg !235
  store i64 %r.nat, ptr %name, align 8, !dbg !235
    #dbg_declare(ptr %name, !183, !DIExpression(), !236)
  %typ = alloca ptr, align 8, !dbg !237
  %struct216 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !237
  %field217 = getelementptr inbounds nuw { i64, i64 }, ptr %struct216, i32 0, i32 0, !dbg !237
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %field217, align 8, !dbg !237
  %field218 = getelementptr inbounds nuw { i64, i64 }, ptr %struct216, i32 0, i32 1, !dbg !237
  store i64 %call72, ptr %field218, align 8, !dbg !237
  %struct.i64219 = ptrtoint ptr %struct216 to i64, !dbg !237
  %enum.ptr220 = call ptr @TypeExpr.Named(i64 %struct.i64219), !dbg !237
  %enum.i64221 = ptrtoint ptr %enum.ptr220 to i64, !dbg !237
  store i64 %enum.i64221, ptr %typ, align 8, !dbg !237
    #dbg_declare(ptr %typ, !184, !DIExpression(), !238)
  %self222 = load ptr, ptr %self, align 8, !dbg !237
  %v.i64223 = ptrtoint ptr %self222 to i64, !dbg !237
  %etag224 = call i64 @TokenKind.Colon(), !dbg !237
  %a.ptr225 = inttoptr i64 %v.i64223 to ptr, !dbg !237
  %a.ptr226 = inttoptr i64 %etag224 to ptr, !dbg !237
  %call227 = call i1 @Parser.check(ptr %a.ptr225, ptr %a.ptr226), !dbg !237
  %p.nat228 = zext i1 %call227 to i64, !dbg !237
  %cond229 = trunc i64 %p.nat228 to i1, !dbg !237
  br i1 %cond229, label %then230, label %else231, !dbg !237

while.cond159:                                    ; preds = %while.body160, %then148
  %self162 = load ptr, ptr %self, align 8, !dbg !233
  %v.i64163 = ptrtoint ptr %self162 to i64, !dbg !233
  %etag164 = call i64 @TokenKind.Comma(), !dbg !233
  %a.ptr165 = inttoptr i64 %v.i64163 to ptr, !dbg !233
  %a.ptr166 = inttoptr i64 %etag164 to ptr, !dbg !233
  %call167 = call i1 @Parser.check(ptr %a.ptr165, ptr %a.ptr166), !dbg !233
  %p.nat168 = zext i1 %call167 to i64, !dbg !233
  %not.cmp169 = icmp eq i64 %p.nat168, 0, !dbg !233
  %not170 = zext i1 %not.cmp169 to i64, !dbg !233
  %and.l = trunc i64 %not170 to i1, !dbg !233
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !233

while.body160:                                    ; preds = %and.merge182
  %self193 = load ptr, ptr %self, align 8, !dbg !233
  %v.i64194 = ptrtoint ptr %self193 to i64, !dbg !233
  %a.ptr195 = inttoptr i64 %v.i64194 to ptr, !dbg !233
  %call196 = call i64 @Parser.advance(ptr %a.ptr195), !dbg !233
  br label %while.cond159, !dbg !233

while.end161:                                     ; preds = %and.merge182
  %self197 = load ptr, ptr %self, align 8, !dbg !233
  %v.i64198 = ptrtoint ptr %self197 to i64, !dbg !233
  %etag199 = call i64 @TokenKind.RParen(), !dbg !233
  %a.ptr200 = inttoptr i64 %v.i64198 to ptr, !dbg !233
  %a.ptr201 = inttoptr i64 %etag199 to ptr, !dbg !233
  %call202 = call i1 @Parser.check(ptr %a.ptr200, ptr %a.ptr201), !dbg !233
  %p.nat203 = zext i1 %call202 to i64, !dbg !233
  %cond204 = trunc i64 %p.nat203 to i1, !dbg !233
  br i1 %cond204, label %then205, label %else206, !dbg !233

and.rhs:                                          ; preds = %while.cond159
  %self171 = load ptr, ptr %self, align 8, !dbg !233
  %v.i64172 = ptrtoint ptr %self171 to i64, !dbg !233
  %etag173 = call i64 @TokenKind.RParen(), !dbg !233
  %a.ptr174 = inttoptr i64 %v.i64172 to ptr, !dbg !233
  %a.ptr175 = inttoptr i64 %etag173 to ptr, !dbg !233
  %call176 = call i1 @Parser.check(ptr %a.ptr174, ptr %a.ptr175), !dbg !233
  %p.nat177 = zext i1 %call176 to i64, !dbg !233
  %not.cmp178 = icmp eq i64 %p.nat177, 0, !dbg !233
  %not179 = zext i1 %not.cmp178 to i64, !dbg !233
  %and.r = trunc i64 %not179 to i1, !dbg !233
  br label %and.merge, !dbg !233

and.merge:                                        ; preds = %and.rhs, %while.cond159
  %and = phi i64 [ 0, %while.cond159 ], [ %not179, %and.rhs ], !dbg !233
  %and.l180 = trunc i64 %and to i1, !dbg !233
  br i1 %and.l180, label %and.rhs181, label %and.merge182, !dbg !233

and.rhs181:                                       ; preds = %and.merge
  %self183 = load ptr, ptr %self, align 8, !dbg !233
  %v.i64184 = ptrtoint ptr %self183 to i64, !dbg !233
  %a.ptr185 = inttoptr i64 %v.i64184 to ptr, !dbg !233
  %call186 = call i1 @Parser.at_end(ptr %a.ptr185), !dbg !233
  %p.nat187 = zext i1 %call186 to i64, !dbg !233
  %not.cmp188 = icmp eq i64 %p.nat187, 0, !dbg !233
  %not189 = zext i1 %not.cmp188 to i64, !dbg !233
  %and.r190 = trunc i64 %not189 to i1, !dbg !233
  br label %and.merge182, !dbg !233

and.merge182:                                     ; preds = %and.rhs181, %and.merge
  %and191 = phi i64 [ 0, %and.merge ], [ %not189, %and.rhs181 ], !dbg !233
  %cond192 = trunc i64 %and191 to i1, !dbg !233
  br i1 %cond192, label %while.body160, label %while.end161, !dbg !233

then205:                                          ; preds = %while.end161
  br label %while.end, !dbg !239

else206:                                          ; preds = %while.end161
  br label %merge207, !dbg !239

merge207:                                         ; preds = %else206, %post.break208
  %ifval209 = phi i64 [ 0, %post.break208 ], [ 0, %else206 ], !dbg !239
  br label %while.cond, !dbg !234

post.break208:                                    ; No predecessors!
  br label %merge207, !dbg !239

post.cont210:                                     ; No predecessors!
  br label %merge150, !dbg !234

then230:                                          ; preds = %merge150
  %self233 = load ptr, ptr %self, align 8, !dbg !237
  %v.i64234 = ptrtoint ptr %self233 to i64, !dbg !237
  %a.ptr235 = inttoptr i64 %v.i64234 to ptr, !dbg !237
  %call236 = call i64 @Parser.advance(ptr %a.ptr235), !dbg !237
  %self237 = load ptr, ptr %self, align 8, !dbg !237
  %v.i64238 = ptrtoint ptr %self237 to i64, !dbg !237
  %a.ptr239 = inttoptr i64 %v.i64238 to ptr, !dbg !237
  %call240 = call i1 @Parser.is_type_start_token(ptr %a.ptr239), !dbg !237
  %p.nat241 = zext i1 %call240 to i64, !dbg !237
  %cond242 = trunc i64 %p.nat241 to i1, !dbg !237
  br i1 %cond242, label %then243, label %else244, !dbg !237

else231:                                          ; preds = %merge150
  %self258 = load ptr, ptr %self, align 8, !dbg !240
  %v.i64259 = ptrtoint ptr %self258 to i64, !dbg !240
  %self260 = load ptr, ptr %self, align 8, !dbg !240
  %v.i64261 = ptrtoint ptr %self260 to i64, !dbg !240
  %a.ptr262 = inttoptr i64 %v.i64261 to ptr, !dbg !240
  %call263 = call i64 @Parser.cur_pos(ptr %a.ptr262), !dbg !240
  %a.ptr264 = inttoptr i64 %v.i64259 to ptr, !dbg !240
  %a.ptr265 = inttoptr i64 %call263 to ptr, !dbg !240
  call void @Parser.error(ptr %a.ptr264, ptr %a.ptr265, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !240
  br label %merge232, !dbg !240

merge232:                                         ; preds = %else231, %merge245
  %ifval266 = phi i64 [ %ifval257, %merge245 ], [ 0, %else231 ], !dbg !240
  %default_val = alloca i64, align 8, !dbg !241
  %etag267 = call i64 @Option.None(), !dbg !241
  store i64 %etag267, ptr %default_val, align 8, !dbg !241
    #dbg_declare(ptr %default_val, !185, !DIExpression(), !242)
  %self268 = load ptr, ptr %self, align 8, !dbg !241
  %v.i64269 = ptrtoint ptr %self268 to i64, !dbg !241
  %etag270 = call i64 @TokenKind.Assign(), !dbg !241
  %a.ptr271 = inttoptr i64 %v.i64269 to ptr, !dbg !241
  %a.ptr272 = inttoptr i64 %etag270 to ptr, !dbg !241
  %call273 = call i1 @Parser.check(ptr %a.ptr271, ptr %a.ptr272), !dbg !241
  %p.nat274 = zext i1 %call273 to i64, !dbg !241
  %cond275 = trunc i64 %p.nat274 to i1, !dbg !241
  br i1 %cond275, label %then276, label %else277, !dbg !241

then243:                                          ; preds = %then230
  %self246 = load ptr, ptr %self, align 8, !dbg !240
  %v.i64247 = ptrtoint ptr %self246 to i64, !dbg !240
  %call248 = call i64 @Parser.parse_type(i64 %v.i64247), !dbg !240
  store i64 %call248, ptr %typ, align 8, !dbg !240
  br label %merge245, !dbg !240

else244:                                          ; preds = %then230
  %self249 = load ptr, ptr %self, align 8, !dbg !240
  %v.i64250 = ptrtoint ptr %self249 to i64, !dbg !240
  %self251 = load ptr, ptr %self, align 8, !dbg !240
  %v.i64252 = ptrtoint ptr %self251 to i64, !dbg !240
  %a.ptr253 = inttoptr i64 %v.i64252 to ptr, !dbg !240
  %call254 = call i64 @Parser.cur_pos(ptr %a.ptr253), !dbg !240
  %a.ptr255 = inttoptr i64 %v.i64250 to ptr, !dbg !240
  %a.ptr256 = inttoptr i64 %call254 to ptr, !dbg !240
  call void @Parser.error(ptr %a.ptr255, ptr %a.ptr256, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !240
  br label %merge245, !dbg !240

merge245:                                         ; preds = %else244, %then243
  %ifval257 = phi i64 [ %call248, %then243 ], [ 0, %else244 ], !dbg !240
  br label %merge232, !dbg !240

then276:                                          ; preds = %merge232
  %self279 = load ptr, ptr %self, align 8, !dbg !241
  %v.i64280 = ptrtoint ptr %self279 to i64, !dbg !241
  %a.ptr281 = inttoptr i64 %v.i64280 to ptr, !dbg !241
  %call282 = call i64 @Parser.advance(ptr %a.ptr281), !dbg !241
  %tag = call i64 @Option.Some(), !dbg !243
  %self283 = load ptr, ptr %self, align 8, !dbg !243
  %v.i64284 = ptrtoint ptr %self283 to i64, !dbg !243
  %call285 = call i64 @Parser.parse_expr(i64 %v.i64284), !dbg !243
  %shl = shl i64 %call285, 8, !dbg !243
  %enum = or i64 %shl, %tag, !dbg !243
  store i64 %enum, ptr %default_val, align 8, !dbg !243
  br label %merge278, !dbg !243

else277:                                          ; preds = %merge232
  br label %merge278, !dbg !243

merge278:                                         ; preds = %else277, %then276
  %ifval286 = phi i64 [ %enum, %then276 ], [ 0, %else277 ], !dbg !243
  %params287 = load i64, ptr %params, align 8, !dbg !243
  %struct288 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !243
  %field289 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 0, !dbg !243
  store i64 %r.nat, ptr %field289, align 8, !dbg !243
  %field290 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 1, !dbg !243
  store i64 %call72, ptr %field290, align 8, !dbg !243
  %typ291 = load ptr, ptr %typ, align 8, !dbg !243
  %v.i64292 = ptrtoint ptr %typ291 to i64, !dbg !243
  %field293 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 2, !dbg !243
  store i64 %v.i64292, ptr %field293, align 8, !dbg !243
  %default_val294 = load i64, ptr %default_val, align 8, !dbg !243
  %field295 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct288, i32 0, i32 3, !dbg !243
  store i64 %default_val294, ptr %field295, align 8, !dbg !243
  %struct.i64296 = ptrtoint ptr %struct288 to i64, !dbg !243
  %call297 = call i64 @List.push(i64 %params287, i64 %struct.i64296), !dbg !243
  br label %while.cond, !dbg !243
}

declare i64 @TokenKind.RParen()

declare i64 @TokenKind.KwSelf()

declare ptr @TypeExpr.Named(i64)

declare i64 @Option.None()

declare i64 @TokenKind.Assign()

declare i64 @Option.Some()

declare i64 @Parser.parse_expr(i64)

declare i64 @TokenKind.Amp()

declare i64 @TokenKind.LBracket()

declare i64 @TokenKind.KwFn()

declare i64 @TokenKind.Star()

define i1 @Parser.is_decl_start(ptr %0) !dbg !244 {
entry:
  %self = alloca ptr, align 8, !dbg !186
  store ptr %0, ptr %self, align 8, !dbg !186
  %self1 = load ptr, ptr %self, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !186
  %etag = call i64 @TokenKind.KwFn(), !dbg !186
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %a.ptr2 = inttoptr i64 %etag to ptr, !dbg !186
  %call = call i1 @Parser.check(ptr %a.ptr, ptr %a.ptr2), !dbg !186
  %p.nat = zext i1 %call to i64, !dbg !186
  %or.l = trunc i64 %p.nat to i1, !dbg !186
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !186

or.rhs:                                           ; preds = %entry
  %self3 = load ptr, ptr %self, align 8, !dbg !186
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !186
  %etag5 = call i64 @TokenKind.KwStruct(), !dbg !186
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !186
  %a.ptr7 = inttoptr i64 %etag5 to ptr, !dbg !186
  %call8 = call i1 @Parser.check(ptr %a.ptr6, ptr %a.ptr7), !dbg !186
  %p.nat9 = zext i1 %call8 to i64, !dbg !186
  br label %or.merge, !dbg !186

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %p.nat9, %or.rhs ], !dbg !186
  %or.l10 = trunc i64 %or to i1, !dbg !186
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !186

or.rhs11:                                         ; preds = %or.merge
  %self13 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !186
  %etag15 = call i64 @TokenKind.KwEnum(), !dbg !186
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !186
  %a.ptr17 = inttoptr i64 %etag15 to ptr, !dbg !186
  %call18 = call i1 @Parser.check(ptr %a.ptr16, ptr %a.ptr17), !dbg !186
  %p.nat19 = zext i1 %call18 to i64, !dbg !186
  br label %or.merge12, !dbg !186

or.merge12:                                       ; preds = %or.rhs11, %or.merge
  %or20 = phi i64 [ 1, %or.merge ], [ %p.nat19, %or.rhs11 ], !dbg !186
  %or.l21 = trunc i64 %or20 to i1, !dbg !186
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !186

or.rhs22:                                         ; preds = %or.merge12
  %self24 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !186
  %etag26 = call i64 @TokenKind.KwBitfield(), !dbg !186
  %a.ptr27 = inttoptr i64 %v.i6425 to ptr, !dbg !186
  %a.ptr28 = inttoptr i64 %etag26 to ptr, !dbg !186
  %call29 = call i1 @Parser.check(ptr %a.ptr27, ptr %a.ptr28), !dbg !186
  %p.nat30 = zext i1 %call29 to i64, !dbg !186
  br label %or.merge23, !dbg !186

or.merge23:                                       ; preds = %or.rhs22, %or.merge12
  %or31 = phi i64 [ 1, %or.merge12 ], [ %p.nat30, %or.rhs22 ], !dbg !186
  %or.l32 = trunc i64 %or31 to i1, !dbg !186
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !186

or.rhs33:                                         ; preds = %or.merge23
  %self35 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6436 = ptrtoint ptr %self35 to i64, !dbg !186
  %etag37 = call i64 @TokenKind.KwRegister(), !dbg !186
  %a.ptr38 = inttoptr i64 %v.i6436 to ptr, !dbg !186
  %a.ptr39 = inttoptr i64 %etag37 to ptr, !dbg !186
  %call40 = call i1 @Parser.check(ptr %a.ptr38, ptr %a.ptr39), !dbg !186
  %p.nat41 = zext i1 %call40 to i64, !dbg !186
  br label %or.merge34, !dbg !186

or.merge34:                                       ; preds = %or.rhs33, %or.merge23
  %or42 = phi i64 [ 1, %or.merge23 ], [ %p.nat41, %or.rhs33 ], !dbg !186
  %or.l43 = trunc i64 %or42 to i1, !dbg !186
  br i1 %or.l43, label %or.merge45, label %or.rhs44, !dbg !186

or.rhs44:                                         ; preds = %or.merge34
  %self46 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !186
  %etag48 = call i64 @TokenKind.KwPeriph(), !dbg !186
  %a.ptr49 = inttoptr i64 %v.i6447 to ptr, !dbg !186
  %a.ptr50 = inttoptr i64 %etag48 to ptr, !dbg !186
  %call51 = call i1 @Parser.check(ptr %a.ptr49, ptr %a.ptr50), !dbg !186
  %p.nat52 = zext i1 %call51 to i64, !dbg !186
  br label %or.merge45, !dbg !186

or.merge45:                                       ; preds = %or.rhs44, %or.merge34
  %or53 = phi i64 [ 1, %or.merge34 ], [ %p.nat52, %or.rhs44 ], !dbg !186
  %or.l54 = trunc i64 %or53 to i1, !dbg !186
  br i1 %or.l54, label %or.merge56, label %or.rhs55, !dbg !186

or.rhs55:                                         ; preds = %or.merge45
  %self57 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !186
  %etag59 = call i64 @TokenKind.KwImpl(), !dbg !186
  %a.ptr60 = inttoptr i64 %v.i6458 to ptr, !dbg !186
  %a.ptr61 = inttoptr i64 %etag59 to ptr, !dbg !186
  %call62 = call i1 @Parser.check(ptr %a.ptr60, ptr %a.ptr61), !dbg !186
  %p.nat63 = zext i1 %call62 to i64, !dbg !186
  br label %or.merge56, !dbg !186

or.merge56:                                       ; preds = %or.rhs55, %or.merge45
  %or64 = phi i64 [ 1, %or.merge45 ], [ %p.nat63, %or.rhs55 ], !dbg !186
  %or.l65 = trunc i64 %or64 to i1, !dbg !186
  br i1 %or.l65, label %or.merge67, label %or.rhs66, !dbg !186

or.rhs66:                                         ; preds = %or.merge56
  %self68 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !186
  %etag70 = call i64 @TokenKind.KwTrait(), !dbg !186
  %a.ptr71 = inttoptr i64 %v.i6469 to ptr, !dbg !186
  %a.ptr72 = inttoptr i64 %etag70 to ptr, !dbg !186
  %call73 = call i1 @Parser.check(ptr %a.ptr71, ptr %a.ptr72), !dbg !186
  %p.nat74 = zext i1 %call73 to i64, !dbg !186
  br label %or.merge67, !dbg !186

or.merge67:                                       ; preds = %or.rhs66, %or.merge56
  %or75 = phi i64 [ 1, %or.merge56 ], [ %p.nat74, %or.rhs66 ], !dbg !186
  %or.l76 = trunc i64 %or75 to i1, !dbg !186
  br i1 %or.l76, label %or.merge78, label %or.rhs77, !dbg !186

or.rhs77:                                         ; preds = %or.merge67
  %self79 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6480 = ptrtoint ptr %self79 to i64, !dbg !186
  %etag81 = call i64 @TokenKind.KwUse(), !dbg !186
  %a.ptr82 = inttoptr i64 %v.i6480 to ptr, !dbg !186
  %a.ptr83 = inttoptr i64 %etag81 to ptr, !dbg !186
  %call84 = call i1 @Parser.check(ptr %a.ptr82, ptr %a.ptr83), !dbg !186
  %p.nat85 = zext i1 %call84 to i64, !dbg !186
  br label %or.merge78, !dbg !186

or.merge78:                                       ; preds = %or.rhs77, %or.merge67
  %or86 = phi i64 [ 1, %or.merge67 ], [ %p.nat85, %or.rhs77 ], !dbg !186
  %or.l87 = trunc i64 %or86 to i1, !dbg !186
  br i1 %or.l87, label %or.merge89, label %or.rhs88, !dbg !186

or.rhs88:                                         ; preds = %or.merge78
  %self90 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6491 = ptrtoint ptr %self90 to i64, !dbg !186
  %etag92 = call i64 @TokenKind.KwTest(), !dbg !186
  %a.ptr93 = inttoptr i64 %v.i6491 to ptr, !dbg !186
  %a.ptr94 = inttoptr i64 %etag92 to ptr, !dbg !186
  %call95 = call i1 @Parser.check(ptr %a.ptr93, ptr %a.ptr94), !dbg !186
  %p.nat96 = zext i1 %call95 to i64, !dbg !186
  br label %or.merge89, !dbg !186

or.merge89:                                       ; preds = %or.rhs88, %or.merge78
  %or97 = phi i64 [ 1, %or.merge78 ], [ %p.nat96, %or.rhs88 ], !dbg !186
  %or.l98 = trunc i64 %or97 to i1, !dbg !186
  br i1 %or.l98, label %or.merge100, label %or.rhs99, !dbg !186

or.rhs99:                                         ; preds = %or.merge89
  %self101 = load ptr, ptr %self, align 8, !dbg !186
  %v.i64102 = ptrtoint ptr %self101 to i64, !dbg !186
  %etag103 = call i64 @TokenKind.KwType(), !dbg !186
  %a.ptr104 = inttoptr i64 %v.i64102 to ptr, !dbg !186
  %a.ptr105 = inttoptr i64 %etag103 to ptr, !dbg !186
  %call106 = call i1 @Parser.check(ptr %a.ptr104, ptr %a.ptr105), !dbg !186
  %p.nat107 = zext i1 %call106 to i64, !dbg !186
  br label %or.merge100, !dbg !186

or.merge100:                                      ; preds = %or.rhs99, %or.merge89
  %or108 = phi i64 [ 1, %or.merge89 ], [ %p.nat107, %or.rhs99 ], !dbg !186
  %cond = trunc i64 %or108 to i1, !dbg !186
  br i1 %cond, label %then, label %else, !dbg !186

then:                                             ; preds = %or.merge100
  ret i1 true, !dbg !247

else:                                             ; preds = %or.merge100
  br label %merge, !dbg !247

merge:                                            ; preds = %else
  %self109 = load ptr, ptr %self, align 8, !dbg !247
  %v.i64110 = ptrtoint ptr %self109 to i64, !dbg !247
  %a.ptr111 = inttoptr i64 %v.i64110 to ptr, !dbg !247
  %call112 = call i1 @Parser.is_effect_ident(ptr %a.ptr111), !dbg !247
  %p.nat113 = zext i1 %call112 to i64, !dbg !247
  %cond114 = trunc i64 %p.nat113 to i1, !dbg !247
  br i1 %cond114, label %then115, label %else116, !dbg !247

then115:                                          ; preds = %merge
  %self118 = load ptr, ptr %self, align 8, !dbg !247
  %v.i64119 = ptrtoint ptr %self118 to i64, !dbg !247
  %a.ptr120 = inttoptr i64 %v.i64119 to ptr, !dbg !247
  %call121 = call i64 @Parser.peek_kind(ptr %a.ptr120), !dbg !247
  %etag122 = call i64 @TokenKind.KwFn(), !dbg !247
  %eq = icmp eq i64 %call121, %etag122, !dbg !247
  %eq.i64 = zext i1 %eq to i64, !dbg !247
  %cond123 = trunc i64 %eq.i64 to i1, !dbg !247
  br i1 %cond123, label %then124, label %else125, !dbg !247

else116:                                          ; preds = %merge
  br label %merge117, !dbg !248

merge117:                                         ; preds = %else116, %merge126
  %ifval = phi i64 [ 0, %merge126 ], [ 0, %else116 ], !dbg !248
  %self127 = load ptr, ptr %self, align 8, !dbg !248
  %v.i64128 = ptrtoint ptr %self127 to i64, !dbg !248
  %etag129 = call i64 @TokenKind.KwPub(), !dbg !248
  %a.ptr130 = inttoptr i64 %v.i64128 to ptr, !dbg !248
  %a.ptr131 = inttoptr i64 %etag129 to ptr, !dbg !248
  %call132 = call i1 @Parser.check(ptr %a.ptr130, ptr %a.ptr131), !dbg !248
  %p.nat133 = zext i1 %call132 to i64, !dbg !248
  %cond134 = trunc i64 %p.nat133 to i1, !dbg !248
  br i1 %cond134, label %then135, label %else136, !dbg !248

then124:                                          ; preds = %then115
  ret i1 true, !dbg !248

else125:                                          ; preds = %then115
  br label %merge126, !dbg !248

merge126:                                         ; preds = %else125
  br label %merge117, !dbg !248

then135:                                          ; preds = %merge117
  %self138 = load ptr, ptr %self, align 8, !dbg !249
  %v.i64139 = ptrtoint ptr %self138 to i64, !dbg !249
  %a.ptr140 = inttoptr i64 %v.i64139 to ptr, !dbg !249
  %call141 = call i64 @Parser.peek_kind(ptr %a.ptr140), !dbg !249
  %next = alloca i64, align 8, !dbg !249
  store i64 %call141, ptr %next, align 8, !dbg !249
    #dbg_declare(ptr %next, !246, !DIExpression(), !250)
  %etag142 = call i64 @TokenKind.KwFn(), !dbg !249
  %eq143 = icmp eq i64 %call141, %etag142, !dbg !249
  %eq.i64144 = zext i1 %eq143 to i64, !dbg !249
  %or.l145 = trunc i64 %eq.i64144 to i1, !dbg !249
  br i1 %or.l145, label %or.merge147, label %or.rhs146, !dbg !249

else136:                                          ; preds = %merge117
  br label %merge137, !dbg !251

merge137:                                         ; preds = %else136, %merge218
  %ifval219 = phi i64 [ 0, %merge218 ], [ 0, %else136 ], !dbg !251
  ret i1 false, !dbg !252

or.rhs146:                                        ; preds = %then135
  %etag148 = call i64 @TokenKind.KwStruct(), !dbg !249
  %eq149 = icmp eq i64 %call141, %etag148, !dbg !249
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !249
  br label %or.merge147, !dbg !249

or.merge147:                                      ; preds = %or.rhs146, %then135
  %or151 = phi i64 [ 1, %then135 ], [ %eq.i64150, %or.rhs146 ], !dbg !249
  %or.l152 = trunc i64 %or151 to i1, !dbg !249
  br i1 %or.l152, label %or.merge154, label %or.rhs153, !dbg !249

or.rhs153:                                        ; preds = %or.merge147
  %etag155 = call i64 @TokenKind.KwEnum(), !dbg !249
  %eq156 = icmp eq i64 %call141, %etag155, !dbg !249
  %eq.i64157 = zext i1 %eq156 to i64, !dbg !249
  br label %or.merge154, !dbg !249

or.merge154:                                      ; preds = %or.rhs153, %or.merge147
  %or158 = phi i64 [ 1, %or.merge147 ], [ %eq.i64157, %or.rhs153 ], !dbg !249
  %or.l159 = trunc i64 %or158 to i1, !dbg !249
  br i1 %or.l159, label %or.merge161, label %or.rhs160, !dbg !249

or.rhs160:                                        ; preds = %or.merge154
  %etag162 = call i64 @TokenKind.KwBitfield(), !dbg !249
  %eq163 = icmp eq i64 %call141, %etag162, !dbg !249
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !249
  br label %or.merge161, !dbg !249

or.merge161:                                      ; preds = %or.rhs160, %or.merge154
  %or165 = phi i64 [ 1, %or.merge154 ], [ %eq.i64164, %or.rhs160 ], !dbg !249
  %or.l166 = trunc i64 %or165 to i1, !dbg !249
  br i1 %or.l166, label %or.merge168, label %or.rhs167, !dbg !249

or.rhs167:                                        ; preds = %or.merge161
  %etag169 = call i64 @TokenKind.KwRegister(), !dbg !249
  %eq170 = icmp eq i64 %call141, %etag169, !dbg !249
  %eq.i64171 = zext i1 %eq170 to i64, !dbg !249
  br label %or.merge168, !dbg !249

or.merge168:                                      ; preds = %or.rhs167, %or.merge161
  %or172 = phi i64 [ 1, %or.merge161 ], [ %eq.i64171, %or.rhs167 ], !dbg !249
  %or.l173 = trunc i64 %or172 to i1, !dbg !249
  br i1 %or.l173, label %or.merge175, label %or.rhs174, !dbg !249

or.rhs174:                                        ; preds = %or.merge168
  %etag176 = call i64 @TokenKind.KwPeriph(), !dbg !249
  %eq177 = icmp eq i64 %call141, %etag176, !dbg !249
  %eq.i64178 = zext i1 %eq177 to i64, !dbg !249
  br label %or.merge175, !dbg !249

or.merge175:                                      ; preds = %or.rhs174, %or.merge168
  %or179 = phi i64 [ 1, %or.merge168 ], [ %eq.i64178, %or.rhs174 ], !dbg !249
  %or.l180 = trunc i64 %or179 to i1, !dbg !249
  br i1 %or.l180, label %or.merge182, label %or.rhs181, !dbg !249

or.rhs181:                                        ; preds = %or.merge175
  %etag183 = call i64 @TokenKind.KwImpl(), !dbg !249
  %eq184 = icmp eq i64 %call141, %etag183, !dbg !249
  %eq.i64185 = zext i1 %eq184 to i64, !dbg !249
  br label %or.merge182, !dbg !249

or.merge182:                                      ; preds = %or.rhs181, %or.merge175
  %or186 = phi i64 [ 1, %or.merge175 ], [ %eq.i64185, %or.rhs181 ], !dbg !249
  %or.l187 = trunc i64 %or186 to i1, !dbg !249
  br i1 %or.l187, label %or.merge189, label %or.rhs188, !dbg !249

or.rhs188:                                        ; preds = %or.merge182
  %etag190 = call i64 @TokenKind.KwTrait(), !dbg !249
  %eq191 = icmp eq i64 %call141, %etag190, !dbg !249
  %eq.i64192 = zext i1 %eq191 to i64, !dbg !249
  br label %or.merge189, !dbg !249

or.merge189:                                      ; preds = %or.rhs188, %or.merge182
  %or193 = phi i64 [ 1, %or.merge182 ], [ %eq.i64192, %or.rhs188 ], !dbg !249
  %or.l194 = trunc i64 %or193 to i1, !dbg !249
  br i1 %or.l194, label %or.merge196, label %or.rhs195, !dbg !249

or.rhs195:                                        ; preds = %or.merge189
  %etag197 = call i64 @TokenKind.KwUse(), !dbg !249
  %eq198 = icmp eq i64 %call141, %etag197, !dbg !249
  %eq.i64199 = zext i1 %eq198 to i64, !dbg !249
  br label %or.merge196, !dbg !249

or.merge196:                                      ; preds = %or.rhs195, %or.merge189
  %or200 = phi i64 [ 1, %or.merge189 ], [ %eq.i64199, %or.rhs195 ], !dbg !249
  %or.l201 = trunc i64 %or200 to i1, !dbg !249
  br i1 %or.l201, label %or.merge203, label %or.rhs202, !dbg !249

or.rhs202:                                        ; preds = %or.merge196
  %etag204 = call i64 @TokenKind.KwTest(), !dbg !249
  %eq205 = icmp eq i64 %call141, %etag204, !dbg !249
  %eq.i64206 = zext i1 %eq205 to i64, !dbg !249
  br label %or.merge203, !dbg !249

or.merge203:                                      ; preds = %or.rhs202, %or.merge196
  %or207 = phi i64 [ 1, %or.merge196 ], [ %eq.i64206, %or.rhs202 ], !dbg !249
  %or.l208 = trunc i64 %or207 to i1, !dbg !249
  br i1 %or.l208, label %or.merge210, label %or.rhs209, !dbg !249

or.rhs209:                                        ; preds = %or.merge203
  %etag211 = call i64 @TokenKind.KwType(), !dbg !249
  %eq212 = icmp eq i64 %call141, %etag211, !dbg !249
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !249
  br label %or.merge210, !dbg !249

or.merge210:                                      ; preds = %or.rhs209, %or.merge203
  %or214 = phi i64 [ 1, %or.merge203 ], [ %eq.i64213, %or.rhs209 ], !dbg !249
  %cond215 = trunc i64 %or214 to i1, !dbg !249
  br i1 %cond215, label %then216, label %else217, !dbg !249

then216:                                          ; preds = %or.merge210
  ret i1 true, !dbg !251

else217:                                          ; preds = %or.merge210
  br label %merge218, !dbg !251

merge218:                                         ; preds = %else217
  br label %merge137, !dbg !251
}

declare i64 @TokenKind.KwStruct()

declare i64 @TokenKind.KwEnum()

declare i64 @TokenKind.KwBitfield()

declare i64 @TokenKind.KwRegister()

declare i64 @TokenKind.KwPeriph()

declare i64 @TokenKind.KwImpl()

declare i64 @TokenKind.KwTrait()

declare i64 @TokenKind.KwUse()

declare i64 @TokenKind.KwTest()

declare i64 @TokenKind.KwType()

declare i64 @TokenKind.KwPub()

define void @Parser.parse_file(ptr %0, ptr %1, ptr %2) !dbg !253 {
entry:
  %self = alloca ptr, align 8, !dbg !252
  store ptr %0, ptr %self, align 8, !dbg !252
  %filename = alloca ptr, align 8, !dbg !252
  store ptr %1, ptr %filename, align 8, !dbg !252
  %decls = alloca ptr, align 8, !dbg !252
  store ptr %2, ptr %decls, align 8, !dbg !252
  %features = alloca i64, align 8, !dbg !261
  %call = call i64 @Map.new(), !dbg !261
  store i64 %call, ptr %features, align 8, !dbg !261
    #dbg_declare(ptr %features, !255, !DIExpression(), !262)
  %features1 = load i64, ptr %features, align 8, !dbg !261
  %a.ptr = inttoptr i64 %features1 to ptr, !dbg !261
  call void @load_cli_features(ptr %a.ptr), !dbg !261
  br label %while.cond, !dbg !263

while.cond:                                       ; preds = %merge85, %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !263
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !263
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !263
  %call4 = call i1 @Parser.at_end(ptr %a.ptr3), !dbg !263
  %p.nat = zext i1 %call4 to i64, !dbg !263
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !263
  %not = zext i1 %not.cmp to i64, !dbg !263
  %and.l = trunc i64 %not to i1, !dbg !263
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !263

while.body:                                       ; preds = %and.merge
  %self11 = load ptr, ptr %self, align 8, !dbg !263
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !263
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !263
  call void @Parser.skip_newlines(ptr %a.ptr13), !dbg !263
  %self14 = load ptr, ptr %self, align 8, !dbg !263
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !263
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !263
  %call17 = call i1 @Parser.at_end(ptr %a.ptr16), !dbg !263
  %p.nat18 = zext i1 %call17 to i64, !dbg !263
  %cond19 = trunc i64 %p.nat18 to i1, !dbg !263
  br i1 %cond19, label %then, label %else, !dbg !263

while.end:                                        ; preds = %then83, %then, %and.merge
  ret void, !dbg !264

and.rhs:                                          ; preds = %while.cond
  %self5 = load ptr, ptr %self, align 8, !dbg !263
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !263
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !263
  %steps = load i64, ptr %field, align 8, !dbg !263
  %self7 = load ptr, ptr %self, align 8, !dbg !263
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !263
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !263
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 5, !dbg !263
  %step_budget = load i64, ptr %field10, align 8, !dbg !263
  %lt = icmp slt i64 %steps, %step_budget, !dbg !263
  %lt.i64 = zext i1 %lt to i64, !dbg !263
  %and.r = trunc i64 %lt.i64 to i1, !dbg !263
  br label %and.merge, !dbg !263

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %lt.i64, %and.rhs ], !dbg !263
  %cond = trunc i64 %and to i1, !dbg !263
  br i1 %cond, label %while.body, label %while.end, !dbg !263

then:                                             ; preds = %while.body
  br label %while.end, !dbg !265

else:                                             ; preds = %while.body
  br label %merge, !dbg !265

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !265
  %self20 = load ptr, ptr %self, align 8, !dbg !265
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !265
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !265
  %call23 = call i1 @Parser.is_when_block(ptr %a.ptr22), !dbg !265
  %p.nat24 = zext i1 %call23 to i64, !dbg !265
  %cond25 = trunc i64 %p.nat24 to i1, !dbg !265
  br i1 %cond25, label %then26, label %else27, !dbg !265

post.break:                                       ; No predecessors!
  br label %merge, !dbg !265

then26:                                           ; preds = %merge
  %self29 = load ptr, ptr %self, align 8, !dbg !265
  %v.i6430 = ptrtoint ptr %self29 to i64, !dbg !265
  %features31 = load i64, ptr %features, align 8, !dbg !265
  %decls32 = load i64, ptr %decls, align 8, !dbg !265
  %a.ptr33 = inttoptr i64 %v.i6430 to ptr, !dbg !265
  %a.ptr34 = inttoptr i64 %features31 to ptr, !dbg !265
  %a.ptr35 = inttoptr i64 %decls32 to ptr, !dbg !265
  call void @Parser.parse_when_block(ptr %a.ptr33, ptr %a.ptr34, ptr %a.ptr35), !dbg !265
  br label %merge28, !dbg !265

else27:                                           ; preds = %merge
  %self36 = load ptr, ptr %self, align 8, !dbg !266
  %v.i6437 = ptrtoint ptr %self36 to i64, !dbg !266
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !266
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !266
  %pos = load i64, ptr %field39, align 8, !dbg !266
  %prev_pos = alloca i64, align 8, !dbg !266
  store i64 %pos, ptr %prev_pos, align 8, !dbg !266
    #dbg_declare(ptr %prev_pos, !256, !DIExpression(), !267)
  %self40 = load ptr, ptr %self, align 8, !dbg !268
  %v.i6441 = ptrtoint ptr %self40 to i64, !dbg !268
  %call42 = call i64 @Parser.parse_decl(i64 %v.i6441), !dbg !268
  %decl = alloca i64, align 8, !dbg !268
  store i64 %call42, ptr %decl, align 8, !dbg !268
    #dbg_declare(ptr %decl, !257, !DIExpression(), !269)
  %match.res = alloca i64, align 8, !dbg !268
  store i64 0, ptr %match.res, align 8, !dbg !268
  %is.null = icmp eq i64 %call42, 0, !dbg !268
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !268

merge28:                                          ; preds = %merge71, %then26
  %ifval77 = phi i64 [ 0, %then26 ], [ %ifval76, %merge71 ], !dbg !270
  %self78 = load ptr, ptr %self, align 8, !dbg !270
  %v.i6479 = ptrtoint ptr %self78 to i64, !dbg !270
  %s.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !270
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 3, !dbg !270
  %num_errors = load i64, ptr %field81, align 8, !dbg !270
  %gt = icmp sgt i64 %num_errors, 256, !dbg !270
  %gt.i64 = zext i1 %gt to i64, !dbg !270
  %cond82 = trunc i64 %gt.i64 to i1, !dbg !270
  br i1 %cond82, label %then83, label %else84, !dbg !270

tag.gep:                                          ; preds = %else27
  %subj.ptr = inttoptr i64 %call42 to ptr, !dbg !268
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !268
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !268
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !268
  br label %tag.done, !dbg !268

tag.null:                                         ; preds = %else27
  %tag.mask = and i64 %call42, 255, !dbg !268
  br label %tag.done, !dbg !268

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !268
  %ctor.ptr = call ptr @Decl.Feature(), !dbg !268
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !268
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !268
  %ctag = zext i8 %ctag.i8 to i64, !dbg !268
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !268
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !268

match.end:                                        ; preds = %match.arm59, %match.end48
  %match.val60 = load i64, ptr %match.res, align 8, !dbg !270
  %decls61 = load i64, ptr %decls, align 8, !dbg !270
  %call62 = call i64 @List.push(i64 %decls61, i64 %call42), !dbg !270
  %self63 = load ptr, ptr %self, align 8, !dbg !270
  %v.i6464 = ptrtoint ptr %self63 to i64, !dbg !270
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !270
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !270
  %pos67 = load i64, ptr %field66, align 8, !dbg !270
  %eq = icmp eq i64 %pos67, %pos, !dbg !270
  %eq.i64 = zext i1 %eq to i64, !dbg !270
  %cond68 = trunc i64 %eq.i64 to i1, !dbg !270
  br i1 %cond68, label %then69, label %else70, !dbg !270

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call42 to ptr, !dbg !268
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !268
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !268
  %call43 = call i64 @FeatureDecl.__field_get_name(i64 %payload), !dbg !271
  %fname = alloca i64, align 8, !dbg !271
  store i64 %call43, ptr %fname, align 8, !dbg !271
    #dbg_declare(ptr %fname, !258, !DIExpression(), !272)
  %features44 = load i64, ptr %features, align 8, !dbg !273
  %call45 = call i64 @Map.get(i64 %features44, i64 %call43), !dbg !273
  %existing = alloca i64, align 8, !dbg !273
  store i64 %call45, ptr %existing, align 8, !dbg !273
    #dbg_declare(ptr %existing, !259, !DIExpression(), !274)
  %match.res46 = alloca i64, align 8, !dbg !273
  store i64 0, ptr %match.res46, align 8, !dbg !273
  %tag47 = and i64 %call45, 255, !dbg !273
  %tag.val = call i64 @Option.Some(), !dbg !273
  %match.cmp50 = icmp eq i64 %tag47, %tag.val, !dbg !273
  br i1 %match.cmp50, label %match.arm49, label %match.next51, !dbg !273

match.next:                                       ; preds = %tag.done
  br label %match.arm59, !dbg !270

match.end48:                                      ; preds = %match.arm53, %match.next51, %match.arm49
  %match.val = load i64, ptr %match.res46, align 8, !dbg !270
  store i64 %match.val, ptr %match.res, align 8, !dbg !270
  br label %match.end, !dbg !270

match.arm49:                                      ; preds = %match.arm
  %payload52 = ashr i64 %call45, 8, !dbg !273
  br label %match.end48, !dbg !273

match.next51:                                     ; preds = %match.arm
  %tag.val54 = call i64 @Option.None(), !dbg !273
  %match.cmp55 = icmp eq i64 %tag47, %tag.val54, !dbg !273
  br i1 %match.cmp55, label %match.arm53, label %match.end48, !dbg !273

match.arm53:                                      ; preds = %match.next51
  %call56 = call i64 @FeatureDecl.__field_get_default_val(i64 %payload), !dbg !270
  %fval = alloca i64, align 8, !dbg !270
  store i64 %call56, ptr %fval, align 8, !dbg !270
    #dbg_declare(ptr %fval, !260, !DIExpression(), !275)
  %features57 = load i64, ptr %features, align 8, !dbg !270
  %call58 = call i64 @Map.set(i64 %features57, i64 %call43, i64 %call56), !dbg !270
  store i64 %call58, ptr %match.res46, align 8, !dbg !270
  br label %match.end48, !dbg !270

match.arm59:                                      ; preds = %match.next
  br label %match.end, !dbg !270

then69:                                           ; preds = %match.end
  %self72 = load ptr, ptr %self, align 8, !dbg !270
  %v.i6473 = ptrtoint ptr %self72 to i64, !dbg !270
  %a.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !270
  %call75 = call i64 @Parser.advance(ptr %a.ptr74), !dbg !270
  br label %merge71, !dbg !270

else70:                                           ; preds = %match.end
  br label %merge71, !dbg !270

merge71:                                          ; preds = %else70, %then69
  %ifval76 = phi i64 [ %call75, %then69 ], [ 0, %else70 ], !dbg !270
  br label %merge28, !dbg !270

then83:                                           ; preds = %merge28
  br label %while.end, !dbg !264

else84:                                           ; preds = %merge28
  br label %merge85, !dbg !264

merge85:                                          ; preds = %else84, %post.break86
  %ifval87 = phi i64 [ 0, %post.break86 ], [ 0, %else84 ], !dbg !264
  br label %while.cond, !dbg !264

post.break86:                                     ; No predecessors!
  br label %merge85, !dbg !264
}

declare i64 @Map.new()

define internal void @load_cli_features(ptr %0) !dbg !276 {
entry:
  %features = alloca ptr, align 8, !dbg !285
  store ptr %0, ptr %features, align 8, !dbg !285
  %call = call i32 @__vela_get_argc(), !dbg !300
  %p.nat = sext i32 %call to i64, !dbg !300
  %argc = alloca i64, align 8, !dbg !300
  store i64 %p.nat, ptr %argc, align 8, !dbg !300
    #dbg_declare(ptr %argc, !278, !DIExpression(), !301)
  %i = alloca i64, align 8, !dbg !302
  store i64 1, ptr %i, align 8, !dbg !302
    #dbg_declare(ptr %i, !279, !DIExpression(), !303)
  br label %while.cond, !dbg !304

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !304
  %lt = icmp slt i64 %i1, %p.nat, !dbg !304
  %lt.i64 = zext i1 %lt to i64, !dbg !304
  %cond = trunc i64 %lt.i64 to i1, !dbg !304
  br i1 %cond, label %while.body, label %while.end, !dbg !304

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !305
  %a.i32 = trunc i64 %i2 to i32, !dbg !305
  %call3 = call ptr @__vela_get_arg_cstr(i32 %a.i32), !dbg !305
  %r.nat = ptrtoint ptr %call3 to i64, !dbg !305
  %arg = alloca i64, align 8, !dbg !305
  store i64 %r.nat, ptr %arg, align 8, !dbg !305
    #dbg_declare(ptr %arg, !280, !DIExpression(), !306)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !305
  %call4 = call i64 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !305
  %eq = icmp eq i64 %call4, 1, !dbg !305
  %eq.i64 = zext i1 %eq to i64, !dbg !305
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !305
  br i1 %cond5, label %then, label %else, !dbg !305

while.end:                                        ; preds = %while.cond
  ret void, !dbg !307

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !308
  %add = add i64 %i6, 1, !dbg !308
  store i64 %add, ptr %i, align 8, !dbg !308
  %i7 = load i64, ptr %i, align 8, !dbg !308
  %lt8 = icmp slt i64 %i7, %p.nat, !dbg !308
  %lt.i649 = zext i1 %lt8 to i64, !dbg !308
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !308
  br i1 %cond10, label %then11, label %else12, !dbg !308

else:                                             ; preds = %while.body
  %a.ptr20 = inttoptr i64 %r.nat to ptr, !dbg !309
  %call21 = call i64 @str_eq(ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !309
  %eq22 = icmp eq i64 %call21, 1, !dbg !309
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !309
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !309
  br i1 %cond24, label %then25, label %else26, !dbg !309

merge:                                            ; preds = %merge27, %merge13
  %ifval82 = phi i64 [ %ifval, %merge13 ], [ %ifval81, %merge27 ], !dbg !310
  %i83 = load i64, ptr %i, align 8, !dbg !307
  %add84 = add i64 %i83, 1, !dbg !307
  store i64 %add84, ptr %i, align 8, !dbg !307
  br label %while.cond, !dbg !307

then11:                                           ; preds = %then
  %i14 = load i64, ptr %i, align 8, !dbg !309
  %a.i3215 = trunc i64 %i14 to i32, !dbg !309
  %call16 = call ptr @__vela_get_arg_cstr(i32 %a.i3215), !dbg !309
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !309
  %name = alloca i64, align 8, !dbg !309
  store i64 %r.nat17, ptr %name, align 8, !dbg !309
    #dbg_declare(ptr %name, !281, !DIExpression(), !311)
  %features18 = load i64, ptr %features, align 8, !dbg !309
  %call19 = call i64 @Map.set(i64 %features18, i64 %r.nat17, i64 1), !dbg !309
  br label %merge13, !dbg !309

else12:                                           ; preds = %then
  br label %merge13, !dbg !309

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call19, %then11 ], [ 0, %else12 ], !dbg !309
  br label %merge, !dbg !309

then25:                                           ; preds = %else
  %i28 = load i64, ptr %i, align 8, !dbg !312
  %add29 = add i64 %i28, 1, !dbg !312
  store i64 %add29, ptr %i, align 8, !dbg !312
  %i30 = load i64, ptr %i, align 8, !dbg !312
  %lt31 = icmp slt i64 %i30, %p.nat, !dbg !312
  %lt.i6432 = zext i1 %lt31 to i64, !dbg !312
  %cond33 = trunc i64 %lt.i6432 to i1, !dbg !312
  br i1 %cond33, label %then34, label %else35, !dbg !312

else26:                                           ; preds = %else
  %a.ptr45 = inttoptr i64 %r.nat to ptr, !dbg !313
  %call46 = call i64 @str_eq(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !313
  %eq47 = icmp eq i64 %call46, 1, !dbg !313
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !313
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !313
  br i1 %cond49, label %then50, label %else51, !dbg !313

merge27:                                          ; preds = %merge52, %merge36
  %ifval81 = phi i64 [ %ifval44, %merge36 ], [ %ifval80, %merge52 ], !dbg !310
  br label %merge, !dbg !310

then34:                                           ; preds = %then25
  %i37 = load i64, ptr %i, align 8, !dbg !313
  %a.i3238 = trunc i64 %i37 to i32, !dbg !313
  %call39 = call ptr @__vela_get_arg_cstr(i32 %a.i3238), !dbg !313
  %r.nat40 = ptrtoint ptr %call39 to i64, !dbg !313
  %name41 = alloca i64, align 8, !dbg !313
  store i64 %r.nat40, ptr %name41, align 8, !dbg !313
    #dbg_declare(ptr %name41, !282, !DIExpression(), !314)
  %features42 = load i64, ptr %features, align 8, !dbg !313
  %call43 = call i64 @Map.set(i64 %features42, i64 %r.nat40, i64 0), !dbg !313
  br label %merge36, !dbg !313

else35:                                           ; preds = %then25
  br label %merge36, !dbg !313

merge36:                                          ; preds = %else35, %then34
  %ifval44 = phi i64 [ %call43, %then34 ], [ 0, %else35 ], !dbg !313
  br label %merge27, !dbg !313

then50:                                           ; preds = %else26
  %i53 = load i64, ptr %i, align 8, !dbg !315
  %add54 = add i64 %i53, 1, !dbg !315
  store i64 %add54, ptr %i, align 8, !dbg !315
  %i55 = load i64, ptr %i, align 8, !dbg !315
  %lt56 = icmp slt i64 %i55, %p.nat, !dbg !315
  %lt.i6457 = zext i1 %lt56 to i64, !dbg !315
  %cond58 = trunc i64 %lt.i6457 to i1, !dbg !315
  br i1 %cond58, label %then59, label %else60, !dbg !315

else51:                                           ; preds = %else26
  br label %merge52, !dbg !310

merge52:                                          ; preds = %else51, %merge61
  %ifval80 = phi i64 [ %ifval79, %merge61 ], [ 0, %else51 ], !dbg !310
  br label %merge27, !dbg !310

then59:                                           ; preds = %then50
  %i62 = load i64, ptr %i, align 8, !dbg !316
  %a.i3263 = trunc i64 %i62 to i32, !dbg !316
  %call64 = call ptr @__vela_get_arg_cstr(i32 %a.i3263), !dbg !316
  %r.nat65 = ptrtoint ptr %call64 to i64, !dbg !316
  %path = alloca i64, align 8, !dbg !316
  store i64 %r.nat65, ptr %path, align 8, !dbg !316
    #dbg_declare(ptr %path, !283, !DIExpression(), !317)
  %a.ptr66 = inttoptr i64 %r.nat65 to ptr, !dbg !310
  %call67 = call ptr @read_config_file(ptr %a.ptr66), !dbg !310
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !310
  %content = alloca i64, align 8, !dbg !310
  store i64 %r.nat68, ptr %content, align 8, !dbg !310
    #dbg_declare(ptr %content, !284, !DIExpression(), !318)
  %a.ptr69 = inttoptr i64 %r.nat68 to ptr, !dbg !310
  %call70 = call i64 @strlen(ptr %a.ptr69), !dbg !310
  %gt = icmp sgt i64 %call70, 0, !dbg !310
  %gt.i64 = zext i1 %gt to i64, !dbg !310
  %cond71 = trunc i64 %gt.i64 to i1, !dbg !310
  br i1 %cond71, label %then72, label %else73, !dbg !310

else60:                                           ; preds = %then50
  br label %merge61, !dbg !310

merge61:                                          ; preds = %else60, %merge74
  %ifval79 = phi i64 [ %ifval78, %merge74 ], [ 0, %else60 ], !dbg !310
  br label %merge52, !dbg !310

then72:                                           ; preds = %then59
  %features75 = load i64, ptr %features, align 8, !dbg !310
  %a.ptr76 = inttoptr i64 %r.nat68 to ptr, !dbg !310
  %a.ptr77 = inttoptr i64 %features75 to ptr, !dbg !310
  call void @parse_velaconfig(ptr %a.ptr76, ptr %a.ptr77), !dbg !310
  br label %merge74, !dbg !310

else73:                                           ; preds = %then59
  br label %merge74, !dbg !310

merge74:                                          ; preds = %else73, %then72
  %ifval78 = phi i64 [ 0, %then72 ], [ 0, %else73 ], !dbg !310
  br label %merge61, !dbg !310
}

define i1 @Parser.is_when_block(ptr %0) !dbg !319 {
entry:
  %self = alloca ptr, align 8, !dbg !264
  store ptr %0, ptr %self, align 8, !dbg !264
  %self1 = load ptr, ptr %self, align 8, !dbg !264
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !264
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !264
  %call = call i64 @Parser.cur_kind(ptr %a.ptr), !dbg !264
  %etag = call i64 @TokenKind.Ident(), !dbg !264
  %eq = icmp eq i64 %call, %etag, !dbg !264
  %eq.i64 = zext i1 %eq to i64, !dbg !264
  %cond = trunc i64 %eq.i64 to i1, !dbg !264
  br i1 %cond, label %then, label %else, !dbg !264

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !322
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !322
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !322
  %call5 = call i64 @Parser.cur(ptr %a.ptr4), !dbg !322
  %call6 = call i64 @Token.__field_get_lexeme(i64 %call5), !dbg !322
  %lex = alloca i64, align 8, !dbg !322
  store i64 %call6, ptr %lex, align 8, !dbg !322
    #dbg_declare(ptr %lex, !321, !DIExpression(), !323)
  %a.ptr7 = inttoptr i64 %call6 to ptr, !dbg !322
  %call8 = call i64 @str_eq(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !322
  %eq9 = icmp eq i64 %call8, 1, !dbg !322
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !322
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !322
  br i1 %cond11, label %then12, label %else13, !dbg !322

else:                                             ; preds = %entry
  br label %merge, !dbg !324

merge:                                            ; preds = %else, %merge14
  %ifval = phi i64 [ 0, %merge14 ], [ 0, %else ], !dbg !324
  ret i1 false, !dbg !325

then12:                                           ; preds = %then
  ret i1 true, !dbg !324

else13:                                           ; preds = %then
  br label %merge14, !dbg !324

merge14:                                          ; preds = %else13
  br label %merge, !dbg !324
}

define void @Parser.parse_when_block(ptr %0, ptr %1, ptr %2) !dbg !326 {
entry:
  %self = alloca ptr, align 8, !dbg !325
  store ptr %0, ptr %self, align 8, !dbg !325
  %features = alloca ptr, align 8, !dbg !325
  store ptr %1, ptr %features, align 8, !dbg !325
  %decls = alloca ptr, align 8, !dbg !325
  store ptr %2, ptr %decls, align 8, !dbg !325
  %self1 = load ptr, ptr %self, align 8, !dbg !325
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !325
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !325
  %call = call i64 @Parser.advance(ptr %a.ptr), !dbg !325
  %enabled = alloca i64, align 8, !dbg !335
  store i64 0, ptr %enabled, align 8, !dbg !335
    #dbg_declare(ptr %enabled, !328, !DIExpression(), !336)
  %self2 = load ptr, ptr %self, align 8, !dbg !335
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !335
  %etag = call i64 @TokenKind.Ident(), !dbg !335
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !335
  %a.ptr5 = inttoptr i64 %etag to ptr, !dbg !335
  %call6 = call i1 @Parser.check(ptr %a.ptr4, ptr %a.ptr5), !dbg !335
  %p.nat = zext i1 %call6 to i64, !dbg !335
  %cond = trunc i64 %p.nat to i1, !dbg !335
  br i1 %cond, label %then, label %else, !dbg !335

then:                                             ; preds = %entry
  %self7 = load ptr, ptr %self, align 8, !dbg !337
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !337
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !337
  %call10 = call ptr @Parser.advance_lexeme(ptr %a.ptr9), !dbg !337
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !337
  %cond_kind = alloca i64, align 8, !dbg !337
  store i64 %r.nat, ptr %cond_kind, align 8, !dbg !337
    #dbg_declare(ptr %cond_kind, !329, !DIExpression(), !338)
  %self11 = load ptr, ptr %self, align 8, !dbg !337
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !337
  %etag13 = call i64 @TokenKind.LParen(), !dbg !337
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !337
  %a.ptr15 = inttoptr i64 %etag13 to ptr, !dbg !337
  %call16 = call i64 @Parser.expect(ptr %a.ptr14, ptr %a.ptr15), !dbg !337
  %a.ptr17 = inttoptr i64 %r.nat to ptr, !dbg !337
  %call18 = call i64 @str_eq(ptr %a.ptr17, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !337
  %eq = icmp eq i64 %call18, 1, !dbg !337
  %eq.i64 = zext i1 %eq to i64, !dbg !337
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !337
  br i1 %cond19, label %then20, label %else21, !dbg !337

else:                                             ; preds = %entry
  %self84 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6485 = ptrtoint ptr %self84 to i64, !dbg !339
  %self86 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6487 = ptrtoint ptr %self86 to i64, !dbg !339
  %a.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !339
  %call89 = call i64 @Parser.cur_pos(ptr %a.ptr88), !dbg !339
  %a.ptr90 = inttoptr i64 %v.i6485 to ptr, !dbg !339
  %a.ptr91 = inttoptr i64 %call89 to ptr, !dbg !339
  call void @Parser.error(ptr %a.ptr90, ptr %a.ptr91, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !339
  br label %merge, !dbg !339

merge:                                            ; preds = %else, %merge22
  %ifval92 = phi i64 [ %call83, %merge22 ], [ 0, %else ], !dbg !339
  %self93 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6494 = ptrtoint ptr %self93 to i64, !dbg !339
  %etag95 = call i64 @TokenKind.LBrace(), !dbg !339
  %a.ptr96 = inttoptr i64 %v.i6494 to ptr, !dbg !339
  %a.ptr97 = inttoptr i64 %etag95 to ptr, !dbg !339
  %call98 = call i64 @Parser.expect(ptr %a.ptr96, ptr %a.ptr97), !dbg !339
  %enabled99 = load i64, ptr %enabled, align 8, !dbg !339
  %cond100 = trunc i64 %enabled99 to i1, !dbg !339
  br i1 %cond100, label %then101, label %else102, !dbg !339

then20:                                           ; preds = %then
  %self23 = load ptr, ptr %self, align 8, !dbg !337
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !337
  %etag25 = call i64 @TokenKind.StringLit(), !dbg !337
  %a.ptr26 = inttoptr i64 %v.i6424 to ptr, !dbg !337
  %a.ptr27 = inttoptr i64 %etag25 to ptr, !dbg !337
  %call28 = call i1 @Parser.check(ptr %a.ptr26, ptr %a.ptr27), !dbg !337
  %p.nat29 = zext i1 %call28 to i64, !dbg !337
  %cond30 = trunc i64 %p.nat29 to i1, !dbg !337
  br i1 %cond30, label %then31, label %else32, !dbg !337

else21:                                           ; preds = %then
  %a.ptr60 = inttoptr i64 %r.nat to ptr, !dbg !340
  %call61 = call i64 @str_eq(ptr %a.ptr60, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !340
  %eq62 = icmp eq i64 %call61, 1, !dbg !340
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !340
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !340
  br i1 %cond64, label %then65, label %else66, !dbg !340

merge22:                                          ; preds = %merge67, %merge33
  %ifval77 = phi i64 [ %ifval, %merge33 ], [ %ifval76, %merge67 ], !dbg !339
  %self78 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6479 = ptrtoint ptr %self78 to i64, !dbg !339
  %etag80 = call i64 @TokenKind.RParen(), !dbg !339
  %a.ptr81 = inttoptr i64 %v.i6479 to ptr, !dbg !339
  %a.ptr82 = inttoptr i64 %etag80 to ptr, !dbg !339
  %call83 = call i64 @Parser.expect(ptr %a.ptr81, ptr %a.ptr82), !dbg !339
  br label %merge, !dbg !339

then31:                                           ; preds = %then20
  %self34 = load ptr, ptr %self, align 8, !dbg !341
  %v.i6435 = ptrtoint ptr %self34 to i64, !dbg !341
  %a.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !341
  %call37 = call ptr @Parser.advance_lexeme(ptr %a.ptr36), !dbg !341
  %r.nat38 = ptrtoint ptr %call37 to i64, !dbg !341
  %feat_name = alloca i64, align 8, !dbg !341
  store i64 %r.nat38, ptr %feat_name, align 8, !dbg !341
    #dbg_declare(ptr %feat_name, !330, !DIExpression(), !342)
  %features39 = load i64, ptr %features, align 8, !dbg !343
  %call40 = call i64 @Map.get(i64 %features39, i64 %r.nat38), !dbg !343
  %val = alloca i64, align 8, !dbg !343
  store i64 %call40, ptr %val, align 8, !dbg !343
    #dbg_declare(ptr %val, !331, !DIExpression(), !344)
  %match.res = alloca i64, align 8, !dbg !343
  store i64 0, ptr %match.res, align 8, !dbg !343
  %tag = and i64 %call40, 255, !dbg !343
  %tag.val = call i64 @Option.Some(), !dbg !343
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !343
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !343

else32:                                           ; preds = %then20
  %self52 = load ptr, ptr %self, align 8, !dbg !340
  %v.i6453 = ptrtoint ptr %self52 to i64, !dbg !340
  %self54 = load ptr, ptr %self, align 8, !dbg !340
  %v.i6455 = ptrtoint ptr %self54 to i64, !dbg !340
  %a.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !340
  %call57 = call i64 @Parser.cur_pos(ptr %a.ptr56), !dbg !340
  %a.ptr58 = inttoptr i64 %v.i6453 to ptr, !dbg !340
  %a.ptr59 = inttoptr i64 %call57 to ptr, !dbg !340
  call void @Parser.error(ptr %a.ptr58, ptr %a.ptr59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !340
  br label %merge33, !dbg !340

merge33:                                          ; preds = %else32, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else32 ], !dbg !340
  br label %merge22, !dbg !340

match.end:                                        ; preds = %match.arm41, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !340
  br label %merge33, !dbg !340

match.arm:                                        ; preds = %then31
  %payload = ashr i64 %call40, 8, !dbg !343
  store i64 %payload, ptr %enabled, align 8, !dbg !340
  store i64 %payload, ptr %match.res, align 8, !dbg !340
  br label %match.end, !dbg !340

match.next:                                       ; preds = %then31
  %tag.val42 = call i64 @Option.None(), !dbg !340
  %match.cmp43 = icmp eq i64 %tag, %tag.val42, !dbg !340
  br i1 %match.cmp43, label %match.arm41, label %match.end, !dbg !340

match.arm41:                                      ; preds = %match.next
  %self44 = load ptr, ptr %self, align 8, !dbg !340
  %v.i6445 = ptrtoint ptr %self44 to i64, !dbg !340
  %self46 = load ptr, ptr %self, align 8, !dbg !340
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !340
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !340
  %call49 = call i64 @Parser.cur_pos(ptr %a.ptr48), !dbg !340
  %a.ptr50 = inttoptr i64 %v.i6445 to ptr, !dbg !340
  %a.ptr51 = inttoptr i64 %call49 to ptr, !dbg !340
  call void @Parser.error(ptr %a.ptr50, ptr %a.ptr51, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !340
  store i64 0, ptr %match.res, align 8, !dbg !340
  br label %match.end, !dbg !340

then65:                                           ; preds = %else21
  store i64 0, ptr %enabled, align 8, !dbg !339
  br label %merge67, !dbg !339

else66:                                           ; preds = %else21
  %self68 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !339
  %self70 = load ptr, ptr %self, align 8, !dbg !339
  %v.i6471 = ptrtoint ptr %self70 to i64, !dbg !339
  %a.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !339
  %call73 = call i64 @Parser.cur_pos(ptr %a.ptr72), !dbg !339
  %a.ptr74 = inttoptr i64 %v.i6469 to ptr, !dbg !339
  %a.ptr75 = inttoptr i64 %call73 to ptr, !dbg !339
  call void @Parser.error(ptr %a.ptr74, ptr %a.ptr75, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !339
  br label %merge67, !dbg !339

merge67:                                          ; preds = %else66, %then65
  %ifval76 = phi i64 [ 0, %then65 ], [ 0, %else66 ], !dbg !339
  br label %merge22, !dbg !339

then101:                                          ; preds = %merge
  br label %while.cond, !dbg !345

else102:                                          ; preds = %merge
  %depth = alloca i64, align 8, !dbg !346
  store i64 1, ptr %depth, align 8, !dbg !346
    #dbg_declare(ptr %depth, !334, !DIExpression(), !347)
  br label %while.cond162, !dbg !348

merge103:                                         ; preds = %while.end164, %while.end
  %ifval218 = phi i64 [ 0, %while.end ], [ 0, %while.end164 ], !dbg !349
  %self219 = load ptr, ptr %self, align 8, !dbg !349
  %v.i64220 = ptrtoint ptr %self219 to i64, !dbg !349
  %etag221 = call i64 @TokenKind.RBrace(), !dbg !349
  %a.ptr222 = inttoptr i64 %v.i64220 to ptr, !dbg !349
  %a.ptr223 = inttoptr i64 %etag221 to ptr, !dbg !349
  %call224 = call i64 @Parser.expect(ptr %a.ptr222, ptr %a.ptr223), !dbg !349
  ret void, !dbg !349

while.cond:                                       ; preds = %merge156, %then101
  %self104 = load ptr, ptr %self, align 8, !dbg !345
  %v.i64105 = ptrtoint ptr %self104 to i64, !dbg !345
  %etag106 = call i64 @TokenKind.RBrace(), !dbg !345
  %a.ptr107 = inttoptr i64 %v.i64105 to ptr, !dbg !345
  %a.ptr108 = inttoptr i64 %etag106 to ptr, !dbg !345
  %call109 = call i1 @Parser.check(ptr %a.ptr107, ptr %a.ptr108), !dbg !345
  %p.nat110 = zext i1 %call109 to i64, !dbg !345
  %not.cmp = icmp eq i64 %p.nat110, 0, !dbg !345
  %not = zext i1 %not.cmp to i64, !dbg !345
  %and.l = trunc i64 %not to i1, !dbg !345
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !345

while.body:                                       ; preds = %and.merge
  %self119 = load ptr, ptr %self, align 8, !dbg !345
  %v.i64120 = ptrtoint ptr %self119 to i64, !dbg !345
  %a.ptr121 = inttoptr i64 %v.i64120 to ptr, !dbg !345
  call void @Parser.skip_newlines(ptr %a.ptr121), !dbg !345
  %self122 = load ptr, ptr %self, align 8, !dbg !345
  %v.i64123 = ptrtoint ptr %self122 to i64, !dbg !345
  %etag124 = call i64 @TokenKind.RBrace(), !dbg !345
  %a.ptr125 = inttoptr i64 %v.i64123 to ptr, !dbg !345
  %a.ptr126 = inttoptr i64 %etag124 to ptr, !dbg !345
  %call127 = call i1 @Parser.check(ptr %a.ptr125, ptr %a.ptr126), !dbg !345
  %p.nat128 = zext i1 %call127 to i64, !dbg !345
  %or.l = trunc i64 %p.nat128 to i1, !dbg !345
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !345

while.end:                                        ; preds = %then135, %and.merge
  br label %merge103, !dbg !350

and.rhs:                                          ; preds = %while.cond
  %self111 = load ptr, ptr %self, align 8, !dbg !345
  %v.i64112 = ptrtoint ptr %self111 to i64, !dbg !345
  %a.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !345
  %call114 = call i1 @Parser.at_end(ptr %a.ptr113), !dbg !345
  %p.nat115 = zext i1 %call114 to i64, !dbg !345
  %not.cmp116 = icmp eq i64 %p.nat115, 0, !dbg !345
  %not117 = zext i1 %not.cmp116 to i64, !dbg !345
  %and.r = trunc i64 %not117 to i1, !dbg !345
  br label %and.merge, !dbg !345

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not117, %and.rhs ], !dbg !345
  %cond118 = trunc i64 %and to i1, !dbg !345
  br i1 %cond118, label %while.body, label %while.end, !dbg !345

or.rhs:                                           ; preds = %while.body
  %self129 = load ptr, ptr %self, align 8, !dbg !345
  %v.i64130 = ptrtoint ptr %self129 to i64, !dbg !345
  %a.ptr131 = inttoptr i64 %v.i64130 to ptr, !dbg !345
  %call132 = call i1 @Parser.at_end(ptr %a.ptr131), !dbg !345
  %p.nat133 = zext i1 %call132 to i64, !dbg !345
  br label %or.merge, !dbg !345

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %p.nat133, %or.rhs ], !dbg !345
  %cond134 = trunc i64 %or to i1, !dbg !345
  br i1 %cond134, label %then135, label %else136, !dbg !345

then135:                                          ; preds = %or.merge
  br label %while.end, !dbg !351

else136:                                          ; preds = %or.merge
  br label %merge137, !dbg !351

merge137:                                         ; preds = %else136, %post.break
  %ifval138 = phi i64 [ 0, %post.break ], [ 0, %else136 ], !dbg !351
  %self139 = load ptr, ptr %self, align 8, !dbg !352
  %v.i64140 = ptrtoint ptr %self139 to i64, !dbg !352
  %s.ptr = inttoptr i64 %v.i64140 to ptr, !dbg !352
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !352
  %pos = load i64, ptr %field, align 8, !dbg !352
  %prev = alloca i64, align 8, !dbg !352
  store i64 %pos, ptr %prev, align 8, !dbg !352
    #dbg_declare(ptr %prev, !332, !DIExpression(), !353)
  %self141 = load ptr, ptr %self, align 8, !dbg !350
  %v.i64142 = ptrtoint ptr %self141 to i64, !dbg !350
  %call143 = call i64 @Parser.parse_decl(i64 %v.i64142), !dbg !350
  %inner = alloca i64, align 8, !dbg !350
  store i64 %call143, ptr %inner, align 8, !dbg !350
    #dbg_declare(ptr %inner, !333, !DIExpression(), !354)
  %decls144 = load i64, ptr %decls, align 8, !dbg !350
  %call145 = call i64 @List.push(i64 %decls144, i64 %call143), !dbg !350
  %self146 = load ptr, ptr %self, align 8, !dbg !350
  %v.i64147 = ptrtoint ptr %self146 to i64, !dbg !350
  %s.ptr148 = inttoptr i64 %v.i64147 to ptr, !dbg !350
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 1, !dbg !350
  %pos150 = load i64, ptr %field149, align 8, !dbg !350
  %eq151 = icmp eq i64 %pos150, %pos, !dbg !350
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !350
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !350
  br i1 %cond153, label %then154, label %else155, !dbg !350

post.break:                                       ; No predecessors!
  br label %merge137, !dbg !351

then154:                                          ; preds = %merge137
  %self157 = load ptr, ptr %self, align 8, !dbg !350
  %v.i64158 = ptrtoint ptr %self157 to i64, !dbg !350
  %a.ptr159 = inttoptr i64 %v.i64158 to ptr, !dbg !350
  %call160 = call i64 @Parser.advance(ptr %a.ptr159), !dbg !350
  br label %merge156, !dbg !350

else155:                                          ; preds = %merge137
  br label %merge156, !dbg !350

merge156:                                         ; preds = %else155, %then154
  %ifval161 = phi i64 [ %call160, %then154 ], [ 0, %else155 ], !dbg !350
  br label %while.cond, !dbg !350

while.cond162:                                    ; preds = %merge189, %else102
  %depth165 = load i64, ptr %depth, align 8, !dbg !348
  %gt = icmp sgt i64 %depth165, 0, !dbg !348
  %gt.i64 = zext i1 %gt to i64, !dbg !348
  %and.l166 = trunc i64 %gt.i64 to i1, !dbg !348
  br i1 %and.l166, label %and.rhs167, label %and.merge168, !dbg !348

while.body163:                                    ; preds = %and.merge168
  %self179 = load ptr, ptr %self, align 8, !dbg !348
  %v.i64180 = ptrtoint ptr %self179 to i64, !dbg !348
  %etag181 = call i64 @TokenKind.LBrace(), !dbg !348
  %a.ptr182 = inttoptr i64 %v.i64180 to ptr, !dbg !348
  %a.ptr183 = inttoptr i64 %etag181 to ptr, !dbg !348
  %call184 = call i1 @Parser.check(ptr %a.ptr182, ptr %a.ptr183), !dbg !348
  %p.nat185 = zext i1 %call184 to i64, !dbg !348
  %cond186 = trunc i64 %p.nat185 to i1, !dbg !348
  br i1 %cond186, label %then187, label %else188, !dbg !348

while.end164:                                     ; preds = %then207, %and.merge168
  br label %merge103, !dbg !349

and.rhs167:                                       ; preds = %while.cond162
  %self169 = load ptr, ptr %self, align 8, !dbg !348
  %v.i64170 = ptrtoint ptr %self169 to i64, !dbg !348
  %a.ptr171 = inttoptr i64 %v.i64170 to ptr, !dbg !348
  %call172 = call i1 @Parser.at_end(ptr %a.ptr171), !dbg !348
  %p.nat173 = zext i1 %call172 to i64, !dbg !348
  %not.cmp174 = icmp eq i64 %p.nat173, 0, !dbg !348
  %not175 = zext i1 %not.cmp174 to i64, !dbg !348
  %and.r176 = trunc i64 %not175 to i1, !dbg !348
  br label %and.merge168, !dbg !348

and.merge168:                                     ; preds = %and.rhs167, %while.cond162
  %and177 = phi i64 [ 0, %while.cond162 ], [ %not175, %and.rhs167 ], !dbg !348
  %cond178 = trunc i64 %and177 to i1, !dbg !348
  br i1 %cond178, label %while.body163, label %while.end164, !dbg !348

then187:                                          ; preds = %while.body163
  %depth190 = load i64, ptr %depth, align 8, !dbg !355
  %add = add i64 %depth190, 1, !dbg !355
  store i64 %add, ptr %depth, align 8, !dbg !355
  br label %merge189, !dbg !355

else188:                                          ; preds = %while.body163
  %self191 = load ptr, ptr %self, align 8, !dbg !355
  %v.i64192 = ptrtoint ptr %self191 to i64, !dbg !355
  %etag193 = call i64 @TokenKind.RBrace(), !dbg !355
  %a.ptr194 = inttoptr i64 %v.i64192 to ptr, !dbg !355
  %a.ptr195 = inttoptr i64 %etag193 to ptr, !dbg !355
  %call196 = call i1 @Parser.check(ptr %a.ptr194, ptr %a.ptr195), !dbg !355
  %p.nat197 = zext i1 %call196 to i64, !dbg !355
  %cond198 = trunc i64 %p.nat197 to i1, !dbg !355
  br i1 %cond198, label %then199, label %else200, !dbg !355

merge189:                                         ; preds = %merge201, %then187
  %ifval213 = phi i64 [ %add, %then187 ], [ %ifval212, %merge201 ], !dbg !349
  %self214 = load ptr, ptr %self, align 8, !dbg !349
  %v.i64215 = ptrtoint ptr %self214 to i64, !dbg !349
  %a.ptr216 = inttoptr i64 %v.i64215 to ptr, !dbg !349
  %call217 = call i64 @Parser.advance(ptr %a.ptr216), !dbg !349
  br label %while.cond162, !dbg !349

then199:                                          ; preds = %else188
  %depth202 = load i64, ptr %depth, align 8, !dbg !356
  %sub = sub i64 %depth202, 1, !dbg !356
  store i64 %sub, ptr %depth, align 8, !dbg !356
  %depth203 = load i64, ptr %depth, align 8, !dbg !356
  %eq204 = icmp eq i64 %depth203, 0, !dbg !356
  %eq.i64205 = zext i1 %eq204 to i64, !dbg !356
  %cond206 = trunc i64 %eq.i64205 to i1, !dbg !356
  br i1 %cond206, label %then207, label %else208, !dbg !356

else200:                                          ; preds = %else188
  br label %merge201, !dbg !349

merge201:                                         ; preds = %else200, %merge209
  %ifval212 = phi i64 [ %ifval211, %merge209 ], [ 0, %else200 ], !dbg !349
  br label %merge189, !dbg !349

then207:                                          ; preds = %then199
  br label %while.end164, !dbg !349

else208:                                          ; preds = %then199
  br label %merge209, !dbg !349

merge209:                                         ; preds = %else208, %post.break210
  %ifval211 = phi i64 [ 0, %post.break210 ], [ 0, %else208 ], !dbg !349
  br label %merge201, !dbg !349

post.break210:                                    ; No predecessors!
  br label %merge209, !dbg !349
}

declare i64 @Parser.parse_decl(i64)

declare i64 @Decl.Feature()

declare i64 @FeatureDecl.__field_get_name(i64)

declare i64 @Map.get(i64, i64)

declare i64 @FeatureDecl.__field_get_default_val(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @TokenKind.LParen()

declare i64 @TokenKind.StringLit()

declare i64 @TokenKind.LBrace()

define i64 @Parser.parse_block(ptr %0) !dbg !357 {
entry:
  %self = alloca ptr, align 8, !dbg !349
  store ptr %0, ptr %self, align 8, !dbg !349
  %self1 = load ptr, ptr %self, align 8, !dbg !365
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !365
  %etag = call i64 @TokenKind.LBrace(), !dbg !365
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !365
  %a.ptr2 = inttoptr i64 %etag to ptr, !dbg !365
  %call = call i64 @Parser.expect_pos(ptr %a.ptr, ptr %a.ptr2), !dbg !365
  %lb = alloca i64, align 8, !dbg !365
  store i64 %call, ptr %lb, align 8, !dbg !365
    #dbg_declare(ptr %lb, !359, !DIExpression(), !366)
  %stmts = alloca i64, align 8, !dbg !367
  %call3 = call i64 @List.new(), !dbg !367
  store i64 %call3, ptr %stmts, align 8, !dbg !367
    #dbg_declare(ptr %stmts, !360, !DIExpression(), !368)
  %budget = alloca i64, align 8, !dbg !369
  store i64 5000, ptr %budget, align 8, !dbg !369
    #dbg_declare(ptr %budget, !361, !DIExpression(), !370)
  br label %while.cond, !dbg !371

while.cond:                                       ; preds = %merge54, %entry
  %self4 = load ptr, ptr %self, align 8, !dbg !371
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !371
  %etag6 = call i64 @TokenKind.RBrace(), !dbg !371
  %a.ptr7 = inttoptr i64 %v.i645 to ptr, !dbg !371
  %a.ptr8 = inttoptr i64 %etag6 to ptr, !dbg !371
  %call9 = call i1 @Parser.check(ptr %a.ptr7, ptr %a.ptr8), !dbg !371
  %p.nat = zext i1 %call9 to i64, !dbg !371
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !371
  %not = zext i1 %not.cmp to i64, !dbg !371
  %and.l = trunc i64 %not to i1, !dbg !371
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !371

while.body:                                       ; preds = %and.merge19
  %self23 = load ptr, ptr %self, align 8, !dbg !371
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !371
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !371
  call void @Parser.skip_newlines(ptr %a.ptr25), !dbg !371
  %self26 = load ptr, ptr %self, align 8, !dbg !371
  %v.i6427 = ptrtoint ptr %self26 to i64, !dbg !371
  %etag28 = call i64 @TokenKind.RBrace(), !dbg !371
  %a.ptr29 = inttoptr i64 %v.i6427 to ptr, !dbg !371
  %a.ptr30 = inttoptr i64 %etag28 to ptr, !dbg !371
  %call31 = call i1 @Parser.check(ptr %a.ptr29, ptr %a.ptr30), !dbg !371
  %p.nat32 = zext i1 %call31 to i64, !dbg !371
  %or.l = trunc i64 %p.nat32 to i1, !dbg !371
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !371

while.end:                                        ; preds = %then, %and.merge19
  %self60 = load ptr, ptr %self, align 8, !dbg !372
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !372
  %etag62 = call i64 @TokenKind.RBrace(), !dbg !372
  %a.ptr63 = inttoptr i64 %v.i6461 to ptr, !dbg !372
  %a.ptr64 = inttoptr i64 %etag62 to ptr, !dbg !372
  %call65 = call i64 @Parser.expect_pos(ptr %a.ptr63, ptr %a.ptr64), !dbg !372
  %rb = alloca i64, align 8, !dbg !372
  store i64 %call65, ptr %rb, align 8, !dbg !372
    #dbg_declare(ptr %rb, !363, !DIExpression(), !373)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !374
  %stmts66 = load i64, ptr %stmts, align 8, !dbg !374
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !374
  store i64 %stmts66, ptr %field67, align 8, !dbg !374
  %field68 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !374
  store i64 %call, ptr %field68, align 8, !dbg !374
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !374
  store i64 %call65, ptr %field69, align 8, !dbg !374
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !374
  %result = alloca i64, align 8, !dbg !374
  store i64 %struct.i64, ptr %result, align 8, !dbg !374
    #dbg_declare(ptr %result, !364, !DIExpression(), !375)
  ret i64 %struct.i64, !dbg !376

and.rhs:                                          ; preds = %while.cond
  %self10 = load ptr, ptr %self, align 8, !dbg !371
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !371
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !371
  %call13 = call i1 @Parser.at_end(ptr %a.ptr12), !dbg !371
  %p.nat14 = zext i1 %call13 to i64, !dbg !371
  %not.cmp15 = icmp eq i64 %p.nat14, 0, !dbg !371
  %not16 = zext i1 %not.cmp15 to i64, !dbg !371
  %and.r = trunc i64 %not16 to i1, !dbg !371
  br label %and.merge, !dbg !371

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not16, %and.rhs ], !dbg !371
  %and.l17 = trunc i64 %and to i1, !dbg !371
  br i1 %and.l17, label %and.rhs18, label %and.merge19, !dbg !371

and.rhs18:                                        ; preds = %and.merge
  %budget20 = load i64, ptr %budget, align 8, !dbg !371
  %gt = icmp sgt i64 %budget20, 0, !dbg !371
  %gt.i64 = zext i1 %gt to i64, !dbg !371
  %and.r21 = trunc i64 %gt.i64 to i1, !dbg !371
  br label %and.merge19, !dbg !371

and.merge19:                                      ; preds = %and.rhs18, %and.merge
  %and22 = phi i64 [ 0, %and.merge ], [ %gt.i64, %and.rhs18 ], !dbg !371
  %cond = trunc i64 %and22 to i1, !dbg !371
  br i1 %cond, label %while.body, label %while.end, !dbg !371

or.rhs:                                           ; preds = %while.body
  %self33 = load ptr, ptr %self, align 8, !dbg !371
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !371
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !371
  %call36 = call i1 @Parser.at_end(ptr %a.ptr35), !dbg !371
  %p.nat37 = zext i1 %call36 to i64, !dbg !371
  br label %or.merge, !dbg !371

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %p.nat37, %or.rhs ], !dbg !371
  %cond38 = trunc i64 %or to i1, !dbg !371
  br i1 %cond38, label %then, label %else, !dbg !371

then:                                             ; preds = %or.merge
  br label %while.end, !dbg !377

else:                                             ; preds = %or.merge
  br label %merge, !dbg !377

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !377
  %self39 = load ptr, ptr %self, align 8, !dbg !378
  %v.i6440 = ptrtoint ptr %self39 to i64, !dbg !378
  %s.ptr = inttoptr i64 %v.i6440 to ptr, !dbg !378
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !378
  %pos = load i64, ptr %field, align 8, !dbg !378
  %prev_pos = alloca i64, align 8, !dbg !378
  store i64 %pos, ptr %prev_pos, align 8, !dbg !378
    #dbg_declare(ptr %prev_pos, !362, !DIExpression(), !379)
  %stmts41 = load i64, ptr %stmts, align 8, !dbg !378
  %self42 = load ptr, ptr %self, align 8, !dbg !378
  %v.i6443 = ptrtoint ptr %self42 to i64, !dbg !378
  %call44 = call i64 @Parser.parse_stmt(i64 %v.i6443), !dbg !378
  %call45 = call i64 @List.push(i64 %stmts41, i64 %call44), !dbg !378
  %self46 = load ptr, ptr %self, align 8, !dbg !378
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !378
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !378
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !378
  %pos50 = load i64, ptr %field49, align 8, !dbg !378
  %eq = icmp eq i64 %pos50, %pos, !dbg !378
  %eq.i64 = zext i1 %eq to i64, !dbg !378
  %cond51 = trunc i64 %eq.i64 to i1, !dbg !378
  br i1 %cond51, label %then52, label %else53, !dbg !378

post.break:                                       ; No predecessors!
  br label %merge, !dbg !377

then52:                                           ; preds = %merge
  %self55 = load ptr, ptr %self, align 8, !dbg !378
  %v.i6456 = ptrtoint ptr %self55 to i64, !dbg !378
  %a.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !378
  %call58 = call i64 @Parser.advance(ptr %a.ptr57), !dbg !378
  br label %merge54, !dbg !378

else53:                                           ; preds = %merge
  br label %merge54, !dbg !378

merge54:                                          ; preds = %else53, %then52
  %ifval59 = phi i64 [ %call58, %then52 ], [ 0, %else53 ], !dbg !378
  %cur = load i64, ptr %budget, align 8, !dbg !380
  %subaug = sub i64 %cur, 1, !dbg !380
  store i64 %subaug, ptr %budget, align 8, !dbg !380
  br label %while.cond, !dbg !380
}

declare i64 @Parser.parse_stmt(i64)

define i64 @Parser.parsed_decl_total(ptr %0) !dbg !381 {
entry:
  %self = alloca ptr, align 8, !dbg !376
  store ptr %0, ptr %self, align 8, !dbg !376
  ret i64 0, !dbg !382
}

define i64 @Parser.final_decls_len(ptr %0) !dbg !383 {
entry:
  %self = alloca ptr, align 8, !dbg !382
  store ptr %0, ptr %self, align 8, !dbg !382
  ret i64 0, !dbg !384
}

define internal ptr @read_config_file(ptr %0) !dbg !385 {
entry:
  %path = alloca ptr, align 8, !dbg !384
  store ptr %0, ptr %path, align 8, !dbg !384
  %path1 = load ptr, ptr %path, align 8, !dbg !391
  %v.i64 = ptrtoint ptr %path1 to i64, !dbg !391
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !391
  %call = call i32 @__libc_open(ptr %a.ptr, i32 0, i32 0), !dbg !391
  %p.nat = sext i32 %call to i64, !dbg !391
  %fd = alloca i64, align 8, !dbg !391
  store i64 %p.nat, ptr %fd, align 8, !dbg !391
    #dbg_declare(ptr %fd, !387, !DIExpression(), !392)
  %lt = icmp slt i64 %p.nat, 0, !dbg !391
  %lt.i64 = zext i1 %lt to i64, !dbg !391
  %cond = trunc i64 %lt.i64 to i1, !dbg !391
  br i1 %cond, label %then, label %else, !dbg !391

then:                                             ; preds = %entry
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !391
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !393

else:                                             ; preds = %entry
  br label %merge, !dbg !393

merge:                                            ; preds = %else
  %a.i32 = trunc i64 %p.nat to i32, !dbg !394
  %call2 = call i64 @__libc_lseek(i32 %a.i32, i64 0, i32 2), !dbg !394
  %size = alloca i64, align 8, !dbg !394
  store i64 %call2, ptr %size, align 8, !dbg !394
    #dbg_declare(ptr %size, !388, !DIExpression(), !395)
  %le = icmp sle i64 %call2, 0, !dbg !394
  %le.i64 = zext i1 %le to i64, !dbg !394
  %cond3 = trunc i64 %le.i64 to i1, !dbg !394
  br i1 %cond3, label %then4, label %else5, !dbg !394

then4:                                            ; preds = %merge
  %a.i327 = trunc i64 %p.nat to i32, !dbg !394
  %call8 = call i32 @__libc_close(i32 %a.i327), !dbg !394
  %p.nat9 = sext i32 %call8 to i64, !dbg !394
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !394
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !396

else5:                                            ; preds = %merge
  br label %merge6, !dbg !396

merge6:                                           ; preds = %else5
  %a.i3210 = trunc i64 %p.nat to i32, !dbg !396
  %call11 = call i64 @__libc_lseek(i32 %a.i3210, i64 0, i32 0), !dbg !396
  %add = add i64 %call2, 1, !dbg !397
  %call12 = call ptr @__vela_page_alloc(i64 %add), !dbg !397
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !397
  %buf = alloca i64, align 8, !dbg !397
  store i64 %r.nat, ptr %buf, align 8, !dbg !397
    #dbg_declare(ptr %buf, !389, !DIExpression(), !398)
  %eq = icmp eq i64 %r.nat, 0, !dbg !397
  %eq.i64 = zext i1 %eq to i64, !dbg !397
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !397
  br i1 %cond13, label %then14, label %else15, !dbg !397

then14:                                           ; preds = %merge6
  %a.i3217 = trunc i64 %p.nat to i32, !dbg !397
  %call18 = call i32 @__libc_close(i32 %a.i3217), !dbg !397
  %p.nat19 = sext i32 %call18 to i64, !dbg !397
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !399

else15:                                           ; preds = %merge6
  br label %merge16, !dbg !399

merge16:                                          ; preds = %else15
  %a.i3220 = trunc i64 %p.nat to i32, !dbg !400
  %a.ptr21 = inttoptr i64 %r.nat to ptr, !dbg !400
  %call22 = call i64 @__libc_read(i32 %a.i3220, ptr %a.ptr21, i64 %call2), !dbg !400
  %n = alloca i64, align 8, !dbg !400
  store i64 %call22, ptr %n, align 8, !dbg !400
    #dbg_declare(ptr %n, !390, !DIExpression(), !401)
  %a.i3223 = trunc i64 %p.nat to i32, !dbg !400
  %call24 = call i32 @__libc_close(i32 %a.i3223), !dbg !400
  %p.nat25 = sext i32 %call24 to i64, !dbg !400
  %le26 = icmp sle i64 %call22, 0, !dbg !400
  %le.i6427 = zext i1 %le26 to i64, !dbg !400
  %cond28 = trunc i64 %le.i6427 to i1, !dbg !400
  br i1 %cond28, label %then29, label %else30, !dbg !400

then29:                                           ; preds = %merge16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), !dbg !402

else30:                                           ; preds = %merge16
  br label %merge31, !dbg !402

merge31:                                          ; preds = %else30
  %a.ptr32 = inttoptr i64 %r.nat to ptr, !dbg !403
  %call33 = call ptr @__vela_raw_cstr(ptr %a.ptr32), !dbg !403
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !403
  %ret.ptr = inttoptr i64 %r.nat34 to ptr, !dbg !403
  ret ptr %ret.ptr, !dbg !403
}

define internal void @parse_velaconfig(ptr %0, ptr %1) !dbg !286 {
entry:
  %content = alloca ptr, align 8, !dbg !403
  store ptr %0, ptr %content, align 8, !dbg !403
  %features = alloca ptr, align 8, !dbg !403
  store ptr %1, ptr %features, align 8, !dbg !403
  %content1 = load ptr, ptr %content, align 8, !dbg !404
  %v.i64 = ptrtoint ptr %content1 to i64, !dbg !404
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !404
  %call = call i64 @strlen(ptr %a.ptr), !dbg !404
  %len = alloca i64, align 8, !dbg !404
  store i64 %call, ptr %len, align 8, !dbg !404
    #dbg_declare(ptr %len, !288, !DIExpression(), !405)
  %in_features = alloca i64, align 8, !dbg !406
  store i64 0, ptr %in_features, align 8, !dbg !406
    #dbg_declare(ptr %in_features, !289, !DIExpression(), !407)
  %pos = alloca i64, align 8, !dbg !408
  store i64 0, ptr %pos, align 8, !dbg !408
    #dbg_declare(ptr %pos, !290, !DIExpression(), !409)
  br label %while.cond, !dbg !410

while.cond:                                       ; preds = %while.end354, %while.end121, %while.end53, %then39, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !410
  %lt = icmp slt i64 %pos2, %call, !dbg !410
  %lt.i64 = zext i1 %lt to i64, !dbg !410
  %cond = trunc i64 %lt.i64 to i1, !dbg !410
  br i1 %cond, label %while.body, label %while.end, !dbg !410

while.body:                                       ; preds = %while.cond
  br label %while.cond3, !dbg !411

while.end:                                        ; preds = %then, %while.cond
  ret void, !dbg !285

while.cond3:                                      ; preds = %while.body4, %while.body
  %pos6 = load i64, ptr %pos, align 8, !dbg !411
  %lt7 = icmp slt i64 %pos6, %call, !dbg !411
  %lt.i648 = zext i1 %lt7 to i64, !dbg !411
  %and.l = trunc i64 %lt.i648 to i1, !dbg !411
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !411

while.body4:                                      ; preds = %and.merge
  %pos22 = load i64, ptr %pos, align 8, !dbg !412
  %add = add i64 %pos22, 1, !dbg !412
  store i64 %add, ptr %pos, align 8, !dbg !412
  br label %while.cond3, !dbg !412

while.end5:                                       ; preds = %and.merge
  %pos23 = load i64, ptr %pos, align 8, !dbg !412
  %ge = icmp sge i64 %pos23, %call, !dbg !412
  %ge.i64 = zext i1 %ge to i64, !dbg !412
  %cond24 = trunc i64 %ge.i64 to i1, !dbg !412
  br i1 %cond24, label %then, label %else, !dbg !412

and.rhs:                                          ; preds = %while.cond3
  %content9 = load ptr, ptr %content, align 8, !dbg !411
  %v.i6410 = ptrtoint ptr %content9 to i64, !dbg !411
  %pos11 = load i64, ptr %pos, align 8, !dbg !411
  %a.ptr12 = inttoptr i64 %v.i6410 to ptr, !dbg !411
  %call13 = call i64 @byte_at(ptr %a.ptr12, i64 %pos11), !dbg !411
  %eq = icmp eq i64 %call13, 32, !dbg !411
  %eq.i64 = zext i1 %eq to i64, !dbg !411
  %or.l = trunc i64 %eq.i64 to i1, !dbg !411
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !411

and.merge:                                        ; preds = %or.merge, %while.cond3
  %and = phi i64 [ 0, %while.cond3 ], [ %or, %or.merge ], !dbg !411
  %cond21 = trunc i64 %and to i1, !dbg !411
  br i1 %cond21, label %while.body4, label %while.end5, !dbg !411

or.rhs:                                           ; preds = %and.rhs
  %content14 = load ptr, ptr %content, align 8, !dbg !411
  %v.i6415 = ptrtoint ptr %content14 to i64, !dbg !411
  %pos16 = load i64, ptr %pos, align 8, !dbg !411
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !411
  %call18 = call i64 @byte_at(ptr %a.ptr17, i64 %pos16), !dbg !411
  %eq19 = icmp eq i64 %call18, 9, !dbg !411
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !411
  br label %or.merge, !dbg !411

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %eq.i6420, %or.rhs ], !dbg !411
  %and.r = trunc i64 %or to i1, !dbg !411
  br label %and.merge, !dbg !411

then:                                             ; preds = %while.end5
  br label %while.end, !dbg !413

else:                                             ; preds = %while.end5
  br label %merge, !dbg !413

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !413
  %content25 = load ptr, ptr %content, align 8, !dbg !414
  %v.i6426 = ptrtoint ptr %content25 to i64, !dbg !414
  %pos27 = load i64, ptr %pos, align 8, !dbg !414
  %a.ptr28 = inttoptr i64 %v.i6426 to ptr, !dbg !414
  %call29 = call i64 @byte_at(ptr %a.ptr28, i64 %pos27), !dbg !414
  %ch = alloca i64, align 8, !dbg !414
  store i64 %call29, ptr %ch, align 8, !dbg !414
    #dbg_declare(ptr %ch, !291, !DIExpression(), !415)
  %eq30 = icmp eq i64 %call29, 10, !dbg !414
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !414
  %or.l32 = trunc i64 %eq.i6431 to i1, !dbg !414
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !414

post.break:                                       ; No predecessors!
  br label %merge, !dbg !413

or.rhs33:                                         ; preds = %merge
  %eq35 = icmp eq i64 %call29, 13, !dbg !414
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !414
  br label %or.merge34, !dbg !414

or.merge34:                                       ; preds = %or.rhs33, %merge
  %or37 = phi i64 [ 1, %merge ], [ %eq.i6436, %or.rhs33 ], !dbg !414
  %cond38 = trunc i64 %or37 to i1, !dbg !414
  br i1 %cond38, label %then39, label %else40, !dbg !414

then39:                                           ; preds = %or.merge34
  %pos42 = load i64, ptr %pos, align 8, !dbg !416
  %add43 = add i64 %pos42, 1, !dbg !416
  store i64 %add43, ptr %pos, align 8, !dbg !416
  br label %while.cond, !dbg !417

else40:                                           ; preds = %or.merge34
  br label %merge41, !dbg !417

merge41:                                          ; preds = %else40, %post.cont
  %ifval44 = phi i64 [ 0, %post.cont ], [ 0, %else40 ], !dbg !417
  %eq45 = icmp eq i64 %call29, 35, !dbg !417
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !417
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !417
  br i1 %cond47, label %then48, label %else49, !dbg !417

post.cont:                                        ; No predecessors!
  br label %merge41, !dbg !417

then48:                                           ; preds = %merge41
  br label %while.cond51, !dbg !418

else49:                                           ; preds = %merge41
  br label %merge50, !dbg !419

merge50:                                          ; preds = %else49, %post.cont70
  %ifval71 = phi i64 [ 0, %post.cont70 ], [ 0, %else49 ], !dbg !419
  %eq72 = icmp eq i64 %call29, 91, !dbg !419
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !419
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !419
  br i1 %cond74, label %then75, label %else76, !dbg !419

while.cond51:                                     ; preds = %while.body52, %then48
  %pos54 = load i64, ptr %pos, align 8, !dbg !418
  %lt55 = icmp slt i64 %pos54, %call, !dbg !418
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !418
  %and.l57 = trunc i64 %lt.i6456 to i1, !dbg !418
  br i1 %and.l57, label %and.rhs58, label %and.merge59, !dbg !418

while.body52:                                     ; preds = %and.merge59
  %pos68 = load i64, ptr %pos, align 8, !dbg !420
  %add69 = add i64 %pos68, 1, !dbg !420
  store i64 %add69, ptr %pos, align 8, !dbg !420
  br label %while.cond51, !dbg !420

while.end53:                                      ; preds = %and.merge59
  br label %while.cond, !dbg !419

and.rhs58:                                        ; preds = %while.cond51
  %content60 = load ptr, ptr %content, align 8, !dbg !418
  %v.i6461 = ptrtoint ptr %content60 to i64, !dbg !418
  %pos62 = load i64, ptr %pos, align 8, !dbg !418
  %a.ptr63 = inttoptr i64 %v.i6461 to ptr, !dbg !418
  %call64 = call i64 @byte_at(ptr %a.ptr63, i64 %pos62), !dbg !418
  %ne = icmp ne i64 %call64, 10, !dbg !418
  %ne.i64 = zext i1 %ne to i64, !dbg !418
  %and.r65 = trunc i64 %ne.i64 to i1, !dbg !418
  br label %and.merge59, !dbg !418

and.merge59:                                      ; preds = %and.rhs58, %while.cond51
  %and66 = phi i64 [ 0, %while.cond51 ], [ %ne.i64, %and.rhs58 ], !dbg !418
  %cond67 = trunc i64 %and66 to i1, !dbg !418
  br i1 %cond67, label %while.body52, label %while.end53, !dbg !418

post.cont70:                                      ; No predecessors!
  br label %merge50, !dbg !419

then75:                                           ; preds = %merge50
  %end = alloca i64, align 8, !dbg !421
  %pos78 = load i64, ptr %pos, align 8, !dbg !421
  %add79 = add i64 %pos78, 1, !dbg !421
  store i64 %add79, ptr %end, align 8, !dbg !421
    #dbg_declare(ptr %end, !292, !DIExpression(), !422)
  br label %while.cond80, !dbg !423

else76:                                           ; preds = %merge50
  br label %merge77, !dbg !424

merge77:                                          ; preds = %else76, %post.cont140
  %ifval141 = phi i64 [ 0, %post.cont140 ], [ 0, %else76 ], !dbg !424
  %in_features142 = load i64, ptr %in_features, align 8, !dbg !424
  %cond143 = trunc i64 %in_features142 to i1, !dbg !424
  br i1 %cond143, label %then144, label %else145, !dbg !424

while.cond80:                                     ; preds = %while.body81, %then75
  %end83 = load i64, ptr %end, align 8, !dbg !423
  %lt84 = icmp slt i64 %end83, %call, !dbg !423
  %lt.i6485 = zext i1 %lt84 to i64, !dbg !423
  %and.l86 = trunc i64 %lt.i6485 to i1, !dbg !423
  br i1 %and.l86, label %and.rhs87, label %and.merge88, !dbg !423

while.body81:                                     ; preds = %and.merge88
  %end99 = load i64, ptr %end, align 8, !dbg !425
  %add100 = add i64 %end99, 1, !dbg !425
  store i64 %add100, ptr %end, align 8, !dbg !425
  br label %while.cond80, !dbg !425

while.end82:                                      ; preds = %and.merge88
  %end101 = load i64, ptr %end, align 8, !dbg !425
  %lt102 = icmp slt i64 %end101, %call, !dbg !425
  %lt.i64103 = zext i1 %lt102 to i64, !dbg !425
  %cond104 = trunc i64 %lt.i64103 to i1, !dbg !425
  br i1 %cond104, label %then105, label %else106, !dbg !425

and.rhs87:                                        ; preds = %while.cond80
  %content89 = load ptr, ptr %content, align 8, !dbg !423
  %v.i6490 = ptrtoint ptr %content89 to i64, !dbg !423
  %end91 = load i64, ptr %end, align 8, !dbg !423
  %a.ptr92 = inttoptr i64 %v.i6490 to ptr, !dbg !423
  %call93 = call i64 @byte_at(ptr %a.ptr92, i64 %end91), !dbg !423
  %ne94 = icmp ne i64 %call93, 93, !dbg !423
  %ne.i6495 = zext i1 %ne94 to i64, !dbg !423
  %and.r96 = trunc i64 %ne.i6495 to i1, !dbg !423
  br label %and.merge88, !dbg !423

and.merge88:                                      ; preds = %and.rhs87, %while.cond80
  %and97 = phi i64 [ 0, %while.cond80 ], [ %ne.i6495, %and.rhs87 ], !dbg !423
  %cond98 = trunc i64 %and97 to i1, !dbg !423
  br i1 %cond98, label %while.body81, label %while.end82, !dbg !423

then105:                                          ; preds = %while.end82
  %content108 = load ptr, ptr %content, align 8, !dbg !426
  %v.i64109 = ptrtoint ptr %content108 to i64, !dbg !426
  %pos110 = load i64, ptr %pos, align 8, !dbg !426
  %add111 = add i64 %pos110, 1, !dbg !426
  %end112 = load i64, ptr %end, align 8, !dbg !426
  %call113 = call ptr @slice(i64 %v.i64109, i64 %add111, i64 %end112), !dbg !426
  %r.nat = ptrtoint ptr %call113 to i64, !dbg !426
  %section = alloca i64, align 8, !dbg !426
  store i64 %r.nat, ptr %section, align 8, !dbg !426
    #dbg_declare(ptr %section, !293, !DIExpression(), !427)
  %a.ptr114 = inttoptr i64 %r.nat to ptr, !dbg !428
  %call115 = call i64 @str_eq(ptr %a.ptr114, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !428
  %eq116 = icmp eq i64 %call115, 1, !dbg !428
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !428
  store i64 %eq.i64117, ptr %in_features, align 8, !dbg !428
  br label %merge107, !dbg !428

else106:                                          ; preds = %while.end82
  br label %merge107, !dbg !428

merge107:                                         ; preds = %else106, %then105
  %ifval118 = phi i64 [ %eq.i64117, %then105 ], [ 0, %else106 ], !dbg !428
  br label %while.cond119, !dbg !429

while.cond119:                                    ; preds = %while.body120, %merge107
  %pos122 = load i64, ptr %pos, align 8, !dbg !429
  %lt123 = icmp slt i64 %pos122, %call, !dbg !429
  %lt.i64124 = zext i1 %lt123 to i64, !dbg !429
  %and.l125 = trunc i64 %lt.i64124 to i1, !dbg !429
  br i1 %and.l125, label %and.rhs126, label %and.merge127, !dbg !429

while.body120:                                    ; preds = %and.merge127
  %pos138 = load i64, ptr %pos, align 8, !dbg !430
  %add139 = add i64 %pos138, 1, !dbg !430
  store i64 %add139, ptr %pos, align 8, !dbg !430
  br label %while.cond119, !dbg !430

while.end121:                                     ; preds = %and.merge127
  br label %while.cond, !dbg !424

and.rhs126:                                       ; preds = %while.cond119
  %content128 = load ptr, ptr %content, align 8, !dbg !429
  %v.i64129 = ptrtoint ptr %content128 to i64, !dbg !429
  %pos130 = load i64, ptr %pos, align 8, !dbg !429
  %a.ptr131 = inttoptr i64 %v.i64129 to ptr, !dbg !429
  %call132 = call i64 @byte_at(ptr %a.ptr131, i64 %pos130), !dbg !429
  %ne133 = icmp ne i64 %call132, 10, !dbg !429
  %ne.i64134 = zext i1 %ne133 to i64, !dbg !429
  %and.r135 = trunc i64 %ne.i64134 to i1, !dbg !429
  br label %and.merge127, !dbg !429

and.merge127:                                     ; preds = %and.rhs126, %while.cond119
  %and136 = phi i64 [ 0, %while.cond119 ], [ %ne.i64134, %and.rhs126 ], !dbg !429
  %cond137 = trunc i64 %and136 to i1, !dbg !429
  br i1 %cond137, label %while.body120, label %while.end121, !dbg !429

post.cont140:                                     ; No predecessors!
  br label %merge77, !dbg !424

then144:                                          ; preds = %merge77
  %key_start = alloca i64, align 8, !dbg !431
  %pos147 = load i64, ptr %pos, align 8, !dbg !431
  store i64 %pos147, ptr %key_start, align 8, !dbg !431
    #dbg_declare(ptr %key_start, !294, !DIExpression(), !432)
  br label %while.cond148, !dbg !433

else145:                                          ; preds = %merge77
  br label %merge146, !dbg !434

merge146:                                         ; preds = %else145, %merge327
  %ifval351 = phi i64 [ %ifval350, %merge327 ], [ 0, %else145 ], !dbg !434
  br label %while.cond352, !dbg !435

while.cond148:                                    ; preds = %merge177, %then144
  %pos151 = load i64, ptr %pos, align 8, !dbg !433
  %lt152 = icmp slt i64 %pos151, %call, !dbg !433
  %lt.i64153 = zext i1 %lt152 to i64, !dbg !433
  %cond154 = trunc i64 %lt.i64153 to i1, !dbg !433
  br i1 %cond154, label %while.body149, label %while.end150, !dbg !433

while.body149:                                    ; preds = %while.cond148
  %content155 = load ptr, ptr %content, align 8, !dbg !436
  %v.i64156 = ptrtoint ptr %content155 to i64, !dbg !436
  %pos157 = load i64, ptr %pos, align 8, !dbg !436
  %a.ptr158 = inttoptr i64 %v.i64156 to ptr, !dbg !436
  %call159 = call i64 @byte_at(ptr %a.ptr158, i64 %pos157), !dbg !436
  %b = alloca i64, align 8, !dbg !436
  store i64 %call159, ptr %b, align 8, !dbg !436
    #dbg_declare(ptr %b, !295, !DIExpression(), !437)
  %eq160 = icmp eq i64 %call159, 32, !dbg !436
  %eq.i64161 = zext i1 %eq160 to i64, !dbg !436
  %or.l162 = trunc i64 %eq.i64161 to i1, !dbg !436
  br i1 %or.l162, label %or.merge164, label %or.rhs163, !dbg !436

while.end150:                                     ; preds = %then175, %while.cond148
  %content182 = load ptr, ptr %content, align 8, !dbg !438
  %v.i64183 = ptrtoint ptr %content182 to i64, !dbg !438
  %key_start184 = load i64, ptr %key_start, align 8, !dbg !438
  %pos185 = load i64, ptr %pos, align 8, !dbg !438
  %call186 = call ptr @slice(i64 %v.i64183, i64 %key_start184, i64 %pos185), !dbg !438
  %r.nat187 = ptrtoint ptr %call186 to i64, !dbg !438
  %key = alloca i64, align 8, !dbg !438
  store i64 %r.nat187, ptr %key, align 8, !dbg !438
    #dbg_declare(ptr %key, !296, !DIExpression(), !439)
  br label %while.cond188, !dbg !440

or.rhs163:                                        ; preds = %while.body149
  %eq165 = icmp eq i64 %call159, 9, !dbg !436
  %eq.i64166 = zext i1 %eq165 to i64, !dbg !436
  br label %or.merge164, !dbg !436

or.merge164:                                      ; preds = %or.rhs163, %while.body149
  %or167 = phi i64 [ 1, %while.body149 ], [ %eq.i64166, %or.rhs163 ], !dbg !436
  %or.l168 = trunc i64 %or167 to i1, !dbg !436
  br i1 %or.l168, label %or.merge170, label %or.rhs169, !dbg !436

or.rhs169:                                        ; preds = %or.merge164
  %eq171 = icmp eq i64 %call159, 61, !dbg !436
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !436
  br label %or.merge170, !dbg !436

or.merge170:                                      ; preds = %or.rhs169, %or.merge164
  %or173 = phi i64 [ 1, %or.merge164 ], [ %eq.i64172, %or.rhs169 ], !dbg !436
  %cond174 = trunc i64 %or173 to i1, !dbg !436
  br i1 %cond174, label %then175, label %else176, !dbg !436

then175:                                          ; preds = %or.merge170
  br label %while.end150, !dbg !441

else176:                                          ; preds = %or.merge170
  br label %merge177, !dbg !441

merge177:                                         ; preds = %else176, %post.break178
  %ifval179 = phi i64 [ 0, %post.break178 ], [ 0, %else176 ], !dbg !441
  %pos180 = load i64, ptr %pos, align 8, !dbg !442
  %add181 = add i64 %pos180, 1, !dbg !442
  store i64 %add181, ptr %pos, align 8, !dbg !442
  br label %while.cond148, !dbg !442

post.break178:                                    ; No predecessors!
  br label %merge177, !dbg !441

while.cond188:                                    ; preds = %while.body189, %while.end150
  %pos191 = load i64, ptr %pos, align 8, !dbg !440
  %lt192 = icmp slt i64 %pos191, %call, !dbg !440
  %lt.i64193 = zext i1 %lt192 to i64, !dbg !440
  %and.l194 = trunc i64 %lt.i64193 to i1, !dbg !440
  br i1 %and.l194, label %and.rhs195, label %and.merge196, !dbg !440

while.body189:                                    ; preds = %and.merge196
  %pos218 = load i64, ptr %pos, align 8, !dbg !443
  %add219 = add i64 %pos218, 1, !dbg !443
  store i64 %add219, ptr %pos, align 8, !dbg !443
  br label %while.cond188, !dbg !443

while.end190:                                     ; preds = %and.merge196
  %pos220 = load i64, ptr %pos, align 8, !dbg !443
  %lt221 = icmp slt i64 %pos220, %call, !dbg !443
  %lt.i64222 = zext i1 %lt221 to i64, !dbg !443
  %and.l223 = trunc i64 %lt.i64222 to i1, !dbg !443
  br i1 %and.l223, label %and.rhs224, label %and.merge225, !dbg !443

and.rhs195:                                       ; preds = %while.cond188
  %content197 = load ptr, ptr %content, align 8, !dbg !440
  %v.i64198 = ptrtoint ptr %content197 to i64, !dbg !440
  %pos199 = load i64, ptr %pos, align 8, !dbg !440
  %a.ptr200 = inttoptr i64 %v.i64198 to ptr, !dbg !440
  %call201 = call i64 @byte_at(ptr %a.ptr200, i64 %pos199), !dbg !440
  %eq202 = icmp eq i64 %call201, 32, !dbg !440
  %eq.i64203 = zext i1 %eq202 to i64, !dbg !440
  %or.l204 = trunc i64 %eq.i64203 to i1, !dbg !440
  br i1 %or.l204, label %or.merge206, label %or.rhs205, !dbg !440

and.merge196:                                     ; preds = %or.merge206, %while.cond188
  %and216 = phi i64 [ 0, %while.cond188 ], [ %or214, %or.merge206 ], !dbg !440
  %cond217 = trunc i64 %and216 to i1, !dbg !440
  br i1 %cond217, label %while.body189, label %while.end190, !dbg !440

or.rhs205:                                        ; preds = %and.rhs195
  %content207 = load ptr, ptr %content, align 8, !dbg !440
  %v.i64208 = ptrtoint ptr %content207 to i64, !dbg !440
  %pos209 = load i64, ptr %pos, align 8, !dbg !440
  %a.ptr210 = inttoptr i64 %v.i64208 to ptr, !dbg !440
  %call211 = call i64 @byte_at(ptr %a.ptr210, i64 %pos209), !dbg !440
  %eq212 = icmp eq i64 %call211, 9, !dbg !440
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !440
  br label %or.merge206, !dbg !440

or.merge206:                                      ; preds = %or.rhs205, %and.rhs195
  %or214 = phi i64 [ 1, %and.rhs195 ], [ %eq.i64213, %or.rhs205 ], !dbg !440
  %and.r215 = trunc i64 %or214 to i1, !dbg !440
  br label %and.merge196, !dbg !440

and.rhs224:                                       ; preds = %while.end190
  %content226 = load ptr, ptr %content, align 8, !dbg !443
  %v.i64227 = ptrtoint ptr %content226 to i64, !dbg !443
  %pos228 = load i64, ptr %pos, align 8, !dbg !443
  %a.ptr229 = inttoptr i64 %v.i64227 to ptr, !dbg !443
  %call230 = call i64 @byte_at(ptr %a.ptr229, i64 %pos228), !dbg !443
  %eq231 = icmp eq i64 %call230, 61, !dbg !443
  %eq.i64232 = zext i1 %eq231 to i64, !dbg !443
  %and.r233 = trunc i64 %eq.i64232 to i1, !dbg !443
  br label %and.merge225, !dbg !443

and.merge225:                                     ; preds = %and.rhs224, %while.end190
  %and234 = phi i64 [ 0, %while.end190 ], [ %eq.i64232, %and.rhs224 ], !dbg !443
  %cond235 = trunc i64 %and234 to i1, !dbg !443
  br i1 %cond235, label %then236, label %else237, !dbg !443

then236:                                          ; preds = %and.merge225
  %pos239 = load i64, ptr %pos, align 8, !dbg !444
  %add240 = add i64 %pos239, 1, !dbg !444
  store i64 %add240, ptr %pos, align 8, !dbg !444
  br label %merge238, !dbg !444

else237:                                          ; preds = %and.merge225
  br label %merge238, !dbg !444

merge238:                                         ; preds = %else237, %then236
  %ifval241 = phi i64 [ %add240, %then236 ], [ 0, %else237 ], !dbg !444
  br label %while.cond242, !dbg !445

while.cond242:                                    ; preds = %while.body243, %merge238
  %pos245 = load i64, ptr %pos, align 8, !dbg !445
  %lt246 = icmp slt i64 %pos245, %call, !dbg !445
  %lt.i64247 = zext i1 %lt246 to i64, !dbg !445
  %and.l248 = trunc i64 %lt.i64247 to i1, !dbg !445
  br i1 %and.l248, label %and.rhs249, label %and.merge250, !dbg !445

while.body243:                                    ; preds = %and.merge250
  %pos272 = load i64, ptr %pos, align 8, !dbg !446
  %add273 = add i64 %pos272, 1, !dbg !446
  store i64 %add273, ptr %pos, align 8, !dbg !446
  br label %while.cond242, !dbg !446

while.end244:                                     ; preds = %and.merge250
  %val_start = alloca i64, align 8, !dbg !447
  %pos274 = load i64, ptr %pos, align 8, !dbg !447
  store i64 %pos274, ptr %val_start, align 8, !dbg !447
    #dbg_declare(ptr %val_start, !297, !DIExpression(), !448)
  br label %while.cond275, !dbg !449

and.rhs249:                                       ; preds = %while.cond242
  %content251 = load ptr, ptr %content, align 8, !dbg !445
  %v.i64252 = ptrtoint ptr %content251 to i64, !dbg !445
  %pos253 = load i64, ptr %pos, align 8, !dbg !445
  %a.ptr254 = inttoptr i64 %v.i64252 to ptr, !dbg !445
  %call255 = call i64 @byte_at(ptr %a.ptr254, i64 %pos253), !dbg !445
  %eq256 = icmp eq i64 %call255, 32, !dbg !445
  %eq.i64257 = zext i1 %eq256 to i64, !dbg !445
  %or.l258 = trunc i64 %eq.i64257 to i1, !dbg !445
  br i1 %or.l258, label %or.merge260, label %or.rhs259, !dbg !445

and.merge250:                                     ; preds = %or.merge260, %while.cond242
  %and270 = phi i64 [ 0, %while.cond242 ], [ %or268, %or.merge260 ], !dbg !445
  %cond271 = trunc i64 %and270 to i1, !dbg !445
  br i1 %cond271, label %while.body243, label %while.end244, !dbg !445

or.rhs259:                                        ; preds = %and.rhs249
  %content261 = load ptr, ptr %content, align 8, !dbg !445
  %v.i64262 = ptrtoint ptr %content261 to i64, !dbg !445
  %pos263 = load i64, ptr %pos, align 8, !dbg !445
  %a.ptr264 = inttoptr i64 %v.i64262 to ptr, !dbg !445
  %call265 = call i64 @byte_at(ptr %a.ptr264, i64 %pos263), !dbg !445
  %eq266 = icmp eq i64 %call265, 9, !dbg !445
  %eq.i64267 = zext i1 %eq266 to i64, !dbg !445
  br label %or.merge260, !dbg !445

or.merge260:                                      ; preds = %or.rhs259, %and.rhs249
  %or268 = phi i64 [ 1, %and.rhs249 ], [ %eq.i64267, %or.rhs259 ], !dbg !445
  %and.r269 = trunc i64 %or268 to i1, !dbg !445
  br label %and.merge250, !dbg !445

while.cond275:                                    ; preds = %merge311, %while.end244
  %pos278 = load i64, ptr %pos, align 8, !dbg !449
  %lt279 = icmp slt i64 %pos278, %call, !dbg !449
  %lt.i64280 = zext i1 %lt279 to i64, !dbg !449
  %cond281 = trunc i64 %lt.i64280 to i1, !dbg !449
  br i1 %cond281, label %while.body276, label %while.end277, !dbg !449

while.body276:                                    ; preds = %while.cond275
  %content282 = load ptr, ptr %content, align 8, !dbg !450
  %v.i64283 = ptrtoint ptr %content282 to i64, !dbg !450
  %pos284 = load i64, ptr %pos, align 8, !dbg !450
  %a.ptr285 = inttoptr i64 %v.i64283 to ptr, !dbg !450
  %call286 = call i64 @byte_at(ptr %a.ptr285, i64 %pos284), !dbg !450
  %b287 = alloca i64, align 8, !dbg !450
  store i64 %call286, ptr %b287, align 8, !dbg !450
    #dbg_declare(ptr %b287, !298, !DIExpression(), !451)
  %eq288 = icmp eq i64 %call286, 10, !dbg !450
  %eq.i64289 = zext i1 %eq288 to i64, !dbg !450
  %or.l290 = trunc i64 %eq.i64289 to i1, !dbg !450
  br i1 %or.l290, label %or.merge292, label %or.rhs291, !dbg !450

while.end277:                                     ; preds = %then309, %while.cond275
  %content316 = load ptr, ptr %content, align 8, !dbg !434
  %v.i64317 = ptrtoint ptr %content316 to i64, !dbg !434
  %val_start318 = load i64, ptr %val_start, align 8, !dbg !434
  %pos319 = load i64, ptr %pos, align 8, !dbg !434
  %call320 = call ptr @slice(i64 %v.i64317, i64 %val_start318, i64 %pos319), !dbg !434
  %r.nat321 = ptrtoint ptr %call320 to i64, !dbg !434
  %val = alloca i64, align 8, !dbg !434
  store i64 %r.nat321, ptr %val, align 8, !dbg !434
    #dbg_declare(ptr %val, !299, !DIExpression(), !452)
  %a.ptr322 = inttoptr i64 %r.nat187 to ptr, !dbg !434
  %call323 = call i64 @strlen(ptr %a.ptr322), !dbg !434
  %gt = icmp sgt i64 %call323, 0, !dbg !434
  %gt.i64 = zext i1 %gt to i64, !dbg !434
  %cond324 = trunc i64 %gt.i64 to i1, !dbg !434
  br i1 %cond324, label %then325, label %else326, !dbg !434

or.rhs291:                                        ; preds = %while.body276
  %eq293 = icmp eq i64 %call286, 13, !dbg !450
  %eq.i64294 = zext i1 %eq293 to i64, !dbg !450
  br label %or.merge292, !dbg !450

or.merge292:                                      ; preds = %or.rhs291, %while.body276
  %or295 = phi i64 [ 1, %while.body276 ], [ %eq.i64294, %or.rhs291 ], !dbg !450
  %or.l296 = trunc i64 %or295 to i1, !dbg !450
  br i1 %or.l296, label %or.merge298, label %or.rhs297, !dbg !450

or.rhs297:                                        ; preds = %or.merge292
  %eq299 = icmp eq i64 %call286, 32, !dbg !450
  %eq.i64300 = zext i1 %eq299 to i64, !dbg !450
  br label %or.merge298, !dbg !450

or.merge298:                                      ; preds = %or.rhs297, %or.merge292
  %or301 = phi i64 [ 1, %or.merge292 ], [ %eq.i64300, %or.rhs297 ], !dbg !450
  %or.l302 = trunc i64 %or301 to i1, !dbg !450
  br i1 %or.l302, label %or.merge304, label %or.rhs303, !dbg !450

or.rhs303:                                        ; preds = %or.merge298
  %eq305 = icmp eq i64 %call286, 9, !dbg !450
  %eq.i64306 = zext i1 %eq305 to i64, !dbg !450
  br label %or.merge304, !dbg !450

or.merge304:                                      ; preds = %or.rhs303, %or.merge298
  %or307 = phi i64 [ 1, %or.merge298 ], [ %eq.i64306, %or.rhs303 ], !dbg !450
  %cond308 = trunc i64 %or307 to i1, !dbg !450
  br i1 %cond308, label %then309, label %else310, !dbg !450

then309:                                          ; preds = %or.merge304
  br label %while.end277, !dbg !453

else310:                                          ; preds = %or.merge304
  br label %merge311, !dbg !453

merge311:                                         ; preds = %else310, %post.break312
  %ifval313 = phi i64 [ 0, %post.break312 ], [ 0, %else310 ], !dbg !453
  %pos314 = load i64, ptr %pos, align 8, !dbg !454
  %add315 = add i64 %pos314, 1, !dbg !454
  store i64 %add315, ptr %pos, align 8, !dbg !454
  br label %while.cond275, !dbg !454

post.break312:                                    ; No predecessors!
  br label %merge311, !dbg !453

then325:                                          ; preds = %while.end277
  %a.ptr328 = inttoptr i64 %r.nat321 to ptr, !dbg !434
  %call329 = call i64 @str_eq(ptr %a.ptr328, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !434
  %eq330 = icmp eq i64 %call329, 1, !dbg !434
  %eq.i64331 = zext i1 %eq330 to i64, !dbg !434
  %cond332 = trunc i64 %eq.i64331 to i1, !dbg !434
  br i1 %cond332, label %then333, label %else334, !dbg !434

else326:                                          ; preds = %while.end277
  br label %merge327, !dbg !434

merge327:                                         ; preds = %else326, %merge335
  %ifval350 = phi i64 [ %ifval349, %merge335 ], [ 0, %else326 ], !dbg !434
  br label %merge146, !dbg !434

then333:                                          ; preds = %then325
  %features336 = load i64, ptr %features, align 8, !dbg !434
  %call337 = call i64 @Map.set(i64 %features336, i64 %r.nat187, i64 1), !dbg !434
  br label %merge335, !dbg !434

else334:                                          ; preds = %then325
  %a.ptr338 = inttoptr i64 %r.nat321 to ptr, !dbg !434
  %call339 = call i64 @str_eq(ptr %a.ptr338, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !434
  %eq340 = icmp eq i64 %call339, 1, !dbg !434
  %eq.i64341 = zext i1 %eq340 to i64, !dbg !434
  %cond342 = trunc i64 %eq.i64341 to i1, !dbg !434
  br i1 %cond342, label %then343, label %else344, !dbg !434

merge335:                                         ; preds = %merge345, %then333
  %ifval349 = phi i64 [ %call337, %then333 ], [ %ifval348, %merge345 ], !dbg !434
  br label %merge327, !dbg !434

then343:                                          ; preds = %else334
  %features346 = load i64, ptr %features, align 8, !dbg !434
  %call347 = call i64 @Map.set(i64 %features346, i64 %r.nat187, i64 0), !dbg !434
  br label %merge345, !dbg !434

else344:                                          ; preds = %else334
  br label %merge345, !dbg !434

merge345:                                         ; preds = %else344, %then343
  %ifval348 = phi i64 [ %call347, %then343 ], [ 0, %else344 ], !dbg !434
  br label %merge335, !dbg !434

while.cond352:                                    ; preds = %while.body353, %merge146
  %pos355 = load i64, ptr %pos, align 8, !dbg !435
  %lt356 = icmp slt i64 %pos355, %call, !dbg !435
  %lt.i64357 = zext i1 %lt356 to i64, !dbg !435
  %and.l358 = trunc i64 %lt.i64357 to i1, !dbg !435
  br i1 %and.l358, label %and.rhs359, label %and.merge360, !dbg !435

while.body353:                                    ; preds = %and.merge360
  %pos371 = load i64, ptr %pos, align 8, !dbg !285
  %add372 = add i64 %pos371, 1, !dbg !285
  store i64 %add372, ptr %pos, align 8, !dbg !285
  br label %while.cond352, !dbg !285

while.end354:                                     ; preds = %and.merge360
  br label %while.cond, !dbg !285

and.rhs359:                                       ; preds = %while.cond352
  %content361 = load ptr, ptr %content, align 8, !dbg !435
  %v.i64362 = ptrtoint ptr %content361 to i64, !dbg !435
  %pos363 = load i64, ptr %pos, align 8, !dbg !435
  %a.ptr364 = inttoptr i64 %v.i64362 to ptr, !dbg !435
  %call365 = call i64 @byte_at(ptr %a.ptr364, i64 %pos363), !dbg !435
  %ne366 = icmp ne i64 %call365, 10, !dbg !435
  %ne.i64367 = zext i1 %ne366 to i64, !dbg !435
  %and.r368 = trunc i64 %ne.i64367 to i1, !dbg !435
  br label %and.merge360, !dbg !435

and.merge360:                                     ; preds = %and.rhs359, %while.cond352
  %and369 = phi i64 [ 0, %while.cond352 ], [ %ne.i64367, %and.rhs359 ], !dbg !435
  %cond370 = trunc i64 %and369 to i1, !dbg !435
  br i1 %cond370, label %while.body353, label %while.end354, !dbg !435
}

declare ptr @slice(ptr, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/parser.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.new", linkageName: "Parser.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "lex", scope: !2, file: !1, line: 42, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "tokens", scope: !2, file: !1, line: 43, type: !7)
!9 = !DILocation(line: 42, column: 9, scope: !2)
!10 = !DILocation(line: 42, scope: !2)
!11 = !DILocation(line: 43, column: 9, scope: !2)
!12 = !DILocation(line: 43, scope: !2)
!13 = !DILocation(line: 44, column: 9, scope: !2)
!14 = distinct !DISubprogram(name: "Parser.cur", linkageName: "Parser.cur", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 58, column: 13, scope: !14)
!16 = !DILocation(line: 60, column: 9, scope: !14)
!17 = distinct !DISubprogram(name: "Parser.cur_kind", linkageName: "Parser.cur_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 64, column: 9, scope: !17)
!19 = distinct !DISubprogram(name: "Parser.cur_pos", linkageName: "Parser.cur_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 68, column: 9, scope: !19)
!21 = distinct !DISubprogram(name: "Parser.peek", linkageName: "Parser.peek", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "p", scope: !21, file: !1, line: 72, type: !7)
!24 = !DILocalVariable(name: "t", scope: !21, file: !1, line: 74, type: !7)
!25 = !DILocation(line: 72, column: 9, scope: !21)
!26 = !DILocation(line: 72, scope: !21)
!27 = !DILocation(line: 73, column: 9, scope: !21)
!28 = !DILocation(line: 74, column: 13, scope: !21)
!29 = !DILocation(line: 74, scope: !21)
!30 = !DILocation(line: 80, column: 9, scope: !21)
!31 = !DILocation(line: 76, column: 17, scope: !21)
!32 = !DILocation(line: 78, column: 15, scope: !21)
!33 = distinct !DISubprogram(name: "Parser.advance", linkageName: "Parser.advance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35}
!35 = !DILocalVariable(name: "t", scope: !33, file: !1, line: 84, type: !7)
!36 = !DILocation(line: 84, column: 9, scope: !33)
!37 = !DILocation(line: 84, scope: !33)
!38 = !DILocation(line: 86, column: 22, scope: !33)
!39 = !DILocation(line: 88, column: 20, scope: !33)
!40 = !DILocation(line: 89, column: 9, scope: !33)
!41 = distinct !DISubprogram(name: "Parser.advance_pos", linkageName: "Parser.advance_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 93, column: 9, scope: !41)
!43 = distinct !DISubprogram(name: "Parser.advance_lexeme", linkageName: "Parser.advance_lexeme", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 97, column: 9, scope: !43)
!45 = distinct !DISubprogram(name: "Parser.check", linkageName: "Parser.check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 101, column: 9, scope: !45)
!47 = distinct !DISubprogram(name: "Parser.is_effect_ident", linkageName: "Parser.is_effect_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65}
!49 = !DILocalVariable(name: "lex", scope: !47, file: !1, line: 107, type: !7)
!50 = !DILocalVariable(name: "len", scope: !47, file: !1, line: 108, type: !7)
!51 = !DILocalVariable(name: "c0", scope: !47, file: !1, line: 110, type: !7)
!52 = !DILocalVariable(name: "c1", scope: !47, file: !1, line: 111, type: !7)
!53 = !DILocalVariable(name: "c0", scope: !47, file: !1, line: 115, type: !7)
!54 = !DILocalVariable(name: "c1", scope: !47, file: !1, line: 116, type: !7)
!55 = !DILocalVariable(name: "c2", scope: !47, file: !1, line: 117, type: !7)
!56 = !DILocalVariable(name: "c3", scope: !47, file: !1, line: 118, type: !7)
!57 = !DILocalVariable(name: "c4", scope: !47, file: !1, line: 119, type: !7)
!58 = !DILocalVariable(name: "c0", scope: !47, file: !1, line: 124, type: !7)
!59 = !DILocalVariable(name: "c1", scope: !47, file: !1, line: 125, type: !7)
!60 = !DILocalVariable(name: "c2", scope: !47, file: !1, line: 126, type: !7)
!61 = !DILocalVariable(name: "c3", scope: !47, file: !1, line: 127, type: !7)
!62 = !DILocalVariable(name: "c4", scope: !47, file: !1, line: 128, type: !7)
!63 = !DILocalVariable(name: "c5", scope: !47, file: !1, line: 129, type: !7)
!64 = !DILocalVariable(name: "c6", scope: !47, file: !1, line: 130, type: !7)
!65 = !DILocalVariable(name: "c7", scope: !47, file: !1, line: 131, type: !7)
!66 = !DILocation(line: 106, column: 51, scope: !47)
!67 = !DILocation(line: 107, column: 9, scope: !47)
!68 = !DILocation(line: 107, scope: !47)
!69 = !DILocation(line: 108, column: 9, scope: !47)
!70 = !DILocation(line: 108, scope: !47)
!71 = !DILocation(line: 110, column: 13, scope: !47)
!72 = !DILocation(line: 110, scope: !47)
!73 = !DILocation(line: 111, column: 13, scope: !47)
!74 = !DILocation(line: 111, scope: !47)
!75 = !DILocation(line: 112, column: 42, scope: !47)
!76 = !DILocation(line: 115, column: 13, scope: !47)
!77 = !DILocation(line: 115, scope: !47)
!78 = !DILocation(line: 116, column: 13, scope: !47)
!79 = !DILocation(line: 116, scope: !47)
!80 = !DILocation(line: 117, column: 13, scope: !47)
!81 = !DILocation(line: 117, scope: !47)
!82 = !DILocation(line: 118, column: 13, scope: !47)
!83 = !DILocation(line: 118, scope: !47)
!84 = !DILocation(line: 119, column: 13, scope: !47)
!85 = !DILocation(line: 119, scope: !47)
!86 = !DILocation(line: 121, column: 84, scope: !47)
!87 = !DILocation(line: 120, column: 84, scope: !47)
!88 = !DILocation(line: 124, column: 13, scope: !47)
!89 = !DILocation(line: 124, scope: !47)
!90 = !DILocation(line: 125, column: 13, scope: !47)
!91 = !DILocation(line: 125, scope: !47)
!92 = !DILocation(line: 126, column: 13, scope: !47)
!93 = !DILocation(line: 126, scope: !47)
!94 = !DILocation(line: 127, column: 13, scope: !47)
!95 = !DILocation(line: 127, scope: !47)
!96 = !DILocation(line: 128, column: 13, scope: !47)
!97 = !DILocation(line: 128, scope: !47)
!98 = !DILocation(line: 129, column: 13, scope: !47)
!99 = !DILocation(line: 129, scope: !47)
!100 = !DILocation(line: 130, column: 13, scope: !47)
!101 = !DILocation(line: 130, scope: !47)
!102 = !DILocation(line: 131, column: 13, scope: !47)
!103 = !DILocation(line: 131, scope: !47)
!104 = !DILocation(line: 132, column: 126, scope: !47)
!105 = !DILocation(line: 134, column: 9, scope: !47)
!106 = distinct !DISubprogram(name: "Parser.expect", linkageName: "Parser.expect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 139, column: 13, scope: !106)
!108 = !DILocation(line: 142, column: 9, scope: !106)
!109 = distinct !DISubprogram(name: "Parser.error", linkageName: "Parser.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111}
!111 = !DILocalVariable(name: "formatted", scope: !109, file: !1, line: 177, type: !7)
!112 = !DILocation(line: 172, column: 9, scope: !113)
!113 = distinct !DISubprogram(name: "Parser.at_end", linkageName: "Parser.at_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 176, column: 25, scope: !109)
!115 = !DILocation(line: 177, column: 9, scope: !109)
!116 = !DILocation(line: 177, scope: !109)
!117 = distinct !DISubprogram(name: "Parser.expect_pos", linkageName: "Parser.expect_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119}
!119 = !DILocalVariable(name: "tok", scope: !117, file: !1, line: 146, type: !7)
!120 = !DILocation(line: 146, column: 9, scope: !117)
!121 = !DILocation(line: 146, scope: !117)
!122 = !DILocation(line: 147, column: 9, scope: !117)
!123 = distinct !DISubprogram(name: "Parser.expect_lexeme", linkageName: "Parser.expect_lexeme", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "tok", scope: !123, file: !1, line: 151, type: !7)
!126 = !DILocation(line: 151, column: 9, scope: !123)
!127 = !DILocation(line: 151, scope: !123)
!128 = !DILocation(line: 152, column: 9, scope: !123)
!129 = distinct !DISubprogram(name: "Parser.skip_newlines", linkageName: "Parser.skip_newlines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 156, column: 9, scope: !129)
!131 = distinct !DISubprogram(name: "Parser.expect_newline", linkageName: "Parser.expect_newline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = !DILocation(line: 166, column: 13, scope: !131)
!133 = distinct !DISubprogram(name: "Parser.error_count", linkageName: "Parser.error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 183, column: 9, scope: !133)
!135 = distinct !DISubprogram(name: "Parser.get_errors", linkageName: "Parser.get_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!136 = !DILocation(line: 187, column: 9, scope: !135)
!137 = distinct !DISubprogram(name: "Parser.token_count", linkageName: "Parser.token_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 191, column: 9, scope: !137)
!139 = distinct !DISubprogram(name: "Parser.pos_value", linkageName: "Parser.pos_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = !DILocation(line: 195, column: 9, scope: !139)
!141 = distinct !DISubprogram(name: "Parser.filename_ref", linkageName: "Parser.filename_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!142 = !DILocation(line: 199, column: 9, scope: !141)
!143 = distinct !DISubprogram(name: "Parser.peek_kind", linkageName: "Parser.peek_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = !DILocation(line: 203, column: 9, scope: !143)
!145 = distinct !DISubprogram(name: "Parser.parse_type_params", linkageName: "Parser.parse_type_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149, !150, !151, !152}
!147 = !DILocalVariable(name: "params", scope: !145, file: !1, line: 207, type: !7)
!148 = !DILocalVariable(name: "steps", scope: !145, file: !1, line: 212, type: !7)
!149 = !DILocalVariable(name: "name_pos", scope: !145, file: !1, line: 225, type: !7)
!150 = !DILocalVariable(name: "name", scope: !145, file: !1, line: 226, type: !7)
!151 = !DILocalVariable(name: "bounds", scope: !145, file: !1, line: 235, type: !7)
!152 = !DILocalVariable(name: "bound_steps", scope: !145, file: !1, line: 240, type: !7)
!153 = !DILocation(line: 207, column: 9, scope: !145)
!154 = !DILocation(line: 207, scope: !145)
!155 = !DILocation(line: 209, column: 13, scope: !145)
!156 = !DILocation(line: 212, column: 9, scope: !145)
!157 = !DILocation(line: 212, scope: !145)
!158 = !DILocation(line: 213, column: 9, scope: !145)
!159 = !DILocation(line: 249, column: 37, scope: !145)
!160 = !DILocation(line: 258, column: 9, scope: !145)
!161 = !DILocation(line: 216, column: 17, scope: !145)
!162 = !DILocation(line: 218, column: 19, scope: !145)
!163 = !DILocation(line: 222, column: 21, scope: !145)
!164 = !DILocation(line: 225, column: 13, scope: !145)
!165 = !DILocation(line: 225, scope: !145)
!166 = !DILocation(line: 226, column: 13, scope: !145)
!167 = !DILocation(line: 226, scope: !145)
!168 = !DILocation(line: 228, column: 22, scope: !145)
!169 = !DILocation(line: 235, column: 13, scope: !145)
!170 = !DILocation(line: 235, scope: !145)
!171 = !DILocation(line: 240, column: 21, scope: !145)
!172 = !DILocation(line: 240, scope: !145)
!173 = !DILocation(line: 241, column: 21, scope: !145)
!174 = !DILocation(line: 247, column: 29, scope: !145)
!175 = distinct !DISubprogram(name: "Parser.is_type_start_token", linkageName: "Parser.is_type_start_token", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = !DILocation(line: 395, column: 9, scope: !177)
!177 = distinct !DISubprogram(name: "Parser.parse_params", linkageName: "Parser.parse_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179, !180, !181, !182, !183, !184, !185}
!179 = !DILocalVariable(name: "params", scope: !177, file: !1, line: 312, type: !7)
!180 = !DILocalVariable(name: "param_steps", scope: !177, file: !1, line: 317, type: !7)
!181 = !DILocalVariable(name: "param_pos", scope: !177, file: !1, line: 337, type: !7)
!182 = !DILocalVariable(name: "self_type", scope: !177, file: !1, line: 340, type: !7)
!183 = !DILocalVariable(name: "name", scope: !177, file: !1, line: 369, type: !7)
!184 = !DILocalVariable(name: "typ", scope: !177, file: !1, line: 370, type: !7)
!185 = !DILocalVariable(name: "default_val", scope: !177, file: !1, line: 382, type: !7)
!186 = !DILocation(line: 399, column: 9, scope: !175)
!187 = distinct !DISubprogram(name: "Parser.parse_where_clauses", linkageName: "Parser.parse_where_clauses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !188)
!188 = !{!189, !190, !191, !192, !193, !194}
!189 = !DILocalVariable(name: "clauses", scope: !187, file: !1, line: 262, type: !7)
!190 = !DILocalVariable(name: "steps", scope: !187, file: !1, line: 267, type: !7)
!191 = !DILocalVariable(name: "clause_pos", scope: !187, file: !1, line: 274, type: !7)
!192 = !DILocalVariable(name: "type_name", scope: !187, file: !1, line: 275, type: !7)
!193 = !DILocalVariable(name: "bounds", scope: !187, file: !1, line: 285, type: !7)
!194 = !DILocalVariable(name: "bound_steps", scope: !187, file: !1, line: 288, type: !7)
!195 = !DILocation(line: 262, column: 9, scope: !187)
!196 = !DILocation(line: 262, scope: !187)
!197 = !DILocation(line: 264, column: 13, scope: !187)
!198 = !DILocation(line: 267, column: 9, scope: !187)
!199 = !DILocation(line: 267, scope: !187)
!200 = !DILocation(line: 268, column: 9, scope: !187)
!201 = !DILocation(line: 308, column: 9, scope: !187)
!202 = !DILocation(line: 271, column: 17, scope: !187)
!203 = !DILocation(line: 273, column: 19, scope: !187)
!204 = !DILocation(line: 274, column: 13, scope: !187)
!205 = !DILocation(line: 274, scope: !187)
!206 = !DILocation(line: 275, column: 13, scope: !187)
!207 = !DILocation(line: 275, scope: !187)
!208 = !DILocation(line: 277, column: 27, scope: !187)
!209 = !DILocation(line: 285, column: 13, scope: !187)
!210 = !DILocation(line: 285, scope: !187)
!211 = !DILocation(line: 288, column: 17, scope: !187)
!212 = !DILocation(line: 288, scope: !187)
!213 = !DILocation(line: 289, column: 17, scope: !187)
!214 = !DILocation(line: 297, column: 33, scope: !187)
!215 = !DILocation(line: 295, column: 25, scope: !187)
!216 = !DILocation(line: 304, column: 17, scope: !187)
!217 = !DILocation(line: 312, column: 9, scope: !177)
!218 = !DILocation(line: 312, scope: !177)
!219 = !DILocation(line: 314, column: 13, scope: !177)
!220 = !DILocation(line: 317, column: 9, scope: !177)
!221 = !DILocation(line: 317, scope: !177)
!222 = !DILocation(line: 318, column: 9, scope: !177)
!223 = !DILocation(line: 321, column: 17, scope: !177)
!224 = !DILocation(line: 325, column: 17, scope: !177)
!225 = !DILocation(line: 327, column: 25, scope: !177)
!226 = !DILocation(line: 333, column: 21, scope: !177)
!227 = !DILocation(line: 337, column: 13, scope: !177)
!228 = !DILocation(line: 337, scope: !177)
!229 = !DILocation(line: 340, column: 17, scope: !177)
!230 = !DILocation(line: 340, scope: !177)
!231 = !DILocation(line: 355, column: 17, scope: !177)
!232 = !DILocation(line: 344, column: 35, scope: !177)
!233 = !DILocation(line: 360, column: 17, scope: !177)
!234 = !DILocation(line: 366, column: 17, scope: !177)
!235 = !DILocation(line: 369, column: 13, scope: !177)
!236 = !DILocation(line: 369, scope: !177)
!237 = !DILocation(line: 370, column: 13, scope: !177)
!238 = !DILocation(line: 370, scope: !177)
!239 = !DILocation(line: 364, column: 21, scope: !177)
!240 = !DILocation(line: 374, column: 25, scope: !177)
!241 = !DILocation(line: 382, column: 13, scope: !177)
!242 = !DILocation(line: 382, scope: !177)
!243 = !DILocation(line: 385, column: 29, scope: !177)
!244 = distinct !DISubprogram(name: "Parser.is_decl_start", linkageName: "Parser.is_decl_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !245)
!245 = !{!246}
!246 = !DILocalVariable(name: "next", scope: !244, file: !1, line: 411, type: !7)
!247 = !DILocation(line: 404, column: 13, scope: !244)
!248 = !DILocation(line: 408, column: 53, scope: !244)
!249 = !DILocation(line: 411, column: 13, scope: !244)
!250 = !DILocation(line: 411, scope: !244)
!251 = !DILocation(line: 413, column: 17, scope: !244)
!252 = !DILocation(line: 416, column: 9, scope: !244)
!253 = distinct !DISubprogram(name: "Parser.parse_file", linkageName: "Parser.parse_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !254)
!254 = !{!255, !256, !257, !258, !259, !260}
!255 = !DILocalVariable(name: "features", scope: !253, file: !1, line: 425, type: !7)
!256 = !DILocalVariable(name: "prev_pos", scope: !253, file: !1, line: 438, type: !7)
!257 = !DILocalVariable(name: "decl", scope: !253, file: !1, line: 439, type: !7)
!258 = !DILocalVariable(name: "fname", scope: !253, file: !1, line: 444, type: !7)
!259 = !DILocalVariable(name: "existing", scope: !253, file: !1, line: 445, type: !7)
!260 = !DILocalVariable(name: "fval", scope: !253, file: !1, line: 449, type: !7)
!261 = !DILocation(line: 425, column: 9, scope: !253)
!262 = !DILocation(line: 425, scope: !253)
!263 = !DILocation(line: 429, column: 9, scope: !253)
!264 = !DILocation(line: 461, column: 40, scope: !253)
!265 = !DILocation(line: 431, column: 32, scope: !253)
!266 = !DILocation(line: 438, column: 17, scope: !253)
!267 = !DILocation(line: 438, scope: !253)
!268 = !DILocation(line: 439, column: 17, scope: !253)
!269 = !DILocation(line: 439, scope: !253)
!270 = !DILocation(line: 449, column: 33, scope: !253)
!271 = !DILocation(line: 444, column: 25, scope: !253)
!272 = !DILocation(line: 444, scope: !253)
!273 = !DILocation(line: 445, column: 25, scope: !253)
!274 = !DILocation(line: 445, scope: !253)
!275 = !DILocation(line: 449, scope: !253)
!276 = distinct !DISubprogram(name: "load_cli_features", linkageName: "load_cli_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278, !279, !280, !281, !282, !283, !284}
!278 = !DILocalVariable(name: "argc", scope: !276, file: !1, line: 688, type: !7)
!279 = !DILocalVariable(name: "i", scope: !276, file: !1, line: 689, type: !7)
!280 = !DILocalVariable(name: "arg", scope: !276, file: !1, line: 691, type: !7)
!281 = !DILocalVariable(name: "name", scope: !276, file: !1, line: 695, type: !7)
!282 = !DILocalVariable(name: "name", scope: !276, file: !1, line: 701, type: !7)
!283 = !DILocalVariable(name: "path", scope: !276, file: !1, line: 707, type: !7)
!284 = !DILocalVariable(name: "content", scope: !276, file: !1, line: 708, type: !7)
!285 = !DILocation(line: 680, column: 17, scope: !286)
!286 = distinct !DISubprogram(name: "parse_velaconfig", linkageName: "parse_velaconfig", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !287)
!287 = !{!288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299}
!288 = !DILocalVariable(name: "len", scope: !286, file: !1, line: 603, type: !7)
!289 = !DILocalVariable(name: "in_features", scope: !286, file: !1, line: 604, type: !7)
!290 = !DILocalVariable(name: "pos", scope: !286, file: !1, line: 605, type: !7)
!291 = !DILocalVariable(name: "ch", scope: !286, file: !1, line: 612, type: !7)
!292 = !DILocalVariable(name: "end", scope: !286, file: !1, line: 628, type: !7)
!293 = !DILocalVariable(name: "section", scope: !286, file: !1, line: 633, type: !7)
!294 = !DILocalVariable(name: "key_start", scope: !286, file: !1, line: 645, type: !7)
!295 = !DILocalVariable(name: "b", scope: !286, file: !1, line: 647, type: !7)
!296 = !DILocalVariable(name: "key", scope: !286, file: !1, line: 651, type: !7)
!297 = !DILocalVariable(name: "val_start", scope: !286, file: !1, line: 663, type: !7)
!298 = !DILocalVariable(name: "b", scope: !286, file: !1, line: 665, type: !7)
!299 = !DILocalVariable(name: "val", scope: !286, file: !1, line: 669, type: !7)
!300 = !DILocation(line: 688, column: 5, scope: !276)
!301 = !DILocation(line: 688, scope: !276)
!302 = !DILocation(line: 689, column: 5, scope: !276)
!303 = !DILocation(line: 689, scope: !276)
!304 = !DILocation(line: 690, column: 5, scope: !276)
!305 = !DILocation(line: 691, column: 9, scope: !276)
!306 = !DILocation(line: 691, scope: !276)
!307 = !DILocation(line: 714, column: 11, scope: !276)
!308 = !DILocation(line: 693, column: 15, scope: !276)
!309 = !DILocation(line: 695, column: 17, scope: !276)
!310 = !DILocation(line: 708, column: 17, scope: !276)
!311 = !DILocation(line: 695, scope: !276)
!312 = !DILocation(line: 699, column: 15, scope: !276)
!313 = !DILocation(line: 701, column: 17, scope: !276)
!314 = !DILocation(line: 701, scope: !276)
!315 = !DILocation(line: 705, column: 15, scope: !276)
!316 = !DILocation(line: 707, column: 17, scope: !276)
!317 = !DILocation(line: 707, scope: !276)
!318 = !DILocation(line: 708, scope: !276)
!319 = distinct !DISubprogram(name: "Parser.is_when_block", linkageName: "Parser.is_when_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !320)
!320 = !{!321}
!321 = !DILocalVariable(name: "lex", scope: !319, file: !1, line: 468, type: !7)
!322 = !DILocation(line: 468, column: 13, scope: !319)
!323 = !DILocation(line: 468, scope: !319)
!324 = !DILocation(line: 470, column: 17, scope: !319)
!325 = !DILocation(line: 473, column: 9, scope: !319)
!326 = distinct !DISubprogram(name: "Parser.parse_when_block", linkageName: "Parser.parse_when_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !327)
!327 = !{!328, !329, !330, !331, !332, !333, !334}
!328 = !DILocalVariable(name: "enabled", scope: !326, file: !1, line: 483, type: !7)
!329 = !DILocalVariable(name: "cond_kind", scope: !326, file: !1, line: 485, type: !7)
!330 = !DILocalVariable(name: "feat_name", scope: !326, file: !1, line: 489, type: !7)
!331 = !DILocalVariable(name: "val", scope: !326, file: !1, line: 490, type: !7)
!332 = !DILocalVariable(name: "prev", scope: !326, file: !1, line: 516, type: !7)
!333 = !DILocalVariable(name: "inner", scope: !326, file: !1, line: 517, type: !7)
!334 = !DILocalVariable(name: "depth", scope: !326, file: !1, line: 523, type: !7)
!335 = !DILocation(line: 483, column: 9, scope: !326)
!336 = !DILocation(line: 483, scope: !326)
!337 = !DILocation(line: 485, column: 13, scope: !326)
!338 = !DILocation(line: 485, scope: !326)
!339 = !DILocation(line: 502, column: 25, scope: !326)
!340 = !DILocation(line: 492, column: 53, scope: !326)
!341 = !DILocation(line: 489, column: 21, scope: !326)
!342 = !DILocation(line: 489, scope: !326)
!343 = !DILocation(line: 490, column: 21, scope: !326)
!344 = !DILocation(line: 490, scope: !326)
!345 = !DILocation(line: 513, column: 13, scope: !326)
!346 = !DILocation(line: 523, column: 13, scope: !326)
!347 = !DILocation(line: 523, scope: !326)
!348 = !DILocation(line: 524, column: 13, scope: !326)
!349 = !DILocation(line: 529, column: 37, scope: !326)
!350 = !DILocation(line: 517, column: 17, scope: !326)
!351 = !DILocation(line: 515, column: 68, scope: !326)
!352 = !DILocation(line: 516, column: 17, scope: !326)
!353 = !DILocation(line: 516, scope: !326)
!354 = !DILocation(line: 517, scope: !326)
!355 = !DILocation(line: 526, column: 27, scope: !326)
!356 = !DILocation(line: 528, column: 27, scope: !326)
!357 = distinct !DISubprogram(name: "Parser.parse_block", linkageName: "Parser.parse_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !358)
!358 = !{!359, !360, !361, !362, !363, !364}
!359 = !DILocalVariable(name: "lb", scope: !357, file: !1, line: 542, type: !7)
!360 = !DILocalVariable(name: "stmts", scope: !357, file: !1, line: 543, type: !7)
!361 = !DILocalVariable(name: "budget", scope: !357, file: !1, line: 544, type: !7)
!362 = !DILocalVariable(name: "prev_pos", scope: !357, file: !1, line: 548, type: !7)
!363 = !DILocalVariable(name: "rb", scope: !357, file: !1, line: 555, type: !7)
!364 = !DILocalVariable(name: "result", scope: !357, file: !1, line: 556, type: !7)
!365 = !DILocation(line: 542, column: 9, scope: !357)
!366 = !DILocation(line: 542, scope: !357)
!367 = !DILocation(line: 543, column: 9, scope: !357)
!368 = !DILocation(line: 543, scope: !357)
!369 = !DILocation(line: 544, column: 9, scope: !357)
!370 = !DILocation(line: 544, scope: !357)
!371 = !DILocation(line: 545, column: 9, scope: !357)
!372 = !DILocation(line: 555, column: 9, scope: !357)
!373 = !DILocation(line: 555, scope: !357)
!374 = !DILocation(line: 556, column: 9, scope: !357)
!375 = !DILocation(line: 556, scope: !357)
!376 = !DILocation(line: 557, column: 9, scope: !357)
!377 = !DILocation(line: 547, column: 64, scope: !357)
!378 = !DILocation(line: 548, column: 13, scope: !357)
!379 = !DILocation(line: 548, scope: !357)
!380 = !DILocation(line: 553, column: 20, scope: !357)
!381 = distinct !DISubprogram(name: "Parser.parsed_decl_total", linkageName: "Parser.parsed_decl_total", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!382 = !DILocation(line: 561, column: 9, scope: !381)
!383 = distinct !DISubprogram(name: "Parser.final_decls_len", linkageName: "Parser.final_decls_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!384 = !DILocation(line: 565, column: 9, scope: !383)
!385 = distinct !DISubprogram(name: "read_config_file", linkageName: "read_config_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !386)
!386 = !{!387, !388, !389, !390}
!387 = !DILocalVariable(name: "fd", scope: !385, file: !1, line: 575, type: !7)
!388 = !DILocalVariable(name: "size", scope: !385, file: !1, line: 580, type: !7)
!389 = !DILocalVariable(name: "buf", scope: !385, file: !1, line: 587, type: !7)
!390 = !DILocalVariable(name: "n", scope: !385, file: !1, line: 592, type: !7)
!391 = !DILocation(line: 575, column: 5, scope: !385)
!392 = !DILocation(line: 575, scope: !385)
!393 = !DILocation(line: 578, column: 9, scope: !385)
!394 = !DILocation(line: 580, column: 5, scope: !385)
!395 = !DILocation(line: 580, scope: !385)
!396 = !DILocation(line: 584, column: 9, scope: !385)
!397 = !DILocation(line: 587, column: 5, scope: !385)
!398 = !DILocation(line: 587, scope: !385)
!399 = !DILocation(line: 590, column: 9, scope: !385)
!400 = !DILocation(line: 592, column: 5, scope: !385)
!401 = !DILocation(line: 592, scope: !385)
!402 = !DILocation(line: 594, column: 17, scope: !385)
!403 = !DILocation(line: 595, column: 5, scope: !385)
!404 = !DILocation(line: 603, column: 5, scope: !286)
!405 = !DILocation(line: 603, scope: !286)
!406 = !DILocation(line: 604, column: 5, scope: !286)
!407 = !DILocation(line: 604, scope: !286)
!408 = !DILocation(line: 605, column: 5, scope: !286)
!409 = !DILocation(line: 605, scope: !286)
!410 = !DILocation(line: 606, column: 5, scope: !286)
!411 = !DILocation(line: 608, column: 9, scope: !286)
!412 = !DILocation(line: 609, column: 17, scope: !286)
!413 = !DILocation(line: 611, column: 25, scope: !286)
!414 = !DILocation(line: 612, column: 9, scope: !286)
!415 = !DILocation(line: 612, scope: !286)
!416 = !DILocation(line: 615, column: 17, scope: !286)
!417 = !DILocation(line: 616, column: 13, scope: !286)
!418 = !DILocation(line: 620, column: 13, scope: !286)
!419 = !DILocation(line: 623, column: 13, scope: !286)
!420 = !DILocation(line: 621, column: 21, scope: !286)
!421 = !DILocation(line: 628, column: 13, scope: !286)
!422 = !DILocation(line: 628, scope: !286)
!423 = !DILocation(line: 629, column: 13, scope: !286)
!424 = !DILocation(line: 640, column: 13, scope: !286)
!425 = !DILocation(line: 630, column: 21, scope: !286)
!426 = !DILocation(line: 633, column: 17, scope: !286)
!427 = !DILocation(line: 633, scope: !286)
!428 = !DILocation(line: 634, column: 29, scope: !286)
!429 = !DILocation(line: 637, column: 13, scope: !286)
!430 = !DILocation(line: 638, column: 21, scope: !286)
!431 = !DILocation(line: 645, column: 13, scope: !286)
!432 = !DILocation(line: 645, scope: !286)
!433 = !DILocation(line: 646, column: 13, scope: !286)
!434 = !DILocation(line: 669, column: 13, scope: !286)
!435 = !DILocation(line: 679, column: 9, scope: !286)
!436 = !DILocation(line: 647, column: 17, scope: !286)
!437 = !DILocation(line: 647, scope: !286)
!438 = !DILocation(line: 651, column: 13, scope: !286)
!439 = !DILocation(line: 651, scope: !286)
!440 = !DILocation(line: 653, column: 13, scope: !286)
!441 = !DILocation(line: 648, column: 51, scope: !286)
!442 = !DILocation(line: 649, column: 21, scope: !286)
!443 = !DILocation(line: 654, column: 21, scope: !286)
!444 = !DILocation(line: 657, column: 21, scope: !286)
!445 = !DILocation(line: 659, column: 13, scope: !286)
!446 = !DILocation(line: 660, column: 21, scope: !286)
!447 = !DILocation(line: 663, column: 13, scope: !286)
!448 = !DILocation(line: 663, scope: !286)
!449 = !DILocation(line: 664, column: 13, scope: !286)
!450 = !DILocation(line: 665, column: 17, scope: !286)
!451 = !DILocation(line: 665, scope: !286)
!452 = !DILocation(line: 669, scope: !286)
!453 = !DILocation(line: 666, column: 62, scope: !286)
!454 = !DILocation(line: 667, column: 21, scope: !286)
