; ModuleID = 'bootstrap/stage2/src/parser/parser.vl'
source_filename = "bootstrap/stage2/src/parser/parser.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"expected \00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c", got \00" }>
@.vstr.2 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"expected newline or }, got \00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": error: \00" }>
@.vstr.4 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"type parameter parser exceeded step budget\00" }>
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.6 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected type parameter name\00" }>
@.vstr.7 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected type bound\00" }>
@.vstr.8 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected type bound\00" }>
@.vstr.9 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"where clause parser exceeded step budget\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.11 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected where clause type name\00" }>
@.vstr.12 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected type bound\00" }>
@.vstr.13 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"expected type bound\00" }>
@.vstr.14 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"parameter parser exceeded step budget\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"Self\00" }>
@.vstr.16 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"invalid self parameter type\00" }>
@.vstr.17 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"self\00" }>
@.vstr.18 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"invalid parameter\00" }>
@.vstr.19 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.20 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"invalid parameter type\00" }>
@.vstr.21 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"expected ':' in parameter\00" }>
@.vstr.22 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"when\00" }>
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"feature\00" }>
@.vstr.24 = internal constant <{ i64, [34 x i8] }> <{ i64 33, [34 x i8] c"unknown feature in when condition\00" }>
@.vstr.25 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"expected feature name string\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"debug\00" }>
@.vstr.27 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"unsupported when condition\00" }>
@.vstr.28 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"expected condition after 'when'\00" }>
@.vstr.29 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"vela: warning: cannot open config file\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"vela: warning: config file is empty\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"features\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"true\00" }>
@.vstr.37 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"false\00" }>
@.vstr.38 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.39 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>

declare i64 @eprintln(i64)

