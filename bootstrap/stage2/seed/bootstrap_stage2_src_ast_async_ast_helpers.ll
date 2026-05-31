; ModuleID = 'bootstrap/stage2/src/ast/async_ast_helpers.vl'
source_filename = "bootstrap/stage2/src/ast/async_ast_helpers.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"frame\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"Frame\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"new_\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"_frame\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"poll_\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"await\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"_pollable\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"arg_\00" }>
@.vstr.9 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"__async_pr_\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"async\00" }>

define i64 @mk_ident(i64 %0, i64 %1) !dbg !2 {
entry:
  %name = alloca i64, align 8
  store i64 %0, ptr %name, align 8
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load i64, ptr %name, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %name1, ptr %field, align 8, !dbg !5
  %pos2 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %pos2, ptr %field3, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %shl = shl i64 %struct.i64, 8, !dbg !5
  %enum = or i64 %shl, 0, !dbg !5
  ret i64 %enum, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @mk_int_lit(i64 %0, i64 %1) !dbg !10 {
entry:
  %n = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %n, align 8, !dbg !5
  %pos = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %pos, align 8, !dbg !5
  %n1 = load i64, ptr %n, align 8, !dbg !14, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %n1), !dbg !14
  %s = alloca i64, align 8, !dbg !14
  store i64 %istr, ptr %s, align 8, !dbg !14
    #dbg_declare(ptr %s, !12, !DIExpression(), !15)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 %istr, ptr %field, align 8, !dbg !16
  %pos2 = load i64, ptr %pos, align 8, !dbg !16, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %pos2, ptr %field3, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %shl = shl i64 %struct.i64, 8, !dbg !16
  %enum = or i64 %shl, 1, !dbg !16
  ret i64 %enum, !dbg !16
}

declare i64 @__vela_i64_to_string(i64)

define i64 @mk_call(i64 %0, i64 %1, i64 %2) !dbg !17 {
entry:
  %callee_name = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %callee_name, align 8, !dbg !16
  %args = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %args, align 8, !dbg !16
  %pos = alloca i64, align 8, !dbg !16
  store i64 %2, ptr %pos, align 8, !dbg !16
  %callee_name1 = load i64, ptr %callee_name, align 8, !dbg !20, !tbaa !6
  %pos2 = load i64, ptr %pos, align 8, !dbg !20, !tbaa !6
  %call = call i64 @mk_ident(i64 %callee_name1, i64 %pos2), !dbg !20
  %callee = alloca i64, align 8, !dbg !20
  store i64 %call, ptr %callee, align 8, !dbg !20
    #dbg_declare(ptr %callee, !19, !DIExpression(), !21)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %call, ptr %field, align 8, !dbg !22
  %pos3 = load i64, ptr %pos, align 8, !dbg !22, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 %pos3, ptr %field4, align 8, !dbg !22
  %args5 = load i64, ptr %args, align 8, !dbg !22, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 %args5, ptr %field6, align 8, !dbg !22
  %pos7 = load i64, ptr %pos, align 8, !dbg !22, !tbaa !6
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !22
  store i64 %pos7, ptr %field8, align 8, !dbg !22
  %call9 = call i64 @List.new(), !dbg !22
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !22
  store i64 %call9, ptr %field10, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %shl = shl i64 %struct.i64, 8, !dbg !22
  %enum = or i64 %shl, 7, !dbg !22
  ret i64 %enum, !dbg !22
}

declare i64 @List.new()

define i64 @mk_field(i64 %0, i64 %1, i64 %2) !dbg !23 {
entry:
  %recv = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %recv, align 8, !dbg !22
  %name = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %name, align 8, !dbg !22
  %pos = alloca i64, align 8, !dbg !22
  store i64 %2, ptr %pos, align 8, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %recv1 = load i64, ptr %recv, align 8, !dbg !24, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %recv1, ptr %field, align 8, !dbg !24
  %name2 = load i64, ptr %name, align 8, !dbg !24, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %name2, ptr %field3, align 8, !dbg !24
  %pos4 = load i64, ptr %pos, align 8, !dbg !24, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 %pos4, ptr %field5, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  %shl = shl i64 %struct.i64, 8, !dbg !24
  %enum = or i64 %shl, 8, !dbg !24
  ret i64 %enum, !dbg !24
}

