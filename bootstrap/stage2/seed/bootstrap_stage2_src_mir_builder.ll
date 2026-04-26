; ModuleID = 'bootstrap/stage2/src/mir/builder.vl'
source_filename = "bootstrap/stage2/src/mir/builder.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%HirStmt = type { i8, i64 }
%HirExpr = type { i8, i64 }
%MirTermKind = type { i8, i64 }

@TYPE_VOID = external global i64
@TYPE_I64 = external global i64
@TYPE_BOOL = external global i64
@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"_t\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop_cond\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop_body\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop_exit\00" }>
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop_body\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"loop_exit\00" }>
@_mir_fn_name = global i64 0
@_mir_blocks = global i64 0
@_mir_locals = global i64 0
@_mir_stmts = global i64 0
@_mir_params = global i64 0
@_struct_borrow_errors = global i64 0
@_struct_lifetime_errors = global i64 0
@_struct_escape_errors = global i64 0
@_struct_dce_blocks = global i64 0
@_struct_dce_stmts = global i64 0
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"_ret\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare ptr @__vela_i64_to_string(i64)

define internal ptr @safe_const_unit() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !8
  %etag = call i64 @MirConstKind.Unit(), !dbg !8
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !8
  store i64 %etag, ptr %field, align 8, !dbg !8
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !8
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !8
  store i64 %TYPE_VOID, ptr %field1, align 8, !dbg !8
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !8
  %c = alloca i64, align 8, !dbg !8
  store i64 %struct.i64, ptr %c, align 8, !dbg !8
    #dbg_declare(ptr %c, !6, !DIExpression(), !9)
  %enum.ptr = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !10
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !10
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !10
  ret ptr %ret.ptr, !dbg !10
}

declare noalias ptr @malloc(i32)

declare i64 @MirConstKind.Unit()

declare ptr @MirOp.Constant(i64)

define i64 @MirBuilder.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !10
  %name = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %name, !dbg !10
}

define i64 @MirBuilder.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !10
  %ret_type = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %ret_type, !dbg !10
}

define i64 @MirBuilder.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !10
  %locals = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %locals, !dbg !10
}

define i64 @MirBuilder.__field_set_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !10
  %params = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %params, !dbg !10
}

define i64 @MirBuilder.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_next_local_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !10
  %next_local_id = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %next_local_id, !dbg !10
}

define i64 @MirBuilder.__field_set_next_local_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_block_labels(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !10
  %block_labels = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %block_labels, !dbg !10
}

define i64 @MirBuilder.__field_set_block_labels(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_block_terminators(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !10
  %block_terminators = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %block_terminators, !dbg !10
}

define i64 @MirBuilder.__field_set_block_terminators(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_block_terminated(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !10
  %block_terminated = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %block_terminated, !dbg !10
}

define i64 @MirBuilder.__field_set_block_terminated(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_next_block_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !10
  %next_block_id = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %next_block_id, !dbg !10
}

define i64 @MirBuilder.__field_set_next_block_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_current_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !10
  %current_block = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %current_block, !dbg !10
}

define i64 @MirBuilder.__field_set_current_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_all_stmts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !10
  %all_stmts = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %all_stmts, !dbg !10
}

define i64 @MirBuilder.__field_set_all_stmts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_stmt_block_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !10
  %stmt_block_ids = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %stmt_block_ids, !dbg !10
}

define i64 @MirBuilder.__field_set_stmt_block_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_loop_cond_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !10
  %loop_cond_blocks = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %loop_cond_blocks, !dbg !10
}

define i64 @MirBuilder.__field_set_loop_cond_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_loop_exit_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !10
  %loop_exit_blocks = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %loop_exit_blocks, !dbg !10
}

define i64 @MirBuilder.__field_set_loop_exit_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_binding_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !10
  %binding_ids = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %binding_ids, !dbg !10
}

define i64 @MirBuilder.__field_set_binding_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define i64 @MirBuilder.__field_get_local_ids(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !10
  %local_ids = load i64, ptr %f.ptr, align 8, !dbg !10
  ret i64 %local_ids, !dbg !10
}

define i64 @MirBuilder.__field_set_local_ids(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !10
  store i64 %1, ptr %f.ptr, align 8, !dbg !10
  ret i64 0, !dbg !10
}

define void @MirBuilder.run(ptr %0, ptr %1) !dbg !11 {
entry:
  %self = alloca ptr, align 8, !dbg !10
  store ptr %0, ptr %self, align 8, !dbg !10
  %f = alloca ptr, align 8, !dbg !10
  store ptr %1, ptr %f, align 8, !dbg !10
  %f1 = load i64, ptr %f, align 8, !dbg !21
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !21
  %fget = call i64 @FnHirDecl.__field_get_params(ptr %xm.ptr), !dbg !21
  %call = call i64 @List.len(i64 %fget), !dbg !21
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21
  br label %for.cond, !dbg !21

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !21
  %cmp = icmp slt i64 %i2, %call, !dbg !21
  br i1 %cmp, label %for.body, label %for.end, !dbg !21

for.body:                                         ; preds = %for.cond
  %f3 = load i64, ptr %f, align 8, !dbg !22
  %xm.ptr4 = inttoptr i64 %f3 to ptr, !dbg !22
  %fget5 = call i64 @FnHirDecl.__field_get_params(ptr %xm.ptr4), !dbg !22
  %i6 = load i64, ptr %i, align 8, !dbg !22
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !22
  %p = alloca i64, align 8, !dbg !22
  store i64 %idx, ptr %p, align 8, !dbg !22
    #dbg_declare(ptr %p, !13, !DIExpression(), !23)
  %call7 = call i64 @HirParam.__field_get_name(i64 %idx), !dbg !24
  %p_name = alloca i64, align 8, !dbg !24
  store i64 %call7, ptr %p_name, align 8, !dbg !24
    #dbg_declare(ptr %p_name, !14, !DIExpression(), !25)
  %call8 = call i64 @HirParam.__field_get_typ(i64 %idx), !dbg !26
  %p_typ = alloca i64, align 8, !dbg !26
  store i64 %call8, ptr %p_typ, align 8, !dbg !26
    #dbg_declare(ptr %p_typ, !15, !DIExpression(), !27)
  %call9 = call i64 @HirParam.__field_get_id(i64 %idx), !dbg !28
  %p_id = alloca i64, align 8, !dbg !28
  store i64 %call9, ptr %p_id, align 8, !dbg !28
    #dbg_declare(ptr %p_id, !16, !DIExpression(), !29)
  %self10 = load ptr, ptr %self, align 8, !dbg !30
  %v.i64 = ptrtoint ptr %self10 to i64, !dbg !30
  %etag = call i64 @MirLocalKind.Parameter(), !dbg !30
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !30
  %a.ptr11 = inttoptr i64 %call7 to ptr, !dbg !30
  %a.ptr12 = inttoptr i64 %call8 to ptr, !dbg !30
  %a.ptr13 = inttoptr i64 %etag to ptr, !dbg !30
  %call14 = call i64 @MirBuilder.new_named_local(ptr %a.ptr, ptr %a.ptr11, ptr %a.ptr12, ptr %a.ptr13), !dbg !30
  %lid = alloca i64, align 8, !dbg !30
  store i64 %call14, ptr %lid, align 8, !dbg !30
    #dbg_declare(ptr %lid, !17, !DIExpression(), !31)
  %self15 = load ptr, ptr %self, align 8, !dbg !30
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !30
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !30
  %params = load i64, ptr %field, align 8, !dbg !30
  %etag17 = call i64 @MirLocalKind.Parameter(), !dbg !30
  %call18 = call i64 @new_local(i64 %call14, i64 %call7, i64 %call8, i64 %etag17), !dbg !30
  %call19 = call i64 @List.push(i64 %params, i64 %call18), !dbg !30
  %self20 = load ptr, ptr %self, align 8, !dbg !30
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !30
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !30
  call void @MirBuilder.bind(ptr %a.ptr22, i64 %call9, i64 %call14), !dbg !30
  br label %for.inc, !dbg !30

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !30
  %i.next = add i64 %i.cur, 1, !dbg !30
  store i64 %i.next, ptr %i, align 8, !dbg !30
  br label %for.cond, !dbg !30

for.end:                                          ; preds = %for.cond
  %self23 = load ptr, ptr %self, align 8, !dbg !30
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !30
  %f25 = load i64, ptr %f, align 8, !dbg !30
  %xm.ptr26 = inttoptr i64 %f25 to ptr, !dbg !30
  %fget27 = call i64 @FnHirDecl.__field_get_body(ptr %xm.ptr26), !dbg !30
  %a.ptr28 = inttoptr i64 %v.i6424 to ptr, !dbg !30
  %a.ptr29 = inttoptr i64 %fget27 to ptr, !dbg !30
  call void @MirBuilder.build_block_stmts(ptr %a.ptr28, ptr %a.ptr29), !dbg !30
  %self30 = load ptr, ptr %self, align 8, !dbg !30
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !30
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !30
  %call33 = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr32), !dbg !30
  %p.nat = zext i1 %call33 to i64, !dbg !30
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !30
  %not = zext i1 %not.cmp to i64, !dbg !30
  %cond = trunc i64 %not to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %for.end
  %f34 = load i64, ptr %f, align 8, !dbg !32
  %call35 = call i64 @FnHirDecl.__field_get_body(i64 %f34), !dbg !32
  %f_body = alloca i64, align 8, !dbg !32
  store i64 %call35, ptr %f_body, align 8, !dbg !32
    #dbg_declare(ptr %f_body, !18, !DIExpression(), !33)
  %call36 = call i64 @BlockHirExpr.__field_get_result(i64 %call35), !dbg !32
  %match.res = alloca i64, align 8, !dbg !32
  store i64 0, ptr %match.res, align 8, !dbg !32
  %tag = and i64 %call36, 255, !dbg !32
  %tag.val = call i64 @Option.Some(), !dbg !32
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !32
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !32

else:                                             ; preds = %for.end
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !34
  ret void, !dbg !34

match.end:                                        ; preds = %match.arm57, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !34
  br label %merge, !dbg !34

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call36, 8, !dbg !32
  %self37 = load ptr, ptr %self, align 8, !dbg !35
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !35
  %call39 = call i64 @MirBuilder.build_expr(i64 %v.i6438, i64 %payload), !dbg !35
  %val = alloca i64, align 8, !dbg !35
  store i64 %call39, ptr %val, align 8, !dbg !35
    #dbg_declare(ptr %val, !19, !DIExpression(), !36)
  %call40 = call i64 @hir_expr_pos(i64 %payload), !dbg !34
  %pos = alloca i64, align 8, !dbg !34
  store i64 %call40, ptr %pos, align 8, !dbg !34
    #dbg_declare(ptr %pos, !20, !DIExpression(), !37)
  %self41 = load ptr, ptr %self, align 8, !dbg !34
  %v.i6442 = ptrtoint ptr %self41 to i64, !dbg !34
  %call43 = call i64 @local_place(i64 0), !dbg !34
  %call44 = call i64 @use_operand(i64 %call39), !dbg !34
  %a.ptr45 = inttoptr i64 %v.i6442 to ptr, !dbg !34
  %a.ptr46 = inttoptr i64 %call43 to ptr, !dbg !34
  %a.ptr47 = inttoptr i64 %call44 to ptr, !dbg !34
  %a.ptr48 = inttoptr i64 %call40 to ptr, !dbg !34
  call void @MirBuilder.emit_assign(ptr %a.ptr45, ptr %a.ptr46, ptr %a.ptr47, ptr %a.ptr48), !dbg !34
  %self49 = load ptr, ptr %self, align 8, !dbg !34
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !34
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field51 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 1, ptr %field51, align 8, !dbg !34
  %call52 = call i64 @local_place(i64 0), !dbg !34
  %call53 = call i64 @place_operand(i64 %call52), !dbg !34
  %field54 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 %call53, ptr %field54, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %enum.ptr = call ptr @MirTermKind.Return(i64 %struct.i64), !dbg !34
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !34
  %a.ptr55 = inttoptr i64 %v.i6450 to ptr, !dbg !34
  %a.ptr56 = inttoptr i64 %enum.i64 to ptr, !dbg !34
  call void @MirBuilder.terminate_block(ptr %a.ptr55, ptr %a.ptr56), !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  br label %match.end, !dbg !34

match.next:                                       ; preds = %then
  %tag.val58 = call i64 @Option.None(), !dbg !34
  %match.cmp59 = icmp eq i64 %tag, %tag.val58, !dbg !34
  br i1 %match.cmp59, label %match.arm57, label %match.end, !dbg !34

match.arm57:                                      ; preds = %match.next
  %self60 = load ptr, ptr %self, align 8, !dbg !34
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !34
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !34
  call void @MirBuilder.terminate_void_return(ptr %a.ptr62), !dbg !34
  store i64 0, ptr %match.res, align 8, !dbg !34
  br label %match.end, !dbg !34
}

declare i64 @List.len(i64)

declare i64 @FnHirDecl.__field_get_params(i64)

declare i64 @List.__index(i64, i64)

declare i64 @HirParam.__field_get_name(i64)

declare i64 @HirParam.__field_get_typ(i64)

declare i64 @HirParam.__field_get_id(i64)