declare i64 @str_eq(i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__vela_get_argc()

declare i64 @__vela_get_arg_cstr(i64)

declare i64 @__libc_open(i64, i64, i64)

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_lseek(i64, i64, i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__vela_raw_cstr(i64)

define i64 @Parser.__field_get_tokens(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %tokens = load i64, ptr %f.ptr, align 8
  ret i64 %tokens
}

define i64 @Parser.__field_set_tokens(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @Parser.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %errors = load i64, ptr %f.ptr, align 8
  ret i64 %errors
}

define i64 @Parser.__field_set_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_num_errors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %num_errors = load i64, ptr %f.ptr, align 8
  ret i64 %num_errors
}

define i64 @Parser.__field_set_num_errors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_filename(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %filename = load i64, ptr %f.ptr, align 8
  ret i64 %filename
}

define i64 @Parser.__field_set_filename(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_step_budget(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %step_budget = load i64, ptr %f.ptr, align 8
  ret i64 %step_budget
}

define i64 @Parser.__field_set_step_budget(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_steps(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %steps = load i64, ptr %f.ptr, align 8
  ret i64 %steps
}

define i64 @Parser.__field_set_steps(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_pending_annotations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %pending_annotations = load i64, ptr %f.ptr, align 8
  ret i64 %pending_annotations
}

define i64 @Parser.__field_set_pending_annotations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.__field_get_pending_type_args(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %pending_type_args = load i64, ptr %f.ptr, align 8
  ret i64 %pending_type_args
}

define i64 @Parser.__field_set_pending_type_args(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Parser.new(i64 %0, i64 %1) !dbg !2 {
entry:
  %source = alloca i64, align 8
  store i64 %0, ptr %source, align 8
  %filename = alloca i64, align 8
  store i64 %1, ptr %filename, align 8
  %lex = alloca i64, align 8, !dbg !9
  %source1 = load i64, ptr %source, align 8, !dbg !9, !tbaa !10
  %filename2 = load i64, ptr %filename, align 8, !dbg !9, !tbaa !10
  %call = call i64 @Lexer.new(i64 %source1, i64 %filename2), !dbg !9
  store i64 %call, ptr %lex, align 8, !dbg !9, !tbaa !10
    #dbg_declare(ptr %lex, !6, !DIExpression(), !14)
  %lex3 = load i64, ptr %lex, align 8, !dbg !15, !tbaa !10
  %call4 = call i64 @Lexer.tokenize(i64 %lex3), !dbg !15
  %tokens = alloca i64, align 8, !dbg !15
  store i64 %call4, ptr %tokens, align 8, !dbg !15
    #dbg_declare(ptr %tokens, !8, !DIExpression(), !16)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !17
  store i64 %call4, ptr %field, align 8, !dbg !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !17
  store i64 0, ptr %field5, align 8, !dbg !17
  %call6 = call i64 @List.new(), !dbg !17
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !17
  store i64 %call6, ptr %field7, align 8, !dbg !17
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !17
  store i64 0, ptr %field8, align 8, !dbg !17
  %filename9 = load i64, ptr %filename, align 8, !dbg !17, !tbaa !10
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !17
  store i64 %filename9, ptr %field10, align 8, !dbg !17
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !17
  store i64 200000, ptr %field11, align 8, !dbg !17
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !17
  store i64 0, ptr %field12, align 8, !dbg !17
  %call13 = call i64 @List.new(), !dbg !17
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !17
  store i64 %call13, ptr %field14, align 8, !dbg !17
  %call15 = call i64 @List.new(), !dbg !17
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !17
  store i64 %call15, ptr %field16, align 8, !dbg !17
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !17
  ret i64 %struct.i64, !dbg !17
}

declare i64 @Lexer.new(i64, i64)

declare i64 @Lexer.tokenize(i64)

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @Parser.cur(i64 %0) !dbg !18 {
entry:
  %self = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %self, align 8, !dbg !17
  %self1 = load i64, ptr %self, align 8, !dbg !17, !tbaa !10
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !17
  %pos = load i64, ptr %field, align 8, !dbg !17
  %self2 = load i64, ptr %self, align 8, !dbg !17, !tbaa !10
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !17
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !17
  %tokens = load i64, ptr %field4, align 8, !dbg !17
  %call = call i64 @List.len(i64 %tokens), !dbg !17
  %ge = icmp sge i64 %pos, %call, !dbg !17
  %ge.i64 = zext i1 %ge to i64, !dbg !17
  %cond = trunc i64 %ge.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  %call5 = call i64 @Pos.unknown(), !dbg !19
  %call6 = call i64 @Token.eof(i64 %call5), !dbg !19
  ret i64 %call6, !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %self7 = load i64, ptr %self, align 8, !dbg !20, !tbaa !10
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !20
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !20
  %tokens10 = load i64, ptr %field9, align 8, !dbg !20
  %self11 = load i64, ptr %self, align 8, !dbg !20, !tbaa !10
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !20
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !20
  %pos14 = load i64, ptr %field13, align 8, !dbg !20
  %tget = call i64 @__typed_list_get_8(i64 %tokens10, i64 %pos14), !dbg !20
  ret i64 %tget, !dbg !20
}

declare i64 @List.len(i64)

declare i64 @Token.eof(i64)

declare i64 @Pos.unknown()

declare i64 @__typed_list_get_8(i64, i64)

define i64 @Parser.cur_kind(i64 %0) !dbg !21 {
entry:
  %self = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %self, align 8, !dbg !20
  %self1 = load i64, ptr %self, align 8, !dbg !22, !tbaa !10
  %call = call i64 @Parser.cur(i64 %self1), !dbg !22
  %call2 = call i64 @Token.__field_get_kind(i64 %call), !dbg !22
  ret i64 %call2, !dbg !22
}

declare i64 @Token.__field_get_kind(i64)

define i64 @Parser.cur_pos(i64 %0) !dbg !23 {
entry:
  %self = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %self, align 8, !dbg !22
  %self1 = load i64, ptr %self, align 8, !dbg !24, !tbaa !10
  %call = call i64 @Parser.cur(i64 %self1), !dbg !24
  %call2 = call i64 @Token.__field_get_pos(i64 %call), !dbg !24
  ret i64 %call2, !dbg !24
}

declare i64 @Token.__field_get_pos(i64)

define i64 @Parser.peek(i64 %0) !dbg !25 {
entry:
  %self = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %self, align 8, !dbg !24
  %p = alloca i64, align 8, !dbg !29
  %self1 = load i64, ptr %self, align 8, !dbg !29, !tbaa !10
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !29
  %pos = load i64, ptr %field, align 8, !dbg !29
  %add = add i64 %pos, 1, !dbg !29
  store i64 %add, ptr %p, align 8, !dbg !29, !tbaa !10
    #dbg_declare(ptr %p, !27, !DIExpression(), !30)
  br label %while.cond, !dbg !31

while.cond:                                       ; preds = %merge, %entry
  %p2 = load i64, ptr %p, align 8, !dbg !31, !tbaa !10
  %self3 = load i64, ptr %self, align 8, !dbg !31, !tbaa !10
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !31
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !31
  %tokens = load i64, ptr %field5, align 8, !dbg !31
  %call = call i64 @List.len(i64 %tokens), !dbg !31
  %lt = icmp slt i64 %p2, %call, !dbg !31
  %lt.i64 = zext i1 %lt to i64, !dbg !31
  %cond = trunc i64 %lt.i64 to i1, !dbg !31
  br i1 %cond, label %while.body, label %while.end, !dbg !31

while.body:                                       ; preds = %while.cond
  %self6 = load i64, ptr %self, align 8, !dbg !32, !tbaa !10
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !32
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !32
  %tokens9 = load i64, ptr %field8, align 8, !dbg !32
  %p10 = load i64, ptr %p, align 8, !dbg !32, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %tokens9, i64 %p10), !dbg !32
  %t = alloca i64, align 8, !dbg !32
  store i64 %tget, ptr %t, align 8, !dbg !32
    #dbg_declare(ptr %t, !28, !DIExpression(), !33)
  %call11 = call i64 @Token.__field_get_kind(i64 %tget), !dbg !32
  %ne = icmp ne i64 %call11, 2, !dbg !32
  %ne.i64 = zext i1 %ne to i64, !dbg !32
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !32
  br i1 %cond12, label %then, label %else, !dbg !32

while.end:                                        ; preds = %while.cond
  %call13 = call i64 @Pos.unknown(), !dbg !34
  %call14 = call i64 @Token.eof(i64 %call13), !dbg !34
  ret i64 %call14, !dbg !34

then:                                             ; preds = %while.body
  ret i64 %tget, !dbg !35

else:                                             ; preds = %while.body
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %cur = load i64, ptr %p, align 8, !dbg !36
  %addaug = add i64 %cur, 1, !dbg !36
  store i64 %addaug, ptr %p, align 8, !dbg !36, !tbaa !10
  br label %while.cond, !dbg !36
}

define i64 @Parser.advance(i64 %0) !dbg !37 {
entry:
  %self = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %self, align 8, !dbg !34
  %self1 = load i64, ptr %self, align 8, !dbg !40, !tbaa !10
  %call = call i64 @Parser.cur(i64 %self1), !dbg !40
  %t = alloca i64, align 8, !dbg !40
  store i64 %call, ptr %t, align 8, !dbg !40
    #dbg_declare(ptr %t, !39, !DIExpression(), !41)
  %self2 = load i64, ptr %self, align 8, !dbg !40, !tbaa !10
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !40
  %pos = load i64, ptr %field, align 8, !dbg !40
  %self3 = load i64, ptr %self, align 8, !dbg !40, !tbaa !10
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !40
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !40
  %tokens = load i64, ptr %field5, align 8, !dbg !40
  %call6 = call i64 @List.len(i64 %tokens), !dbg !40
  %lt = icmp slt i64 %pos, %call6, !dbg !40
  %lt.i64 = zext i1 %lt to i64, !dbg !40
  %cond = trunc i64 %lt.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  %self7 = load i64, ptr %self, align 8, !dbg !42, !tbaa !10
  %s.ptr8 = inttoptr i64 %self7 to ptr, !dbg !42
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !42
  %fcur = load i64, ptr %field9, align 8, !dbg !42
  %addaug = add i64 %fcur, 1, !dbg !42
  store i64 %addaug, ptr %field9, align 8, !dbg !42
  br label %merge, !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !42
  %self10 = load i64, ptr %self, align 8, !dbg !43, !tbaa !10
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !43
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 6, !dbg !43
  %fcur13 = load i64, ptr %field12, align 8, !dbg !43
  %addaug14 = add i64 %fcur13, 1, !dbg !43
  store i64 %addaug14, ptr %field12, align 8, !dbg !43
  ret i64 %call, !dbg !44
}

define i64 @Parser.advance_pos(i64 %0) !dbg !45 {
entry:
  %self = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %self, align 8, !dbg !44
  %self1 = load i64, ptr %self, align 8, !dbg !46, !tbaa !10
  %call = call i64 @Parser.advance(i64 %self1), !dbg !46
  %call2 = call i64 @Token.__field_get_pos(i64 %call), !dbg !46
  ret i64 %call2, !dbg !46
}

define i64 @Parser.advance_lexeme(i64 %0) !dbg !47 {
entry:
  %self = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %self, align 8, !dbg !46
  %self1 = load i64, ptr %self, align 8, !dbg !48, !tbaa !10
  %call = call i64 @Parser.advance(i64 %self1), !dbg !48
  %call2 = call i64 @Token.__field_get_lexeme(i64 %call), !dbg !48
  ret i64 %call2, !dbg !48
}

declare i64 @Token.__field_get_lexeme(i64)

define i64 @Parser.check(i64 %0, i64 %1) !dbg !49 {
entry:
  %self = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %self, align 8, !dbg !48
  %kind = alloca i64, align 8, !dbg !48
  store i64 %1, ptr %kind, align 8, !dbg !48
  %self1 = load i64, ptr %self, align 8, !dbg !50, !tbaa !10
  %call = call i64 @Parser.cur_kind(i64 %self1), !dbg !50
  %kind2 = load i64, ptr %kind, align 8, !dbg !50, !tbaa !10
  %eq = icmp eq i64 %call, %kind2, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  ret i64 %eq.i64, !dbg !50
}

define i64 @Parser.is_effect_ident(i64 %0) !dbg !51 {
entry:
  %self = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %self, align 8, !dbg !50
  %self1 = load i64, ptr %self, align 8, !dbg !50, !tbaa !10
  %call = call i64 @Parser.check(i64 %self1, i64 3), !dbg !50
  %eq = icmp eq i64 %call, 0, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond, label %then, label %else, !dbg !50

then:                                             ; preds = %entry
  ret i64 0, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !71, !tbaa !10
  %call3 = call i64 @Parser.cur(i64 %self2), !dbg !71
  %call4 = call i64 @Token.__field_get_lexeme(i64 %call3), !dbg !71
  %lex = alloca i64, align 8, !dbg !71
  store i64 %call4, ptr %lex, align 8, !dbg !71
    #dbg_declare(ptr %lex, !53, !DIExpression(), !72)
  %call5 = call i64 @strlen(i64 %call4), !dbg !73
  %len = alloca i64, align 8, !dbg !73
  store i64 %call5, ptr %len, align 8, !dbg !73
    #dbg_declare(ptr %len, !54, !DIExpression(), !74)
  %eq6 = icmp eq i64 %call5, 2, !dbg !73
  %eq.i647 = zext i1 %eq6 to i64, !dbg !73
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !73
  br i1 %cond8, label %then9, label %else10, !dbg !73

then9:                                            ; preds = %merge
  %call12 = call i64 @byte_at(i64 %call4, i64 0), !dbg !75
  %c0 = alloca i64, align 8, !dbg !75
  store i64 %call12, ptr %c0, align 8, !dbg !75
    #dbg_declare(ptr %c0, !55, !DIExpression(), !76)
  %call13 = call i64 @byte_at(i64 %call4, i64 1), !dbg !77
  %c1 = alloca i64, align 8, !dbg !77
  store i64 %call13, ptr %c1, align 8, !dbg !77
    #dbg_declare(ptr %c1, !56, !DIExpression(), !78)
  %eq14 = icmp eq i64 %call12, 105, !dbg !77
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !77
  %and.l = trunc i64 %eq.i6415 to i1, !dbg !77
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !77

else10:                                           ; preds = %merge
  br label %merge11, !dbg !79

merge11:                                          ; preds = %else10, %merge21
  %ifval = phi i64 [ 0, %merge21 ], [ 0, %else10 ], !dbg !79
  %eq22 = icmp eq i64 %call5, 5, !dbg !79
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !79
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !79
  br i1 %cond24, label %then25, label %else26, !dbg !79

and.rhs:                                          ; preds = %then9
  %eq16 = icmp eq i64 %call13, 111, !dbg !77
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !77
  %and.r = trunc i64 %eq.i6417 to i1, !dbg !77
  br label %and.merge, !dbg !77

and.merge:                                        ; preds = %and.rhs, %then9
  %and = phi i64 [ 0, %then9 ], [ %eq.i6417, %and.rhs ], !dbg !77
  %cond18 = trunc i64 %and to i1, !dbg !77
  br i1 %cond18, label %then19, label %else20, !dbg !77

then19:                                           ; preds = %and.merge
  ret i64 1, !dbg !79

else20:                                           ; preds = %and.merge
  br label %merge21, !dbg !79

merge21:                                          ; preds = %else20
  br label %merge11, !dbg !79

then25:                                           ; preds = %merge11
  %call28 = call i64 @byte_at(i64 %call4, i64 0), !dbg !80
  %c029 = alloca i64, align 8, !dbg !80
  store i64 %call28, ptr %c029, align 8, !dbg !80
    #dbg_declare(ptr %c029, !57, !DIExpression(), !81)
  %call30 = call i64 @byte_at(i64 %call4, i64 1), !dbg !82
  %c131 = alloca i64, align 8, !dbg !82
  store i64 %call30, ptr %c131, align 8, !dbg !82
    #dbg_declare(ptr %c131, !58, !DIExpression(), !83)
  %call32 = call i64 @byte_at(i64 %call4, i64 2), !dbg !84
  %c2 = alloca i64, align 8, !dbg !84
  store i64 %call32, ptr %c2, align 8, !dbg !84
    #dbg_declare(ptr %c2, !59, !DIExpression(), !85)
  %call33 = call i64 @byte_at(i64 %call4, i64 3), !dbg !86
  %c3 = alloca i64, align 8, !dbg !86
  store i64 %call33, ptr %c3, align 8, !dbg !86
    #dbg_declare(ptr %c3, !60, !DIExpression(), !87)
  %call34 = call i64 @byte_at(i64 %call4, i64 4), !dbg !88
  %c4 = alloca i64, align 8, !dbg !88
  store i64 %call34, ptr %c4, align 8, !dbg !88
    #dbg_declare(ptr %c4, !61, !DIExpression(), !89)
  %eq35 = icmp eq i64 %call28, 97, !dbg !88
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !88
  %and.l37 = trunc i64 %eq.i6436 to i1, !dbg !88
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !88

else26:                                           ; preds = %merge11
  br label %merge27, !dbg !90

merge27:                                          ; preds = %else26, %merge102
  %ifval103 = phi i64 [ 0, %merge102 ], [ 0, %else26 ], !dbg !90
  %eq104 = icmp eq i64 %call5, 8, !dbg !90
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !90
  %cond106 = trunc i64 %eq.i64105 to i1, !dbg !90
  br i1 %cond106, label %then107, label %else108, !dbg !90

and.rhs38:                                        ; preds = %then25
  %eq40 = icmp eq i64 %call30, 115, !dbg !88
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !88
  %and.r42 = trunc i64 %eq.i6441 to i1, !dbg !88
  br label %and.merge39, !dbg !88

and.merge39:                                      ; preds = %and.rhs38, %then25
  %and43 = phi i64 [ 0, %then25 ], [ %eq.i6441, %and.rhs38 ], !dbg !88
  %and.l44 = trunc i64 %and43 to i1, !dbg !88
  br i1 %and.l44, label %and.rhs45, label %and.merge46, !dbg !88

and.rhs45:                                        ; preds = %and.merge39
  %eq47 = icmp eq i64 %call32, 121, !dbg !88
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !88
  %and.r49 = trunc i64 %eq.i6448 to i1, !dbg !88
  br label %and.merge46, !dbg !88

and.merge46:                                      ; preds = %and.rhs45, %and.merge39
  %and50 = phi i64 [ 0, %and.merge39 ], [ %eq.i6448, %and.rhs45 ], !dbg !88
  %and.l51 = trunc i64 %and50 to i1, !dbg !88
  br i1 %and.l51, label %and.rhs52, label %and.merge53, !dbg !88

and.rhs52:                                        ; preds = %and.merge46
  %eq54 = icmp eq i64 %call33, 110, !dbg !88
  %eq.i6455 = zext i1 %eq54 to i64, !dbg !88
  %and.r56 = trunc i64 %eq.i6455 to i1, !dbg !88
  br label %and.merge53, !dbg !88

and.merge53:                                      ; preds = %and.rhs52, %and.merge46
  %and57 = phi i64 [ 0, %and.merge46 ], [ %eq.i6455, %and.rhs52 ], !dbg !88
  %and.l58 = trunc i64 %and57 to i1, !dbg !88
  br i1 %and.l58, label %and.rhs59, label %and.merge60, !dbg !88

and.rhs59:                                        ; preds = %and.merge53
  %eq61 = icmp eq i64 %call34, 99, !dbg !88
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !88
  %and.r63 = trunc i64 %eq.i6462 to i1, !dbg !88
  br label %and.merge60, !dbg !88

and.merge60:                                      ; preds = %and.rhs59, %and.merge53
  %and64 = phi i64 [ 0, %and.merge53 ], [ %eq.i6462, %and.rhs59 ], !dbg !88
  %cond65 = trunc i64 %and64 to i1, !dbg !88
  br i1 %cond65, label %then66, label %else67, !dbg !88

then66:                                           ; preds = %and.merge60
  ret i64 1, !dbg !91

else67:                                           ; preds = %and.merge60
  br label %merge68, !dbg !91

merge68:                                          ; preds = %else67
  %eq69 = icmp eq i64 %call28, 97, !dbg !91
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !91
  %and.l71 = trunc i64 %eq.i6470 to i1, !dbg !91
  br i1 %and.l71, label %and.rhs72, label %and.merge73, !dbg !91

and.rhs72:                                        ; preds = %merge68
  %eq74 = icmp eq i64 %call30, 108, !dbg !91
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !91
  %and.r76 = trunc i64 %eq.i6475 to i1, !dbg !91
  br label %and.merge73, !dbg !91

and.merge73:                                      ; preds = %and.rhs72, %merge68
  %and77 = phi i64 [ 0, %merge68 ], [ %eq.i6475, %and.rhs72 ], !dbg !91
  %and.l78 = trunc i64 %and77 to i1, !dbg !91
  br i1 %and.l78, label %and.rhs79, label %and.merge80, !dbg !91

and.rhs79:                                        ; preds = %and.merge73
  %eq81 = icmp eq i64 %call32, 108, !dbg !91
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !91
  %and.r83 = trunc i64 %eq.i6482 to i1, !dbg !91
  br label %and.merge80, !dbg !91

and.merge80:                                      ; preds = %and.rhs79, %and.merge73
  %and84 = phi i64 [ 0, %and.merge73 ], [ %eq.i6482, %and.rhs79 ], !dbg !91
  %and.l85 = trunc i64 %and84 to i1, !dbg !91
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !91

and.rhs86:                                        ; preds = %and.merge80
  %eq88 = icmp eq i64 %call33, 111, !dbg !91
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !91
  %and.r90 = trunc i64 %eq.i6489 to i1, !dbg !91
  br label %and.merge87, !dbg !91

and.merge87:                                      ; preds = %and.rhs86, %and.merge80
  %and91 = phi i64 [ 0, %and.merge80 ], [ %eq.i6489, %and.rhs86 ], !dbg !91
  %and.l92 = trunc i64 %and91 to i1, !dbg !91
  br i1 %and.l92, label %and.rhs93, label %and.merge94, !dbg !91

and.rhs93:                                        ; preds = %and.merge87
  %eq95 = icmp eq i64 %call34, 99, !dbg !91
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !91
  %and.r97 = trunc i64 %eq.i6496 to i1, !dbg !91
  br label %and.merge94, !dbg !91

and.merge94:                                      ; preds = %and.rhs93, %and.merge87
  %and98 = phi i64 [ 0, %and.merge87 ], [ %eq.i6496, %and.rhs93 ], !dbg !91
  %cond99 = trunc i64 %and98 to i1, !dbg !91
  br i1 %cond99, label %then100, label %else101, !dbg !91

then100:                                          ; preds = %and.merge94
  ret i64 1, !dbg !90

else101:                                          ; preds = %and.merge94
  br label %merge102, !dbg !90

merge102:                                         ; preds = %else101
  br label %merge27, !dbg !90

then107:                                          ; preds = %merge27
  %call110 = call i64 @byte_at(i64 %call4, i64 0), !dbg !92
  %c0111 = alloca i64, align 8, !dbg !92
  store i64 %call110, ptr %c0111, align 8, !dbg !92
    #dbg_declare(ptr %c0111, !62, !DIExpression(), !93)
  %call112 = call i64 @byte_at(i64 %call4, i64 1), !dbg !94
  %c1113 = alloca i64, align 8, !dbg !94
  store i64 %call112, ptr %c1113, align 8, !dbg !94
    #dbg_declare(ptr %c1113, !63, !DIExpression(), !95)
  %call114 = call i64 @byte_at(i64 %call4, i64 2), !dbg !96
  %c2115 = alloca i64, align 8, !dbg !96
  store i64 %call114, ptr %c2115, align 8, !dbg !96
    #dbg_declare(ptr %c2115, !64, !DIExpression(), !97)
  %call116 = call i64 @byte_at(i64 %call4, i64 3), !dbg !98
  %c3117 = alloca i64, align 8, !dbg !98
  store i64 %call116, ptr %c3117, align 8, !dbg !98
    #dbg_declare(ptr %c3117, !65, !DIExpression(), !99)
  %call118 = call i64 @byte_at(i64 %call4, i64 4), !dbg !100
  %c4119 = alloca i64, align 8, !dbg !100
  store i64 %call118, ptr %c4119, align 8, !dbg !100
    #dbg_declare(ptr %c4119, !66, !DIExpression(), !101)
  %call120 = call i64 @byte_at(i64 %call4, i64 5), !dbg !102
  %c5 = alloca i64, align 8, !dbg !102
  store i64 %call120, ptr %c5, align 8, !dbg !102
    #dbg_declare(ptr %c5, !67, !DIExpression(), !103)
  %call121 = call i64 @byte_at(i64 %call4, i64 6), !dbg !104
  %c6 = alloca i64, align 8, !dbg !104
  store i64 %call121, ptr %c6, align 8, !dbg !104
    #dbg_declare(ptr %c6, !68, !DIExpression(), !105)
  %call122 = call i64 @byte_at(i64 %call4, i64 7), !dbg !106
  %c7 = alloca i64, align 8, !dbg !106
  store i64 %call122, ptr %c7, align 8, !dbg !106
    #dbg_declare(ptr %c7, !69, !DIExpression(), !107)
  %eq123 = icmp eq i64 %call110, 98, !dbg !106
  %eq.i64124 = zext i1 %eq123 to i64, !dbg !106
  %and.l125 = trunc i64 %eq.i64124 to i1, !dbg !106
  br i1 %and.l125, label %and.rhs126, label %and.merge127, !dbg !106

else108:                                          ; preds = %merge27
  br label %merge109, !dbg !108

merge109:                                         ; preds = %else108, %merge177
  %ifval178 = phi i64 [ 0, %merge177 ], [ 0, %else108 ], !dbg !108
  ret i64 0, !dbg !109

and.rhs126:                                       ; preds = %then107
  %eq128 = icmp eq i64 %call112, 108, !dbg !106
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !106
  %and.r130 = trunc i64 %eq.i64129 to i1, !dbg !106
  br label %and.merge127, !dbg !106

and.merge127:                                     ; preds = %and.rhs126, %then107
  %and131 = phi i64 [ 0, %then107 ], [ %eq.i64129, %and.rhs126 ], !dbg !106
  %and.l132 = trunc i64 %and131 to i1, !dbg !106
  br i1 %and.l132, label %and.rhs133, label %and.merge134, !dbg !106

and.rhs133:                                       ; preds = %and.merge127
  %eq135 = icmp eq i64 %call114, 111, !dbg !106
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !106
  %and.r137 = trunc i64 %eq.i64136 to i1, !dbg !106
  br label %and.merge134, !dbg !106

and.merge134:                                     ; preds = %and.rhs133, %and.merge127
  %and138 = phi i64 [ 0, %and.merge127 ], [ %eq.i64136, %and.rhs133 ], !dbg !106
  %and.l139 = trunc i64 %and138 to i1, !dbg !106
  br i1 %and.l139, label %and.rhs140, label %and.merge141, !dbg !106

and.rhs140:                                       ; preds = %and.merge134
  %eq142 = icmp eq i64 %call116, 99, !dbg !106
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !106
  %and.r144 = trunc i64 %eq.i64143 to i1, !dbg !106
  br label %and.merge141, !dbg !106

and.merge141:                                     ; preds = %and.rhs140, %and.merge134
  %and145 = phi i64 [ 0, %and.merge134 ], [ %eq.i64143, %and.rhs140 ], !dbg !106
  %and.l146 = trunc i64 %and145 to i1, !dbg !106
  br i1 %and.l146, label %and.rhs147, label %and.merge148, !dbg !106

and.rhs147:                                       ; preds = %and.merge141
  %eq149 = icmp eq i64 %call118, 107, !dbg !106
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !106
  %and.r151 = trunc i64 %eq.i64150 to i1, !dbg !106
  br label %and.merge148, !dbg !106

and.merge148:                                     ; preds = %and.rhs147, %and.merge141
  %and152 = phi i64 [ 0, %and.merge141 ], [ %eq.i64150, %and.rhs147 ], !dbg !106
  %and.l153 = trunc i64 %and152 to i1, !dbg !106
  br i1 %and.l153, label %and.rhs154, label %and.merge155, !dbg !106

and.rhs154:                                       ; preds = %and.merge148
  %eq156 = icmp eq i64 %call120, 105, !dbg !106
  %eq.i64157 = zext i1 %eq156 to i64, !dbg !106
  %and.r158 = trunc i64 %eq.i64157 to i1, !dbg !106
  br label %and.merge155, !dbg !106

and.merge155:                                     ; preds = %and.rhs154, %and.merge148
  %and159 = phi i64 [ 0, %and.merge148 ], [ %eq.i64157, %and.rhs154 ], !dbg !106
  %and.l160 = trunc i64 %and159 to i1, !dbg !106
  br i1 %and.l160, label %and.rhs161, label %and.merge162, !dbg !106

and.rhs161:                                       ; preds = %and.merge155
  %eq163 = icmp eq i64 %call121, 110, !dbg !106
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !106
  %and.r165 = trunc i64 %eq.i64164 to i1, !dbg !106
  br label %and.merge162, !dbg !106

and.merge162:                                     ; preds = %and.rhs161, %and.merge155
  %and166 = phi i64 [ 0, %and.merge155 ], [ %eq.i64164, %and.rhs161 ], !dbg !106
  %and.l167 = trunc i64 %and166 to i1, !dbg !106
  br i1 %and.l167, label %and.rhs168, label %and.merge169, !dbg !106

and.rhs168:                                       ; preds = %and.merge162
  %eq170 = icmp eq i64 %call122, 103, !dbg !106
  %eq.i64171 = zext i1 %eq170 to i64, !dbg !106
  %and.r172 = trunc i64 %eq.i64171 to i1, !dbg !106
  br label %and.merge169, !dbg !106

and.merge169:                                     ; preds = %and.rhs168, %and.merge162
  %and173 = phi i64 [ 0, %and.merge162 ], [ %eq.i64171, %and.rhs168 ], !dbg !106
  %cond174 = trunc i64 %and173 to i1, !dbg !106
  br i1 %cond174, label %then175, label %else176, !dbg !106

then175:                                          ; preds = %and.merge169
  ret i64 1, !dbg !108

else176:                                          ; preds = %and.merge169
  br label %merge177, !dbg !108

merge177:                                         ; preds = %else176
  br label %merge109, !dbg !108
}

define i64 @Parser.expect(i64 %0, i64 %1) !dbg !110 {
entry:
  %self = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %self, align 8, !dbg !109
  %kind = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %kind, align 8, !dbg !109
  %self1 = load i64, ptr %self, align 8, !dbg !109, !tbaa !10
  %call = call i64 @Parser.cur_kind(i64 %self1), !dbg !109
  %kind2 = load i64, ptr %kind, align 8, !dbg !109, !tbaa !10
  %eq = icmp eq i64 %call, %kind2, !dbg !109
  %eq.i64 = zext i1 %eq to i64, !dbg !109
  %cond = trunc i64 %eq.i64 to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  %self3 = load i64, ptr %self, align 8, !dbg !111, !tbaa !10
  %call4 = call i64 @Parser.advance(i64 %self3), !dbg !111
  ret i64 %call4, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !111, !tbaa !10
  %self6 = load i64, ptr %self, align 8, !dbg !111, !tbaa !10
  %call7 = call i64 @Parser.cur_pos(i64 %self6), !dbg !111
  %kind8 = load i64, ptr %kind, align 8, !dbg !111, !tbaa !10
  %call9 = call i64 @token_name(i64 %kind8), !dbg !111
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call9), !dbg !111
  %concat10 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !111
  %self11 = load i64, ptr %self, align 8, !dbg !111, !tbaa !10
  %call12 = call i64 @Parser.cur_kind(i64 %self11), !dbg !111
  %call13 = call i64 @token_name(i64 %call12), !dbg !111
  %concat14 = call i64 @__vela_string_concat(i64 %concat10, i64 %call13), !dbg !111
  %call15 = call i64 @Parser.error(i64 %self5, i64 %call7, i64 %concat14), !dbg !111
  %self16 = load i64, ptr %self, align 8, !dbg !112, !tbaa !10
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !112
  ret i64 %call17, !dbg !112
}

define i64 @Parser.error(i64 %0, i64 %1, i64 %2) !dbg !113 {
entry:
  %self = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %self, align 8, !dbg !117
  %pos = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %pos, align 8, !dbg !117
  %msg = alloca i64, align 8, !dbg !117
  store i64 %2, ptr %msg, align 8, !dbg !117
  %self1 = load i64, ptr %self, align 8, !dbg !119, !tbaa !10
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !119
  %fcur = load i64, ptr %field, align 8, !dbg !119
  %addaug = add i64 %fcur, 1, !dbg !119
  store i64 %addaug, ptr %field, align 8, !dbg !119
  %pos2 = load i64, ptr %pos, align 8, !dbg !120, !tbaa !10
  %call = call i64 @Pos.format(i64 %pos2), !dbg !120
  %loc = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %loc, align 8, !dbg !120
    #dbg_declare(ptr %loc, !115, !DIExpression(), !121)
  %call3 = call i64 @__vela_string_concat(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !122
  %msg4 = load i64, ptr %msg, align 8, !dbg !122, !tbaa !10
  %call5 = call i64 @__vela_string_concat(i64 %call3, i64 %msg4), !dbg !122
  %formatted = alloca i64, align 8, !dbg !122
  store i64 %call5, ptr %formatted, align 8, !dbg !122
    #dbg_declare(ptr %formatted, !116, !DIExpression(), !123)
  %self6 = load i64, ptr %self, align 8, !dbg !122, !tbaa !10
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !122
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 2, !dbg !122
  %errors = load i64, ptr %field8, align 8, !dbg !122
  %call9 = call i64 @List.push(i64 %errors, i64 %call5), !dbg !122
  %call10 = call i64 @eprintln(i64 %call5), !dbg !122
  ret i64 %call10, !dbg !122
}

declare i64 @token_name(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @Parser.expect_pos(i64 %0, i64 %1) !dbg !124 {
entry:
  %self = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %self, align 8, !dbg !112
  %kind = alloca i64, align 8, !dbg !112
  store i64 %1, ptr %kind, align 8, !dbg !112
  %self1 = load i64, ptr %self, align 8, !dbg !127, !tbaa !10
  %kind2 = load i64, ptr %kind, align 8, !dbg !127, !tbaa !10
  %call = call i64 @Parser.expect(i64 %self1, i64 %kind2), !dbg !127
  %tok = alloca i64, align 8, !dbg !127
  store i64 %call, ptr %tok, align 8, !dbg !127
    #dbg_declare(ptr %tok, !126, !DIExpression(), !128)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !129
  %pos = load i64, ptr %field, align 8, !dbg !129
  ret i64 %pos, !dbg !129
}

define i64 @Parser.expect_lexeme(i64 %0, i64 %1) !dbg !130 {
entry:
  %self = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %self, align 8, !dbg !129
  %kind = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %kind, align 8, !dbg !129
  %self1 = load i64, ptr %self, align 8, !dbg !133, !tbaa !10
  %kind2 = load i64, ptr %kind, align 8, !dbg !133, !tbaa !10
  %call = call i64 @Parser.expect(i64 %self1, i64 %kind2), !dbg !133
  %tok = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %tok, align 8, !dbg !133
    #dbg_declare(ptr %tok, !132, !DIExpression(), !134)
  %s.ptr = inttoptr i64 %call to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !135
  %lexeme = load i64, ptr %field, align 8, !dbg !135
  ret i64 %lexeme, !dbg !135
}

define i64 @Parser.skip_newlines(i64 %0) !dbg !136 {
entry:
  %self = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %self, align 8, !dbg !135
  br label %while.cond, !dbg !137

while.cond:                                       ; preds = %while.body, %entry
  %self1 = load i64, ptr %self, align 8, !dbg !137, !tbaa !10
  %call = call i64 @Parser.cur_kind(i64 %self1), !dbg !137
  %eq = icmp eq i64 %call, 2, !dbg !137
  %eq.i64 = zext i1 %eq to i64, !dbg !137
  %cond = trunc i64 %eq.i64 to i1, !dbg !137
  br i1 %cond, label %while.body, label %while.end, !dbg !137

while.body:                                       ; preds = %while.cond
  %self2 = load i64, ptr %self, align 8, !dbg !137, !tbaa !10
  %call3 = call i64 @Parser.advance(i64 %self2), !dbg !137
  br label %while.cond, !dbg !137

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !137
}

define i64 @Parser.expect_newline(i64 %0) !dbg !138 {
entry:
  %self = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %self, align 8, !dbg !137
  %self1 = load i64, ptr %self, align 8, !dbg !137, !tbaa !10
  %call = call i64 @Parser.check(i64 %self1, i64 2), !dbg !137
  %or.l = trunc i64 %call to i1, !dbg !137
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !137

or.rhs:                                           ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !137, !tbaa !10
  %call3 = call i64 @Parser.check(i64 %self2, i64 1), !dbg !137
  br label %or.merge, !dbg !137

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !137
  %or.l4 = trunc i64 %or to i1, !dbg !137
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !137

or.rhs5:                                          ; preds = %or.merge
  %self7 = load i64, ptr %self, align 8, !dbg !137, !tbaa !10
  %call8 = call i64 @Parser.check(i64 %self7, i64 56), !dbg !137
  br label %or.merge6, !dbg !137

or.merge6:                                        ; preds = %or.rhs5, %or.merge
  %or9 = phi i64 [ 1, %or.merge ], [ %call8, %or.rhs5 ], !dbg !137
  %cond = trunc i64 %or9 to i1, !dbg !137
  br i1 %cond, label %then, label %else, !dbg !137

then:                                             ; preds = %or.merge6
  %self10 = load i64, ptr %self, align 8, !dbg !137, !tbaa !10
  %call11 = call i64 @Parser.check(i64 %self10, i64 2), !dbg !137
  %cond12 = trunc i64 %call11 to i1, !dbg !137
  br i1 %cond12, label %then13, label %else14, !dbg !137

else:                                             ; preds = %or.merge6
  br label %merge, !dbg !141

merge:                                            ; preds = %else
  %self18 = load i64, ptr %self, align 8, !dbg !142, !tbaa !10
  %call19 = call i64 @Parser.cur_kind(i64 %self18), !dbg !142
  %call20 = call i64 @token_name(i64 %call19), !dbg !142
  %tname = alloca i64, align 8, !dbg !142
  store i64 %call20, ptr %tname, align 8, !dbg !142
    #dbg_declare(ptr %tname, !140, !DIExpression(), !143)
  %self21 = load i64, ptr %self, align 8, !dbg !142, !tbaa !10
  %self22 = load i64, ptr %self, align 8, !dbg !142, !tbaa !10
  %call23 = call i64 @Parser.cur_pos(i64 %self22), !dbg !142
  %call24 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call20), !dbg !142
  %call25 = call i64 @Parser.error(i64 %self21, i64 %call23, i64 %call24), !dbg !142
  ret i64 %call25, !dbg !142

then13:                                           ; preds = %then
  %self16 = load i64, ptr %self, align 8, !dbg !137, !tbaa !10
  %call17 = call i64 @Parser.advance(i64 %self16), !dbg !137
  br label %merge15, !dbg !137

else14:                                           ; preds = %then
  br label %merge15, !dbg !137

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %call17, %then13 ], [ 0, %else14 ], !dbg !137
  ret i64 0, !dbg !141
}

define i64 @Parser.at_end(i64 %0) !dbg !118 {
entry:
  %self = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %self, align 8, !dbg !142
  %self1 = load i64, ptr %self, align 8, !dbg !117, !tbaa !10
  %call = call i64 @Parser.cur_kind(i64 %self1), !dbg !117
  %eq = icmp eq i64 %call, 1, !dbg !117
  %eq.i64 = zext i1 %eq to i64, !dbg !117
  ret i64 %eq.i64, !dbg !117
}

declare i64 @Pos.format(i64)

declare i64 @List.push(i64, i64)

define i64 @Parser.error_count(i64 %0) !dbg !144 {
entry:
  %self = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %self, align 8, !dbg !122
  %self1 = load i64, ptr %self, align 8, !dbg !145, !tbaa !10
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !145
  %num_errors = load i64, ptr %field, align 8, !dbg !145
  ret i64 %num_errors, !dbg !145
}

define i64 @Parser.get_errors(i64 %0) !dbg !146 {
entry:
  %self = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %self, align 8, !dbg !145
  %self1 = load i64, ptr %self, align 8, !dbg !147, !tbaa !10
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !147
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !147
  %errors = load i64, ptr %field, align 8, !dbg !147
  ret i64 %errors, !dbg !147
}

define i64 @Parser.token_count(i64 %0) !dbg !148 {
entry:
  %self = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %self, align 8, !dbg !147
  %self1 = load i64, ptr %self, align 8, !dbg !149, !tbaa !10
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !149
  %tokens = load i64, ptr %field, align 8, !dbg !149
  %call = call i64 @List.len(i64 %tokens), !dbg !149
  ret i64 %call, !dbg !149
}

define i64 @Parser.pos_value(i64 %0) !dbg !150 {
entry:
  %self = alloca i64, align 8, !dbg !149
  store i64 %0, ptr %self, align 8, !dbg !149
  %self1 = load i64, ptr %self, align 8, !dbg !151, !tbaa !10
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !151
  %pos = load i64, ptr %field, align 8, !dbg !151
  ret i64 %pos, !dbg !151
}

define i64 @Parser.filename_ref(i64 %0) !dbg !152 {
entry:
  %self = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %self, align 8, !dbg !151
  %self1 = load i64, ptr %self, align 8, !dbg !153, !tbaa !10
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !153
  %filename = load i64, ptr %field, align 8, !dbg !153
  ret i64 %filename, !dbg !153
}

define i64 @Parser.peek_kind(i64 %0) !dbg !154 {
entry:
  %self = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %self, align 8, !dbg !153
  %self1 = load i64, ptr %self, align 8, !dbg !155, !tbaa !10
  %call = call i64 @Parser.peek(i64 %self1), !dbg !155
  %call2 = call i64 @Token.__field_get_kind(i64 %call), !dbg !155
  ret i64 %call2, !dbg !155
}

define i64 @Parser.parse_type_params(i64 %0) !dbg !156 {
entry:
  %self = alloca i64, align 8, !dbg !155
  store i64 %0, ptr %self, align 8, !dbg !155
  %params = alloca i64, align 8, !dbg !164
  %call = call i64 @List.new(), !dbg !164
  store i64 %call, ptr %params, align 8, !dbg !164, !tbaa !10
    #dbg_declare(ptr %params, !158, !DIExpression(), !165)
  %self1 = load i64, ptr %self, align 8, !dbg !164, !tbaa !10
  %call2 = call i64 @Parser.check(i64 %self1, i64 69), !dbg !164
  %not.cmp = icmp eq i64 %call2, 0, !dbg !164
  %not = zext i1 %not.cmp to i64, !dbg !164
  %cond = trunc i64 %not to i1, !dbg !164
  br i1 %cond, label %then, label %else, !dbg !164

then:                                             ; preds = %entry
  %params3 = load i64, ptr %params, align 8, !dbg !166, !tbaa !10
  ret i64 %params3, !dbg !166

else:                                             ; preds = %entry
  br label %merge, !dbg !166

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !166, !tbaa !10
  %call5 = call i64 @Parser.advance(i64 %self4), !dbg !166
  %steps = alloca i64, align 8, !dbg !167
  store i64 0, ptr %steps, align 8, !dbg !167, !tbaa !10
    #dbg_declare(ptr %steps, !159, !DIExpression(), !168)
  br label %while.cond, !dbg !169

while.cond:                                       ; preds = %merge73, %merge
  %self6 = load i64, ptr %self, align 8, !dbg !169, !tbaa !10
  %call7 = call i64 @Parser.check(i64 %self6, i64 70), !dbg !169
  %not.cmp8 = icmp eq i64 %call7, 0, !dbg !169
  %not9 = zext i1 %not.cmp8 to i64, !dbg !169
  %and.l = trunc i64 %not9 to i1, !dbg !169
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !169

while.body:                                       ; preds = %and.merge
  %steps15 = load i64, ptr %steps, align 8, !dbg !169, !tbaa !10
  %ge = icmp sge i64 %steps15, 256, !dbg !169
  %ge.i64 = zext i1 %ge to i64, !dbg !169
  %cond16 = trunc i64 %ge.i64 to i1, !dbg !169
  br i1 %cond16, label %then17, label %else18, !dbg !169

while.end:                                        ; preds = %then35, %then17, %and.merge
  %self130 = load i64, ptr %self, align 8, !dbg !170, !tbaa !10
  %call131 = call i64 @Parser.expect(i64 %self130, i64 70), !dbg !170
  %params132 = load i64, ptr %params, align 8, !dbg !171, !tbaa !10
  ret i64 %params132, !dbg !171

and.rhs:                                          ; preds = %while.cond
  %self10 = load i64, ptr %self, align 8, !dbg !169, !tbaa !10
  %call11 = call i64 @Parser.at_end(i64 %self10), !dbg !169
  %not.cmp12 = icmp eq i64 %call11, 0, !dbg !169
  %not13 = zext i1 %not.cmp12 to i64, !dbg !169
  %and.r = trunc i64 %not13 to i1, !dbg !169
  br label %and.merge, !dbg !169

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not13, %and.rhs ], !dbg !169
  %cond14 = trunc i64 %and to i1, !dbg !169
  br i1 %cond14, label %while.body, label %while.end, !dbg !169

then17:                                           ; preds = %while.body
  %self20 = load i64, ptr %self, align 8, !dbg !169, !tbaa !10
  %self21 = load i64, ptr %self, align 8, !dbg !169, !tbaa !10
  %call22 = call i64 @Parser.cur_pos(i64 %self21), !dbg !169
  %call23 = call i64 @Parser.error(i64 %self20, i64 %call22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !169
  br label %while.end, !dbg !172

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !172

merge19:                                          ; preds = %else18, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else18 ], !dbg !172
  %cur = load i64, ptr %steps, align 8, !dbg !173
  %addaug = add i64 %cur, 1, !dbg !173
  store i64 %addaug, ptr %steps, align 8, !dbg !173, !tbaa !10
  %params24 = load i64, ptr %params, align 8, !dbg !173, !tbaa !10
  %call25 = call i64 @List.len(i64 %params24), !dbg !173
  %gt = icmp sgt i64 %call25, 0, !dbg !173
  %gt.i64 = zext i1 %gt to i64, !dbg !173
  %cond26 = trunc i64 %gt.i64 to i1, !dbg !173
  br i1 %cond26, label %then27, label %else28, !dbg !173

post.break:                                       ; No predecessors!
  br label %merge19, !dbg !172

then27:                                           ; preds = %merge19
  %self30 = load i64, ptr %self, align 8, !dbg !173, !tbaa !10
  %call31 = call i64 @Parser.expect(i64 %self30, i64 59), !dbg !173
  %self32 = load i64, ptr %self, align 8, !dbg !173, !tbaa !10
  %call33 = call i64 @Parser.check(i64 %self32, i64 70), !dbg !173
  %cond34 = trunc i64 %call33 to i1, !dbg !173
  br i1 %cond34, label %then35, label %else36, !dbg !173

else28:                                           ; preds = %merge19
  br label %merge29, !dbg !174

merge29:                                          ; preds = %else28, %merge37
  %ifval40 = phi i64 [ %ifval39, %merge37 ], [ 0, %else28 ], !dbg !174
  %self41 = load i64, ptr %self, align 8, !dbg !175, !tbaa !10
  %call42 = call i64 @Parser.cur_pos(i64 %self41), !dbg !175
  %name_pos = alloca i64, align 8, !dbg !175
  store i64 %call42, ptr %name_pos, align 8, !dbg !175
    #dbg_declare(ptr %name_pos, !160, !DIExpression(), !176)
  %name = alloca i64, align 8, !dbg !177
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !177, !tbaa !10
    #dbg_declare(ptr %name, !161, !DIExpression(), !178)
  %self43 = load i64, ptr %self, align 8, !dbg !177, !tbaa !10
  %call44 = call i64 @Parser.check(i64 %self43, i64 3), !dbg !177
  %cond45 = trunc i64 %call44 to i1, !dbg !177
  br i1 %cond45, label %then46, label %else47, !dbg !177

then35:                                           ; preds = %then27
  br label %while.end, !dbg !174

else36:                                           ; preds = %then27
  br label %merge37, !dbg !174

merge37:                                          ; preds = %else36, %post.break38
  %ifval39 = phi i64 [ 0, %post.break38 ], [ 0, %else36 ], !dbg !174
  br label %merge29, !dbg !174

post.break38:                                     ; No predecessors!
  br label %merge37, !dbg !174

then46:                                           ; preds = %merge29
  %self49 = load i64, ptr %self, align 8, !dbg !179, !tbaa !10
  %call50 = call i64 @Parser.advance_lexeme(i64 %self49), !dbg !179
  store i64 %call50, ptr %name, align 8, !dbg !179, !tbaa !10
  br label %merge48, !dbg !179

else47:                                           ; preds = %merge29
  %self51 = load i64, ptr %self, align 8, !dbg !179, !tbaa !10
  %self52 = load i64, ptr %self, align 8, !dbg !179, !tbaa !10
  %call53 = call i64 @Parser.cur_pos(i64 %self52), !dbg !179
  %call54 = call i64 @Parser.error(i64 %self51, i64 %call53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !179
  %self55 = load i64, ptr %self, align 8, !dbg !179, !tbaa !10
  %call56 = call i64 @Parser.at_end(i64 %self55), !dbg !179
  %not.cmp57 = icmp eq i64 %call56, 0, !dbg !179
  %not58 = zext i1 %not.cmp57 to i64, !dbg !179
  %cond59 = trunc i64 %not58 to i1, !dbg !179
  br i1 %cond59, label %then60, label %else61, !dbg !179

merge48:                                          ; preds = %merge62, %then46
  %ifval66 = phi i64 [ %call50, %then46 ], [ %ifval65, %merge62 ], !dbg !179
  %bounds = alloca i64, align 8, !dbg !180
  %call67 = call i64 @List.new(), !dbg !180
  store i64 %call67, ptr %bounds, align 8, !dbg !180, !tbaa !10
    #dbg_declare(ptr %bounds, !162, !DIExpression(), !181)
  %self68 = load i64, ptr %self, align 8, !dbg !180, !tbaa !10
  %call69 = call i64 @Parser.check(i64 %self68, i64 61), !dbg !180
  %cond70 = trunc i64 %call69 to i1, !dbg !180
  br i1 %cond70, label %then71, label %else72, !dbg !180

then60:                                           ; preds = %else47
  %self63 = load i64, ptr %self, align 8, !dbg !179, !tbaa !10
  %call64 = call i64 @Parser.advance(i64 %self63), !dbg !179
  br label %merge62, !dbg !179

else61:                                           ; preds = %else47
  br label %merge62, !dbg !179

merge62:                                          ; preds = %else61, %then60
  %ifval65 = phi i64 [ %call64, %then60 ], [ 0, %else61 ], !dbg !179
  br label %merge48, !dbg !179

then71:                                           ; preds = %merge48
  %self74 = load i64, ptr %self, align 8, !dbg !180, !tbaa !10
  %call75 = call i64 @Parser.advance(i64 %self74), !dbg !180
  %self76 = load i64, ptr %self, align 8, !dbg !180, !tbaa !10
  %call77 = call i64 @Parser.is_type_start_token(i64 %self76), !dbg !180
  %cond78 = trunc i64 %call77 to i1, !dbg !180
  br i1 %cond78, label %then79, label %else80, !dbg !180

else72:                                           ; preds = %merge48
  br label %merge73, !dbg !170

merge73:                                          ; preds = %else72, %merge81
  %ifval123 = phi i64 [ %ifval122, %merge81 ], [ 0, %else72 ], !dbg !170
  %params124 = load i64, ptr %params, align 8, !dbg !170, !tbaa !10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !170
  %name125 = load i64, ptr %name, align 8, !dbg !170, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !170
  store i64 %name125, ptr %field, align 8, !dbg !170
  %field126 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !170
  store i64 %call42, ptr %field126, align 8, !dbg !170
  %bounds127 = load i64, ptr %bounds, align 8, !dbg !170, !tbaa !10
  %field128 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !170
  store i64 %bounds127, ptr %field128, align 8, !dbg !170
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !170
  %call129 = call i64 @List.push(i64 %params124, i64 %struct.i64), !dbg !170
  br label %while.cond, !dbg !170

then79:                                           ; preds = %then71
  %bounds82 = load i64, ptr %bounds, align 8, !dbg !180, !tbaa !10
  %self83 = load i64, ptr %self, align 8, !dbg !180, !tbaa !10
  %call84 = call i64 @Parser.parse_type(i64 %self83), !dbg !180
  %call85 = call i64 @List.push(i64 %bounds82, i64 %call84), !dbg !180
  %bound_steps = alloca i64, align 8, !dbg !182
  store i64 0, ptr %bound_steps, align 8, !dbg !182, !tbaa !10
    #dbg_declare(ptr %bound_steps, !163, !DIExpression(), !183)
  br label %while.cond86, !dbg !184

else80:                                           ; preds = %then71
  %self118 = load i64, ptr %self, align 8, !dbg !170, !tbaa !10
  %self119 = load i64, ptr %self, align 8, !dbg !170, !tbaa !10
  %call120 = call i64 @Parser.cur_pos(i64 %self119), !dbg !170
  %call121 = call i64 @Parser.error(i64 %self118, i64 %call120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !170
  br label %merge81, !dbg !170

merge81:                                          ; preds = %else80, %while.end88
  %ifval122 = phi i64 [ 0, %while.end88 ], [ %call121, %else80 ], !dbg !170
  br label %merge73, !dbg !170

while.cond86:                                     ; preds = %merge105, %then79
  %self89 = load i64, ptr %self, align 8, !dbg !184, !tbaa !10
  %call90 = call i64 @Parser.check(i64 %self89, i64 73), !dbg !184
  %and.l91 = trunc i64 %call90 to i1, !dbg !184
  br i1 %and.l91, label %and.rhs92, label %and.merge93, !dbg !184

while.body87:                                     ; preds = %and.merge93
  %self98 = load i64, ptr %self, align 8, !dbg !184, !tbaa !10
  %call99 = call i64 @Parser.advance(i64 %self98), !dbg !184
  %self100 = load i64, ptr %self, align 8, !dbg !184, !tbaa !10
  %call101 = call i64 @Parser.is_type_start_token(i64 %self100), !dbg !184
  %cond102 = trunc i64 %call101 to i1, !dbg !184
  br i1 %cond102, label %then103, label %else104, !dbg !184

while.end88:                                      ; preds = %else104, %and.merge93
  br label %merge81, !dbg !170

and.rhs92:                                        ; preds = %while.cond86
  %bound_steps94 = load i64, ptr %bound_steps, align 8, !dbg !184, !tbaa !10
  %lt = icmp slt i64 %bound_steps94, 64, !dbg !184
  %lt.i64 = zext i1 %lt to i64, !dbg !184
  %and.r95 = trunc i64 %lt.i64 to i1, !dbg !184
  br label %and.merge93, !dbg !184

and.merge93:                                      ; preds = %and.rhs92, %while.cond86
  %and96 = phi i64 [ 0, %while.cond86 ], [ %lt.i64, %and.rhs92 ], !dbg !184
  %cond97 = trunc i64 %and96 to i1, !dbg !184
  br i1 %cond97, label %while.body87, label %while.end88, !dbg !184

then103:                                          ; preds = %while.body87
  %bounds106 = load i64, ptr %bounds, align 8, !dbg !184, !tbaa !10
  %self107 = load i64, ptr %self, align 8, !dbg !184, !tbaa !10
  %call108 = call i64 @Parser.parse_type(i64 %self107), !dbg !184
  %call109 = call i64 @List.push(i64 %bounds106, i64 %call108), !dbg !184
  br label %merge105, !dbg !184

else104:                                          ; preds = %while.body87
  %self110 = load i64, ptr %self, align 8, !dbg !184, !tbaa !10
  %self111 = load i64, ptr %self, align 8, !dbg !184, !tbaa !10
  %call112 = call i64 @Parser.cur_pos(i64 %self111), !dbg !184
  %call113 = call i64 @Parser.error(i64 %self110, i64 %call112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !184
  br label %while.end88, !dbg !185

merge105:                                         ; preds = %post.break114, %then103
  %ifval115 = phi i64 [ %call109, %then103 ], [ 0, %post.break114 ], !dbg !185
  %cur116 = load i64, ptr %bound_steps, align 8, !dbg !170
  %addaug117 = add i64 %cur116, 1, !dbg !170
  store i64 %addaug117, ptr %bound_steps, align 8, !dbg !170, !tbaa !10
  br label %while.cond86, !dbg !170

post.break114:                                    ; No predecessors!
  br label %merge105, !dbg !185
}

define i64 @Parser.is_type_start_token(i64 %0) !dbg !186 {
entry:
  %self = alloca i64, align 8, !dbg !187
  store i64 %0, ptr %self, align 8, !dbg !187
  %self1 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call = call i64 @Parser.check(i64 %self1, i64 3), !dbg !197
  %or.l = trunc i64 %call to i1, !dbg !197
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !197

or.rhs:                                           ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call3 = call i64 @Parser.check(i64 %self2, i64 78), !dbg !197
  br label %or.merge, !dbg !197

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !197
  %or.l4 = trunc i64 %or to i1, !dbg !197
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !197

or.rhs5:                                          ; preds = %or.merge
  %self7 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call8 = call i64 @Parser.check(i64 %self7, i64 57), !dbg !197
  br label %or.merge6, !dbg !197

or.merge6:                                        ; preds = %or.rhs5, %or.merge
  %or9 = phi i64 [ 1, %or.merge ], [ %call8, %or.rhs5 ], !dbg !197
  %or.l10 = trunc i64 %or9 to i1, !dbg !197
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !197

or.rhs11:                                         ; preds = %or.merge6
  %self13 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call14 = call i64 @Parser.check(i64 %self13, i64 10), !dbg !197
  br label %or.merge12, !dbg !197

or.merge12:                                       ; preds = %or.rhs11, %or.merge6
  %or15 = phi i64 [ 1, %or.merge6 ], [ %call14, %or.rhs11 ], !dbg !197
  %or.l16 = trunc i64 %or15 to i1, !dbg !197
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !197

or.rhs17:                                         ; preds = %or.merge12
  %self19 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call20 = call i64 @Parser.check(i64 %self19, i64 75), !dbg !197
  br label %or.merge18, !dbg !197

or.merge18:                                       ; preds = %or.rhs17, %or.merge12
  %or21 = phi i64 [ 1, %or.merge12 ], [ %call20, %or.rhs17 ], !dbg !197
  ret i64 %or21, !dbg !197
}

declare i64 @Parser.parse_type(i64)

define i64 @Parser.parse_where_clauses(i64 %0) !dbg !198 {
entry:
  %self = alloca i64, align 8, !dbg !171
  store i64 %0, ptr %self, align 8, !dbg !171
  %clauses = alloca i64, align 8, !dbg !206
  %call = call i64 @List.new(), !dbg !206
  store i64 %call, ptr %clauses, align 8, !dbg !206, !tbaa !10
    #dbg_declare(ptr %clauses, !200, !DIExpression(), !207)
  %self1 = load i64, ptr %self, align 8, !dbg !206, !tbaa !10
  %call2 = call i64 @Parser.check(i64 %self1, i64 46), !dbg !206
  %not.cmp = icmp eq i64 %call2, 0, !dbg !206
  %not = zext i1 %not.cmp to i64, !dbg !206
  %cond = trunc i64 %not to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  %clauses3 = load i64, ptr %clauses, align 8, !dbg !208, !tbaa !10
  ret i64 %clauses3, !dbg !208

else:                                             ; preds = %entry
  br label %merge, !dbg !208

merge:                                            ; preds = %else
  %self4 = load i64, ptr %self, align 8, !dbg !208, !tbaa !10
  %call5 = call i64 @Parser.advance(i64 %self4), !dbg !208
  %steps = alloca i64, align 8, !dbg !209
  store i64 0, ptr %steps, align 8, !dbg !209, !tbaa !10
    #dbg_declare(ptr %steps, !201, !DIExpression(), !210)
  br label %while.cond, !dbg !211

while.cond:                                       ; preds = %merge104, %merge
  %self6 = load i64, ptr %self, align 8, !dbg !211, !tbaa !10
  %call7 = call i64 @Parser.at_end(i64 %self6), !dbg !211
  %not.cmp8 = icmp eq i64 %call7, 0, !dbg !211
  %not9 = zext i1 %not.cmp8 to i64, !dbg !211
  %cond10 = trunc i64 %not9 to i1, !dbg !211
  br i1 %cond10, label %while.body, label %while.end, !dbg !211

while.body:                                       ; preds = %while.cond
  %steps11 = load i64, ptr %steps, align 8, !dbg !211, !tbaa !10
  %ge = icmp sge i64 %steps11, 256, !dbg !211
  %ge.i64 = zext i1 %ge to i64, !dbg !211
  %cond12 = trunc i64 %ge.i64 to i1, !dbg !211
  br i1 %cond12, label %then13, label %else14, !dbg !211

while.end:                                        ; preds = %then102, %then13, %while.cond
  %clauses109 = load i64, ptr %clauses, align 8, !dbg !212, !tbaa !10
  ret i64 %clauses109, !dbg !212

then13:                                           ; preds = %while.body
  %self16 = load i64, ptr %self, align 8, !dbg !211, !tbaa !10
  %self17 = load i64, ptr %self, align 8, !dbg !211, !tbaa !10
  %call18 = call i64 @Parser.cur_pos(i64 %self17), !dbg !211
  %call19 = call i64 @Parser.error(i64 %self16, i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !211
  br label %while.end, !dbg !213

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !213

merge15:                                          ; preds = %else14, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else14 ], !dbg !213
  %cur = load i64, ptr %steps, align 8, !dbg !214
  %addaug = add i64 %cur, 1, !dbg !214
  store i64 %addaug, ptr %steps, align 8, !dbg !214, !tbaa !10
  %self20 = load i64, ptr %self, align 8, !dbg !215, !tbaa !10
  %call21 = call i64 @Parser.cur_pos(i64 %self20), !dbg !215
  %clause_pos = alloca i64, align 8, !dbg !215
  store i64 %call21, ptr %clause_pos, align 8, !dbg !215
    #dbg_declare(ptr %clause_pos, !202, !DIExpression(), !216)
  %type_name = alloca i64, align 8, !dbg !217
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %type_name, align 8, !dbg !217, !tbaa !10
    #dbg_declare(ptr %type_name, !203, !DIExpression(), !218)
  %self22 = load i64, ptr %self, align 8, !dbg !217, !tbaa !10
  %call23 = call i64 @Parser.check(i64 %self22, i64 3), !dbg !217
  %cond24 = trunc i64 %call23 to i1, !dbg !217
  br i1 %cond24, label %then25, label %else26, !dbg !217

post.break:                                       ; No predecessors!
  br label %merge15, !dbg !213

then25:                                           ; preds = %merge15
  %self28 = load i64, ptr %self, align 8, !dbg !219, !tbaa !10
  %call29 = call i64 @Parser.advance_lexeme(i64 %self28), !dbg !219
  store i64 %call29, ptr %type_name, align 8, !dbg !219, !tbaa !10
  br label %merge27, !dbg !219

else26:                                           ; preds = %merge15
  %self30 = load i64, ptr %self, align 8, !dbg !219, !tbaa !10
  %self31 = load i64, ptr %self, align 8, !dbg !219, !tbaa !10
  %call32 = call i64 @Parser.cur_pos(i64 %self31), !dbg !219
  %call33 = call i64 @Parser.error(i64 %self30, i64 %call32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !219
  %self34 = load i64, ptr %self, align 8, !dbg !219, !tbaa !10
  %call35 = call i64 @Parser.at_end(i64 %self34), !dbg !219
  %not.cmp36 = icmp eq i64 %call35, 0, !dbg !219
  %not37 = zext i1 %not.cmp36 to i64, !dbg !219
  %cond38 = trunc i64 %not37 to i1, !dbg !219
  br i1 %cond38, label %then39, label %else40, !dbg !219

merge27:                                          ; preds = %merge41, %then25
  %ifval45 = phi i64 [ %call29, %then25 ], [ %ifval44, %merge41 ], !dbg !219
  %self46 = load i64, ptr %self, align 8, !dbg !219, !tbaa !10
  %call47 = call i64 @Parser.expect(i64 %self46, i64 61), !dbg !219
  %bounds = alloca i64, align 8, !dbg !220
  %call48 = call i64 @List.new(), !dbg !220
  store i64 %call48, ptr %bounds, align 8, !dbg !220, !tbaa !10
    #dbg_declare(ptr %bounds, !204, !DIExpression(), !221)
  %self49 = load i64, ptr %self, align 8, !dbg !220, !tbaa !10
  %call50 = call i64 @Parser.is_type_start_token(i64 %self49), !dbg !220
  %cond51 = trunc i64 %call50 to i1, !dbg !220
  br i1 %cond51, label %then52, label %else53, !dbg !220

then39:                                           ; preds = %else26
  %self42 = load i64, ptr %self, align 8, !dbg !219, !tbaa !10
  %call43 = call i64 @Parser.advance(i64 %self42), !dbg !219
  br label %merge41, !dbg !219

else40:                                           ; preds = %else26
  br label %merge41, !dbg !219

merge41:                                          ; preds = %else40, %then39
  %ifval44 = phi i64 [ %call43, %then39 ], [ 0, %else40 ], !dbg !219
  br label %merge27, !dbg !219

then52:                                           ; preds = %merge27
  %bounds55 = load i64, ptr %bounds, align 8, !dbg !220, !tbaa !10
  %self56 = load i64, ptr %self, align 8, !dbg !220, !tbaa !10
  %call57 = call i64 @Parser.parse_type(i64 %self56), !dbg !220
  %call58 = call i64 @List.push(i64 %bounds55, i64 %call57), !dbg !220
  %bound_steps = alloca i64, align 8, !dbg !222
  store i64 0, ptr %bound_steps, align 8, !dbg !222, !tbaa !10
    #dbg_declare(ptr %bound_steps, !205, !DIExpression(), !223)
  br label %while.cond59, !dbg !224

else53:                                           ; preds = %merge27
  %self86 = load i64, ptr %self, align 8, !dbg !225, !tbaa !10
  %self87 = load i64, ptr %self, align 8, !dbg !225, !tbaa !10
  %call88 = call i64 @Parser.cur_pos(i64 %self87), !dbg !225
  %call89 = call i64 @Parser.error(i64 %self86, i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !225
  br label %merge54, !dbg !225

merge54:                                          ; preds = %else53, %while.end61
  %ifval90 = phi i64 [ 0, %while.end61 ], [ %call89, %else53 ], !dbg !225
  %clauses91 = load i64, ptr %clauses, align 8, !dbg !225, !tbaa !10
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !225
  %type_name92 = load i64, ptr %type_name, align 8, !dbg !225, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !225
  store i64 %type_name92, ptr %field, align 8, !dbg !225
  %field93 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !225
  store i64 %call21, ptr %field93, align 8, !dbg !225
  %bounds94 = load i64, ptr %bounds, align 8, !dbg !225, !tbaa !10
  %field95 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !225
  store i64 %bounds94, ptr %field95, align 8, !dbg !225
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !225
  %call96 = call i64 @List.push(i64 %clauses91, i64 %struct.i64), !dbg !225
  %self97 = load i64, ptr %self, align 8, !dbg !225, !tbaa !10
  %call98 = call i64 @Parser.check(i64 %self97, i64 59), !dbg !225
  %not.cmp99 = icmp eq i64 %call98, 0, !dbg !225
  %not100 = zext i1 %not.cmp99 to i64, !dbg !225
  %cond101 = trunc i64 %not100 to i1, !dbg !225
  br i1 %cond101, label %then102, label %else103, !dbg !225

while.cond59:                                     ; preds = %merge73, %then52
  %self62 = load i64, ptr %self, align 8, !dbg !224, !tbaa !10
  %call63 = call i64 @Parser.check(i64 %self62, i64 73), !dbg !224
  %and.l = trunc i64 %call63 to i1, !dbg !224
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !224

while.body60:                                     ; preds = %and.merge
  %self66 = load i64, ptr %self, align 8, !dbg !224, !tbaa !10
  %call67 = call i64 @Parser.advance(i64 %self66), !dbg !224
  %self68 = load i64, ptr %self, align 8, !dbg !224, !tbaa !10
  %call69 = call i64 @Parser.is_type_start_token(i64 %self68), !dbg !224
  %cond70 = trunc i64 %call69 to i1, !dbg !224
  br i1 %cond70, label %then71, label %else72, !dbg !224

while.end61:                                      ; preds = %else72, %and.merge
  br label %merge54, !dbg !225

and.rhs:                                          ; preds = %while.cond59
  %bound_steps64 = load i64, ptr %bound_steps, align 8, !dbg !224, !tbaa !10
  %lt = icmp slt i64 %bound_steps64, 64, !dbg !224
  %lt.i64 = zext i1 %lt to i64, !dbg !224
  %and.r = trunc i64 %lt.i64 to i1, !dbg !224
  br label %and.merge, !dbg !224

and.merge:                                        ; preds = %and.rhs, %while.cond59
  %and = phi i64 [ 0, %while.cond59 ], [ %lt.i64, %and.rhs ], !dbg !224
  %cond65 = trunc i64 %and to i1, !dbg !224
  br i1 %cond65, label %while.body60, label %while.end61, !dbg !224

then71:                                           ; preds = %while.body60
  %bounds74 = load i64, ptr %bounds, align 8, !dbg !224, !tbaa !10
  %self75 = load i64, ptr %self, align 8, !dbg !224, !tbaa !10
  %call76 = call i64 @Parser.parse_type(i64 %self75), !dbg !224
  %call77 = call i64 @List.push(i64 %bounds74, i64 %call76), !dbg !224
  br label %merge73, !dbg !224

else72:                                           ; preds = %while.body60
  %self78 = load i64, ptr %self, align 8, !dbg !224, !tbaa !10
  %self79 = load i64, ptr %self, align 8, !dbg !224, !tbaa !10
  %call80 = call i64 @Parser.cur_pos(i64 %self79), !dbg !224
  %call81 = call i64 @Parser.error(i64 %self78, i64 %call80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !224
  br label %while.end61, !dbg !226

merge73:                                          ; preds = %post.break82, %then71
  %ifval83 = phi i64 [ %call77, %then71 ], [ 0, %post.break82 ], !dbg !226
  %cur84 = load i64, ptr %bound_steps, align 8, !dbg !225
  %addaug85 = add i64 %cur84, 1, !dbg !225
  store i64 %addaug85, ptr %bound_steps, align 8, !dbg !225, !tbaa !10
  br label %while.cond59, !dbg !225

post.break82:                                     ; No predecessors!
  br label %merge73, !dbg !226

then102:                                          ; preds = %merge54
  br label %while.end, !dbg !227

else103:                                          ; preds = %merge54
  br label %merge104, !dbg !227

merge104:                                         ; preds = %else103, %post.break105
  %ifval106 = phi i64 [ 0, %post.break105 ], [ 0, %else103 ], !dbg !227
  %self107 = load i64, ptr %self, align 8, !dbg !227, !tbaa !10
  %call108 = call i64 @Parser.advance(i64 %self107), !dbg !227
  br label %while.cond, !dbg !227

post.break105:                                    ; No predecessors!
  br label %merge104, !dbg !227
}

define i64 @Parser.parse_params(i64 %0) !dbg !188 {
entry:
  %self = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %self, align 8, !dbg !212
  %params = alloca i64, align 8, !dbg !228
  %call = call i64 @List.new(), !dbg !228
  store i64 %call, ptr %params, align 8, !dbg !228, !tbaa !10
    #dbg_declare(ptr %params, !190, !DIExpression(), !229)
  %self1 = load i64, ptr %self, align 8, !dbg !228, !tbaa !10
  %call2 = call i64 @Parser.check(i64 %self1, i64 54), !dbg !228
  %cond = trunc i64 %call2 to i1, !dbg !228
  br i1 %cond, label %then, label %else, !dbg !228

then:                                             ; preds = %entry
  %params3 = load i64, ptr %params, align 8, !dbg !230, !tbaa !10
  ret i64 %params3, !dbg !230

else:                                             ; preds = %entry
  br label %merge, !dbg !230

merge:                                            ; preds = %else
  %param_steps = alloca i64, align 8, !dbg !231
  store i64 0, ptr %param_steps, align 8, !dbg !231, !tbaa !10
    #dbg_declare(ptr %param_steps, !191, !DIExpression(), !232)
  br label %while.cond, !dbg !233

while.cond:                                       ; preds = %merge173, %merge128, %merge61, %merge
  %self4 = load i64, ptr %self, align 8, !dbg !233, !tbaa !10
  %call5 = call i64 @Parser.at_end(i64 %self4), !dbg !233
  %not.cmp = icmp eq i64 %call5, 0, !dbg !233
  %not = zext i1 %not.cmp to i64, !dbg !233
  %cond6 = trunc i64 %not to i1, !dbg !233
  br i1 %cond6, label %while.body, label %while.end, !dbg !233

while.body:                                       ; preds = %while.cond
  %self7 = load i64, ptr %self, align 8, !dbg !233, !tbaa !10
  %call8 = call i64 @Parser.skip_newlines(i64 %self7), !dbg !233
  %self9 = load i64, ptr %self, align 8, !dbg !233, !tbaa !10
  %call10 = call i64 @Parser.check(i64 %self9, i64 54), !dbg !233
  %cond11 = trunc i64 %call10 to i1, !dbg !233
  br i1 %cond11, label %then12, label %else13, !dbg !233

while.end:                                        ; preds = %then126, %then39, %then17, %then12, %while.cond
  %params191 = load i64, ptr %params, align 8, !dbg !187, !tbaa !10
  ret i64 %params191, !dbg !187

then12:                                           ; preds = %while.body
  br label %while.end, !dbg !234

else13:                                           ; preds = %while.body
  br label %merge14, !dbg !234

merge14:                                          ; preds = %else13, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else13 ], !dbg !234
  %param_steps15 = load i64, ptr %param_steps, align 8, !dbg !234, !tbaa !10
  %ge = icmp sge i64 %param_steps15, 512, !dbg !234
  %ge.i64 = zext i1 %ge to i64, !dbg !234
  %cond16 = trunc i64 %ge.i64 to i1, !dbg !234
  br i1 %cond16, label %then17, label %else18, !dbg !234

post.break:                                       ; No predecessors!
  br label %merge14, !dbg !234

then17:                                           ; preds = %merge14
  %self20 = load i64, ptr %self, align 8, !dbg !234, !tbaa !10
  %self21 = load i64, ptr %self, align 8, !dbg !234, !tbaa !10
  %call22 = call i64 @Parser.cur_pos(i64 %self21), !dbg !234
  %call23 = call i64 @Parser.error(i64 %self20, i64 %call22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !234
  br label %while.end, !dbg !235

else18:                                           ; preds = %merge14
  br label %merge19, !dbg !235

merge19:                                          ; preds = %else18, %post.break24
  %ifval25 = phi i64 [ 0, %post.break24 ], [ 0, %else18 ], !dbg !235
  %cur = load i64, ptr %param_steps, align 8, !dbg !236
  %addaug = add i64 %cur, 1, !dbg !236
  store i64 %addaug, ptr %param_steps, align 8, !dbg !236, !tbaa !10
  %params26 = load i64, ptr %params, align 8, !dbg !236, !tbaa !10
  %call27 = call i64 @List.len(i64 %params26), !dbg !236
  %gt = icmp sgt i64 %call27, 0, !dbg !236
  %gt.i64 = zext i1 %gt to i64, !dbg !236
  %cond28 = trunc i64 %gt.i64 to i1, !dbg !236
  br i1 %cond28, label %then29, label %else30, !dbg !236

post.break24:                                     ; No predecessors!
  br label %merge19, !dbg !235

then29:                                           ; preds = %merge19
  %self32 = load i64, ptr %self, align 8, !dbg !236, !tbaa !10
  %call33 = call i64 @Parser.expect(i64 %self32, i64 59), !dbg !236
  %self34 = load i64, ptr %self, align 8, !dbg !236, !tbaa !10
  %call35 = call i64 @Parser.skip_newlines(i64 %self34), !dbg !236
  %self36 = load i64, ptr %self, align 8, !dbg !236, !tbaa !10
  %call37 = call i64 @Parser.check(i64 %self36, i64 54), !dbg !236
  %cond38 = trunc i64 %call37 to i1, !dbg !236
  br i1 %cond38, label %then39, label %else40, !dbg !236

else30:                                           ; preds = %merge19
  br label %merge31, !dbg !237

merge31:                                          ; preds = %else30, %merge41
  %ifval44 = phi i64 [ %ifval43, %merge41 ], [ 0, %else30 ], !dbg !237
  %self45 = load i64, ptr %self, align 8, !dbg !238, !tbaa !10
  %call46 = call i64 @Parser.cur_pos(i64 %self45), !dbg !238
  %param_pos = alloca i64, align 8, !dbg !238
  store i64 %call46, ptr %param_pos, align 8, !dbg !238
    #dbg_declare(ptr %param_pos, !192, !DIExpression(), !239)
  %self47 = load i64, ptr %self, align 8, !dbg !238, !tbaa !10
  %call48 = call i64 @Parser.check(i64 %self47, i64 41), !dbg !238
  %cond49 = trunc i64 %call48 to i1, !dbg !238
  br i1 %cond49, label %then50, label %else51, !dbg !238

then39:                                           ; preds = %then29
  br label %while.end, !dbg !237

else40:                                           ; preds = %then29
  br label %merge41, !dbg !237

merge41:                                          ; preds = %else40, %post.break42
  %ifval43 = phi i64 [ 0, %post.break42 ], [ 0, %else40 ], !dbg !237
  br label %merge31, !dbg !237

post.break42:                                     ; No predecessors!
  br label %merge41, !dbg !237

then50:                                           ; preds = %merge31
  %self53 = load i64, ptr %self, align 8, !dbg !238, !tbaa !10
  %call54 = call i64 @Parser.advance(i64 %self53), !dbg !238
  %self_type = alloca i64, align 8, !dbg !240
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !240
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !240
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !240
  %field55 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !240
  store i64 %call46, ptr %field55, align 8, !dbg !240
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !240
  %shl = shl i64 %struct.i64, 8, !dbg !240
  %enum = or i64 %shl, 0, !dbg !240
  store i64 %enum, ptr %self_type, align 8, !dbg !240, !tbaa !10
    #dbg_declare(ptr %self_type, !193, !DIExpression(), !241)
  %self56 = load i64, ptr %self, align 8, !dbg !240, !tbaa !10
  %call57 = call i64 @Parser.check(i64 %self56, i64 61), !dbg !240
  %cond58 = trunc i64 %call57 to i1, !dbg !240
  br i1 %cond58, label %then59, label %else60, !dbg !240

else51:                                           ; preds = %merge31
  br label %merge52, !dbg !242

merge52:                                          ; preds = %else51, %post.cont
  %ifval87 = phi i64 [ 0, %post.cont ], [ 0, %else51 ], !dbg !242
  %self88 = load i64, ptr %self, align 8, !dbg !242, !tbaa !10
  %call89 = call i64 @Parser.check(i64 %self88, i64 3), !dbg !242
  %not.cmp90 = icmp eq i64 %call89, 0, !dbg !242
  %not91 = zext i1 %not.cmp90 to i64, !dbg !242
  %cond92 = trunc i64 %not91 to i1, !dbg !242
  br i1 %cond92, label %then93, label %else94, !dbg !242

then59:                                           ; preds = %then50
  %self62 = load i64, ptr %self, align 8, !dbg !240, !tbaa !10
  %call63 = call i64 @Parser.advance(i64 %self62), !dbg !240
  %self64 = load i64, ptr %self, align 8, !dbg !240, !tbaa !10
  %call65 = call i64 @Parser.is_type_start_token(i64 %self64), !dbg !240
  %cond66 = trunc i64 %call65 to i1, !dbg !240
  br i1 %cond66, label %then67, label %else68, !dbg !240

else60:                                           ; preds = %then50
  br label %merge61, !dbg !243

merge61:                                          ; preds = %else60, %merge69
  %ifval77 = phi i64 [ %ifval76, %merge69 ], [ 0, %else60 ], !dbg !243
  %params78 = load i64, ptr %params, align 8, !dbg !243, !tbaa !10
  %struct79 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !243
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 0, !dbg !243
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), ptr %field80, align 8, !dbg !243
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 1, !dbg !243
  store i64 %call46, ptr %field81, align 8, !dbg !243
  %self_type82 = load i64, ptr %self_type, align 8, !dbg !243, !tbaa !10
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 2, !dbg !243
  store i64 %self_type82, ptr %field83, align 8, !dbg !243
  %etag = call i64 @Option.None(), !dbg !243
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct79, i32 0, i32 3, !dbg !243
  store i64 %etag, ptr %field84, align 8, !dbg !243
  %struct.i6485 = ptrtoint ptr %struct79 to i64, !dbg !243
  %call86 = call i64 @List.push(i64 %params78, i64 %struct.i6485), !dbg !243
  br label %while.cond, !dbg !242

then67:                                           ; preds = %then59
  %self70 = load i64, ptr %self, align 8, !dbg !243, !tbaa !10
  %call71 = call i64 @Parser.parse_type(i64 %self70), !dbg !243
  store i64 %call71, ptr %self_type, align 8, !dbg !243, !tbaa !10
  br label %merge69, !dbg !243

else68:                                           ; preds = %then59
  %self72 = load i64, ptr %self, align 8, !dbg !243, !tbaa !10
  %self73 = load i64, ptr %self, align 8, !dbg !243, !tbaa !10
  %call74 = call i64 @Parser.cur_pos(i64 %self73), !dbg !243
  %call75 = call i64 @Parser.error(i64 %self72, i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !243
  br label %merge69, !dbg !243

merge69:                                          ; preds = %else68, %then67
  %ifval76 = phi i64 [ %call71, %then67 ], [ %call75, %else68 ], !dbg !243
  br label %merge61, !dbg !243

post.cont:                                        ; No predecessors!
  br label %merge52, !dbg !242

then93:                                           ; preds = %merge52
  %self96 = load i64, ptr %self, align 8, !dbg !242, !tbaa !10
  %self97 = load i64, ptr %self, align 8, !dbg !242, !tbaa !10
  %call98 = call i64 @Parser.cur_pos(i64 %self97), !dbg !242
  %call99 = call i64 @Parser.error(i64 %self96, i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !242
  br label %while.cond100, !dbg !244

else94:                                           ; preds = %merge52
  br label %merge95, !dbg !245

merge95:                                          ; preds = %else94, %post.cont131
  %ifval132 = phi i64 [ 0, %post.cont131 ], [ 0, %else94 ], !dbg !245
  %self133 = load i64, ptr %self, align 8, !dbg !246, !tbaa !10
  %call134 = call i64 @Parser.advance_lexeme(i64 %self133), !dbg !246
  %name = alloca i64, align 8, !dbg !246
  store i64 %call134, ptr %name, align 8, !dbg !246
    #dbg_declare(ptr %name, !194, !DIExpression(), !247)
  %typ = alloca i64, align 8, !dbg !248
  %struct135 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !248
  %field136 = getelementptr inbounds nuw { i64, i64 }, ptr %struct135, i32 0, i32 0, !dbg !248
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), ptr %field136, align 8, !dbg !248
  %field137 = getelementptr inbounds nuw { i64, i64 }, ptr %struct135, i32 0, i32 1, !dbg !248
  store i64 %call46, ptr %field137, align 8, !dbg !248
  %struct.i64138 = ptrtoint ptr %struct135 to i64, !dbg !248
  %shl139 = shl i64 %struct.i64138, 8, !dbg !248
  %enum140 = or i64 %shl139, 0, !dbg !248
  store i64 %enum140, ptr %typ, align 8, !dbg !248, !tbaa !10
    #dbg_declare(ptr %typ, !195, !DIExpression(), !249)
  %self141 = load i64, ptr %self, align 8, !dbg !248, !tbaa !10
  %call142 = call i64 @Parser.check(i64 %self141, i64 61), !dbg !248
  %cond143 = trunc i64 %call142 to i1, !dbg !248
  br i1 %cond143, label %then144, label %else145, !dbg !248

while.cond100:                                    ; preds = %while.body101, %then93
  %self103 = load i64, ptr %self, align 8, !dbg !244, !tbaa !10
  %call104 = call i64 @Parser.check(i64 %self103, i64 59), !dbg !244
  %not.cmp105 = icmp eq i64 %call104, 0, !dbg !244
  %not106 = zext i1 %not.cmp105 to i64, !dbg !244
  %and.l = trunc i64 %not106 to i1, !dbg !244
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !244

while.body101:                                    ; preds = %and.merge113
  %self121 = load i64, ptr %self, align 8, !dbg !244, !tbaa !10
  %call122 = call i64 @Parser.advance(i64 %self121), !dbg !244
  br label %while.cond100, !dbg !244

while.end102:                                     ; preds = %and.merge113
  %self123 = load i64, ptr %self, align 8, !dbg !244, !tbaa !10
  %call124 = call i64 @Parser.check(i64 %self123, i64 54), !dbg !244
  %cond125 = trunc i64 %call124 to i1, !dbg !244
  br i1 %cond125, label %then126, label %else127, !dbg !244

and.rhs:                                          ; preds = %while.cond100
  %self107 = load i64, ptr %self, align 8, !dbg !244, !tbaa !10
  %call108 = call i64 @Parser.check(i64 %self107, i64 54), !dbg !244
  %not.cmp109 = icmp eq i64 %call108, 0, !dbg !244
  %not110 = zext i1 %not.cmp109 to i64, !dbg !244
  %and.r = trunc i64 %not110 to i1, !dbg !244
  br label %and.merge, !dbg !244

and.merge:                                        ; preds = %and.rhs, %while.cond100
  %and = phi i64 [ 0, %while.cond100 ], [ %not110, %and.rhs ], !dbg !244
  %and.l111 = trunc i64 %and to i1, !dbg !244
  br i1 %and.l111, label %and.rhs112, label %and.merge113, !dbg !244

and.rhs112:                                       ; preds = %and.merge
  %self114 = load i64, ptr %self, align 8, !dbg !244, !tbaa !10
  %call115 = call i64 @Parser.at_end(i64 %self114), !dbg !244
  %not.cmp116 = icmp eq i64 %call115, 0, !dbg !244
  %not117 = zext i1 %not.cmp116 to i64, !dbg !244
  %and.r118 = trunc i64 %not117 to i1, !dbg !244
  br label %and.merge113, !dbg !244

and.merge113:                                     ; preds = %and.rhs112, %and.merge
  %and119 = phi i64 [ 0, %and.merge ], [ %not117, %and.rhs112 ], !dbg !244
  %cond120 = trunc i64 %and119 to i1, !dbg !244
  br i1 %cond120, label %while.body101, label %while.end102, !dbg !244

then126:                                          ; preds = %while.end102
  br label %while.end, !dbg !250

else127:                                          ; preds = %while.end102
  br label %merge128, !dbg !250

merge128:                                         ; preds = %else127, %post.break129
  %ifval130 = phi i64 [ 0, %post.break129 ], [ 0, %else127 ], !dbg !250
  br label %while.cond, !dbg !245

post.break129:                                    ; No predecessors!
  br label %merge128, !dbg !250

post.cont131:                                     ; No predecessors!
  br label %merge95, !dbg !245

then144:                                          ; preds = %merge95
  %self147 = load i64, ptr %self, align 8, !dbg !248, !tbaa !10
  %call148 = call i64 @Parser.advance(i64 %self147), !dbg !248
  %self149 = load i64, ptr %self, align 8, !dbg !248, !tbaa !10
  %call150 = call i64 @Parser.is_type_start_token(i64 %self149), !dbg !248
  %cond151 = trunc i64 %call150 to i1, !dbg !248
  br i1 %cond151, label %then152, label %else153, !dbg !248

else145:                                          ; preds = %merge95
  %self162 = load i64, ptr %self, align 8, !dbg !251, !tbaa !10
  %self163 = load i64, ptr %self, align 8, !dbg !251, !tbaa !10
  %call164 = call i64 @Parser.cur_pos(i64 %self163), !dbg !251
  %call165 = call i64 @Parser.error(i64 %self162, i64 %call164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !251
  br label %merge146, !dbg !251

merge146:                                         ; preds = %else145, %merge154
  %ifval166 = phi i64 [ %ifval161, %merge154 ], [ %call165, %else145 ], !dbg !251
  %default_val = alloca i64, align 8, !dbg !252
  %etag167 = call i64 @Option.None(), !dbg !252
  store i64 %etag167, ptr %default_val, align 8, !dbg !252, !tbaa !10
    #dbg_declare(ptr %default_val, !196, !DIExpression(), !253)
  %self168 = load i64, ptr %self, align 8, !dbg !252, !tbaa !10
  %call169 = call i64 @Parser.check(i64 %self168, i64 66), !dbg !252
  %cond170 = trunc i64 %call169 to i1, !dbg !252
  br i1 %cond170, label %then171, label %else172, !dbg !252

then152:                                          ; preds = %then144
  %self155 = load i64, ptr %self, align 8, !dbg !251, !tbaa !10
  %call156 = call i64 @Parser.parse_type(i64 %self155), !dbg !251
  store i64 %call156, ptr %typ, align 8, !dbg !251, !tbaa !10
  br label %merge154, !dbg !251

else153:                                          ; preds = %then144
  %self157 = load i64, ptr %self, align 8, !dbg !251, !tbaa !10
  %self158 = load i64, ptr %self, align 8, !dbg !251, !tbaa !10
  %call159 = call i64 @Parser.cur_pos(i64 %self158), !dbg !251
  %call160 = call i64 @Parser.error(i64 %self157, i64 %call159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !251
  br label %merge154, !dbg !251

merge154:                                         ; preds = %else153, %then152
  %ifval161 = phi i64 [ %call156, %then152 ], [ %call160, %else153 ], !dbg !251
  br label %merge146, !dbg !251

then171:                                          ; preds = %merge146
  %self174 = load i64, ptr %self, align 8, !dbg !252, !tbaa !10
  %call175 = call i64 @Parser.advance(i64 %self174), !dbg !252
  %tag = call i64 @Option.Some(), !dbg !254
  %self176 = load i64, ptr %self, align 8, !dbg !254, !tbaa !10
  %call177 = call i64 @Parser.parse_expr(i64 %self176), !dbg !254
  %shl178 = shl i64 %call177, 8, !dbg !254
  %enum179 = or i64 %shl178, %tag, !dbg !254
  store i64 %enum179, ptr %default_val, align 8, !dbg !254, !tbaa !10
  br label %merge173, !dbg !254

else172:                                          ; preds = %merge146
  br label %merge173, !dbg !254

merge173:                                         ; preds = %else172, %then171
  %ifval180 = phi i64 [ %enum179, %then171 ], [ 0, %else172 ], !dbg !254
  %params181 = load i64, ptr %params, align 8, !dbg !254, !tbaa !10
  %struct182 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !254
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 0, !dbg !254
  store i64 %call134, ptr %field183, align 8, !dbg !254
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 1, !dbg !254
  store i64 %call46, ptr %field184, align 8, !dbg !254
  %typ185 = load i64, ptr %typ, align 8, !dbg !254, !tbaa !10
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 2, !dbg !254
  store i64 %typ185, ptr %field186, align 8, !dbg !254
  %default_val187 = load i64, ptr %default_val, align 8, !dbg !254, !tbaa !10
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct182, i32 0, i32 3, !dbg !254
  store i64 %default_val187, ptr %field188, align 8, !dbg !254
  %struct.i64189 = ptrtoint ptr %struct182 to i64, !dbg !254
  %call190 = call i64 @List.push(i64 %params181, i64 %struct.i64189), !dbg !254
  br label %while.cond, !dbg !254
}

declare i64 @Option.None()

declare i64 @Option.Some()

declare i64 @Parser.parse_expr(i64)

define i64 @Parser.is_decl_start(i64 %0) !dbg !255 {
entry:
  %self = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %self, align 8, !dbg !197
  %self1 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call = call i64 @Parser.check(i64 %self1, i64 10), !dbg !197
  %or.l = trunc i64 %call to i1, !dbg !197
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !197

or.rhs:                                           ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call3 = call i64 @Parser.check(i64 %self2, i64 13), !dbg !197
  br label %or.merge, !dbg !197

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %call3, %or.rhs ], !dbg !197
  %or.l4 = trunc i64 %or to i1, !dbg !197
  br i1 %or.l4, label %or.merge6, label %or.rhs5, !dbg !197

or.rhs5:                                          ; preds = %or.merge
  %self7 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call8 = call i64 @Parser.check(i64 %self7, i64 14), !dbg !197
  br label %or.merge6, !dbg !197

or.merge6:                                        ; preds = %or.rhs5, %or.merge
  %or9 = phi i64 [ 1, %or.merge ], [ %call8, %or.rhs5 ], !dbg !197
  %or.l10 = trunc i64 %or9 to i1, !dbg !197
  br i1 %or.l10, label %or.merge12, label %or.rhs11, !dbg !197

or.rhs11:                                         ; preds = %or.merge6
  %self13 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call14 = call i64 @Parser.check(i64 %self13, i64 15), !dbg !197
  br label %or.merge12, !dbg !197

or.merge12:                                       ; preds = %or.rhs11, %or.merge6
  %or15 = phi i64 [ 1, %or.merge6 ], [ %call14, %or.rhs11 ], !dbg !197
  %or.l16 = trunc i64 %or15 to i1, !dbg !197
  br i1 %or.l16, label %or.merge18, label %or.rhs17, !dbg !197

or.rhs17:                                         ; preds = %or.merge12
  %self19 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call20 = call i64 @Parser.check(i64 %self19, i64 16), !dbg !197
  br label %or.merge18, !dbg !197

or.merge18:                                       ; preds = %or.rhs17, %or.merge12
  %or21 = phi i64 [ 1, %or.merge12 ], [ %call20, %or.rhs17 ], !dbg !197
  %or.l22 = trunc i64 %or21 to i1, !dbg !197
  br i1 %or.l22, label %or.merge24, label %or.rhs23, !dbg !197

or.rhs23:                                         ; preds = %or.merge18
  %self25 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call26 = call i64 @Parser.check(i64 %self25, i64 17), !dbg !197
  br label %or.merge24, !dbg !197

or.merge24:                                       ; preds = %or.rhs23, %or.merge18
  %or27 = phi i64 [ 1, %or.merge18 ], [ %call26, %or.rhs23 ], !dbg !197
  %or.l28 = trunc i64 %or27 to i1, !dbg !197
  br i1 %or.l28, label %or.merge30, label %or.rhs29, !dbg !197

or.rhs29:                                         ; preds = %or.merge24
  %self31 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call32 = call i64 @Parser.check(i64 %self31, i64 37), !dbg !197
  br label %or.merge30, !dbg !197

or.merge30:                                       ; preds = %or.rhs29, %or.merge24
  %or33 = phi i64 [ 1, %or.merge24 ], [ %call32, %or.rhs29 ], !dbg !197
  %or.l34 = trunc i64 %or33 to i1, !dbg !197
  br i1 %or.l34, label %or.merge36, label %or.rhs35, !dbg !197

or.rhs35:                                         ; preds = %or.merge30
  %self37 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call38 = call i64 @Parser.check(i64 %self37, i64 43), !dbg !197
  br label %or.merge36, !dbg !197

or.merge36:                                       ; preds = %or.rhs35, %or.merge30
  %or39 = phi i64 [ 1, %or.merge30 ], [ %call38, %or.rhs35 ], !dbg !197
  %or.l40 = trunc i64 %or39 to i1, !dbg !197
  br i1 %or.l40, label %or.merge42, label %or.rhs41, !dbg !197

or.rhs41:                                         ; preds = %or.merge36
  %self43 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call44 = call i64 @Parser.check(i64 %self43, i64 29), !dbg !197
  br label %or.merge42, !dbg !197

or.merge42:                                       ; preds = %or.rhs41, %or.merge36
  %or45 = phi i64 [ 1, %or.merge36 ], [ %call44, %or.rhs41 ], !dbg !197
  %or.l46 = trunc i64 %or45 to i1, !dbg !197
  br i1 %or.l46, label %or.merge48, label %or.rhs47, !dbg !197

or.rhs47:                                         ; preds = %or.merge42
  %self49 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call50 = call i64 @Parser.check(i64 %self49, i64 42), !dbg !197
  br label %or.merge48, !dbg !197

or.merge48:                                       ; preds = %or.rhs47, %or.merge42
  %or51 = phi i64 [ 1, %or.merge42 ], [ %call50, %or.rhs47 ], !dbg !197
  %or.l52 = trunc i64 %or51 to i1, !dbg !197
  br i1 %or.l52, label %or.merge54, label %or.rhs53, !dbg !197

or.rhs53:                                         ; preds = %or.merge48
  %self55 = load i64, ptr %self, align 8, !dbg !197, !tbaa !10
  %call56 = call i64 @Parser.check(i64 %self55, i64 44), !dbg !197
  br label %or.merge54, !dbg !197

or.merge54:                                       ; preds = %or.rhs53, %or.merge48
  %or57 = phi i64 [ 1, %or.merge48 ], [ %call56, %or.rhs53 ], !dbg !197
  %cond = trunc i64 %or57 to i1, !dbg !197
  br i1 %cond, label %then, label %else, !dbg !197

then:                                             ; preds = %or.merge54
  ret i64 1, !dbg !258

else:                                             ; preds = %or.merge54
  br label %merge, !dbg !258

merge:                                            ; preds = %else
  %self58 = load i64, ptr %self, align 8, !dbg !258, !tbaa !10
  %call59 = call i64 @Parser.is_effect_ident(i64 %self58), !dbg !258
  %cond60 = trunc i64 %call59 to i1, !dbg !258
  br i1 %cond60, label %then61, label %else62, !dbg !258

then61:                                           ; preds = %merge
  %self64 = load i64, ptr %self, align 8, !dbg !258, !tbaa !10
  %call65 = call i64 @Parser.peek_kind(i64 %self64), !dbg !258
  %eq = icmp eq i64 %call65, 10, !dbg !258
  %eq.i64 = zext i1 %eq to i64, !dbg !258
  %cond66 = trunc i64 %eq.i64 to i1, !dbg !258
  br i1 %cond66, label %then67, label %else68, !dbg !258

else62:                                           ; preds = %merge
  br label %merge63, !dbg !259

merge63:                                          ; preds = %else62, %merge69
  %ifval = phi i64 [ 0, %merge69 ], [ 0, %else62 ], !dbg !259
  %self70 = load i64, ptr %self, align 8, !dbg !259, !tbaa !10
  %call71 = call i64 @Parser.check(i64 %self70, i64 18), !dbg !259
  %cond72 = trunc i64 %call71 to i1, !dbg !259
  br i1 %cond72, label %then73, label %else74, !dbg !259

then67:                                           ; preds = %then61
  ret i64 1, !dbg !259

else68:                                           ; preds = %then61
  br label %merge69, !dbg !259

merge69:                                          ; preds = %else68
  br label %merge63, !dbg !259

then73:                                           ; preds = %merge63
  %self76 = load i64, ptr %self, align 8, !dbg !260, !tbaa !10
  %call77 = call i64 @Parser.peek_kind(i64 %self76), !dbg !260
  %next = alloca i64, align 8, !dbg !260
  store i64 %call77, ptr %next, align 8, !dbg !260
    #dbg_declare(ptr %next, !257, !DIExpression(), !261)
  %eq78 = icmp eq i64 %call77, 10, !dbg !260
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !260
  %or.l80 = trunc i64 %eq.i6479 to i1, !dbg !260
  br i1 %or.l80, label %or.merge82, label %or.rhs81, !dbg !260

else74:                                           ; preds = %merge63
  br label %merge75, !dbg !262

merge75:                                          ; preds = %else74, %merge143
  %ifval144 = phi i64 [ 0, %merge143 ], [ 0, %else74 ], !dbg !262
  ret i64 0, !dbg !263

or.rhs81:                                         ; preds = %then73
  %eq83 = icmp eq i64 %call77, 13, !dbg !260
  %eq.i6484 = zext i1 %eq83 to i64, !dbg !260
  br label %or.merge82, !dbg !260

or.merge82:                                       ; preds = %or.rhs81, %then73
  %or85 = phi i64 [ 1, %then73 ], [ %eq.i6484, %or.rhs81 ], !dbg !260
  %or.l86 = trunc i64 %or85 to i1, !dbg !260
  br i1 %or.l86, label %or.merge88, label %or.rhs87, !dbg !260

or.rhs87:                                         ; preds = %or.merge82
  %eq89 = icmp eq i64 %call77, 14, !dbg !260
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !260
  br label %or.merge88, !dbg !260

or.merge88:                                       ; preds = %or.rhs87, %or.merge82
  %or91 = phi i64 [ 1, %or.merge82 ], [ %eq.i6490, %or.rhs87 ], !dbg !260
  %or.l92 = trunc i64 %or91 to i1, !dbg !260
  br i1 %or.l92, label %or.merge94, label %or.rhs93, !dbg !260

or.rhs93:                                         ; preds = %or.merge88
  %eq95 = icmp eq i64 %call77, 15, !dbg !260
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !260
  br label %or.merge94, !dbg !260

or.merge94:                                       ; preds = %or.rhs93, %or.merge88
  %or97 = phi i64 [ 1, %or.merge88 ], [ %eq.i6496, %or.rhs93 ], !dbg !260
  %or.l98 = trunc i64 %or97 to i1, !dbg !260
  br i1 %or.l98, label %or.merge100, label %or.rhs99, !dbg !260

or.rhs99:                                         ; preds = %or.merge94
  %eq101 = icmp eq i64 %call77, 16, !dbg !260
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !260
  br label %or.merge100, !dbg !260

or.merge100:                                      ; preds = %or.rhs99, %or.merge94
  %or103 = phi i64 [ 1, %or.merge94 ], [ %eq.i64102, %or.rhs99 ], !dbg !260
  %or.l104 = trunc i64 %or103 to i1, !dbg !260
  br i1 %or.l104, label %or.merge106, label %or.rhs105, !dbg !260

or.rhs105:                                        ; preds = %or.merge100
  %eq107 = icmp eq i64 %call77, 17, !dbg !260
  %eq.i64108 = zext i1 %eq107 to i64, !dbg !260
  br label %or.merge106, !dbg !260

or.merge106:                                      ; preds = %or.rhs105, %or.merge100
  %or109 = phi i64 [ 1, %or.merge100 ], [ %eq.i64108, %or.rhs105 ], !dbg !260
  %or.l110 = trunc i64 %or109 to i1, !dbg !260
  br i1 %or.l110, label %or.merge112, label %or.rhs111, !dbg !260

or.rhs111:                                        ; preds = %or.merge106
  %eq113 = icmp eq i64 %call77, 37, !dbg !260
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !260
  br label %or.merge112, !dbg !260

or.merge112:                                      ; preds = %or.rhs111, %or.merge106
  %or115 = phi i64 [ 1, %or.merge106 ], [ %eq.i64114, %or.rhs111 ], !dbg !260
  %or.l116 = trunc i64 %or115 to i1, !dbg !260
  br i1 %or.l116, label %or.merge118, label %or.rhs117, !dbg !260

or.rhs117:                                        ; preds = %or.merge112
  %eq119 = icmp eq i64 %call77, 43, !dbg !260
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !260
  br label %or.merge118, !dbg !260

or.merge118:                                      ; preds = %or.rhs117, %or.merge112
  %or121 = phi i64 [ 1, %or.merge112 ], [ %eq.i64120, %or.rhs117 ], !dbg !260
  %or.l122 = trunc i64 %or121 to i1, !dbg !260
  br i1 %or.l122, label %or.merge124, label %or.rhs123, !dbg !260

or.rhs123:                                        ; preds = %or.merge118
  %eq125 = icmp eq i64 %call77, 29, !dbg !260
  %eq.i64126 = zext i1 %eq125 to i64, !dbg !260
  br label %or.merge124, !dbg !260

or.merge124:                                      ; preds = %or.rhs123, %or.merge118
  %or127 = phi i64 [ 1, %or.merge118 ], [ %eq.i64126, %or.rhs123 ], !dbg !260
  %or.l128 = trunc i64 %or127 to i1, !dbg !260
  br i1 %or.l128, label %or.merge130, label %or.rhs129, !dbg !260

or.rhs129:                                        ; preds = %or.merge124
  %eq131 = icmp eq i64 %call77, 42, !dbg !260
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !260
  br label %or.merge130, !dbg !260

or.merge130:                                      ; preds = %or.rhs129, %or.merge124
  %or133 = phi i64 [ 1, %or.merge124 ], [ %eq.i64132, %or.rhs129 ], !dbg !260
  %or.l134 = trunc i64 %or133 to i1, !dbg !260
  br i1 %or.l134, label %or.merge136, label %or.rhs135, !dbg !260

or.rhs135:                                        ; preds = %or.merge130
  %eq137 = icmp eq i64 %call77, 44, !dbg !260
  %eq.i64138 = zext i1 %eq137 to i64, !dbg !260
  br label %or.merge136, !dbg !260

or.merge136:                                      ; preds = %or.rhs135, %or.merge130
  %or139 = phi i64 [ 1, %or.merge130 ], [ %eq.i64138, %or.rhs135 ], !dbg !260
  %cond140 = trunc i64 %or139 to i1, !dbg !260
  br i1 %cond140, label %then141, label %else142, !dbg !260

then141:                                          ; preds = %or.merge136
  ret i64 1, !dbg !262

else142:                                          ; preds = %or.merge136
  br label %merge143, !dbg !262

merge143:                                         ; preds = %else142
  br label %merge75, !dbg !262
}

define i64 @Parser.parse_file(i64 %0, i64 %1, i64 %2) !dbg !264 {
entry:
  %self = alloca i64, align 8, !dbg !263
  store i64 %0, ptr %self, align 8, !dbg !263
  %filename = alloca i64, align 8, !dbg !263
  store i64 %1, ptr %filename, align 8, !dbg !263
  %decls = alloca i64, align 8, !dbg !263
  store i64 %2, ptr %decls, align 8, !dbg !263
  %features = alloca i64, align 8, !dbg !272
  %call = call i64 @Map.new(), !dbg !272
  store i64 %call, ptr %features, align 8, !dbg !272, !tbaa !10
    #dbg_declare(ptr %features, !266, !DIExpression(), !273)
  %features1 = load i64, ptr %features, align 8, !dbg !272, !tbaa !10
  %ref = load ptr, ptr %features, align 8, !dbg !272, !tbaa !274
  %call2 = call i64 @load_cli_features(ptr %ref), !dbg !272
  br label %while.cond, !dbg !276

while.cond:                                       ; preds = %merge67, %entry
  %self3 = load i64, ptr %self, align 8, !dbg !276, !tbaa !10
  %call4 = call i64 @Parser.at_end(i64 %self3), !dbg !276
  %not.cmp = icmp eq i64 %call4, 0, !dbg !276
  %not = zext i1 %not.cmp to i64, !dbg !276
  %and.l = trunc i64 %not to i1, !dbg !276
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !276

while.body:                                       ; preds = %and.merge
  %self9 = load i64, ptr %self, align 8, !dbg !276, !tbaa !10
  %call10 = call i64 @Parser.skip_newlines(i64 %self9), !dbg !276
  %self11 = load i64, ptr %self, align 8, !dbg !276, !tbaa !10
  %call12 = call i64 @Parser.at_end(i64 %self11), !dbg !276
  %cond13 = trunc i64 %call12 to i1, !dbg !276
  br i1 %cond13, label %then, label %else, !dbg !276

while.end:                                        ; preds = %then65, %then, %and.merge
  ret i64 0, !dbg !277

and.rhs:                                          ; preds = %while.cond
  %self5 = load i64, ptr %self, align 8, !dbg !276, !tbaa !10
  %s.ptr = inttoptr i64 %self5 to ptr, !dbg !276
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !276
  %steps = load i64, ptr %field, align 8, !dbg !276
  %self6 = load i64, ptr %self, align 8, !dbg !276, !tbaa !10
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !276
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 5, !dbg !276
  %step_budget = load i64, ptr %field8, align 8, !dbg !276
  %lt = icmp slt i64 %steps, %step_budget, !dbg !276
  %lt.i64 = zext i1 %lt to i64, !dbg !276
  %and.r = trunc i64 %lt.i64 to i1, !dbg !276
  br label %and.merge, !dbg !276

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %lt.i64, %and.rhs ], !dbg !276
  %cond = trunc i64 %and to i1, !dbg !276
  br i1 %cond, label %while.body, label %while.end, !dbg !276

then:                                             ; preds = %while.body
  br label %while.end, !dbg !278

else:                                             ; preds = %while.body
  br label %merge, !dbg !278

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !278
  %self14 = load i64, ptr %self, align 8, !dbg !278, !tbaa !10
  %call15 = call i64 @Parser.is_when_block(i64 %self14), !dbg !278
  %cond16 = trunc i64 %call15 to i1, !dbg !278
  br i1 %cond16, label %then17, label %else18, !dbg !278

post.break:                                       ; No predecessors!
  br label %merge, !dbg !278

then17:                                           ; preds = %merge
  %self20 = load i64, ptr %self, align 8, !dbg !278, !tbaa !10
  %features21 = load i64, ptr %features, align 8, !dbg !278, !tbaa !10
  %ref22 = load ptr, ptr %features, align 8, !dbg !278, !tbaa !274
  %decls23 = load i64, ptr %decls, align 8, !dbg !278, !tbaa !10
  %call24 = call i64 @Parser.parse_when_block(i64 %self20, ptr %ref22, i64 %decls23), !dbg !278
  br label %merge19, !dbg !278

else18:                                           ; preds = %merge
  %self25 = load i64, ptr %self, align 8, !dbg !279, !tbaa !10
  %s.ptr26 = inttoptr i64 %self25 to ptr, !dbg !279
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !279
  %pos = load i64, ptr %field27, align 8, !dbg !279
  %prev_pos = alloca i64, align 8, !dbg !279
  store i64 %pos, ptr %prev_pos, align 8, !dbg !279
    #dbg_declare(ptr %prev_pos, !267, !DIExpression(), !280)
  %self28 = load i64, ptr %self, align 8, !dbg !281, !tbaa !10
  %call29 = call i64 @Parser.parse_decl(i64 %self28), !dbg !281
  %decl = alloca i64, align 8, !dbg !281
  store i64 %call29, ptr %decl, align 8, !dbg !281
    #dbg_declare(ptr %decl, !268, !DIExpression(), !282)
  %match.res = alloca i64, align 8, !dbg !281
  store i64 0, ptr %match.res, align 8, !dbg !281
  %tag = and i64 %call29, 255, !dbg !281
  %match.cmp = icmp eq i64 %tag, 13, !dbg !281
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !281

merge19:                                          ; preds = %merge56, %then17
  %ifval60 = phi i64 [ %call24, %then17 ], [ %ifval59, %merge56 ], !dbg !283
  %self61 = load i64, ptr %self, align 8, !dbg !283, !tbaa !10
  %s.ptr62 = inttoptr i64 %self61 to ptr, !dbg !283
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !283
  %num_errors = load i64, ptr %field63, align 8, !dbg !283
  %gt = icmp sgt i64 %num_errors, 256, !dbg !283
  %gt.i64 = zext i1 %gt to i64, !dbg !283
  %cond64 = trunc i64 %gt.i64 to i1, !dbg !283
  br i1 %cond64, label %then65, label %else66, !dbg !283

match.end:                                        ; preds = %match.arm46, %match.end35
  %match.val47 = load i64, ptr %match.res, align 8, !dbg !283
  %decls48 = load i64, ptr %decls, align 8, !dbg !283, !tbaa !10
  %3 = call i64 @__typed_list_push_8(i64 %decls48, i64 %call29), !dbg !283
  %self49 = load i64, ptr %self, align 8, !dbg !283, !tbaa !10
  %s.ptr50 = inttoptr i64 %self49 to ptr, !dbg !283
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !283
  %pos52 = load i64, ptr %field51, align 8, !dbg !283
  %eq = icmp eq i64 %pos52, %pos, !dbg !283
  %eq.i64 = zext i1 %eq to i64, !dbg !283
  %cond53 = trunc i64 %eq.i64 to i1, !dbg !283
  br i1 %cond53, label %then54, label %else55, !dbg !283

match.arm:                                        ; preds = %else18
  %payload = ashr i64 %call29, 8, !dbg !281
  %call30 = call i64 @FeatureDecl.__field_get_name(i64 %payload), !dbg !284
  %fname = alloca i64, align 8, !dbg !284
  store i64 %call30, ptr %fname, align 8, !dbg !284
    #dbg_declare(ptr %fname, !269, !DIExpression(), !285)
  %features31 = load i64, ptr %features, align 8, !dbg !286, !tbaa !10
  %call32 = call i64 @Map.get(i64 %features31, i64 %call30), !dbg !286
  %existing = alloca i64, align 8, !dbg !286
  store i64 %call32, ptr %existing, align 8, !dbg !286
    #dbg_declare(ptr %existing, !270, !DIExpression(), !287)
  %match.res33 = alloca i64, align 8, !dbg !286
  store i64 0, ptr %match.res33, align 8, !dbg !286
  %tag34 = and i64 %call32, 255, !dbg !286
  %tag.val = call i64 @Option.Some(), !dbg !286
  %match.cmp37 = icmp eq i64 %tag34, %tag.val, !dbg !286
  br i1 %match.cmp37, label %match.arm36, label %match.next38, !dbg !286

match.next:                                       ; preds = %else18
  br label %match.arm46, !dbg !283

match.end35:                                      ; preds = %match.arm40, %match.next38, %match.arm36
  %match.val = load i64, ptr %match.res33, align 8, !dbg !283
  store i64 %match.val, ptr %match.res, align 8, !dbg !283
  br label %match.end, !dbg !283

match.arm36:                                      ; preds = %match.arm
  %payload39 = ashr i64 %call32, 8, !dbg !286
  br label %match.end35, !dbg !286

match.next38:                                     ; preds = %match.arm
  %tag.val41 = call i64 @Option.None(), !dbg !286
  %match.cmp42 = icmp eq i64 %tag34, %tag.val41, !dbg !286
  br i1 %match.cmp42, label %match.arm40, label %match.end35, !dbg !286

match.arm40:                                      ; preds = %match.next38
  %call43 = call i64 @FeatureDecl.__field_get_default_val(i64 %payload), !dbg !283
  %fval = alloca i64, align 8, !dbg !283
  store i64 %call43, ptr %fval, align 8, !dbg !283
    #dbg_declare(ptr %fval, !271, !DIExpression(), !288)
  %features44 = load i64, ptr %features, align 8, !dbg !283, !tbaa !10
  %call45 = call i64 @Map.set(i64 %features44, i64 %call30, i64 %call43), !dbg !283
  store i64 %call45, ptr %match.res33, align 8, !dbg !283
  br label %match.end35, !dbg !283

match.arm46:                                      ; preds = %match.next
  br label %match.end, !dbg !283

then54:                                           ; preds = %match.end
  %self57 = load i64, ptr %self, align 8, !dbg !283, !tbaa !10
  %call58 = call i64 @Parser.advance(i64 %self57), !dbg !283
  br label %merge56, !dbg !283

else55:                                           ; preds = %match.end
  br label %merge56, !dbg !283

merge56:                                          ; preds = %else55, %then54
  %ifval59 = phi i64 [ %call58, %then54 ], [ 0, %else55 ], !dbg !283
  br label %merge19, !dbg !283

then65:                                           ; preds = %merge19
  br label %while.end, !dbg !277

else66:                                           ; preds = %merge19
  br label %merge67, !dbg !277

merge67:                                          ; preds = %else66, %post.break68
  %ifval69 = phi i64 [ 0, %post.break68 ], [ 0, %else66 ], !dbg !277
  br label %while.cond, !dbg !277

post.break68:                                     ; No predecessors!
  br label %merge67, !dbg !277
}

declare i64 @Map.new()

define internal i64 @load_cli_features(i64 %0) !dbg !289 {
entry:
  %features = alloca i64, align 8, !dbg !298
  store i64 %0, ptr %features, align 8, !dbg !298
  %call = call i64 @__vela_get_argc(), !dbg !313
  %argc = alloca i64, align 8, !dbg !313
  store i64 %call, ptr %argc, align 8, !dbg !313
    #dbg_declare(ptr %argc, !291, !DIExpression(), !314)
  %i = alloca i64, align 8, !dbg !315
  store i64 1, ptr %i, align 8, !dbg !315, !tbaa !10
    #dbg_declare(ptr %i, !292, !DIExpression(), !316)
  br label %while.cond, !dbg !317

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !317, !tbaa !10
  %lt = icmp slt i64 %i1, %call, !dbg !317
  %lt.i64 = zext i1 %lt to i64, !dbg !317
  %cond = trunc i64 %lt.i64 to i1, !dbg !317
  br i1 %cond, label %while.body, label %while.end, !dbg !317

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !318, !tbaa !10
  %call3 = call i64 @__vela_get_arg_cstr(i64 %i2), !dbg !318
  %arg = alloca i64, align 8, !dbg !318
  store i64 %call3, ptr %arg, align 8, !dbg !318
    #dbg_declare(ptr %arg, !293, !DIExpression(), !319)
  %call4 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !318
  %eq = icmp eq i64 %call4, 1, !dbg !318
  %eq.i64 = zext i1 %eq to i64, !dbg !318
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !318
  br i1 %cond5, label %then, label %else, !dbg !318

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !320

then:                                             ; preds = %while.body
  %i6 = load i64, ptr %i, align 8, !dbg !321, !tbaa !10
  %add = add i64 %i6, 1, !dbg !321
  store i64 %add, ptr %i, align 8, !dbg !321, !tbaa !10
  %i7 = load i64, ptr %i, align 8, !dbg !321, !tbaa !10
  %lt8 = icmp slt i64 %i7, %call, !dbg !321
  %lt.i649 = zext i1 %lt8 to i64, !dbg !321
  %cond10 = trunc i64 %lt.i649 to i1, !dbg !321
  br i1 %cond10, label %then11, label %else12, !dbg !321

else:                                             ; preds = %while.body
  %call17 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !322
  %eq18 = icmp eq i64 %call17, 1, !dbg !322
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !322
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !322
  br i1 %cond20, label %then21, label %else22, !dbg !322

merge:                                            ; preds = %merge23, %merge13
  %ifval68 = phi i64 [ %ifval, %merge13 ], [ %ifval67, %merge23 ], !dbg !323
  %i69 = load i64, ptr %i, align 8, !dbg !320, !tbaa !10
  %add70 = add i64 %i69, 1, !dbg !320
  store i64 %add70, ptr %i, align 8, !dbg !320, !tbaa !10
  br label %while.cond, !dbg !320

then11:                                           ; preds = %then
  %i14 = load i64, ptr %i, align 8, !dbg !322, !tbaa !10
  %call15 = call i64 @__vela_get_arg_cstr(i64 %i14), !dbg !322
  %name = alloca i64, align 8, !dbg !322
  store i64 %call15, ptr %name, align 8, !dbg !322
    #dbg_declare(ptr %name, !294, !DIExpression(), !324)
  %features16 = load i64, ptr %features, align 8, !dbg !322, !tbaa !10
  %1 = call i64 @__typed_map_set_1(i64 %features16, i64 %call15, i64 1), !dbg !322
  br label %merge13, !dbg !322

else12:                                           ; preds = %then
  br label %merge13, !dbg !322

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %1, %then11 ], [ 0, %else12 ], !dbg !322
  br label %merge, !dbg !322

then21:                                           ; preds = %else
  %i24 = load i64, ptr %i, align 8, !dbg !325, !tbaa !10
  %add25 = add i64 %i24, 1, !dbg !325
  store i64 %add25, ptr %i, align 8, !dbg !325, !tbaa !10
  %i26 = load i64, ptr %i, align 8, !dbg !325, !tbaa !10
  %lt27 = icmp slt i64 %i26, %call, !dbg !325
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !325
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !325
  br i1 %cond29, label %then30, label %else31, !dbg !325

else22:                                           ; preds = %else
  %call38 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !326
  %eq39 = icmp eq i64 %call38, 1, !dbg !326
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !326
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !326
  br i1 %cond41, label %then42, label %else43, !dbg !326

merge23:                                          ; preds = %merge44, %merge32
  %ifval67 = phi i64 [ %ifval37, %merge32 ], [ %ifval66, %merge44 ], !dbg !323
  br label %merge, !dbg !323

then30:                                           ; preds = %then21
  %i33 = load i64, ptr %i, align 8, !dbg !326, !tbaa !10
  %call34 = call i64 @__vela_get_arg_cstr(i64 %i33), !dbg !326
  %name35 = alloca i64, align 8, !dbg !326
  store i64 %call34, ptr %name35, align 8, !dbg !326
    #dbg_declare(ptr %name35, !295, !DIExpression(), !327)
  %features36 = load i64, ptr %features, align 8, !dbg !326, !tbaa !10
  %2 = call i64 @__typed_map_set_1(i64 %features36, i64 %call34, i64 0), !dbg !326
  br label %merge32, !dbg !326

else31:                                           ; preds = %then21
  br label %merge32, !dbg !326

merge32:                                          ; preds = %else31, %then30
  %ifval37 = phi i64 [ %2, %then30 ], [ 0, %else31 ], !dbg !326
  br label %merge23, !dbg !326

then42:                                           ; preds = %else22
  %i45 = load i64, ptr %i, align 8, !dbg !328, !tbaa !10
  %add46 = add i64 %i45, 1, !dbg !328
  store i64 %add46, ptr %i, align 8, !dbg !328, !tbaa !10
  %i47 = load i64, ptr %i, align 8, !dbg !328, !tbaa !10
  %lt48 = icmp slt i64 %i47, %call, !dbg !328
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !328
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !328
  br i1 %cond50, label %then51, label %else52, !dbg !328

else43:                                           ; preds = %else22
  br label %merge44, !dbg !323

merge44:                                          ; preds = %else43, %merge53
  %ifval66 = phi i64 [ %ifval65, %merge53 ], [ 0, %else43 ], !dbg !323
  br label %merge23, !dbg !323

then51:                                           ; preds = %then42
  %i54 = load i64, ptr %i, align 8, !dbg !329, !tbaa !10
  %call55 = call i64 @__vela_get_arg_cstr(i64 %i54), !dbg !329
  %path = alloca i64, align 8, !dbg !329
  store i64 %call55, ptr %path, align 8, !dbg !329
    #dbg_declare(ptr %path, !296, !DIExpression(), !330)
  %call56 = call i64 @read_config_file(i64 %call55), !dbg !323
  %content = alloca i64, align 8, !dbg !323
  store i64 %call56, ptr %content, align 8, !dbg !323
    #dbg_declare(ptr %content, !297, !DIExpression(), !331)
  %call57 = call i64 @strlen(i64 %call56), !dbg !323
  %gt = icmp sgt i64 %call57, 0, !dbg !323
  %gt.i64 = zext i1 %gt to i64, !dbg !323
  %cond58 = trunc i64 %gt.i64 to i1, !dbg !323
  br i1 %cond58, label %then59, label %else60, !dbg !323

else52:                                           ; preds = %then42
  br label %merge53, !dbg !323

merge53:                                          ; preds = %else52, %merge61
  %ifval65 = phi i64 [ %ifval64, %merge61 ], [ 0, %else52 ], !dbg !323
  br label %merge44, !dbg !323

then59:                                           ; preds = %then51
  %features62 = load i64, ptr %features, align 8, !dbg !323, !tbaa !10
  %call63 = call i64 @parse_velaconfig(i64 %call56, i64 %features62), !dbg !323
  br label %merge61, !dbg !323

else60:                                           ; preds = %then51
  br label %merge61, !dbg !323

merge61:                                          ; preds = %else60, %then59
  %ifval64 = phi i64 [ %call63, %then59 ], [ 0, %else60 ], !dbg !323
  br label %merge53, !dbg !323
}

define i64 @Parser.is_when_block(i64 %0) !dbg !332 {
entry:
  %self = alloca i64, align 8, !dbg !277
  store i64 %0, ptr %self, align 8, !dbg !277
  %self1 = load i64, ptr %self, align 8, !dbg !277, !tbaa !10
  %call = call i64 @Parser.cur_kind(i64 %self1), !dbg !277
  %eq = icmp eq i64 %call, 3, !dbg !277
  %eq.i64 = zext i1 %eq to i64, !dbg !277
  %cond = trunc i64 %eq.i64 to i1, !dbg !277
  br i1 %cond, label %then, label %else, !dbg !277

then:                                             ; preds = %entry
  %self2 = load i64, ptr %self, align 8, !dbg !335, !tbaa !10
  %call3 = call i64 @Parser.cur(i64 %self2), !dbg !335
  %call4 = call i64 @Token.__field_get_lexeme(i64 %call3), !dbg !335
  %lex = alloca i64, align 8, !dbg !335
  store i64 %call4, ptr %lex, align 8, !dbg !335
    #dbg_declare(ptr %lex, !334, !DIExpression(), !336)
  %call5 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !335
  %eq6 = icmp eq i64 %call5, 1, !dbg !335
  %eq.i647 = zext i1 %eq6 to i64, !dbg !335
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !335
  br i1 %cond8, label %then9, label %else10, !dbg !335

else:                                             ; preds = %entry
  br label %merge, !dbg !337

merge:                                            ; preds = %else, %merge11
  %ifval = phi i64 [ 0, %merge11 ], [ 0, %else ], !dbg !337
  ret i64 0, !dbg !338

then9:                                            ; preds = %then
  ret i64 1, !dbg !337

else10:                                           ; preds = %then
  br label %merge11, !dbg !337

merge11:                                          ; preds = %else10
  br label %merge, !dbg !337
}

define i64 @Parser.parse_when_block(i64 %0, i64 %1, i64 %2) !dbg !339 {
entry:
  %self = alloca i64, align 8, !dbg !338
  store i64 %0, ptr %self, align 8, !dbg !338
  %features = alloca i64, align 8, !dbg !338
  store i64 %1, ptr %features, align 8, !dbg !338
  %decls = alloca i64, align 8, !dbg !338
  store i64 %2, ptr %decls, align 8, !dbg !338
  %self1 = load i64, ptr %self, align 8, !dbg !338, !tbaa !10
  %call = call i64 @Parser.advance(i64 %self1), !dbg !338
  %enabled = alloca i64, align 8, !dbg !348
  store i64 0, ptr %enabled, align 8, !dbg !348, !tbaa !10
    #dbg_declare(ptr %enabled, !341, !DIExpression(), !349)
  %self2 = load i64, ptr %self, align 8, !dbg !348, !tbaa !10
  %call3 = call i64 @Parser.check(i64 %self2, i64 3), !dbg !348
  %cond = trunc i64 %call3 to i1, !dbg !348
  br i1 %cond, label %then, label %else, !dbg !348

then:                                             ; preds = %entry
  %self4 = load i64, ptr %self, align 8, !dbg !350, !tbaa !10
  %call5 = call i64 @Parser.advance_lexeme(i64 %self4), !dbg !350
  %cond_kind = alloca i64, align 8, !dbg !350
  store i64 %call5, ptr %cond_kind, align 8, !dbg !350
    #dbg_declare(ptr %cond_kind, !342, !DIExpression(), !351)
  %self6 = load i64, ptr %self, align 8, !dbg !350, !tbaa !10
  %call7 = call i64 @Parser.expect(i64 %self6, i64 53), !dbg !350
  %call8 = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !350
  %eq = icmp eq i64 %call8, 1, !dbg !350
  %eq.i64 = zext i1 %eq to i64, !dbg !350
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !350
  br i1 %cond9, label %then10, label %else11, !dbg !350

else:                                             ; preds = %entry
  %self48 = load i64, ptr %self, align 8, !dbg !352, !tbaa !10
  %self49 = load i64, ptr %self, align 8, !dbg !352, !tbaa !10
  %call50 = call i64 @Parser.cur_pos(i64 %self49), !dbg !352
  %call51 = call i64 @Parser.error(i64 %self48, i64 %call50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !352
  br label %merge, !dbg !352

merge:                                            ; preds = %else, %merge12
  %ifval52 = phi i64 [ %call47, %merge12 ], [ %call51, %else ], !dbg !352
  %self53 = load i64, ptr %self, align 8, !dbg !352, !tbaa !10
  %call54 = call i64 @Parser.expect(i64 %self53, i64 55), !dbg !352
  %enabled55 = load i64, ptr %enabled, align 8, !dbg !352, !tbaa !10
  %cond56 = trunc i64 %enabled55 to i1, !dbg !352
  br i1 %cond56, label %then57, label %else58, !dbg !352

then10:                                           ; preds = %then
  %self13 = load i64, ptr %self, align 8, !dbg !350, !tbaa !10
  %call14 = call i64 @Parser.check(i64 %self13, i64 6), !dbg !350
  %cond15 = trunc i64 %call14 to i1, !dbg !350
  br i1 %cond15, label %then16, label %else17, !dbg !350

else11:                                           ; preds = %then
  %call33 = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !353
  %eq34 = icmp eq i64 %call33, 1, !dbg !353
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !353
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !353
  br i1 %cond36, label %then37, label %else38, !dbg !353

merge12:                                          ; preds = %merge39, %merge18
  %ifval45 = phi i64 [ %ifval, %merge18 ], [ %ifval44, %merge39 ], !dbg !352
  %self46 = load i64, ptr %self, align 8, !dbg !352, !tbaa !10
  %call47 = call i64 @Parser.expect(i64 %self46, i64 54), !dbg !352
  br label %merge, !dbg !352

then16:                                           ; preds = %then10
  %self19 = load i64, ptr %self, align 8, !dbg !354, !tbaa !10
  %call20 = call i64 @Parser.advance_lexeme(i64 %self19), !dbg !354
  %feat_name = alloca i64, align 8, !dbg !354
  store i64 %call20, ptr %feat_name, align 8, !dbg !354
    #dbg_declare(ptr %feat_name, !343, !DIExpression(), !355)
  %features21 = load i64, ptr %features, align 8, !dbg !356, !tbaa !10
  %mget = call i64 @__typed_map_get_1(i64 %features21, i64 %call20), !dbg !356
  %val = alloca i64, align 8, !dbg !356
  store i64 %mget, ptr %val, align 8, !dbg !356
    #dbg_declare(ptr %val, !344, !DIExpression(), !357)
  %match.res = alloca i64, align 8, !dbg !356
  store i64 0, ptr %match.res, align 8, !dbg !356
  %tag = and i64 %mget, 255, !dbg !356
  %tag.val = call i64 @Option.Some(), !dbg !356
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !356
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !356

else17:                                           ; preds = %then10
  %self29 = load i64, ptr %self, align 8, !dbg !353, !tbaa !10
  %self30 = load i64, ptr %self, align 8, !dbg !353, !tbaa !10
  %call31 = call i64 @Parser.cur_pos(i64 %self30), !dbg !353
  %call32 = call i64 @Parser.error(i64 %self29, i64 %call31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !353
  br label %merge18, !dbg !353

merge18:                                          ; preds = %else17, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ %call32, %else17 ], !dbg !353
  br label %merge12, !dbg !353

match.end:                                        ; preds = %match.arm22, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !353
  br label %merge18, !dbg !353

match.arm:                                        ; preds = %then16
  %payload = ashr i64 %mget, 8, !dbg !356
  store i64 %payload, ptr %enabled, align 8, !dbg !353, !tbaa !10
  store i64 %payload, ptr %match.res, align 8, !dbg !353
  br label %match.end, !dbg !353

match.next:                                       ; preds = %then16
  %tag.val23 = call i64 @Option.None(), !dbg !353
  %match.cmp24 = icmp eq i64 %tag, %tag.val23, !dbg !353
  br i1 %match.cmp24, label %match.arm22, label %match.end, !dbg !353

match.arm22:                                      ; preds = %match.next
  %self25 = load i64, ptr %self, align 8, !dbg !353, !tbaa !10
  %self26 = load i64, ptr %self, align 8, !dbg !353, !tbaa !10
  %call27 = call i64 @Parser.cur_pos(i64 %self26), !dbg !353
  %call28 = call i64 @Parser.error(i64 %self25, i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [34 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !353
  store i64 %call28, ptr %match.res, align 8, !dbg !353
  br label %match.end, !dbg !353

then37:                                           ; preds = %else11
  store i64 0, ptr %enabled, align 8, !dbg !352, !tbaa !10
  br label %merge39, !dbg !352

else38:                                           ; preds = %else11
  %self40 = load i64, ptr %self, align 8, !dbg !352, !tbaa !10
  %self41 = load i64, ptr %self, align 8, !dbg !352, !tbaa !10
  %call42 = call i64 @Parser.cur_pos(i64 %self41), !dbg !352
  %call43 = call i64 @Parser.error(i64 %self40, i64 %call42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !352
  br label %merge39, !dbg !352

merge39:                                          ; preds = %else38, %then37
  %ifval44 = phi i64 [ 0, %then37 ], [ %call43, %else38 ], !dbg !352
  br label %merge12, !dbg !352

then57:                                           ; preds = %merge
  br label %while.cond, !dbg !358

else58:                                           ; preds = %merge
  %depth = alloca i64, align 8, !dbg !359
  store i64 1, ptr %depth, align 8, !dbg !359, !tbaa !10
    #dbg_declare(ptr %depth, !347, !DIExpression(), !360)
  br label %while.cond95, !dbg !361

merge59:                                          ; preds = %while.end97, %while.end
  %ifval136 = phi i64 [ 0, %while.end ], [ 0, %while.end97 ], !dbg !362
  %self137 = load i64, ptr %self, align 8, !dbg !362, !tbaa !10
  %call138 = call i64 @Parser.expect(i64 %self137, i64 56), !dbg !362
  ret i64 %call138, !dbg !362

while.cond:                                       ; preds = %merge91, %then57
  %self60 = load i64, ptr %self, align 8, !dbg !358, !tbaa !10
  %call61 = call i64 @Parser.check(i64 %self60, i64 56), !dbg !358
  %not.cmp = icmp eq i64 %call61, 0, !dbg !358
  %not = zext i1 %not.cmp to i64, !dbg !358
  %and.l = trunc i64 %not to i1, !dbg !358
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !358

while.body:                                       ; preds = %and.merge
  %self67 = load i64, ptr %self, align 8, !dbg !358, !tbaa !10
  %call68 = call i64 @Parser.skip_newlines(i64 %self67), !dbg !358
  %self69 = load i64, ptr %self, align 8, !dbg !358, !tbaa !10
  %call70 = call i64 @Parser.check(i64 %self69, i64 56), !dbg !358
  %or.l = trunc i64 %call70 to i1, !dbg !358
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !358

while.end:                                        ; preds = %then74, %and.merge
  br label %merge59, !dbg !363

and.rhs:                                          ; preds = %while.cond
  %self62 = load i64, ptr %self, align 8, !dbg !358, !tbaa !10
  %call63 = call i64 @Parser.at_end(i64 %self62), !dbg !358
  %not.cmp64 = icmp eq i64 %call63, 0, !dbg !358
  %not65 = zext i1 %not.cmp64 to i64, !dbg !358
  %and.r = trunc i64 %not65 to i1, !dbg !358
  br label %and.merge, !dbg !358

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not65, %and.rhs ], !dbg !358
  %cond66 = trunc i64 %and to i1, !dbg !358
  br i1 %cond66, label %while.body, label %while.end, !dbg !358

or.rhs:                                           ; preds = %while.body
  %self71 = load i64, ptr %self, align 8, !dbg !358, !tbaa !10
  %call72 = call i64 @Parser.at_end(i64 %self71), !dbg !358
  br label %or.merge, !dbg !358

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %call72, %or.rhs ], !dbg !358
  %cond73 = trunc i64 %or to i1, !dbg !358
  br i1 %cond73, label %then74, label %else75, !dbg !358

then74:                                           ; preds = %or.merge
  br label %while.end, !dbg !364

else75:                                           ; preds = %or.merge
  br label %merge76, !dbg !364

merge76:                                          ; preds = %else75, %post.break
  %ifval77 = phi i64 [ 0, %post.break ], [ 0, %else75 ], !dbg !364
  %self78 = load i64, ptr %self, align 8, !dbg !365, !tbaa !10
  %s.ptr = inttoptr i64 %self78 to ptr, !dbg !365
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !365
  %pos = load i64, ptr %field, align 8, !dbg !365
  %prev = alloca i64, align 8, !dbg !365
  store i64 %pos, ptr %prev, align 8, !dbg !365
    #dbg_declare(ptr %prev, !345, !DIExpression(), !366)
  %self79 = load i64, ptr %self, align 8, !dbg !363, !tbaa !10
  %call80 = call i64 @Parser.parse_decl(i64 %self79), !dbg !363
  %inner = alloca i64, align 8, !dbg !363
  store i64 %call80, ptr %inner, align 8, !dbg !363
    #dbg_declare(ptr %inner, !346, !DIExpression(), !367)
  %decls81 = load i64, ptr %decls, align 8, !dbg !363, !tbaa !10
  %3 = call i64 @__typed_list_push_8(i64 %decls81, i64 %call80), !dbg !363
  %self82 = load i64, ptr %self, align 8, !dbg !363, !tbaa !10
  %s.ptr83 = inttoptr i64 %self82 to ptr, !dbg !363
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 1, !dbg !363
  %pos85 = load i64, ptr %field84, align 8, !dbg !363
  %eq86 = icmp eq i64 %pos85, %pos, !dbg !363
  %eq.i6487 = zext i1 %eq86 to i64, !dbg !363
  %cond88 = trunc i64 %eq.i6487 to i1, !dbg !363
  br i1 %cond88, label %then89, label %else90, !dbg !363

post.break:                                       ; No predecessors!
  br label %merge76, !dbg !364

then89:                                           ; preds = %merge76
  %self92 = load i64, ptr %self, align 8, !dbg !363, !tbaa !10
  %call93 = call i64 @Parser.advance(i64 %self92), !dbg !363
  br label %merge91, !dbg !363

else90:                                           ; preds = %merge76
  br label %merge91, !dbg !363

merge91:                                          ; preds = %else90, %then89
  %ifval94 = phi i64 [ %call93, %then89 ], [ 0, %else90 ], !dbg !363
  br label %while.cond, !dbg !363

while.cond95:                                     ; preds = %merge114, %else58
  %depth98 = load i64, ptr %depth, align 8, !dbg !361, !tbaa !10
  %gt = icmp sgt i64 %depth98, 0, !dbg !361
  %gt.i64 = zext i1 %gt to i64, !dbg !361
  %and.l99 = trunc i64 %gt.i64 to i1, !dbg !361
  br i1 %and.l99, label %and.rhs100, label %and.merge101, !dbg !361

while.body96:                                     ; preds = %and.merge101
  %self109 = load i64, ptr %self, align 8, !dbg !361, !tbaa !10
  %call110 = call i64 @Parser.check(i64 %self109, i64 55), !dbg !361
  %cond111 = trunc i64 %call110 to i1, !dbg !361
  br i1 %cond111, label %then112, label %else113, !dbg !361

while.end97:                                      ; preds = %then127, %and.merge101
  br label %merge59, !dbg !362

and.rhs100:                                       ; preds = %while.cond95
  %self102 = load i64, ptr %self, align 8, !dbg !361, !tbaa !10
  %call103 = call i64 @Parser.at_end(i64 %self102), !dbg !361
  %not.cmp104 = icmp eq i64 %call103, 0, !dbg !361
  %not105 = zext i1 %not.cmp104 to i64, !dbg !361
  %and.r106 = trunc i64 %not105 to i1, !dbg !361
  br label %and.merge101, !dbg !361

and.merge101:                                     ; preds = %and.rhs100, %while.cond95
  %and107 = phi i64 [ 0, %while.cond95 ], [ %not105, %and.rhs100 ], !dbg !361
  %cond108 = trunc i64 %and107 to i1, !dbg !361
  br i1 %cond108, label %while.body96, label %while.end97, !dbg !361

then112:                                          ; preds = %while.body96
  %depth115 = load i64, ptr %depth, align 8, !dbg !368, !tbaa !10
  %add = add i64 %depth115, 1, !dbg !368
  store i64 %add, ptr %depth, align 8, !dbg !368, !tbaa !10
  br label %merge114, !dbg !368

else113:                                          ; preds = %while.body96
  %self116 = load i64, ptr %self, align 8, !dbg !368, !tbaa !10
  %call117 = call i64 @Parser.check(i64 %self116, i64 56), !dbg !368
  %cond118 = trunc i64 %call117 to i1, !dbg !368
  br i1 %cond118, label %then119, label %else120, !dbg !368

merge114:                                         ; preds = %merge121, %then112
  %ifval133 = phi i64 [ %add, %then112 ], [ %ifval132, %merge121 ], !dbg !362
  %self134 = load i64, ptr %self, align 8, !dbg !362, !tbaa !10
  %call135 = call i64 @Parser.advance(i64 %self134), !dbg !362
  br label %while.cond95, !dbg !362

then119:                                          ; preds = %else113
  %depth122 = load i64, ptr %depth, align 8, !dbg !369, !tbaa !10
  %sub = sub i64 %depth122, 1, !dbg !369
  store i64 %sub, ptr %depth, align 8, !dbg !369, !tbaa !10
  %depth123 = load i64, ptr %depth, align 8, !dbg !369, !tbaa !10
  %eq124 = icmp eq i64 %depth123, 0, !dbg !369
  %eq.i64125 = zext i1 %eq124 to i64, !dbg !369
  %cond126 = trunc i64 %eq.i64125 to i1, !dbg !369
  br i1 %cond126, label %then127, label %else128, !dbg !369

else120:                                          ; preds = %else113
  br label %merge121, !dbg !362

merge121:                                         ; preds = %else120, %merge129
  %ifval132 = phi i64 [ %ifval131, %merge129 ], [ 0, %else120 ], !dbg !362
  br label %merge114, !dbg !362

then127:                                          ; preds = %then119
  br label %while.end97, !dbg !362

else128:                                          ; preds = %then119
  br label %merge129, !dbg !362

merge129:                                         ; preds = %else128, %post.break130
  %ifval131 = phi i64 [ 0, %post.break130 ], [ 0, %else128 ], !dbg !362
  br label %merge121, !dbg !362

post.break130:                                    ; No predecessors!
  br label %merge129, !dbg !362
}

declare i64 @Parser.parse_decl(i64)

declare i64 @FeatureDecl.__field_get_name(i64)

declare i64 @Map.get(i64, i64)

declare i64 @FeatureDecl.__field_get_default_val(i64)

declare i64 @Map.set(i64, i64, i64)

declare i64 @__typed_list_push_8(i64, i64)

declare i64 @__typed_map_get_1(i64, i64)

define i64 @Parser.parse_block(i64 %0) !dbg !370 {
entry:
  %self = alloca i64, align 8, !dbg !362
  store i64 %0, ptr %self, align 8, !dbg !362
  %self1 = load i64, ptr %self, align 8, !dbg !378, !tbaa !10
  %call = call i64 @Parser.expect_pos(i64 %self1, i64 55), !dbg !378
  %lb = alloca i64, align 8, !dbg !378
  store i64 %call, ptr %lb, align 8, !dbg !378
    #dbg_declare(ptr %lb, !372, !DIExpression(), !379)
  %stmts = alloca i64, align 8, !dbg !380
  %call2 = call i64 @List.new(), !dbg !380
  store i64 %call2, ptr %stmts, align 8, !dbg !380, !tbaa !10
    #dbg_declare(ptr %stmts, !373, !DIExpression(), !381)
  %budget = alloca i64, align 8, !dbg !382
  store i64 5000, ptr %budget, align 8, !dbg !382, !tbaa !10
    #dbg_declare(ptr %budget, !374, !DIExpression(), !383)
  br label %while.cond, !dbg !384

while.cond:                                       ; preds = %merge34, %entry
  %self3 = load i64, ptr %self, align 8, !dbg !384, !tbaa !10
  %call4 = call i64 @Parser.check(i64 %self3, i64 56), !dbg !384
  %not.cmp = icmp eq i64 %call4, 0, !dbg !384
  %not = zext i1 %not.cmp to i64, !dbg !384
  %and.l = trunc i64 %not to i1, !dbg !384
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !384

while.body:                                       ; preds = %and.merge11
  %self15 = load i64, ptr %self, align 8, !dbg !384, !tbaa !10
  %call16 = call i64 @Parser.skip_newlines(i64 %self15), !dbg !384
  %self17 = load i64, ptr %self, align 8, !dbg !384, !tbaa !10
  %call18 = call i64 @Parser.check(i64 %self17, i64 56), !dbg !384
  %or.l = trunc i64 %call18 to i1, !dbg !384
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !384

while.end:                                        ; preds = %then, %and.merge11
  %self38 = load i64, ptr %self, align 8, !dbg !385, !tbaa !10
  %call39 = call i64 @Parser.expect_pos(i64 %self38, i64 56), !dbg !385
  %rb = alloca i64, align 8, !dbg !385
  store i64 %call39, ptr %rb, align 8, !dbg !385
    #dbg_declare(ptr %rb, !376, !DIExpression(), !386)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !387
  %stmts40 = load i64, ptr %stmts, align 8, !dbg !387, !tbaa !10
  %field41 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !387
  store i64 %stmts40, ptr %field41, align 8, !dbg !387
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !387
  store i64 %call, ptr %field42, align 8, !dbg !387
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !387
  store i64 %call39, ptr %field43, align 8, !dbg !387
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !387
  %result = alloca i64, align 8, !dbg !387
  store i64 %struct.i64, ptr %result, align 8, !dbg !387
    #dbg_declare(ptr %result, !377, !DIExpression(), !388)
  ret i64 %struct.i64, !dbg !389

and.rhs:                                          ; preds = %while.cond
  %self5 = load i64, ptr %self, align 8, !dbg !384, !tbaa !10
  %call6 = call i64 @Parser.at_end(i64 %self5), !dbg !384
  %not.cmp7 = icmp eq i64 %call6, 0, !dbg !384
  %not8 = zext i1 %not.cmp7 to i64, !dbg !384
  %and.r = trunc i64 %not8 to i1, !dbg !384
  br label %and.merge, !dbg !384

and.merge:                                        ; preds = %and.rhs, %while.cond
  %and = phi i64 [ 0, %while.cond ], [ %not8, %and.rhs ], !dbg !384
  %and.l9 = trunc i64 %and to i1, !dbg !384
  br i1 %and.l9, label %and.rhs10, label %and.merge11, !dbg !384

and.rhs10:                                        ; preds = %and.merge
  %budget12 = load i64, ptr %budget, align 8, !dbg !384, !tbaa !10
  %gt = icmp sgt i64 %budget12, 0, !dbg !384
  %gt.i64 = zext i1 %gt to i64, !dbg !384
  %and.r13 = trunc i64 %gt.i64 to i1, !dbg !384
  br label %and.merge11, !dbg !384

and.merge11:                                      ; preds = %and.rhs10, %and.merge
  %and14 = phi i64 [ 0, %and.merge ], [ %gt.i64, %and.rhs10 ], !dbg !384
  %cond = trunc i64 %and14 to i1, !dbg !384
  br i1 %cond, label %while.body, label %while.end, !dbg !384

or.rhs:                                           ; preds = %while.body
  %self19 = load i64, ptr %self, align 8, !dbg !384, !tbaa !10
  %call20 = call i64 @Parser.at_end(i64 %self19), !dbg !384
  br label %or.merge, !dbg !384

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %call20, %or.rhs ], !dbg !384
  %cond21 = trunc i64 %or to i1, !dbg !384
  br i1 %cond21, label %then, label %else, !dbg !384

then:                                             ; preds = %or.merge
  br label %while.end, !dbg !390

else:                                             ; preds = %or.merge
  br label %merge, !dbg !390

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !390
  %self22 = load i64, ptr %self, align 8, !dbg !391, !tbaa !10
  %s.ptr = inttoptr i64 %self22 to ptr, !dbg !391
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !391
  %pos = load i64, ptr %field, align 8, !dbg !391
  %prev_pos = alloca i64, align 8, !dbg !391
  store i64 %pos, ptr %prev_pos, align 8, !dbg !391
    #dbg_declare(ptr %prev_pos, !375, !DIExpression(), !392)
  %stmts23 = load i64, ptr %stmts, align 8, !dbg !391, !tbaa !10
  %self24 = load i64, ptr %self, align 8, !dbg !391, !tbaa !10
  %call25 = call i64 @Parser.parse_stmt(i64 %self24), !dbg !391
  %call26 = call i64 @List.push(i64 %stmts23, i64 %call25), !dbg !391
  %self27 = load i64, ptr %self, align 8, !dbg !391, !tbaa !10
  %s.ptr28 = inttoptr i64 %self27 to ptr, !dbg !391
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !391
  %pos30 = load i64, ptr %field29, align 8, !dbg !391
  %eq = icmp eq i64 %pos30, %pos, !dbg !391
  %eq.i64 = zext i1 %eq to i64, !dbg !391
  %cond31 = trunc i64 %eq.i64 to i1, !dbg !391
  br i1 %cond31, label %then32, label %else33, !dbg !391

post.break:                                       ; No predecessors!
  br label %merge, !dbg !390

then32:                                           ; preds = %merge
  %self35 = load i64, ptr %self, align 8, !dbg !391, !tbaa !10
  %call36 = call i64 @Parser.advance(i64 %self35), !dbg !391
  br label %merge34, !dbg !391

else33:                                           ; preds = %merge
  br label %merge34, !dbg !391

merge34:                                          ; preds = %else33, %then32
  %ifval37 = phi i64 [ %call36, %then32 ], [ 0, %else33 ], !dbg !391
  %cur = load i64, ptr %budget, align 8, !dbg !393
  %subaug = sub i64 %cur, 1, !dbg !393
  store i64 %subaug, ptr %budget, align 8, !dbg !393, !tbaa !10
  br label %while.cond, !dbg !393
}

declare i64 @Parser.parse_stmt(i64)

define i64 @Parser.parsed_decl_total(i64 %0) !dbg !394 {
entry:
  %self = alloca i64, align 8, !dbg !389
  store i64 %0, ptr %self, align 8, !dbg !389
  ret i64 0, !dbg !395
}

define i64 @Parser.final_decls_len(i64 %0) !dbg !396 {
entry:
  %self = alloca i64, align 8, !dbg !395
  store i64 %0, ptr %self, align 8, !dbg !395
  ret i64 0, !dbg !397
}

define internal i64 @read_config_file(i64 %0) !dbg !398 {
entry:
  %path = alloca i64, align 8, !dbg !397
  store i64 %0, ptr %path, align 8, !dbg !397
  %path1 = load i64, ptr %path, align 8, !dbg !404, !tbaa !10
  %call = call i64 @__libc_open(i64 %path1, i64 0, i64 0), !dbg !404
  %fd = alloca i64, align 8, !dbg !404
  store i64 %call, ptr %fd, align 8, !dbg !404
    #dbg_declare(ptr %fd, !400, !DIExpression(), !405)
  %lt = icmp slt i64 %call, 0, !dbg !404
  %lt.i64 = zext i1 %lt to i64, !dbg !404
  %cond = trunc i64 %lt.i64 to i1, !dbg !404
  br i1 %cond, label %then, label %else, !dbg !404

then:                                             ; preds = %entry
  %call2 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !404
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), !dbg !406

else:                                             ; preds = %entry
  br label %merge, !dbg !406

merge:                                            ; preds = %else
  %call3 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !407
  %size = alloca i64, align 8, !dbg !407
  store i64 %call3, ptr %size, align 8, !dbg !407
    #dbg_declare(ptr %size, !401, !DIExpression(), !408)
  %le = icmp sle i64 %call3, 0, !dbg !407
  %le.i64 = zext i1 %le to i64, !dbg !407
  %cond4 = trunc i64 %le.i64 to i1, !dbg !407
  br i1 %cond4, label %then5, label %else6, !dbg !407

then5:                                            ; preds = %merge
  %call8 = call i64 @__libc_close(i64 %call), !dbg !407
  %call9 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !407
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !409

else6:                                            ; preds = %merge
  br label %merge7, !dbg !409

merge7:                                           ; preds = %else6
  %call10 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !409
  %add = add i64 %call3, 1, !dbg !410
  %call11 = call i64 @__vela_page_alloc(i64 %add), !dbg !410
  %buf = alloca i64, align 8, !dbg !410
  store i64 %call11, ptr %buf, align 8, !dbg !410
    #dbg_declare(ptr %buf, !402, !DIExpression(), !411)
  %eq = icmp eq i64 %call11, 0, !dbg !410
  %eq.i64 = zext i1 %eq to i64, !dbg !410
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !410
  br i1 %cond12, label %then13, label %else14, !dbg !410

then13:                                           ; preds = %merge7
  %call16 = call i64 @__libc_close(i64 %call), !dbg !410
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !412

else14:                                           ; preds = %merge7
  br label %merge15, !dbg !412

merge15:                                          ; preds = %else14
  %call17 = call i64 @__libc_read(i64 %call, i64 %call11, i64 %call3), !dbg !413
  %n = alloca i64, align 8, !dbg !413
  store i64 %call17, ptr %n, align 8, !dbg !413
    #dbg_declare(ptr %n, !403, !DIExpression(), !414)
  %call18 = call i64 @__libc_close(i64 %call), !dbg !413
  %le19 = icmp sle i64 %call17, 0, !dbg !413
  %le.i6420 = zext i1 %le19 to i64, !dbg !413
  %cond21 = trunc i64 %le.i6420 to i1, !dbg !413
  br i1 %cond21, label %then22, label %else23, !dbg !413

then22:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), !dbg !415

else23:                                           ; preds = %merge15
  br label %merge24, !dbg !415

merge24:                                          ; preds = %else23
  %call25 = call i64 @__vela_raw_cstr(i64 %call11), !dbg !416
  ret i64 %call25, !dbg !416
}

define internal i64 @parse_velaconfig(i64 %0, i64 %1) !dbg !299 {
entry:
  %content = alloca i64, align 8, !dbg !416
  store i64 %0, ptr %content, align 8, !dbg !416
  %features = alloca i64, align 8, !dbg !416
  store i64 %1, ptr %features, align 8, !dbg !416
  %content1 = load i64, ptr %content, align 8, !dbg !417, !tbaa !10
  %call = call i64 @strlen(i64 %content1), !dbg !417
  %len = alloca i64, align 8, !dbg !417
  store i64 %call, ptr %len, align 8, !dbg !417
    #dbg_declare(ptr %len, !301, !DIExpression(), !418)
  %in_features = alloca i64, align 8, !dbg !419
  store i64 0, ptr %in_features, align 8, !dbg !419, !tbaa !10
    #dbg_declare(ptr %in_features, !302, !DIExpression(), !420)
  %pos = alloca i64, align 8, !dbg !421
  store i64 0, ptr %pos, align 8, !dbg !421, !tbaa !10
    #dbg_declare(ptr %pos, !303, !DIExpression(), !422)
  br label %while.cond, !dbg !423

while.cond:                                       ; preds = %while.end317, %while.end109, %while.end47, %then33, %entry
  %pos2 = load i64, ptr %pos, align 8, !dbg !423, !tbaa !10
  %lt = icmp slt i64 %pos2, %call, !dbg !423
  %lt.i64 = zext i1 %lt to i64, !dbg !423
  %cond = trunc i64 %lt.i64 to i1, !dbg !423
  br i1 %cond, label %while.body, label %while.end, !dbg !423

while.body:                                       ; preds = %while.cond
  br label %while.cond3, !dbg !424

while.end:                                        ; preds = %then, %while.cond
  ret i64 0, !dbg !298

while.cond3:                                      ; preds = %while.body4, %while.body
  %pos6 = load i64, ptr %pos, align 8, !dbg !424, !tbaa !10
  %lt7 = icmp slt i64 %pos6, %call, !dbg !424
  %lt.i648 = zext i1 %lt7 to i64, !dbg !424
  %and.l = trunc i64 %lt.i648 to i1, !dbg !424
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !424

while.body4:                                      ; preds = %and.merge
  %pos18 = load i64, ptr %pos, align 8, !dbg !425, !tbaa !10
  %add = add i64 %pos18, 1, !dbg !425
  store i64 %add, ptr %pos, align 8, !dbg !425, !tbaa !10
  br label %while.cond3, !dbg !425

while.end5:                                       ; preds = %and.merge
  %pos19 = load i64, ptr %pos, align 8, !dbg !425, !tbaa !10
  %ge = icmp sge i64 %pos19, %call, !dbg !425
  %ge.i64 = zext i1 %ge to i64, !dbg !425
  %cond20 = trunc i64 %ge.i64 to i1, !dbg !425
  br i1 %cond20, label %then, label %else, !dbg !425

and.rhs:                                          ; preds = %while.cond3
  %content9 = load i64, ptr %content, align 8, !dbg !424, !tbaa !10
  %pos10 = load i64, ptr %pos, align 8, !dbg !424, !tbaa !10
  %call11 = call i64 @byte_at(i64 %content9, i64 %pos10), !dbg !424
  %eq = icmp eq i64 %call11, 32, !dbg !424
  %eq.i64 = zext i1 %eq to i64, !dbg !424
  %or.l = trunc i64 %eq.i64 to i1, !dbg !424
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !424

and.merge:                                        ; preds = %or.merge, %while.cond3
  %and = phi i64 [ 0, %while.cond3 ], [ %or, %or.merge ], !dbg !424
  %cond17 = trunc i64 %and to i1, !dbg !424
  br i1 %cond17, label %while.body4, label %while.end5, !dbg !424

or.rhs:                                           ; preds = %and.rhs
  %content12 = load i64, ptr %content, align 8, !dbg !424, !tbaa !10
  %pos13 = load i64, ptr %pos, align 8, !dbg !424, !tbaa !10
  %call14 = call i64 @byte_at(i64 %content12, i64 %pos13), !dbg !424
  %eq15 = icmp eq i64 %call14, 9, !dbg !424
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !424
  br label %or.merge, !dbg !424

or.merge:                                         ; preds = %or.rhs, %and.rhs
  %or = phi i64 [ 1, %and.rhs ], [ %eq.i6416, %or.rhs ], !dbg !424
  %and.r = trunc i64 %or to i1, !dbg !424
  br label %and.merge, !dbg !424

then:                                             ; preds = %while.end5
  br label %while.end, !dbg !426

else:                                             ; preds = %while.end5
  br label %merge, !dbg !426

merge:                                            ; preds = %else, %post.break
  %ifval = phi i64 [ 0, %post.break ], [ 0, %else ], !dbg !426
  %content21 = load i64, ptr %content, align 8, !dbg !427, !tbaa !10
  %pos22 = load i64, ptr %pos, align 8, !dbg !427, !tbaa !10
  %call23 = call i64 @byte_at(i64 %content21, i64 %pos22), !dbg !427
  %ch = alloca i64, align 8, !dbg !427
  store i64 %call23, ptr %ch, align 8, !dbg !427
    #dbg_declare(ptr %ch, !304, !DIExpression(), !428)
  %eq24 = icmp eq i64 %call23, 10, !dbg !427
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !427
  %or.l26 = trunc i64 %eq.i6425 to i1, !dbg !427
  br i1 %or.l26, label %or.merge28, label %or.rhs27, !dbg !427

post.break:                                       ; No predecessors!
  br label %merge, !dbg !426

or.rhs27:                                         ; preds = %merge
  %eq29 = icmp eq i64 %call23, 13, !dbg !427
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !427
  br label %or.merge28, !dbg !427

or.merge28:                                       ; preds = %or.rhs27, %merge
  %or31 = phi i64 [ 1, %merge ], [ %eq.i6430, %or.rhs27 ], !dbg !427
  %cond32 = trunc i64 %or31 to i1, !dbg !427
  br i1 %cond32, label %then33, label %else34, !dbg !427

then33:                                           ; preds = %or.merge28
  %pos36 = load i64, ptr %pos, align 8, !dbg !429, !tbaa !10
  %add37 = add i64 %pos36, 1, !dbg !429
  store i64 %add37, ptr %pos, align 8, !dbg !429, !tbaa !10
  br label %while.cond, !dbg !430

else34:                                           ; preds = %or.merge28
  br label %merge35, !dbg !430

merge35:                                          ; preds = %else34, %post.cont
  %ifval38 = phi i64 [ 0, %post.cont ], [ 0, %else34 ], !dbg !430
  %eq39 = icmp eq i64 %call23, 35, !dbg !430
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !430
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !430
  br i1 %cond41, label %then42, label %else43, !dbg !430

post.cont:                                        ; No predecessors!
  br label %merge35, !dbg !430

then42:                                           ; preds = %merge35
  br label %while.cond45, !dbg !431

else43:                                           ; preds = %merge35
  br label %merge44, !dbg !432

merge44:                                          ; preds = %else43, %post.cont62
  %ifval63 = phi i64 [ 0, %post.cont62 ], [ 0, %else43 ], !dbg !432
  %eq64 = icmp eq i64 %call23, 91, !dbg !432
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !432
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !432
  br i1 %cond66, label %then67, label %else68, !dbg !432

while.cond45:                                     ; preds = %while.body46, %then42
  %pos48 = load i64, ptr %pos, align 8, !dbg !431, !tbaa !10
  %lt49 = icmp slt i64 %pos48, %call, !dbg !431
  %lt.i6450 = zext i1 %lt49 to i64, !dbg !431
  %and.l51 = trunc i64 %lt.i6450 to i1, !dbg !431
  br i1 %and.l51, label %and.rhs52, label %and.merge53, !dbg !431

while.body46:                                     ; preds = %and.merge53
  %pos60 = load i64, ptr %pos, align 8, !dbg !433, !tbaa !10
  %add61 = add i64 %pos60, 1, !dbg !433
  store i64 %add61, ptr %pos, align 8, !dbg !433, !tbaa !10
  br label %while.cond45, !dbg !433

while.end47:                                      ; preds = %and.merge53
  br label %while.cond, !dbg !432

and.rhs52:                                        ; preds = %while.cond45
  %content54 = load i64, ptr %content, align 8, !dbg !431, !tbaa !10
  %pos55 = load i64, ptr %pos, align 8, !dbg !431, !tbaa !10
  %call56 = call i64 @byte_at(i64 %content54, i64 %pos55), !dbg !431
  %ne = icmp ne i64 %call56, 10, !dbg !431
  %ne.i64 = zext i1 %ne to i64, !dbg !431
  %and.r57 = trunc i64 %ne.i64 to i1, !dbg !431
  br label %and.merge53, !dbg !431

and.merge53:                                      ; preds = %and.rhs52, %while.cond45
  %and58 = phi i64 [ 0, %while.cond45 ], [ %ne.i64, %and.rhs52 ], !dbg !431
  %cond59 = trunc i64 %and58 to i1, !dbg !431
  br i1 %cond59, label %while.body46, label %while.end47, !dbg !431

post.cont62:                                      ; No predecessors!
  br label %merge44, !dbg !432

then67:                                           ; preds = %merge44
  %end = alloca i64, align 8, !dbg !434
  %pos70 = load i64, ptr %pos, align 8, !dbg !434, !tbaa !10
  %add71 = add i64 %pos70, 1, !dbg !434
  store i64 %add71, ptr %end, align 8, !dbg !434, !tbaa !10
    #dbg_declare(ptr %end, !305, !DIExpression(), !435)
  br label %while.cond72, !dbg !436

else68:                                           ; preds = %merge44
  br label %merge69, !dbg !437

merge69:                                          ; preds = %else68, %post.cont126
  %ifval127 = phi i64 [ 0, %post.cont126 ], [ 0, %else68 ], !dbg !437
  %in_features128 = load i64, ptr %in_features, align 8, !dbg !437, !tbaa !10
  %cond129 = trunc i64 %in_features128 to i1, !dbg !437
  br i1 %cond129, label %then130, label %else131, !dbg !437

while.cond72:                                     ; preds = %while.body73, %then67
  %end75 = load i64, ptr %end, align 8, !dbg !436, !tbaa !10
  %lt76 = icmp slt i64 %end75, %call, !dbg !436
  %lt.i6477 = zext i1 %lt76 to i64, !dbg !436
  %and.l78 = trunc i64 %lt.i6477 to i1, !dbg !436
  br i1 %and.l78, label %and.rhs79, label %and.merge80, !dbg !436

while.body73:                                     ; preds = %and.merge80
  %end89 = load i64, ptr %end, align 8, !dbg !438, !tbaa !10
  %add90 = add i64 %end89, 1, !dbg !438
  store i64 %add90, ptr %end, align 8, !dbg !438, !tbaa !10
  br label %while.cond72, !dbg !438

while.end74:                                      ; preds = %and.merge80
  %end91 = load i64, ptr %end, align 8, !dbg !438, !tbaa !10
  %lt92 = icmp slt i64 %end91, %call, !dbg !438
  %lt.i6493 = zext i1 %lt92 to i64, !dbg !438
  %cond94 = trunc i64 %lt.i6493 to i1, !dbg !438
  br i1 %cond94, label %then95, label %else96, !dbg !438

and.rhs79:                                        ; preds = %while.cond72
  %content81 = load i64, ptr %content, align 8, !dbg !436, !tbaa !10
  %end82 = load i64, ptr %end, align 8, !dbg !436, !tbaa !10
  %call83 = call i64 @byte_at(i64 %content81, i64 %end82), !dbg !436
  %ne84 = icmp ne i64 %call83, 93, !dbg !436
  %ne.i6485 = zext i1 %ne84 to i64, !dbg !436
  %and.r86 = trunc i64 %ne.i6485 to i1, !dbg !436
  br label %and.merge80, !dbg !436

and.merge80:                                      ; preds = %and.rhs79, %while.cond72
  %and87 = phi i64 [ 0, %while.cond72 ], [ %ne.i6485, %and.rhs79 ], !dbg !436
  %cond88 = trunc i64 %and87 to i1, !dbg !436
  br i1 %cond88, label %while.body73, label %while.end74, !dbg !436

then95:                                           ; preds = %while.end74
  %content98 = load i64, ptr %content, align 8, !dbg !439, !tbaa !10
  %pos99 = load i64, ptr %pos, align 8, !dbg !439, !tbaa !10
  %add100 = add i64 %pos99, 1, !dbg !439
  %end101 = load i64, ptr %end, align 8, !dbg !439, !tbaa !10
  %call102 = call i64 @slice(i64 %content98, i64 %add100, i64 %end101), !dbg !439
  %section = alloca i64, align 8, !dbg !439
  store i64 %call102, ptr %section, align 8, !dbg !439
    #dbg_declare(ptr %section, !306, !DIExpression(), !440)
  %call103 = call i64 @str_eq(i64 %call102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !441
  %eq104 = icmp eq i64 %call103, 1, !dbg !441
  %eq.i64105 = zext i1 %eq104 to i64, !dbg !441
  store i64 %eq.i64105, ptr %in_features, align 8, !dbg !441, !tbaa !10
  br label %merge97, !dbg !441

else96:                                           ; preds = %while.end74
  br label %merge97, !dbg !441

merge97:                                          ; preds = %else96, %then95
  %ifval106 = phi i64 [ %eq.i64105, %then95 ], [ 0, %else96 ], !dbg !441
  br label %while.cond107, !dbg !442

while.cond107:                                    ; preds = %while.body108, %merge97
  %pos110 = load i64, ptr %pos, align 8, !dbg !442, !tbaa !10
  %lt111 = icmp slt i64 %pos110, %call, !dbg !442
  %lt.i64112 = zext i1 %lt111 to i64, !dbg !442
  %and.l113 = trunc i64 %lt.i64112 to i1, !dbg !442
  br i1 %and.l113, label %and.rhs114, label %and.merge115, !dbg !442

while.body108:                                    ; preds = %and.merge115
  %pos124 = load i64, ptr %pos, align 8, !dbg !443, !tbaa !10
  %add125 = add i64 %pos124, 1, !dbg !443
  store i64 %add125, ptr %pos, align 8, !dbg !443, !tbaa !10
  br label %while.cond107, !dbg !443

while.end109:                                     ; preds = %and.merge115
  br label %while.cond, !dbg !437

and.rhs114:                                       ; preds = %while.cond107
  %content116 = load i64, ptr %content, align 8, !dbg !442, !tbaa !10
  %pos117 = load i64, ptr %pos, align 8, !dbg !442, !tbaa !10
  %call118 = call i64 @byte_at(i64 %content116, i64 %pos117), !dbg !442
  %ne119 = icmp ne i64 %call118, 10, !dbg !442
  %ne.i64120 = zext i1 %ne119 to i64, !dbg !442
  %and.r121 = trunc i64 %ne.i64120 to i1, !dbg !442
  br label %and.merge115, !dbg !442

and.merge115:                                     ; preds = %and.rhs114, %while.cond107
  %and122 = phi i64 [ 0, %while.cond107 ], [ %ne.i64120, %and.rhs114 ], !dbg !442
  %cond123 = trunc i64 %and122 to i1, !dbg !442
  br i1 %cond123, label %while.body108, label %while.end109, !dbg !442

post.cont126:                                     ; No predecessors!
  br label %merge69, !dbg !437

then130:                                          ; preds = %merge69
  %key_start = alloca i64, align 8, !dbg !444
  %pos133 = load i64, ptr %pos, align 8, !dbg !444, !tbaa !10
  store i64 %pos133, ptr %key_start, align 8, !dbg !444, !tbaa !10
    #dbg_declare(ptr %key_start, !307, !DIExpression(), !445)
  br label %while.cond134, !dbg !446

else131:                                          ; preds = %merge69
  br label %merge132, !dbg !447

merge132:                                         ; preds = %else131, %merge294
  %ifval314 = phi i64 [ %ifval313, %merge294 ], [ 0, %else131 ], !dbg !447
  br label %while.cond315, !dbg !448

while.cond134:                                    ; preds = %merge161, %then130
  %pos137 = load i64, ptr %pos, align 8, !dbg !446, !tbaa !10
  %lt138 = icmp slt i64 %pos137, %call, !dbg !446
  %lt.i64139 = zext i1 %lt138 to i64, !dbg !446
  %cond140 = trunc i64 %lt.i64139 to i1, !dbg !446
  br i1 %cond140, label %while.body135, label %while.end136, !dbg !446

while.body135:                                    ; preds = %while.cond134
  %content141 = load i64, ptr %content, align 8, !dbg !449, !tbaa !10
  %pos142 = load i64, ptr %pos, align 8, !dbg !449, !tbaa !10
  %call143 = call i64 @byte_at(i64 %content141, i64 %pos142), !dbg !449
  %b = alloca i64, align 8, !dbg !449
  store i64 %call143, ptr %b, align 8, !dbg !449
    #dbg_declare(ptr %b, !308, !DIExpression(), !450)
  %eq144 = icmp eq i64 %call143, 32, !dbg !449
  %eq.i64145 = zext i1 %eq144 to i64, !dbg !449
  %or.l146 = trunc i64 %eq.i64145 to i1, !dbg !449
  br i1 %or.l146, label %or.merge148, label %or.rhs147, !dbg !449

while.end136:                                     ; preds = %then159, %while.cond134
  %content166 = load i64, ptr %content, align 8, !dbg !451, !tbaa !10
  %key_start167 = load i64, ptr %key_start, align 8, !dbg !451, !tbaa !10
  %pos168 = load i64, ptr %pos, align 8, !dbg !451, !tbaa !10
  %call169 = call i64 @slice(i64 %content166, i64 %key_start167, i64 %pos168), !dbg !451
  %key = alloca i64, align 8, !dbg !451
  store i64 %call169, ptr %key, align 8, !dbg !451
    #dbg_declare(ptr %key, !309, !DIExpression(), !452)
  br label %while.cond170, !dbg !453

or.rhs147:                                        ; preds = %while.body135
  %eq149 = icmp eq i64 %call143, 9, !dbg !449
  %eq.i64150 = zext i1 %eq149 to i64, !dbg !449
  br label %or.merge148, !dbg !449

or.merge148:                                      ; preds = %or.rhs147, %while.body135
  %or151 = phi i64 [ 1, %while.body135 ], [ %eq.i64150, %or.rhs147 ], !dbg !449
  %or.l152 = trunc i64 %or151 to i1, !dbg !449
  br i1 %or.l152, label %or.merge154, label %or.rhs153, !dbg !449

or.rhs153:                                        ; preds = %or.merge148
  %eq155 = icmp eq i64 %call143, 61, !dbg !449
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !449
  br label %or.merge154, !dbg !449

or.merge154:                                      ; preds = %or.rhs153, %or.merge148
  %or157 = phi i64 [ 1, %or.merge148 ], [ %eq.i64156, %or.rhs153 ], !dbg !449
  %cond158 = trunc i64 %or157 to i1, !dbg !449
  br i1 %cond158, label %then159, label %else160, !dbg !449

then159:                                          ; preds = %or.merge154
  br label %while.end136, !dbg !454

else160:                                          ; preds = %or.merge154
  br label %merge161, !dbg !454

merge161:                                         ; preds = %else160, %post.break162
  %ifval163 = phi i64 [ 0, %post.break162 ], [ 0, %else160 ], !dbg !454
  %pos164 = load i64, ptr %pos, align 8, !dbg !455, !tbaa !10
  %add165 = add i64 %pos164, 1, !dbg !455
  store i64 %add165, ptr %pos, align 8, !dbg !455, !tbaa !10
  br label %while.cond134, !dbg !455

post.break162:                                    ; No predecessors!
  br label %merge161, !dbg !454

while.cond170:                                    ; preds = %while.body171, %while.end136
  %pos173 = load i64, ptr %pos, align 8, !dbg !453, !tbaa !10
  %lt174 = icmp slt i64 %pos173, %call, !dbg !453
  %lt.i64175 = zext i1 %lt174 to i64, !dbg !453
  %and.l176 = trunc i64 %lt.i64175 to i1, !dbg !453
  br i1 %and.l176, label %and.rhs177, label %and.merge178, !dbg !453

while.body171:                                    ; preds = %and.merge178
  %pos196 = load i64, ptr %pos, align 8, !dbg !456, !tbaa !10
  %add197 = add i64 %pos196, 1, !dbg !456
  store i64 %add197, ptr %pos, align 8, !dbg !456, !tbaa !10
  br label %while.cond170, !dbg !456

while.end172:                                     ; preds = %and.merge178
  %pos198 = load i64, ptr %pos, align 8, !dbg !456, !tbaa !10
  %lt199 = icmp slt i64 %pos198, %call, !dbg !456
  %lt.i64200 = zext i1 %lt199 to i64, !dbg !456
  %and.l201 = trunc i64 %lt.i64200 to i1, !dbg !456
  br i1 %and.l201, label %and.rhs202, label %and.merge203, !dbg !456

and.rhs177:                                       ; preds = %while.cond170
  %content179 = load i64, ptr %content, align 8, !dbg !453, !tbaa !10
  %pos180 = load i64, ptr %pos, align 8, !dbg !453, !tbaa !10
  %call181 = call i64 @byte_at(i64 %content179, i64 %pos180), !dbg !453
  %eq182 = icmp eq i64 %call181, 32, !dbg !453
  %eq.i64183 = zext i1 %eq182 to i64, !dbg !453
  %or.l184 = trunc i64 %eq.i64183 to i1, !dbg !453
  br i1 %or.l184, label %or.merge186, label %or.rhs185, !dbg !453

and.merge178:                                     ; preds = %or.merge186, %while.cond170
  %and194 = phi i64 [ 0, %while.cond170 ], [ %or192, %or.merge186 ], !dbg !453
  %cond195 = trunc i64 %and194 to i1, !dbg !453
  br i1 %cond195, label %while.body171, label %while.end172, !dbg !453

or.rhs185:                                        ; preds = %and.rhs177
  %content187 = load i64, ptr %content, align 8, !dbg !453, !tbaa !10
  %pos188 = load i64, ptr %pos, align 8, !dbg !453, !tbaa !10
  %call189 = call i64 @byte_at(i64 %content187, i64 %pos188), !dbg !453
  %eq190 = icmp eq i64 %call189, 9, !dbg !453
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !453
  br label %or.merge186, !dbg !453

or.merge186:                                      ; preds = %or.rhs185, %and.rhs177
  %or192 = phi i64 [ 1, %and.rhs177 ], [ %eq.i64191, %or.rhs185 ], !dbg !453
  %and.r193 = trunc i64 %or192 to i1, !dbg !453
  br label %and.merge178, !dbg !453

and.rhs202:                                       ; preds = %while.end172
  %content204 = load i64, ptr %content, align 8, !dbg !456, !tbaa !10
  %pos205 = load i64, ptr %pos, align 8, !dbg !456, !tbaa !10
  %call206 = call i64 @byte_at(i64 %content204, i64 %pos205), !dbg !456
  %eq207 = icmp eq i64 %call206, 61, !dbg !456
  %eq.i64208 = zext i1 %eq207 to i64, !dbg !456
  %and.r209 = trunc i64 %eq.i64208 to i1, !dbg !456
  br label %and.merge203, !dbg !456

and.merge203:                                     ; preds = %and.rhs202, %while.end172
  %and210 = phi i64 [ 0, %while.end172 ], [ %eq.i64208, %and.rhs202 ], !dbg !456
  %cond211 = trunc i64 %and210 to i1, !dbg !456
  br i1 %cond211, label %then212, label %else213, !dbg !456

then212:                                          ; preds = %and.merge203
  %pos215 = load i64, ptr %pos, align 8, !dbg !457, !tbaa !10
  %add216 = add i64 %pos215, 1, !dbg !457
  store i64 %add216, ptr %pos, align 8, !dbg !457, !tbaa !10
  br label %merge214, !dbg !457

else213:                                          ; preds = %and.merge203
  br label %merge214, !dbg !457

merge214:                                         ; preds = %else213, %then212
  %ifval217 = phi i64 [ %add216, %then212 ], [ 0, %else213 ], !dbg !457
  br label %while.cond218, !dbg !458

while.cond218:                                    ; preds = %while.body219, %merge214
  %pos221 = load i64, ptr %pos, align 8, !dbg !458, !tbaa !10
  %lt222 = icmp slt i64 %pos221, %call, !dbg !458
  %lt.i64223 = zext i1 %lt222 to i64, !dbg !458
  %and.l224 = trunc i64 %lt.i64223 to i1, !dbg !458
  br i1 %and.l224, label %and.rhs225, label %and.merge226, !dbg !458

while.body219:                                    ; preds = %and.merge226
  %pos244 = load i64, ptr %pos, align 8, !dbg !459, !tbaa !10
  %add245 = add i64 %pos244, 1, !dbg !459
  store i64 %add245, ptr %pos, align 8, !dbg !459, !tbaa !10
  br label %while.cond218, !dbg !459

while.end220:                                     ; preds = %and.merge226
  %val_start = alloca i64, align 8, !dbg !460
  %pos246 = load i64, ptr %pos, align 8, !dbg !460, !tbaa !10
  store i64 %pos246, ptr %val_start, align 8, !dbg !460, !tbaa !10
    #dbg_declare(ptr %val_start, !310, !DIExpression(), !461)
  br label %while.cond247, !dbg !462

and.rhs225:                                       ; preds = %while.cond218
  %content227 = load i64, ptr %content, align 8, !dbg !458, !tbaa !10
  %pos228 = load i64, ptr %pos, align 8, !dbg !458, !tbaa !10
  %call229 = call i64 @byte_at(i64 %content227, i64 %pos228), !dbg !458
  %eq230 = icmp eq i64 %call229, 32, !dbg !458
  %eq.i64231 = zext i1 %eq230 to i64, !dbg !458
  %or.l232 = trunc i64 %eq.i64231 to i1, !dbg !458
  br i1 %or.l232, label %or.merge234, label %or.rhs233, !dbg !458

and.merge226:                                     ; preds = %or.merge234, %while.cond218
  %and242 = phi i64 [ 0, %while.cond218 ], [ %or240, %or.merge234 ], !dbg !458
  %cond243 = trunc i64 %and242 to i1, !dbg !458
  br i1 %cond243, label %while.body219, label %while.end220, !dbg !458

or.rhs233:                                        ; preds = %and.rhs225
  %content235 = load i64, ptr %content, align 8, !dbg !458, !tbaa !10
  %pos236 = load i64, ptr %pos, align 8, !dbg !458, !tbaa !10
  %call237 = call i64 @byte_at(i64 %content235, i64 %pos236), !dbg !458
  %eq238 = icmp eq i64 %call237, 9, !dbg !458
  %eq.i64239 = zext i1 %eq238 to i64, !dbg !458
  br label %or.merge234, !dbg !458

or.merge234:                                      ; preds = %or.rhs233, %and.rhs225
  %or240 = phi i64 [ 1, %and.rhs225 ], [ %eq.i64239, %or.rhs233 ], !dbg !458
  %and.r241 = trunc i64 %or240 to i1, !dbg !458
  br label %and.merge226, !dbg !458

while.cond247:                                    ; preds = %merge281, %while.end220
  %pos250 = load i64, ptr %pos, align 8, !dbg !462, !tbaa !10
  %lt251 = icmp slt i64 %pos250, %call, !dbg !462
  %lt.i64252 = zext i1 %lt251 to i64, !dbg !462
  %cond253 = trunc i64 %lt.i64252 to i1, !dbg !462
  br i1 %cond253, label %while.body248, label %while.end249, !dbg !462

while.body248:                                    ; preds = %while.cond247
  %content254 = load i64, ptr %content, align 8, !dbg !463, !tbaa !10
  %pos255 = load i64, ptr %pos, align 8, !dbg !463, !tbaa !10
  %call256 = call i64 @byte_at(i64 %content254, i64 %pos255), !dbg !463
  %b257 = alloca i64, align 8, !dbg !463
  store i64 %call256, ptr %b257, align 8, !dbg !463
    #dbg_declare(ptr %b257, !311, !DIExpression(), !464)
  %eq258 = icmp eq i64 %call256, 10, !dbg !463
  %eq.i64259 = zext i1 %eq258 to i64, !dbg !463
  %or.l260 = trunc i64 %eq.i64259 to i1, !dbg !463
  br i1 %or.l260, label %or.merge262, label %or.rhs261, !dbg !463

while.end249:                                     ; preds = %then279, %while.cond247
  %content286 = load i64, ptr %content, align 8, !dbg !447, !tbaa !10
  %val_start287 = load i64, ptr %val_start, align 8, !dbg !447, !tbaa !10
  %pos288 = load i64, ptr %pos, align 8, !dbg !447, !tbaa !10
  %call289 = call i64 @slice(i64 %content286, i64 %val_start287, i64 %pos288), !dbg !447
  %val = alloca i64, align 8, !dbg !447
  store i64 %call289, ptr %val, align 8, !dbg !447
    #dbg_declare(ptr %val, !312, !DIExpression(), !465)
  %call290 = call i64 @strlen(i64 %call169), !dbg !447
  %gt = icmp sgt i64 %call290, 0, !dbg !447
  %gt.i64 = zext i1 %gt to i64, !dbg !447
  %cond291 = trunc i64 %gt.i64 to i1, !dbg !447
  br i1 %cond291, label %then292, label %else293, !dbg !447

or.rhs261:                                        ; preds = %while.body248
  %eq263 = icmp eq i64 %call256, 13, !dbg !463
  %eq.i64264 = zext i1 %eq263 to i64, !dbg !463
  br label %or.merge262, !dbg !463

or.merge262:                                      ; preds = %or.rhs261, %while.body248
  %or265 = phi i64 [ 1, %while.body248 ], [ %eq.i64264, %or.rhs261 ], !dbg !463
  %or.l266 = trunc i64 %or265 to i1, !dbg !463
  br i1 %or.l266, label %or.merge268, label %or.rhs267, !dbg !463

or.rhs267:                                        ; preds = %or.merge262
  %eq269 = icmp eq i64 %call256, 32, !dbg !463
  %eq.i64270 = zext i1 %eq269 to i64, !dbg !463
  br label %or.merge268, !dbg !463

or.merge268:                                      ; preds = %or.rhs267, %or.merge262
  %or271 = phi i64 [ 1, %or.merge262 ], [ %eq.i64270, %or.rhs267 ], !dbg !463
  %or.l272 = trunc i64 %or271 to i1, !dbg !463
  br i1 %or.l272, label %or.merge274, label %or.rhs273, !dbg !463

or.rhs273:                                        ; preds = %or.merge268
  %eq275 = icmp eq i64 %call256, 9, !dbg !463
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !463
  br label %or.merge274, !dbg !463

or.merge274:                                      ; preds = %or.rhs273, %or.merge268
  %or277 = phi i64 [ 1, %or.merge268 ], [ %eq.i64276, %or.rhs273 ], !dbg !463
  %cond278 = trunc i64 %or277 to i1, !dbg !463
  br i1 %cond278, label %then279, label %else280, !dbg !463

then279:                                          ; preds = %or.merge274
  br label %while.end249, !dbg !466

else280:                                          ; preds = %or.merge274
  br label %merge281, !dbg !466

merge281:                                         ; preds = %else280, %post.break282
  %ifval283 = phi i64 [ 0, %post.break282 ], [ 0, %else280 ], !dbg !466
  %pos284 = load i64, ptr %pos, align 8, !dbg !467, !tbaa !10
  %add285 = add i64 %pos284, 1, !dbg !467
  store i64 %add285, ptr %pos, align 8, !dbg !467, !tbaa !10
  br label %while.cond247, !dbg !467

post.break282:                                    ; No predecessors!
  br label %merge281, !dbg !466

then292:                                          ; preds = %while.end249
  %call295 = call i64 @str_eq(i64 %call289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !447
  %eq296 = icmp eq i64 %call295, 1, !dbg !447
  %eq.i64297 = zext i1 %eq296 to i64, !dbg !447
  %cond298 = trunc i64 %eq.i64297 to i1, !dbg !447
  br i1 %cond298, label %then299, label %else300, !dbg !447

else293:                                          ; preds = %while.end249
  br label %merge294, !dbg !447

merge294:                                         ; preds = %else293, %merge301
  %ifval313 = phi i64 [ %ifval312, %merge301 ], [ 0, %else293 ], !dbg !447
  br label %merge132, !dbg !447

then299:                                          ; preds = %then292
  %features302 = load i64, ptr %features, align 8, !dbg !447, !tbaa !10
  %2 = call i64 @__typed_map_set_1(i64 %features302, i64 %call169, i64 1), !dbg !447
  br label %merge301, !dbg !447

else300:                                          ; preds = %then292
  %call303 = call i64 @str_eq(i64 %call289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !447
  %eq304 = icmp eq i64 %call303, 1, !dbg !447
  %eq.i64305 = zext i1 %eq304 to i64, !dbg !447
  %cond306 = trunc i64 %eq.i64305 to i1, !dbg !447
  br i1 %cond306, label %then307, label %else308, !dbg !447

merge301:                                         ; preds = %merge309, %then299
  %ifval312 = phi i64 [ %2, %then299 ], [ %ifval311, %merge309 ], !dbg !447
  br label %merge294, !dbg !447

then307:                                          ; preds = %else300
  %features310 = load i64, ptr %features, align 8, !dbg !447, !tbaa !10
  %3 = call i64 @__typed_map_set_1(i64 %features310, i64 %call169, i64 0), !dbg !447
  br label %merge309, !dbg !447

else308:                                          ; preds = %else300
  br label %merge309, !dbg !447

merge309:                                         ; preds = %else308, %then307
  %ifval311 = phi i64 [ %3, %then307 ], [ 0, %else308 ], !dbg !447
  br label %merge301, !dbg !447

while.cond315:                                    ; preds = %while.body316, %merge132
  %pos318 = load i64, ptr %pos, align 8, !dbg !448, !tbaa !10
  %lt319 = icmp slt i64 %pos318, %call, !dbg !448
  %lt.i64320 = zext i1 %lt319 to i64, !dbg !448
  %and.l321 = trunc i64 %lt.i64320 to i1, !dbg !448
  br i1 %and.l321, label %and.rhs322, label %and.merge323, !dbg !448

while.body316:                                    ; preds = %and.merge323
  %pos332 = load i64, ptr %pos, align 8, !dbg !298, !tbaa !10
  %add333 = add i64 %pos332, 1, !dbg !298
  store i64 %add333, ptr %pos, align 8, !dbg !298, !tbaa !10
  br label %while.cond315, !dbg !298

while.end317:                                     ; preds = %and.merge323
  br label %while.cond, !dbg !298

and.rhs322:                                       ; preds = %while.cond315
  %content324 = load i64, ptr %content, align 8, !dbg !448, !tbaa !10
  %pos325 = load i64, ptr %pos, align 8, !dbg !448, !tbaa !10
  %call326 = call i64 @byte_at(i64 %content324, i64 %pos325), !dbg !448
  %ne327 = icmp ne i64 %call326, 10, !dbg !448
  %ne.i64328 = zext i1 %ne327 to i64, !dbg !448
  %and.r329 = trunc i64 %ne.i64328 to i1, !dbg !448
  br label %and.merge323, !dbg !448

and.merge323:                                     ; preds = %and.rhs322, %while.cond315
  %and330 = phi i64 [ 0, %while.cond315 ], [ %ne.i64328, %and.rhs322 ], !dbg !448
  %cond331 = trunc i64 %and330 to i1, !dbg !448
  br i1 %cond331, label %while.body316, label %while.end317, !dbg !448
}

declare i64 @slice(i64, i64, i64)

declare i64 @__typed_map_set_1(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/parser/parser.vl", directory: ".")
!2 = distinct !DISubprogram(name: "Parser.new", linkageName: "Parser.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "lex", scope: !2, file: !1, line: 43, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "tokens", scope: !2, file: !1, line: 44, type: !7)
!9 = !DILocation(line: 43, column: 9, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 43, scope: !2)
!15 = !DILocation(line: 44, column: 9, scope: !2)
!16 = !DILocation(line: 44, scope: !2)
!17 = !DILocation(line: 45, column: 9, scope: !2)
!18 = distinct !DISubprogram(name: "Parser.cur", linkageName: "Parser.cur", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 60, column: 13, scope: !18)
!20 = !DILocation(line: 62, column: 9, scope: !18)
!21 = distinct !DISubprogram(name: "Parser.cur_kind", linkageName: "Parser.cur_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 66, column: 9, scope: !21)
!23 = distinct !DISubprogram(name: "Parser.cur_pos", linkageName: "Parser.cur_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 70, column: 9, scope: !23)
!25 = distinct !DISubprogram(name: "Parser.peek", linkageName: "Parser.peek", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28}
!27 = !DILocalVariable(name: "p", scope: !25, file: !1, line: 74, type: !7)
!28 = !DILocalVariable(name: "t", scope: !25, file: !1, line: 76, type: !7)
!29 = !DILocation(line: 74, column: 9, scope: !25)
!30 = !DILocation(line: 74, scope: !25)
!31 = !DILocation(line: 75, column: 9, scope: !25)
!32 = !DILocation(line: 76, column: 13, scope: !25)
!33 = !DILocation(line: 76, scope: !25)
!34 = !DILocation(line: 82, column: 9, scope: !25)
!35 = !DILocation(line: 78, column: 17, scope: !25)
!36 = !DILocation(line: 80, column: 15, scope: !25)
!37 = distinct !DISubprogram(name: "Parser.advance", linkageName: "Parser.advance", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "t", scope: !37, file: !1, line: 86, type: !7)
!40 = !DILocation(line: 86, column: 9, scope: !37)
!41 = !DILocation(line: 86, scope: !37)
!42 = !DILocation(line: 88, column: 22, scope: !37)
!43 = !DILocation(line: 90, column: 20, scope: !37)
!44 = !DILocation(line: 91, column: 9, scope: !37)
!45 = distinct !DISubprogram(name: "Parser.advance_pos", linkageName: "Parser.advance_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!46 = !DILocation(line: 95, column: 9, scope: !45)
!47 = distinct !DISubprogram(name: "Parser.advance_lexeme", linkageName: "Parser.advance_lexeme", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 99, column: 9, scope: !47)
!49 = distinct !DISubprogram(name: "Parser.check", linkageName: "Parser.check", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!50 = !DILocation(line: 103, column: 9, scope: !49)
!51 = distinct !DISubprogram(name: "Parser.is_effect_ident", linkageName: "Parser.is_effect_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69}
!53 = !DILocalVariable(name: "lex", scope: !51, file: !1, line: 109, type: !7)
!54 = !DILocalVariable(name: "len", scope: !51, file: !1, line: 110, type: !7)
!55 = !DILocalVariable(name: "c0", scope: !51, file: !1, line: 112, type: !7)
!56 = !DILocalVariable(name: "c1", scope: !51, file: !1, line: 113, type: !7)
!57 = !DILocalVariable(name: "c0", scope: !51, file: !1, line: 117, type: !7)
!58 = !DILocalVariable(name: "c1", scope: !51, file: !1, line: 118, type: !7)
!59 = !DILocalVariable(name: "c2", scope: !51, file: !1, line: 119, type: !7)
!60 = !DILocalVariable(name: "c3", scope: !51, file: !1, line: 120, type: !7)
!61 = !DILocalVariable(name: "c4", scope: !51, file: !1, line: 121, type: !7)
!62 = !DILocalVariable(name: "c0", scope: !51, file: !1, line: 126, type: !7)
!63 = !DILocalVariable(name: "c1", scope: !51, file: !1, line: 127, type: !7)
!64 = !DILocalVariable(name: "c2", scope: !51, file: !1, line: 128, type: !7)
!65 = !DILocalVariable(name: "c3", scope: !51, file: !1, line: 129, type: !7)
!66 = !DILocalVariable(name: "c4", scope: !51, file: !1, line: 130, type: !7)
!67 = !DILocalVariable(name: "c5", scope: !51, file: !1, line: 131, type: !7)
!68 = !DILocalVariable(name: "c6", scope: !51, file: !1, line: 132, type: !7)
!69 = !DILocalVariable(name: "c7", scope: !51, file: !1, line: 133, type: !7)
!70 = !DILocation(line: 108, column: 51, scope: !51)
!71 = !DILocation(line: 109, column: 9, scope: !51)
!72 = !DILocation(line: 109, scope: !51)
!73 = !DILocation(line: 110, column: 9, scope: !51)
!74 = !DILocation(line: 110, scope: !51)
!75 = !DILocation(line: 112, column: 13, scope: !51)
!76 = !DILocation(line: 112, scope: !51)
!77 = !DILocation(line: 113, column: 13, scope: !51)
!78 = !DILocation(line: 113, scope: !51)
!79 = !DILocation(line: 114, column: 42, scope: !51)
!80 = !DILocation(line: 117, column: 13, scope: !51)
!81 = !DILocation(line: 117, scope: !51)
!82 = !DILocation(line: 118, column: 13, scope: !51)
!83 = !DILocation(line: 118, scope: !51)
!84 = !DILocation(line: 119, column: 13, scope: !51)
!85 = !DILocation(line: 119, scope: !51)
!86 = !DILocation(line: 120, column: 13, scope: !51)
!87 = !DILocation(line: 120, scope: !51)
!88 = !DILocation(line: 121, column: 13, scope: !51)
!89 = !DILocation(line: 121, scope: !51)
!90 = !DILocation(line: 123, column: 84, scope: !51)
!91 = !DILocation(line: 122, column: 84, scope: !51)
!92 = !DILocation(line: 126, column: 13, scope: !51)
!93 = !DILocation(line: 126, scope: !51)
!94 = !DILocation(line: 127, column: 13, scope: !51)
!95 = !DILocation(line: 127, scope: !51)
!96 = !DILocation(line: 128, column: 13, scope: !51)
!97 = !DILocation(line: 128, scope: !51)
!98 = !DILocation(line: 129, column: 13, scope: !51)
!99 = !DILocation(line: 129, scope: !51)
!100 = !DILocation(line: 130, column: 13, scope: !51)
!101 = !DILocation(line: 130, scope: !51)
!102 = !DILocation(line: 131, column: 13, scope: !51)
!103 = !DILocation(line: 131, scope: !51)
!104 = !DILocation(line: 132, column: 13, scope: !51)
!105 = !DILocation(line: 132, scope: !51)
!106 = !DILocation(line: 133, column: 13, scope: !51)
!107 = !DILocation(line: 133, scope: !51)
!108 = !DILocation(line: 134, column: 126, scope: !51)
!109 = !DILocation(line: 136, column: 9, scope: !51)
!110 = distinct !DISubprogram(name: "Parser.expect", linkageName: "Parser.expect", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 141, column: 13, scope: !110)
!112 = !DILocation(line: 144, column: 9, scope: !110)
!113 = distinct !DISubprogram(name: "Parser.error", linkageName: "Parser.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !114)
!114 = !{!115, !116}
!115 = !DILocalVariable(name: "loc", scope: !113, file: !1, line: 180, type: !7)
!116 = !DILocalVariable(name: "formatted", scope: !113, file: !1, line: 181, type: !7)
!117 = !DILocation(line: 175, column: 9, scope: !118)
!118 = distinct !DISubprogram(name: "Parser.at_end", linkageName: "Parser.at_end", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 179, column: 25, scope: !113)
!120 = !DILocation(line: 180, column: 9, scope: !113)
!121 = !DILocation(line: 180, scope: !113)
!122 = !DILocation(line: 181, column: 9, scope: !113)
!123 = !DILocation(line: 181, scope: !113)
!124 = distinct !DISubprogram(name: "Parser.expect_pos", linkageName: "Parser.expect_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !125)
!125 = !{!126}
!126 = !DILocalVariable(name: "tok", scope: !124, file: !1, line: 148, type: !7)
!127 = !DILocation(line: 148, column: 9, scope: !124)
!128 = !DILocation(line: 148, scope: !124)
!129 = !DILocation(line: 149, column: 9, scope: !124)
!130 = distinct !DISubprogram(name: "Parser.expect_lexeme", linkageName: "Parser.expect_lexeme", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !131)
!131 = !{!132}
!132 = !DILocalVariable(name: "tok", scope: !130, file: !1, line: 153, type: !7)
!133 = !DILocation(line: 153, column: 9, scope: !130)
!134 = !DILocation(line: 153, scope: !130)
!135 = !DILocation(line: 154, column: 9, scope: !130)
!136 = distinct !DISubprogram(name: "Parser.skip_newlines", linkageName: "Parser.skip_newlines", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 158, column: 9, scope: !136)
!138 = distinct !DISubprogram(name: "Parser.expect_newline", linkageName: "Parser.expect_newline", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140}
!140 = !DILocalVariable(name: "tname", scope: !138, file: !1, line: 170, type: !7)
!141 = !DILocation(line: 168, column: 13, scope: !138)
!142 = !DILocation(line: 170, column: 9, scope: !138)
!143 = !DILocation(line: 170, scope: !138)
!144 = distinct !DISubprogram(name: "Parser.error_count", linkageName: "Parser.error_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 187, column: 9, scope: !144)
!146 = distinct !DISubprogram(name: "Parser.get_errors", linkageName: "Parser.get_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 191, column: 9, scope: !146)
!148 = distinct !DISubprogram(name: "Parser.token_count", linkageName: "Parser.token_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 195, column: 9, scope: !148)
!150 = distinct !DISubprogram(name: "Parser.pos_value", linkageName: "Parser.pos_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!151 = !DILocation(line: 199, column: 9, scope: !150)
!152 = distinct !DISubprogram(name: "Parser.filename_ref", linkageName: "Parser.filename_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 203, column: 9, scope: !152)
!154 = distinct !DISubprogram(name: "Parser.peek_kind", linkageName: "Parser.peek_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!155 = !DILocation(line: 207, column: 9, scope: !154)
!156 = distinct !DISubprogram(name: "Parser.parse_type_params", linkageName: "Parser.parse_type_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160, !161, !162, !163}
!158 = !DILocalVariable(name: "params", scope: !156, file: !1, line: 211, type: !7)
!159 = !DILocalVariable(name: "steps", scope: !156, file: !1, line: 216, type: !7)
!160 = !DILocalVariable(name: "name_pos", scope: !156, file: !1, line: 229, type: !7)
!161 = !DILocalVariable(name: "name", scope: !156, file: !1, line: 230, type: !7)
!162 = !DILocalVariable(name: "bounds", scope: !156, file: !1, line: 239, type: !7)
!163 = !DILocalVariable(name: "bound_steps", scope: !156, file: !1, line: 244, type: !7)
!164 = !DILocation(line: 211, column: 9, scope: !156)
!165 = !DILocation(line: 211, scope: !156)
!166 = !DILocation(line: 213, column: 13, scope: !156)
!167 = !DILocation(line: 216, column: 9, scope: !156)
!168 = !DILocation(line: 216, scope: !156)
!169 = !DILocation(line: 217, column: 9, scope: !156)
!170 = !DILocation(line: 253, column: 37, scope: !156)
!171 = !DILocation(line: 262, column: 9, scope: !156)
!172 = !DILocation(line: 220, column: 17, scope: !156)
!173 = !DILocation(line: 222, column: 19, scope: !156)
!174 = !DILocation(line: 226, column: 21, scope: !156)
!175 = !DILocation(line: 229, column: 13, scope: !156)
!176 = !DILocation(line: 229, scope: !156)
!177 = !DILocation(line: 230, column: 13, scope: !156)
!178 = !DILocation(line: 230, scope: !156)
!179 = !DILocation(line: 232, column: 22, scope: !156)
!180 = !DILocation(line: 239, column: 13, scope: !156)
!181 = !DILocation(line: 239, scope: !156)
!182 = !DILocation(line: 244, column: 21, scope: !156)
!183 = !DILocation(line: 244, scope: !156)
!184 = !DILocation(line: 245, column: 21, scope: !156)
!185 = !DILocation(line: 251, column: 29, scope: !156)
!186 = distinct !DISubprogram(name: "Parser.is_type_start_token", linkageName: "Parser.is_type_start_token", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!187 = !DILocation(line: 399, column: 9, scope: !188)
!188 = distinct !DISubprogram(name: "Parser.parse_params", linkageName: "Parser.parse_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193, !194, !195, !196}
!190 = !DILocalVariable(name: "params", scope: !188, file: !1, line: 316, type: !7)
!191 = !DILocalVariable(name: "param_steps", scope: !188, file: !1, line: 321, type: !7)
!192 = !DILocalVariable(name: "param_pos", scope: !188, file: !1, line: 341, type: !7)
!193 = !DILocalVariable(name: "self_type", scope: !188, file: !1, line: 344, type: !7)
!194 = !DILocalVariable(name: "name", scope: !188, file: !1, line: 373, type: !7)
!195 = !DILocalVariable(name: "typ", scope: !188, file: !1, line: 374, type: !7)
!196 = !DILocalVariable(name: "default_val", scope: !188, file: !1, line: 386, type: !7)
!197 = !DILocation(line: 403, column: 9, scope: !186)
!198 = distinct !DISubprogram(name: "Parser.parse_where_clauses", linkageName: "Parser.parse_where_clauses", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !199)
!199 = !{!200, !201, !202, !203, !204, !205}
!200 = !DILocalVariable(name: "clauses", scope: !198, file: !1, line: 266, type: !7)
!201 = !DILocalVariable(name: "steps", scope: !198, file: !1, line: 271, type: !7)
!202 = !DILocalVariable(name: "clause_pos", scope: !198, file: !1, line: 278, type: !7)
!203 = !DILocalVariable(name: "type_name", scope: !198, file: !1, line: 279, type: !7)
!204 = !DILocalVariable(name: "bounds", scope: !198, file: !1, line: 289, type: !7)
!205 = !DILocalVariable(name: "bound_steps", scope: !198, file: !1, line: 292, type: !7)
!206 = !DILocation(line: 266, column: 9, scope: !198)
!207 = !DILocation(line: 266, scope: !198)
!208 = !DILocation(line: 268, column: 13, scope: !198)
!209 = !DILocation(line: 271, column: 9, scope: !198)
!210 = !DILocation(line: 271, scope: !198)
!211 = !DILocation(line: 272, column: 9, scope: !198)
!212 = !DILocation(line: 312, column: 9, scope: !198)
!213 = !DILocation(line: 275, column: 17, scope: !198)
!214 = !DILocation(line: 277, column: 19, scope: !198)
!215 = !DILocation(line: 278, column: 13, scope: !198)
!216 = !DILocation(line: 278, scope: !198)
!217 = !DILocation(line: 279, column: 13, scope: !198)
!218 = !DILocation(line: 279, scope: !198)
!219 = !DILocation(line: 281, column: 27, scope: !198)
!220 = !DILocation(line: 289, column: 13, scope: !198)
!221 = !DILocation(line: 289, scope: !198)
!222 = !DILocation(line: 292, column: 17, scope: !198)
!223 = !DILocation(line: 292, scope: !198)
!224 = !DILocation(line: 293, column: 17, scope: !198)
!225 = !DILocation(line: 301, column: 33, scope: !198)
!226 = !DILocation(line: 299, column: 25, scope: !198)
!227 = !DILocation(line: 308, column: 17, scope: !198)
!228 = !DILocation(line: 316, column: 9, scope: !188)
!229 = !DILocation(line: 316, scope: !188)
!230 = !DILocation(line: 318, column: 13, scope: !188)
!231 = !DILocation(line: 321, column: 9, scope: !188)
!232 = !DILocation(line: 321, scope: !188)
!233 = !DILocation(line: 322, column: 9, scope: !188)
!234 = !DILocation(line: 325, column: 17, scope: !188)
!235 = !DILocation(line: 329, column: 17, scope: !188)
!236 = !DILocation(line: 331, column: 25, scope: !188)
!237 = !DILocation(line: 337, column: 21, scope: !188)
!238 = !DILocation(line: 341, column: 13, scope: !188)
!239 = !DILocation(line: 341, scope: !188)
!240 = !DILocation(line: 344, column: 17, scope: !188)
!241 = !DILocation(line: 344, scope: !188)
!242 = !DILocation(line: 359, column: 17, scope: !188)
!243 = !DILocation(line: 348, column: 35, scope: !188)
!244 = !DILocation(line: 364, column: 17, scope: !188)
!245 = !DILocation(line: 370, column: 17, scope: !188)
!246 = !DILocation(line: 373, column: 13, scope: !188)
!247 = !DILocation(line: 373, scope: !188)
!248 = !DILocation(line: 374, column: 13, scope: !188)
!249 = !DILocation(line: 374, scope: !188)
!250 = !DILocation(line: 368, column: 21, scope: !188)
!251 = !DILocation(line: 378, column: 25, scope: !188)
!252 = !DILocation(line: 386, column: 13, scope: !188)
!253 = !DILocation(line: 386, scope: !188)
!254 = !DILocation(line: 389, column: 29, scope: !188)
!255 = distinct !DISubprogram(name: "Parser.is_decl_start", linkageName: "Parser.is_decl_start", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257}
!257 = !DILocalVariable(name: "next", scope: !255, file: !1, line: 415, type: !7)
!258 = !DILocation(line: 408, column: 13, scope: !255)
!259 = !DILocation(line: 412, column: 53, scope: !255)
!260 = !DILocation(line: 415, column: 13, scope: !255)
!261 = !DILocation(line: 415, scope: !255)
!262 = !DILocation(line: 417, column: 17, scope: !255)
!263 = !DILocation(line: 420, column: 9, scope: !255)
!264 = distinct !DISubprogram(name: "Parser.parse_file", linkageName: "Parser.parse_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !265)
!265 = !{!266, !267, !268, !269, !270, !271}
!266 = !DILocalVariable(name: "features", scope: !264, file: !1, line: 429, type: !7)
!267 = !DILocalVariable(name: "prev_pos", scope: !264, file: !1, line: 442, type: !7)
!268 = !DILocalVariable(name: "decl", scope: !264, file: !1, line: 443, type: !7)
!269 = !DILocalVariable(name: "fname", scope: !264, file: !1, line: 448, type: !7)
!270 = !DILocalVariable(name: "existing", scope: !264, file: !1, line: 449, type: !7)
!271 = !DILocalVariable(name: "fval", scope: !264, file: !1, line: 453, type: !7)
!272 = !DILocation(line: 429, column: 9, scope: !264)
!273 = !DILocation(line: 429, scope: !264)
!274 = !{!275, !275, i64 0}
!275 = !{!"vela_ptr", !12, i64 0}
!276 = !DILocation(line: 433, column: 9, scope: !264)
!277 = !DILocation(line: 465, column: 40, scope: !264)
!278 = !DILocation(line: 435, column: 32, scope: !264)
!279 = !DILocation(line: 442, column: 17, scope: !264)
!280 = !DILocation(line: 442, scope: !264)
!281 = !DILocation(line: 443, column: 17, scope: !264)
!282 = !DILocation(line: 443, scope: !264)
!283 = !DILocation(line: 453, column: 33, scope: !264)
!284 = !DILocation(line: 448, column: 25, scope: !264)
!285 = !DILocation(line: 448, scope: !264)
!286 = !DILocation(line: 449, column: 25, scope: !264)
!287 = !DILocation(line: 449, scope: !264)
!288 = !DILocation(line: 453, scope: !264)
!289 = distinct !DISubprogram(name: "load_cli_features", linkageName: "load_cli_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !290)
!290 = !{!291, !292, !293, !294, !295, !296, !297}
!291 = !DILocalVariable(name: "argc", scope: !289, file: !1, line: 692, type: !7)
!292 = !DILocalVariable(name: "i", scope: !289, file: !1, line: 693, type: !7)
!293 = !DILocalVariable(name: "arg", scope: !289, file: !1, line: 695, type: !7)
!294 = !DILocalVariable(name: "name", scope: !289, file: !1, line: 699, type: !7)
!295 = !DILocalVariable(name: "name", scope: !289, file: !1, line: 705, type: !7)
!296 = !DILocalVariable(name: "path", scope: !289, file: !1, line: 711, type: !7)
!297 = !DILocalVariable(name: "content", scope: !289, file: !1, line: 712, type: !7)
!298 = !DILocation(line: 684, column: 17, scope: !299)
!299 = distinct !DISubprogram(name: "parse_velaconfig", linkageName: "parse_velaconfig", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !300)
!300 = !{!301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312}
!301 = !DILocalVariable(name: "len", scope: !299, file: !1, line: 607, type: !7)
!302 = !DILocalVariable(name: "in_features", scope: !299, file: !1, line: 608, type: !7)
!303 = !DILocalVariable(name: "pos", scope: !299, file: !1, line: 609, type: !7)
!304 = !DILocalVariable(name: "ch", scope: !299, file: !1, line: 616, type: !7)
!305 = !DILocalVariable(name: "end", scope: !299, file: !1, line: 632, type: !7)
!306 = !DILocalVariable(name: "section", scope: !299, file: !1, line: 637, type: !7)
!307 = !DILocalVariable(name: "key_start", scope: !299, file: !1, line: 649, type: !7)
!308 = !DILocalVariable(name: "b", scope: !299, file: !1, line: 651, type: !7)
!309 = !DILocalVariable(name: "key", scope: !299, file: !1, line: 655, type: !7)
!310 = !DILocalVariable(name: "val_start", scope: !299, file: !1, line: 667, type: !7)
!311 = !DILocalVariable(name: "b", scope: !299, file: !1, line: 669, type: !7)
!312 = !DILocalVariable(name: "val", scope: !299, file: !1, line: 673, type: !7)
!313 = !DILocation(line: 692, column: 5, scope: !289)
!314 = !DILocation(line: 692, scope: !289)
!315 = !DILocation(line: 693, column: 5, scope: !289)
!316 = !DILocation(line: 693, scope: !289)
!317 = !DILocation(line: 694, column: 5, scope: !289)
!318 = !DILocation(line: 695, column: 9, scope: !289)
!319 = !DILocation(line: 695, scope: !289)
!320 = !DILocation(line: 718, column: 11, scope: !289)
!321 = !DILocation(line: 697, column: 15, scope: !289)
!322 = !DILocation(line: 699, column: 17, scope: !289)
!323 = !DILocation(line: 712, column: 17, scope: !289)
!324 = !DILocation(line: 699, scope: !289)
!325 = !DILocation(line: 703, column: 15, scope: !289)
!326 = !DILocation(line: 705, column: 17, scope: !289)
!327 = !DILocation(line: 705, scope: !289)
!328 = !DILocation(line: 709, column: 15, scope: !289)
!329 = !DILocation(line: 711, column: 17, scope: !289)
!330 = !DILocation(line: 711, scope: !289)
!331 = !DILocation(line: 712, scope: !289)
!332 = distinct !DISubprogram(name: "Parser.is_when_block", linkageName: "Parser.is_when_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !333)
!333 = !{!334}
!334 = !DILocalVariable(name: "lex", scope: !332, file: !1, line: 472, type: !7)
!335 = !DILocation(line: 472, column: 13, scope: !332)
!336 = !DILocation(line: 472, scope: !332)
!337 = !DILocation(line: 474, column: 17, scope: !332)
!338 = !DILocation(line: 477, column: 9, scope: !332)
!339 = distinct !DISubprogram(name: "Parser.parse_when_block", linkageName: "Parser.parse_when_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !340)
!340 = !{!341, !342, !343, !344, !345, !346, !347}
!341 = !DILocalVariable(name: "enabled", scope: !339, file: !1, line: 487, type: !7)
!342 = !DILocalVariable(name: "cond_kind", scope: !339, file: !1, line: 489, type: !7)
!343 = !DILocalVariable(name: "feat_name", scope: !339, file: !1, line: 493, type: !7)
!344 = !DILocalVariable(name: "val", scope: !339, file: !1, line: 494, type: !7)
!345 = !DILocalVariable(name: "prev", scope: !339, file: !1, line: 520, type: !7)
!346 = !DILocalVariable(name: "inner", scope: !339, file: !1, line: 521, type: !7)
!347 = !DILocalVariable(name: "depth", scope: !339, file: !1, line: 527, type: !7)
!348 = !DILocation(line: 487, column: 9, scope: !339)
!349 = !DILocation(line: 487, scope: !339)
!350 = !DILocation(line: 489, column: 13, scope: !339)
!351 = !DILocation(line: 489, scope: !339)
!352 = !DILocation(line: 506, column: 25, scope: !339)
!353 = !DILocation(line: 496, column: 53, scope: !339)
!354 = !DILocation(line: 493, column: 21, scope: !339)
!355 = !DILocation(line: 493, scope: !339)
!356 = !DILocation(line: 494, column: 21, scope: !339)
!357 = !DILocation(line: 494, scope: !339)
!358 = !DILocation(line: 517, column: 13, scope: !339)
!359 = !DILocation(line: 527, column: 13, scope: !339)
!360 = !DILocation(line: 527, scope: !339)
!361 = !DILocation(line: 528, column: 13, scope: !339)
!362 = !DILocation(line: 533, column: 37, scope: !339)
!363 = !DILocation(line: 521, column: 17, scope: !339)
!364 = !DILocation(line: 519, column: 68, scope: !339)
!365 = !DILocation(line: 520, column: 17, scope: !339)
!366 = !DILocation(line: 520, scope: !339)
!367 = !DILocation(line: 521, scope: !339)
!368 = !DILocation(line: 530, column: 27, scope: !339)
!369 = !DILocation(line: 532, column: 27, scope: !339)
!370 = distinct !DISubprogram(name: "Parser.parse_block", linkageName: "Parser.parse_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !371)
!371 = !{!372, !373, !374, !375, !376, !377}
!372 = !DILocalVariable(name: "lb", scope: !370, file: !1, line: 546, type: !7)
!373 = !DILocalVariable(name: "stmts", scope: !370, file: !1, line: 547, type: !7)
!374 = !DILocalVariable(name: "budget", scope: !370, file: !1, line: 548, type: !7)
!375 = !DILocalVariable(name: "prev_pos", scope: !370, file: !1, line: 552, type: !7)
!376 = !DILocalVariable(name: "rb", scope: !370, file: !1, line: 559, type: !7)
!377 = !DILocalVariable(name: "result", scope: !370, file: !1, line: 560, type: !7)
!378 = !DILocation(line: 546, column: 9, scope: !370)
!379 = !DILocation(line: 546, scope: !370)
!380 = !DILocation(line: 547, column: 9, scope: !370)
!381 = !DILocation(line: 547, scope: !370)
!382 = !DILocation(line: 548, column: 9, scope: !370)
!383 = !DILocation(line: 548, scope: !370)
!384 = !DILocation(line: 549, column: 9, scope: !370)
!385 = !DILocation(line: 559, column: 9, scope: !370)
!386 = !DILocation(line: 559, scope: !370)
!387 = !DILocation(line: 560, column: 9, scope: !370)
!388 = !DILocation(line: 560, scope: !370)
!389 = !DILocation(line: 561, column: 9, scope: !370)
!390 = !DILocation(line: 551, column: 64, scope: !370)
!391 = !DILocation(line: 552, column: 13, scope: !370)
!392 = !DILocation(line: 552, scope: !370)
!393 = !DILocation(line: 557, column: 20, scope: !370)
!394 = distinct !DISubprogram(name: "Parser.parsed_decl_total", linkageName: "Parser.parsed_decl_total", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!395 = !DILocation(line: 565, column: 9, scope: !394)
!396 = distinct !DISubprogram(name: "Parser.final_decls_len", linkageName: "Parser.final_decls_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!397 = !DILocation(line: 569, column: 9, scope: !396)
!398 = distinct !DISubprogram(name: "read_config_file", linkageName: "read_config_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !399)
!399 = !{!400, !401, !402, !403}
!400 = !DILocalVariable(name: "fd", scope: !398, file: !1, line: 579, type: !7)
!401 = !DILocalVariable(name: "size", scope: !398, file: !1, line: 584, type: !7)
!402 = !DILocalVariable(name: "buf", scope: !398, file: !1, line: 591, type: !7)
!403 = !DILocalVariable(name: "n", scope: !398, file: !1, line: 596, type: !7)
!404 = !DILocation(line: 579, column: 5, scope: !398)
!405 = !DILocation(line: 579, scope: !398)
!406 = !DILocation(line: 582, column: 9, scope: !398)
!407 = !DILocation(line: 584, column: 5, scope: !398)
!408 = !DILocation(line: 584, scope: !398)
!409 = !DILocation(line: 588, column: 9, scope: !398)
!410 = !DILocation(line: 591, column: 5, scope: !398)
!411 = !DILocation(line: 591, scope: !398)
!412 = !DILocation(line: 594, column: 9, scope: !398)
!413 = !DILocation(line: 596, column: 5, scope: !398)
!414 = !DILocation(line: 596, scope: !398)
!415 = !DILocation(line: 598, column: 17, scope: !398)
!416 = !DILocation(line: 599, column: 5, scope: !398)
!417 = !DILocation(line: 607, column: 5, scope: !299)
!418 = !DILocation(line: 607, scope: !299)
!419 = !DILocation(line: 608, column: 5, scope: !299)
!420 = !DILocation(line: 608, scope: !299)
!421 = !DILocation(line: 609, column: 5, scope: !299)
!422 = !DILocation(line: 609, scope: !299)
!423 = !DILocation(line: 610, column: 5, scope: !299)
!424 = !DILocation(line: 612, column: 9, scope: !299)
!425 = !DILocation(line: 613, column: 17, scope: !299)
!426 = !DILocation(line: 615, column: 25, scope: !299)
!427 = !DILocation(line: 616, column: 9, scope: !299)
!428 = !DILocation(line: 616, scope: !299)
!429 = !DILocation(line: 619, column: 17, scope: !299)
!430 = !DILocation(line: 620, column: 13, scope: !299)
!431 = !DILocation(line: 624, column: 13, scope: !299)
!432 = !DILocation(line: 627, column: 13, scope: !299)
!433 = !DILocation(line: 625, column: 21, scope: !299)
!434 = !DILocation(line: 632, column: 13, scope: !299)
!435 = !DILocation(line: 632, scope: !299)
!436 = !DILocation(line: 633, column: 13, scope: !299)
!437 = !DILocation(line: 644, column: 13, scope: !299)
!438 = !DILocation(line: 634, column: 21, scope: !299)
!439 = !DILocation(line: 637, column: 17, scope: !299)
!440 = !DILocation(line: 637, scope: !299)
!441 = !DILocation(line: 638, column: 29, scope: !299)
!442 = !DILocation(line: 641, column: 13, scope: !299)
!443 = !DILocation(line: 642, column: 21, scope: !299)
!444 = !DILocation(line: 649, column: 13, scope: !299)
!445 = !DILocation(line: 649, scope: !299)
!446 = !DILocation(line: 650, column: 13, scope: !299)
!447 = !DILocation(line: 673, column: 13, scope: !299)
!448 = !DILocation(line: 683, column: 9, scope: !299)
!449 = !DILocation(line: 651, column: 17, scope: !299)
!450 = !DILocation(line: 651, scope: !299)
!451 = !DILocation(line: 655, column: 13, scope: !299)
!452 = !DILocation(line: 655, scope: !299)
!453 = !DILocation(line: 657, column: 13, scope: !299)
!454 = !DILocation(line: 652, column: 51, scope: !299)
!455 = !DILocation(line: 653, column: 21, scope: !299)
!456 = !DILocation(line: 658, column: 21, scope: !299)
!457 = !DILocation(line: 661, column: 21, scope: !299)
!458 = !DILocation(line: 663, column: 13, scope: !299)
!459 = !DILocation(line: 664, column: 21, scope: !299)
!460 = !DILocation(line: 667, column: 13, scope: !299)
!461 = !DILocation(line: 667, scope: !299)
!462 = !DILocation(line: 668, column: 13, scope: !299)
!463 = !DILocation(line: 669, column: 17, scope: !299)
!464 = !DILocation(line: 669, scope: !299)
!465 = !DILocation(line: 673, scope: !299)
!466 = !DILocation(line: 670, column: 62, scope: !299)
!467 = !DILocation(line: 671, column: 21, scope: !299)