define i64 @mk_frame_field(i64 %0, i64 %1) !dbg !25 {
entry:
  %field_name = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %field_name, align 8, !dbg !24
  %pos = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %pos, align 8, !dbg !24
  %pos1 = load i64, ptr %pos, align 8, !dbg !26, !tbaa !6
  %call = call i64 @mk_ident(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %pos1), !dbg !26
  %field_name2 = load i64, ptr %field_name, align 8, !dbg !26, !tbaa !6
  %pos3 = load i64, ptr %pos, align 8, !dbg !26, !tbaa !6
  %call4 = call i64 @mk_field(i64 %call, i64 %field_name2, i64 %pos3), !dbg !26
  ret i64 %call4, !dbg !26
}

define i64 @mk_eq(i64 %0, i64 %1, i64 %2) !dbg !27 {
entry:
  %lhs = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %lhs, align 8, !dbg !26
  %rhs = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %rhs, align 8, !dbg !26
  %pos = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %pos, align 8, !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %lhs1 = load i64, ptr %lhs, align 8, !dbg !28, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 %lhs1, ptr %field, align 8, !dbg !28
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 67, ptr %field2, align 8, !dbg !28
  %pos3 = load i64, ptr %pos, align 8, !dbg !28, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 %pos3, ptr %field4, align 8, !dbg !28
  %rhs5 = load i64, ptr %rhs, align 8, !dbg !28, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 %rhs5, ptr %field6, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  %shl = shl i64 %struct.i64, 8, !dbg !28
  %enum = or i64 %shl, 5, !dbg !28
  ret i64 %enum, !dbg !28
}

define i64 @ast_mk_assign(i64 %0, i64 %1, i64 %2) !dbg !29 {
entry:
  %target = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %target, align 8, !dbg !28
  %value = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %value, align 8, !dbg !28
  %pos = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %pos, align 8, !dbg !28
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %target1 = load i64, ptr %target, align 8, !dbg !30, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %target1, ptr %field, align 8, !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 66, ptr %field2, align 8, !dbg !30
  %pos3 = load i64, ptr %pos, align 8, !dbg !30, !tbaa !6
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 %pos3, ptr %field4, align 8, !dbg !30
  %value5 = load i64, ptr %value, align 8, !dbg !30, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 %value5, ptr %field6, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  %shl = shl i64 %struct.i64, 8, !dbg !30
  %enum = or i64 %shl, 2, !dbg !30
  ret i64 %enum, !dbg !30
}

define i64 @mk_const_decl(i64 %0, i64 %1, i64 %2) !dbg !31 {
entry:
  %name = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %name, align 8, !dbg !30
  %value = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %value, align 8, !dbg !30
  %pos = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %pos, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %pos1 = load i64, ptr %pos, align 8, !dbg !32, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %pos1, ptr %field, align 8, !dbg !32
  %name2 = load i64, ptr %name, align 8, !dbg !32, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %name2, ptr %field3, align 8, !dbg !32
  %etag = call i64 @Option.None(), !dbg !32
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 %etag, ptr %field4, align 8, !dbg !32
  %value5 = load i64, ptr %value, align 8, !dbg !32, !tbaa !6
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 %value5, ptr %field6, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %shl = shl i64 %struct.i64, 8, !dbg !32
  %enum = or i64 %shl, 4, !dbg !32
  ret i64 %enum, !dbg !32
}

declare i64 @Option.None()

define i64 @mk_return(i64 %0, i64 %1) !dbg !33 {
entry:
  %value = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %value, align 8, !dbg !32
  %pos = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %pos, align 8, !dbg !32
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %pos1 = load i64, ptr %pos, align 8, !dbg !34, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %pos1, ptr %field, align 8, !dbg !34
  %tag = call i64 @Option.Some(), !dbg !34
  %value2 = load i64, ptr %value, align 8, !dbg !34, !tbaa !6
  %shl = shl i64 %value2, 8, !dbg !34
  %enum = or i64 %shl, %tag, !dbg !34
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 %enum, ptr %field3, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %shl4 = shl i64 %struct.i64, 8, !dbg !34
  %enum5 = or i64 %shl4, 1, !dbg !34
  ret i64 %enum5, !dbg !34
}

declare i64 @Option.Some()

define i64 @mk_named_type(i64 %0, i64 %1) !dbg !35 {
entry:
  %name = alloca i64, align 8, !dbg !34
  store i64 %0, ptr %name, align 8, !dbg !34
  %pos = alloca i64, align 8, !dbg !34
  store i64 %1, ptr %pos, align 8, !dbg !34
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %name1 = load i64, ptr %name, align 8, !dbg !36, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 %name1, ptr %field, align 8, !dbg !36
  %pos2 = load i64, ptr %pos, align 8, !dbg !36, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 %pos2, ptr %field3, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  %shl = shl i64 %struct.i64, 8, !dbg !36
  %enum = or i64 %shl, 0, !dbg !36
  ret i64 %enum, !dbg !36
}