define i64 @MirBuilder.new_named_local(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !38 {
entry:
  %self = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %self, align 8, !dbg !41
  %name = alloca ptr, align 8, !dbg !41
  store ptr %1, ptr %name, align 8, !dbg !41
  %typ = alloca ptr, align 8, !dbg !41
  store i64 %2, ptr %typ, align 8, !dbg !41
  %kind = alloca i64, align 8, !dbg !41
  store i64 %3, ptr %kind, align 8, !dbg !41
  %self1 = load ptr, ptr %self, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !46
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !46
  %next_local_id = load i64, ptr %field, align 8, !dbg !46
  %id = alloca i64, align 8, !dbg !46
  store i64 %next_local_id, ptr %id, align 8, !dbg !46
    #dbg_declare(ptr %id, !40, !DIExpression(), !47)
  %self2 = load ptr, ptr %self, align 8, !dbg !48
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !48
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !48
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !48
  %next_local_id6 = load i64, ptr %field5, align 8, !dbg !48
  %add = add i64 %next_local_id6, 1, !dbg !48
  %self7 = load ptr, ptr %self, align 8, !dbg !48
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !48
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !48
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !48
  store i64 %add, ptr %field10, align 8, !dbg !48
  %self11 = load ptr, ptr %self, align 8, !dbg !48
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !48
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !48
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !48
  %locals = load i64, ptr %field14, align 8, !dbg !48
  %name15 = load ptr, ptr %name, align 8, !dbg !48
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !48
  %typ17 = load ptr, ptr %typ, align 8, !dbg !48
  %v.i6418 = ptrtoint ptr %typ17 to i64, !dbg !48
  %kind19 = load i64, ptr %kind, align 8, !dbg !48
  %call = call i64 @new_local(i64 %next_local_id, i64 %v.i6416, i64 %v.i6418, i64 %kind19), !dbg !48
  %call20 = call i64 @List.push(i64 %locals, i64 %call), !dbg !48
  ret i64 %next_local_id, !dbg !49
}

declare i64 @MirLocalKind.Parameter()

declare i64 @List.push(i64, i64)

declare i64 @new_local(i64, i64, i64, i64)

define void @MirBuilder.bind(ptr %0, i64 %1, i64 %2) !dbg !50 {
entry:
  %self = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %self, align 8, !dbg !49
  %binding_id = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %binding_id, align 8, !dbg !49
  %local_id = alloca i64, align 8, !dbg !49
  store i64 %2, ptr %local_id, align 8, !dbg !49
  %self1 = load ptr, ptr %self, align 8, !dbg !49
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !49
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !49
  %binding_ids = load i64, ptr %field, align 8, !dbg !49
  %binding_id2 = load i64, ptr %binding_id, align 8, !dbg !49
  %call = call i64 @List.push(i64 %binding_ids, i64 %binding_id2), !dbg !49
  %self3 = load ptr, ptr %self, align 8, !dbg !49
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !49
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 15, !dbg !49
  %local_ids = load i64, ptr %field6, align 8, !dbg !49
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !49
  %call8 = call i64 @List.push(i64 %local_ids, i64 %local_id7), !dbg !49
  ret void, !dbg !49
}

define void @MirBuilder.build_block_stmts(ptr %0, ptr %1) !dbg !51 {
entry:
  %self = alloca ptr, align 8, !dbg !54
  store ptr %0, ptr %self, align 8, !dbg !54
  %b = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %b, align 8, !dbg !54
  %b1 = load i64, ptr %b, align 8, !dbg !58
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !58
  %fget = call i64 @BlockHirExpr.__field_get_stmts(ptr %xm.ptr), !dbg !58
  %call = call i64 @List.len(i64 %fget), !dbg !58
  %i = alloca i64, align 8, !dbg !58
  store i64 0, ptr %i, align 8, !dbg !58
  br label %for.cond, !dbg !58

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !58
  %cmp = icmp slt i64 %i2, %call, !dbg !58
  br i1 %cmp, label %for.body, label %for.end, !dbg !58

for.body:                                         ; preds = %for.cond
  %self3 = load ptr, ptr %self, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !58
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !58
  %call4 = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !58
  %p.nat = zext i1 %call4 to i64, !dbg !58
  %cond = trunc i64 %p.nat to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !59
  %i.next = add i64 %i.cur, 1, !dbg !59
  store i64 %i.next, ptr %i, align 8, !dbg !59
  br label %for.cond, !dbg !59

for.end:                                          ; preds = %for.cond
  ret void, !dbg !59

then:                                             ; preds = %for.body
  ret void, !dbg !60

else:                                             ; preds = %for.body
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %b5 = load i64, ptr %b, align 8, !dbg !59
  %xm.ptr6 = inttoptr i64 %b5 to ptr, !dbg !59
  %fget7 = call i64 @BlockHirExpr.__field_get_stmts(ptr %xm.ptr6), !dbg !59
  %i8 = load i64, ptr %i, align 8, !dbg !59
  %idx = call i64 @List.__index(i64 %fget7, i64 %i8), !dbg !59
  %s = alloca i64, align 8, !dbg !59
  store i64 %idx, ptr %s, align 8, !dbg !59
    #dbg_declare(ptr %s, !53, !DIExpression(), !61)
  %self9 = load ptr, ptr %self, align 8, !dbg !59
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !59
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !59
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !59
  call void @MirBuilder.build_stmt(ptr %a.ptr11, ptr %a.ptr12), !dbg !59
  br label %for.inc, !dbg !59
}

declare i64 @FnHirDecl.__field_get_body(i64)

define i1 @MirBuilder.current_block_terminated(ptr %0) !dbg !62 {
entry:
  %self = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %self, align 8, !dbg !63
  %self1 = load ptr, ptr %self, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !63
  %current_block = load i64, ptr %field, align 8, !dbg !63
  %self2 = load ptr, ptr %self, align 8, !dbg !63
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !63
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !63
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !63
  %next_block_id = load i64, ptr %field5, align 8, !dbg !63
  %ge = icmp sge i64 %current_block, %next_block_id, !dbg !63
  %ge.i64 = zext i1 %ge to i64, !dbg !63
  %cond = trunc i64 %ge.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  ret i1 false, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !69

merge:                                            ; preds = %else
  %self6 = load ptr, ptr %self, align 8, !dbg !70
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !70
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !70
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !70
  %block_terminated = load i64, ptr %field9, align 8, !dbg !70
  %self10 = load ptr, ptr %self, align 8, !dbg !70
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !70
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !70
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !70
  %current_block14 = load i64, ptr %field13, align 8, !dbg !70
  %idx = call i64 @List.__index(i64 %block_terminated, i64 %current_block14), !dbg !70
  %r.i1 = trunc i64 %idx to i1, !dbg !70
  ret i1 %r.i1, !dbg !70
}

declare i64 @BlockHirExpr.__field_get_result(i64)

declare i64 @Option.Some()

declare i64 @MirBuilder.build_expr(i64, i64)

declare i64 @hir_expr_pos(i64)

define void @MirBuilder.emit_assign(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !71 {
entry:
  %self = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %self, align 8, !dbg !74
  %dest = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %dest, align 8, !dbg !74
  %rval = alloca ptr, align 8, !dbg !74
  store i64 %2, ptr %rval, align 8, !dbg !74
  %pos = alloca i64, align 8, !dbg !74
  store i64 %3, ptr %pos, align 8, !dbg !74
  %self1 = load ptr, ptr %self, align 8, !dbg !74
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !74
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !74
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !74
  %p.nat = zext i1 %call to i64, !dbg !74
  %cond = trunc i64 %p.nat to i1, !dbg !74
  br i1 %cond, label %then, label %else, !dbg !74

then:                                             ; preds = %entry
  ret void, !dbg !78

else:                                             ; preds = %entry
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !79
  %dest3 = load i64, ptr %dest, align 8, !dbg !79
  %rval4 = load ptr, ptr %rval, align 8, !dbg !79
  %v.i645 = ptrtoint ptr %rval4 to i64, !dbg !79
  %call6 = call i64 @mk_assign(i64 %pos2, i64 %dest3, i64 %v.i645), !dbg !79
  %stmt = alloca i64, align 8, !dbg !79
  store i64 %call6, ptr %stmt, align 8, !dbg !79
    #dbg_declare(ptr %stmt, !73, !DIExpression(), !80)
  %self7 = load ptr, ptr %self, align 8, !dbg !79
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !79
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !79
  %all_stmts = load i64, ptr %field, align 8, !dbg !79
  %call9 = call i64 @List.push(i64 %all_stmts, i64 %call6), !dbg !79
  %self10 = load ptr, ptr %self, align 8, !dbg !79
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !79
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !79
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 11, !dbg !79
  %stmt_block_ids = load i64, ptr %field13, align 8, !dbg !79
  %self14 = load ptr, ptr %self, align 8, !dbg !79
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !79
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !79
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 9, !dbg !79
  %current_block = load i64, ptr %field17, align 8, !dbg !79
  %call18 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !79
  ret void, !dbg !79
}

declare i64 @local_place(i64)

declare i64 @use_operand(i64)

define void @MirBuilder.terminate_block(ptr %0, i64 %1) !dbg !64 {
entry:
  %self = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %self, align 8, !dbg !81
  %kind = alloca ptr, align 8, !dbg !81
  store i64 %1, ptr %kind, align 8, !dbg !81
  %self1 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !81
  %p.nat = zext i1 %call to i64, !dbg !81
  %cond = trunc i64 %p.nat to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret void, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !84
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !84
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !84
  %current_block = load i64, ptr %field, align 8, !dbg !84
  %target = alloca i64, align 8, !dbg !84
  store i64 %current_block, ptr %target, align 8, !dbg !84
    #dbg_declare(ptr %target, !66, !DIExpression(), !85)
  %new_terms = alloca i64, align 8, !dbg !86
  %call4 = call i64 @List.new(), !dbg !86
  store i64 %call4, ptr %new_terms, align 8, !dbg !86
    #dbg_declare(ptr %new_terms, !67, !DIExpression(), !87)
  %new_flags = alloca i64, align 8, !dbg !88
  %call5 = call i64 @List.new(), !dbg !88
  store i64 %call5, ptr %new_flags, align 8, !dbg !88
    #dbg_declare(ptr %new_flags, !68, !DIExpression(), !89)
  %self6 = load ptr, ptr %self, align 8, !dbg !90
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !90
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !90
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 8, !dbg !90
  %next_block_id = load i64, ptr %field9, align 8, !dbg !90
  %i = alloca i64, align 8, !dbg !90
  store i64 0, ptr %i, align 8, !dbg !90
  br label %for.cond, !dbg !90

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !90
  %cmp = icmp slt i64 %i10, %next_block_id, !dbg !90
  br i1 %cmp, label %for.body, label %for.end, !dbg !90

for.body:                                         ; preds = %for.cond
  %i11 = load i64, ptr %i, align 8, !dbg !90
  %eq = icmp eq i64 %i11, %current_block, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !90
  br i1 %cond12, label %then13, label %else14, !dbg !90

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %i, align 8, !dbg !90
  %i.next = add i64 %i.cur, 1, !dbg !90
  store i64 %i.next, ptr %i, align 8, !dbg !90
  br label %for.cond, !dbg !90

for.end:                                          ; preds = %for.cond
  %new_terms38 = load i64, ptr %new_terms, align 8, !dbg !91
  %self39 = load ptr, ptr %self, align 8, !dbg !91
  %v.i6440 = ptrtoint ptr %self39 to i64, !dbg !91
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !91
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 6, !dbg !91
  store i64 %new_terms38, ptr %field42, align 8, !dbg !91
  %new_flags43 = load i64, ptr %new_flags, align 8, !dbg !63
  %self44 = load ptr, ptr %self, align 8, !dbg !63
  %v.i6445 = ptrtoint ptr %self44 to i64, !dbg !63
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !63
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 7, !dbg !63
  store i64 %new_flags43, ptr %field47, align 8, !dbg !63
  ret void, !dbg !63

then13:                                           ; preds = %for.body
  %new_terms16 = load i64, ptr %new_terms, align 8, !dbg !90
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !90
  %kind17 = load ptr, ptr %kind, align 8, !dbg !90
  %v.i6418 = ptrtoint ptr %kind17 to i64, !dbg !90
  %field19 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !90
  store i64 %v.i6418, ptr %field19, align 8, !dbg !90
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !90
  %call20 = call i64 @List.push(i64 %new_terms16, i64 %struct.i64), !dbg !90
  %new_flags21 = load i64, ptr %new_flags, align 8, !dbg !90
  %call22 = call i64 @List.push(i64 %new_flags21, i64 1), !dbg !90
  br label %merge15, !dbg !90

else14:                                           ; preds = %for.body
  %new_terms23 = load i64, ptr %new_terms, align 8, !dbg !90
  %self24 = load ptr, ptr %self, align 8, !dbg !90
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !90
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !90
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 6, !dbg !90
  %block_terminators = load i64, ptr %field27, align 8, !dbg !90
  %i28 = load i64, ptr %i, align 8, !dbg !90
  %idx = call i64 @List.__index(i64 %block_terminators, i64 %i28), !dbg !90
  %call29 = call i64 @List.push(i64 %new_terms23, i64 %idx), !dbg !90
  %new_flags30 = load i64, ptr %new_flags, align 8, !dbg !90
  %self31 = load ptr, ptr %self, align 8, !dbg !90
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !90
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !90
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 7, !dbg !90
  %block_terminated = load i64, ptr %field34, align 8, !dbg !90
  %i35 = load i64, ptr %i, align 8, !dbg !90
  %idx36 = call i64 @List.__index(i64 %block_terminated, i64 %i35), !dbg !90
  %call37 = call i64 @List.push(i64 %new_flags30, i64 %idx36), !dbg !90
  br label %merge15, !dbg !90

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %call22, %then13 ], [ %call37, %else14 ], !dbg !90
  br label %for.inc, !dbg !90
}

declare ptr @MirTermKind.Return(i64)

declare i64 @place_operand(i64)

declare i64 @Option.None()

define void @MirBuilder.terminate_void_return(ptr %0) !dbg !92 {
entry:
  %self = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %self, align 8, !dbg !93
  %self1 = load ptr, ptr %self, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !93
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 0, ptr %field, align 8, !dbg !93
  %call = call ptr @safe_const_unit(), !dbg !93
  %r.nat = ptrtoint ptr %call to i64, !dbg !93
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !93
  store i64 %r.nat, ptr %field2, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  %enum.ptr = call ptr @MirTermKind.Return(i64 %struct.i64), !dbg !93
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !93
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %a.ptr3 = inttoptr i64 %enum.i64 to ptr, !dbg !93
  call void @MirBuilder.terminate_block(ptr %a.ptr, ptr %a.ptr3), !dbg !93
  ret void, !dbg !93
}

define i64 @MirBuilder.finish(ptr %0) !dbg !97 {
entry:
  %self = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %self, align 8, !dbg !34
  %body = alloca i64, align 8, !dbg !105
  %self1 = load ptr, ptr %self, align 8, !dbg !105
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !105
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !105
  %name = load i64, ptr %field, align 8, !dbg !105
  %self2 = load ptr, ptr %self, align 8, !dbg !105
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !105
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !105
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !105
  %ret_type = load i64, ptr %field5, align 8, !dbg !105
  %call = call i64 @new_body(i64 %name, i64 %ret_type), !dbg !105
  store i64 %call, ptr %body, align 8, !dbg !105
    #dbg_declare(ptr %body, !99, !DIExpression(), !106)
  %body6 = load i64, ptr %body, align 8, !dbg !107
  %call7 = call i64 @MirBody.__field_get_params(i64 %body6), !dbg !107
  %body_params = alloca i64, align 8, !dbg !107
  store i64 %call7, ptr %body_params, align 8, !dbg !107
    #dbg_declare(ptr %body_params, !100, !DIExpression(), !108)
  %body8 = load i64, ptr %body, align 8, !dbg !109
  %call9 = call i64 @MirBody.__field_get_locals(i64 %body8), !dbg !109
  %body_locals = alloca i64, align 8, !dbg !109
  store i64 %call9, ptr %body_locals, align 8, !dbg !109
    #dbg_declare(ptr %body_locals, !101, !DIExpression(), !110)
  %body10 = load i64, ptr %body, align 8, !dbg !111
  %call11 = call i64 @MirBody.__field_get_blocks(i64 %body10), !dbg !111
  %body_blocks = alloca i64, align 8, !dbg !111
  store i64 %call11, ptr %body_blocks, align 8, !dbg !111
    #dbg_declare(ptr %body_blocks, !102, !DIExpression(), !112)
  %self12 = load ptr, ptr %self, align 8, !dbg !113
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !113
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !113
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !113
  %params = load i64, ptr %field15, align 8, !dbg !113
  %call16 = call i64 @List.len(i64 %params), !dbg !113
  %i = alloca i64, align 8, !dbg !113
  store i64 0, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.cond:                                         ; preds = %for.inc, %entry
  %i17 = load i64, ptr %i, align 8, !dbg !113
  %cmp = icmp slt i64 %i17, %call16, !dbg !113
  br i1 %cmp, label %for.body, label %for.end, !dbg !113

for.body:                                         ; preds = %for.cond
  %self18 = load ptr, ptr %self, align 8, !dbg !113
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !113
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !113
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !113
  %params22 = load i64, ptr %field21, align 8, !dbg !113
  %i23 = load i64, ptr %i, align 8, !dbg !113
  %idx = call i64 @List.__index(i64 %params22, i64 %i23), !dbg !113
  %call24 = call i64 @List.push(i64 %call7, i64 %idx), !dbg !113
  br label %for.inc, !dbg !113

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !113
  %i.next = add i64 %i.cur, 1, !dbg !113
  store i64 %i.next, ptr %i, align 8, !dbg !113
  br label %for.cond, !dbg !113

for.end:                                          ; preds = %for.cond
  %self25 = load ptr, ptr %self, align 8, !dbg !114
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !114
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !114
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !114
  %locals = load i64, ptr %field28, align 8, !dbg !114
  %call29 = call i64 @List.len(i64 %locals), !dbg !114
  %i30 = alloca i64, align 8, !dbg !114
  store i64 0, ptr %i30, align 8, !dbg !114
  br label %for.cond31, !dbg !114

for.cond31:                                       ; preds = %for.inc33, %for.end
  %i35 = load i64, ptr %i30, align 8, !dbg !114
  %cmp36 = icmp slt i64 %i35, %call29, !dbg !114
  br i1 %cmp36, label %for.body32, label %for.end34, !dbg !114

for.body32:                                       ; preds = %for.cond31
  %self37 = load ptr, ptr %self, align 8, !dbg !114
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !114
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !114
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !114
  %locals41 = load i64, ptr %field40, align 8, !dbg !114
  %i42 = load i64, ptr %i30, align 8, !dbg !114
  %idx43 = call i64 @List.__index(i64 %locals41, i64 %i42), !dbg !114
  %call44 = call i64 @List.push(i64 %call9, i64 %idx43), !dbg !114
  br label %for.inc33, !dbg !114

for.inc33:                                        ; preds = %for.body32
  %i.cur45 = load i64, ptr %i30, align 8, !dbg !114
  %i.next46 = add i64 %i.cur45, 1, !dbg !114
  store i64 %i.next46, ptr %i30, align 8, !dbg !114
  br label %for.cond31, !dbg !114

for.end34:                                        ; preds = %for.cond31
  %self47 = load ptr, ptr %self, align 8, !dbg !115
  %v.i6448 = ptrtoint ptr %self47 to i64, !dbg !115
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !115
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 8, !dbg !115
  %next_block_id = load i64, ptr %field50, align 8, !dbg !115
  %bid = alloca i64, align 8, !dbg !115
  store i64 0, ptr %bid, align 8, !dbg !115
  br label %for.cond51, !dbg !115

for.cond51:                                       ; preds = %for.inc53, %for.end34
  %i55 = load i64, ptr %bid, align 8, !dbg !115
  %cmp56 = icmp slt i64 %i55, %next_block_id, !dbg !115
  br i1 %cmp56, label %for.body52, label %for.end54, !dbg !115

for.body52:                                       ; preds = %for.cond51
  %blk = alloca i64, align 8, !dbg !116
  %bid57 = load i64, ptr %bid, align 8, !dbg !116
  %self58 = load ptr, ptr %self, align 8, !dbg !116
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !116
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !116
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 5, !dbg !116
  %block_labels = load i64, ptr %field61, align 8, !dbg !116
  %bid62 = load i64, ptr %bid, align 8, !dbg !116
  %idx63 = call i64 @List.__index(i64 %block_labels, i64 %bid62), !dbg !116
  %call64 = call i64 @new_block(i64 %bid57, i64 %idx63), !dbg !116
  store i64 %call64, ptr %blk, align 8, !dbg !116
    #dbg_declare(ptr %blk, !103, !DIExpression(), !117)
  %blk65 = load i64, ptr %blk, align 8, !dbg !118
  %call66 = call i64 @MirBlock.__field_get_stmts(i64 %blk65), !dbg !118
  %blk_stmts = alloca i64, align 8, !dbg !118
  store i64 %call66, ptr %blk_stmts, align 8, !dbg !118
    #dbg_declare(ptr %blk_stmts, !104, !DIExpression(), !119)
  %self67 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6468 = ptrtoint ptr %self67 to i64, !dbg !120
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !120
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 10, !dbg !120
  %all_stmts = load i64, ptr %field70, align 8, !dbg !120
  %call71 = call i64 @List.len(i64 %all_stmts), !dbg !120
  %si = alloca i64, align 8, !dbg !120
  store i64 0, ptr %si, align 8, !dbg !120
  br label %for.cond72, !dbg !120

for.inc53:                                        ; preds = %for.end75
  %i.cur105 = load i64, ptr %bid, align 8, !dbg !120
  %i.next106 = add i64 %i.cur105, 1, !dbg !120
  store i64 %i.next106, ptr %bid, align 8, !dbg !120
  br label %for.cond51, !dbg !120

for.end54:                                        ; preds = %for.cond51
  %body107 = load i64, ptr %body, align 8, !dbg !121
  ret i64 %body107, !dbg !121

for.cond72:                                       ; preds = %for.inc74, %for.body52
  %i76 = load i64, ptr %si, align 8, !dbg !120
  %cmp77 = icmp slt i64 %i76, %call71, !dbg !120
  br i1 %cmp77, label %for.body73, label %for.end75, !dbg !120

for.body73:                                       ; preds = %for.cond72
  %self78 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6479 = ptrtoint ptr %self78 to i64, !dbg !120
  %s.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !120
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 11, !dbg !120
  %stmt_block_ids = load i64, ptr %field81, align 8, !dbg !120
  %si82 = load i64, ptr %si, align 8, !dbg !120
  %idx83 = call i64 @List.__index(i64 %stmt_block_ids, i64 %si82), !dbg !120
  %bid84 = load i64, ptr %bid, align 8, !dbg !120
  %eq = icmp eq i64 %idx83, %bid84, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %cond = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

for.inc74:                                        ; preds = %merge
  %i.cur93 = load i64, ptr %si, align 8, !dbg !120
  %i.next94 = add i64 %i.cur93, 1, !dbg !120
  store i64 %i.next94, ptr %si, align 8, !dbg !120
  br label %for.cond72, !dbg !120

for.end75:                                        ; preds = %for.cond72
  %blk95 = load i64, ptr %blk, align 8, !dbg !120
  %self96 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6497 = ptrtoint ptr %self96 to i64, !dbg !120
  %s.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !120
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 6, !dbg !120
  %block_terminators = load i64, ptr %field99, align 8, !dbg !120
  %bid100 = load i64, ptr %bid, align 8, !dbg !120
  %idx101 = call i64 @List.__index(i64 %block_terminators, i64 %bid100), !dbg !120
  %call102 = call i64 @MirBlock.__field_set_terminator(i64 %blk95, i64 %idx101), !dbg !120
  %blk103 = load i64, ptr %blk, align 8, !dbg !120
  %call104 = call i64 @List.push(i64 %call11, i64 %blk103), !dbg !120
  br label %for.inc53, !dbg !120

then:                                             ; preds = %for.body73
  %self85 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6486 = ptrtoint ptr %self85 to i64, !dbg !120
  %s.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !120
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 10, !dbg !120
  %all_stmts89 = load i64, ptr %field88, align 8, !dbg !120
  %si90 = load i64, ptr %si, align 8, !dbg !120
  %idx91 = call i64 @List.__index(i64 %all_stmts89, i64 %si90), !dbg !120
  %call92 = call i64 @List.push(i64 %call66, i64 %idx91), !dbg !120
  br label %merge, !dbg !120

else:                                             ; preds = %for.body73
  br label %merge, !dbg !120

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call92, %then ], [ 0, %else ], !dbg !120
  br label %for.inc74, !dbg !120
}

declare i64 @new_body(i64, i64)

declare i64 @MirBody.__field_get_params(i64)

declare i64 @MirBody.__field_get_locals(i64)

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @new_block(i64, i64)

declare i64 @MirBlock.__field_get_stmts(i64)

declare i64 @MirBlock.__field_set_terminator(i64, i64)

define ptr @MirBuilder.get_fn_name(ptr %0) !dbg !122 {
entry:
  %self = alloca ptr, align 8, !dbg !121
  store ptr %0, ptr %self, align 8, !dbg !121
  %self1 = load ptr, ptr %self, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !123
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %name = load i64, ptr %field, align 8, !dbg !123
  %ret.ptr = inttoptr i64 %name to ptr, !dbg !123
  ret ptr %ret.ptr, !dbg !123
}

define i64 @MirBuilder.get_block_count(ptr %0) !dbg !124 {
entry:
  %self = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %self, align 8, !dbg !123
  %self1 = load ptr, ptr %self, align 8, !dbg !125
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !125
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !125
  %next_block_id = load i64, ptr %field, align 8, !dbg !125
  ret i64 %next_block_id, !dbg !125
}

define i64 @MirBuilder.get_local_count(ptr %0) !dbg !126 {
entry:
  %self = alloca ptr, align 8, !dbg !125
  store ptr %0, ptr %self, align 8, !dbg !125
  %self1 = load ptr, ptr %self, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !127
  %locals = load i64, ptr %field, align 8, !dbg !127
  %call = call i64 @List.len(i64 %locals), !dbg !127
  ret i64 %call, !dbg !127
}

define i64 @MirBuilder.get_param_count(ptr %0) !dbg !128 {
entry:
  %self = alloca ptr, align 8, !dbg !127
  store ptr %0, ptr %self, align 8, !dbg !127
  %self1 = load ptr, ptr %self, align 8, !dbg !129
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !129
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !129
  %params = load i64, ptr %field, align 8, !dbg !129
  %call = call i64 @List.len(i64 %params), !dbg !129
  ret i64 %call, !dbg !129
}

define i64 @MirBuilder.get_stmt_count(ptr %0) !dbg !130 {
entry:
  %self = alloca ptr, align 8, !dbg !129
  store ptr %0, ptr %self, align 8, !dbg !129
  %self1 = load ptr, ptr %self, align 8, !dbg !131
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !131
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !131
  %all_stmts = load i64, ptr %field, align 8, !dbg !131
  %call = call i64 @List.len(i64 %all_stmts), !dbg !131
  ret i64 %call, !dbg !131
}

define i64 @MirBuilder.create_block(ptr %0, ptr %1) !dbg !132 {
entry:
  %self = alloca ptr, align 8, !dbg !131
  store ptr %0, ptr %self, align 8, !dbg !131
  %label = alloca ptr, align 8, !dbg !131
  store ptr %1, ptr %label, align 8, !dbg !131
  %self1 = load ptr, ptr %self, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !135
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !135
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !135
  %next_block_id = load i64, ptr %field, align 8, !dbg !135
  %id = alloca i64, align 8, !dbg !135
  store i64 %next_block_id, ptr %id, align 8, !dbg !135
    #dbg_declare(ptr %id, !134, !DIExpression(), !136)
  %self2 = load ptr, ptr %self, align 8, !dbg !137
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !137
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !137
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !137
  %next_block_id6 = load i64, ptr %field5, align 8, !dbg !137
  %add = add i64 %next_block_id6, 1, !dbg !137
  %self7 = load ptr, ptr %self, align 8, !dbg !137
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !137
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !137
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 8, !dbg !137
  store i64 %add, ptr %field10, align 8, !dbg !137
  %self11 = load ptr, ptr %self, align 8, !dbg !137
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !137
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !137
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !137
  %block_labels = load i64, ptr %field14, align 8, !dbg !137
  %label15 = load ptr, ptr %label, align 8, !dbg !137
  %v.i6416 = ptrtoint ptr %label15 to i64, !dbg !137
  %call = call i64 @List.push(i64 %block_labels, i64 %v.i6416), !dbg !137
  %self17 = load ptr, ptr %self, align 8, !dbg !137
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !137
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !137
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 6, !dbg !137
  %block_terminators = load i64, ptr %field20, align 8, !dbg !137
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !137
  %etag = call ptr @MirTermKind.Unreachable(), !dbg !137
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !137
  %field21 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !137
  store i64 %enum.i64, ptr %field21, align 8, !dbg !137
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !137
  %call22 = call i64 @List.push(i64 %block_terminators, i64 %struct.i64), !dbg !137
  %self23 = load ptr, ptr %self, align 8, !dbg !137
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !137
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !137
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 7, !dbg !137
  %block_terminated = load i64, ptr %field26, align 8, !dbg !137
  %call27 = call i64 @List.push(i64 %block_terminated, i64 0), !dbg !137
  ret i64 %next_block_id, !dbg !138
}

declare ptr @MirTermKind.Unreachable()

define void @MirBuilder.switch_to_block(ptr %0, i64 %1) !dbg !82 {
entry:
  %self = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %self, align 8, !dbg !138
  %block_id = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %block_id, align 8, !dbg !138
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !81
  %self2 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !81
  store i64 %block_id1, ptr %field, align 8, !dbg !81
  ret void, !dbg !81
}

declare i64 @List.new()

define i64 @MirBuilder.new_temp(ptr %0, ptr %1) !dbg !42 {
entry:
  %self = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %self, align 8, !dbg !70
  %typ = alloca ptr, align 8, !dbg !70
  store ptr %1, ptr %typ, align 8, !dbg !70
  %self1 = load ptr, ptr %self, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !139
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !139
  %next_local_id = load i64, ptr %field, align 8, !dbg !139
  %id = alloca i64, align 8, !dbg !139
  store i64 %next_local_id, ptr %id, align 8, !dbg !139
    #dbg_declare(ptr %id, !44, !DIExpression(), !140)
  %self2 = load ptr, ptr %self, align 8, !dbg !141
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !141
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !141
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !141
  %next_local_id6 = load i64, ptr %field5, align 8, !dbg !141
  %add = add i64 %next_local_id6, 1, !dbg !141
  %self7 = load ptr, ptr %self, align 8, !dbg !141
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !141
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !141
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !141
  store i64 %add, ptr %field10, align 8, !dbg !141
  %istr = call ptr @__vela_i64_to_string(i64 %next_local_id), !dbg !142
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !142
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !142
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !142
  %name = alloca i64, align 8, !dbg !142
  store i64 %concat.i64, ptr %name, align 8, !dbg !142
    #dbg_declare(ptr %name, !45, !DIExpression(), !143)
  %self11 = load ptr, ptr %self, align 8, !dbg !142
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !142
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !142
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !142
  %locals = load i64, ptr %field14, align 8, !dbg !142
  %typ15 = load ptr, ptr %typ, align 8, !dbg !142
  %v.i6416 = ptrtoint ptr %typ15 to i64, !dbg !142
  %etag = call i64 @MirLocalKind.Temporary(), !dbg !142
  %call = call i64 @new_local(i64 %next_local_id, i64 %concat.i64, i64 %v.i6416, i64 %etag), !dbg !142
  %call17 = call i64 @List.push(i64 %locals, i64 %call), !dbg !142
  ret i64 %next_local_id, !dbg !41
}

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @MirLocalKind.Temporary()

define i64 @MirBuilder.resolve_binding(ptr %0, i64 %1) !dbg !75 {
entry:
  %self = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %self, align 8, !dbg !49
  %binding_id = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %binding_id, align 8, !dbg !49
  %i = alloca i64, align 8, !dbg !144
  %self1 = load ptr, ptr %self, align 8, !dbg !144
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !144
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !144
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !144
  %binding_ids = load i64, ptr %field, align 8, !dbg !144
  %call = call i64 @List.len(i64 %binding_ids), !dbg !144
  store i64 %call, ptr %i, align 8, !dbg !144
    #dbg_declare(ptr %i, !77, !DIExpression(), !145)
  %self2 = load ptr, ptr %self, align 8, !dbg !146
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !146
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !146
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 14, !dbg !146
  %binding_ids6 = load i64, ptr %field5, align 8, !dbg !146
  %call7 = call i64 @List.len(i64 %binding_ids6), !dbg !146
  %_ = alloca i64, align 8, !dbg !146
  store i64 0, ptr %_, align 8, !dbg !146
  br label %for.cond, !dbg !146

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %_, align 8, !dbg !146
  %cmp = icmp slt i64 %i8, %call7, !dbg !146
  br i1 %cmp, label %for.body, label %for.end, !dbg !146

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !147
  %sub = sub i64 %i9, 1, !dbg !147
  store i64 %sub, ptr %i, align 8, !dbg !147
  %self10 = load ptr, ptr %self, align 8, !dbg !147
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !147
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !147
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 14, !dbg !147
  %binding_ids14 = load i64, ptr %field13, align 8, !dbg !147
  %i15 = load i64, ptr %i, align 8, !dbg !147
  %idx = call i64 @List.__index(i64 %binding_ids14, i64 %i15), !dbg !147
  %binding_id16 = load i64, ptr %binding_id, align 8, !dbg !147
  %eq = icmp eq i64 %idx, %binding_id16, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %_, align 8, !dbg !148
  %i.next = add i64 %i.cur, 1, !dbg !148
  store i64 %i.next, ptr %_, align 8, !dbg !148
  br label %for.cond, !dbg !148

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !74

then:                                             ; preds = %for.body
  %self17 = load ptr, ptr %self, align 8, !dbg !148
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !148
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !148
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 15, !dbg !148
  %local_ids = load i64, ptr %field20, align 8, !dbg !148
  %i21 = load i64, ptr %i, align 8, !dbg !148
  %idx22 = call i64 @List.__index(i64 %local_ids, i64 %i21), !dbg !148
  ret i64 %idx22, !dbg !148

else:                                             ; preds = %for.body
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  br label %for.inc, !dbg !148
}

declare i64 @mk_assign(i64, i64, i64)

