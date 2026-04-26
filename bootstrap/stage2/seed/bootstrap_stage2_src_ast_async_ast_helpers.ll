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

define ptr @mk_ident(ptr %0, i64 %1) !dbg !2 {
entry:
  %name = alloca ptr, align 8
  store ptr %0, ptr %name, align 8
  %pos = alloca i64, align 8
  store i64 %1, ptr %pos, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load ptr, ptr %name, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %v.i64, ptr %field, align 8, !dbg !5
  %pos2 = load i64, ptr %pos, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %pos2, ptr %field3, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %enum.ptr = call ptr @Expr.Ident(i64 %struct.i64), !dbg !5
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !5
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare ptr @Expr.Ident(i64)

declare noalias ptr @malloc(i32)

define ptr @mk_int_lit(i64 %0, i64 %1) !dbg !6 {
entry:
  %n = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %n, align 8, !dbg !5
  %pos = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %pos, align 8, !dbg !5
  %n1 = load i64, ptr %n, align 8, !dbg !10
  %istr = call ptr @__vela_i64_to_string(i64 %n1), !dbg !10
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !10
  %s = alloca i64, align 8, !dbg !10
  store i64 %istr.i64, ptr %s, align 8, !dbg !10
    #dbg_declare(ptr %s, !8, !DIExpression(), !11)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !12
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !12
  store i64 %istr.i64, ptr %field, align 8, !dbg !12
  %pos2 = load i64, ptr %pos, align 8, !dbg !12
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !12
  store i64 %pos2, ptr %field3, align 8, !dbg !12
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !12
  %enum.ptr = call ptr @Expr.IntLit(i64 %struct.i64), !dbg !12
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !12
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !12
  ret ptr %ret.ptr, !dbg !12
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @Expr.IntLit(i64)

define ptr @mk_call(ptr %0, ptr %1, i64 %2) !dbg !13 {
entry:
  %callee_name = alloca ptr, align 8, !dbg !12
  store ptr %0, ptr %callee_name, align 8, !dbg !12
  %args = alloca i64, align 8, !dbg !12
  store ptr %1, ptr %args, align 8, !dbg !12
  %pos = alloca i64, align 8, !dbg !12
  store i64 %2, ptr %pos, align 8, !dbg !12
  %callee_name1 = load ptr, ptr %callee_name, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %callee_name1 to i64, !dbg !16
  %pos2 = load i64, ptr %pos, align 8, !dbg !16
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !16
  %a.ptr3 = inttoptr i64 %pos2 to ptr, !dbg !16
  %call = call ptr @mk_ident(ptr %a.ptr, ptr %a.ptr3), !dbg !16
  %r.nat = ptrtoint ptr %call to i64, !dbg !16
  %callee = alloca i64, align 8, !dbg !16
  store i64 %r.nat, ptr %callee, align 8, !dbg !16
    #dbg_declare(ptr %callee, !15, !DIExpression(), !17)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !18
  store i64 %r.nat, ptr %field, align 8, !dbg !18
  %pos4 = load i64, ptr %pos, align 8, !dbg !18
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !18
  store i64 %pos4, ptr %field5, align 8, !dbg !18
  %args6 = load i64, ptr %args, align 8, !dbg !18
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !18
  store i64 %args6, ptr %field7, align 8, !dbg !18
  %pos8 = load i64, ptr %pos, align 8, !dbg !18
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !18
  store i64 %pos8, ptr %field9, align 8, !dbg !18
  %call10 = call i64 @List.new(), !dbg !18
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !18
  store i64 %call10, ptr %field11, align 8, !dbg !18
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !18
  %enum.ptr = call ptr @Expr.Call(i64 %struct.i64), !dbg !18
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !18
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !18
  ret ptr %ret.ptr, !dbg !18
}

declare ptr @Expr.Call(i64)

declare i64 @List.new()

define ptr @mk_field(ptr %0, ptr %1, i64 %2) !dbg !19 {
entry:
  %recv = alloca ptr, align 8, !dbg !18
  store ptr %0, ptr %recv, align 8, !dbg !18
  %name = alloca ptr, align 8, !dbg !18
  store ptr %1, ptr %name, align 8, !dbg !18
  %pos = alloca i64, align 8, !dbg !18
  store i64 %2, ptr %pos, align 8, !dbg !18
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %recv1 = load ptr, ptr %recv, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %recv1 to i64, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !20
  store i64 %v.i64, ptr %field, align 8, !dbg !20
  %name2 = load ptr, ptr %name, align 8, !dbg !20
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !20
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !20
  store i64 %v.i643, ptr %field4, align 8, !dbg !20
  %pos5 = load i64, ptr %pos, align 8, !dbg !20
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !20
  store i64 %pos5, ptr %field6, align 8, !dbg !20
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !20
  %enum.ptr = call ptr @Expr.Field(i64 %struct.i64), !dbg !20
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !20
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !20
  ret ptr %ret.ptr, !dbg !20
}

declare ptr @Expr.Field(i64)

define ptr @mk_frame_field(ptr %0, i64 %1) !dbg !21 {
entry:
  %field_name = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %field_name, align 8, !dbg !20
  %pos = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %pos, align 8, !dbg !20
  %pos1 = load i64, ptr %pos, align 8, !dbg !22
  %a.ptr = inttoptr i64 %pos1 to ptr, !dbg !22
  %call = call ptr @mk_ident(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !22
  %r.nat = ptrtoint ptr %call to i64, !dbg !22
  %field_name2 = load ptr, ptr %field_name, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %field_name2 to i64, !dbg !22
  %pos3 = load i64, ptr %pos, align 8, !dbg !22
  %a.ptr4 = inttoptr i64 %r.nat to ptr, !dbg !22
  %a.ptr5 = inttoptr i64 %v.i64 to ptr, !dbg !22
  %a.ptr6 = inttoptr i64 %pos3 to ptr, !dbg !22
  %call7 = call ptr @mk_field(ptr %a.ptr4, ptr %a.ptr5, ptr %a.ptr6), !dbg !22
  %r.nat8 = ptrtoint ptr %call7 to i64, !dbg !22
  %ret.ptr = inttoptr i64 %r.nat8 to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22
}

define ptr @mk_eq(ptr %0, ptr %1, i64 %2) !dbg !23 {
entry:
  %lhs = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %lhs, align 8, !dbg !22
  %rhs = alloca ptr, align 8, !dbg !22
  store ptr %1, ptr %rhs, align 8, !dbg !22
  %pos = alloca i64, align 8, !dbg !22
  store i64 %2, ptr %pos, align 8, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %lhs1 = load ptr, ptr %lhs, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %lhs1 to i64, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %v.i64, ptr %field, align 8, !dbg !24
  %etag = call i64 @TokenKind.Eq(), !dbg !24
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %etag, ptr %field2, align 8, !dbg !24
  %pos3 = load i64, ptr %pos, align 8, !dbg !24
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 %pos3, ptr %field4, align 8, !dbg !24
  %rhs5 = load ptr, ptr %rhs, align 8, !dbg !24
  %v.i646 = ptrtoint ptr %rhs5 to i64, !dbg !24
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !24
  store i64 %v.i646, ptr %field7, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  %enum.ptr = call ptr @Expr.Binary(i64 %struct.i64), !dbg !24
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !24
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24
}

declare ptr @Expr.Binary(i64)

declare i64 @TokenKind.Eq()

define ptr @ast_mk_assign(ptr %0, ptr %1, i64 %2) !dbg !25 {
entry:
  %target = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %target, align 8, !dbg !24
  %value = alloca ptr, align 8, !dbg !24
  store ptr %1, ptr %value, align 8, !dbg !24
  %pos = alloca i64, align 8, !dbg !24
  store i64 %2, ptr %pos, align 8, !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %target1 = load ptr, ptr %target, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %target1 to i64, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %v.i64, ptr %field, align 8, !dbg !26
  %etag = call i64 @TokenKind.Assign(), !dbg !26
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %etag, ptr %field2, align 8, !dbg !26
  %pos3 = load i64, ptr %pos, align 8, !dbg !26
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 %pos3, ptr %field4, align 8, !dbg !26
  %value5 = load ptr, ptr %value, align 8, !dbg !26
  %v.i646 = ptrtoint ptr %value5 to i64, !dbg !26
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !26
  store i64 %v.i646, ptr %field7, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  %enum.ptr = call ptr @Stmt.Assign(i64 %struct.i64), !dbg !26
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !26
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !26
  ret ptr %ret.ptr, !dbg !26
}

declare ptr @Stmt.Assign(i64)

declare i64 @TokenKind.Assign()

define ptr @mk_const_decl(ptr %0, ptr %1, i64 %2) !dbg !27 {
entry:
  %name = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %name, align 8, !dbg !26
  %value = alloca ptr, align 8, !dbg !26
  store ptr %1, ptr %value, align 8, !dbg !26
  %pos = alloca i64, align 8, !dbg !26
  store i64 %2, ptr %pos, align 8, !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %pos1 = load i64, ptr %pos, align 8, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 %pos1, ptr %field, align 8, !dbg !28
  %name2 = load ptr, ptr %name, align 8, !dbg !28
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !28
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 %v.i64, ptr %field3, align 8, !dbg !28
  %etag = call i64 @Option.None(), !dbg !28
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 %etag, ptr %field4, align 8, !dbg !28
  %value5 = load ptr, ptr %value, align 8, !dbg !28
  %v.i646 = ptrtoint ptr %value5 to i64, !dbg !28
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 %v.i646, ptr %field7, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  %enum.ptr = call ptr @Stmt.ConstDecl(i64 %struct.i64), !dbg !28
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !28
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28
}

declare ptr @Stmt.ConstDecl(i64)

declare i64 @Option.None()

define ptr @mk_return(ptr %0, i64 %1) !dbg !29 {
entry:
  %value = alloca ptr, align 8, !dbg !28
  store ptr %0, ptr %value, align 8, !dbg !28
  %pos = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %pos, align 8, !dbg !28
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %pos1 = load i64, ptr %pos, align 8, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 %pos1, ptr %field, align 8, !dbg !30
  %tag = call i64 @Option.Some(), !dbg !30
  %value2 = load ptr, ptr %value, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %value2 to i64, !dbg !30
  %shl = shl i64 %v.i64, 8, !dbg !30
  %enum = or i64 %shl, %tag, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 %enum, ptr %field3, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  %enum.ptr = call ptr @Stmt.Return(i64 %struct.i64), !dbg !30
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !30
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

declare ptr @Stmt.Return(i64)

declare i64 @Option.Some()

define ptr @mk_named_type(ptr %0, i64 %1) !dbg !31 {
entry:
  %name = alloca ptr, align 8, !dbg !30
  store ptr %0, ptr %name, align 8, !dbg !30
  %pos = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %pos, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %name1 = load ptr, ptr %name, align 8, !dbg !32
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !32
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %v.i64, ptr %field, align 8, !dbg !32
  %pos2 = load i64, ptr %pos, align 8, !dbg !32
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %pos2, ptr %field3, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %enum.ptr = call ptr @TypeExpr.Named(i64 %struct.i64), !dbg !32
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !32
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

declare ptr @TypeExpr.Named(i64)

define ptr @mk_ref_mut_type(ptr %0, i64 %1) !dbg !33 {
entry:
  %inner_name = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %inner_name, align 8, !dbg !32
  %pos = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %pos, align 8, !dbg !32
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %pos1 = load i64, ptr %pos, align 8, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 %pos1, ptr %field, align 8, !dbg !34
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 1, ptr %field2, align 8, !dbg !34
  %inner_name3 = load ptr, ptr %inner_name, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %inner_name3 to i64, !dbg !34
  %pos4 = load i64, ptr %pos, align 8, !dbg !34
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %a.ptr5 = inttoptr i64 %pos4 to ptr, !dbg !34
  %call = call ptr @mk_named_type(ptr %a.ptr, ptr %a.ptr5), !dbg !34
  %r.nat = ptrtoint ptr %call to i64, !dbg !34
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 %r.nat, ptr %field6, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %enum.ptr = call ptr @TypeExpr.Ref(i64 %struct.i64), !dbg !34
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !34
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

declare ptr @TypeExpr.Ref(i64)

define ptr @mk_if_block(ptr %0, ptr %1, i64 %2) !dbg !35 {
entry:
  %cond = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %cond, align 8, !dbg !34
  %stmts = alloca i64, align 8, !dbg !34
  store ptr %1, ptr %stmts, align 8, !dbg !34
  %pos = alloca i64, align 8, !dbg !34
  store i64 %2, ptr %pos, align 8, !dbg !34
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %stmts1 = load i64, ptr %stmts, align 8, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 %stmts1, ptr %field, align 8, !dbg !39
  %pos2 = load i64, ptr %pos, align 8, !dbg !39
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 %pos2, ptr %field3, align 8, !dbg !39
  %pos4 = load i64, ptr %pos, align 8, !dbg !39
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 %pos4, ptr %field5, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  %blk = alloca i64, align 8, !dbg !39
  store i64 %struct.i64, ptr %blk, align 8, !dbg !39
    #dbg_declare(ptr %blk, !37, !DIExpression(), !40)
  %struct6 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %pos7 = load i64, ptr %pos, align 8, !dbg !41
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 0, !dbg !41
  store i64 %pos7, ptr %field8, align 8, !dbg !41
  %cond9 = load ptr, ptr %cond, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %cond9 to i64, !dbg !41
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 1, !dbg !41
  store i64 %v.i64, ptr %field10, align 8, !dbg !41
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 2, !dbg !41
  store i64 %struct.i64, ptr %field11, align 8, !dbg !41
  %etag = call i64 @Option.None(), !dbg !41
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct6, i32 0, i32 3, !dbg !41
  store i64 %etag, ptr %field12, align 8, !dbg !41
  %struct.i6413 = ptrtoint ptr %struct6 to i64, !dbg !41
  %ife = alloca i64, align 8, !dbg !41
  store i64 %struct.i6413, ptr %ife, align 8, !dbg !41
    #dbg_declare(ptr %ife, !38, !DIExpression(), !42)
  %struct14 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !43
  %enum.ptr = call ptr @Expr.If(i64 %struct.i6413), !dbg !43
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !43
  %field15 = getelementptr inbounds nuw { i64 }, ptr %struct14, i32 0, i32 0, !dbg !43
  store i64 %enum.i64, ptr %field15, align 8, !dbg !43
  %struct.i6416 = ptrtoint ptr %struct14 to i64, !dbg !43
  %enum.ptr17 = call ptr @Stmt.Expr(i64 %struct.i6416), !dbg !43
  %enum.i6418 = ptrtoint ptr %enum.ptr17 to i64, !dbg !43
  %ret.ptr = inttoptr i64 %enum.i6418 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

declare ptr @Stmt.Expr(i64)

declare ptr @Expr.If(i64)

define ptr @mk_expr_stmt(ptr %0) !dbg !44 {
entry:
  %e = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %e, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !45
  %e1 = load ptr, ptr %e, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !45
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %v.i64, ptr %field, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %enum.ptr = call ptr @Stmt.Expr(i64 %struct.i64), !dbg !45
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !45
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45
}

define i64 @mk_field_init(ptr %0, ptr %1, i64 %2) !dbg !46 {
entry:
  %name = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %name, align 8, !dbg !45
  %value = alloca ptr, align 8, !dbg !45
  store ptr %1, ptr %value, align 8, !dbg !45
  %pos = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %pos, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %name1 = load ptr, ptr %name, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 %v.i64, ptr %field, align 8, !dbg !47
  %pos2 = load i64, ptr %pos, align 8, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 %pos2, ptr %field3, align 8, !dbg !47
  %value4 = load ptr, ptr %value, align 8, !dbg !47
  %v.i645 = ptrtoint ptr %value4 to i64, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 %v.i645, ptr %field6, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  ret i64 %struct.i64, !dbg !47
}

define i64 @mk_field_decl(ptr %0, i64 %1) !dbg !48 {
entry:
  %name = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %name, align 8, !dbg !47
  %pos = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %pos, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %name1 = load ptr, ptr %name, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %v.i64, ptr %field, align 8, !dbg !49
  %pos2 = load i64, ptr %pos, align 8, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %pos2, ptr %field3, align 8, !dbg !49
  %pos4 = load i64, ptr %pos, align 8, !dbg !49
  %a.ptr = inttoptr i64 %pos4 to ptr, !dbg !49
  %call = call ptr @mk_named_type(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !49
  %r.nat = ptrtoint ptr %call to i64, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 %r.nat, ptr %field5, align 8, !dbg !49
  %etag = call i64 @Option.None(), !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 %etag, ptr %field6, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

define ptr @ast_frame_struct_name(ptr %0) !dbg !50 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %fn_name, align 8, !dbg !49
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !51
  %concat = call ptr @__vela_string_concat(ptr %fn_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !51
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !51
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !51
  ret ptr %ret.ptr, !dbg !51
}

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @ast_ctor_fn_name(ptr %0) !dbg !52 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %fn_name, align 8, !dbg !51
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !53
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %fn_name1), !dbg !53
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !53
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !53
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !53
  %ret.ptr = inttoptr i64 %concat.i643 to ptr, !dbg !53
  ret ptr %ret.ptr, !dbg !53
}

define ptr @ast_poll_fn_name(ptr %0) !dbg !54 {
entry:
  %fn_name = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %fn_name, align 8, !dbg !53
  %fn_name1 = load ptr, ptr %fn_name, align 8, !dbg !55
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %fn_name1), !dbg !55
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !55
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !55
  ret ptr %ret.ptr, !dbg !55
}

define ptr @ast_pollable_field_name(i64 %0) !dbg !56 {
entry:
  %idx = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %idx, align 8, !dbg !55
  %idx1 = load i64, ptr %idx, align 8, !dbg !57
  %istr = call ptr @__vela_i64_to_string(i64 %idx1), !dbg !57
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !57
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !57
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !57
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !57
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !57
  %ret.ptr = inttoptr i64 %concat.i643 to ptr, !dbg !57
  ret ptr %ret.ptr, !dbg !57
}

define ptr @ast_arg_field_name(ptr %0) !dbg !58 {
entry:
  %pname = alloca ptr, align 8, !dbg !57
  store ptr %0, ptr %pname, align 8, !dbg !57
  %pname1 = load ptr, ptr %pname, align 8, !dbg !59
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %pname1), !dbg !59
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !59
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !59
  ret ptr %ret.ptr, !dbg !59
}

define ptr @segment_pr_name(i64 %0) !dbg !60 {
entry:
  %idx = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %idx, align 8, !dbg !59
  %idx1 = load i64, ptr %idx, align 8, !dbg !61
  %istr = call ptr @__vela_i64_to_string(i64 %idx1), !dbg !61
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !61
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !61
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !61
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !61
  ret ptr %ret.ptr, !dbg !61
}

define i1 @names_contains(ptr %0, ptr %1) !dbg !62 {
entry:
  %names = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %names, align 8, !dbg !61
  %n = alloca ptr, align 8, !dbg !61
  store ptr %1, ptr %n, align 8, !dbg !61
  %names1 = load i64, ptr %names, align 8, !dbg !63
  %len = call i64 @List.len(i64 %names1), !dbg !63
  %__iter_i = alloca i64, align 8, !dbg !63
  %x = alloca i64, align 8, !dbg !63
  store i64 0, ptr %__iter_i, align 8, !dbg !63
  br label %iter.cond, !dbg !63

iter.cond:                                        ; preds = %iter.inc, %entry
  %i = load i64, ptr %__iter_i, align 8, !dbg !63
  %cmp = icmp slt i64 %i, %len, !dbg !63
  br i1 %cmp, label %iter.body, label %iter.end, !dbg !63

iter.body:                                        ; preds = %iter.cond
  %i.cur = load i64, ptr %__iter_i, align 8, !dbg !63
  %elem = call i64 @List.__index(i64 %names1, i64 %i.cur), !dbg !63
  store i64 %elem, ptr %x, align 8, !dbg !63
  %x2 = load ptr, ptr %x, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %x2 to i64, !dbg !63
  %n3 = load ptr, ptr %n, align 8, !dbg !63
  %v.i644 = ptrtoint ptr %n3 to i64, !dbg !63
  %call = call i64 @str_eq(i64 %v.i64, i64 %v.i644), !dbg !63
  %cond = trunc i64 %call to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

iter.inc:                                         ; preds = %merge
  %i.inc = load i64, ptr %__iter_i, align 8, !dbg !64
  %i.next = add i64 %i.inc, 1, !dbg !64
  store i64 %i.next, ptr %__iter_i, align 8, !dbg !64
  br label %iter.cond, !dbg !64

iter.end:                                         ; preds = %iter.cond
  ret i1 false, !dbg !65

then:                                             ; preds = %iter.body
  ret i1 true, !dbg !64

else:                                             ; preds = %iter.body
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  br label %iter.inc, !dbg !64
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define i1 @is_async_fn(ptr %0) !dbg !66 {
entry:
  %fd = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %fd, align 8, !dbg !65
  %fd1 = load i64, ptr %fd, align 8, !dbg !65
  %xm.ptr = inttoptr i64 %fd1 to ptr, !dbg !65
  %fget = call i64 @FnDecl.__field_get_effect(ptr %xm.ptr), !dbg !65
  %match.res = alloca i64, align 8, !dbg !65
  store i64 0, ptr %match.res, align 8, !dbg !65
  %tag = and i64 %fget, 255, !dbg !65
  %tag.val = call i64 @Option.Some(), !dbg !65
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !65
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !65

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !67
  %r.i15 = trunc i64 %match.val to i1, !dbg !67
  ret i1 %r.i15, !dbg !67

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !65
  %call = call i64 @str_eq(i64 %payload, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !68
  %r.i1 = trunc i64 %call to i1, !dbg !68
  ret i1 %r.i1, !dbg !68

match.next:                                       ; preds = %entry
  %tag.val3 = call i64 @Option.None(), !dbg !68
  %match.cmp4 = icmp eq i64 %tag, %tag.val3, !dbg !68
  br i1 %match.cmp4, label %match.arm2, label %match.end, !dbg !68

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !67
}

declare i64 @FnDecl.__field_get_effect(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ast/async_ast_helpers.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mk_ident", linkageName: "mk_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 26, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "mk_int_lit", linkageName: "mk_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8}
!8 = !DILocalVariable(name: "s", scope: !6, file: !1, line: 30, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocation(line: 30, column: 5, scope: !6)
!11 = !DILocation(line: 30, scope: !6)
!12 = !DILocation(line: 31, column: 5, scope: !6)
!13 = distinct !DISubprogram(name: "mk_call", linkageName: "mk_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!14 = !{!15}
!15 = !DILocalVariable(name: "callee", scope: !13, file: !1, line: 35, type: !9)
!16 = !DILocation(line: 35, column: 5, scope: !13)
!17 = !DILocation(line: 35, scope: !13)
!18 = !DILocation(line: 36, column: 5, scope: !13)
!19 = distinct !DISubprogram(name: "mk_field", linkageName: "mk_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 46, column: 5, scope: !19)
!21 = distinct !DISubprogram(name: "mk_frame_field", linkageName: "mk_frame_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 50, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "mk_eq", linkageName: "mk_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 54, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "ast_mk_assign", linkageName: "ast_mk_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 60, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "mk_const_decl", linkageName: "mk_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 66, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "mk_return", linkageName: "mk_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 74, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "mk_named_type", linkageName: "mk_named_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 80, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "mk_ref_mut_type", linkageName: "mk_ref_mut_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 84, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "mk_if_block", linkageName: "mk_if_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !36)
!36 = !{!37, !38}
!37 = !DILocalVariable(name: "blk", scope: !35, file: !1, line: 90, type: !9)
!38 = !DILocalVariable(name: "ife", scope: !35, file: !1, line: 91, type: !9)
!39 = !DILocation(line: 90, column: 5, scope: !35)
!40 = !DILocation(line: 90, scope: !35)
!41 = !DILocation(line: 91, column: 5, scope: !35)
!42 = !DILocation(line: 91, scope: !35)
!43 = !DILocation(line: 95, column: 5, scope: !35)
!44 = distinct !DISubprogram(name: "mk_expr_stmt", linkageName: "mk_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 99, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "mk_field_init", linkageName: "mk_field_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 103, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "mk_field_decl", linkageName: "mk_field_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 107, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "ast_frame_struct_name", linkageName: "ast_frame_struct_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 116, column: 56, scope: !50)
!52 = distinct !DISubprogram(name: "ast_ctor_fn_name", linkageName: "ast_ctor_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 117, column: 51, scope: !52)
!54 = distinct !DISubprogram(name: "ast_poll_fn_name", linkageName: "ast_poll_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 118, column: 51, scope: !54)
!56 = distinct !DISubprogram(name: "ast_pollable_field_name", linkageName: "ast_pollable_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 119, column: 51, scope: !56)
!58 = distinct !DISubprogram(name: "ast_arg_field_name", linkageName: "ast_arg_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 120, column: 51, scope: !58)
!60 = distinct !DISubprogram(name: "segment_pr_name", linkageName: "segment_pr_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 121, column: 43, scope: !60)
!62 = distinct !DISubprogram(name: "names_contains", linkageName: "names_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 124, column: 5, scope: !62)
!64 = !DILocation(line: 125, column: 27, scope: !62)
!65 = !DILocation(line: 127, column: 5, scope: !62)
!66 = distinct !DISubprogram(name: "is_async_fn", linkageName: "is_async_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 133, column: 26, scope: !66)
!68 = !DILocation(line: 132, column: 29, scope: !66)