define i64 @mk_ref_mut_type(i64 %0, i64 %1) !dbg !37 {
entry:
  %inner_name = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %inner_name, align 8, !dbg !36
  %pos = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %pos, align 8, !dbg !36
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %pos1 = load i64, ptr %pos, align 8, !dbg !38, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 %pos1, ptr %field, align 8, !dbg !38
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 1, ptr %field2, align 8, !dbg !38
  %inner_name3 = load i64, ptr %inner_name, align 8, !dbg !38, !tbaa !6
  %pos4 = load i64, ptr %pos, align 8, !dbg !38, !tbaa !6
  %call = call i64 @mk_named_type(i64 %inner_name3, i64 %pos4), !dbg !38
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !38
  store i64 %call, ptr %field5, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  %shl = shl i64 %struct.i64, 8, !dbg !38
  %enum = or i64 %shl, 2, !dbg !38
  ret i64 %enum, !dbg !38
}

define i64 @mk_if_block(i64 %0, i64 %1, i64 %2) !dbg !39 {
entry:
  %cond = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %cond, align 8, !dbg !38
  %stmts = alloca i64, align 8, !dbg !38
  store i64 %1, ptr %stmts, align 8, !dbg !38
  %pos = alloca i64, align 8, !dbg !38
  store i64 %2, ptr %pos, align 8, !dbg !38
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %stmts1 = load i64, ptr %stmts, align 8, !dbg !43, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %stmts1, ptr %field, align 8, !dbg !43
  %pos2 = load i64, ptr %pos, align 8, !dbg !43, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %pos2, ptr %field3, align 8, !dbg !43
  %pos4 = load i64, ptr %pos, align 8, !dbg !43, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 %pos4, ptr %field5, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %blk = alloca i64, align 8, !dbg !43
  store i64 %struct.i64, ptr %blk, align 8, !dbg !43
    #dbg_declare(ptr %blk, !41, !DIExpression(), !44)
  %struct6 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %pos7 = load i64, ptr %pos, align 8, !dbg !45, !tbaa !6
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 0, !dbg !45
  store i64 %pos7, ptr %field8, align 8, !dbg !45
  %cond9 = load i64, ptr %cond, align 8, !dbg !45, !tbaa !6
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 1, !dbg !45
  store i64 %cond9, ptr %field10, align 8, !dbg !45
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 2, !dbg !45
  store i64 %struct.i64, ptr %field11, align 8, !dbg !45
  %etag = call i64 @Option.None(), !dbg !45
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 3, !dbg !45
  store i64 %etag, ptr %field12, align 8, !dbg !45
  %struct.i6413 = ptrtoint ptr %struct6 to i64, !dbg !45
  %ife = alloca i64, align 8, !dbg !45
  store i64 %struct.i6413, ptr %ife, align 8, !dbg !45
    #dbg_declare(ptr %ife, !42, !DIExpression(), !46)
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !47
  %shl = shl i64 %struct.i6413, 8, !dbg !47
  %enum = or i64 %shl, 16, !dbg !47
  %field15 = getelementptr inbounds nuw { i64 }, ptr %struct14, i32 0, i32 0, !dbg !47
  store i64 %enum, ptr %field15, align 8, !dbg !47
  %struct.i6416 = ptrtoint ptr %struct14 to i64, !dbg !47
  %shl17 = shl i64 %struct.i6416, 8, !dbg !47
  %enum18 = or i64 %shl17, 0, !dbg !47
  ret i64 %enum18, !dbg !47
}

define i64 @mk_expr_stmt(i64 %0) !dbg !48 {
entry:
  %e = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %e, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !49
  %e1 = load i64, ptr %e, align 8, !dbg !49, !tbaa !6
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %e1, ptr %field, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %shl = shl i64 %struct.i64, 8, !dbg !49
  %enum = or i64 %shl, 0, !dbg !49
  ret i64 %enum, !dbg !49
}