define void @MirBuilder.emit_call(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4, i64 %5) !dbg !149 {
entry:
  %self = alloca ptr, align 8, !dbg !79
  store ptr %0, ptr %self, align 8, !dbg !79
  %dest = alloca i64, align 8, !dbg !79
  store i64 %1, ptr %dest, align 8, !dbg !79
  %func_name = alloca ptr, align 8, !dbg !79
  store ptr %2, ptr %func_name, align 8, !dbg !79
  %args = alloca i64, align 8, !dbg !79
  store ptr %3, ptr %args, align 8, !dbg !79
  %ret_type = alloca ptr, align 8, !dbg !79
  store ptr %4, ptr %ret_type, align 8, !dbg !79
  %pos = alloca i64, align 8, !dbg !79
  store i64 %5, ptr %pos, align 8, !dbg !79
  %self1 = load ptr, ptr %self, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !79
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !79
  %p.nat = zext i1 %call to i64, !dbg !79
  %cond = trunc i64 %p.nat to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret void, !dbg !152

else:                                             ; preds = %entry
  br label %merge, !dbg !152

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !153
  %dest3 = load i64, ptr %dest, align 8, !dbg !153
  %func_name4 = load ptr, ptr %func_name, align 8, !dbg !153
  %v.i645 = ptrtoint ptr %func_name4 to i64, !dbg !153
  %args6 = load i64, ptr %args, align 8, !dbg !153
  %ret_type7 = load ptr, ptr %ret_type, align 8, !dbg !153
  %v.i648 = ptrtoint ptr %ret_type7 to i64, !dbg !153
  %call9 = call i64 @call_with_dest(i64 %pos2, i64 %dest3, i64 %v.i645, i64 %args6, i64 %v.i648), !dbg !153
  %stmt = alloca i64, align 8, !dbg !153
  store i64 %call9, ptr %stmt, align 8, !dbg !153
    #dbg_declare(ptr %stmt, !151, !DIExpression(), !154)
  %self10 = load ptr, ptr %self, align 8, !dbg !153
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !153
  %s.ptr = inttoptr i64 %v.i6411 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !153
  %all_stmts = load i64, ptr %field, align 8, !dbg !153
  %call12 = call i64 @List.push(i64 %all_stmts, i64 %call9), !dbg !153
  %self13 = load ptr, ptr %self, align 8, !dbg !153
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !153
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !153
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 11, !dbg !153
  %stmt_block_ids = load i64, ptr %field16, align 8, !dbg !153
  %self17 = load ptr, ptr %self, align 8, !dbg !153
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !153
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !153
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 9, !dbg !153
  %current_block = load i64, ptr %field20, align 8, !dbg !153
  %call21 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !153
  ret void, !dbg !153
}

declare i64 @call_with_dest(i64, i64, i64, i64, i64)

define void @MirBuilder.emit_void_call(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !94 {
entry:
  %self = alloca ptr, align 8, !dbg !153
  store ptr %0, ptr %self, align 8, !dbg !153
  %func_name = alloca ptr, align 8, !dbg !153
  store ptr %1, ptr %func_name, align 8, !dbg !153
  %args = alloca i64, align 8, !dbg !153
  store ptr %2, ptr %args, align 8, !dbg !153
  %pos = alloca i64, align 8, !dbg !153
  store i64 %3, ptr %pos, align 8, !dbg !153
  %self1 = load ptr, ptr %self, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !153
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !153
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !153
  %p.nat = zext i1 %call to i64, !dbg !153
  %cond = trunc i64 %p.nat to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  ret void, !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !93
  %func_name3 = load ptr, ptr %func_name, align 8, !dbg !93
  %v.i644 = ptrtoint ptr %func_name3 to i64, !dbg !93
  %args5 = load i64, ptr %args, align 8, !dbg !93
  %call6 = call i64 @void_call(i64 %pos2, i64 %v.i644, i64 %args5), !dbg !93
  %stmt = alloca i64, align 8, !dbg !93
  store i64 %call6, ptr %stmt, align 8, !dbg !93
    #dbg_declare(ptr %stmt, !96, !DIExpression(), !156)
  %self7 = load ptr, ptr %self, align 8, !dbg !93
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !93
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !93
  %all_stmts = load i64, ptr %field, align 8, !dbg !93
  %call9 = call i64 @List.push(i64 %all_stmts, i64 %call6), !dbg !93
  %self10 = load ptr, ptr %self, align 8, !dbg !93
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !93
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !93
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 11, !dbg !93
  %stmt_block_ids = load i64, ptr %field13, align 8, !dbg !93
  %self14 = load ptr, ptr %self, align 8, !dbg !93
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !93
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !93
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 9, !dbg !93
  %current_block = load i64, ptr %field17, align 8, !dbg !93
  %call18 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !93
  ret void, !dbg !93
}

declare i64 @void_call(i64, i64, i64)

define void @MirBuilder.emit_goto(ptr %0, i64 %1) !dbg !157 {
entry:
  %self = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %self, align 8, !dbg !93
  %target = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %target, align 8, !dbg !93
  %self1 = load ptr, ptr %self, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !93
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !93
  %target2 = load i64, ptr %target, align 8, !dbg !93
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 %target2, ptr %field, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  %enum.ptr = call ptr @MirTermKind.Goto(i64 %struct.i64), !dbg !93
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !93
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %a.ptr3 = inttoptr i64 %enum.i64 to ptr, !dbg !93
  call void @MirBuilder.terminate_block(ptr %a.ptr, ptr %a.ptr3), !dbg !93
  ret void, !dbg !93
}

declare ptr @MirTermKind.Goto(i64)

define void @MirBuilder.emit_branch(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !158 {
entry:
  %self = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %self, align 8, !dbg !93
  %cond = alloca ptr, align 8, !dbg !93
  store ptr %1, ptr %cond, align 8, !dbg !93
  %then_blk = alloca i64, align 8, !dbg !93
  store i64 %2, ptr %then_blk, align 8, !dbg !93
  %else_blk = alloca i64, align 8, !dbg !93
  store i64 %3, ptr %else_blk, align 8, !dbg !93
  %self1 = load ptr, ptr %self, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !93
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !93
  %cond2 = load ptr, ptr %cond, align 8, !dbg !93
  %v.i643 = ptrtoint ptr %cond2 to i64, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !93
  store i64 %v.i643, ptr %field, align 8, !dbg !93
  %then_blk4 = load i64, ptr %then_blk, align 8, !dbg !93
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !93
  store i64 %then_blk4, ptr %field5, align 8, !dbg !93
  %else_blk6 = load i64, ptr %else_blk, align 8, !dbg !93
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !93
  store i64 %else_blk6, ptr %field7, align 8, !dbg !93
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !93
  %enum.ptr = call ptr @MirTermKind.Branch(i64 %struct.i64), !dbg !93
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !93
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %a.ptr8 = inttoptr i64 %enum.i64 to ptr, !dbg !93
  call void @MirBuilder.terminate_block(ptr %a.ptr, ptr %a.ptr8), !dbg !93
  ret void, !dbg !93
}

declare ptr @MirTermKind.Branch(i64)

define void @MirBuilder.push_loop(ptr %0, i64 %1, i64 %2) !dbg !159 {
entry:
  %self = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %self, align 8, !dbg !93
  %cond_block = alloca i64, align 8, !dbg !93
  store i64 %1, ptr %cond_block, align 8, !dbg !93
  %exit_block = alloca i64, align 8, !dbg !93
  store i64 %2, ptr %exit_block, align 8, !dbg !93
  %self1 = load ptr, ptr %self, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !93
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !93
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !93
  %cond_block2 = load i64, ptr %cond_block, align 8, !dbg !93
  %call = call i64 @List.push(i64 %loop_cond_blocks, i64 %cond_block2), !dbg !93
  %self3 = load ptr, ptr %self, align 8, !dbg !93
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !93
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !93
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 13, !dbg !93
  %loop_exit_blocks = load i64, ptr %field6, align 8, !dbg !93
  %exit_block7 = load i64, ptr %exit_block, align 8, !dbg !93
  %call8 = call i64 @List.push(i64 %loop_exit_blocks, i64 %exit_block7), !dbg !93
  ret void, !dbg !93
}

define void @MirBuilder.pop_loop(ptr %0) !dbg !160 {
entry:
  %self = alloca ptr, align 8, !dbg !93
  store ptr %0, ptr %self, align 8, !dbg !93
  %self1 = load ptr, ptr %self, align 8, !dbg !165
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !165
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !165
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !165
  %call = call i64 @List.len(i64 %loop_cond_blocks), !dbg !165
  %len = alloca i64, align 8, !dbg !165
  store i64 %call, ptr %len, align 8, !dbg !165
    #dbg_declare(ptr %len, !162, !DIExpression(), !166)
  %eq = icmp eq i64 %call, 0, !dbg !165
  %eq.i64 = zext i1 %eq to i64, !dbg !165
  %cond = trunc i64 %eq.i64 to i1, !dbg !165
  br i1 %cond, label %then, label %else, !dbg !165

then:                                             ; preds = %entry
  ret void, !dbg !167

else:                                             ; preds = %entry
  br label %merge, !dbg !167

merge:                                            ; preds = %else
  %new_conds = alloca i64, align 8, !dbg !168
  %call2 = call i64 @List.new(), !dbg !168
  store i64 %call2, ptr %new_conds, align 8, !dbg !168
    #dbg_declare(ptr %new_conds, !163, !DIExpression(), !169)
  %new_exits = alloca i64, align 8, !dbg !170
  %call3 = call i64 @List.new(), !dbg !170
  store i64 %call3, ptr %new_exits, align 8, !dbg !170
    #dbg_declare(ptr %new_exits, !164, !DIExpression(), !171)
  %sub = sub i64 %call, 1, !dbg !172
  %i = alloca i64, align 8, !dbg !172
  store i64 0, ptr %i, align 8, !dbg !172
  br label %for.cond, !dbg !172

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !172
  %cmp = icmp slt i64 %i4, %sub, !dbg !172
  br i1 %cmp, label %for.body, label %for.end, !dbg !172

for.body:                                         ; preds = %for.cond
  %new_conds5 = load i64, ptr %new_conds, align 8, !dbg !172
  %self6 = load ptr, ptr %self, align 8, !dbg !172
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !172
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !172
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 12, !dbg !172
  %loop_cond_blocks10 = load i64, ptr %field9, align 8, !dbg !172
  %i11 = load i64, ptr %i, align 8, !dbg !172
  %idx = call i64 @List.__index(i64 %loop_cond_blocks10, i64 %i11), !dbg !172
  %call12 = call i64 @List.push(i64 %new_conds5, i64 %idx), !dbg !172
  %new_exits13 = load i64, ptr %new_exits, align 8, !dbg !172
  %self14 = load ptr, ptr %self, align 8, !dbg !172
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !172
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !172
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 13, !dbg !172
  %loop_exit_blocks = load i64, ptr %field17, align 8, !dbg !172
  %i18 = load i64, ptr %i, align 8, !dbg !172
  %idx19 = call i64 @List.__index(i64 %loop_exit_blocks, i64 %i18), !dbg !172
  %call20 = call i64 @List.push(i64 %new_exits13, i64 %idx19), !dbg !172
  br label %for.inc, !dbg !172

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !172
  %i.next = add i64 %i.cur, 1, !dbg !172
  store i64 %i.next, ptr %i, align 8, !dbg !172
  br label %for.cond, !dbg !172

for.end:                                          ; preds = %for.cond
  %new_conds21 = load i64, ptr %new_conds, align 8, !dbg !173
  %self22 = load ptr, ptr %self, align 8, !dbg !173
  %v.i6423 = ptrtoint ptr %self22 to i64, !dbg !173
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !173
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 12, !dbg !173
  store i64 %new_conds21, ptr %field25, align 8, !dbg !173
  %new_exits26 = load i64, ptr %new_exits, align 8, !dbg !174
  %self27 = load ptr, ptr %self, align 8, !dbg !174
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !174
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !174
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 13, !dbg !174
  store i64 %new_exits26, ptr %field30, align 8, !dbg !174
  ret void, !dbg !174
}

define i64 @MirBuilder.loop_cond_target(ptr %0) !dbg !175 {
entry:
  %self = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %self, align 8, !dbg !174
  %self1 = load ptr, ptr %self, align 8, !dbg !178
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !178
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !178
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !178
  %call = call i64 @List.len(i64 %loop_cond_blocks), !dbg !178
  %len = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %len, align 8, !dbg !178
    #dbg_declare(ptr %len, !177, !DIExpression(), !179)
  %eq = icmp eq i64 %call, 0, !dbg !178
  %eq.i64 = zext i1 %eq to i64, !dbg !178
  %cond = trunc i64 %eq.i64 to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

then:                                             ; preds = %entry
  ret i64 0, !dbg !180

else:                                             ; preds = %entry
  br label %merge, !dbg !180

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !181
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !181
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !181
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 12, !dbg !181
  %loop_cond_blocks6 = load i64, ptr %field5, align 8, !dbg !181
  %sub = sub i64 %call, 1, !dbg !181
  %idx = call i64 @List.__index(i64 %loop_cond_blocks6, i64 %sub), !dbg !181
  ret i64 %idx, !dbg !181
}

define i64 @MirBuilder.loop_exit_target(ptr %0) !dbg !55 {
entry:
  %self = alloca ptr, align 8, !dbg !181
  store ptr %0, ptr %self, align 8, !dbg !181
  %self1 = load ptr, ptr %self, align 8, !dbg !182
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !182
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !182
  %loop_exit_blocks = load i64, ptr %field, align 8, !dbg !182
  %call = call i64 @List.len(i64 %loop_exit_blocks), !dbg !182
  %len = alloca i64, align 8, !dbg !182
  store i64 %call, ptr %len, align 8, !dbg !182
    #dbg_declare(ptr %len, !57, !DIExpression(), !183)
  %eq = icmp eq i64 %call, 0, !dbg !182
  %eq.i64 = zext i1 %eq to i64, !dbg !182
  %cond = trunc i64 %eq.i64 to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  ret i64 0, !dbg !184

else:                                             ; preds = %entry
  br label %merge, !dbg !184

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !54
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !54
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !54
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 13, !dbg !54
  %loop_exit_blocks6 = load i64, ptr %field5, align 8, !dbg !54
  %sub = sub i64 %call, 1, !dbg !54
  %idx = call i64 @List.__index(i64 %loop_exit_blocks6, i64 %sub), !dbg !54
  ret i64 %idx, !dbg !54
}

declare i64 @BlockHirExpr.__field_get_stmts(i64)

define void @MirBuilder.build_stmt(ptr %0, ptr %1) !dbg !185 {
entry:
  %self = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %self, align 8, !dbg !59
  %s = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %s, align 8, !dbg !59
  %self1 = load ptr, ptr %self, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !59
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !59
  %p.nat = zext i1 %call to i64, !dbg !59
  %cond = trunc i64 %p.nat to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  ret void, !dbg !186

else:                                             ; preds = %entry
  br label %merge, !dbg !186

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !186
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !186
  %match.res = alloca i64, align 8, !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  %is.null = icmp eq i64 %v.i643, 0, !dbg !186
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !186

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !186
  %tag.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr, i32 0, i32 0, !dbg !186
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !186
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !186
  br label %tag.done, !dbg !186

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !186
  br label %tag.done, !dbg !186

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !186
  %ctor.ptr = call ptr @HirStmt.Expr(), !dbg !186
  %ctag.ptr = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !186
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !186
  %ctag = zext i8 %ctag.i8 to i64, !dbg !186
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !186
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !186

match.end:                                        ; preds = %match.arm156, %match.next152, %match.arm146, %match.arm136, %match.arm126, %match.arm116, %match.arm106, %match.arm92, %match.arm78, %match.arm64, %match.arm50, %match.arm36, %match.arm22, %match.arm8, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !186
  ret void, !dbg !186

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !186
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !186
  %self4 = load ptr, ptr %self, align 8, !dbg !186
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !186
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !186
  %a.ptr7 = inttoptr i64 %payload to ptr, !dbg !186
  call void @MirBuilder.build_expr_stmt(ptr %a.ptr6, ptr %a.ptr7), !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next:                                       ; preds = %tag.done
  %ctor.ptr9 = call ptr @HirStmt.VarDecl(), !dbg !186
  %ctag.ptr10 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr9, i32 0, i32 0, !dbg !186
  %ctag.i811 = load i8, ptr %ctag.ptr10, align 1, !dbg !186
  %ctag12 = zext i8 %ctag.i811 to i64, !dbg !186
  %match.cmp13 = icmp eq i64 %tag, %ctag12, !dbg !186
  br i1 %match.cmp13, label %match.arm8, label %match.next14, !dbg !186

match.arm8:                                       ; preds = %match.next
  %subj.ptr215 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr16 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr215, i32 0, i32 1, !dbg !186
  %payload17 = load i64, ptr %pay.ptr16, align 8, !dbg !186
  %self18 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !186
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !186
  %a.ptr21 = inttoptr i64 %payload17 to ptr, !dbg !186
  call void @MirBuilder.build_var_decl(ptr %a.ptr20, ptr %a.ptr21), !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next14:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @HirStmt.ConstDecl(), !dbg !186
  %ctag.ptr24 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr23, i32 0, i32 0, !dbg !186
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !186
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !186
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !186
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !186

match.arm22:                                      ; preds = %match.next14
  %subj.ptr229 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr30 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr229, i32 0, i32 1, !dbg !186
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !186
  %self32 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !186
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !186
  %a.ptr35 = inttoptr i64 %payload31 to ptr, !dbg !186
  call void @MirBuilder.build_const_decl(ptr %a.ptr34, ptr %a.ptr35), !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next28:                                     ; preds = %match.next14
  %ctor.ptr37 = call ptr @HirStmt.Assign(), !dbg !186
  %ctag.ptr38 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr37, i32 0, i32 0, !dbg !186
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !186
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !186
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !186
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !186

match.arm36:                                      ; preds = %match.next28
  %subj.ptr243 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr44 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr243, i32 0, i32 1, !dbg !186
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !186
  %self46 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !186
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !186
  %a.ptr49 = inttoptr i64 %payload45 to ptr, !dbg !186
  call void @MirBuilder.build_assign_stmt(ptr %a.ptr48, ptr %a.ptr49), !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next42:                                     ; preds = %match.next28
  %ctor.ptr51 = call ptr @HirStmt.Return(), !dbg !186
  %ctag.ptr52 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr51, i32 0, i32 0, !dbg !186
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !186
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !186
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !186
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !186

match.arm50:                                      ; preds = %match.next42
  %subj.ptr257 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr58 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr257, i32 0, i32 1, !dbg !186
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !186
  %self60 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !186
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !186
  %a.ptr63 = inttoptr i64 %payload59 to ptr, !dbg !186
  call void @MirBuilder.build_return(ptr %a.ptr62, ptr %a.ptr63), !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next56:                                     ; preds = %match.next42
  %ctor.ptr65 = call ptr @HirStmt.Loop(), !dbg !186
  %ctag.ptr66 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr65, i32 0, i32 0, !dbg !186
  %ctag.i867 = load i8, ptr %ctag.ptr66, align 1, !dbg !186
  %ctag68 = zext i8 %ctag.i867 to i64, !dbg !186
  %match.cmp69 = icmp eq i64 %tag, %ctag68, !dbg !186
  br i1 %match.cmp69, label %match.arm64, label %match.next70, !dbg !186

match.arm64:                                      ; preds = %match.next56
  %subj.ptr271 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr72 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr271, i32 0, i32 1, !dbg !186
  %payload73 = load i64, ptr %pay.ptr72, align 8, !dbg !186
  %self74 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6475 = ptrtoint ptr %self74 to i64, !dbg !186
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !186
  %a.ptr77 = inttoptr i64 %payload73 to ptr, !dbg !186
  call void @MirBuilder.build_loop(ptr %a.ptr76, ptr %a.ptr77), !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next70:                                     ; preds = %match.next56
  %ctor.ptr79 = call ptr @HirStmt.Break(), !dbg !186
  %ctag.ptr80 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr79, i32 0, i32 0, !dbg !186
  %ctag.i881 = load i8, ptr %ctag.ptr80, align 1, !dbg !186
  %ctag82 = zext i8 %ctag.i881 to i64, !dbg !186
  %match.cmp83 = icmp eq i64 %tag, %ctag82, !dbg !186
  br i1 %match.cmp83, label %match.arm78, label %match.next84, !dbg !186

match.arm78:                                      ; preds = %match.next70
  %subj.ptr285 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr86 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr285, i32 0, i32 1, !dbg !186
  %payload87 = load i64, ptr %pay.ptr86, align 8, !dbg !186
  %self88 = load ptr, ptr %self, align 8, !dbg !186
  %v.i6489 = ptrtoint ptr %self88 to i64, !dbg !186
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !186
  %a.ptr91 = inttoptr i64 %payload87 to ptr, !dbg !186
  call void @MirBuilder.build_break(ptr %a.ptr90, ptr %a.ptr91), !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next84:                                     ; preds = %match.next70
  %ctor.ptr93 = call ptr @HirStmt.Continue(), !dbg !186
  %ctag.ptr94 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr93, i32 0, i32 0, !dbg !186
  %ctag.i895 = load i8, ptr %ctag.ptr94, align 1, !dbg !186
  %ctag96 = zext i8 %ctag.i895 to i64, !dbg !186
  %match.cmp97 = icmp eq i64 %tag, %ctag96, !dbg !186
  br i1 %match.cmp97, label %match.arm92, label %match.next98, !dbg !186

match.arm92:                                      ; preds = %match.next84
  %subj.ptr299 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr100 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr299, i32 0, i32 1, !dbg !186
  %payload101 = load i64, ptr %pay.ptr100, align 8, !dbg !186
  %self102 = load ptr, ptr %self, align 8, !dbg !186
  %v.i64103 = ptrtoint ptr %self102 to i64, !dbg !186
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !186
  %a.ptr105 = inttoptr i64 %payload101 to ptr, !dbg !186
  call void @MirBuilder.build_continue(ptr %a.ptr104, ptr %a.ptr105), !dbg !186
  store i64 0, ptr %match.res, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next98:                                     ; preds = %match.next84
  %ctor.ptr107 = call ptr @HirStmt.Defer(), !dbg !186
  %ctag.ptr108 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr107, i32 0, i32 0, !dbg !186
  %ctag.i8109 = load i8, ptr %ctag.ptr108, align 1, !dbg !186
  %ctag110 = zext i8 %ctag.i8109 to i64, !dbg !186
  %match.cmp111 = icmp eq i64 %tag, %ctag110, !dbg !186
  br i1 %match.cmp111, label %match.arm106, label %match.next112, !dbg !186

match.arm106:                                     ; preds = %match.next98
  %subj.ptr2113 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr114 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2113, i32 0, i32 1, !dbg !186
  %payload115 = load i64, ptr %pay.ptr114, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next112:                                    ; preds = %match.next98
  %ctor.ptr117 = call ptr @HirStmt.Errdefer(), !dbg !186
  %ctag.ptr118 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr117, i32 0, i32 0, !dbg !186
  %ctag.i8119 = load i8, ptr %ctag.ptr118, align 1, !dbg !186
  %ctag120 = zext i8 %ctag.i8119 to i64, !dbg !186
  %match.cmp121 = icmp eq i64 %tag, %ctag120, !dbg !186
  br i1 %match.cmp121, label %match.arm116, label %match.next122, !dbg !186

match.arm116:                                     ; preds = %match.next112
  %subj.ptr2123 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr124 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2123, i32 0, i32 1, !dbg !186
  %payload125 = load i64, ptr %pay.ptr124, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next122:                                    ; preds = %match.next112
  %ctor.ptr127 = call ptr @HirStmt.AwaitPoint(), !dbg !186
  %ctag.ptr128 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr127, i32 0, i32 0, !dbg !186
  %ctag.i8129 = load i8, ptr %ctag.ptr128, align 1, !dbg !186
  %ctag130 = zext i8 %ctag.i8129 to i64, !dbg !186
  %match.cmp131 = icmp eq i64 %tag, %ctag130, !dbg !186
  br i1 %match.cmp131, label %match.arm126, label %match.next132, !dbg !186

match.arm126:                                     ; preds = %match.next122
  %subj.ptr2133 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr134 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2133, i32 0, i32 1, !dbg !186
  %payload135 = load i64, ptr %pay.ptr134, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next132:                                    ; preds = %match.next122
  %ctor.ptr137 = call ptr @HirStmt.Suspend(), !dbg !186
  %ctag.ptr138 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr137, i32 0, i32 0, !dbg !186
  %ctag.i8139 = load i8, ptr %ctag.ptr138, align 1, !dbg !186
  %ctag140 = zext i8 %ctag.i8139 to i64, !dbg !186
  %match.cmp141 = icmp eq i64 %tag, %ctag140, !dbg !186
  br i1 %match.cmp141, label %match.arm136, label %match.next142, !dbg !186

match.arm136:                                     ; preds = %match.next132
  %subj.ptr2143 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr144 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2143, i32 0, i32 1, !dbg !186
  %payload145 = load i64, ptr %pay.ptr144, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next142:                                    ; preds = %match.next132
  %ctor.ptr147 = call ptr @HirStmt.Resume(), !dbg !186
  %ctag.ptr148 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr147, i32 0, i32 0, !dbg !186
  %ctag.i8149 = load i8, ptr %ctag.ptr148, align 1, !dbg !186
  %ctag150 = zext i8 %ctag.i8149 to i64, !dbg !186
  %match.cmp151 = icmp eq i64 %tag, %ctag150, !dbg !186
  br i1 %match.cmp151, label %match.arm146, label %match.next152, !dbg !186

match.arm146:                                     ; preds = %match.next142
  %subj.ptr2153 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr154 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2153, i32 0, i32 1, !dbg !186
  %payload155 = load i64, ptr %pay.ptr154, align 8, !dbg !186
  br label %match.end, !dbg !186

match.next152:                                    ; preds = %match.next142
  %ctor.ptr157 = call ptr @HirStmt.EntrySwitch(), !dbg !186
  %ctag.ptr158 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr157, i32 0, i32 0, !dbg !186
  %ctag.i8159 = load i8, ptr %ctag.ptr158, align 1, !dbg !186
  %ctag160 = zext i8 %ctag.i8159 to i64, !dbg !186
  %match.cmp161 = icmp eq i64 %tag, %ctag160, !dbg !186
  br i1 %match.cmp161, label %match.arm156, label %match.end, !dbg !186

match.arm156:                                     ; preds = %match.next152
  %subj.ptr2162 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %pay.ptr163 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2162, i32 0, i32 1, !dbg !186
  %payload164 = load i64, ptr %pay.ptr163, align 8, !dbg !186
  br label %match.end, !dbg !186
}

declare ptr @HirStmt.Expr(i64)

define void @MirBuilder.build_expr_stmt(ptr %0, ptr %1) !dbg !187 {
entry:
  %self = alloca ptr, align 8, !dbg !186
  store ptr %0, ptr %self, align 8, !dbg !186
  %e = alloca ptr, align 8, !dbg !186
  store ptr %1, ptr %e, align 8, !dbg !186
  %self1 = load ptr, ptr %self, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !186
  %e2 = load i64, ptr %e, align 8, !dbg !186
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !186
  %fget = call i64 @ExprHirStmt.__field_get_expr(ptr %xm.ptr), !dbg !186
  %call = call i64 @MirBuilder.build_expr(i64 %v.i64, i64 %fget), !dbg !186
  ret void, !dbg !186
}

declare ptr @HirStmt.VarDecl(i64)

define void @MirBuilder.build_var_decl(ptr %0, ptr %1) !dbg !188 {
entry:
  %self = alloca ptr, align 8, !dbg !186
  store ptr %0, ptr %self, align 8, !dbg !186
  %v = alloca ptr, align 8, !dbg !186
  store ptr %1, ptr %v, align 8, !dbg !186
  %v1 = load i64, ptr %v, align 8, !dbg !195
  %call = call i64 @VarDeclHirStmt.__field_get_name(i64 %v1), !dbg !195
  %v_name = alloca i64, align 8, !dbg !195
  store i64 %call, ptr %v_name, align 8, !dbg !195
    #dbg_declare(ptr %v_name, !190, !DIExpression(), !196)
  %v2 = load i64, ptr %v, align 8, !dbg !197
  %call3 = call i64 @VarDeclHirStmt.__field_get_typ(i64 %v2), !dbg !197
  %v_typ = alloca i64, align 8, !dbg !197
  store i64 %call3, ptr %v_typ, align 8, !dbg !197
    #dbg_declare(ptr %v_typ, !191, !DIExpression(), !198)
  %v4 = load i64, ptr %v, align 8, !dbg !199
  %call5 = call i64 @VarDeclHirStmt.__field_get_id(i64 %v4), !dbg !199
  %v_id = alloca i64, align 8, !dbg !199
  store i64 %call5, ptr %v_id, align 8, !dbg !199
    #dbg_declare(ptr %v_id, !192, !DIExpression(), !200)
  %self6 = load ptr, ptr %self, align 8, !dbg !201
  %v.i64 = ptrtoint ptr %self6 to i64, !dbg !201
  %etag = call i64 @MirLocalKind.Variable(), !dbg !201
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !201
  %a.ptr7 = inttoptr i64 %call to ptr, !dbg !201
  %a.ptr8 = inttoptr i64 %call3 to ptr, !dbg !201
  %a.ptr9 = inttoptr i64 %etag to ptr, !dbg !201
  %call10 = call i64 @MirBuilder.new_named_local(ptr %a.ptr, ptr %a.ptr7, ptr %a.ptr8, ptr %a.ptr9), !dbg !201
  %lid = alloca i64, align 8, !dbg !201
  store i64 %call10, ptr %lid, align 8, !dbg !201
    #dbg_declare(ptr %lid, !193, !DIExpression(), !202)
  %self11 = load ptr, ptr %self, align 8, !dbg !201
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !201
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !201
  call void @MirBuilder.bind(ptr %a.ptr13, i64 %call5, i64 %call10), !dbg !201
  %v14 = load i64, ptr %v, align 8, !dbg !201
  %xm.ptr = inttoptr i64 %v14 to ptr, !dbg !201
  %fget = call i64 @VarDeclHirStmt.__field_get_init(ptr %xm.ptr), !dbg !201
  %match.res = alloca i64, align 8, !dbg !201
  store i64 0, ptr %match.res, align 8, !dbg !201
  %tag = and i64 %fget, 255, !dbg !201
  %tag.val = call i64 @Option.Some(), !dbg !201
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !201
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !201

match.end:                                        ; preds = %match.arm29, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  ret void, !dbg !203

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !201
  %self15 = load ptr, ptr %self, align 8, !dbg !203
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !203
  %call17 = call i64 @MirBuilder.build_expr(i64 %v.i6416, i64 %payload), !dbg !203
  %val = alloca i64, align 8, !dbg !203
  store i64 %call17, ptr %val, align 8, !dbg !203
    #dbg_declare(ptr %val, !194, !DIExpression(), !204)
  %self18 = load ptr, ptr %self, align 8, !dbg !203
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !203
  %call20 = call i64 @local_place(i64 %call10), !dbg !203
  %call21 = call i64 @use_operand(i64 %call17), !dbg !203
  %v22 = load i64, ptr %v, align 8, !dbg !203
  %xm.ptr23 = inttoptr i64 %v22 to ptr, !dbg !203
  %fget24 = call i64 @VarDeclHirStmt.__field_get_pos(ptr %xm.ptr23), !dbg !203
  %a.ptr25 = inttoptr i64 %v.i6419 to ptr, !dbg !203
  %a.ptr26 = inttoptr i64 %call20 to ptr, !dbg !203
  %a.ptr27 = inttoptr i64 %call21 to ptr, !dbg !203
  %a.ptr28 = inttoptr i64 %fget24 to ptr, !dbg !203
  call void @MirBuilder.emit_assign(ptr %a.ptr25, ptr %a.ptr26, ptr %a.ptr27, ptr %a.ptr28), !dbg !203
  store i64 0, ptr %match.res, align 8, !dbg !203
  br label %match.end, !dbg !203

match.next:                                       ; preds = %entry
  %tag.val30 = call i64 @Option.None(), !dbg !203
  %match.cmp31 = icmp eq i64 %tag, %tag.val30, !dbg !203
  br i1 %match.cmp31, label %match.arm29, label %match.end, !dbg !203

match.arm29:                                      ; preds = %match.next
  br label %match.end, !dbg !203
}

declare ptr @HirStmt.ConstDecl(i64)

define void @MirBuilder.build_const_decl(ptr %0, ptr %1) !dbg !205 {
entry:
  %self = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %self, align 8, !dbg !203
  %c = alloca ptr, align 8, !dbg !203
  store ptr %1, ptr %c, align 8, !dbg !203
  %c1 = load i64, ptr %c, align 8, !dbg !212
  %call = call i64 @ConstDeclHirStmt.__field_get_name(i64 %c1), !dbg !212
  %c_name = alloca i64, align 8, !dbg !212
  store i64 %call, ptr %c_name, align 8, !dbg !212
    #dbg_declare(ptr %c_name, !207, !DIExpression(), !213)
  %c2 = load i64, ptr %c, align 8, !dbg !214
  %call3 = call i64 @ConstDeclHirStmt.__field_get_typ(i64 %c2), !dbg !214
  %c_typ = alloca i64, align 8, !dbg !214
  store i64 %call3, ptr %c_typ, align 8, !dbg !214
    #dbg_declare(ptr %c_typ, !208, !DIExpression(), !215)
  %c4 = load i64, ptr %c, align 8, !dbg !216
  %call5 = call i64 @ConstDeclHirStmt.__field_get_id(i64 %c4), !dbg !216
  %c_id = alloca i64, align 8, !dbg !216
  store i64 %call5, ptr %c_id, align 8, !dbg !216
    #dbg_declare(ptr %c_id, !209, !DIExpression(), !217)
  %self6 = load ptr, ptr %self, align 8, !dbg !218
  %v.i64 = ptrtoint ptr %self6 to i64, !dbg !218
  %etag = call i64 @MirLocalKind.Variable(), !dbg !218
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !218
  %a.ptr7 = inttoptr i64 %call to ptr, !dbg !218
  %a.ptr8 = inttoptr i64 %call3 to ptr, !dbg !218
  %a.ptr9 = inttoptr i64 %etag to ptr, !dbg !218
  %call10 = call i64 @MirBuilder.new_named_local(ptr %a.ptr, ptr %a.ptr7, ptr %a.ptr8, ptr %a.ptr9), !dbg !218
  %lid = alloca i64, align 8, !dbg !218
  store i64 %call10, ptr %lid, align 8, !dbg !218
    #dbg_declare(ptr %lid, !210, !DIExpression(), !219)
  %self11 = load ptr, ptr %self, align 8, !dbg !218
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !218
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !218
  call void @MirBuilder.bind(ptr %a.ptr13, i64 %call5, i64 %call10), !dbg !218
  %self14 = load ptr, ptr %self, align 8, !dbg !220
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !220
  %c16 = load i64, ptr %c, align 8, !dbg !220
  %xm.ptr = inttoptr i64 %c16 to ptr, !dbg !220
  %fget = call i64 @ConstDeclHirStmt.__field_get_init(ptr %xm.ptr), !dbg !220
  %call17 = call i64 @MirBuilder.build_expr(i64 %v.i6415, i64 %fget), !dbg !220
  %val = alloca i64, align 8, !dbg !220
  store i64 %call17, ptr %val, align 8, !dbg !220
    #dbg_declare(ptr %val, !211, !DIExpression(), !221)
  %self18 = load ptr, ptr %self, align 8, !dbg !220
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !220
  %call20 = call i64 @local_place(i64 %call10), !dbg !220
  %call21 = call i64 @use_operand(i64 %call17), !dbg !220
  %c22 = load i64, ptr %c, align 8, !dbg !220
  %xm.ptr23 = inttoptr i64 %c22 to ptr, !dbg !220
  %fget24 = call i64 @ConstDeclHirStmt.__field_get_pos(ptr %xm.ptr23), !dbg !220
  %a.ptr25 = inttoptr i64 %v.i6419 to ptr, !dbg !220
  %a.ptr26 = inttoptr i64 %call20 to ptr, !dbg !220
  %a.ptr27 = inttoptr i64 %call21 to ptr, !dbg !220
  %a.ptr28 = inttoptr i64 %fget24 to ptr, !dbg !220
  call void @MirBuilder.emit_assign(ptr %a.ptr25, ptr %a.ptr26, ptr %a.ptr27, ptr %a.ptr28), !dbg !220
  ret void, !dbg !220
}

declare ptr @HirStmt.Assign(i64)

define void @MirBuilder.build_assign_stmt(ptr %0, ptr %1) !dbg !222 {
entry:
  %self = alloca ptr, align 8, !dbg !220
  store ptr %0, ptr %self, align 8, !dbg !220
  %a = alloca ptr, align 8, !dbg !220
  store ptr %1, ptr %a, align 8, !dbg !220
  %self1 = load ptr, ptr %self, align 8, !dbg !226
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !226
  %a2 = load i64, ptr %a, align 8, !dbg !226
  %xm.ptr = inttoptr i64 %a2 to ptr, !dbg !226
  %fget = call i64 @AssignHirStmt.__field_get_value(ptr %xm.ptr), !dbg !226
  %call = call i64 @MirBuilder.build_expr(i64 %v.i64, i64 %fget), !dbg !226
  %val = alloca i64, align 8, !dbg !226
  store i64 %call, ptr %val, align 8, !dbg !226
    #dbg_declare(ptr %val, !224, !DIExpression(), !227)
  %self3 = load ptr, ptr %self, align 8, !dbg !228
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !228
  %a5 = load i64, ptr %a, align 8, !dbg !228
  %xm.ptr6 = inttoptr i64 %a5 to ptr, !dbg !228
  %fget7 = call i64 @AssignHirStmt.__field_get_target(ptr %xm.ptr6), !dbg !228
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !228
  %a.ptr8 = inttoptr i64 %fget7 to ptr, !dbg !228
  %call9 = call i64 @MirBuilder.build_place(ptr %a.ptr, ptr %a.ptr8), !dbg !228
  %dest = alloca i64, align 8, !dbg !228
  store i64 %call9, ptr %dest, align 8, !dbg !228
    #dbg_declare(ptr %dest, !225, !DIExpression(), !229)
  %self10 = load ptr, ptr %self, align 8, !dbg !228
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !228
  %call12 = call i64 @use_operand(i64 %call), !dbg !228
  %a13 = load i64, ptr %a, align 8, !dbg !228
  %xm.ptr14 = inttoptr i64 %a13 to ptr, !dbg !228
  %fget15 = call i64 @AssignHirStmt.__field_get_pos(ptr %xm.ptr14), !dbg !228
  %a.ptr16 = inttoptr i64 %v.i6411 to ptr, !dbg !228
  %a.ptr17 = inttoptr i64 %call9 to ptr, !dbg !228
  %a.ptr18 = inttoptr i64 %call12 to ptr, !dbg !228
  %a.ptr19 = inttoptr i64 %fget15 to ptr, !dbg !228
  call void @MirBuilder.emit_assign(ptr %a.ptr16, ptr %a.ptr17, ptr %a.ptr18, ptr %a.ptr19), !dbg !228
  ret void, !dbg !228
}

declare ptr @HirStmt.Return(i64)

define void @MirBuilder.build_return(ptr %0, ptr %1) !dbg !230 {
entry:
  %self = alloca ptr, align 8, !dbg !228
  store ptr %0, ptr %self, align 8, !dbg !228
  %r = alloca ptr, align 8, !dbg !228
  store ptr %1, ptr %r, align 8, !dbg !228
  %r1 = load i64, ptr %r, align 8, !dbg !228
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !228
  %fget = call i64 @ReturnHirStmt.__field_get_value(ptr %xm.ptr), !dbg !228
  %match.res = alloca i64, align 8, !dbg !228
  store i64 0, ptr %match.res, align 8, !dbg !228
  %tag = and i64 %fget, 255, !dbg !228
  %tag.val = call i64 @Option.Some(), !dbg !228
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !228
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !228

match.end:                                        ; preds = %match.arm20, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !233
  ret void, !dbg !233

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !228
  %self2 = load ptr, ptr %self, align 8, !dbg !233
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !233
  %call = call i64 @MirBuilder.build_expr(i64 %v.i64, i64 %payload), !dbg !233
  %val = alloca i64, align 8, !dbg !233
  store i64 %call, ptr %val, align 8, !dbg !233
    #dbg_declare(ptr %val, !232, !DIExpression(), !234)
  %self3 = load ptr, ptr %self, align 8, !dbg !233
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !233
  %call5 = call i64 @local_place(i64 0), !dbg !233
  %call6 = call i64 @use_operand(i64 %call), !dbg !233
  %r7 = load i64, ptr %r, align 8, !dbg !233
  %xm.ptr8 = inttoptr i64 %r7 to ptr, !dbg !233
  %fget9 = call i64 @ReturnHirStmt.__field_get_pos(ptr %xm.ptr8), !dbg !233
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !233
  %a.ptr10 = inttoptr i64 %call5 to ptr, !dbg !233
  %a.ptr11 = inttoptr i64 %call6 to ptr, !dbg !233
  %a.ptr12 = inttoptr i64 %fget9 to ptr, !dbg !233
  call void @MirBuilder.emit_assign(ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12), !dbg !233
  %self13 = load ptr, ptr %self, align 8, !dbg !233
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !233
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !233
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !233
  store i64 1, ptr %field, align 8, !dbg !233
  %call15 = call i64 @local_place(i64 0), !dbg !233
  %call16 = call i64 @place_operand(i64 %call15), !dbg !233
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !233
  store i64 %call16, ptr %field17, align 8, !dbg !233
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !233
  %enum.ptr = call ptr @MirTermKind.Return(i64 %struct.i64), !dbg !233
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !233
  %a.ptr18 = inttoptr i64 %v.i6414 to ptr, !dbg !233
  %a.ptr19 = inttoptr i64 %enum.i64 to ptr, !dbg !233
  call void @MirBuilder.terminate_block(ptr %a.ptr18, ptr %a.ptr19), !dbg !233
  store i64 0, ptr %match.res, align 8, !dbg !233
  br label %match.end, !dbg !233

match.next:                                       ; preds = %entry
  %tag.val21 = call i64 @Option.None(), !dbg !233
  %match.cmp22 = icmp eq i64 %tag, %tag.val21, !dbg !233
  br i1 %match.cmp22, label %match.arm20, label %match.end, !dbg !233

match.arm20:                                      ; preds = %match.next
  %self23 = load ptr, ptr %self, align 8, !dbg !233
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !233
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !233
  call void @MirBuilder.terminate_void_return(ptr %a.ptr25), !dbg !233
  store i64 0, ptr %match.res, align 8, !dbg !233
  br label %match.end, !dbg !233
}

declare ptr @HirStmt.Loop(i64)

define void @MirBuilder.build_loop(ptr %0, ptr %1) !dbg !235 {
entry:
  %self = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %self, align 8, !dbg !233
  %l = alloca ptr, align 8, !dbg !233
  store ptr %1, ptr %l, align 8, !dbg !233
  %l1 = load i64, ptr %l, align 8, !dbg !233
  %xm.ptr = inttoptr i64 %l1 to ptr, !dbg !233
  %fget = call i64 @LoopHirStmt.__field_get_cond(ptr %xm.ptr), !dbg !233
  %match.res = alloca i64, align 8, !dbg !233
  store i64 0, ptr %match.res, align 8, !dbg !233
  %tag = and i64 %fget, 255, !dbg !233
  %tag.val = call i64 @Option.Some(), !dbg !233
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !233
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !233

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !233
  ret void, !dbg !233

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !233
  %self2 = load ptr, ptr %self, align 8, !dbg !233
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !233
  %l3 = load i64, ptr %l, align 8, !dbg !233
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !233
  %a.ptr4 = inttoptr i64 %l3 to ptr, !dbg !233
  call void @MirBuilder.build_while_loop(ptr %a.ptr, ptr %a.ptr4), !dbg !233
  store i64 0, ptr %match.res, align 8, !dbg !233
  br label %match.end, !dbg !233

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !233
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !233
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !233

match.arm5:                                       ; preds = %match.next
  %self8 = load ptr, ptr %self, align 8, !dbg !233
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !233
  %l10 = load i64, ptr %l, align 8, !dbg !233
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !233
  %a.ptr12 = inttoptr i64 %l10 to ptr, !dbg !233
  call void @MirBuilder.build_infinite_loop(ptr %a.ptr11, ptr %a.ptr12), !dbg !233
  store i64 0, ptr %match.res, align 8, !dbg !233
  br label %match.end, !dbg !233
}

declare ptr @HirStmt.Break(i64)

define void @MirBuilder.build_break(ptr %0, ptr %1) !dbg !236 {
entry:
  %self = alloca ptr, align 8, !dbg !239
  store ptr %0, ptr %self, align 8, !dbg !239
  %b = alloca ptr, align 8, !dbg !239
  store ptr %1, ptr %b, align 8, !dbg !239
  %self1 = load ptr, ptr %self, align 8, !dbg !244
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !244
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !244
  %call = call i64 @MirBuilder.loop_exit_target(ptr %a.ptr), !dbg !244
  %target = alloca i64, align 8, !dbg !244
  store i64 %call, ptr %target, align 8, !dbg !244
    #dbg_declare(ptr %target, !238, !DIExpression(), !245)
  %self2 = load ptr, ptr %self, align 8, !dbg !244
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !244
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !244
  call void @MirBuilder.emit_goto(ptr %a.ptr4, i64 %call), !dbg !244
  ret void, !dbg !244
}

declare ptr @HirStmt.Continue(i64)

define void @MirBuilder.build_continue(ptr %0, ptr %1) !dbg !246 {
entry:
  %self = alloca ptr, align 8, !dbg !244
  store ptr %0, ptr %self, align 8, !dbg !244
  %c = alloca ptr, align 8, !dbg !244
  store ptr %1, ptr %c, align 8, !dbg !244
  %self1 = load ptr, ptr %self, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !249
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !249
  %call = call i64 @MirBuilder.loop_cond_target(ptr %a.ptr), !dbg !249
  %target = alloca i64, align 8, !dbg !249
  store i64 %call, ptr %target, align 8, !dbg !249
    #dbg_declare(ptr %target, !248, !DIExpression(), !250)
  %self2 = load ptr, ptr %self, align 8, !dbg !249
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !249
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !249
  call void @MirBuilder.emit_goto(ptr %a.ptr4, i64 %call), !dbg !249
  ret void, !dbg !249
}

declare ptr @HirStmt.Defer(i64)

declare ptr @HirStmt.Errdefer(i64)

declare i64 @HirStmt.AwaitPoint()

declare i64 @HirStmt.Suspend()

declare i64 @HirStmt.Resume()

declare i64 @HirStmt.EntrySwitch()

declare i64 @ExprHirStmt.__field_get_expr(i64)

declare i64 @VarDeclHirStmt.__field_get_name(i64)

declare i64 @VarDeclHirStmt.__field_get_typ(i64)

declare i64 @VarDeclHirStmt.__field_get_id(i64)

declare i64 @MirLocalKind.Variable()

declare i64 @VarDeclHirStmt.__field_get_init(i64)

declare i64 @VarDeclHirStmt.__field_get_pos(i64)

declare i64 @ConstDeclHirStmt.__field_get_name(i64)

declare i64 @ConstDeclHirStmt.__field_get_typ(i64)

declare i64 @ConstDeclHirStmt.__field_get_id(i64)

declare i64 @ConstDeclHirStmt.__field_get_init(i64)

declare i64 @ConstDeclHirStmt.__field_get_pos(i64)

declare i64 @AssignHirStmt.__field_get_value(i64)

define i64 @MirBuilder.build_place(ptr %0, ptr %1) !dbg !251 {
entry:
  %self = alloca ptr, align 8, !dbg !249
  store ptr %0, ptr %self, align 8, !dbg !249
  %e = alloca ptr, align 8, !dbg !249
  store ptr %1, ptr %e, align 8, !dbg !249
  %e1 = load ptr, ptr %e, align 8, !dbg !249
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !249
  %match.res = alloca i64, align 8, !dbg !249
  store i64 0, ptr %match.res, align 8, !dbg !249
  %is.null = icmp eq i64 %v.i64, 0, !dbg !249
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !249

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !249
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !249
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !249
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !249
  br label %tag.done, !dbg !249

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !249
  br label %tag.done, !dbg !249

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !249
  %ctor.ptr = call ptr @HirExpr.Ident(), !dbg !249
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !249
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !249
  %ctag = zext i8 %ctag.i8 to i64, !dbg !249
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !249
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !249

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !257
  ret i64 %match.val, !dbg !257

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !249
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !249
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !249
  %self2 = load ptr, ptr %self, align 8, !dbg !258
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !258
  %call = call i64 @IdentHirExpr.__field_get_id(i64 %payload), !dbg !258
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !258
  %call4 = call i64 @MirBuilder.resolve_binding(ptr %a.ptr, i64 %call), !dbg !258
  %lid = alloca i64, align 8, !dbg !258
  store i64 %call4, ptr %lid, align 8, !dbg !258
    #dbg_declare(ptr %lid, !253, !DIExpression(), !259)
  %call5 = call i64 @local_place(i64 %call4), !dbg !260
  ret i64 %call5, !dbg !260

match.next:                                       ; preds = %tag.done
  %ctor.ptr7 = call ptr @HirExpr.FieldAccess(), !dbg !260
  %ctag.ptr8 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr7, i32 0, i32 0, !dbg !260
  %ctag.i89 = load i8, ptr %ctag.ptr8, align 1, !dbg !260
  %ctag10 = zext i8 %ctag.i89 to i64, !dbg !260
  %match.cmp11 = icmp eq i64 %tag, %ctag10, !dbg !260
  br i1 %match.cmp11, label %match.arm6, label %match.next12, !dbg !260

match.arm6:                                       ; preds = %match.next
  %subj.ptr213 = inttoptr i64 %v.i64 to ptr, !dbg !260
  %pay.ptr14 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr213, i32 0, i32 1, !dbg !260
  %payload15 = load i64, ptr %pay.ptr14, align 8, !dbg !260
  %self16 = load ptr, ptr %self, align 8, !dbg !261
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !261
  %e18 = load ptr, ptr %e, align 8, !dbg !261
  %v.i6419 = ptrtoint ptr %e18 to i64, !dbg !261
  %a.ptr20 = inttoptr i64 %v.i6417 to ptr, !dbg !261
  %a.ptr21 = inttoptr i64 %v.i6419 to ptr, !dbg !261
  %call22 = call i64 @MirBuilder.build_field_place(ptr %a.ptr20, ptr %a.ptr21), !dbg !261
  ret i64 %call22, !dbg !261

match.next12:                                     ; preds = %match.next
  %ctor.ptr24 = call ptr @HirExpr.Index(), !dbg !261
  %ctag.ptr25 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr24, i32 0, i32 0, !dbg !261
  %ctag.i826 = load i8, ptr %ctag.ptr25, align 1, !dbg !261
  %ctag27 = zext i8 %ctag.i826 to i64, !dbg !261
  %match.cmp28 = icmp eq i64 %tag, %ctag27, !dbg !261
  br i1 %match.cmp28, label %match.arm23, label %match.next29, !dbg !261

match.arm23:                                      ; preds = %match.next12
  %subj.ptr230 = inttoptr i64 %v.i64 to ptr, !dbg !261
  %pay.ptr31 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr230, i32 0, i32 1, !dbg !261
  %payload32 = load i64, ptr %pay.ptr31, align 8, !dbg !261
  %self33 = load ptr, ptr %self, align 8, !dbg !262
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !262
  %e35 = load ptr, ptr %e, align 8, !dbg !262
  %v.i6436 = ptrtoint ptr %e35 to i64, !dbg !262
  %a.ptr37 = inttoptr i64 %v.i6434 to ptr, !dbg !262
  %a.ptr38 = inttoptr i64 %v.i6436 to ptr, !dbg !262
  %call39 = call i64 @MirBuilder.build_index_place(ptr %a.ptr37, ptr %a.ptr38), !dbg !262
  ret i64 %call39, !dbg !262

match.next29:                                     ; preds = %match.next12
  br label %match.arm40, !dbg !262

match.arm40:                                      ; preds = %match.next29
  %self41 = load ptr, ptr %self, align 8, !dbg !263
  %v.i6442 = ptrtoint ptr %self41 to i64, !dbg !263
  %e43 = load ptr, ptr %e, align 8, !dbg !263
  %v.i6444 = ptrtoint ptr %e43 to i64, !dbg !263
  %call45 = call i64 @MirBuilder.build_expr(i64 %v.i6442, i64 %v.i6444), !dbg !263
  %val = alloca i64, align 8, !dbg !263
  store i64 %call45, ptr %val, align 8, !dbg !263
    #dbg_declare(ptr %val, !254, !DIExpression(), !264)
  %self46 = load ptr, ptr %self, align 8, !dbg !265
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !265
  %e48 = load ptr, ptr %e, align 8, !dbg !265
  %v.i6449 = ptrtoint ptr %e48 to i64, !dbg !265
  %call50 = call i64 @hir_expr_type(i64 %v.i6449), !dbg !265
  %a.ptr51 = inttoptr i64 %v.i6447 to ptr, !dbg !265
  %a.ptr52 = inttoptr i64 %call50 to ptr, !dbg !265
  %call53 = call i64 @MirBuilder.new_temp(ptr %a.ptr51, ptr %a.ptr52), !dbg !265
  %tid = alloca i64, align 8, !dbg !265
  store i64 %call53, ptr %tid, align 8, !dbg !265
    #dbg_declare(ptr %tid, !255, !DIExpression(), !266)
  %e54 = load ptr, ptr %e, align 8, !dbg !267
  %v.i6455 = ptrtoint ptr %e54 to i64, !dbg !267
  %call56 = call i64 @hir_expr_pos(i64 %v.i6455), !dbg !267
  %pos = alloca i64, align 8, !dbg !267
  store i64 %call56, ptr %pos, align 8, !dbg !267
    #dbg_declare(ptr %pos, !256, !DIExpression(), !268)
  %self57 = load ptr, ptr %self, align 8, !dbg !267
  %v.i6458 = ptrtoint ptr %self57 to i64, !dbg !267
  %call59 = call i64 @local_place(i64 %call53), !dbg !267
  %call60 = call i64 @use_operand(i64 %call45), !dbg !267
  %a.ptr61 = inttoptr i64 %v.i6458 to ptr, !dbg !267
  %a.ptr62 = inttoptr i64 %call59 to ptr, !dbg !267
  %a.ptr63 = inttoptr i64 %call60 to ptr, !dbg !267
  %a.ptr64 = inttoptr i64 %call56 to ptr, !dbg !267
  call void @MirBuilder.emit_assign(ptr %a.ptr61, ptr %a.ptr62, ptr %a.ptr63, ptr %a.ptr64), !dbg !267
  %call65 = call i64 @local_place(i64 %call53), !dbg !257
  ret i64 %call65, !dbg !257
}

declare i64 @AssignHirStmt.__field_get_target(i64)

declare i64 @AssignHirStmt.__field_get_pos(i64)

declare i64 @ReturnHirStmt.__field_get_value(i64)

declare i64 @ReturnHirStmt.__field_get_pos(i64)

declare i64 @LoopHirStmt.__field_get_cond(i64)

define void @MirBuilder.build_while_loop(ptr %0, ptr %1) !dbg !269 {
entry:
  %self = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %self, align 8, !dbg !233
  %l = alloca ptr, align 8, !dbg !233
  store ptr %1, ptr %l, align 8, !dbg !233
  %self1 = load ptr, ptr %self, align 8, !dbg !275
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !275
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !275
  %call = call i64 @MirBuilder.create_block(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !275
  %cond_bb = alloca i64, align 8, !dbg !275
  store i64 %call, ptr %cond_bb, align 8, !dbg !275
    #dbg_declare(ptr %cond_bb, !271, !DIExpression(), !276)
  %self2 = load ptr, ptr %self, align 8, !dbg !277
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !277
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !277
  %call5 = call i64 @MirBuilder.create_block(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !277
  %body_bb = alloca i64, align 8, !dbg !277
  store i64 %call5, ptr %body_bb, align 8, !dbg !277
    #dbg_declare(ptr %body_bb, !272, !DIExpression(), !278)
  %self6 = load ptr, ptr %self, align 8, !dbg !279
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !279
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !279
  %call9 = call i64 @MirBuilder.create_block(ptr %a.ptr8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !279
  %exit_bb = alloca i64, align 8, !dbg !279
  store i64 %call9, ptr %exit_bb, align 8, !dbg !279
    #dbg_declare(ptr %exit_bb, !273, !DIExpression(), !280)
  %self10 = load ptr, ptr %self, align 8, !dbg !279
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !279
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !279
  call void @MirBuilder.emit_goto(ptr %a.ptr12, i64 %call), !dbg !279
  %self13 = load ptr, ptr %self, align 8, !dbg !279
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !279
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !279
  call void @MirBuilder.switch_to_block(ptr %a.ptr15, i64 %call), !dbg !279
  %l16 = load i64, ptr %l, align 8, !dbg !279
  %xm.ptr = inttoptr i64 %l16 to ptr, !dbg !279
  %fget = call i64 @LoopHirStmt.__field_get_cond(ptr %xm.ptr), !dbg !279
  %match.res = alloca i64, align 8, !dbg !279
  store i64 0, ptr %match.res, align 8, !dbg !279
  %tag = and i64 %fget, 255, !dbg !279
  %tag.val = call i64 @Option.Some(), !dbg !279
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !279
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !279

match.end:                                        ; preds = %match.arm24, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !281
  %self30 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !281
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !281
  call void @MirBuilder.push_loop(ptr %a.ptr32, i64 %call, i64 %call9), !dbg !281
  %self33 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !281
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !281
  call void @MirBuilder.switch_to_block(ptr %a.ptr35, i64 %call5), !dbg !281
  %self36 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6437 = ptrtoint ptr %self36 to i64, !dbg !281
  %l38 = load i64, ptr %l, align 8, !dbg !281
  %xm.ptr39 = inttoptr i64 %l38 to ptr, !dbg !281
  %fget40 = call i64 @LoopHirStmt.__field_get_body(ptr %xm.ptr39), !dbg !281
  %a.ptr41 = inttoptr i64 %v.i6437 to ptr, !dbg !281
  %a.ptr42 = inttoptr i64 %fget40 to ptr, !dbg !281
  call void @MirBuilder.build_block_stmts(ptr %a.ptr41, ptr %a.ptr42), !dbg !281
  %self43 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !281
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !281
  %call46 = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr45), !dbg !281
  %p.nat = zext i1 %call46 to i64, !dbg !281
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !281
  %not = zext i1 %not.cmp to i64, !dbg !281
  %cond = trunc i64 %not to i1, !dbg !281
  br i1 %cond, label %then, label %else, !dbg !281

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !279
  %self17 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !281
  %call19 = call i64 @MirBuilder.build_expr(i64 %v.i6418, i64 %payload), !dbg !281
  %cond_op = alloca i64, align 8, !dbg !281
  store i64 %call19, ptr %cond_op, align 8, !dbg !281
    #dbg_declare(ptr %cond_op, !274, !DIExpression(), !282)
  %self20 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !281
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !281
  %a.ptr23 = inttoptr i64 %call19 to ptr, !dbg !281
  call void @MirBuilder.emit_branch(ptr %a.ptr22, ptr %a.ptr23, i64 %call5, i64 %call9), !dbg !281
  store i64 0, ptr %match.res, align 8, !dbg !281
  br label %match.end, !dbg !281

match.next:                                       ; preds = %entry
  %tag.val25 = call i64 @Option.None(), !dbg !281
  %match.cmp26 = icmp eq i64 %tag, %tag.val25, !dbg !281
  br i1 %match.cmp26, label %match.arm24, label %match.end, !dbg !281

match.arm24:                                      ; preds = %match.next
  %self27 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !281
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !281
  call void @MirBuilder.emit_goto(ptr %a.ptr29, i64 %call5), !dbg !281
  store i64 0, ptr %match.res, align 8, !dbg !281
  br label %match.end, !dbg !281

then:                                             ; preds = %match.end
  %self47 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6448 = ptrtoint ptr %self47 to i64, !dbg !281
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !281
  call void @MirBuilder.emit_goto(ptr %a.ptr49, i64 %call), !dbg !281
  br label %merge, !dbg !281

else:                                             ; preds = %match.end
  br label %merge, !dbg !281

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !281
  %self50 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6451 = ptrtoint ptr %self50 to i64, !dbg !281
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !281
  call void @MirBuilder.pop_loop(ptr %a.ptr52), !dbg !281
  %self53 = load ptr, ptr %self, align 8, !dbg !281
  %v.i6454 = ptrtoint ptr %self53 to i64, !dbg !281
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !281
  call void @MirBuilder.switch_to_block(ptr %a.ptr55, i64 %call9), !dbg !281
  ret void, !dbg !281
}

define void @MirBuilder.build_infinite_loop(ptr %0, ptr %1) !dbg !240 {
entry:
  %self = alloca ptr, align 8, !dbg !281
  store ptr %0, ptr %self, align 8, !dbg !281
  %l = alloca ptr, align 8, !dbg !281
  store ptr %1, ptr %l, align 8, !dbg !281
  %self1 = load ptr, ptr %self, align 8, !dbg !283
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !283
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !283
  %call = call i64 @MirBuilder.create_block(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !283
  %body_bb = alloca i64, align 8, !dbg !283
  store i64 %call, ptr %body_bb, align 8, !dbg !283
    #dbg_declare(ptr %body_bb, !242, !DIExpression(), !284)
  %self2 = load ptr, ptr %self, align 8, !dbg !239
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !239
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !239
  %call5 = call i64 @MirBuilder.create_block(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !239
  %exit_bb = alloca i64, align 8, !dbg !239
  store i64 %call5, ptr %exit_bb, align 8, !dbg !239
    #dbg_declare(ptr %exit_bb, !243, !DIExpression(), !285)
  %self6 = load ptr, ptr %self, align 8, !dbg !239
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !239
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !239
  call void @MirBuilder.emit_goto(ptr %a.ptr8, i64 %call), !dbg !239
  %self9 = load ptr, ptr %self, align 8, !dbg !239
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !239
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !239
  call void @MirBuilder.push_loop(ptr %a.ptr11, i64 %call, i64 %call5), !dbg !239
  %self12 = load ptr, ptr %self, align 8, !dbg !239
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !239
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !239
  call void @MirBuilder.switch_to_block(ptr %a.ptr14, i64 %call), !dbg !239
  %self15 = load ptr, ptr %self, align 8, !dbg !239
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !239
  %l17 = load i64, ptr %l, align 8, !dbg !239
  %xm.ptr = inttoptr i64 %l17 to ptr, !dbg !239
  %fget = call i64 @LoopHirStmt.__field_get_body(ptr %xm.ptr), !dbg !239
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !239
  %a.ptr19 = inttoptr i64 %fget to ptr, !dbg !239
  call void @MirBuilder.build_block_stmts(ptr %a.ptr18, ptr %a.ptr19), !dbg !239
  %self20 = load ptr, ptr %self, align 8, !dbg !239
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !239
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !239
  %call23 = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr22), !dbg !239
  %p.nat = zext i1 %call23 to i64, !dbg !239
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !239
  %not = zext i1 %not.cmp to i64, !dbg !239
  %cond = trunc i64 %not to i1, !dbg !239
  br i1 %cond, label %then, label %else, !dbg !239

then:                                             ; preds = %entry
  %self24 = load ptr, ptr %self, align 8, !dbg !239
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !239
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !239
  call void @MirBuilder.emit_goto(ptr %a.ptr26, i64 %call), !dbg !239
  br label %merge, !dbg !239

else:                                             ; preds = %entry
  br label %merge, !dbg !239

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !239
  %self27 = load ptr, ptr %self, align 8, !dbg !239
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !239
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !239
  call void @MirBuilder.pop_loop(ptr %a.ptr29), !dbg !239
  %self30 = load ptr, ptr %self, align 8, !dbg !239
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !239
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !239
  call void @MirBuilder.switch_to_block(ptr %a.ptr32, i64 %call5), !dbg !239
  ret void, !dbg !239
}

declare i64 @LoopHirStmt.__field_get_body(i64)

declare ptr @HirExpr.Ident(i64)

declare i64 @IdentHirExpr.__field_get_id(i64)

declare ptr @HirExpr.FieldAccess(i64)

define i64 @MirBuilder.build_field_place(ptr %0, ptr %1) !dbg !286 {
entry:
  %self = alloca ptr, align 8, !dbg !257
  store ptr %0, ptr %self, align 8, !dbg !257
  %e = alloca ptr, align 8, !dbg !257
  store ptr %1, ptr %e, align 8, !dbg !257
  %e1 = load ptr, ptr %e, align 8, !dbg !257
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !257
  %match.res = alloca i64, align 8, !dbg !257
  store i64 0, ptr %match.res, align 8, !dbg !257
  %is.null = icmp eq i64 %v.i64, 0, !dbg !257
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !257

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !257
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !257
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !257
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !257
  br label %tag.done, !dbg !257

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !257
  br label %tag.done, !dbg !257

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !257
  %ctor.ptr = call ptr @HirExpr.FieldAccess(), !dbg !257
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !257
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !257
  %ctag = zext i8 %ctag.i8 to i64, !dbg !257
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !257
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !257

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !291
  ret i64 %match.val, !dbg !291

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !257
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !257
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !257
  %self2 = load ptr, ptr %self, align 8, !dbg !292
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !292
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !292
  %fget = call i64 @FieldAccessHirExpr.__field_get_object(ptr %xm.ptr), !dbg !292
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !292
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !292
  %call = call i64 @MirBuilder.build_place(ptr %a.ptr, ptr %a.ptr4), !dbg !292
  %base = alloca i64, align 8, !dbg !292
  store i64 %call, ptr %base, align 8, !dbg !292
    #dbg_declare(ptr %base, !288, !DIExpression(), !293)
  %projs = alloca i64, align 8, !dbg !294
  %call5 = call i64 @List.new(), !dbg !294
  store i64 %call5, ptr %projs, align 8, !dbg !294
    #dbg_declare(ptr %projs, !289, !DIExpression(), !295)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !296
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !296
  %fget7 = call i64 @FieldAccessHirExpr.__field_get_field_index(ptr %xm.ptr6), !dbg !296
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !296
  store i64 %fget7, ptr %field, align 8, !dbg !296
  %xm.ptr8 = inttoptr i64 %payload to ptr, !dbg !296
  %fget9 = call i64 @FieldAccessHirExpr.__field_get_field_name(ptr %xm.ptr8), !dbg !296
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !296
  store i64 %fget9, ptr %field10, align 8, !dbg !296
  %xm.ptr11 = inttoptr i64 %payload to ptr, !dbg !296
  %fget12 = call i64 @FieldAccessHirExpr.__field_get_typ(ptr %xm.ptr11), !dbg !296
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !296
  store i64 %fget12, ptr %field13, align 8, !dbg !296
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !296
  %enum.ptr = call ptr @MirProj.Field(i64 %struct.i64), !dbg !296
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !296
  %fp = alloca i64, align 8, !dbg !296
  store i64 %enum.i64, ptr %fp, align 8, !dbg !296
    #dbg_declare(ptr %fp, !290, !DIExpression(), !297)
  %projs14 = load i64, ptr %projs, align 8, !dbg !296
  %call15 = call i64 @List.push(i64 %projs14, i64 %enum.i64), !dbg !296
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !298
  %s.ptr = inttoptr i64 %call to ptr, !dbg !298
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !298
  %local_id = load i64, ptr %field17, align 8, !dbg !298
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !298
  store i64 %local_id, ptr %field18, align 8, !dbg !298
  %projs19 = load i64, ptr %projs, align 8, !dbg !298
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !298
  store i64 %projs19, ptr %field20, align 8, !dbg !298
  %struct.i6421 = ptrtoint ptr %struct16 to i64, !dbg !298
  ret i64 %struct.i6421, !dbg !298

match.next:                                       ; preds = %tag.done
  br label %match.arm22, !dbg !298

match.arm22:                                      ; preds = %match.next
  %call23 = call i64 @local_place(i64 0), !dbg !291
  ret i64 %call23, !dbg !291
}

declare ptr @HirExpr.Index(i64)

define i64 @MirBuilder.build_index_place(ptr %0, ptr %1) !dbg !299 {
entry:
  %self = alloca ptr, align 8, !dbg !291
  store ptr %0, ptr %self, align 8, !dbg !291
  %e = alloca ptr, align 8, !dbg !291
  store ptr %1, ptr %e, align 8, !dbg !291
  %e1 = load ptr, ptr %e, align 8, !dbg !291
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !291
  %match.res = alloca i64, align 8, !dbg !291
  store i64 0, ptr %match.res, align 8, !dbg !291
  %is.null = icmp eq i64 %v.i64, 0, !dbg !291
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !291

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !291
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !291
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !291
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !291
  br label %tag.done, !dbg !291

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !291
  br label %tag.done, !dbg !291

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !291
  %ctor.ptr = call ptr @HirExpr.Index(), !dbg !291
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !291
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !291
  %ctag = zext i8 %ctag.i8 to i64, !dbg !291
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !291
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !291

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !307
  ret i64 %match.val, !dbg !307

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !291
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !291
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !291
  %self2 = load ptr, ptr %self, align 8, !dbg !308
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !308
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !308
  %fget = call i64 @IndexHirExpr.__field_get_object(ptr %xm.ptr), !dbg !308
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !308
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !308
  %call = call i64 @MirBuilder.build_place(ptr %a.ptr, ptr %a.ptr4), !dbg !308
  %base = alloca i64, align 8, !dbg !308
  store i64 %call, ptr %base, align 8, !dbg !308
    #dbg_declare(ptr %base, !301, !DIExpression(), !309)
  %self5 = load ptr, ptr %self, align 8, !dbg !310
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !310
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !310
  %fget8 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr7), !dbg !310
  %call9 = call i64 @MirBuilder.build_expr(i64 %v.i646, i64 %fget8), !dbg !310
  %index_op = alloca i64, align 8, !dbg !310
  store i64 %call9, ptr %index_op, align 8, !dbg !310
    #dbg_declare(ptr %index_op, !302, !DIExpression(), !311)
  %self10 = load ptr, ptr %self, align 8, !dbg !312
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !312
  %xm.ptr12 = inttoptr i64 %payload to ptr, !dbg !312
  %fget13 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr12), !dbg !312
  %call14 = call i64 @hir_expr_type(i64 %fget13), !dbg !312
  %a.ptr15 = inttoptr i64 %v.i6411 to ptr, !dbg !312
  %a.ptr16 = inttoptr i64 %call14 to ptr, !dbg !312
  %call17 = call i64 @MirBuilder.new_temp(ptr %a.ptr15, ptr %a.ptr16), !dbg !312
  %index_local = alloca i64, align 8, !dbg !312
  store i64 %call17, ptr %index_local, align 8, !dbg !312
    #dbg_declare(ptr %index_local, !303, !DIExpression(), !313)
  %xm.ptr18 = inttoptr i64 %payload to ptr, !dbg !314
  %fget19 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr18), !dbg !314
  %call20 = call i64 @hir_expr_pos(i64 %fget19), !dbg !314
  %pos = alloca i64, align 8, !dbg !314
  store i64 %call20, ptr %pos, align 8, !dbg !314
    #dbg_declare(ptr %pos, !304, !DIExpression(), !315)
  %self21 = load ptr, ptr %self, align 8, !dbg !314
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !314
  %call23 = call i64 @local_place(i64 %call17), !dbg !314
  %call24 = call i64 @use_operand(i64 %call9), !dbg !314
  %a.ptr25 = inttoptr i64 %v.i6422 to ptr, !dbg !314
  %a.ptr26 = inttoptr i64 %call23 to ptr, !dbg !314
  %a.ptr27 = inttoptr i64 %call24 to ptr, !dbg !314
  %a.ptr28 = inttoptr i64 %call20 to ptr, !dbg !314
  call void @MirBuilder.emit_assign(ptr %a.ptr25, ptr %a.ptr26, ptr %a.ptr27, ptr %a.ptr28), !dbg !314
  %projs = alloca i64, align 8, !dbg !316
  %call29 = call i64 @List.new(), !dbg !316
  store i64 %call29, ptr %projs, align 8, !dbg !316
    #dbg_declare(ptr %projs, !305, !DIExpression(), !317)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !318
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !318
  store i64 %call17, ptr %field, align 8, !dbg !318
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !318
  %fget31 = call i64 @IndexHirExpr.__field_get_typ(ptr %xm.ptr30), !dbg !318
  %field32 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !318
  store i64 %fget31, ptr %field32, align 8, !dbg !318
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !318
  %enum.ptr = call ptr @MirProj.Index(i64 %struct.i64), !dbg !318
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !318
  %ip = alloca i64, align 8, !dbg !318
  store i64 %enum.i64, ptr %ip, align 8, !dbg !318
    #dbg_declare(ptr %ip, !306, !DIExpression(), !319)
  %projs33 = load i64, ptr %projs, align 8, !dbg !318
  %call34 = call i64 @List.push(i64 %projs33, i64 %enum.i64), !dbg !318
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !320
  %s.ptr = inttoptr i64 %call to ptr, !dbg !320
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !320
  %local_id = load i64, ptr %field36, align 8, !dbg !320
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !320
  store i64 %local_id, ptr %field37, align 8, !dbg !320
  %projs38 = load i64, ptr %projs, align 8, !dbg !320
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !320
  store i64 %projs38, ptr %field39, align 8, !dbg !320
  %struct.i6440 = ptrtoint ptr %struct35 to i64, !dbg !320
  ret i64 %struct.i6440, !dbg !320

match.next:                                       ; preds = %tag.done
  br label %match.arm41, !dbg !320

match.arm41:                                      ; preds = %match.next
  %call42 = call i64 @local_place(i64 0), !dbg !307
  ret i64 %call42, !dbg !307
}

declare i64 @hir_expr_type(i64)

declare i64 @FieldAccessHirExpr.__field_get_object(i64)

declare ptr @MirProj.Field(i64)

declare i64 @FieldAccessHirExpr.__field_get_field_index(i64)

declare i64 @FieldAccessHirExpr.__field_get_field_name(i64)

declare i64 @FieldAccessHirExpr.__field_get_typ(i64)

declare i64 @IndexHirExpr.__field_get_object(i64)

declare i64 @IndexHirExpr.__field_get_index(i64)

declare ptr @MirProj.Index(i64)

declare i64 @IndexHirExpr.__field_get_typ(i64)

define internal void @_run_and_store(ptr %0, ptr %1) !dbg !321 {
entry:
  %mb = alloca ptr, align 8, !dbg !307
  store ptr %0, ptr %mb, align 8, !dbg !307
  %f = alloca ptr, align 8, !dbg !307
  store ptr %1, ptr %f, align 8, !dbg !307
  %mb1 = load ptr, ptr %mb, align 8, !dbg !325
  %v.i64 = ptrtoint ptr %mb1 to i64, !dbg !325
  %f2 = load i64, ptr %f, align 8, !dbg !325
  %xm.ptr = inttoptr i64 %f2 to ptr, !dbg !325
  %fget = call i64 @FnHirDecl.__field_get_ret_type(ptr %xm.ptr), !dbg !325
  %etag = call i64 @MirLocalKind.Temporary(), !dbg !325
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !325
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !325
  %a.ptr4 = inttoptr i64 %etag to ptr, !dbg !325
  %call = call i64 @MirBuilder.new_named_local(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), ptr %a.ptr3, ptr %a.ptr4), !dbg !325
  %ret_id = alloca i64, align 8, !dbg !325
  store i64 %call, ptr %ret_id, align 8, !dbg !325
    #dbg_declare(ptr %ret_id, !323, !DIExpression(), !326)
  %mb5 = load ptr, ptr %mb, align 8, !dbg !327
  %v.i646 = ptrtoint ptr %mb5 to i64, !dbg !327
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !327
  %call8 = call i64 @MirBuilder.create_block(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !327
  %entry9 = alloca i64, align 8, !dbg !327
  store i64 %call8, ptr %entry9, align 8, !dbg !327
    #dbg_declare(ptr %entry9, !324, !DIExpression(), !328)
  %mb10 = load ptr, ptr %mb, align 8, !dbg !327
  %v.i6411 = ptrtoint ptr %mb10 to i64, !dbg !327
  %f12 = load i64, ptr %f, align 8, !dbg !327
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !327
  %a.ptr14 = inttoptr i64 %f12 to ptr, !dbg !327
  call void @MirBuilder.run(ptr %a.ptr13, ptr %a.ptr14), !dbg !327
  %mb15 = load ptr, ptr %mb, align 8, !dbg !329
  %v.i6416 = ptrtoint ptr %mb15 to i64, !dbg !329
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !329
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !329
  %name = load i64, ptr %field, align 8, !dbg !329
  store i64 %name, ptr @_mir_fn_name, align 8, !dbg !329
  %mb17 = load ptr, ptr %mb, align 8, !dbg !330
  %v.i6418 = ptrtoint ptr %mb17 to i64, !dbg !330
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !330
  %call20 = call i64 @MirBuilder.get_block_count(ptr %a.ptr19), !dbg !330
  store i64 %call20, ptr @_mir_blocks, align 8, !dbg !330
  %mb21 = load ptr, ptr %mb, align 8, !dbg !331
  %v.i6422 = ptrtoint ptr %mb21 to i64, !dbg !331
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !331
  %call24 = call i64 @MirBuilder.get_local_count(ptr %a.ptr23), !dbg !331
  store i64 %call24, ptr @_mir_locals, align 8, !dbg !331
  %mb25 = load ptr, ptr %mb, align 8, !dbg !332
  %v.i6426 = ptrtoint ptr %mb25 to i64, !dbg !332
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !332
  %call28 = call i64 @MirBuilder.get_stmt_count(ptr %a.ptr27), !dbg !332
  store i64 %call28, ptr @_mir_stmts, align 8, !dbg !332
  %mb29 = load ptr, ptr %mb, align 8, !dbg !333
  %v.i6430 = ptrtoint ptr %mb29 to i64, !dbg !333
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !333
  %call32 = call i64 @MirBuilder.get_param_count(ptr %a.ptr31), !dbg !333
  store i64 %call32, ptr @_mir_params, align 8, !dbg !333
  ret void, !dbg !333
}

declare i64 @FnHirDecl.__field_get_ret_type(i64)

define void @mir_build(ptr %0) !dbg !334 {
entry:
  %f = alloca ptr, align 8, !dbg !333
  store ptr %0, ptr %f, align 8, !dbg !333
  %mb = alloca ptr, align 8, !dbg !337
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !337
  %f1 = load i64, ptr %f, align 8, !dbg !337
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !337
  %fget = call i64 @FnHirDecl.__field_get_name(ptr %xm.ptr), !dbg !337
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !337
  store i64 %fget, ptr %field, align 8, !dbg !337
  %f2 = load i64, ptr %f, align 8, !dbg !337
  %xm.ptr3 = inttoptr i64 %f2 to ptr, !dbg !337
  %fget4 = call i64 @FnHirDecl.__field_get_ret_type(ptr %xm.ptr3), !dbg !337
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !337
  store i64 %fget4, ptr %field5, align 8, !dbg !337
  %call = call i64 @List.new(), !dbg !337
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !337
  store i64 %call, ptr %field6, align 8, !dbg !337
  %call7 = call i64 @List.new(), !dbg !337
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !337
  store i64 %call7, ptr %field8, align 8, !dbg !337
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !337
  store i64 0, ptr %field9, align 8, !dbg !337
  %call10 = call i64 @List.new(), !dbg !337
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !337
  store i64 %call10, ptr %field11, align 8, !dbg !337
  %call12 = call i64 @List.new(), !dbg !337
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !337
  store i64 %call12, ptr %field13, align 8, !dbg !337
  %call14 = call i64 @List.new(), !dbg !337
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !337
  store i64 %call14, ptr %field15, align 8, !dbg !337
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !337
  store i64 0, ptr %field16, align 8, !dbg !337
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !337
  store i64 0, ptr %field17, align 8, !dbg !337
  %call18 = call i64 @List.new(), !dbg !337
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !337
  store i64 %call18, ptr %field19, align 8, !dbg !337
  %call20 = call i64 @List.new(), !dbg !337
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !337
  store i64 %call20, ptr %field21, align 8, !dbg !337
  %call22 = call i64 @List.new(), !dbg !337
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !337
  store i64 %call22, ptr %field23, align 8, !dbg !337
  %call24 = call i64 @List.new(), !dbg !337
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !337
  store i64 %call24, ptr %field25, align 8, !dbg !337
  %call26 = call i64 @List.new(), !dbg !337
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !337
  store i64 %call26, ptr %field27, align 8, !dbg !337
  %call28 = call i64 @List.new(), !dbg !337
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !337
  store i64 %call28, ptr %field29, align 8, !dbg !337
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !337
  store i64 %struct.i64, ptr %mb, align 8, !dbg !337
    #dbg_declare(ptr %mb, !336, !DIExpression(), !338)
  %mb30 = load ptr, ptr %mb, align 8, !dbg !337
  %v.i64 = ptrtoint ptr %mb30 to i64, !dbg !337
  %f31 = load i64, ptr %f, align 8, !dbg !337
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !337
  %a.ptr32 = inttoptr i64 %f31 to ptr, !dbg !337
  call void @_run_and_store(ptr %a.ptr, ptr %a.ptr32), !dbg !337
  ret void, !dbg !337
}

declare i64 @FnHirDecl.__field_get_name(i64)

define void @mir_build_and_cfg(ptr %0) !dbg !339 {
entry:
  %f = alloca ptr, align 8, !dbg !337
  store ptr %0, ptr %f, align 8, !dbg !337
  %mb = alloca ptr, align 8, !dbg !358
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !358
  %f1 = load i64, ptr %f, align 8, !dbg !358
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !358
  %fget = call i64 @FnHirDecl.__field_get_name(ptr %xm.ptr), !dbg !358
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !358
  store i64 %fget, ptr %field, align 8, !dbg !358
  %f2 = load i64, ptr %f, align 8, !dbg !358
  %xm.ptr3 = inttoptr i64 %f2 to ptr, !dbg !358
  %fget4 = call i64 @FnHirDecl.__field_get_ret_type(ptr %xm.ptr3), !dbg !358
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !358
  store i64 %fget4, ptr %field5, align 8, !dbg !358
  %call = call i64 @List.new(), !dbg !358
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !358
  store i64 %call, ptr %field6, align 8, !dbg !358
  %call7 = call i64 @List.new(), !dbg !358
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !358
  store i64 %call7, ptr %field8, align 8, !dbg !358
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !358
  store i64 0, ptr %field9, align 8, !dbg !358
  %call10 = call i64 @List.new(), !dbg !358
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !358
  store i64 %call10, ptr %field11, align 8, !dbg !358
  %call12 = call i64 @List.new(), !dbg !358
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !358
  store i64 %call12, ptr %field13, align 8, !dbg !358
  %call14 = call i64 @List.new(), !dbg !358
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !358
  store i64 %call14, ptr %field15, align 8, !dbg !358
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !358
  store i64 0, ptr %field16, align 8, !dbg !358
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !358
  store i64 0, ptr %field17, align 8, !dbg !358
  %call18 = call i64 @List.new(), !dbg !358
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !358
  store i64 %call18, ptr %field19, align 8, !dbg !358
  %call20 = call i64 @List.new(), !dbg !358
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !358
  store i64 %call20, ptr %field21, align 8, !dbg !358
  %call22 = call i64 @List.new(), !dbg !358
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !358
  store i64 %call22, ptr %field23, align 8, !dbg !358
  %call24 = call i64 @List.new(), !dbg !358
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !358
  store i64 %call24, ptr %field25, align 8, !dbg !358
  %call26 = call i64 @List.new(), !dbg !358
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !358
  store i64 %call26, ptr %field27, align 8, !dbg !358
  %call28 = call i64 @List.new(), !dbg !358
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !358
  store i64 %call28, ptr %field29, align 8, !dbg !358
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !358
  store i64 %struct.i64, ptr %mb, align 8, !dbg !358
    #dbg_declare(ptr %mb, !341, !DIExpression(), !359)
  %mb30 = load ptr, ptr %mb, align 8, !dbg !358
  %v.i64 = ptrtoint ptr %mb30 to i64, !dbg !358
  %f31 = load i64, ptr %f, align 8, !dbg !358
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !358
  %a.ptr32 = inttoptr i64 %f31 to ptr, !dbg !358
  call void @_run_and_store(ptr %a.ptr, ptr %a.ptr32), !dbg !358
  %succ_offsets = alloca i64, align 8, !dbg !360
  %call33 = call i64 @List.new(), !dbg !360
  store i64 %call33, ptr %succ_offsets, align 8, !dbg !360
    #dbg_declare(ptr %succ_offsets, !342, !DIExpression(), !361)
  %succ_counts = alloca i64, align 8, !dbg !362
  %call34 = call i64 @List.new(), !dbg !362
  store i64 %call34, ptr %succ_counts, align 8, !dbg !362
    #dbg_declare(ptr %succ_counts, !343, !DIExpression(), !363)
  %succ_ids = alloca i64, align 8, !dbg !364
  %call35 = call i64 @List.new(), !dbg !364
  store i64 %call35, ptr %succ_ids, align 8, !dbg !364
    #dbg_declare(ptr %succ_ids, !344, !DIExpression(), !365)
  %mb36 = load ptr, ptr %mb, align 8, !dbg !366
  %v.i6437 = ptrtoint ptr %mb36 to i64, !dbg !366
  %s.ptr = inttoptr i64 %v.i6437 to ptr, !dbg !366
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !366
  %next_block_id = load i64, ptr %field38, align 8, !dbg !366
  %bid = alloca i64, align 8, !dbg !366
  store i64 0, ptr %bid, align 8, !dbg !366
  br label %for.cond, !dbg !366

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !366
  %cmp = icmp slt i64 %i, %next_block_id, !dbg !366
  br i1 %cmp, label %for.body, label %for.end, !dbg !366

for.body:                                         ; preds = %for.cond
  %succ_ids39 = load i64, ptr %succ_ids, align 8, !dbg !367
  %call40 = call i64 @List.len(i64 %succ_ids39), !dbg !367
  %offset = alloca i64, align 8, !dbg !367
  store i64 %call40, ptr %offset, align 8, !dbg !367
    #dbg_declare(ptr %offset, !345, !DIExpression(), !368)
  %succ_offsets41 = load i64, ptr %succ_offsets, align 8, !dbg !367
  %call42 = call i64 @List.push(i64 %succ_offsets41, i64 %call40), !dbg !367
  %mb43 = load ptr, ptr %mb, align 8, !dbg !369
  %v.i6444 = ptrtoint ptr %mb43 to i64, !dbg !369
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !369
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 6, !dbg !369
  %block_terminators = load i64, ptr %field46, align 8, !dbg !369
  %bid47 = load i64, ptr %bid, align 8, !dbg !369
  %idx = call i64 @List.__index(i64 %block_terminators, i64 %bid47), !dbg !369
  %term = alloca i64, align 8, !dbg !369
  store i64 %idx, ptr %term, align 8, !dbg !369
    #dbg_declare(ptr %term, !346, !DIExpression(), !370)
  %count = alloca i64, align 8, !dbg !371
  store i64 0, ptr %count, align 8, !dbg !371
    #dbg_declare(ptr %count, !347, !DIExpression(), !372)
  %call48 = call i64 @MirTerminator.__field_get_kind(i64 %idx), !dbg !371
  %match.res = alloca i64, align 8, !dbg !371
  store i64 0, ptr %match.res, align 8, !dbg !371
  %is.null = icmp eq i64 %call48, 0, !dbg !371
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !371

for.inc:                                          ; preds = %match.end
  %i.cur121 = load i64, ptr %bid, align 8, !dbg !373
  %i.next122 = add i64 %i.cur121, 1, !dbg !373
  store i64 %i.next122, ptr %bid, align 8, !dbg !373
  br label %for.cond, !dbg !373

for.end:                                          ; preds = %for.cond
  %reachable = alloca i64, align 8, !dbg !374
  %call123 = call i64 @List.new(), !dbg !374
  store i64 %call123, ptr %reachable, align 8, !dbg !374
    #dbg_declare(ptr %reachable, !349, !DIExpression(), !375)
  %rpo_order = alloca i64, align 8, !dbg !376
  %call124 = call i64 @List.new(), !dbg !376
  store i64 %call124, ptr %rpo_order, align 8, !dbg !376
    #dbg_declare(ptr %rpo_order, !350, !DIExpression(), !377)
  %succ_offsets125 = load i64, ptr %succ_offsets, align 8, !dbg !376
  %succ_counts126 = load i64, ptr %succ_counts, align 8, !dbg !376
  %succ_ids127 = load i64, ptr %succ_ids, align 8, !dbg !376
  %mb128 = load ptr, ptr %mb, align 8, !dbg !376
  %v.i64129 = ptrtoint ptr %mb128 to i64, !dbg !376
  %s.ptr130 = inttoptr i64 %v.i64129 to ptr, !dbg !376
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 8, !dbg !376
  %next_block_id132 = load i64, ptr %field131, align 8, !dbg !376
  %reachable133 = load i64, ptr %reachable, align 8, !dbg !376
  %rpo_order134 = load i64, ptr %rpo_order, align 8, !dbg !376
  %call135 = call i64 @cfg_analyze_full(i64 %succ_offsets125, i64 %succ_counts126, i64 %succ_ids127, i64 %next_block_id132, i64 %reachable133, i64 %rpo_order134), !dbg !376
  %local_names = alloca i64, align 8, !dbg !378
  %call136 = call i64 @List.new(), !dbg !378
  store i64 %call136, ptr %local_names, align 8, !dbg !378
    #dbg_declare(ptr %local_names, !351, !DIExpression(), !379)
  %mb137 = load ptr, ptr %mb, align 8, !dbg !380
  %v.i64138 = ptrtoint ptr %mb137 to i64, !dbg !380
  %s.ptr139 = inttoptr i64 %v.i64138 to ptr, !dbg !380
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 4, !dbg !380
  %next_local_id = load i64, ptr %field140, align 8, !dbg !380
  %lid = alloca i64, align 8, !dbg !380
  store i64 0, ptr %lid, align 8, !dbg !380
  br label %for.cond141, !dbg !380

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %call48 to ptr, !dbg !371
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !371
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !371
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !371
  br label %tag.done, !dbg !371

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %call48, 255, !dbg !371
  br label %tag.done, !dbg !371

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !371
  %ctor.ptr = call ptr @MirTermKind.Goto(), !dbg !371
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !371
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !371
  %ctag = zext i8 %ctag.i8 to i64, !dbg !371
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !371
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !371

match.end:                                        ; preds = %match.arm112, %match.next87, %for.end101, %match.arm71, %match.arm53, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !373
  %succ_counts118 = load i64, ptr %succ_counts, align 8, !dbg !373
  %count119 = load i64, ptr %count, align 8, !dbg !373
  %call120 = call i64 @List.push(i64 %succ_counts118, i64 %count119), !dbg !373
  br label %for.inc, !dbg !373

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call48 to ptr, !dbg !371
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !371
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !371
  %succ_ids49 = load i64, ptr %succ_ids, align 8, !dbg !371
  %s.ptr50 = inttoptr i64 %payload to ptr, !dbg !371
  %field51 = getelementptr inbounds nuw { i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !371
  %target = load i64, ptr %field51, align 8, !dbg !371
  %call52 = call i64 @List.push(i64 %succ_ids49, i64 %target), !dbg !371
  store i64 1, ptr %count, align 8, !dbg !381
  store i64 1, ptr %match.res, align 8, !dbg !381
  br label %match.end, !dbg !381

match.next:                                       ; preds = %tag.done
  %ctor.ptr54 = call ptr @MirTermKind.Branch(), !dbg !381
  %ctag.ptr55 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr54, i32 0, i32 0, !dbg !381
  %ctag.i856 = load i8, ptr %ctag.ptr55, align 1, !dbg !381
  %ctag57 = zext i8 %ctag.i856 to i64, !dbg !381
  %match.cmp58 = icmp eq i64 %tag, %ctag57, !dbg !381
  br i1 %match.cmp58, label %match.arm53, label %match.next59, !dbg !381

match.arm53:                                      ; preds = %match.next
  %subj.ptr260 = inttoptr i64 %call48 to ptr, !dbg !381
  %pay.ptr61 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr260, i32 0, i32 1, !dbg !381
  %payload62 = load i64, ptr %pay.ptr61, align 8, !dbg !381
  %succ_ids63 = load i64, ptr %succ_ids, align 8, !dbg !381
  %s.ptr64 = inttoptr i64 %payload62 to ptr, !dbg !381
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 1, !dbg !381
  %then_block = load i64, ptr %field65, align 8, !dbg !381
  %call66 = call i64 @List.push(i64 %succ_ids63, i64 %then_block), !dbg !381
  %succ_ids67 = load i64, ptr %succ_ids, align 8, !dbg !381
  %s.ptr68 = inttoptr i64 %payload62 to ptr, !dbg !381
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 2, !dbg !381
  %else_block = load i64, ptr %field69, align 8, !dbg !381
  %call70 = call i64 @List.push(i64 %succ_ids67, i64 %else_block), !dbg !381
  store i64 2, ptr %count, align 8, !dbg !382
  store i64 2, ptr %match.res, align 8, !dbg !382
  br label %match.end, !dbg !382

match.next59:                                     ; preds = %match.next
  %ctor.ptr72 = call ptr @MirTermKind.Return(), !dbg !382
  %ctag.ptr73 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr72, i32 0, i32 0, !dbg !382
  %ctag.i874 = load i8, ptr %ctag.ptr73, align 1, !dbg !382
  %ctag75 = zext i8 %ctag.i874 to i64, !dbg !382
  %match.cmp76 = icmp eq i64 %tag, %ctag75, !dbg !382
  br i1 %match.cmp76, label %match.arm71, label %match.next77, !dbg !382

match.arm71:                                      ; preds = %match.next59
  %subj.ptr278 = inttoptr i64 %call48 to ptr, !dbg !382
  %pay.ptr79 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr278, i32 0, i32 1, !dbg !382
  %payload80 = load i64, ptr %pay.ptr79, align 8, !dbg !382
  store i64 0, ptr %count, align 8, !dbg !383
  store i64 0, ptr %match.res, align 8, !dbg !383
  br label %match.end, !dbg !383

match.next77:                                     ; preds = %match.next59
  %ctor.ptr82 = call ptr @MirTermKind.Switch(), !dbg !383
  %ctag.ptr83 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr82, i32 0, i32 0, !dbg !383
  %ctag.i884 = load i8, ptr %ctag.ptr83, align 1, !dbg !383
  %ctag85 = zext i8 %ctag.i884 to i64, !dbg !383
  %match.cmp86 = icmp eq i64 %tag, %ctag85, !dbg !383
  br i1 %match.cmp86, label %match.arm81, label %match.next87, !dbg !383

match.arm81:                                      ; preds = %match.next77
  %subj.ptr288 = inttoptr i64 %call48 to ptr, !dbg !383
  %pay.ptr89 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr288, i32 0, i32 1, !dbg !383
  %payload90 = load i64, ptr %pay.ptr89, align 8, !dbg !383
  %succ_ids91 = load i64, ptr %succ_ids, align 8, !dbg !383
  %xm.ptr92 = inttoptr i64 %payload90 to ptr, !dbg !383
  %fget93 = call i64 @SwitchMirTermKind.__field_get_otherwise(ptr %xm.ptr92), !dbg !383
  %call94 = call i64 @List.push(i64 %succ_ids91, i64 %fget93), !dbg !383
  store i64 1, ptr %count, align 8, !dbg !384
  %xm.ptr95 = inttoptr i64 %payload90 to ptr, !dbg !385
  %fget96 = call i64 @SwitchMirTermKind.__field_get_targets(ptr %xm.ptr95), !dbg !385
  %call97 = call i64 @List.len(i64 %fget96), !dbg !385
  %si = alloca i64, align 8, !dbg !385
  store i64 0, ptr %si, align 8, !dbg !385
  br label %for.cond98, !dbg !385

match.next87:                                     ; preds = %match.next77
  %ctor.ptr113 = call ptr @MirTermKind.Unreachable(), !dbg !386
  %ctag.ptr114 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr113, i32 0, i32 0, !dbg !386
  %ctag.i8115 = load i8, ptr %ctag.ptr114, align 1, !dbg !386
  %ctag116 = zext i8 %ctag.i8115 to i64, !dbg !386
  %match.cmp117 = icmp eq i64 %tag, %ctag116, !dbg !386
  br i1 %match.cmp117, label %match.arm112, label %match.end, !dbg !386

for.cond98:                                       ; preds = %for.inc100, %match.arm81
  %i102 = load i64, ptr %si, align 8, !dbg !385
  %cmp103 = icmp slt i64 %i102, %call97, !dbg !385
  br i1 %cmp103, label %for.body99, label %for.end101, !dbg !385

for.body99:                                       ; preds = %for.cond98
  %xm.ptr104 = inttoptr i64 %payload90 to ptr, !dbg !387
  %fget105 = call i64 @SwitchMirTermKind.__field_get_targets(ptr %xm.ptr104), !dbg !387
  %si106 = load i64, ptr %si, align 8, !dbg !387
  %idx107 = call i64 @List.__index(i64 %fget105, i64 %si106), !dbg !387
  %tgt = alloca i64, align 8, !dbg !387
  store i64 %idx107, ptr %tgt, align 8, !dbg !387
    #dbg_declare(ptr %tgt, !348, !DIExpression(), !388)
  %succ_ids108 = load i64, ptr %succ_ids, align 8, !dbg !387
  %call109 = call i64 @SwitchTargetMirTermKind.__field_get_block(i64 %idx107), !dbg !387
  %call110 = call i64 @List.push(i64 %succ_ids108, i64 %call109), !dbg !387
  %count111 = load i64, ptr %count, align 8, !dbg !386
  %add = add i64 %count111, 1, !dbg !386
  store i64 %add, ptr %count, align 8, !dbg !386
  br label %for.inc100, !dbg !386

for.inc100:                                       ; preds = %for.body99
  %i.cur = load i64, ptr %si, align 8, !dbg !386
  %i.next = add i64 %i.cur, 1, !dbg !386
  store i64 %i.next, ptr %si, align 8, !dbg !386
  br label %for.cond98, !dbg !386

for.end101:                                       ; preds = %for.cond98
  br label %match.end, !dbg !386

match.arm112:                                     ; preds = %match.next87
  store i64 0, ptr %count, align 8, !dbg !373
  store i64 0, ptr %match.res, align 8, !dbg !373
  br label %match.end, !dbg !373

for.cond141:                                      ; preds = %for.inc143, %for.end
  %i145 = load i64, ptr %lid, align 8, !dbg !380
  %cmp146 = icmp slt i64 %i145, %next_local_id, !dbg !380
  br i1 %cmp146, label %for.body142, label %for.end144, !dbg !380

for.body142:                                      ; preds = %for.cond141
  %lid147 = load i64, ptr %lid, align 8, !dbg !380
  %mb148 = load ptr, ptr %mb, align 8, !dbg !380
  %v.i64149 = ptrtoint ptr %mb148 to i64, !dbg !380
  %s.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !380
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 2, !dbg !380
  %locals = load i64, ptr %field151, align 8, !dbg !380
  %call152 = call i64 @List.len(i64 %locals), !dbg !380
  %lt = icmp slt i64 %lid147, %call152, !dbg !380
  %lt.i64 = zext i1 %lt to i64, !dbg !380
  %cond = trunc i64 %lt.i64 to i1, !dbg !380
  br i1 %cond, label %then, label %else, !dbg !380

for.inc143:                                       ; preds = %merge
  %i.cur166 = load i64, ptr %lid, align 8, !dbg !380
  %i.next167 = add i64 %i.cur166, 1, !dbg !380
  store i64 %i.next167, ptr %lid, align 8, !dbg !380
  br label %for.cond141, !dbg !380

for.end144:                                       ; preds = %for.cond141
  %mb168 = load ptr, ptr %mb, align 8, !dbg !389
  %v.i64169 = ptrtoint ptr %mb168 to i64, !dbg !389
  %a.ptr170 = inttoptr i64 %v.i64169 to ptr, !dbg !389
  %call171 = call i64 @MirBuilder.finish(ptr %a.ptr170), !dbg !389
  %mir_body = alloca i64, align 8, !dbg !389
  store i64 %call171, ptr %mir_body, align 8, !dbg !389
    #dbg_declare(ptr %mir_body, !352, !DIExpression(), !390)
  %call172 = call i64 @analyze_cfg(i64 %call171), !dbg !391
  %cfg_info = alloca i64, align 8, !dbg !391
  store i64 %call172, ptr %cfg_info, align 8, !dbg !391
    #dbg_declare(ptr %cfg_info, !353, !DIExpression(), !392)
  %call173 = call i64 @check_borrows(i64 %call171, i64 %call172), !dbg !393
  %borrow_result = alloca i64, align 8, !dbg !393
  store i64 %call173, ptr %borrow_result, align 8, !dbg !393
    #dbg_declare(ptr %borrow_result, !354, !DIExpression(), !394)
  %call174 = call i64 @check_lifetimes(i64 %call171, i64 %call172), !dbg !395
  %lifetime_result = alloca i64, align 8, !dbg !395
  store i64 %call174, ptr %lifetime_result, align 8, !dbg !395
    #dbg_declare(ptr %lifetime_result, !355, !DIExpression(), !396)
  %call175 = call i64 @analyze_escapes(i64 %call171, i64 %call172, i64 %call174), !dbg !397
  %escape_result = alloca i64, align 8, !dbg !397
  store i64 %call175, ptr %escape_result, align 8, !dbg !397
    #dbg_declare(ptr %escape_result, !356, !DIExpression(), !398)
  %call176 = call i64 @borrow_error_count(i64 %call173), !dbg !399
  store i64 %call176, ptr @_struct_borrow_errors, align 8, !dbg !399
  %call177 = call i64 @lifetime_error_count(i64 %call174), !dbg !400
  store i64 %call177, ptr @_struct_lifetime_errors, align 8, !dbg !400
  %call178 = call i64 @escape_error_count(i64 %call175), !dbg !401
  store i64 %call178, ptr @_struct_escape_errors, align 8, !dbg !401
  %call179 = call i64 @run_dce(i64 %call171, i64 %call172), !dbg !402
  %dce_result = alloca i64, align 8, !dbg !402
  store i64 %call179, ptr %dce_result, align 8, !dbg !402
    #dbg_declare(ptr %dce_result, !357, !DIExpression(), !403)
  %call180 = call i64 @dce_blocks_removed(i64 %call179), !dbg !404
  store i64 %call180, ptr @_struct_dce_blocks, align 8, !dbg !404
  %call181 = call i64 @dce_stmts_removed(i64 %call179), !dbg !405
  store i64 %call181, ptr @_struct_dce_stmts, align 8, !dbg !405
  %mb182 = load ptr, ptr %mb, align 8, !dbg !405
  %v.i64183 = ptrtoint ptr %mb182 to i64, !dbg !405
  %s.ptr184 = inttoptr i64 %v.i64183 to ptr, !dbg !405
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr184, i32 0, i32 10, !dbg !405
  %all_stmts = load i64, ptr %field185, align 8, !dbg !405
  %mb186 = load ptr, ptr %mb, align 8, !dbg !405
  %v.i64187 = ptrtoint ptr %mb186 to i64, !dbg !405
  %s.ptr188 = inttoptr i64 %v.i64187 to ptr, !dbg !405
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 11, !dbg !405
  %stmt_block_ids = load i64, ptr %field189, align 8, !dbg !405
  %mb190 = load ptr, ptr %mb, align 8, !dbg !405
  %v.i64191 = ptrtoint ptr %mb190 to i64, !dbg !405
  %s.ptr192 = inttoptr i64 %v.i64191 to ptr, !dbg !405
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr192, i32 0, i32 6, !dbg !405
  %block_terminators194 = load i64, ptr %field193, align 8, !dbg !405
  %mb195 = load ptr, ptr %mb, align 8, !dbg !405
  %v.i64196 = ptrtoint ptr %mb195 to i64, !dbg !405
  %s.ptr197 = inttoptr i64 %v.i64196 to ptr, !dbg !405
  %field198 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr197, i32 0, i32 8, !dbg !405
  %next_block_id199 = load i64, ptr %field198, align 8, !dbg !405
  %mb200 = load ptr, ptr %mb, align 8, !dbg !405
  %v.i64201 = ptrtoint ptr %mb200 to i64, !dbg !405
  %s.ptr202 = inttoptr i64 %v.i64201 to ptr, !dbg !405
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr202, i32 0, i32 4, !dbg !405
  %next_local_id204 = load i64, ptr %field203, align 8, !dbg !405
  %succ_offsets205 = load i64, ptr %succ_offsets, align 8, !dbg !405
  %succ_counts206 = load i64, ptr %succ_counts, align 8, !dbg !405
  %succ_ids207 = load i64, ptr %succ_ids, align 8, !dbg !405
  %reachable208 = load i64, ptr %reachable, align 8, !dbg !405
  %rpo_order209 = load i64, ptr %rpo_order, align 8, !dbg !405
  %mb210 = load ptr, ptr %mb, align 8, !dbg !405
  %v.i64211 = ptrtoint ptr %mb210 to i64, !dbg !405
  %s.ptr212 = inttoptr i64 %v.i64211 to ptr, !dbg !405
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr212, i32 0, i32 0, !dbg !405
  %name = load i64, ptr %field213, align 8, !dbg !405
  %local_names214 = load i64, ptr %local_names, align 8, !dbg !405
  %call215 = call i64 @mir_run_passes_with_data(i64 %all_stmts, i64 %stmt_block_ids, i64 %block_terminators194, i64 %next_block_id199, i64 %next_local_id204, i64 %succ_offsets205, i64 %succ_counts206, i64 %succ_ids207, i64 %reachable208, i64 %rpo_order209, i64 %name, i64 %local_names214), !dbg !405
  ret void, !dbg !405

then:                                             ; preds = %for.body142
  %local_names153 = load i64, ptr %local_names, align 8, !dbg !380
  %mb154 = load ptr, ptr %mb, align 8, !dbg !380
  %v.i64155 = ptrtoint ptr %mb154 to i64, !dbg !380
  %s.ptr156 = inttoptr i64 %v.i64155 to ptr, !dbg !380
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 2, !dbg !380
  %locals158 = load i64, ptr %field157, align 8, !dbg !380
  %lid159 = load i64, ptr %lid, align 8, !dbg !380
  %idx160 = call i64 @List.__index(i64 %locals158, i64 %lid159), !dbg !380
  %a.ptr161 = inttoptr i64 %idx160 to ptr, !dbg !380
  %call162 = call ptr @_get_local_name(ptr %a.ptr161), !dbg !380
  %r.nat = ptrtoint ptr %call162 to i64, !dbg !380
  %call163 = call i64 @List.push(i64 %local_names153, i64 %r.nat), !dbg !380
  br label %merge, !dbg !380

else:                                             ; preds = %for.body142
  %local_names164 = load i64, ptr %local_names, align 8, !dbg !380
  %call165 = call i64 @List.push(i64 %local_names164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !380
  br label %merge, !dbg !380

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call163, %then ], [ %call165, %else ], !dbg !380
  br label %for.inc143, !dbg !380
}

declare i64 @MirTerminator.__field_get_kind(i64)

declare ptr @MirTermKind.Switch(i64)

declare i64 @SwitchMirTermKind.__field_get_otherwise(i64)

declare i64 @SwitchMirTermKind.__field_get_targets(i64)

declare i64 @SwitchTargetMirTermKind.__field_get_block(i64)

declare i64 @cfg_analyze_full(i64, i64, i64, i64, i64, i64)

define internal ptr @_get_local_name(i64 %0) !dbg !406 {
entry:
  %local = alloca i64, align 8, !dbg !407
  store i64 %0, ptr %local, align 8, !dbg !407
  %local1 = load i64, ptr %local, align 8, !dbg !409
  %xm.ptr = inttoptr i64 %local1 to ptr, !dbg !409
  %fget = call i64 @MirLocal.__field_get_name(ptr %xm.ptr), !dbg !409
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !409
  ret ptr %ret.ptr, !dbg !409
}

declare i64 @analyze_cfg(i64)

declare i64 @check_borrows(i64, i64)

declare i64 @check_lifetimes(i64, i64)

declare i64 @analyze_escapes(i64, i64, i64)

declare i64 @borrow_error_count(i64)

declare i64 @lifetime_error_count(i64)

declare i64 @escape_error_count(i64)

declare i64 @run_dce(i64, i64)

declare i64 @dce_blocks_removed(i64)

declare i64 @dce_stmts_removed(i64)

declare i64 @mir_run_passes_with_data(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

define ptr @mir_result_fn_name() !dbg !410 {
entry:
  %_mir_fn_name = load ptr, ptr @_mir_fn_name, align 8, !dbg !411
  %v.i64 = ptrtoint ptr %_mir_fn_name to i64, !dbg !411
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !411
  ret ptr %ret.ptr, !dbg !411
}

define i64 @mir_result_blocks() !dbg !412 {
entry:
  %_mir_blocks = load i64, ptr @_mir_blocks, align 8, !dbg !413
  ret i64 %_mir_blocks, !dbg !413
}

define i64 @mir_result_locals() !dbg !414 {
entry:
  %_mir_locals = load i64, ptr @_mir_locals, align 8, !dbg !415
  ret i64 %_mir_locals, !dbg !415
}

define i64 @mir_result_stmts() !dbg !416 {
entry:
  %_mir_stmts = load i64, ptr @_mir_stmts, align 8, !dbg !417
  ret i64 %_mir_stmts, !dbg !417
}

define i64 @mir_result_params() !dbg !418 {
entry:
  %_mir_params = load i64, ptr @_mir_params, align 8, !dbg !419
  ret i64 %_mir_params, !dbg !419
}

define i64 @mir_result_struct_borrow_errors() !dbg !420 {
entry:
  %_struct_borrow_errors = load i64, ptr @_struct_borrow_errors, align 8, !dbg !421
  ret i64 %_struct_borrow_errors, !dbg !421
}

define i64 @mir_result_struct_lifetime_errors() !dbg !422 {
entry:
  %_struct_lifetime_errors = load i64, ptr @_struct_lifetime_errors, align 8, !dbg !423
  ret i64 %_struct_lifetime_errors, !dbg !423
}

define i64 @mir_result_struct_escape_errors() !dbg !424 {
entry:
  %_struct_escape_errors = load i64, ptr @_struct_escape_errors, align 8, !dbg !425
  ret i64 %_struct_escape_errors, !dbg !425
}

define i64 @mir_result_struct_dce_blocks() !dbg !426 {
entry:
  %_struct_dce_blocks = load i64, ptr @_struct_dce_blocks, align 8, !dbg !427
  ret i64 %_struct_dce_blocks, !dbg !427
}

define i64 @mir_result_struct_dce_stmts() !dbg !408 {
entry:
  %_struct_dce_stmts = load i64, ptr @_struct_dce_stmts, align 8, !dbg !407
  ret i64 %_struct_dce_stmts, !dbg !407
}

declare i64 @MirLocal.__field_get_name(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/builder.vl", directory: ".")
!2 = distinct !DISubprogram(name: "safe_const_unit", linkageName: "safe_const_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "c", scope: !2, file: !1, line: 43, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 43, column: 5, scope: !2)
!9 = !DILocation(line: 43, scope: !2)
!10 = !DILocation(line: 44, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "MirBuilder.run", linkageName: "MirBuilder.run", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !14, !15, !16, !17, !18, !19, !20}
!13 = !DILocalVariable(name: "p", scope: !11, file: !1, line: 82, type: !7)
!14 = !DILocalVariable(name: "p_name", scope: !11, file: !1, line: 83, type: !7)
!15 = !DILocalVariable(name: "p_typ", scope: !11, file: !1, line: 84, type: !7)
!16 = !DILocalVariable(name: "p_id", scope: !11, file: !1, line: 85, type: !7)
!17 = !DILocalVariable(name: "lid", scope: !11, file: !1, line: 86, type: !7)
!18 = !DILocalVariable(name: "f_body", scope: !11, file: !1, line: 93, type: !7)
!19 = !DILocalVariable(name: "val", scope: !11, file: !1, line: 96, type: !7)
!20 = !DILocalVariable(name: "pos", scope: !11, file: !1, line: 97, type: !7)
!21 = !DILocation(line: 80, column: 9, scope: !11)
!22 = !DILocation(line: 82, column: 13, scope: !11)
!23 = !DILocation(line: 82, scope: !11)
!24 = !DILocation(line: 83, column: 13, scope: !11)
!25 = !DILocation(line: 83, scope: !11)
!26 = !DILocation(line: 84, column: 13, scope: !11)
!27 = !DILocation(line: 84, scope: !11)
!28 = !DILocation(line: 85, column: 13, scope: !11)
!29 = !DILocation(line: 85, scope: !11)
!30 = !DILocation(line: 86, column: 13, scope: !11)
!31 = !DILocation(line: 86, scope: !11)
!32 = !DILocation(line: 93, column: 13, scope: !11)
!33 = !DILocation(line: 93, scope: !11)
!34 = !DILocation(line: 97, column: 21, scope: !11)
!35 = !DILocation(line: 96, column: 21, scope: !11)
!36 = !DILocation(line: 96, scope: !11)
!37 = !DILocation(line: 97, scope: !11)
!38 = distinct !DISubprogram(name: "MirBuilder.new_named_local", linkageName: "MirBuilder.new_named_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40}
!40 = !DILocalVariable(name: "id", scope: !38, file: !1, line: 216, type: !7)
!41 = !DILocation(line: 211, column: 9, scope: !42)
!42 = distinct !DISubprogram(name: "MirBuilder.new_temp", linkageName: "MirBuilder.new_temp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45}
!44 = !DILocalVariable(name: "id", scope: !42, file: !1, line: 207, type: !7)
!45 = !DILocalVariable(name: "name", scope: !42, file: !1, line: 209, type: !7)
!46 = !DILocation(line: 216, column: 9, scope: !38)
!47 = !DILocation(line: 216, scope: !38)
!48 = !DILocation(line: 217, column: 28, scope: !38)
!49 = !DILocation(line: 219, column: 9, scope: !38)
!50 = distinct !DISubprogram(name: "MirBuilder.bind", linkageName: "MirBuilder.bind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = distinct !DISubprogram(name: "MirBuilder.build_block_stmts", linkageName: "MirBuilder.build_block_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53}
!53 = !DILocalVariable(name: "s", scope: !51, file: !1, line: 347, type: !7)
!54 = !DILocation(line: 335, column: 9, scope: !55)
!55 = distinct !DISubprogram(name: "MirBuilder.loop_exit_target", linkageName: "MirBuilder.loop_exit_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "len", scope: !55, file: !1, line: 331, type: !7)
!58 = !DILocation(line: 343, column: 9, scope: !51)
!59 = !DILocation(line: 347, column: 13, scope: !51)
!60 = !DILocation(line: 345, column: 17, scope: !51)
!61 = !DILocation(line: 347, scope: !51)
!62 = distinct !DISubprogram(name: "MirBuilder.current_block_terminated", linkageName: "MirBuilder.current_block_terminated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 190, column: 31, scope: !64)
!64 = distinct !DISubprogram(name: "MirBuilder.terminate_block", linkageName: "MirBuilder.terminate_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66, !67, !68}
!66 = !DILocalVariable(name: "target", scope: !64, file: !1, line: 177, type: !7)
!67 = !DILocalVariable(name: "new_terms", scope: !64, file: !1, line: 178, type: !7)
!68 = !DILocalVariable(name: "new_flags", scope: !64, file: !1, line: 179, type: !7)
!69 = !DILocation(line: 196, column: 13, scope: !62)
!70 = !DILocation(line: 198, column: 9, scope: !62)
!71 = distinct !DISubprogram(name: "MirBuilder.emit_assign", linkageName: "MirBuilder.emit_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73}
!73 = !DILocalVariable(name: "stmt", scope: !71, file: !1, line: 250, type: !7)
!74 = !DILocation(line: 238, column: 9, scope: !75)
!75 = distinct !DISubprogram(name: "MirBuilder.resolve_binding", linkageName: "MirBuilder.resolve_binding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77}
!77 = !DILocalVariable(name: "i", scope: !75, file: !1, line: 231, type: !7)
!78 = !DILocation(line: 248, column: 13, scope: !71)
!79 = !DILocation(line: 250, column: 9, scope: !71)
!80 = !DILocation(line: 250, scope: !71)
!81 = !DILocation(line: 167, column: 28, scope: !82)
!82 = distinct !DISubprogram(name: "MirBuilder.switch_to_block", linkageName: "MirBuilder.switch_to_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 173, column: 13, scope: !64)
!84 = !DILocation(line: 177, column: 9, scope: !64)
!85 = !DILocation(line: 177, scope: !64)
!86 = !DILocation(line: 178, column: 9, scope: !64)
!87 = !DILocation(line: 178, scope: !64)
!88 = !DILocation(line: 179, column: 9, scope: !64)
!89 = !DILocation(line: 179, scope: !64)
!90 = !DILocation(line: 180, column: 9, scope: !64)
!91 = !DILocation(line: 189, column: 32, scope: !64)
!92 = distinct !DISubprogram(name: "MirBuilder.terminate_void_return", linkageName: "MirBuilder.terminate_void_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!93 = !DILocation(line: 270, column: 9, scope: !94)
!94 = distinct !DISubprogram(name: "MirBuilder.emit_void_call", linkageName: "MirBuilder.emit_void_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96}
!96 = !DILocalVariable(name: "stmt", scope: !94, file: !1, line: 270, type: !7)
!97 = distinct !DISubprogram(name: "MirBuilder.finish", linkageName: "MirBuilder.finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103, !104}
!99 = !DILocalVariable(name: "body", scope: !97, file: !1, line: 116, type: !7)
!100 = !DILocalVariable(name: "body_params", scope: !97, file: !1, line: 117, type: !7)
!101 = !DILocalVariable(name: "body_locals", scope: !97, file: !1, line: 118, type: !7)
!102 = !DILocalVariable(name: "body_blocks", scope: !97, file: !1, line: 119, type: !7)
!103 = !DILocalVariable(name: "blk", scope: !97, file: !1, line: 130, type: !7)
!104 = !DILocalVariable(name: "blk_stmts", scope: !97, file: !1, line: 131, type: !7)
!105 = !DILocation(line: 116, column: 9, scope: !97)
!106 = !DILocation(line: 116, scope: !97)
!107 = !DILocation(line: 117, column: 9, scope: !97)
!108 = !DILocation(line: 117, scope: !97)
!109 = !DILocation(line: 118, column: 9, scope: !97)
!110 = !DILocation(line: 118, scope: !97)
!111 = !DILocation(line: 119, column: 9, scope: !97)
!112 = !DILocation(line: 119, scope: !97)
!113 = !DILocation(line: 121, column: 9, scope: !97)
!114 = !DILocation(line: 125, column: 9, scope: !97)
!115 = !DILocation(line: 129, column: 9, scope: !97)
!116 = !DILocation(line: 130, column: 13, scope: !97)
!117 = !DILocation(line: 130, scope: !97)
!118 = !DILocation(line: 131, column: 13, scope: !97)
!119 = !DILocation(line: 131, scope: !97)
!120 = !DILocation(line: 133, column: 13, scope: !97)
!121 = !DILocation(line: 141, column: 9, scope: !97)
!122 = distinct !DISubprogram(name: "MirBuilder.get_fn_name", linkageName: "MirBuilder.get_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 145, column: 52, scope: !122)
!124 = distinct !DISubprogram(name: "MirBuilder.get_block_count", linkageName: "MirBuilder.get_block_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 146, column: 53, scope: !124)
!126 = distinct !DISubprogram(name: "MirBuilder.get_local_count", linkageName: "MirBuilder.get_local_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 147, column: 53, scope: !126)
!128 = distinct !DISubprogram(name: "MirBuilder.get_param_count", linkageName: "MirBuilder.get_param_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 148, column: 53, scope: !128)
!130 = distinct !DISubprogram(name: "MirBuilder.get_stmt_count", linkageName: "MirBuilder.get_stmt_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 149, column: 52, scope: !130)
!132 = distinct !DISubprogram(name: "MirBuilder.create_block", linkageName: "MirBuilder.create_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !133)
!133 = !{!134}
!134 = !DILocalVariable(name: "id", scope: !132, file: !1, line: 157, type: !7)
!135 = !DILocation(line: 157, column: 9, scope: !132)
!136 = !DILocation(line: 157, scope: !132)
!137 = !DILocation(line: 158, column: 28, scope: !132)
!138 = !DILocation(line: 162, column: 9, scope: !132)
!139 = !DILocation(line: 207, column: 9, scope: !42)
!140 = !DILocation(line: 207, scope: !42)
!141 = !DILocation(line: 208, column: 28, scope: !42)
!142 = !DILocation(line: 209, column: 9, scope: !42)
!143 = !DILocation(line: 209, scope: !42)
!144 = !DILocation(line: 231, column: 9, scope: !75)
!145 = !DILocation(line: 231, scope: !75)
!146 = !DILocation(line: 232, column: 9, scope: !75)
!147 = !DILocation(line: 233, column: 15, scope: !75)
!148 = !DILocation(line: 235, column: 17, scope: !75)
!149 = distinct !DISubprogram(name: "MirBuilder.emit_call", linkageName: "MirBuilder.emit_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151}
!151 = !DILocalVariable(name: "stmt", scope: !149, file: !1, line: 260, type: !7)
!152 = !DILocation(line: 258, column: 13, scope: !149)
!153 = !DILocation(line: 260, column: 9, scope: !149)
!154 = !DILocation(line: 260, scope: !149)
!155 = !DILocation(line: 268, column: 13, scope: !94)
!156 = !DILocation(line: 270, scope: !94)
!157 = distinct !DISubprogram(name: "MirBuilder.emit_goto", linkageName: "MirBuilder.emit_goto", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!158 = distinct !DISubprogram(name: "MirBuilder.emit_branch", linkageName: "MirBuilder.emit_branch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = distinct !DISubprogram(name: "MirBuilder.push_loop", linkageName: "MirBuilder.push_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!160 = distinct !DISubprogram(name: "MirBuilder.pop_loop", linkageName: "MirBuilder.pop_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164}
!162 = !DILocalVariable(name: "len", scope: !160, file: !1, line: 308, type: !7)
!163 = !DILocalVariable(name: "new_conds", scope: !160, file: !1, line: 312, type: !7)
!164 = !DILocalVariable(name: "new_exits", scope: !160, file: !1, line: 313, type: !7)
!165 = !DILocation(line: 308, column: 9, scope: !160)
!166 = !DILocation(line: 308, scope: !160)
!167 = !DILocation(line: 310, column: 13, scope: !160)
!168 = !DILocation(line: 312, column: 9, scope: !160)
!169 = !DILocation(line: 312, scope: !160)
!170 = !DILocation(line: 313, column: 9, scope: !160)
!171 = !DILocation(line: 313, scope: !160)
!172 = !DILocation(line: 314, column: 9, scope: !160)
!173 = !DILocation(line: 318, column: 31, scope: !160)
!174 = !DILocation(line: 319, column: 31, scope: !160)
!175 = distinct !DISubprogram(name: "MirBuilder.loop_cond_target", linkageName: "MirBuilder.loop_cond_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177}
!177 = !DILocalVariable(name: "len", scope: !175, file: !1, line: 323, type: !7)
!178 = !DILocation(line: 323, column: 9, scope: !175)
!179 = !DILocation(line: 323, scope: !175)
!180 = !DILocation(line: 325, column: 13, scope: !175)
!181 = !DILocation(line: 327, column: 9, scope: !175)
!182 = !DILocation(line: 331, column: 9, scope: !55)
!183 = !DILocation(line: 331, scope: !55)
!184 = !DILocation(line: 333, column: 13, scope: !55)
!185 = distinct !DISubprogram(name: "MirBuilder.build_stmt", linkageName: "MirBuilder.build_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 354, column: 13, scope: !185)
!187 = distinct !DISubprogram(name: "MirBuilder.build_expr_stmt", linkageName: "MirBuilder.build_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!188 = distinct !DISubprogram(name: "MirBuilder.build_var_decl", linkageName: "MirBuilder.build_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !189)
!189 = !{!190, !191, !192, !193, !194}
!190 = !DILocalVariable(name: "v_name", scope: !188, file: !1, line: 398, type: !7)
!191 = !DILocalVariable(name: "v_typ", scope: !188, file: !1, line: 399, type: !7)
!192 = !DILocalVariable(name: "v_id", scope: !188, file: !1, line: 400, type: !7)
!193 = !DILocalVariable(name: "lid", scope: !188, file: !1, line: 401, type: !7)
!194 = !DILocalVariable(name: "val", scope: !188, file: !1, line: 405, type: !7)
!195 = !DILocation(line: 398, column: 9, scope: !188)
!196 = !DILocation(line: 398, scope: !188)
!197 = !DILocation(line: 399, column: 9, scope: !188)
!198 = !DILocation(line: 399, scope: !188)
!199 = !DILocation(line: 400, column: 9, scope: !188)
!200 = !DILocation(line: 400, scope: !188)
!201 = !DILocation(line: 401, column: 9, scope: !188)
!202 = !DILocation(line: 401, scope: !188)
!203 = !DILocation(line: 405, column: 17, scope: !188)
!204 = !DILocation(line: 405, scope: !188)
!205 = distinct !DISubprogram(name: "MirBuilder.build_const_decl", linkageName: "MirBuilder.build_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209, !210, !211}
!207 = !DILocalVariable(name: "c_name", scope: !205, file: !1, line: 413, type: !7)
!208 = !DILocalVariable(name: "c_typ", scope: !205, file: !1, line: 414, type: !7)
!209 = !DILocalVariable(name: "c_id", scope: !205, file: !1, line: 415, type: !7)
!210 = !DILocalVariable(name: "lid", scope: !205, file: !1, line: 416, type: !7)
!211 = !DILocalVariable(name: "val", scope: !205, file: !1, line: 418, type: !7)
!212 = !DILocation(line: 413, column: 9, scope: !205)
!213 = !DILocation(line: 413, scope: !205)
!214 = !DILocation(line: 414, column: 9, scope: !205)
!215 = !DILocation(line: 414, scope: !205)
!216 = !DILocation(line: 415, column: 9, scope: !205)
!217 = !DILocation(line: 415, scope: !205)
!218 = !DILocation(line: 416, column: 9, scope: !205)
!219 = !DILocation(line: 416, scope: !205)
!220 = !DILocation(line: 418, column: 9, scope: !205)
!221 = !DILocation(line: 418, scope: !205)
!222 = distinct !DISubprogram(name: "MirBuilder.build_assign_stmt", linkageName: "MirBuilder.build_assign_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !223)
!223 = !{!224, !225}
!224 = !DILocalVariable(name: "val", scope: !222, file: !1, line: 423, type: !7)
!225 = !DILocalVariable(name: "dest", scope: !222, file: !1, line: 424, type: !7)
!226 = !DILocation(line: 423, column: 9, scope: !222)
!227 = !DILocation(line: 423, scope: !222)
!228 = !DILocation(line: 424, column: 9, scope: !222)
!229 = !DILocation(line: 424, scope: !222)
!230 = distinct !DISubprogram(name: "MirBuilder.build_return", linkageName: "MirBuilder.build_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232}
!232 = !DILocalVariable(name: "val", scope: !230, file: !1, line: 431, type: !7)
!233 = !DILocation(line: 431, column: 17, scope: !230)
!234 = !DILocation(line: 431, scope: !230)
!235 = distinct !DISubprogram(name: "MirBuilder.build_loop", linkageName: "MirBuilder.build_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!236 = distinct !DISubprogram(name: "MirBuilder.build_break", linkageName: "MirBuilder.build_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !237)
!237 = !{!238}
!238 = !DILocalVariable(name: "target", scope: !236, file: !1, line: 501, type: !7)
!239 = !DILocation(line: 486, column: 9, scope: !240)
!240 = distinct !DISubprogram(name: "MirBuilder.build_infinite_loop", linkageName: "MirBuilder.build_infinite_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !241)
!241 = !{!242, !243}
!242 = !DILocalVariable(name: "body_bb", scope: !240, file: !1, line: 485, type: !7)
!243 = !DILocalVariable(name: "exit_bb", scope: !240, file: !1, line: 486, type: !7)
!244 = !DILocation(line: 501, column: 9, scope: !236)
!245 = !DILocation(line: 501, scope: !236)
!246 = distinct !DISubprogram(name: "MirBuilder.build_continue", linkageName: "MirBuilder.build_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !247)
!247 = !{!248}
!248 = !DILocalVariable(name: "target", scope: !246, file: !1, line: 506, type: !7)
!249 = !DILocation(line: 506, column: 9, scope: !246)
!250 = !DILocation(line: 506, scope: !246)
!251 = distinct !DISubprogram(name: "MirBuilder.build_place", linkageName: "MirBuilder.build_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !252)
!252 = !{!253, !254, !255, !256}
!253 = !DILocalVariable(name: "lid", scope: !251, file: !1, line: 518, type: !7)
!254 = !DILocalVariable(name: "val", scope: !251, file: !1, line: 529, type: !7)
!255 = !DILocalVariable(name: "tid", scope: !251, file: !1, line: 530, type: !7)
!256 = !DILocalVariable(name: "pos", scope: !251, file: !1, line: 531, type: !7)
!257 = !DILocation(line: 533, column: 17, scope: !251)
!258 = !DILocation(line: 518, column: 17, scope: !251)
!259 = !DILocation(line: 518, scope: !251)
!260 = !DILocation(line: 519, column: 17, scope: !251)
!261 = !DILocation(line: 522, column: 17, scope: !251)
!262 = !DILocation(line: 525, column: 17, scope: !251)
!263 = !DILocation(line: 529, column: 17, scope: !251)
!264 = !DILocation(line: 529, scope: !251)
!265 = !DILocation(line: 530, column: 17, scope: !251)
!266 = !DILocation(line: 530, scope: !251)
!267 = !DILocation(line: 531, column: 17, scope: !251)
!268 = !DILocation(line: 531, scope: !251)
!269 = distinct !DISubprogram(name: "MirBuilder.build_while_loop", linkageName: "MirBuilder.build_while_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271, !272, !273, !274}
!271 = !DILocalVariable(name: "cond_bb", scope: !269, file: !1, line: 456, type: !7)
!272 = !DILocalVariable(name: "body_bb", scope: !269, file: !1, line: 457, type: !7)
!273 = !DILocalVariable(name: "exit_bb", scope: !269, file: !1, line: 458, type: !7)
!274 = !DILocalVariable(name: "cond_op", scope: !269, file: !1, line: 465, type: !7)
!275 = !DILocation(line: 456, column: 9, scope: !269)
!276 = !DILocation(line: 456, scope: !269)
!277 = !DILocation(line: 457, column: 9, scope: !269)
!278 = !DILocation(line: 457, scope: !269)
!279 = !DILocation(line: 458, column: 9, scope: !269)
!280 = !DILocation(line: 458, scope: !269)
!281 = !DILocation(line: 465, column: 17, scope: !269)
!282 = !DILocation(line: 465, scope: !269)
!283 = !DILocation(line: 485, column: 9, scope: !240)
!284 = !DILocation(line: 485, scope: !240)
!285 = !DILocation(line: 486, scope: !240)
!286 = distinct !DISubprogram(name: "MirBuilder.build_field_place", linkageName: "MirBuilder.build_field_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !287)
!287 = !{!288, !289, !290}
!288 = !DILocalVariable(name: "base", scope: !286, file: !1, line: 541, type: !7)
!289 = !DILocalVariable(name: "projs", scope: !286, file: !1, line: 543, type: !7)
!290 = !DILocalVariable(name: "fp", scope: !286, file: !1, line: 544, type: !7)
!291 = !DILocation(line: 553, column: 17, scope: !286)
!292 = !DILocation(line: 541, column: 17, scope: !286)
!293 = !DILocation(line: 541, scope: !286)
!294 = !DILocation(line: 543, column: 17, scope: !286)
!295 = !DILocation(line: 543, scope: !286)
!296 = !DILocation(line: 544, column: 17, scope: !286)
!297 = !DILocation(line: 544, scope: !286)
!298 = !DILocation(line: 550, column: 17, scope: !286)
!299 = distinct !DISubprogram(name: "MirBuilder.build_index_place", linkageName: "MirBuilder.build_index_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !300)
!300 = !{!301, !302, !303, !304, !305, !306}
!301 = !DILocalVariable(name: "base", scope: !299, file: !1, line: 561, type: !7)
!302 = !DILocalVariable(name: "index_op", scope: !299, file: !1, line: 562, type: !7)
!303 = !DILocalVariable(name: "index_local", scope: !299, file: !1, line: 564, type: !7)
!304 = !DILocalVariable(name: "pos", scope: !299, file: !1, line: 565, type: !7)
!305 = !DILocalVariable(name: "projs", scope: !299, file: !1, line: 568, type: !7)
!306 = !DILocalVariable(name: "ip", scope: !299, file: !1, line: 569, type: !7)
!307 = !DILocation(line: 577, column: 17, scope: !299)
!308 = !DILocation(line: 561, column: 17, scope: !299)
!309 = !DILocation(line: 561, scope: !299)
!310 = !DILocation(line: 562, column: 17, scope: !299)
!311 = !DILocation(line: 562, scope: !299)
!312 = !DILocation(line: 564, column: 17, scope: !299)
!313 = !DILocation(line: 564, scope: !299)
!314 = !DILocation(line: 565, column: 17, scope: !299)
!315 = !DILocation(line: 565, scope: !299)
!316 = !DILocation(line: 568, column: 17, scope: !299)
!317 = !DILocation(line: 568, scope: !299)
!318 = !DILocation(line: 569, column: 17, scope: !299)
!319 = !DILocation(line: 569, scope: !299)
!320 = !DILocation(line: 574, column: 17, scope: !299)
!321 = distinct !DISubprogram(name: "_run_and_store", linkageName: "_run_and_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !322)
!322 = !{!323, !324}
!323 = !DILocalVariable(name: "ret_id", scope: !321, file: !1, line: 596, type: !7)
!324 = !DILocalVariable(name: "entry", scope: !321, file: !1, line: 597, type: !7)
!325 = !DILocation(line: 596, column: 5, scope: !321)
!326 = !DILocation(line: 596, scope: !321)
!327 = !DILocation(line: 597, column: 5, scope: !321)
!328 = !DILocation(line: 597, scope: !321)
!329 = !DILocation(line: 599, column: 18, scope: !321)
!330 = !DILocation(line: 600, column: 17, scope: !321)
!331 = !DILocation(line: 601, column: 17, scope: !321)
!332 = !DILocation(line: 602, column: 16, scope: !321)
!333 = !DILocation(line: 603, column: 17, scope: !321)
!334 = distinct !DISubprogram(name: "mir_build", linkageName: "mir_build", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !335)
!335 = !{!336}
!336 = !DILocalVariable(name: "mb", scope: !334, file: !1, line: 607, type: !7)
!337 = !DILocation(line: 607, column: 5, scope: !334)
!338 = !DILocation(line: 607, scope: !334)
!339 = distinct !DISubprogram(name: "mir_build_and_cfg", linkageName: "mir_build_and_cfg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !340)
!340 = !{!341, !342, !343, !344, !345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !355, !356, !357}
!341 = !DILocalVariable(name: "mb", scope: !339, file: !1, line: 623, type: !7)
!342 = !DILocalVariable(name: "succ_offsets", scope: !339, file: !1, line: 636, type: !7)
!343 = !DILocalVariable(name: "succ_counts", scope: !339, file: !1, line: 637, type: !7)
!344 = !DILocalVariable(name: "succ_ids", scope: !339, file: !1, line: 638, type: !7)
!345 = !DILocalVariable(name: "offset", scope: !339, file: !1, line: 640, type: !7)
!346 = !DILocalVariable(name: "term", scope: !339, file: !1, line: 642, type: !7)
!347 = !DILocalVariable(name: "count", scope: !339, file: !1, line: 643, type: !7)
!348 = !DILocalVariable(name: "tgt", scope: !339, file: !1, line: 660, type: !7)
!349 = !DILocalVariable(name: "reachable", scope: !339, file: !1, line: 670, type: !7)
!350 = !DILocalVariable(name: "rpo_order", scope: !339, file: !1, line: 671, type: !7)
!351 = !DILocalVariable(name: "local_names", scope: !339, file: !1, line: 677, type: !7)
!352 = !DILocalVariable(name: "mir_body", scope: !339, file: !1, line: 686, type: !7)
!353 = !DILocalVariable(name: "cfg_info", scope: !339, file: !1, line: 688, type: !7)
!354 = !DILocalVariable(name: "borrow_result", scope: !339, file: !1, line: 689, type: !7)
!355 = !DILocalVariable(name: "lifetime_result", scope: !339, file: !1, line: 690, type: !7)
!356 = !DILocalVariable(name: "escape_result", scope: !339, file: !1, line: 691, type: !7)
!357 = !DILocalVariable(name: "dce_result", scope: !339, file: !1, line: 698, type: !7)
!358 = !DILocation(line: 623, column: 5, scope: !339)
!359 = !DILocation(line: 623, scope: !339)
!360 = !DILocation(line: 636, column: 5, scope: !339)
!361 = !DILocation(line: 636, scope: !339)
!362 = !DILocation(line: 637, column: 5, scope: !339)
!363 = !DILocation(line: 637, scope: !339)
!364 = !DILocation(line: 638, column: 5, scope: !339)
!365 = !DILocation(line: 638, scope: !339)
!366 = !DILocation(line: 639, column: 5, scope: !339)
!367 = !DILocation(line: 640, column: 9, scope: !339)
!368 = !DILocation(line: 640, scope: !339)
!369 = !DILocation(line: 642, column: 9, scope: !339)
!370 = !DILocation(line: 642, scope: !339)
!371 = !DILocation(line: 643, column: 9, scope: !339)
!372 = !DILocation(line: 643, scope: !339)
!373 = !DILocation(line: 665, column: 48, scope: !339)
!374 = !DILocation(line: 670, column: 5, scope: !339)
!375 = !DILocation(line: 670, scope: !339)
!376 = !DILocation(line: 671, column: 5, scope: !339)
!377 = !DILocation(line: 671, scope: !339)
!378 = !DILocation(line: 677, column: 5, scope: !339)
!379 = !DILocation(line: 677, scope: !339)
!380 = !DILocation(line: 678, column: 5, scope: !339)
!381 = !DILocation(line: 648, column: 23, scope: !339)
!382 = !DILocation(line: 653, column: 23, scope: !339)
!383 = !DILocation(line: 655, column: 46, scope: !339)
!384 = !DILocation(line: 658, column: 23, scope: !339)
!385 = !DILocation(line: 659, column: 17, scope: !339)
!386 = !DILocation(line: 662, column: 27, scope: !339)
!387 = !DILocation(line: 660, column: 21, scope: !339)
!388 = !DILocation(line: 660, scope: !339)
!389 = !DILocation(line: 686, column: 5, scope: !339)
!390 = !DILocation(line: 686, scope: !339)
!391 = !DILocation(line: 688, column: 5, scope: !339)
!392 = !DILocation(line: 688, scope: !339)
!393 = !DILocation(line: 689, column: 5, scope: !339)
!394 = !DILocation(line: 689, scope: !339)
!395 = !DILocation(line: 690, column: 5, scope: !339)
!396 = !DILocation(line: 690, scope: !339)
!397 = !DILocation(line: 691, column: 5, scope: !339)
!398 = !DILocation(line: 691, scope: !339)
!399 = !DILocation(line: 693, column: 27, scope: !339)
!400 = !DILocation(line: 694, column: 29, scope: !339)
!401 = !DILocation(line: 695, column: 27, scope: !339)
!402 = !DILocation(line: 698, column: 5, scope: !339)
!403 = !DILocation(line: 698, scope: !339)
!404 = !DILocation(line: 699, column: 24, scope: !339)
!405 = !DILocation(line: 700, column: 23, scope: !339)
!406 = distinct !DISubprogram(name: "_get_local_name", linkageName: "_get_local_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!407 = !DILocation(line: 717, column: 44, scope: !408)
!408 = distinct !DISubprogram(name: "mir_result_struct_dce_stmts", linkageName: "mir_result_struct_dce_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!409 = !DILocation(line: 721, column: 5, scope: !406)
!410 = distinct !DISubprogram(name: "mir_result_fn_name", linkageName: "mir_result_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!411 = !DILocation(line: 708, column: 38, scope: !410)
!412 = distinct !DISubprogram(name: "mir_result_blocks", linkageName: "mir_result_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!413 = !DILocation(line: 709, column: 34, scope: !412)
!414 = distinct !DISubprogram(name: "mir_result_locals", linkageName: "mir_result_locals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!415 = !DILocation(line: 710, column: 34, scope: !414)
!416 = distinct !DISubprogram(name: "mir_result_stmts", linkageName: "mir_result_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!417 = !DILocation(line: 711, column: 33, scope: !416)
!418 = distinct !DISubprogram(name: "mir_result_params", linkageName: "mir_result_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!419 = !DILocation(line: 712, column: 34, scope: !418)
!420 = distinct !DISubprogram(name: "mir_result_struct_borrow_errors", linkageName: "mir_result_struct_borrow_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!421 = !DILocation(line: 713, column: 48, scope: !420)
!422 = distinct !DISubprogram(name: "mir_result_struct_lifetime_errors", linkageName: "mir_result_struct_lifetime_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!423 = !DILocation(line: 714, column: 50, scope: !422)
!424 = distinct !DISubprogram(name: "mir_result_struct_escape_errors", linkageName: "mir_result_struct_escape_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!425 = !DILocation(line: 715, column: 48, scope: !424)
!426 = distinct !DISubprogram(name: "mir_result_struct_dce_blocks", linkageName: "mir_result_struct_dce_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!427 = !DILocation(line: 716, column: 45, scope: !426)