define i64 @mk_field_init(i64 %0, i64 %1, i64 %2) !dbg !50 {
entry:
  %name = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %name, align 8, !dbg !49
  %value = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %value, align 8, !dbg !49
  %pos = alloca i64, align 8, !dbg !49
  store i64 %2, ptr %pos, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %name1 = load i64, ptr %name, align 8, !dbg !51, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %name1, ptr %field, align 8, !dbg !51
  %pos2 = load i64, ptr %pos, align 8, !dbg !51, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %pos2, ptr %field3, align 8, !dbg !51
  %value4 = load i64, ptr %value, align 8, !dbg !51, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 %value4, ptr %field5, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  ret i64 %struct.i64, !dbg !51
}

define i64 @mk_field_decl(i64 %0, i64 %1) !dbg !52 {
entry:
  %name = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %name, align 8, !dbg !51
  %pos = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %pos, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %name1 = load i64, ptr %name, align 8, !dbg !53, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 %name1, ptr %field, align 8, !dbg !53
  %pos2 = load i64, ptr %pos, align 8, !dbg !53, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 %pos2, ptr %field3, align 8, !dbg !53
  %pos4 = load i64, ptr %pos, align 8, !dbg !53, !tbaa !6
  %call = call i64 @mk_named_type(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %pos4), !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 %call, ptr %field5, align 8, !dbg !53
  %etag = call i64 @Option.None(), !dbg !53
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 %etag, ptr %field6, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  ret i64 %struct.i64, !dbg !53
}

define i64 @ast_frame_struct_name(i64 %0) !dbg !54 {
entry:
  %fn_name = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %fn_name, align 8, !dbg !53
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !55, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %fn_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !55
  ret i64 %concat, !dbg !55
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @ast_ctor_fn_name(i64 %0) !dbg !56 {
entry:
  %fn_name = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %fn_name, align 8, !dbg !55
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !57, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %fn_name1), !dbg !57
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !57
  ret i64 %concat2, !dbg !57
}

define i64 @ast_poll_fn_name(i64 %0) !dbg !58 {
entry:
  %fn_name = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %fn_name, align 8, !dbg !57
  %fn_name1 = load i64, ptr %fn_name, align 8, !dbg !59, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %fn_name1), !dbg !59
  ret i64 %concat, !dbg !59
}

define i64 @ast_pollable_field_name(i64 %0) !dbg !60 {
entry:
  %idx = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %idx, align 8, !dbg !59
  %idx1 = load i64, ptr %idx, align 8, !dbg !61, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %idx1), !dbg !61
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr), !dbg !61
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !61
  ret i64 %concat2, !dbg !61
}

define i64 @ast_arg_field_name(i64 %0) !dbg !62 {
entry:
  %pname = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %pname, align 8, !dbg !61
  %pname1 = load i64, ptr %pname, align 8, !dbg !63, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %pname1), !dbg !63
  ret i64 %concat, !dbg !63
}

define i64 @segment_pr_name(i64 %0) !dbg !64 {
entry:
  %idx = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %idx, align 8, !dbg !63
  %idx1 = load i64, ptr %idx, align 8, !dbg !65, !tbaa !6
  %istr = call i64 @__vela_i64_to_string(i64 %idx1), !dbg !65
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %istr), !dbg !65
  ret i64 %concat, !dbg !65
}

define i64 @names_contains(i64 %0, i64 %1) !dbg !66 {
entry:
  %names = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %names, align 8, !dbg !65
  %n = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %n, align 8, !dbg !65
  %names1 = load i64, ptr %names, align 8, !dbg !67, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %names1), !dbg !67
  %__iter_i = alloca i64, align 8, !dbg !67
  %x = alloca i64, align 8, !dbg !67
  store i64 0, ptr %__iter_i, align 8, !dbg !67
  br label %iter.cond, !dbg !67

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !67
  %cmp = icmp slt i64 %i, %tlen, !dbg !67
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !67

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !67
  %tget = call i64 @__typed_list_get_8(i64 %names1, i64 %i.cur), !dbg !67
  store i64 %tget, ptr %x, align 8, !dbg !67
  %x2 = load i64, ptr %x, align 8, !dbg !67, !tbaa !6
  %n3 = load i64, ptr %n, align 8, !dbg !67, !tbaa !6
  %call = call i64 @str_eq(i64 %x2, i64 %n3), !dbg !67
  %cond = trunc i64 %call to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

iter.inc:                                         ; preds = %merge
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !68
  %i.next = add i64 %i.inc, 1, !dbg !68
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !68
  br label %iter.cond, !dbg !68

iter.end:                                         ; preds = %iter.cond
  ret i64 0, !dbg !69

then:                                             ; preds = %iter.body
  ret i64 1, !dbg !68

else:                                             ; preds = %iter.body
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  br label %iter.inc, !dbg !68
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @is_async_fn(i64 %0) !dbg !70 {
entry:
  %fd = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %fd, align 8, !dbg !69
  %fd1 = load i64, ptr %fd, align 8, !dbg !69, !tbaa !6
  %s.ptr = inttoptr i64 %fd1 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !69
  %effect = load i64, ptr %field, align 8, !dbg !69
  %match.res = alloca i64, align 8, !dbg !69
  store i64 0, ptr %match.res, align 8, !dbg !69
  %tag = and i64 %effect, 255, !dbg !69
  %tag.val = call i64 @Option.Some(), !dbg !69
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !69
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !69

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !71
  ret i64 %match.val, !dbg !71

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %effect, 8, !dbg !69
  %call = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !72
  ret i64 %call, !dbg !72

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @Option.None(), !dbg !72
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !72
  br i1 %match.cmp4, label %match.arm2, label %match.end, !dbg !72

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !71
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ast/async_ast_helpers.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mk_ident", linkageName: "mk_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 26, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "mk_int_lit", linkageName: "mk_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12}
!12 = !DILocalVariable(name: "s", scope: !10, file: !1, line: 30, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocation(line: 30, column: 5, scope: !10)
!15 = !DILocation(line: 30, scope: !10)
!16 = !DILocation(line: 31, column: 5, scope: !10)
!17 = distinct !DISubprogram(name: "mk_call", linkageName: "mk_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19}
!19 = !DILocalVariable(name: "callee", scope: !17, file: !1, line: 35, type: !13)
!20 = !DILocation(line: 35, column: 5, scope: !17)
!21 = !DILocation(line: 35, scope: !17)
!22 = !DILocation(line: 36, column: 5, scope: !17)
!23 = distinct !DISubprogram(name: "mk_field", linkageName: "mk_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 46, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "mk_frame_field", linkageName: "mk_frame_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 50, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "mk_eq", linkageName: "mk_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 54, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "ast_mk_assign", linkageName: "ast_mk_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 60, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "mk_const_decl", linkageName: "mk_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 66, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "mk_return", linkageName: "mk_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 74, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "mk_named_type", linkageName: "mk_named_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 80, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "mk_ref_mut_type", linkageName: "mk_ref_mut_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 84, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "mk_if_block", linkageName: "mk_if_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42}
!41 = !DILocalVariable(name: "blk", scope: !39, file: !1, line: 90, type: !13)
!42 = !DILocalVariable(name: "ife", scope: !39, file: !1, line: 91, type: !13)
!43 = !DILocation(line: 90, column: 5, scope: !39)
!44 = !DILocation(line: 90, scope: !39)
!45 = !DILocation(line: 91, column: 5, scope: !39)
!46 = !DILocation(line: 91, scope: !39)
!47 = !DILocation(line: 95, column: 5, scope: !39)
!48 = distinct !DISubprogram(name: "mk_expr_stmt", linkageName: "mk_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 99, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "mk_field_init", linkageName: "mk_field_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 103, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "mk_field_decl", linkageName: "mk_field_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 107, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "ast_frame_struct_name", linkageName: "ast_frame_struct_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 116, column: 56, scope: !54)
!56 = distinct !DISubprogram(name: "ast_ctor_fn_name", linkageName: "ast_ctor_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 117, column: 51, scope: !56)
!58 = distinct !DISubprogram(name: "ast_poll_fn_name", linkageName: "ast_poll_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 118, column: 51, scope: !58)
!60 = distinct !DISubprogram(name: "ast_pollable_field_name", linkageName: "ast_pollable_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 119, column: 51, scope: !60)
!62 = distinct !DISubprogram(name: "ast_arg_field_name", linkageName: "ast_arg_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 120, column: 51, scope: !62)
!64 = distinct !DISubprogram(name: "segment_pr_name", linkageName: "segment_pr_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 121, column: 43, scope: !64)
!66 = distinct !DISubprogram(name: "names_contains", linkageName: "names_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 124, column: 5, scope: !66)
!68 = !DILocation(line: 125, column: 27, scope: !66)
!69 = !DILocation(line: 127, column: 5, scope: !66)
!70 = distinct !DISubprogram(name: "is_async_fn", linkageName: "is_async_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 133, column: 26, scope: !70)
!72 = !DILocation(line: 132, column: 29, scope: !70)
