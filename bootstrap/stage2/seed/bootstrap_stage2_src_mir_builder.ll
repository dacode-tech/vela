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

declare i64 @MirOp.Constant(i64)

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
  %f1 = load i64, ptr %f, align 8, !dbg !17
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !17
  %fget = call i64 @FnHirDecl.__field_get_params(ptr %xm.ptr), !dbg !17
  %call = call i64 @List.len(i64 %fget), !dbg !17
  %i = alloca i64, align 8, !dbg !17
  store i64 0, ptr %i, align 8, !dbg !17
  br label %for.cond, !dbg !17

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !17
  %cmp = icmp slt i64 %i2, %call, !dbg !17
  br i1 %cmp, label %for.body, label %for.end, !dbg !17

for.body:                                         ; preds = %for.cond
  %f3 = load i64, ptr %f, align 8, !dbg !18
  %xm.ptr4 = inttoptr i64 %f3 to ptr, !dbg !18
  %fget5 = call i64 @FnHirDecl.__field_get_params(ptr %xm.ptr4), !dbg !18
  %i6 = load i64, ptr %i, align 8, !dbg !18
  %idx = call i64 @List.__index(i64 %fget5, i64 %i6), !dbg !18
  %p = alloca i64, align 8, !dbg !18
  store i64 %idx, ptr %p, align 8, !dbg !18
    #dbg_declare(ptr %p, !13, !DIExpression(), !19)
  %self7 = load ptr, ptr %self, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %self7 to i64, !dbg !20
  %f.ptr = inttoptr i64 %idx to ptr, !dbg !20
  %fget8 = call i64 @MirBuilder.__field_get_name(ptr %f.ptr), !dbg !20
  %etag = call i64 @MirLocalKind.Parameter(), !dbg !20
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %a.ptr9 = inttoptr i64 %fget8 to ptr, !dbg !20
  %a.ptr10 = inttoptr i64 %idx to ptr, !dbg !20
  %a.ptr11 = inttoptr i64 %etag to ptr, !dbg !20
  %call12 = call i64 @MirBuilder.new_named_local(ptr %a.ptr, ptr %a.ptr9, ptr %a.ptr10, ptr %a.ptr11), !dbg !20
  %lid = alloca i64, align 8, !dbg !20
  store i64 %call12, ptr %lid, align 8, !dbg !20
    #dbg_declare(ptr %lid, !14, !DIExpression(), !21)
  %self13 = load ptr, ptr %self, align 8, !dbg !20
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !20
  %s.ptr = inttoptr i64 %v.i6414 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !20
  %params = load i64, ptr %field, align 8, !dbg !20
  %f.ptr15 = inttoptr i64 %idx to ptr, !dbg !20
  %fget16 = call i64 @MirBuilder.__field_get_name(ptr %f.ptr15), !dbg !20
  %etag17 = call i64 @MirLocalKind.Parameter(), !dbg !20
  %call18 = call i64 @new_local(i64 %call12, i64 %fget16, i64 %idx, i64 %etag17), !dbg !20
  %call19 = call i64 @List.push(i64 %params, i64 %call18), !dbg !20
  %self20 = load ptr, ptr %self, align 8, !dbg !20
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !20
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !20
  call void @MirBuilder.bind(ptr %a.ptr22, i64 %idx, i64 %call12), !dbg !20
  br label %for.inc, !dbg !20

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !20
  %i.next = add i64 %i.cur, 1, !dbg !20
  store i64 %i.next, ptr %i, align 8, !dbg !20
  br label %for.cond, !dbg !20

for.end:                                          ; preds = %for.cond
  %self23 = load ptr, ptr %self, align 8, !dbg !20
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !20
  %f25 = load i64, ptr %f, align 8, !dbg !20
  %xm.ptr26 = inttoptr i64 %f25 to ptr, !dbg !20
  %fget27 = call i64 @FnHirDecl.__field_get_body(ptr %xm.ptr26), !dbg !20
  %a.ptr28 = inttoptr i64 %v.i6424 to ptr, !dbg !20
  %a.ptr29 = inttoptr i64 %fget27 to ptr, !dbg !20
  call void @MirBuilder.build_block_stmts(ptr %a.ptr28, ptr %a.ptr29), !dbg !20
  %self30 = load ptr, ptr %self, align 8, !dbg !20
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !20
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !20
  %call33 = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr32), !dbg !20
  %p.nat = zext i1 %call33 to i64, !dbg !20
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !20
  %not = zext i1 %not.cmp to i64, !dbg !20
  %cond = trunc i64 %not to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %for.end
  %f34 = load i64, ptr %f, align 8, !dbg !20
  %xm.ptr35 = inttoptr i64 %f34 to ptr, !dbg !20
  %fget36 = call i64 @FnHirDecl.__field_get_body(ptr %xm.ptr35), !dbg !20
  %match.res = alloca i64, align 8, !dbg !20
  store i64 0, ptr %match.res, align 8, !dbg !20
  %tag = and i64 %fget36, 255, !dbg !20
  %tag.val = call i64 @Option.Some(), !dbg !20
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !20
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !20

else:                                             ; preds = %for.end
  br label %merge, !dbg !22

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !22
  ret void, !dbg !22

match.end:                                        ; preds = %match.arm57, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !22
  br label %merge, !dbg !22

match.arm:                                        ; preds = %then
  %payload = ashr i64 %fget36, 8, !dbg !20
  %self37 = load ptr, ptr %self, align 8, !dbg !23
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !23
  %call39 = call i64 @MirBuilder.build_expr(i64 %v.i6438, i64 %payload), !dbg !23
  %val = alloca i64, align 8, !dbg !23
  store i64 %call39, ptr %val, align 8, !dbg !23
    #dbg_declare(ptr %val, !15, !DIExpression(), !24)
  %call40 = call i64 @hir_expr_pos(i64 %payload), !dbg !22
  %pos = alloca i64, align 8, !dbg !22
  store i64 %call40, ptr %pos, align 8, !dbg !22
    #dbg_declare(ptr %pos, !16, !DIExpression(), !25)
  %self41 = load ptr, ptr %self, align 8, !dbg !22
  %v.i6442 = ptrtoint ptr %self41 to i64, !dbg !22
  %call43 = call i64 @local_place(i64 0), !dbg !22
  %call44 = call i64 @use_operand(i64 %call39), !dbg !22
  %a.ptr45 = inttoptr i64 %v.i6442 to ptr, !dbg !22
  %a.ptr46 = inttoptr i64 %call43 to ptr, !dbg !22
  %a.ptr47 = inttoptr i64 %call44 to ptr, !dbg !22
  %a.ptr48 = inttoptr i64 %call40 to ptr, !dbg !22
  call void @MirBuilder.emit_assign(ptr %a.ptr45, ptr %a.ptr46, ptr %a.ptr47, ptr %a.ptr48), !dbg !22
  %self49 = load ptr, ptr %self, align 8, !dbg !22
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field51 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 1, ptr %field51, align 8, !dbg !22
  %call52 = call i64 @local_place(i64 0), !dbg !22
  %call53 = call i64 @place_operand(i64 %call52), !dbg !22
  %field54 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 %call53, ptr %field54, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %enum.ptr = call ptr @MirTermKind.Return(i64 %struct.i64), !dbg !22
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !22
  %a.ptr55 = inttoptr i64 %v.i6450 to ptr, !dbg !22
  %a.ptr56 = inttoptr i64 %enum.i64 to ptr, !dbg !22
  call void @MirBuilder.terminate_block(ptr %a.ptr55, ptr %a.ptr56), !dbg !22
  store i64 0, ptr %match.res, align 8, !dbg !22
  br label %match.end, !dbg !22

match.next:                                       ; preds = %then
  %tag.val58 = call i64 @Option.None(), !dbg !22
  %match.cmp59 = icmp eq i64 %tag, %tag.val58, !dbg !22
  br i1 %match.cmp59, label %match.arm57, label %match.end, !dbg !22

match.arm57:                                      ; preds = %match.next
  %self60 = load ptr, ptr %self, align 8, !dbg !22
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !22
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !22
  call void @MirBuilder.terminate_void_return(ptr %a.ptr62), !dbg !22
  store i64 0, ptr %match.res, align 8, !dbg !22
  br label %match.end, !dbg !22
}

declare i64 @List.len(i64)

declare i64 @FnHirDecl.__field_get_params(i64)

declare i64 @List.__index(i64, i64)

define i64 @MirBuilder.new_named_local(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !26 {
entry:
  %self = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %self, align 8, !dbg !29
  %name = alloca ptr, align 8, !dbg !29
  store ptr %1, ptr %name, align 8, !dbg !29
  %typ = alloca ptr, align 8, !dbg !29
  store i64 %2, ptr %typ, align 8, !dbg !29
  %kind = alloca i64, align 8, !dbg !29
  store i64 %3, ptr %kind, align 8, !dbg !29
  %self1 = load ptr, ptr %self, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !34
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !34
  %next_local_id = load i64, ptr %field, align 8, !dbg !34
  %id = alloca i64, align 8, !dbg !34
  store i64 %next_local_id, ptr %id, align 8, !dbg !34
    #dbg_declare(ptr %id, !28, !DIExpression(), !35)
  %self2 = load ptr, ptr %self, align 8, !dbg !36
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !36
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !36
  %next_local_id6 = load i64, ptr %field5, align 8, !dbg !36
  %add = add i64 %next_local_id6, 1, !dbg !36
  %self7 = load ptr, ptr %self, align 8, !dbg !36
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !36
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !36
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !36
  store i64 %add, ptr %field10, align 8, !dbg !36
  %self11 = load ptr, ptr %self, align 8, !dbg !36
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !36
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !36
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !36
  %locals = load i64, ptr %field14, align 8, !dbg !36
  %name15 = load ptr, ptr %name, align 8, !dbg !36
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !36
  %typ17 = load ptr, ptr %typ, align 8, !dbg !36
  %v.i6418 = ptrtoint ptr %typ17 to i64, !dbg !36
  %kind19 = load i64, ptr %kind, align 8, !dbg !36
  %call = call i64 @new_local(i64 %next_local_id, i64 %v.i6416, i64 %v.i6418, i64 %kind19), !dbg !36
  %call20 = call i64 @List.push(i64 %locals, i64 %call), !dbg !36
  ret i64 %next_local_id, !dbg !37
}

declare i64 @MirLocalKind.Parameter()

declare i64 @List.push(i64, i64)

declare i64 @new_local(i64, i64, i64, i64)

define void @MirBuilder.bind(ptr %0, i64 %1, i64 %2) !dbg !38 {
entry:
  %self = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %self, align 8, !dbg !37
  %binding_id = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %binding_id, align 8, !dbg !37
  %local_id = alloca i64, align 8, !dbg !37
  store i64 %2, ptr %local_id, align 8, !dbg !37
  %self1 = load ptr, ptr %self, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !37
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !37
  %binding_ids = load i64, ptr %field, align 8, !dbg !37
  %binding_id2 = load i64, ptr %binding_id, align 8, !dbg !37
  %call = call i64 @List.push(i64 %binding_ids, i64 %binding_id2), !dbg !37
  %self3 = load ptr, ptr %self, align 8, !dbg !37
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !37
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !37
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 15, !dbg !37
  %local_ids = load i64, ptr %field6, align 8, !dbg !37
  %local_id7 = load i64, ptr %local_id, align 8, !dbg !37
  %call8 = call i64 @List.push(i64 %local_ids, i64 %local_id7), !dbg !37
  ret void, !dbg !37
}

define void @MirBuilder.build_block_stmts(ptr %0, ptr %1) !dbg !39 {
entry:
  %self = alloca ptr, align 8, !dbg !42
  store ptr %0, ptr %self, align 8, !dbg !42
  %b = alloca ptr, align 8, !dbg !42
  store ptr %1, ptr %b, align 8, !dbg !42
  %b1 = load i64, ptr %b, align 8, !dbg !46
  %xm.ptr = inttoptr i64 %b1 to ptr, !dbg !46
  %fget = call i64 @BlockHirExpr.__field_get_stmts(ptr %xm.ptr), !dbg !46
  %call = call i64 @List.len(i64 %fget), !dbg !46
  %i = alloca i64, align 8, !dbg !46
  store i64 0, ptr %i, align 8, !dbg !46
  br label %for.cond, !dbg !46

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !46
  %cmp = icmp slt i64 %i2, %call, !dbg !46
  br i1 %cmp, label %for.body, label %for.end, !dbg !46

for.body:                                         ; preds = %for.cond
  %self3 = load ptr, ptr %self, align 8, !dbg !46
  %v.i64 = ptrtoint ptr %self3 to i64, !dbg !46
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !46
  %call4 = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !46
  %p.nat = zext i1 %call4 to i64, !dbg !46
  %cond = trunc i64 %p.nat to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !47
  %i.next = add i64 %i.cur, 1, !dbg !47
  store i64 %i.next, ptr %i, align 8, !dbg !47
  br label %for.cond, !dbg !47

for.end:                                          ; preds = %for.cond
  ret void, !dbg !47

then:                                             ; preds = %for.body
  ret void, !dbg !48

else:                                             ; preds = %for.body
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %b5 = load i64, ptr %b, align 8, !dbg !47
  %xm.ptr6 = inttoptr i64 %b5 to ptr, !dbg !47
  %fget7 = call i64 @BlockHirExpr.__field_get_stmts(ptr %xm.ptr6), !dbg !47
  %i8 = load i64, ptr %i, align 8, !dbg !47
  %idx = call i64 @List.__index(i64 %fget7, i64 %i8), !dbg !47
  %s = alloca i64, align 8, !dbg !47
  store i64 %idx, ptr %s, align 8, !dbg !47
    #dbg_declare(ptr %s, !41, !DIExpression(), !49)
  %self9 = load ptr, ptr %self, align 8, !dbg !47
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !47
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !47
  %a.ptr12 = inttoptr i64 %idx to ptr, !dbg !47
  call void @MirBuilder.build_stmt(ptr %a.ptr11, ptr %a.ptr12), !dbg !47
  br label %for.inc, !dbg !47
}

declare i64 @FnHirDecl.__field_get_body(i64)

define i1 @MirBuilder.current_block_terminated(ptr %0) !dbg !50 {
entry:
  %self = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %self, align 8, !dbg !51
  %self1 = load ptr, ptr %self, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !51
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !51
  %current_block = load i64, ptr %field, align 8, !dbg !51
  %self2 = load ptr, ptr %self, align 8, !dbg !51
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !51
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !51
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !51
  %next_block_id = load i64, ptr %field5, align 8, !dbg !51
  %ge = icmp sge i64 %current_block, %next_block_id, !dbg !51
  %ge.i64 = zext i1 %ge to i64, !dbg !51
  %cond = trunc i64 %ge.i64 to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i1 false, !dbg !57

else:                                             ; preds = %entry
  br label %merge, !dbg !57

merge:                                            ; preds = %else
  %self6 = load ptr, ptr %self, align 8, !dbg !58
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !58
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !58
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 7, !dbg !58
  %block_terminated = load i64, ptr %field9, align 8, !dbg !58
  %self10 = load ptr, ptr %self, align 8, !dbg !58
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !58
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !58
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !58
  %current_block14 = load i64, ptr %field13, align 8, !dbg !58
  %idx = call i64 @List.__index(i64 %block_terminated, i64 %current_block14), !dbg !58
  %r.i1 = trunc i64 %idx to i1, !dbg !58
  ret i1 %r.i1, !dbg !58
}

declare i64 @Option.Some()

declare i64 @MirBuilder.build_expr(i64, i64)

declare i64 @hir_expr_pos(i64)

define void @MirBuilder.emit_assign(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !59 {
entry:
  %self = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %self, align 8, !dbg !62
  %dest = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %dest, align 8, !dbg !62
  %rval = alloca ptr, align 8, !dbg !62
  store i64 %2, ptr %rval, align 8, !dbg !62
  %pos = alloca i64, align 8, !dbg !62
  store i64 %3, ptr %pos, align 8, !dbg !62
  %self1 = load ptr, ptr %self, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !62
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !62
  %p.nat = zext i1 %call to i64, !dbg !62
  %cond = trunc i64 %p.nat to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret void, !dbg !66

else:                                             ; preds = %entry
  br label %merge, !dbg !66

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !67
  %dest3 = load i64, ptr %dest, align 8, !dbg !67
  %rval4 = load ptr, ptr %rval, align 8, !dbg !67
  %v.i645 = ptrtoint ptr %rval4 to i64, !dbg !67
  %call6 = call i64 @mk_assign(i64 %pos2, i64 %dest3, i64 %v.i645), !dbg !67
  %stmt = alloca i64, align 8, !dbg !67
  store i64 %call6, ptr %stmt, align 8, !dbg !67
    #dbg_declare(ptr %stmt, !61, !DIExpression(), !68)
  %self7 = load ptr, ptr %self, align 8, !dbg !67
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !67
  %all_stmts = load i64, ptr %field, align 8, !dbg !67
  %call9 = call i64 @List.push(i64 %all_stmts, i64 %call6), !dbg !67
  %self10 = load ptr, ptr %self, align 8, !dbg !67
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !67
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !67
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 11, !dbg !67
  %stmt_block_ids = load i64, ptr %field13, align 8, !dbg !67
  %self14 = load ptr, ptr %self, align 8, !dbg !67
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !67
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !67
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 9, !dbg !67
  %current_block = load i64, ptr %field17, align 8, !dbg !67
  %call18 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !67
  ret void, !dbg !67
}

declare i64 @local_place(i64)

declare i64 @use_operand(i64)

define void @MirBuilder.terminate_block(ptr %0, i64 %1) !dbg !52 {
entry:
  %self = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %self, align 8, !dbg !69
  %kind = alloca ptr, align 8, !dbg !69
  store i64 %1, ptr %kind, align 8, !dbg !69
  %self1 = load ptr, ptr %self, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !69
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !69
  %p.nat = zext i1 %call to i64, !dbg !69
  %cond = trunc i64 %p.nat to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret void, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !72
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !72
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !72
  %current_block = load i64, ptr %field, align 8, !dbg !72
  %target = alloca i64, align 8, !dbg !72
  store i64 %current_block, ptr %target, align 8, !dbg !72
    #dbg_declare(ptr %target, !54, !DIExpression(), !73)
  %new_terms = alloca i64, align 8, !dbg !74
  %call4 = call i64 @List.new(), !dbg !74
  store i64 %call4, ptr %new_terms, align 8, !dbg !74
    #dbg_declare(ptr %new_terms, !55, !DIExpression(), !75)
  %new_flags = alloca i64, align 8, !dbg !76
  %call5 = call i64 @List.new(), !dbg !76
  store i64 %call5, ptr %new_flags, align 8, !dbg !76
    #dbg_declare(ptr %new_flags, !56, !DIExpression(), !77)
  %self6 = load ptr, ptr %self, align 8, !dbg !78
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !78
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !78
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 8, !dbg !78
  %next_block_id = load i64, ptr %field9, align 8, !dbg !78
  %i = alloca i64, align 8, !dbg !78
  store i64 0, ptr %i, align 8, !dbg !78
  br label %for.cond, !dbg !78

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !78
  %cmp = icmp slt i64 %i10, %next_block_id, !dbg !78
  br i1 %cmp, label %for.body, label %for.end, !dbg !78

for.body:                                         ; preds = %for.cond
  %i11 = load i64, ptr %i, align 8, !dbg !78
  %eq = icmp eq i64 %i11, %current_block, !dbg !78
  %eq.i64 = zext i1 %eq to i64, !dbg !78
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !78
  br i1 %cond12, label %then13, label %else14, !dbg !78

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %i, align 8, !dbg !78
  %i.next = add i64 %i.cur, 1, !dbg !78
  store i64 %i.next, ptr %i, align 8, !dbg !78
  br label %for.cond, !dbg !78

for.end:                                          ; preds = %for.cond
  %new_terms38 = load i64, ptr %new_terms, align 8, !dbg !79
  %self39 = load ptr, ptr %self, align 8, !dbg !79
  %v.i6440 = ptrtoint ptr %self39 to i64, !dbg !79
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !79
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 6, !dbg !79
  store i64 %new_terms38, ptr %field42, align 8, !dbg !79
  %new_flags43 = load i64, ptr %new_flags, align 8, !dbg !51
  %self44 = load ptr, ptr %self, align 8, !dbg !51
  %v.i6445 = ptrtoint ptr %self44 to i64, !dbg !51
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !51
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 7, !dbg !51
  store i64 %new_flags43, ptr %field47, align 8, !dbg !51
  ret void, !dbg !51

then13:                                           ; preds = %for.body
  %new_terms16 = load i64, ptr %new_terms, align 8, !dbg !78
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !78
  %kind17 = load ptr, ptr %kind, align 8, !dbg !78
  %v.i6418 = ptrtoint ptr %kind17 to i64, !dbg !78
  %field19 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !78
  store i64 %v.i6418, ptr %field19, align 8, !dbg !78
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !78
  %call20 = call i64 @List.push(i64 %new_terms16, i64 %struct.i64), !dbg !78
  %new_flags21 = load i64, ptr %new_flags, align 8, !dbg !78
  %call22 = call i64 @List.push(i64 %new_flags21, i64 1), !dbg !78
  br label %merge15, !dbg !78

else14:                                           ; preds = %for.body
  %new_terms23 = load i64, ptr %new_terms, align 8, !dbg !78
  %self24 = load ptr, ptr %self, align 8, !dbg !78
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !78
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !78
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 6, !dbg !78
  %block_terminators = load i64, ptr %field27, align 8, !dbg !78
  %i28 = load i64, ptr %i, align 8, !dbg !78
  %idx = call i64 @List.__index(i64 %block_terminators, i64 %i28), !dbg !78
  %call29 = call i64 @List.push(i64 %new_terms23, i64 %idx), !dbg !78
  %new_flags30 = load i64, ptr %new_flags, align 8, !dbg !78
  %self31 = load ptr, ptr %self, align 8, !dbg !78
  %v.i6432 = ptrtoint ptr %self31 to i64, !dbg !78
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !78
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 7, !dbg !78
  %block_terminated = load i64, ptr %field34, align 8, !dbg !78
  %i35 = load i64, ptr %i, align 8, !dbg !78
  %idx36 = call i64 @List.__index(i64 %block_terminated, i64 %i35), !dbg !78
  %call37 = call i64 @List.push(i64 %new_flags30, i64 %idx36), !dbg !78
  br label %merge15, !dbg !78

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %call22, %then13 ], [ %call37, %else14 ], !dbg !78
  br label %for.inc, !dbg !78
}

declare i64 @MirTermKind.Return(i64)

declare i64 @place_operand(i64)

declare i64 @Option.None()

define void @MirBuilder.terminate_void_return(ptr %0) !dbg !80 {
entry:
  %self = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %self, align 8, !dbg !81
  %self1 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !81
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 0, ptr %field, align 8, !dbg !81
  %call = call ptr @safe_const_unit(), !dbg !81
  %r.nat = ptrtoint ptr %call to i64, !dbg !81
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 %r.nat, ptr %field2, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  %enum.ptr = call ptr @MirTermKind.Return(i64 %struct.i64), !dbg !81
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %a.ptr3 = inttoptr i64 %enum.i64 to ptr, !dbg !81
  call void @MirBuilder.terminate_block(ptr %a.ptr, ptr %a.ptr3), !dbg !81
  ret void, !dbg !81
}

define i64 @MirBuilder.finish(ptr %0) !dbg !85 {
entry:
  %self = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %self, align 8, !dbg !22
  %body = alloca i64, align 8, !dbg !93
  %self1 = load ptr, ptr %self, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !93
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !93
  %name = load i64, ptr %field, align 8, !dbg !93
  %self2 = load ptr, ptr %self, align 8, !dbg !93
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !93
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !93
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !93
  %ret_type = load i64, ptr %field5, align 8, !dbg !93
  %call = call i64 @new_body(i64 %name, i64 %ret_type), !dbg !93
  store i64 %call, ptr %body, align 8, !dbg !93
    #dbg_declare(ptr %body, !87, !DIExpression(), !94)
  %body6 = load i64, ptr %body, align 8, !dbg !95
  %call7 = call i64 @MirBody.__field_get_params(i64 %body6), !dbg !95
  %body_params = alloca i64, align 8, !dbg !95
  store i64 %call7, ptr %body_params, align 8, !dbg !95
    #dbg_declare(ptr %body_params, !88, !DIExpression(), !96)
  %body8 = load i64, ptr %body, align 8, !dbg !97
  %call9 = call i64 @MirBody.__field_get_locals(i64 %body8), !dbg !97
  %body_locals = alloca i64, align 8, !dbg !97
  store i64 %call9, ptr %body_locals, align 8, !dbg !97
    #dbg_declare(ptr %body_locals, !89, !DIExpression(), !98)
  %body10 = load i64, ptr %body, align 8, !dbg !99
  %call11 = call i64 @MirBody.__field_get_blocks(i64 %body10), !dbg !99
  %body_blocks = alloca i64, align 8, !dbg !99
  store i64 %call11, ptr %body_blocks, align 8, !dbg !99
    #dbg_declare(ptr %body_blocks, !90, !DIExpression(), !100)
  %self12 = load ptr, ptr %self, align 8, !dbg !101
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !101
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !101
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !101
  %params = load i64, ptr %field15, align 8, !dbg !101
  %call16 = call i64 @List.len(i64 %params), !dbg !101
  %i = alloca i64, align 8, !dbg !101
  store i64 0, ptr %i, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.cond:                                         ; preds = %for.inc, %entry
  %i17 = load i64, ptr %i, align 8, !dbg !101
  %cmp = icmp slt i64 %i17, %call16, !dbg !101
  br i1 %cmp, label %for.body, label %for.end, !dbg !101

for.body:                                         ; preds = %for.cond
  %self18 = load ptr, ptr %self, align 8, !dbg !101
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !101
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !101
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !101
  %params22 = load i64, ptr %field21, align 8, !dbg !101
  %i23 = load i64, ptr %i, align 8, !dbg !101
  %idx = call i64 @List.__index(i64 %params22, i64 %i23), !dbg !101
  %call24 = call i64 @List.push(i64 %call7, i64 %idx), !dbg !101
  br label %for.inc, !dbg !101

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !101
  %i.next = add i64 %i.cur, 1, !dbg !101
  store i64 %i.next, ptr %i, align 8, !dbg !101
  br label %for.cond, !dbg !101

for.end:                                          ; preds = %for.cond
  %self25 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !102
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !102
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !102
  %locals = load i64, ptr %field28, align 8, !dbg !102
  %call29 = call i64 @List.len(i64 %locals), !dbg !102
  %i30 = alloca i64, align 8, !dbg !102
  store i64 0, ptr %i30, align 8, !dbg !102
  br label %for.cond31, !dbg !102

for.cond31:                                       ; preds = %for.inc33, %for.end
  %i35 = load i64, ptr %i30, align 8, !dbg !102
  %cmp36 = icmp slt i64 %i35, %call29, !dbg !102
  br i1 %cmp36, label %for.body32, label %for.end34, !dbg !102

for.body32:                                       ; preds = %for.cond31
  %self37 = load ptr, ptr %self, align 8, !dbg !102
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !102
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !102
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !102
  %locals41 = load i64, ptr %field40, align 8, !dbg !102
  %i42 = load i64, ptr %i30, align 8, !dbg !102
  %idx43 = call i64 @List.__index(i64 %locals41, i64 %i42), !dbg !102
  %call44 = call i64 @List.push(i64 %call9, i64 %idx43), !dbg !102
  br label %for.inc33, !dbg !102

for.inc33:                                        ; preds = %for.body32
  %i.cur45 = load i64, ptr %i30, align 8, !dbg !102
  %i.next46 = add i64 %i.cur45, 1, !dbg !102
  store i64 %i.next46, ptr %i30, align 8, !dbg !102
  br label %for.cond31, !dbg !102

for.end34:                                        ; preds = %for.cond31
  %self47 = load ptr, ptr %self, align 8, !dbg !103
  %v.i6448 = ptrtoint ptr %self47 to i64, !dbg !103
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !103
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 8, !dbg !103
  %next_block_id = load i64, ptr %field50, align 8, !dbg !103
  %bid = alloca i64, align 8, !dbg !103
  store i64 0, ptr %bid, align 8, !dbg !103
  br label %for.cond51, !dbg !103

for.cond51:                                       ; preds = %for.inc53, %for.end34
  %i55 = load i64, ptr %bid, align 8, !dbg !103
  %cmp56 = icmp slt i64 %i55, %next_block_id, !dbg !103
  br i1 %cmp56, label %for.body52, label %for.end54, !dbg !103

for.body52:                                       ; preds = %for.cond51
  %blk = alloca i64, align 8, !dbg !104
  %bid57 = load i64, ptr %bid, align 8, !dbg !104
  %self58 = load ptr, ptr %self, align 8, !dbg !104
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !104
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !104
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 5, !dbg !104
  %block_labels = load i64, ptr %field61, align 8, !dbg !104
  %bid62 = load i64, ptr %bid, align 8, !dbg !104
  %idx63 = call i64 @List.__index(i64 %block_labels, i64 %bid62), !dbg !104
  %call64 = call i64 @new_block(i64 %bid57, i64 %idx63), !dbg !104
  store i64 %call64, ptr %blk, align 8, !dbg !104
    #dbg_declare(ptr %blk, !91, !DIExpression(), !105)
  %blk65 = load i64, ptr %blk, align 8, !dbg !106
  %call66 = call i64 @MirBlock.__field_get_stmts(i64 %blk65), !dbg !106
  %blk_stmts = alloca i64, align 8, !dbg !106
  store i64 %call66, ptr %blk_stmts, align 8, !dbg !106
    #dbg_declare(ptr %blk_stmts, !92, !DIExpression(), !107)
  %self67 = load ptr, ptr %self, align 8, !dbg !108
  %v.i6468 = ptrtoint ptr %self67 to i64, !dbg !108
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !108
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 10, !dbg !108
  %all_stmts = load i64, ptr %field70, align 8, !dbg !108
  %call71 = call i64 @List.len(i64 %all_stmts), !dbg !108
  %si = alloca i64, align 8, !dbg !108
  store i64 0, ptr %si, align 8, !dbg !108
  br label %for.cond72, !dbg !108

for.inc53:                                        ; preds = %for.end75
  %i.cur105 = load i64, ptr %bid, align 8, !dbg !108
  %i.next106 = add i64 %i.cur105, 1, !dbg !108
  store i64 %i.next106, ptr %bid, align 8, !dbg !108
  br label %for.cond51, !dbg !108

for.end54:                                        ; preds = %for.cond51
  %body107 = load i64, ptr %body, align 8, !dbg !109
  ret i64 %body107, !dbg !109

for.cond72:                                       ; preds = %for.inc74, %for.body52
  %i76 = load i64, ptr %si, align 8, !dbg !108
  %cmp77 = icmp slt i64 %i76, %call71, !dbg !108
  br i1 %cmp77, label %for.body73, label %for.end75, !dbg !108

for.body73:                                       ; preds = %for.cond72
  %self78 = load ptr, ptr %self, align 8, !dbg !108
  %v.i6479 = ptrtoint ptr %self78 to i64, !dbg !108
  %s.ptr80 = inttoptr i64 %v.i6479 to ptr, !dbg !108
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 11, !dbg !108
  %stmt_block_ids = load i64, ptr %field81, align 8, !dbg !108
  %si82 = load i64, ptr %si, align 8, !dbg !108
  %idx83 = call i64 @List.__index(i64 %stmt_block_ids, i64 %si82), !dbg !108
  %bid84 = load i64, ptr %bid, align 8, !dbg !108
  %eq = icmp eq i64 %idx83, %bid84, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

for.inc74:                                        ; preds = %merge
  %i.cur93 = load i64, ptr %si, align 8, !dbg !108
  %i.next94 = add i64 %i.cur93, 1, !dbg !108
  store i64 %i.next94, ptr %si, align 8, !dbg !108
  br label %for.cond72, !dbg !108

for.end75:                                        ; preds = %for.cond72
  %blk95 = load i64, ptr %blk, align 8, !dbg !108
  %self96 = load ptr, ptr %self, align 8, !dbg !108
  %v.i6497 = ptrtoint ptr %self96 to i64, !dbg !108
  %s.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !108
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 6, !dbg !108
  %block_terminators = load i64, ptr %field99, align 8, !dbg !108
  %bid100 = load i64, ptr %bid, align 8, !dbg !108
  %idx101 = call i64 @List.__index(i64 %block_terminators, i64 %bid100), !dbg !108
  %call102 = call i64 @MirBlock.__field_set_terminator(i64 %blk95, i64 %idx101), !dbg !108
  %blk103 = load i64, ptr %blk, align 8, !dbg !108
  %call104 = call i64 @List.push(i64 %call11, i64 %blk103), !dbg !108
  br label %for.inc53, !dbg !108

then:                                             ; preds = %for.body73
  %self85 = load ptr, ptr %self, align 8, !dbg !108
  %v.i6486 = ptrtoint ptr %self85 to i64, !dbg !108
  %s.ptr87 = inttoptr i64 %v.i6486 to ptr, !dbg !108
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 10, !dbg !108
  %all_stmts89 = load i64, ptr %field88, align 8, !dbg !108
  %si90 = load i64, ptr %si, align 8, !dbg !108
  %idx91 = call i64 @List.__index(i64 %all_stmts89, i64 %si90), !dbg !108
  %call92 = call i64 @List.push(i64 %call66, i64 %idx91), !dbg !108
  br label %merge, !dbg !108

else:                                             ; preds = %for.body73
  br label %merge, !dbg !108

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call92, %then ], [ 0, %else ], !dbg !108
  br label %for.inc74, !dbg !108
}

declare i64 @new_body(i64, i64)

declare i64 @MirBody.__field_get_params(i64)

declare i64 @MirBody.__field_get_locals(i64)

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @new_block(i64, i64)

declare i64 @MirBlock.__field_get_stmts(i64)

declare i64 @MirBlock.__field_set_terminator(i64, i64)

define ptr @MirBuilder.get_fn_name(ptr %0) !dbg !110 {
entry:
  %self = alloca ptr, align 8, !dbg !109
  store ptr %0, ptr %self, align 8, !dbg !109
  %self1 = load ptr, ptr %self, align 8, !dbg !111
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !111
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !111
  %name = load i64, ptr %field, align 8, !dbg !111
  %ret.ptr = inttoptr i64 %name to ptr, !dbg !111
  ret ptr %ret.ptr, !dbg !111
}

define i64 @MirBuilder.get_block_count(ptr %0) !dbg !112 {
entry:
  %self = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %self, align 8, !dbg !111
  %self1 = load ptr, ptr %self, align 8, !dbg !113
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !113
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !113
  %next_block_id = load i64, ptr %field, align 8, !dbg !113
  ret i64 %next_block_id, !dbg !113
}

define i64 @MirBuilder.get_local_count(ptr %0) !dbg !114 {
entry:
  %self = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %self, align 8, !dbg !113
  %self1 = load ptr, ptr %self, align 8, !dbg !115
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !115
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !115
  %locals = load i64, ptr %field, align 8, !dbg !115
  %call = call i64 @List.len(i64 %locals), !dbg !115
  ret i64 %call, !dbg !115
}

define i64 @MirBuilder.get_param_count(ptr %0) !dbg !116 {
entry:
  %self = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %self, align 8, !dbg !115
  %self1 = load ptr, ptr %self, align 8, !dbg !117
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !117
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !117
  %params = load i64, ptr %field, align 8, !dbg !117
  %call = call i64 @List.len(i64 %params), !dbg !117
  ret i64 %call, !dbg !117
}

define i64 @MirBuilder.get_stmt_count(ptr %0) !dbg !118 {
entry:
  %self = alloca ptr, align 8, !dbg !117
  store ptr %0, ptr %self, align 8, !dbg !117
  %self1 = load ptr, ptr %self, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !119
  %all_stmts = load i64, ptr %field, align 8, !dbg !119
  %call = call i64 @List.len(i64 %all_stmts), !dbg !119
  ret i64 %call, !dbg !119
}

define i64 @MirBuilder.create_block(ptr %0, ptr %1) !dbg !120 {
entry:
  %self = alloca ptr, align 8, !dbg !119
  store ptr %0, ptr %self, align 8, !dbg !119
  %label = alloca ptr, align 8, !dbg !119
  store ptr %1, ptr %label, align 8, !dbg !119
  %self1 = load ptr, ptr %self, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !123
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !123
  %next_block_id = load i64, ptr %field, align 8, !dbg !123
  %id = alloca i64, align 8, !dbg !123
  store i64 %next_block_id, ptr %id, align 8, !dbg !123
    #dbg_declare(ptr %id, !122, !DIExpression(), !124)
  %self2 = load ptr, ptr %self, align 8, !dbg !125
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !125
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !125
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !125
  %next_block_id6 = load i64, ptr %field5, align 8, !dbg !125
  %add = add i64 %next_block_id6, 1, !dbg !125
  %self7 = load ptr, ptr %self, align 8, !dbg !125
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !125
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !125
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 8, !dbg !125
  store i64 %add, ptr %field10, align 8, !dbg !125
  %self11 = load ptr, ptr %self, align 8, !dbg !125
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !125
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !125
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !125
  %block_labels = load i64, ptr %field14, align 8, !dbg !125
  %label15 = load ptr, ptr %label, align 8, !dbg !125
  %v.i6416 = ptrtoint ptr %label15 to i64, !dbg !125
  %call = call i64 @List.push(i64 %block_labels, i64 %v.i6416), !dbg !125
  %self17 = load ptr, ptr %self, align 8, !dbg !125
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !125
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !125
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 6, !dbg !125
  %block_terminators = load i64, ptr %field20, align 8, !dbg !125
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !125
  %etag = call ptr @MirTermKind.Unreachable(), !dbg !125
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !125
  %field21 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 %enum.i64, ptr %field21, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  %call22 = call i64 @List.push(i64 %block_terminators, i64 %struct.i64), !dbg !125
  %self23 = load ptr, ptr %self, align 8, !dbg !125
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !125
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !125
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 7, !dbg !125
  %block_terminated = load i64, ptr %field26, align 8, !dbg !125
  %call27 = call i64 @List.push(i64 %block_terminated, i64 0), !dbg !125
  ret i64 %next_block_id, !dbg !126
}

declare ptr @MirTermKind.Unreachable()

define void @MirBuilder.switch_to_block(ptr %0, i64 %1) !dbg !70 {
entry:
  %self = alloca ptr, align 8, !dbg !126
  store ptr %0, ptr %self, align 8, !dbg !126
  %block_id = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %block_id, align 8, !dbg !126
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !69
  %self2 = load ptr, ptr %self, align 8, !dbg !69
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !69
  store i64 %block_id1, ptr %field, align 8, !dbg !69
  ret void, !dbg !69
}

declare i64 @List.new()

define i64 @MirBuilder.new_temp(ptr %0, ptr %1) !dbg !30 {
entry:
  %self = alloca ptr, align 8, !dbg !58
  store ptr %0, ptr %self, align 8, !dbg !58
  %typ = alloca ptr, align 8, !dbg !58
  store ptr %1, ptr %typ, align 8, !dbg !58
  %self1 = load ptr, ptr %self, align 8, !dbg !127
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !127
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !127
  %next_local_id = load i64, ptr %field, align 8, !dbg !127
  %id = alloca i64, align 8, !dbg !127
  store i64 %next_local_id, ptr %id, align 8, !dbg !127
    #dbg_declare(ptr %id, !32, !DIExpression(), !128)
  %self2 = load ptr, ptr %self, align 8, !dbg !129
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !129
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !129
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !129
  %next_local_id6 = load i64, ptr %field5, align 8, !dbg !129
  %add = add i64 %next_local_id6, 1, !dbg !129
  %self7 = load ptr, ptr %self, align 8, !dbg !129
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !129
  %s.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !129
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 4, !dbg !129
  store i64 %add, ptr %field10, align 8, !dbg !129
  %istr = call ptr @__vela_i64_to_string(i64 %next_local_id), !dbg !130
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !130
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !130
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !130
  %name = alloca i64, align 8, !dbg !130
  store i64 %concat.i64, ptr %name, align 8, !dbg !130
    #dbg_declare(ptr %name, !33, !DIExpression(), !131)
  %self11 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !130
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !130
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !130
  %locals = load i64, ptr %field14, align 8, !dbg !130
  %typ15 = load ptr, ptr %typ, align 8, !dbg !130
  %v.i6416 = ptrtoint ptr %typ15 to i64, !dbg !130
  %etag = call i64 @MirLocalKind.Temporary(), !dbg !130
  %call = call i64 @new_local(i64 %next_local_id, i64 %concat.i64, i64 %v.i6416, i64 %etag), !dbg !130
  %call17 = call i64 @List.push(i64 %locals, i64 %call), !dbg !130
  ret i64 %next_local_id, !dbg !29
}

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @MirLocalKind.Temporary()

define i64 @MirBuilder.resolve_binding(ptr %0, i64 %1) !dbg !63 {
entry:
  %self = alloca ptr, align 8, !dbg !37
  store ptr %0, ptr %self, align 8, !dbg !37
  %binding_id = alloca i64, align 8, !dbg !37
  store i64 %1, ptr %binding_id, align 8, !dbg !37
  %i = alloca i64, align 8, !dbg !132
  %self1 = load ptr, ptr %self, align 8, !dbg !132
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !132
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !132
  %binding_ids = load i64, ptr %field, align 8, !dbg !132
  %call = call i64 @List.len(i64 %binding_ids), !dbg !132
  store i64 %call, ptr %i, align 8, !dbg !132
    #dbg_declare(ptr %i, !65, !DIExpression(), !133)
  %self2 = load ptr, ptr %self, align 8, !dbg !134
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !134
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !134
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 14, !dbg !134
  %binding_ids6 = load i64, ptr %field5, align 8, !dbg !134
  %call7 = call i64 @List.len(i64 %binding_ids6), !dbg !134
  %_ = alloca i64, align 8, !dbg !134
  store i64 0, ptr %_, align 8, !dbg !134
  br label %for.cond, !dbg !134

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %_, align 8, !dbg !134
  %cmp = icmp slt i64 %i8, %call7, !dbg !134
  br i1 %cmp, label %for.body, label %for.end, !dbg !134

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !135
  %sub = sub i64 %i9, 1, !dbg !135
  store i64 %sub, ptr %i, align 8, !dbg !135
  %self10 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !135
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !135
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 14, !dbg !135
  %binding_ids14 = load i64, ptr %field13, align 8, !dbg !135
  %i15 = load i64, ptr %i, align 8, !dbg !135
  %idx = call i64 @List.__index(i64 %binding_ids14, i64 %i15), !dbg !135
  %binding_id16 = load i64, ptr %binding_id, align 8, !dbg !135
  %eq = icmp eq i64 %idx, %binding_id16, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %cond = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %cond, label %then, label %else, !dbg !135

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %_, align 8, !dbg !136
  %i.next = add i64 %i.cur, 1, !dbg !136
  store i64 %i.next, ptr %_, align 8, !dbg !136
  br label %for.cond, !dbg !136

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !62

then:                                             ; preds = %for.body
  %self17 = load ptr, ptr %self, align 8, !dbg !136
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !136
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !136
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 15, !dbg !136
  %local_ids = load i64, ptr %field20, align 8, !dbg !136
  %i21 = load i64, ptr %i, align 8, !dbg !136
  %idx22 = call i64 @List.__index(i64 %local_ids, i64 %i21), !dbg !136
  ret i64 %idx22, !dbg !136

else:                                             ; preds = %for.body
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  br label %for.inc, !dbg !136
}

declare i64 @mk_assign(i64, i64, i64)

define void @MirBuilder.emit_call(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4, i64 %5) !dbg !137 {
entry:
  %self = alloca ptr, align 8, !dbg !67
  store ptr %0, ptr %self, align 8, !dbg !67
  %dest = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %dest, align 8, !dbg !67
  %func_name = alloca ptr, align 8, !dbg !67
  store ptr %2, ptr %func_name, align 8, !dbg !67
  %args = alloca i64, align 8, !dbg !67
  store ptr %3, ptr %args, align 8, !dbg !67
  %ret_type = alloca ptr, align 8, !dbg !67
  store ptr %4, ptr %ret_type, align 8, !dbg !67
  %pos = alloca i64, align 8, !dbg !67
  store i64 %5, ptr %pos, align 8, !dbg !67
  %self1 = load ptr, ptr %self, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !67
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !67
  %p.nat = zext i1 %call to i64, !dbg !67
  %cond = trunc i64 %p.nat to i1, !dbg !67
  br i1 %cond, label %then, label %else, !dbg !67

then:                                             ; preds = %entry
  ret void, !dbg !140

else:                                             ; preds = %entry
  br label %merge, !dbg !140

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !141
  %dest3 = load i64, ptr %dest, align 8, !dbg !141
  %func_name4 = load ptr, ptr %func_name, align 8, !dbg !141
  %v.i645 = ptrtoint ptr %func_name4 to i64, !dbg !141
  %args6 = load i64, ptr %args, align 8, !dbg !141
  %ret_type7 = load ptr, ptr %ret_type, align 8, !dbg !141
  %v.i648 = ptrtoint ptr %ret_type7 to i64, !dbg !141
  %call9 = call i64 @call_with_dest(i64 %pos2, i64 %dest3, i64 %v.i645, i64 %args6, i64 %v.i648), !dbg !141
  %stmt = alloca i64, align 8, !dbg !141
  store i64 %call9, ptr %stmt, align 8, !dbg !141
    #dbg_declare(ptr %stmt, !139, !DIExpression(), !142)
  %self10 = load ptr, ptr %self, align 8, !dbg !141
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i6411 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !141
  %all_stmts = load i64, ptr %field, align 8, !dbg !141
  %call12 = call i64 @List.push(i64 %all_stmts, i64 %call9), !dbg !141
  %self13 = load ptr, ptr %self, align 8, !dbg !141
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !141
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !141
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 11, !dbg !141
  %stmt_block_ids = load i64, ptr %field16, align 8, !dbg !141
  %self17 = load ptr, ptr %self, align 8, !dbg !141
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !141
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !141
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 9, !dbg !141
  %current_block = load i64, ptr %field20, align 8, !dbg !141
  %call21 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !141
  ret void, !dbg !141
}

declare i64 @call_with_dest(i64, i64, i64, i64, i64)

define void @MirBuilder.emit_void_call(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !82 {
entry:
  %self = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %self, align 8, !dbg !141
  %func_name = alloca ptr, align 8, !dbg !141
  store ptr %1, ptr %func_name, align 8, !dbg !141
  %args = alloca i64, align 8, !dbg !141
  store ptr %2, ptr %args, align 8, !dbg !141
  %pos = alloca i64, align 8, !dbg !141
  store i64 %3, ptr %pos, align 8, !dbg !141
  %self1 = load ptr, ptr %self, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !141
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !141
  %p.nat = zext i1 %call to i64, !dbg !141
  %cond = trunc i64 %p.nat to i1, !dbg !141
  br i1 %cond, label %then, label %else, !dbg !141

then:                                             ; preds = %entry
  ret void, !dbg !143

else:                                             ; preds = %entry
  br label %merge, !dbg !143

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !81
  %func_name3 = load ptr, ptr %func_name, align 8, !dbg !81
  %v.i644 = ptrtoint ptr %func_name3 to i64, !dbg !81
  %args5 = load i64, ptr %args, align 8, !dbg !81
  %call6 = call i64 @void_call(i64 %pos2, i64 %v.i644, i64 %args5), !dbg !81
  %stmt = alloca i64, align 8, !dbg !81
  store i64 %call6, ptr %stmt, align 8, !dbg !81
    #dbg_declare(ptr %stmt, !84, !DIExpression(), !144)
  %self7 = load ptr, ptr %self, align 8, !dbg !81
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i648 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !81
  %all_stmts = load i64, ptr %field, align 8, !dbg !81
  %call9 = call i64 @List.push(i64 %all_stmts, i64 %call6), !dbg !81
  %self10 = load ptr, ptr %self, align 8, !dbg !81
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !81
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !81
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 11, !dbg !81
  %stmt_block_ids = load i64, ptr %field13, align 8, !dbg !81
  %self14 = load ptr, ptr %self, align 8, !dbg !81
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !81
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !81
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 9, !dbg !81
  %current_block = load i64, ptr %field17, align 8, !dbg !81
  %call18 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !81
  ret void, !dbg !81
}

declare i64 @void_call(i64, i64, i64)

define void @MirBuilder.emit_goto(ptr %0, i64 %1) !dbg !145 {
entry:
  %self = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %self, align 8, !dbg !81
  %target = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %target, align 8, !dbg !81
  %self1 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !81
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !81
  %target2 = load i64, ptr %target, align 8, !dbg !81
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 %target2, ptr %field, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  %enum.ptr = call ptr @MirTermKind.Goto(i64 %struct.i64), !dbg !81
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %a.ptr3 = inttoptr i64 %enum.i64 to ptr, !dbg !81
  call void @MirBuilder.terminate_block(ptr %a.ptr, ptr %a.ptr3), !dbg !81
  ret void, !dbg !81
}

declare i64 @MirTermKind.Goto(i64)

define void @MirBuilder.emit_branch(ptr %0, ptr %1, i64 %2, i64 %3) !dbg !146 {
entry:
  %self = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %self, align 8, !dbg !81
  %cond = alloca ptr, align 8, !dbg !81
  store ptr %1, ptr %cond, align 8, !dbg !81
  %then_blk = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %then_blk, align 8, !dbg !81
  %else_blk = alloca i64, align 8, !dbg !81
  store i64 %3, ptr %else_blk, align 8, !dbg !81
  %self1 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !81
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !81
  %cond2 = load ptr, ptr %cond, align 8, !dbg !81
  %v.i643 = ptrtoint ptr %cond2 to i64, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !81
  store i64 %v.i643, ptr %field, align 8, !dbg !81
  %then_blk4 = load i64, ptr %then_blk, align 8, !dbg !81
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !81
  store i64 %then_blk4, ptr %field5, align 8, !dbg !81
  %else_blk6 = load i64, ptr %else_blk, align 8, !dbg !81
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !81
  store i64 %else_blk6, ptr %field7, align 8, !dbg !81
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !81
  %enum.ptr = call ptr @MirTermKind.Branch(i64 %struct.i64), !dbg !81
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !81
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %a.ptr8 = inttoptr i64 %enum.i64 to ptr, !dbg !81
  call void @MirBuilder.terminate_block(ptr %a.ptr, ptr %a.ptr8), !dbg !81
  ret void, !dbg !81
}

declare i64 @MirTermKind.Branch(i64)

define void @MirBuilder.push_loop(ptr %0, i64 %1, i64 %2) !dbg !147 {
entry:
  %self = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %self, align 8, !dbg !81
  %cond_block = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %cond_block, align 8, !dbg !81
  %exit_block = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %exit_block, align 8, !dbg !81
  %self1 = load ptr, ptr %self, align 8, !dbg !81
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !81
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !81
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !81
  %cond_block2 = load i64, ptr %cond_block, align 8, !dbg !81
  %call = call i64 @List.push(i64 %loop_cond_blocks, i64 %cond_block2), !dbg !81
  %self3 = load ptr, ptr %self, align 8, !dbg !81
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !81
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !81
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 13, !dbg !81
  %loop_exit_blocks = load i64, ptr %field6, align 8, !dbg !81
  %exit_block7 = load i64, ptr %exit_block, align 8, !dbg !81
  %call8 = call i64 @List.push(i64 %loop_exit_blocks, i64 %exit_block7), !dbg !81
  ret void, !dbg !81
}

define void @MirBuilder.pop_loop(ptr %0) !dbg !148 {
entry:
  %self = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %self, align 8, !dbg !81
  %self1 = load ptr, ptr %self, align 8, !dbg !153
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !153
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !153
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !153
  %call = call i64 @List.len(i64 %loop_cond_blocks), !dbg !153
  %len = alloca i64, align 8, !dbg !153
  store i64 %call, ptr %len, align 8, !dbg !153
    #dbg_declare(ptr %len, !150, !DIExpression(), !154)
  %eq = icmp eq i64 %call, 0, !dbg !153
  %eq.i64 = zext i1 %eq to i64, !dbg !153
  %cond = trunc i64 %eq.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  ret void, !dbg !155

else:                                             ; preds = %entry
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  %new_conds = alloca i64, align 8, !dbg !156
  %call2 = call i64 @List.new(), !dbg !156
  store i64 %call2, ptr %new_conds, align 8, !dbg !156
    #dbg_declare(ptr %new_conds, !151, !DIExpression(), !157)
  %new_exits = alloca i64, align 8, !dbg !158
  %call3 = call i64 @List.new(), !dbg !158
  store i64 %call3, ptr %new_exits, align 8, !dbg !158
    #dbg_declare(ptr %new_exits, !152, !DIExpression(), !159)
  %sub = sub i64 %call, 1, !dbg !160
  %i = alloca i64, align 8, !dbg !160
  store i64 0, ptr %i, align 8, !dbg !160
  br label %for.cond, !dbg !160

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !160
  %cmp = icmp slt i64 %i4, %sub, !dbg !160
  br i1 %cmp, label %for.body, label %for.end, !dbg !160

for.body:                                         ; preds = %for.cond
  %new_conds5 = load i64, ptr %new_conds, align 8, !dbg !160
  %self6 = load ptr, ptr %self, align 8, !dbg !160
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !160
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !160
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 12, !dbg !160
  %loop_cond_blocks10 = load i64, ptr %field9, align 8, !dbg !160
  %i11 = load i64, ptr %i, align 8, !dbg !160
  %idx = call i64 @List.__index(i64 %loop_cond_blocks10, i64 %i11), !dbg !160
  %call12 = call i64 @List.push(i64 %new_conds5, i64 %idx), !dbg !160
  %new_exits13 = load i64, ptr %new_exits, align 8, !dbg !160
  %self14 = load ptr, ptr %self, align 8, !dbg !160
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !160
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !160
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 13, !dbg !160
  %loop_exit_blocks = load i64, ptr %field17, align 8, !dbg !160
  %i18 = load i64, ptr %i, align 8, !dbg !160
  %idx19 = call i64 @List.__index(i64 %loop_exit_blocks, i64 %i18), !dbg !160
  %call20 = call i64 @List.push(i64 %new_exits13, i64 %idx19), !dbg !160
  br label %for.inc, !dbg !160

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !160
  %i.next = add i64 %i.cur, 1, !dbg !160
  store i64 %i.next, ptr %i, align 8, !dbg !160
  br label %for.cond, !dbg !160

for.end:                                          ; preds = %for.cond
  %new_conds21 = load i64, ptr %new_conds, align 8, !dbg !161
  %self22 = load ptr, ptr %self, align 8, !dbg !161
  %v.i6423 = ptrtoint ptr %self22 to i64, !dbg !161
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !161
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 12, !dbg !161
  store i64 %new_conds21, ptr %field25, align 8, !dbg !161
  %new_exits26 = load i64, ptr %new_exits, align 8, !dbg !162
  %self27 = load ptr, ptr %self, align 8, !dbg !162
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !162
  %s.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !162
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 13, !dbg !162
  store i64 %new_exits26, ptr %field30, align 8, !dbg !162
  ret void, !dbg !162
}

define i64 @MirBuilder.loop_cond_target(ptr %0) !dbg !163 {
entry:
  %self = alloca ptr, align 8, !dbg !162
  store ptr %0, ptr %self, align 8, !dbg !162
  %self1 = load ptr, ptr %self, align 8, !dbg !166
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !166
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !166
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !166
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !166
  %call = call i64 @List.len(i64 %loop_cond_blocks), !dbg !166
  %len = alloca i64, align 8, !dbg !166
  store i64 %call, ptr %len, align 8, !dbg !166
    #dbg_declare(ptr %len, !165, !DIExpression(), !167)
  %eq = icmp eq i64 %call, 0, !dbg !166
  %eq.i64 = zext i1 %eq to i64, !dbg !166
  %cond = trunc i64 %eq.i64 to i1, !dbg !166
  br i1 %cond, label %then, label %else, !dbg !166

then:                                             ; preds = %entry
  ret i64 0, !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !169
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !169
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !169
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 12, !dbg !169
  %loop_cond_blocks6 = load i64, ptr %field5, align 8, !dbg !169
  %sub = sub i64 %call, 1, !dbg !169
  %idx = call i64 @List.__index(i64 %loop_cond_blocks6, i64 %sub), !dbg !169
  ret i64 %idx, !dbg !169
}

define i64 @MirBuilder.loop_exit_target(ptr %0) !dbg !43 {
entry:
  %self = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %self, align 8, !dbg !169
  %self1 = load ptr, ptr %self, align 8, !dbg !170
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !170
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !170
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !170
  %loop_exit_blocks = load i64, ptr %field, align 8, !dbg !170
  %call = call i64 @List.len(i64 %loop_exit_blocks), !dbg !170
  %len = alloca i64, align 8, !dbg !170
  store i64 %call, ptr %len, align 8, !dbg !170
    #dbg_declare(ptr %len, !45, !DIExpression(), !171)
  %eq = icmp eq i64 %call, 0, !dbg !170
  %eq.i64 = zext i1 %eq to i64, !dbg !170
  %cond = trunc i64 %eq.i64 to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

then:                                             ; preds = %entry
  ret i64 0, !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %self2 = load ptr, ptr %self, align 8, !dbg !42
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !42
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !42
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 13, !dbg !42
  %loop_exit_blocks6 = load i64, ptr %field5, align 8, !dbg !42
  %sub = sub i64 %call, 1, !dbg !42
  %idx = call i64 @List.__index(i64 %loop_exit_blocks6, i64 %sub), !dbg !42
  ret i64 %idx, !dbg !42
}

declare i64 @BlockHirExpr.__field_get_stmts(i64)

define void @MirBuilder.build_stmt(ptr %0, ptr %1) !dbg !173 {
entry:
  %self = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %self, align 8, !dbg !47
  %s = alloca ptr, align 8, !dbg !47
  store ptr %1, ptr %s, align 8, !dbg !47
  %self1 = load ptr, ptr %self, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !47
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !47
  %call = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr), !dbg !47
  %p.nat = zext i1 %call to i64, !dbg !47
  %cond = trunc i64 %p.nat to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  ret void, !dbg !174

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else
  %s2 = load ptr, ptr %s, align 8, !dbg !174
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !174
  %match.res = alloca i64, align 8, !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  %is.null = icmp eq i64 %v.i643, 0, !dbg !174
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !174

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %v.i643 to ptr, !dbg !174
  %tag.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr, i32 0, i32 0, !dbg !174
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !174
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !174
  br label %tag.done, !dbg !174

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %v.i643, 255, !dbg !174
  br label %tag.done, !dbg !174

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !174
  %ctor.ptr = call ptr @HirStmt.Expr(), !dbg !174
  %ctag.ptr = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr, i32 0, i32 0, !dbg !174
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !174
  %ctag = zext i8 %ctag.i8 to i64, !dbg !174
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !174
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !174

match.end:                                        ; preds = %match.arm116, %match.next112, %match.arm106, %match.arm92, %match.arm78, %match.arm64, %match.arm50, %match.arm36, %match.arm22, %match.arm8, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !174
  ret void, !dbg !174

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2, i32 0, i32 1, !dbg !174
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !174
  %self4 = load ptr, ptr %self, align 8, !dbg !174
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !174
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !174
  %a.ptr7 = inttoptr i64 %payload to ptr, !dbg !174
  call void @MirBuilder.build_expr_stmt(ptr %a.ptr6, ptr %a.ptr7), !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next:                                       ; preds = %tag.done
  %ctor.ptr9 = call ptr @HirStmt.VarDecl(), !dbg !174
  %ctag.ptr10 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr9, i32 0, i32 0, !dbg !174
  %ctag.i811 = load i8, ptr %ctag.ptr10, align 1, !dbg !174
  %ctag12 = zext i8 %ctag.i811 to i64, !dbg !174
  %match.cmp13 = icmp eq i64 %tag, %ctag12, !dbg !174
  br i1 %match.cmp13, label %match.arm8, label %match.next14, !dbg !174

match.arm8:                                       ; preds = %match.next
  %subj.ptr215 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr16 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr215, i32 0, i32 1, !dbg !174
  %payload17 = load i64, ptr %pay.ptr16, align 8, !dbg !174
  %self18 = load ptr, ptr %self, align 8, !dbg !174
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !174
  %a.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !174
  %a.ptr21 = inttoptr i64 %payload17 to ptr, !dbg !174
  call void @MirBuilder.build_var_decl(ptr %a.ptr20, ptr %a.ptr21), !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next14:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @HirStmt.ConstDecl(), !dbg !174
  %ctag.ptr24 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr23, i32 0, i32 0, !dbg !174
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !174
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !174
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !174
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !174

match.arm22:                                      ; preds = %match.next14
  %subj.ptr229 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr30 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr229, i32 0, i32 1, !dbg !174
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !174
  %self32 = load ptr, ptr %self, align 8, !dbg !174
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !174
  %a.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !174
  %a.ptr35 = inttoptr i64 %payload31 to ptr, !dbg !174
  call void @MirBuilder.build_const_decl(ptr %a.ptr34, ptr %a.ptr35), !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next28:                                     ; preds = %match.next14
  %ctor.ptr37 = call ptr @HirStmt.Assign(), !dbg !174
  %ctag.ptr38 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr37, i32 0, i32 0, !dbg !174
  %ctag.i839 = load i8, ptr %ctag.ptr38, align 1, !dbg !174
  %ctag40 = zext i8 %ctag.i839 to i64, !dbg !174
  %match.cmp41 = icmp eq i64 %tag, %ctag40, !dbg !174
  br i1 %match.cmp41, label %match.arm36, label %match.next42, !dbg !174

match.arm36:                                      ; preds = %match.next28
  %subj.ptr243 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr44 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr243, i32 0, i32 1, !dbg !174
  %payload45 = load i64, ptr %pay.ptr44, align 8, !dbg !174
  %self46 = load ptr, ptr %self, align 8, !dbg !174
  %v.i6447 = ptrtoint ptr %self46 to i64, !dbg !174
  %a.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !174
  %a.ptr49 = inttoptr i64 %payload45 to ptr, !dbg !174
  call void @MirBuilder.build_assign_stmt(ptr %a.ptr48, ptr %a.ptr49), !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next42:                                     ; preds = %match.next28
  %ctor.ptr51 = call ptr @HirStmt.Return(), !dbg !174
  %ctag.ptr52 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr51, i32 0, i32 0, !dbg !174
  %ctag.i853 = load i8, ptr %ctag.ptr52, align 1, !dbg !174
  %ctag54 = zext i8 %ctag.i853 to i64, !dbg !174
  %match.cmp55 = icmp eq i64 %tag, %ctag54, !dbg !174
  br i1 %match.cmp55, label %match.arm50, label %match.next56, !dbg !174

match.arm50:                                      ; preds = %match.next42
  %subj.ptr257 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr58 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr257, i32 0, i32 1, !dbg !174
  %payload59 = load i64, ptr %pay.ptr58, align 8, !dbg !174
  %self60 = load ptr, ptr %self, align 8, !dbg !174
  %v.i6461 = ptrtoint ptr %self60 to i64, !dbg !174
  %a.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !174
  %a.ptr63 = inttoptr i64 %payload59 to ptr, !dbg !174
  call void @MirBuilder.build_return(ptr %a.ptr62, ptr %a.ptr63), !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next56:                                     ; preds = %match.next42
  %ctor.ptr65 = call ptr @HirStmt.Loop(), !dbg !174
  %ctag.ptr66 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr65, i32 0, i32 0, !dbg !174
  %ctag.i867 = load i8, ptr %ctag.ptr66, align 1, !dbg !174
  %ctag68 = zext i8 %ctag.i867 to i64, !dbg !174
  %match.cmp69 = icmp eq i64 %tag, %ctag68, !dbg !174
  br i1 %match.cmp69, label %match.arm64, label %match.next70, !dbg !174

match.arm64:                                      ; preds = %match.next56
  %subj.ptr271 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr72 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr271, i32 0, i32 1, !dbg !174
  %payload73 = load i64, ptr %pay.ptr72, align 8, !dbg !174
  %self74 = load ptr, ptr %self, align 8, !dbg !174
  %v.i6475 = ptrtoint ptr %self74 to i64, !dbg !174
  %a.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !174
  %a.ptr77 = inttoptr i64 %payload73 to ptr, !dbg !174
  call void @MirBuilder.build_loop(ptr %a.ptr76, ptr %a.ptr77), !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next70:                                     ; preds = %match.next56
  %ctor.ptr79 = call ptr @HirStmt.Break(), !dbg !174
  %ctag.ptr80 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr79, i32 0, i32 0, !dbg !174
  %ctag.i881 = load i8, ptr %ctag.ptr80, align 1, !dbg !174
  %ctag82 = zext i8 %ctag.i881 to i64, !dbg !174
  %match.cmp83 = icmp eq i64 %tag, %ctag82, !dbg !174
  br i1 %match.cmp83, label %match.arm78, label %match.next84, !dbg !174

match.arm78:                                      ; preds = %match.next70
  %subj.ptr285 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr86 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr285, i32 0, i32 1, !dbg !174
  %payload87 = load i64, ptr %pay.ptr86, align 8, !dbg !174
  %self88 = load ptr, ptr %self, align 8, !dbg !174
  %v.i6489 = ptrtoint ptr %self88 to i64, !dbg !174
  %a.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !174
  %a.ptr91 = inttoptr i64 %payload87 to ptr, !dbg !174
  call void @MirBuilder.build_break(ptr %a.ptr90, ptr %a.ptr91), !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next84:                                     ; preds = %match.next70
  %ctor.ptr93 = call ptr @HirStmt.Continue(), !dbg !174
  %ctag.ptr94 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr93, i32 0, i32 0, !dbg !174
  %ctag.i895 = load i8, ptr %ctag.ptr94, align 1, !dbg !174
  %ctag96 = zext i8 %ctag.i895 to i64, !dbg !174
  %match.cmp97 = icmp eq i64 %tag, %ctag96, !dbg !174
  br i1 %match.cmp97, label %match.arm92, label %match.next98, !dbg !174

match.arm92:                                      ; preds = %match.next84
  %subj.ptr299 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr100 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr299, i32 0, i32 1, !dbg !174
  %payload101 = load i64, ptr %pay.ptr100, align 8, !dbg !174
  %self102 = load ptr, ptr %self, align 8, !dbg !174
  %v.i64103 = ptrtoint ptr %self102 to i64, !dbg !174
  %a.ptr104 = inttoptr i64 %v.i64103 to ptr, !dbg !174
  %a.ptr105 = inttoptr i64 %payload101 to ptr, !dbg !174
  call void @MirBuilder.build_continue(ptr %a.ptr104, ptr %a.ptr105), !dbg !174
  store i64 0, ptr %match.res, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next98:                                     ; preds = %match.next84
  %ctor.ptr107 = call ptr @HirStmt.Defer(), !dbg !174
  %ctag.ptr108 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr107, i32 0, i32 0, !dbg !174
  %ctag.i8109 = load i8, ptr %ctag.ptr108, align 1, !dbg !174
  %ctag110 = zext i8 %ctag.i8109 to i64, !dbg !174
  %match.cmp111 = icmp eq i64 %tag, %ctag110, !dbg !174
  br i1 %match.cmp111, label %match.arm106, label %match.next112, !dbg !174

match.arm106:                                     ; preds = %match.next98
  %subj.ptr2113 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr114 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2113, i32 0, i32 1, !dbg !174
  %payload115 = load i64, ptr %pay.ptr114, align 8, !dbg !174
  br label %match.end, !dbg !174

match.next112:                                    ; preds = %match.next98
  %ctor.ptr117 = call ptr @HirStmt.Errdefer(), !dbg !174
  %ctag.ptr118 = getelementptr inbounds nuw %HirStmt, ptr %ctor.ptr117, i32 0, i32 0, !dbg !174
  %ctag.i8119 = load i8, ptr %ctag.ptr118, align 1, !dbg !174
  %ctag120 = zext i8 %ctag.i8119 to i64, !dbg !174
  %match.cmp121 = icmp eq i64 %tag, %ctag120, !dbg !174
  br i1 %match.cmp121, label %match.arm116, label %match.end, !dbg !174

match.arm116:                                     ; preds = %match.next112
  %subj.ptr2122 = inttoptr i64 %v.i643 to ptr, !dbg !174
  %pay.ptr123 = getelementptr inbounds nuw %HirStmt, ptr %subj.ptr2122, i32 0, i32 1, !dbg !174
  %payload124 = load i64, ptr %pay.ptr123, align 8, !dbg !174
  br label %match.end, !dbg !174
}

declare i64 @HirStmt.Expr()

define void @MirBuilder.build_expr_stmt(ptr %0, ptr %1) !dbg !175 {
entry:
  %self = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %self, align 8, !dbg !174
  %e = alloca ptr, align 8, !dbg !174
  store ptr %1, ptr %e, align 8, !dbg !174
  %self1 = load ptr, ptr %self, align 8, !dbg !174
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !174
  %e2 = load i64, ptr %e, align 8, !dbg !174
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !174
  %fget = call i64 @ExprHirStmt.__field_get_expr(ptr %xm.ptr), !dbg !174
  %call = call i64 @MirBuilder.build_expr(i64 %v.i64, i64 %fget), !dbg !174
  ret void, !dbg !174
}

declare i64 @HirStmt.VarDecl()

define void @MirBuilder.build_var_decl(ptr %0, ptr %1) !dbg !176 {
entry:
  %self = alloca ptr, align 8, !dbg !174
  store ptr %0, ptr %self, align 8, !dbg !174
  %v = alloca ptr, align 8, !dbg !174
  store ptr %1, ptr %v, align 8, !dbg !174
  %self1 = load ptr, ptr %self, align 8, !dbg !180
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !180
  %v2 = load i64, ptr %v, align 8, !dbg !180
  %xm.ptr = inttoptr i64 %v2 to ptr, !dbg !180
  %fget = call i64 @VarDeclHirStmt.__field_get_name(ptr %xm.ptr), !dbg !180
  %v3 = load i64, ptr %v, align 8, !dbg !180
  %xm.ptr4 = inttoptr i64 %v3 to ptr, !dbg !180
  %fget5 = call i64 @VarDeclHirStmt.__field_get_typ(ptr %xm.ptr4), !dbg !180
  %etag = call i64 @MirLocalKind.Variable(), !dbg !180
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !180
  %a.ptr6 = inttoptr i64 %fget to ptr, !dbg !180
  %a.ptr7 = inttoptr i64 %fget5 to ptr, !dbg !180
  %a.ptr8 = inttoptr i64 %etag to ptr, !dbg !180
  %call = call i64 @MirBuilder.new_named_local(ptr %a.ptr, ptr %a.ptr6, ptr %a.ptr7, ptr %a.ptr8), !dbg !180
  %lid = alloca i64, align 8, !dbg !180
  store i64 %call, ptr %lid, align 8, !dbg !180
    #dbg_declare(ptr %lid, !178, !DIExpression(), !181)
  %self9 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !180
  %v11 = load i64, ptr %v, align 8, !dbg !180
  %xm.ptr12 = inttoptr i64 %v11 to ptr, !dbg !180
  %fget13 = call i64 @VarDeclHirStmt.__field_get_id(ptr %xm.ptr12), !dbg !180
  %a.ptr14 = inttoptr i64 %v.i6410 to ptr, !dbg !180
  call void @MirBuilder.bind(ptr %a.ptr14, i64 %fget13, i64 %call), !dbg !180
  %v15 = load i64, ptr %v, align 8, !dbg !180
  %xm.ptr16 = inttoptr i64 %v15 to ptr, !dbg !180
  %fget17 = call i64 @VarDeclHirStmt.__field_get_init(ptr %xm.ptr16), !dbg !180
  %match.res = alloca i64, align 8, !dbg !180
  store i64 0, ptr %match.res, align 8, !dbg !180
  %tag = and i64 %fget17, 255, !dbg !180
  %tag.val = call i64 @Option.Some(), !dbg !180
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !180
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !180

match.end:                                        ; preds = %match.arm32, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !182
  ret void, !dbg !182

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget17, 8, !dbg !180
  %self18 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !182
  %call20 = call i64 @MirBuilder.build_expr(i64 %v.i6419, i64 %payload), !dbg !182
  %val = alloca i64, align 8, !dbg !182
  store i64 %call20, ptr %val, align 8, !dbg !182
    #dbg_declare(ptr %val, !179, !DIExpression(), !183)
  %self21 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !182
  %call23 = call i64 @local_place(i64 %call), !dbg !182
  %call24 = call i64 @use_operand(i64 %call20), !dbg !182
  %v25 = load i64, ptr %v, align 8, !dbg !182
  %xm.ptr26 = inttoptr i64 %v25 to ptr, !dbg !182
  %fget27 = call i64 @VarDeclHirStmt.__field_get_pos(ptr %xm.ptr26), !dbg !182
  %a.ptr28 = inttoptr i64 %v.i6422 to ptr, !dbg !182
  %a.ptr29 = inttoptr i64 %call23 to ptr, !dbg !182
  %a.ptr30 = inttoptr i64 %call24 to ptr, !dbg !182
  %a.ptr31 = inttoptr i64 %fget27 to ptr, !dbg !182
  call void @MirBuilder.emit_assign(ptr %a.ptr28, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !182
  store i64 0, ptr %match.res, align 8, !dbg !182
  br label %match.end, !dbg !182

match.next:                                       ; preds = %entry
  %tag.val33 = call i64 @Option.None(), !dbg !182
  %match.cmp34 = icmp eq i64 %tag, %tag.val33, !dbg !182
  br i1 %match.cmp34, label %match.arm32, label %match.end, !dbg !182

match.arm32:                                      ; preds = %match.next
  br label %match.end, !dbg !182
}

declare i64 @HirStmt.ConstDecl()

define void @MirBuilder.build_const_decl(ptr %0, ptr %1) !dbg !184 {
entry:
  %self = alloca ptr, align 8, !dbg !182
  store ptr %0, ptr %self, align 8, !dbg !182
  %c = alloca ptr, align 8, !dbg !182
  store ptr %1, ptr %c, align 8, !dbg !182
  %self1 = load ptr, ptr %self, align 8, !dbg !188
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !188
  %c2 = load i64, ptr %c, align 8, !dbg !188
  %xm.ptr = inttoptr i64 %c2 to ptr, !dbg !188
  %fget = call i64 @ConstDeclHirStmt.__field_get_name(ptr %xm.ptr), !dbg !188
  %c3 = load i64, ptr %c, align 8, !dbg !188
  %xm.ptr4 = inttoptr i64 %c3 to ptr, !dbg !188
  %fget5 = call i64 @ConstDeclHirStmt.__field_get_typ(ptr %xm.ptr4), !dbg !188
  %etag = call i64 @MirLocalKind.Variable(), !dbg !188
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !188
  %a.ptr6 = inttoptr i64 %fget to ptr, !dbg !188
  %a.ptr7 = inttoptr i64 %fget5 to ptr, !dbg !188
  %a.ptr8 = inttoptr i64 %etag to ptr, !dbg !188
  %call = call i64 @MirBuilder.new_named_local(ptr %a.ptr, ptr %a.ptr6, ptr %a.ptr7, ptr %a.ptr8), !dbg !188
  %lid = alloca i64, align 8, !dbg !188
  store i64 %call, ptr %lid, align 8, !dbg !188
    #dbg_declare(ptr %lid, !186, !DIExpression(), !189)
  %self9 = load ptr, ptr %self, align 8, !dbg !188
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !188
  %c11 = load i64, ptr %c, align 8, !dbg !188
  %xm.ptr12 = inttoptr i64 %c11 to ptr, !dbg !188
  %fget13 = call i64 @ConstDeclHirStmt.__field_get_id(ptr %xm.ptr12), !dbg !188
  %a.ptr14 = inttoptr i64 %v.i6410 to ptr, !dbg !188
  call void @MirBuilder.bind(ptr %a.ptr14, i64 %fget13, i64 %call), !dbg !188
  %self15 = load ptr, ptr %self, align 8, !dbg !190
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !190
  %c17 = load i64, ptr %c, align 8, !dbg !190
  %xm.ptr18 = inttoptr i64 %c17 to ptr, !dbg !190
  %fget19 = call i64 @ConstDeclHirStmt.__field_get_init(ptr %xm.ptr18), !dbg !190
  %call20 = call i64 @MirBuilder.build_expr(i64 %v.i6416, i64 %fget19), !dbg !190
  %val = alloca i64, align 8, !dbg !190
  store i64 %call20, ptr %val, align 8, !dbg !190
    #dbg_declare(ptr %val, !187, !DIExpression(), !191)
  %self21 = load ptr, ptr %self, align 8, !dbg !190
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !190
  %call23 = call i64 @local_place(i64 %call), !dbg !190
  %call24 = call i64 @use_operand(i64 %call20), !dbg !190
  %c25 = load i64, ptr %c, align 8, !dbg !190
  %xm.ptr26 = inttoptr i64 %c25 to ptr, !dbg !190
  %fget27 = call i64 @ConstDeclHirStmt.__field_get_pos(ptr %xm.ptr26), !dbg !190
  %a.ptr28 = inttoptr i64 %v.i6422 to ptr, !dbg !190
  %a.ptr29 = inttoptr i64 %call23 to ptr, !dbg !190
  %a.ptr30 = inttoptr i64 %call24 to ptr, !dbg !190
  %a.ptr31 = inttoptr i64 %fget27 to ptr, !dbg !190
  call void @MirBuilder.emit_assign(ptr %a.ptr28, ptr %a.ptr29, ptr %a.ptr30, ptr %a.ptr31), !dbg !190
  ret void, !dbg !190
}

declare i64 @HirStmt.Assign()

define void @MirBuilder.build_assign_stmt(ptr %0, ptr %1) !dbg !192 {
entry:
  %self = alloca ptr, align 8, !dbg !190
  store ptr %0, ptr %self, align 8, !dbg !190
  %a = alloca ptr, align 8, !dbg !190
  store ptr %1, ptr %a, align 8, !dbg !190
  %self1 = load ptr, ptr %self, align 8, !dbg !196
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !196
  %a2 = load i64, ptr %a, align 8, !dbg !196
  %xm.ptr = inttoptr i64 %a2 to ptr, !dbg !196
  %fget = call i64 @AssignHirStmt.__field_get_value(ptr %xm.ptr), !dbg !196
  %call = call i64 @MirBuilder.build_expr(i64 %v.i64, i64 %fget), !dbg !196
  %val = alloca i64, align 8, !dbg !196
  store i64 %call, ptr %val, align 8, !dbg !196
    #dbg_declare(ptr %val, !194, !DIExpression(), !197)
  %self3 = load ptr, ptr %self, align 8, !dbg !198
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !198
  %a5 = load i64, ptr %a, align 8, !dbg !198
  %xm.ptr6 = inttoptr i64 %a5 to ptr, !dbg !198
  %fget7 = call i64 @AssignHirStmt.__field_get_target(ptr %xm.ptr6), !dbg !198
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !198
  %a.ptr8 = inttoptr i64 %fget7 to ptr, !dbg !198
  %call9 = call i64 @MirBuilder.build_place(ptr %a.ptr, ptr %a.ptr8), !dbg !198
  %dest = alloca i64, align 8, !dbg !198
  store i64 %call9, ptr %dest, align 8, !dbg !198
    #dbg_declare(ptr %dest, !195, !DIExpression(), !199)
  %self10 = load ptr, ptr %self, align 8, !dbg !198
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !198
  %call12 = call i64 @use_operand(i64 %call), !dbg !198
  %a13 = load i64, ptr %a, align 8, !dbg !198
  %xm.ptr14 = inttoptr i64 %a13 to ptr, !dbg !198
  %fget15 = call i64 @AssignHirStmt.__field_get_pos(ptr %xm.ptr14), !dbg !198
  %a.ptr16 = inttoptr i64 %v.i6411 to ptr, !dbg !198
  %a.ptr17 = inttoptr i64 %call9 to ptr, !dbg !198
  %a.ptr18 = inttoptr i64 %call12 to ptr, !dbg !198
  %a.ptr19 = inttoptr i64 %fget15 to ptr, !dbg !198
  call void @MirBuilder.emit_assign(ptr %a.ptr16, ptr %a.ptr17, ptr %a.ptr18, ptr %a.ptr19), !dbg !198
  ret void, !dbg !198
}

declare i64 @HirStmt.Return()

define void @MirBuilder.build_return(ptr %0, ptr %1) !dbg !200 {
entry:
  %self = alloca ptr, align 8, !dbg !198
  store ptr %0, ptr %self, align 8, !dbg !198
  %r = alloca ptr, align 8, !dbg !198
  store ptr %1, ptr %r, align 8, !dbg !198
  %r1 = load i64, ptr %r, align 8, !dbg !198
  %xm.ptr = inttoptr i64 %r1 to ptr, !dbg !198
  %fget = call i64 @ReturnHirStmt.__field_get_value(ptr %xm.ptr), !dbg !198
  %match.res = alloca i64, align 8, !dbg !198
  store i64 0, ptr %match.res, align 8, !dbg !198
  %tag = and i64 %fget, 255, !dbg !198
  %tag.val = call i64 @Option.Some(), !dbg !198
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !198
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !198

match.end:                                        ; preds = %match.arm20, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  ret void, !dbg !203

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !198
  %self2 = load ptr, ptr %self, align 8, !dbg !203
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !203
  %call = call i64 @MirBuilder.build_expr(i64 %v.i64, i64 %payload), !dbg !203
  %val = alloca i64, align 8, !dbg !203
  store i64 %call, ptr %val, align 8, !dbg !203
    #dbg_declare(ptr %val, !202, !DIExpression(), !204)
  %self3 = load ptr, ptr %self, align 8, !dbg !203
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !203
  %call5 = call i64 @local_place(i64 0), !dbg !203
  %call6 = call i64 @use_operand(i64 %call), !dbg !203
  %r7 = load i64, ptr %r, align 8, !dbg !203
  %xm.ptr8 = inttoptr i64 %r7 to ptr, !dbg !203
  %fget9 = call i64 @ReturnHirStmt.__field_get_pos(ptr %xm.ptr8), !dbg !203
  %a.ptr = inttoptr i64 %v.i644 to ptr, !dbg !203
  %a.ptr10 = inttoptr i64 %call5 to ptr, !dbg !203
  %a.ptr11 = inttoptr i64 %call6 to ptr, !dbg !203
  %a.ptr12 = inttoptr i64 %fget9 to ptr, !dbg !203
  call void @MirBuilder.emit_assign(ptr %a.ptr, ptr %a.ptr10, ptr %a.ptr11, ptr %a.ptr12), !dbg !203
  %self13 = load ptr, ptr %self, align 8, !dbg !203
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !203
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !203
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !203
  store i64 1, ptr %field, align 8, !dbg !203
  %call15 = call i64 @local_place(i64 0), !dbg !203
  %call16 = call i64 @place_operand(i64 %call15), !dbg !203
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !203
  store i64 %call16, ptr %field17, align 8, !dbg !203
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !203
  %enum.ptr = call ptr @MirTermKind.Return(i64 %struct.i64), !dbg !203
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !203
  %a.ptr18 = inttoptr i64 %v.i6414 to ptr, !dbg !203
  %a.ptr19 = inttoptr i64 %enum.i64 to ptr, !dbg !203
  call void @MirBuilder.terminate_block(ptr %a.ptr18, ptr %a.ptr19), !dbg !203
  store i64 0, ptr %match.res, align 8, !dbg !203
  br label %match.end, !dbg !203

match.next:                                       ; preds = %entry
  %tag.val21 = call i64 @Option.None(), !dbg !203
  %match.cmp22 = icmp eq i64 %tag, %tag.val21, !dbg !203
  br i1 %match.cmp22, label %match.arm20, label %match.end, !dbg !203

match.arm20:                                      ; preds = %match.next
  %self23 = load ptr, ptr %self, align 8, !dbg !203
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !203
  %a.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !203
  call void @MirBuilder.terminate_void_return(ptr %a.ptr25), !dbg !203
  store i64 0, ptr %match.res, align 8, !dbg !203
  br label %match.end, !dbg !203
}

declare i64 @HirStmt.Loop()

define void @MirBuilder.build_loop(ptr %0, ptr %1) !dbg !205 {
entry:
  %self = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %self, align 8, !dbg !203
  %l = alloca ptr, align 8, !dbg !203
  store ptr %1, ptr %l, align 8, !dbg !203
  %l1 = load i64, ptr %l, align 8, !dbg !203
  %xm.ptr = inttoptr i64 %l1 to ptr, !dbg !203
  %fget = call i64 @LoopHirStmt.__field_get_cond(ptr %xm.ptr), !dbg !203
  %match.res = alloca i64, align 8, !dbg !203
  store i64 0, ptr %match.res, align 8, !dbg !203
  %tag = and i64 %fget, 255, !dbg !203
  %tag.val = call i64 @Option.Some(), !dbg !203
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !203
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !203

match.end:                                        ; preds = %match.arm5, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !203
  ret void, !dbg !203

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !203
  %self2 = load ptr, ptr %self, align 8, !dbg !203
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !203
  %l3 = load i64, ptr %l, align 8, !dbg !203
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !203
  %a.ptr4 = inttoptr i64 %l3 to ptr, !dbg !203
  call void @MirBuilder.build_while_loop(ptr %a.ptr, ptr %a.ptr4), !dbg !203
  store i64 0, ptr %match.res, align 8, !dbg !203
  br label %match.end, !dbg !203

match.next:                                       ; preds = %entry
  %tag.val6 = call i64 @Option.None(), !dbg !203
  %match.cmp7 = icmp eq i64 %tag, %tag.val6, !dbg !203
  br i1 %match.cmp7, label %match.arm5, label %match.end, !dbg !203

match.arm5:                                       ; preds = %match.next
  %self8 = load ptr, ptr %self, align 8, !dbg !203
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !203
  %l10 = load i64, ptr %l, align 8, !dbg !203
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !203
  %a.ptr12 = inttoptr i64 %l10 to ptr, !dbg !203
  call void @MirBuilder.build_infinite_loop(ptr %a.ptr11, ptr %a.ptr12), !dbg !203
  store i64 0, ptr %match.res, align 8, !dbg !203
  br label %match.end, !dbg !203
}

declare i64 @HirStmt.Break()

define void @MirBuilder.build_break(ptr %0, ptr %1) !dbg !206 {
entry:
  %self = alloca ptr, align 8, !dbg !209
  store ptr %0, ptr %self, align 8, !dbg !209
  %b = alloca ptr, align 8, !dbg !209
  store ptr %1, ptr %b, align 8, !dbg !209
  %self1 = load ptr, ptr %self, align 8, !dbg !214
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !214
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !214
  %call = call i64 @MirBuilder.loop_exit_target(ptr %a.ptr), !dbg !214
  %target = alloca i64, align 8, !dbg !214
  store i64 %call, ptr %target, align 8, !dbg !214
    #dbg_declare(ptr %target, !208, !DIExpression(), !215)
  %self2 = load ptr, ptr %self, align 8, !dbg !214
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !214
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !214
  call void @MirBuilder.emit_goto(ptr %a.ptr4, i64 %call), !dbg !214
  ret void, !dbg !214
}

declare i64 @HirStmt.Continue()

define void @MirBuilder.build_continue(ptr %0, ptr %1) !dbg !216 {
entry:
  %self = alloca ptr, align 8, !dbg !214
  store ptr %0, ptr %self, align 8, !dbg !214
  %c = alloca ptr, align 8, !dbg !214
  store ptr %1, ptr %c, align 8, !dbg !214
  %self1 = load ptr, ptr %self, align 8, !dbg !219
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !219
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !219
  %call = call i64 @MirBuilder.loop_cond_target(ptr %a.ptr), !dbg !219
  %target = alloca i64, align 8, !dbg !219
  store i64 %call, ptr %target, align 8, !dbg !219
    #dbg_declare(ptr %target, !218, !DIExpression(), !220)
  %self2 = load ptr, ptr %self, align 8, !dbg !219
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !219
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !219
  call void @MirBuilder.emit_goto(ptr %a.ptr4, i64 %call), !dbg !219
  ret void, !dbg !219
}

declare i64 @HirStmt.Defer()

declare i64 @HirStmt.Errdefer()

declare i64 @ExprHirStmt.__field_get_expr(i64)

declare i64 @VarDeclHirStmt.__field_get_name(i64)

declare i64 @VarDeclHirStmt.__field_get_typ(i64)

declare i64 @MirLocalKind.Variable()

declare i64 @VarDeclHirStmt.__field_get_id(i64)

declare i64 @VarDeclHirStmt.__field_get_init(i64)

declare i64 @VarDeclHirStmt.__field_get_pos(i64)

declare i64 @ConstDeclHirStmt.__field_get_name(i64)

declare i64 @ConstDeclHirStmt.__field_get_typ(i64)

declare i64 @ConstDeclHirStmt.__field_get_id(i64)

declare i64 @ConstDeclHirStmt.__field_get_init(i64)

declare i64 @ConstDeclHirStmt.__field_get_pos(i64)

declare i64 @AssignHirStmt.__field_get_value(i64)

define i64 @MirBuilder.build_place(ptr %0, ptr %1) !dbg !221 {
entry:
  %self = alloca ptr, align 8, !dbg !219
  store ptr %0, ptr %self, align 8, !dbg !219
  %e = alloca ptr, align 8, !dbg !219
  store ptr %1, ptr %e, align 8, !dbg !219
  %e1 = load ptr, ptr %e, align 8, !dbg !219
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !219
  %match.res = alloca i64, align 8, !dbg !219
  store i64 0, ptr %match.res, align 8, !dbg !219
  %is.null = icmp eq i64 %v.i64, 0, !dbg !219
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !219

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !219
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !219
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !219
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !219
  br label %tag.done, !dbg !219

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !219
  br label %tag.done, !dbg !219

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !219
  %ctor.ptr = call ptr @HirExpr.Ident(), !dbg !219
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !219
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !219
  %ctag = zext i8 %ctag.i8 to i64, !dbg !219
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !219
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !219

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !227
  ret i64 %match.val, !dbg !227

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !219
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !219
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !219
  %self2 = load ptr, ptr %self, align 8, !dbg !228
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !228
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !228
  %fget = call i64 @IdentHirExpr.__field_get_id(ptr %xm.ptr), !dbg !228
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !228
  %call = call i64 @MirBuilder.resolve_binding(ptr %a.ptr, i64 %fget), !dbg !228
  %lid = alloca i64, align 8, !dbg !228
  store i64 %call, ptr %lid, align 8, !dbg !228
    #dbg_declare(ptr %lid, !223, !DIExpression(), !229)
  %call4 = call i64 @local_place(i64 %call), !dbg !230
  ret i64 %call4, !dbg !230

match.next:                                       ; preds = %tag.done
  %ctor.ptr6 = call ptr @HirExpr.FieldAccess(), !dbg !230
  %ctag.ptr7 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr6, i32 0, i32 0, !dbg !230
  %ctag.i88 = load i8, ptr %ctag.ptr7, align 1, !dbg !230
  %ctag9 = zext i8 %ctag.i88 to i64, !dbg !230
  %match.cmp10 = icmp eq i64 %tag, %ctag9, !dbg !230
  br i1 %match.cmp10, label %match.arm5, label %match.next11, !dbg !230

match.arm5:                                       ; preds = %match.next
  %subj.ptr212 = inttoptr i64 %v.i64 to ptr, !dbg !230
  %pay.ptr13 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr212, i32 0, i32 1, !dbg !230
  %payload14 = load i64, ptr %pay.ptr13, align 8, !dbg !230
  %self15 = load ptr, ptr %self, align 8, !dbg !231
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !231
  %e17 = load ptr, ptr %e, align 8, !dbg !231
  %v.i6418 = ptrtoint ptr %e17 to i64, !dbg !231
  %a.ptr19 = inttoptr i64 %v.i6416 to ptr, !dbg !231
  %a.ptr20 = inttoptr i64 %v.i6418 to ptr, !dbg !231
  %call21 = call i64 @MirBuilder.build_field_place(ptr %a.ptr19, ptr %a.ptr20), !dbg !231
  ret i64 %call21, !dbg !231

match.next11:                                     ; preds = %match.next
  %ctor.ptr23 = call ptr @HirExpr.Index(), !dbg !231
  %ctag.ptr24 = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !231
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !231
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !231
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !231
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !231

match.arm22:                                      ; preds = %match.next11
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !231
  %pay.ptr30 = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr229, i32 0, i32 1, !dbg !231
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !231
  %self32 = load ptr, ptr %self, align 8, !dbg !232
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !232
  %e34 = load ptr, ptr %e, align 8, !dbg !232
  %v.i6435 = ptrtoint ptr %e34 to i64, !dbg !232
  %a.ptr36 = inttoptr i64 %v.i6433 to ptr, !dbg !232
  %a.ptr37 = inttoptr i64 %v.i6435 to ptr, !dbg !232
  %call38 = call i64 @MirBuilder.build_index_place(ptr %a.ptr36, ptr %a.ptr37), !dbg !232
  ret i64 %call38, !dbg !232

match.next28:                                     ; preds = %match.next11
  br label %match.arm39, !dbg !232

match.arm39:                                      ; preds = %match.next28
  %self40 = load ptr, ptr %self, align 8, !dbg !233
  %v.i6441 = ptrtoint ptr %self40 to i64, !dbg !233
  %e42 = load ptr, ptr %e, align 8, !dbg !233
  %v.i6443 = ptrtoint ptr %e42 to i64, !dbg !233
  %call44 = call i64 @MirBuilder.build_expr(i64 %v.i6441, i64 %v.i6443), !dbg !233
  %val = alloca i64, align 8, !dbg !233
  store i64 %call44, ptr %val, align 8, !dbg !233
    #dbg_declare(ptr %val, !224, !DIExpression(), !234)
  %self45 = load ptr, ptr %self, align 8, !dbg !235
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !235
  %e47 = load ptr, ptr %e, align 8, !dbg !235
  %v.i6448 = ptrtoint ptr %e47 to i64, !dbg !235
  %call49 = call i64 @hir_expr_type(i64 %v.i6448), !dbg !235
  %a.ptr50 = inttoptr i64 %v.i6446 to ptr, !dbg !235
  %a.ptr51 = inttoptr i64 %call49 to ptr, !dbg !235
  %call52 = call i64 @MirBuilder.new_temp(ptr %a.ptr50, ptr %a.ptr51), !dbg !235
  %tid = alloca i64, align 8, !dbg !235
  store i64 %call52, ptr %tid, align 8, !dbg !235
    #dbg_declare(ptr %tid, !225, !DIExpression(), !236)
  %e53 = load ptr, ptr %e, align 8, !dbg !237
  %v.i6454 = ptrtoint ptr %e53 to i64, !dbg !237
  %call55 = call i64 @hir_expr_pos(i64 %v.i6454), !dbg !237
  %pos = alloca i64, align 8, !dbg !237
  store i64 %call55, ptr %pos, align 8, !dbg !237
    #dbg_declare(ptr %pos, !226, !DIExpression(), !238)
  %self56 = load ptr, ptr %self, align 8, !dbg !237
  %v.i6457 = ptrtoint ptr %self56 to i64, !dbg !237
  %call58 = call i64 @local_place(i64 %call52), !dbg !237
  %call59 = call i64 @use_operand(i64 %call44), !dbg !237
  %a.ptr60 = inttoptr i64 %v.i6457 to ptr, !dbg !237
  %a.ptr61 = inttoptr i64 %call58 to ptr, !dbg !237
  %a.ptr62 = inttoptr i64 %call59 to ptr, !dbg !237
  %a.ptr63 = inttoptr i64 %call55 to ptr, !dbg !237
  call void @MirBuilder.emit_assign(ptr %a.ptr60, ptr %a.ptr61, ptr %a.ptr62, ptr %a.ptr63), !dbg !237
  %call64 = call i64 @local_place(i64 %call52), !dbg !227
  ret i64 %call64, !dbg !227
}

declare i64 @AssignHirStmt.__field_get_target(i64)

declare i64 @AssignHirStmt.__field_get_pos(i64)

declare i64 @ReturnHirStmt.__field_get_value(i64)

declare i64 @ReturnHirStmt.__field_get_pos(i64)

declare i64 @LoopHirStmt.__field_get_cond(i64)

define void @MirBuilder.build_while_loop(ptr %0, ptr %1) !dbg !239 {
entry:
  %self = alloca ptr, align 8, !dbg !203
  store ptr %0, ptr %self, align 8, !dbg !203
  %l = alloca ptr, align 8, !dbg !203
  store ptr %1, ptr %l, align 8, !dbg !203
  %self1 = load ptr, ptr %self, align 8, !dbg !245
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !245
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !245
  %call = call i64 @MirBuilder.create_block(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !245
  %cond_bb = alloca i64, align 8, !dbg !245
  store i64 %call, ptr %cond_bb, align 8, !dbg !245
    #dbg_declare(ptr %cond_bb, !241, !DIExpression(), !246)
  %self2 = load ptr, ptr %self, align 8, !dbg !247
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !247
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !247
  %call5 = call i64 @MirBuilder.create_block(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !247
  %body_bb = alloca i64, align 8, !dbg !247
  store i64 %call5, ptr %body_bb, align 8, !dbg !247
    #dbg_declare(ptr %body_bb, !242, !DIExpression(), !248)
  %self6 = load ptr, ptr %self, align 8, !dbg !249
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !249
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !249
  %call9 = call i64 @MirBuilder.create_block(ptr %a.ptr8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !249
  %exit_bb = alloca i64, align 8, !dbg !249
  store i64 %call9, ptr %exit_bb, align 8, !dbg !249
    #dbg_declare(ptr %exit_bb, !243, !DIExpression(), !250)
  %self10 = load ptr, ptr %self, align 8, !dbg !249
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !249
  %a.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !249
  call void @MirBuilder.emit_goto(ptr %a.ptr12, i64 %call), !dbg !249
  %self13 = load ptr, ptr %self, align 8, !dbg !249
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !249
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !249
  call void @MirBuilder.switch_to_block(ptr %a.ptr15, i64 %call), !dbg !249
  %l16 = load i64, ptr %l, align 8, !dbg !249
  %xm.ptr = inttoptr i64 %l16 to ptr, !dbg !249
  %fget = call i64 @LoopHirStmt.__field_get_cond(ptr %xm.ptr), !dbg !249
  %match.res = alloca i64, align 8, !dbg !249
  store i64 0, ptr %match.res, align 8, !dbg !249
  %tag = and i64 %fget, 255, !dbg !249
  %tag.val = call i64 @Option.Some(), !dbg !249
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !249
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !249

match.end:                                        ; preds = %match.arm24, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !251
  %self30 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !251
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !251
  call void @MirBuilder.push_loop(ptr %a.ptr32, i64 %call, i64 %call9), !dbg !251
  %self33 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !251
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !251
  call void @MirBuilder.switch_to_block(ptr %a.ptr35, i64 %call5), !dbg !251
  %self36 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6437 = ptrtoint ptr %self36 to i64, !dbg !251
  %l38 = load i64, ptr %l, align 8, !dbg !251
  %xm.ptr39 = inttoptr i64 %l38 to ptr, !dbg !251
  %fget40 = call i64 @LoopHirStmt.__field_get_body(ptr %xm.ptr39), !dbg !251
  %a.ptr41 = inttoptr i64 %v.i6437 to ptr, !dbg !251
  %a.ptr42 = inttoptr i64 %fget40 to ptr, !dbg !251
  call void @MirBuilder.build_block_stmts(ptr %a.ptr41, ptr %a.ptr42), !dbg !251
  %self43 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !251
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !251
  %call46 = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr45), !dbg !251
  %p.nat = zext i1 %call46 to i64, !dbg !251
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !251
  %not = zext i1 %not.cmp to i64, !dbg !251
  %cond = trunc i64 %not to i1, !dbg !251
  br i1 %cond, label %then, label %else, !dbg !251

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget, 8, !dbg !249
  %self17 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !251
  %call19 = call i64 @MirBuilder.build_expr(i64 %v.i6418, i64 %payload), !dbg !251
  %cond_op = alloca i64, align 8, !dbg !251
  store i64 %call19, ptr %cond_op, align 8, !dbg !251
    #dbg_declare(ptr %cond_op, !244, !DIExpression(), !252)
  %self20 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !251
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !251
  %a.ptr23 = inttoptr i64 %call19 to ptr, !dbg !251
  call void @MirBuilder.emit_branch(ptr %a.ptr22, ptr %a.ptr23, i64 %call5, i64 %call9), !dbg !251
  store i64 0, ptr %match.res, align 8, !dbg !251
  br label %match.end, !dbg !251

match.next:                                       ; preds = %entry
  %tag.val25 = call i64 @Option.None(), !dbg !251
  %match.cmp26 = icmp eq i64 %tag, %tag.val25, !dbg !251
  br i1 %match.cmp26, label %match.arm24, label %match.end, !dbg !251

match.arm24:                                      ; preds = %match.next
  %self27 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !251
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !251
  call void @MirBuilder.emit_goto(ptr %a.ptr29, i64 %call5), !dbg !251
  store i64 0, ptr %match.res, align 8, !dbg !251
  br label %match.end, !dbg !251

then:                                             ; preds = %match.end
  %self47 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6448 = ptrtoint ptr %self47 to i64, !dbg !251
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !251
  call void @MirBuilder.emit_goto(ptr %a.ptr49, i64 %call), !dbg !251
  br label %merge, !dbg !251

else:                                             ; preds = %match.end
  br label %merge, !dbg !251

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !251
  %self50 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6451 = ptrtoint ptr %self50 to i64, !dbg !251
  %a.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !251
  call void @MirBuilder.pop_loop(ptr %a.ptr52), !dbg !251
  %self53 = load ptr, ptr %self, align 8, !dbg !251
  %v.i6454 = ptrtoint ptr %self53 to i64, !dbg !251
  %a.ptr55 = inttoptr i64 %v.i6454 to ptr, !dbg !251
  call void @MirBuilder.switch_to_block(ptr %a.ptr55, i64 %call9), !dbg !251
  ret void, !dbg !251
}

define void @MirBuilder.build_infinite_loop(ptr %0, ptr %1) !dbg !210 {
entry:
  %self = alloca ptr, align 8, !dbg !251
  store ptr %0, ptr %self, align 8, !dbg !251
  %l = alloca ptr, align 8, !dbg !251
  store ptr %1, ptr %l, align 8, !dbg !251
  %self1 = load ptr, ptr %self, align 8, !dbg !253
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !253
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !253
  %call = call i64 @MirBuilder.create_block(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !253
  %body_bb = alloca i64, align 8, !dbg !253
  store i64 %call, ptr %body_bb, align 8, !dbg !253
    #dbg_declare(ptr %body_bb, !212, !DIExpression(), !254)
  %self2 = load ptr, ptr %self, align 8, !dbg !209
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !209
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !209
  %call5 = call i64 @MirBuilder.create_block(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !209
  %exit_bb = alloca i64, align 8, !dbg !209
  store i64 %call5, ptr %exit_bb, align 8, !dbg !209
    #dbg_declare(ptr %exit_bb, !213, !DIExpression(), !255)
  %self6 = load ptr, ptr %self, align 8, !dbg !209
  %v.i647 = ptrtoint ptr %self6 to i64, !dbg !209
  %a.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !209
  call void @MirBuilder.emit_goto(ptr %a.ptr8, i64 %call), !dbg !209
  %self9 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !209
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !209
  call void @MirBuilder.push_loop(ptr %a.ptr11, i64 %call, i64 %call5), !dbg !209
  %self12 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !209
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !209
  call void @MirBuilder.switch_to_block(ptr %a.ptr14, i64 %call), !dbg !209
  %self15 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !209
  %l17 = load i64, ptr %l, align 8, !dbg !209
  %xm.ptr = inttoptr i64 %l17 to ptr, !dbg !209
  %fget = call i64 @LoopHirStmt.__field_get_body(ptr %xm.ptr), !dbg !209
  %a.ptr18 = inttoptr i64 %v.i6416 to ptr, !dbg !209
  %a.ptr19 = inttoptr i64 %fget to ptr, !dbg !209
  call void @MirBuilder.build_block_stmts(ptr %a.ptr18, ptr %a.ptr19), !dbg !209
  %self20 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !209
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !209
  %call23 = call i1 @MirBuilder.current_block_terminated(ptr %a.ptr22), !dbg !209
  %p.nat = zext i1 %call23 to i64, !dbg !209
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !209
  %not = zext i1 %not.cmp to i64, !dbg !209
  %cond = trunc i64 %not to i1, !dbg !209
  br i1 %cond, label %then, label %else, !dbg !209

then:                                             ; preds = %entry
  %self24 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6425 = ptrtoint ptr %self24 to i64, !dbg !209
  %a.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !209
  call void @MirBuilder.emit_goto(ptr %a.ptr26, i64 %call), !dbg !209
  br label %merge, !dbg !209

else:                                             ; preds = %entry
  br label %merge, !dbg !209

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !209
  %self27 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6428 = ptrtoint ptr %self27 to i64, !dbg !209
  %a.ptr29 = inttoptr i64 %v.i6428 to ptr, !dbg !209
  call void @MirBuilder.pop_loop(ptr %a.ptr29), !dbg !209
  %self30 = load ptr, ptr %self, align 8, !dbg !209
  %v.i6431 = ptrtoint ptr %self30 to i64, !dbg !209
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !209
  call void @MirBuilder.switch_to_block(ptr %a.ptr32, i64 %call5), !dbg !209
  ret void, !dbg !209
}

declare i64 @LoopHirStmt.__field_get_body(i64)

declare i64 @HirExpr.Ident()

declare i64 @IdentHirExpr.__field_get_id(i64)

declare i64 @HirExpr.FieldAccess()

define i64 @MirBuilder.build_field_place(ptr %0, ptr %1) !dbg !256 {
entry:
  %self = alloca ptr, align 8, !dbg !227
  store ptr %0, ptr %self, align 8, !dbg !227
  %e = alloca ptr, align 8, !dbg !227
  store ptr %1, ptr %e, align 8, !dbg !227
  %e1 = load ptr, ptr %e, align 8, !dbg !227
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !227
  %match.res = alloca i64, align 8, !dbg !227
  store i64 0, ptr %match.res, align 8, !dbg !227
  %is.null = icmp eq i64 %v.i64, 0, !dbg !227
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !227

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !227
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !227
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !227
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !227
  br label %tag.done, !dbg !227

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !227
  br label %tag.done, !dbg !227

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !227
  %ctor.ptr = call ptr @HirExpr.FieldAccess(), !dbg !227
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !227
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !227
  %ctag = zext i8 %ctag.i8 to i64, !dbg !227
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !227
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !227

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !261
  ret i64 %match.val, !dbg !261

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !227
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !227
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !227
  %self2 = load ptr, ptr %self, align 8, !dbg !262
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !262
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !262
  %fget = call i64 @FieldAccessHirExpr.__field_get_object(ptr %xm.ptr), !dbg !262
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !262
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !262
  %call = call i64 @MirBuilder.build_place(ptr %a.ptr, ptr %a.ptr4), !dbg !262
  %base = alloca i64, align 8, !dbg !262
  store i64 %call, ptr %base, align 8, !dbg !262
    #dbg_declare(ptr %base, !258, !DIExpression(), !263)
  %projs = alloca i64, align 8, !dbg !264
  %call5 = call i64 @List.new(), !dbg !264
  store i64 %call5, ptr %projs, align 8, !dbg !264
    #dbg_declare(ptr %projs, !259, !DIExpression(), !265)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !266
  %xm.ptr6 = inttoptr i64 %payload to ptr, !dbg !266
  %fget7 = call i64 @FieldAccessHirExpr.__field_get_field_index(ptr %xm.ptr6), !dbg !266
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !266
  store i64 %fget7, ptr %field, align 8, !dbg !266
  %xm.ptr8 = inttoptr i64 %payload to ptr, !dbg !266
  %fget9 = call i64 @FieldAccessHirExpr.__field_get_field_name(ptr %xm.ptr8), !dbg !266
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !266
  store i64 %fget9, ptr %field10, align 8, !dbg !266
  %xm.ptr11 = inttoptr i64 %payload to ptr, !dbg !266
  %fget12 = call i64 @FieldAccessHirExpr.__field_get_typ(ptr %xm.ptr11), !dbg !266
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !266
  store i64 %fget12, ptr %field13, align 8, !dbg !266
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !266
  %enum.ptr = call ptr @MirProj.Field(i64 %struct.i64), !dbg !266
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !266
  %fp = alloca i64, align 8, !dbg !266
  store i64 %enum.i64, ptr %fp, align 8, !dbg !266
    #dbg_declare(ptr %fp, !260, !DIExpression(), !267)
  %projs14 = load i64, ptr %projs, align 8, !dbg !266
  %call15 = call i64 @List.push(i64 %projs14, i64 %enum.i64), !dbg !266
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !268
  %s.ptr = inttoptr i64 %call to ptr, !dbg !268
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !268
  %local_id = load i64, ptr %field17, align 8, !dbg !268
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !268
  store i64 %local_id, ptr %field18, align 8, !dbg !268
  %projs19 = load i64, ptr %projs, align 8, !dbg !268
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !268
  store i64 %projs19, ptr %field20, align 8, !dbg !268
  %struct.i6421 = ptrtoint ptr %struct16 to i64, !dbg !268
  ret i64 %struct.i6421, !dbg !268

match.next:                                       ; preds = %tag.done
  br label %match.arm22, !dbg !268

match.arm22:                                      ; preds = %match.next
  %call23 = call i64 @local_place(i64 0), !dbg !261
  ret i64 %call23, !dbg !261
}

declare i64 @HirExpr.Index()

define i64 @MirBuilder.build_index_place(ptr %0, ptr %1) !dbg !269 {
entry:
  %self = alloca ptr, align 8, !dbg !261
  store ptr %0, ptr %self, align 8, !dbg !261
  %e = alloca ptr, align 8, !dbg !261
  store ptr %1, ptr %e, align 8, !dbg !261
  %e1 = load ptr, ptr %e, align 8, !dbg !261
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !261
  %match.res = alloca i64, align 8, !dbg !261
  store i64 0, ptr %match.res, align 8, !dbg !261
  %is.null = icmp eq i64 %v.i64, 0, !dbg !261
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !261

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !261
  %tag.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !261
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !261
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !261
  br label %tag.done, !dbg !261

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !261
  br label %tag.done, !dbg !261

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !261
  %ctor.ptr = call ptr @HirExpr.Index(), !dbg !261
  %ctag.ptr = getelementptr inbounds nuw %HirExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !261
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !261
  %ctag = zext i8 %ctag.i8 to i64, !dbg !261
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !261
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !261

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !277
  ret i64 %match.val, !dbg !277

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !261
  %pay.ptr = getelementptr inbounds nuw %HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !261
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !261
  %self2 = load ptr, ptr %self, align 8, !dbg !278
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !278
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !278
  %fget = call i64 @IndexHirExpr.__field_get_object(ptr %xm.ptr), !dbg !278
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !278
  %a.ptr4 = inttoptr i64 %fget to ptr, !dbg !278
  %call = call i64 @MirBuilder.build_place(ptr %a.ptr, ptr %a.ptr4), !dbg !278
  %base = alloca i64, align 8, !dbg !278
  store i64 %call, ptr %base, align 8, !dbg !278
    #dbg_declare(ptr %base, !271, !DIExpression(), !279)
  %self5 = load ptr, ptr %self, align 8, !dbg !280
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !280
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !280
  %fget8 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr7), !dbg !280
  %call9 = call i64 @MirBuilder.build_expr(i64 %v.i646, i64 %fget8), !dbg !280
  %index_op = alloca i64, align 8, !dbg !280
  store i64 %call9, ptr %index_op, align 8, !dbg !280
    #dbg_declare(ptr %index_op, !272, !DIExpression(), !281)
  %self10 = load ptr, ptr %self, align 8, !dbg !282
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !282
  %xm.ptr12 = inttoptr i64 %payload to ptr, !dbg !282
  %fget13 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr12), !dbg !282
  %call14 = call i64 @hir_expr_type(i64 %fget13), !dbg !282
  %a.ptr15 = inttoptr i64 %v.i6411 to ptr, !dbg !282
  %a.ptr16 = inttoptr i64 %call14 to ptr, !dbg !282
  %call17 = call i64 @MirBuilder.new_temp(ptr %a.ptr15, ptr %a.ptr16), !dbg !282
  %index_local = alloca i64, align 8, !dbg !282
  store i64 %call17, ptr %index_local, align 8, !dbg !282
    #dbg_declare(ptr %index_local, !273, !DIExpression(), !283)
  %xm.ptr18 = inttoptr i64 %payload to ptr, !dbg !284
  %fget19 = call i64 @IndexHirExpr.__field_get_index(ptr %xm.ptr18), !dbg !284
  %call20 = call i64 @hir_expr_pos(i64 %fget19), !dbg !284
  %pos = alloca i64, align 8, !dbg !284
  store i64 %call20, ptr %pos, align 8, !dbg !284
    #dbg_declare(ptr %pos, !274, !DIExpression(), !285)
  %self21 = load ptr, ptr %self, align 8, !dbg !284
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !284
  %call23 = call i64 @local_place(i64 %call17), !dbg !284
  %call24 = call i64 @use_operand(i64 %call9), !dbg !284
  %a.ptr25 = inttoptr i64 %v.i6422 to ptr, !dbg !284
  %a.ptr26 = inttoptr i64 %call23 to ptr, !dbg !284
  %a.ptr27 = inttoptr i64 %call24 to ptr, !dbg !284
  %a.ptr28 = inttoptr i64 %call20 to ptr, !dbg !284
  call void @MirBuilder.emit_assign(ptr %a.ptr25, ptr %a.ptr26, ptr %a.ptr27, ptr %a.ptr28), !dbg !284
  %projs = alloca i64, align 8, !dbg !286
  %call29 = call i64 @List.new(), !dbg !286
  store i64 %call29, ptr %projs, align 8, !dbg !286
    #dbg_declare(ptr %projs, !275, !DIExpression(), !287)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !288
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !288
  store i64 %call17, ptr %field, align 8, !dbg !288
  %xm.ptr30 = inttoptr i64 %payload to ptr, !dbg !288
  %fget31 = call i64 @IndexHirExpr.__field_get_typ(ptr %xm.ptr30), !dbg !288
  %field32 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !288
  store i64 %fget31, ptr %field32, align 8, !dbg !288
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !288
  %enum.ptr = call ptr @MirProj.Index(i64 %struct.i64), !dbg !288
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !288
  %ip = alloca i64, align 8, !dbg !288
  store i64 %enum.i64, ptr %ip, align 8, !dbg !288
    #dbg_declare(ptr %ip, !276, !DIExpression(), !289)
  %projs33 = load i64, ptr %projs, align 8, !dbg !288
  %call34 = call i64 @List.push(i64 %projs33, i64 %enum.i64), !dbg !288
  %struct35 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !290
  %s.ptr = inttoptr i64 %call to ptr, !dbg !290
  %field36 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !290
  %local_id = load i64, ptr %field36, align 8, !dbg !290
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 0, !dbg !290
  store i64 %local_id, ptr %field37, align 8, !dbg !290
  %projs38 = load i64, ptr %projs, align 8, !dbg !290
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct35, i32 0, i32 1, !dbg !290
  store i64 %projs38, ptr %field39, align 8, !dbg !290
  %struct.i6440 = ptrtoint ptr %struct35 to i64, !dbg !290
  ret i64 %struct.i6440, !dbg !290

match.next:                                       ; preds = %tag.done
  br label %match.arm41, !dbg !290

match.arm41:                                      ; preds = %match.next
  %call42 = call i64 @local_place(i64 0), !dbg !277
  ret i64 %call42, !dbg !277
}

declare i64 @hir_expr_type(i64)

declare i64 @FieldAccessHirExpr.__field_get_object(i64)

declare i64 @MirProj.Field(i64)

declare i64 @FieldAccessHirExpr.__field_get_field_index(i64)

declare i64 @FieldAccessHirExpr.__field_get_field_name(i64)

declare i64 @FieldAccessHirExpr.__field_get_typ(i64)

declare i64 @IndexHirExpr.__field_get_object(i64)

declare i64 @IndexHirExpr.__field_get_index(i64)

declare i64 @MirProj.Index(i64)

declare i64 @IndexHirExpr.__field_get_typ(i64)

define internal void @_run_and_store(ptr %0, ptr %1) !dbg !291 {
entry:
  %mb = alloca ptr, align 8, !dbg !277
  store ptr %0, ptr %mb, align 8, !dbg !277
  %f = alloca ptr, align 8, !dbg !277
  store ptr %1, ptr %f, align 8, !dbg !277
  %mb1 = load ptr, ptr %mb, align 8, !dbg !295
  %v.i64 = ptrtoint ptr %mb1 to i64, !dbg !295
  %f2 = load i64, ptr %f, align 8, !dbg !295
  %xm.ptr = inttoptr i64 %f2 to ptr, !dbg !295
  %fget = call i64 @FnHirDecl.__field_get_ret_type(ptr %xm.ptr), !dbg !295
  %etag = call i64 @MirLocalKind.Temporary(), !dbg !295
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !295
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !295
  %a.ptr4 = inttoptr i64 %etag to ptr, !dbg !295
  %call = call i64 @MirBuilder.new_named_local(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), ptr %a.ptr3, ptr %a.ptr4), !dbg !295
  %ret_id = alloca i64, align 8, !dbg !295
  store i64 %call, ptr %ret_id, align 8, !dbg !295
    #dbg_declare(ptr %ret_id, !293, !DIExpression(), !296)
  %mb5 = load ptr, ptr %mb, align 8, !dbg !297
  %v.i646 = ptrtoint ptr %mb5 to i64, !dbg !297
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !297
  %call8 = call i64 @MirBuilder.create_block(ptr %a.ptr7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !297
  %entry9 = alloca i64, align 8, !dbg !297
  store i64 %call8, ptr %entry9, align 8, !dbg !297
    #dbg_declare(ptr %entry9, !294, !DIExpression(), !298)
  %mb10 = load ptr, ptr %mb, align 8, !dbg !297
  %v.i6411 = ptrtoint ptr %mb10 to i64, !dbg !297
  %f12 = load i64, ptr %f, align 8, !dbg !297
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !297
  %a.ptr14 = inttoptr i64 %f12 to ptr, !dbg !297
  call void @MirBuilder.run(ptr %a.ptr13, ptr %a.ptr14), !dbg !297
  %mb15 = load ptr, ptr %mb, align 8, !dbg !299
  %v.i6416 = ptrtoint ptr %mb15 to i64, !dbg !299
  %s.ptr = inttoptr i64 %v.i6416 to ptr, !dbg !299
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !299
  %name = load i64, ptr %field, align 8, !dbg !299
  store i64 %name, ptr @_mir_fn_name, align 8, !dbg !299
  %mb17 = load ptr, ptr %mb, align 8, !dbg !300
  %v.i6418 = ptrtoint ptr %mb17 to i64, !dbg !300
  %a.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !300
  %call20 = call i64 @MirBuilder.get_block_count(ptr %a.ptr19), !dbg !300
  store i64 %call20, ptr @_mir_blocks, align 8, !dbg !300
  %mb21 = load ptr, ptr %mb, align 8, !dbg !301
  %v.i6422 = ptrtoint ptr %mb21 to i64, !dbg !301
  %a.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !301
  %call24 = call i64 @MirBuilder.get_local_count(ptr %a.ptr23), !dbg !301
  store i64 %call24, ptr @_mir_locals, align 8, !dbg !301
  %mb25 = load ptr, ptr %mb, align 8, !dbg !302
  %v.i6426 = ptrtoint ptr %mb25 to i64, !dbg !302
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !302
  %call28 = call i64 @MirBuilder.get_stmt_count(ptr %a.ptr27), !dbg !302
  store i64 %call28, ptr @_mir_stmts, align 8, !dbg !302
  %mb29 = load ptr, ptr %mb, align 8, !dbg !303
  %v.i6430 = ptrtoint ptr %mb29 to i64, !dbg !303
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !303
  %call32 = call i64 @MirBuilder.get_param_count(ptr %a.ptr31), !dbg !303
  store i64 %call32, ptr @_mir_params, align 8, !dbg !303
  ret void, !dbg !303
}

declare i64 @FnHirDecl.__field_get_ret_type(i64)

define void @mir_build(ptr %0) !dbg !304 {
entry:
  %f = alloca ptr, align 8, !dbg !303
  store ptr %0, ptr %f, align 8, !dbg !303
  %mb = alloca ptr, align 8, !dbg !307
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !307
  %f1 = load i64, ptr %f, align 8, !dbg !307
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !307
  %fget = call i64 @FnHirDecl.__field_get_name(ptr %xm.ptr), !dbg !307
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !307
  store i64 %fget, ptr %field, align 8, !dbg !307
  %f2 = load i64, ptr %f, align 8, !dbg !307
  %xm.ptr3 = inttoptr i64 %f2 to ptr, !dbg !307
  %fget4 = call i64 @FnHirDecl.__field_get_ret_type(ptr %xm.ptr3), !dbg !307
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !307
  store i64 %fget4, ptr %field5, align 8, !dbg !307
  %call = call i64 @List.new(), !dbg !307
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !307
  store i64 %call, ptr %field6, align 8, !dbg !307
  %call7 = call i64 @List.new(), !dbg !307
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !307
  store i64 %call7, ptr %field8, align 8, !dbg !307
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !307
  store i64 0, ptr %field9, align 8, !dbg !307
  %call10 = call i64 @List.new(), !dbg !307
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !307
  store i64 %call10, ptr %field11, align 8, !dbg !307
  %call12 = call i64 @List.new(), !dbg !307
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !307
  store i64 %call12, ptr %field13, align 8, !dbg !307
  %call14 = call i64 @List.new(), !dbg !307
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !307
  store i64 %call14, ptr %field15, align 8, !dbg !307
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !307
  store i64 0, ptr %field16, align 8, !dbg !307
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !307
  store i64 0, ptr %field17, align 8, !dbg !307
  %call18 = call i64 @List.new(), !dbg !307
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !307
  store i64 %call18, ptr %field19, align 8, !dbg !307
  %call20 = call i64 @List.new(), !dbg !307
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !307
  store i64 %call20, ptr %field21, align 8, !dbg !307
  %call22 = call i64 @List.new(), !dbg !307
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !307
  store i64 %call22, ptr %field23, align 8, !dbg !307
  %call24 = call i64 @List.new(), !dbg !307
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !307
  store i64 %call24, ptr %field25, align 8, !dbg !307
  %call26 = call i64 @List.new(), !dbg !307
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !307
  store i64 %call26, ptr %field27, align 8, !dbg !307
  %call28 = call i64 @List.new(), !dbg !307
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !307
  store i64 %call28, ptr %field29, align 8, !dbg !307
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !307
  store i64 %struct.i64, ptr %mb, align 8, !dbg !307
    #dbg_declare(ptr %mb, !306, !DIExpression(), !308)
  %mb30 = load ptr, ptr %mb, align 8, !dbg !307
  %v.i64 = ptrtoint ptr %mb30 to i64, !dbg !307
  %f31 = load i64, ptr %f, align 8, !dbg !307
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !307
  %a.ptr32 = inttoptr i64 %f31 to ptr, !dbg !307
  call void @_run_and_store(ptr %a.ptr, ptr %a.ptr32), !dbg !307
  ret void, !dbg !307
}

declare i64 @FnHirDecl.__field_get_name(i64)

define void @mir_build_and_cfg(ptr %0) !dbg !309 {
entry:
  %f = alloca ptr, align 8, !dbg !307
  store ptr %0, ptr %f, align 8, !dbg !307
  %mb = alloca ptr, align 8, !dbg !327
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !327
  %f1 = load i64, ptr %f, align 8, !dbg !327
  %xm.ptr = inttoptr i64 %f1 to ptr, !dbg !327
  %fget = call i64 @FnHirDecl.__field_get_name(ptr %xm.ptr), !dbg !327
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !327
  store i64 %fget, ptr %field, align 8, !dbg !327
  %f2 = load i64, ptr %f, align 8, !dbg !327
  %xm.ptr3 = inttoptr i64 %f2 to ptr, !dbg !327
  %fget4 = call i64 @FnHirDecl.__field_get_ret_type(ptr %xm.ptr3), !dbg !327
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !327
  store i64 %fget4, ptr %field5, align 8, !dbg !327
  %call = call i64 @List.new(), !dbg !327
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !327
  store i64 %call, ptr %field6, align 8, !dbg !327
  %call7 = call i64 @List.new(), !dbg !327
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !327
  store i64 %call7, ptr %field8, align 8, !dbg !327
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !327
  store i64 0, ptr %field9, align 8, !dbg !327
  %call10 = call i64 @List.new(), !dbg !327
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !327
  store i64 %call10, ptr %field11, align 8, !dbg !327
  %call12 = call i64 @List.new(), !dbg !327
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !327
  store i64 %call12, ptr %field13, align 8, !dbg !327
  %call14 = call i64 @List.new(), !dbg !327
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !327
  store i64 %call14, ptr %field15, align 8, !dbg !327
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !327
  store i64 0, ptr %field16, align 8, !dbg !327
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !327
  store i64 0, ptr %field17, align 8, !dbg !327
  %call18 = call i64 @List.new(), !dbg !327
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !327
  store i64 %call18, ptr %field19, align 8, !dbg !327
  %call20 = call i64 @List.new(), !dbg !327
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !327
  store i64 %call20, ptr %field21, align 8, !dbg !327
  %call22 = call i64 @List.new(), !dbg !327
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !327
  store i64 %call22, ptr %field23, align 8, !dbg !327
  %call24 = call i64 @List.new(), !dbg !327
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !327
  store i64 %call24, ptr %field25, align 8, !dbg !327
  %call26 = call i64 @List.new(), !dbg !327
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !327
  store i64 %call26, ptr %field27, align 8, !dbg !327
  %call28 = call i64 @List.new(), !dbg !327
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !327
  store i64 %call28, ptr %field29, align 8, !dbg !327
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !327
  store i64 %struct.i64, ptr %mb, align 8, !dbg !327
    #dbg_declare(ptr %mb, !311, !DIExpression(), !328)
  %mb30 = load ptr, ptr %mb, align 8, !dbg !327
  %v.i64 = ptrtoint ptr %mb30 to i64, !dbg !327
  %f31 = load i64, ptr %f, align 8, !dbg !327
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !327
  %a.ptr32 = inttoptr i64 %f31 to ptr, !dbg !327
  call void @_run_and_store(ptr %a.ptr, ptr %a.ptr32), !dbg !327
  %succ_offsets = alloca i64, align 8, !dbg !329
  %call33 = call i64 @List.new(), !dbg !329
  store i64 %call33, ptr %succ_offsets, align 8, !dbg !329
    #dbg_declare(ptr %succ_offsets, !312, !DIExpression(), !330)
  %succ_counts = alloca i64, align 8, !dbg !331
  %call34 = call i64 @List.new(), !dbg !331
  store i64 %call34, ptr %succ_counts, align 8, !dbg !331
    #dbg_declare(ptr %succ_counts, !313, !DIExpression(), !332)
  %succ_ids = alloca i64, align 8, !dbg !333
  %call35 = call i64 @List.new(), !dbg !333
  store i64 %call35, ptr %succ_ids, align 8, !dbg !333
    #dbg_declare(ptr %succ_ids, !314, !DIExpression(), !334)
  %mb36 = load ptr, ptr %mb, align 8, !dbg !335
  %v.i6437 = ptrtoint ptr %mb36 to i64, !dbg !335
  %s.ptr = inttoptr i64 %v.i6437 to ptr, !dbg !335
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !335
  %next_block_id = load i64, ptr %field38, align 8, !dbg !335
  %bid = alloca i64, align 8, !dbg !335
  store i64 0, ptr %bid, align 8, !dbg !335
  br label %for.cond, !dbg !335

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !335
  %cmp = icmp slt i64 %i, %next_block_id, !dbg !335
  br i1 %cmp, label %for.body, label %for.end, !dbg !335

for.body:                                         ; preds = %for.cond
  %succ_ids39 = load i64, ptr %succ_ids, align 8, !dbg !336
  %call40 = call i64 @List.len(i64 %succ_ids39), !dbg !336
  %offset = alloca i64, align 8, !dbg !336
  store i64 %call40, ptr %offset, align 8, !dbg !336
    #dbg_declare(ptr %offset, !315, !DIExpression(), !337)
  %succ_offsets41 = load i64, ptr %succ_offsets, align 8, !dbg !336
  %call42 = call i64 @List.push(i64 %succ_offsets41, i64 %call40), !dbg !336
  %mb43 = load ptr, ptr %mb, align 8, !dbg !338
  %v.i6444 = ptrtoint ptr %mb43 to i64, !dbg !338
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !338
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 6, !dbg !338
  %block_terminators = load i64, ptr %field46, align 8, !dbg !338
  %bid47 = load i64, ptr %bid, align 8, !dbg !338
  %idx = call i64 @List.__index(i64 %block_terminators, i64 %bid47), !dbg !338
  %term = alloca i64, align 8, !dbg !338
  store i64 %idx, ptr %term, align 8, !dbg !338
    #dbg_declare(ptr %term, !316, !DIExpression(), !339)
  %count = alloca i64, align 8, !dbg !340
  store i64 0, ptr %count, align 8, !dbg !340
    #dbg_declare(ptr %count, !317, !DIExpression(), !341)
  %match.res = alloca i64, align 8, !dbg !340
  store i64 0, ptr %match.res, align 8, !dbg !340
  %is.null = icmp eq i64 %idx, 0, !dbg !340
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !340

for.inc:                                          ; preds = %match.end
  %i.cur119 = load i64, ptr %bid, align 8, !dbg !342
  %i.next120 = add i64 %i.cur119, 1, !dbg !342
  store i64 %i.next120, ptr %bid, align 8, !dbg !342
  br label %for.cond, !dbg !342

for.end:                                          ; preds = %for.cond
  %reachable = alloca i64, align 8, !dbg !343
  %call121 = call i64 @List.new(), !dbg !343
  store i64 %call121, ptr %reachable, align 8, !dbg !343
    #dbg_declare(ptr %reachable, !318, !DIExpression(), !344)
  %rpo_order = alloca i64, align 8, !dbg !345
  %call122 = call i64 @List.new(), !dbg !345
  store i64 %call122, ptr %rpo_order, align 8, !dbg !345
    #dbg_declare(ptr %rpo_order, !319, !DIExpression(), !346)
  %succ_offsets123 = load i64, ptr %succ_offsets, align 8, !dbg !345
  %succ_counts124 = load i64, ptr %succ_counts, align 8, !dbg !345
  %succ_ids125 = load i64, ptr %succ_ids, align 8, !dbg !345
  %mb126 = load ptr, ptr %mb, align 8, !dbg !345
  %v.i64127 = ptrtoint ptr %mb126 to i64, !dbg !345
  %s.ptr128 = inttoptr i64 %v.i64127 to ptr, !dbg !345
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 8, !dbg !345
  %next_block_id130 = load i64, ptr %field129, align 8, !dbg !345
  %reachable131 = load i64, ptr %reachable, align 8, !dbg !345
  %rpo_order132 = load i64, ptr %rpo_order, align 8, !dbg !345
  %call133 = call i64 @cfg_analyze_full(i64 %succ_offsets123, i64 %succ_counts124, i64 %succ_ids125, i64 %next_block_id130, i64 %reachable131, i64 %rpo_order132), !dbg !345
  %local_names = alloca i64, align 8, !dbg !347
  %call134 = call i64 @List.new(), !dbg !347
  store i64 %call134, ptr %local_names, align 8, !dbg !347
    #dbg_declare(ptr %local_names, !320, !DIExpression(), !348)
  %mb135 = load ptr, ptr %mb, align 8, !dbg !349
  %v.i64136 = ptrtoint ptr %mb135 to i64, !dbg !349
  %s.ptr137 = inttoptr i64 %v.i64136 to ptr, !dbg !349
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 4, !dbg !349
  %next_local_id = load i64, ptr %field138, align 8, !dbg !349
  %lid = alloca i64, align 8, !dbg !349
  store i64 0, ptr %lid, align 8, !dbg !349
  br label %for.cond139, !dbg !349

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !340
  %tag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr, i32 0, i32 0, !dbg !340
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !340
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !340
  br label %tag.done, !dbg !340

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !340
  br label %tag.done, !dbg !340

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !340
  %ctor.ptr = call ptr @MirTermKind.Goto(), !dbg !340
  %ctag.ptr = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr, i32 0, i32 0, !dbg !340
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !340
  %ctag = zext i8 %ctag.i8 to i64, !dbg !340
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !340
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !340

match.end:                                        ; preds = %match.arm110, %match.next86, %for.end100, %match.arm70, %match.arm52, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !342
  %succ_counts116 = load i64, ptr %succ_counts, align 8, !dbg !342
  %count117 = load i64, ptr %count, align 8, !dbg !342
  %call118 = call i64 @List.push(i64 %succ_counts116, i64 %count117), !dbg !342
  br label %for.inc, !dbg !342

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !340
  %pay.ptr = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr2, i32 0, i32 1, !dbg !340
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !340
  %succ_ids48 = load i64, ptr %succ_ids, align 8, !dbg !340
  %s.ptr49 = inttoptr i64 %payload to ptr, !dbg !340
  %field50 = getelementptr inbounds nuw { i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !340
  %target = load i64, ptr %field50, align 8, !dbg !340
  %call51 = call i64 @List.push(i64 %succ_ids48, i64 %target), !dbg !340
  store i64 1, ptr %count, align 8, !dbg !350
  store i64 1, ptr %match.res, align 8, !dbg !350
  br label %match.end, !dbg !350

match.next:                                       ; preds = %tag.done
  %ctor.ptr53 = call ptr @MirTermKind.Branch(), !dbg !350
  %ctag.ptr54 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr53, i32 0, i32 0, !dbg !350
  %ctag.i855 = load i8, ptr %ctag.ptr54, align 1, !dbg !350
  %ctag56 = zext i8 %ctag.i855 to i64, !dbg !350
  %match.cmp57 = icmp eq i64 %tag, %ctag56, !dbg !350
  br i1 %match.cmp57, label %match.arm52, label %match.next58, !dbg !350

match.arm52:                                      ; preds = %match.next
  %subj.ptr259 = inttoptr i64 %idx to ptr, !dbg !350
  %pay.ptr60 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr259, i32 0, i32 1, !dbg !350
  %payload61 = load i64, ptr %pay.ptr60, align 8, !dbg !350
  %succ_ids62 = load i64, ptr %succ_ids, align 8, !dbg !350
  %s.ptr63 = inttoptr i64 %payload61 to ptr, !dbg !350
  %field64 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 1, !dbg !350
  %then_block = load i64, ptr %field64, align 8, !dbg !350
  %call65 = call i64 @List.push(i64 %succ_ids62, i64 %then_block), !dbg !350
  %succ_ids66 = load i64, ptr %succ_ids, align 8, !dbg !350
  %s.ptr67 = inttoptr i64 %payload61 to ptr, !dbg !350
  %field68 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 2, !dbg !350
  %else_block = load i64, ptr %field68, align 8, !dbg !350
  %call69 = call i64 @List.push(i64 %succ_ids66, i64 %else_block), !dbg !350
  store i64 2, ptr %count, align 8, !dbg !351
  store i64 2, ptr %match.res, align 8, !dbg !351
  br label %match.end, !dbg !351

match.next58:                                     ; preds = %match.next
  %ctor.ptr71 = call ptr @MirTermKind.Return(), !dbg !351
  %ctag.ptr72 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr71, i32 0, i32 0, !dbg !351
  %ctag.i873 = load i8, ptr %ctag.ptr72, align 1, !dbg !351
  %ctag74 = zext i8 %ctag.i873 to i64, !dbg !351
  %match.cmp75 = icmp eq i64 %tag, %ctag74, !dbg !351
  br i1 %match.cmp75, label %match.arm70, label %match.next76, !dbg !351

match.arm70:                                      ; preds = %match.next58
  %subj.ptr277 = inttoptr i64 %idx to ptr, !dbg !351
  %pay.ptr78 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr277, i32 0, i32 1, !dbg !351
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !351
  store i64 0, ptr %count, align 8, !dbg !352
  store i64 0, ptr %match.res, align 8, !dbg !352
  br label %match.end, !dbg !352

match.next76:                                     ; preds = %match.next58
  %ctor.ptr81 = call ptr @MirTermKind.Switch(), !dbg !352
  %ctag.ptr82 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr81, i32 0, i32 0, !dbg !352
  %ctag.i883 = load i8, ptr %ctag.ptr82, align 1, !dbg !352
  %ctag84 = zext i8 %ctag.i883 to i64, !dbg !352
  %match.cmp85 = icmp eq i64 %tag, %ctag84, !dbg !352
  br i1 %match.cmp85, label %match.arm80, label %match.next86, !dbg !352

match.arm80:                                      ; preds = %match.next76
  %subj.ptr287 = inttoptr i64 %idx to ptr, !dbg !352
  %pay.ptr88 = getelementptr inbounds nuw %MirTermKind, ptr %subj.ptr287, i32 0, i32 1, !dbg !352
  %payload89 = load i64, ptr %pay.ptr88, align 8, !dbg !352
  %succ_ids90 = load i64, ptr %succ_ids, align 8, !dbg !352
  %xm.ptr91 = inttoptr i64 %payload89 to ptr, !dbg !352
  %fget92 = call i64 @SwitchMirTermKind.__field_get_otherwise(ptr %xm.ptr91), !dbg !352
  %call93 = call i64 @List.push(i64 %succ_ids90, i64 %fget92), !dbg !352
  store i64 1, ptr %count, align 8, !dbg !353
  %xm.ptr94 = inttoptr i64 %payload89 to ptr, !dbg !354
  %fget95 = call i64 @SwitchMirTermKind.__field_get_targets(ptr %xm.ptr94), !dbg !354
  %call96 = call i64 @List.len(i64 %fget95), !dbg !354
  %si = alloca i64, align 8, !dbg !354
  store i64 0, ptr %si, align 8, !dbg !354
  br label %for.cond97, !dbg !354

match.next86:                                     ; preds = %match.next76
  %ctor.ptr111 = call ptr @MirTermKind.Unreachable(), !dbg !355
  %ctag.ptr112 = getelementptr inbounds nuw %MirTermKind, ptr %ctor.ptr111, i32 0, i32 0, !dbg !355
  %ctag.i8113 = load i8, ptr %ctag.ptr112, align 1, !dbg !355
  %ctag114 = zext i8 %ctag.i8113 to i64, !dbg !355
  %match.cmp115 = icmp eq i64 %tag, %ctag114, !dbg !355
  br i1 %match.cmp115, label %match.arm110, label %match.end, !dbg !355

for.cond97:                                       ; preds = %for.inc99, %match.arm80
  %i101 = load i64, ptr %si, align 8, !dbg !354
  %cmp102 = icmp slt i64 %i101, %call96, !dbg !354
  br i1 %cmp102, label %for.body98, label %for.end100, !dbg !354

for.body98:                                       ; preds = %for.cond97
  %succ_ids103 = load i64, ptr %succ_ids, align 8, !dbg !354
  %xm.ptr104 = inttoptr i64 %payload89 to ptr, !dbg !354
  %fget105 = call i64 @SwitchMirTermKind.__field_get_targets(ptr %xm.ptr104), !dbg !354
  %si106 = load i64, ptr %si, align 8, !dbg !354
  %idx107 = call i64 @List.__index(i64 %fget105, i64 %si106), !dbg !354
  %call108 = call i64 @List.push(i64 %succ_ids103, i64 %idx107), !dbg !354
  %count109 = load i64, ptr %count, align 8, !dbg !355
  %add = add i64 %count109, 1, !dbg !355
  store i64 %add, ptr %count, align 8, !dbg !355
  br label %for.inc99, !dbg !355

for.inc99:                                        ; preds = %for.body98
  %i.cur = load i64, ptr %si, align 8, !dbg !355
  %i.next = add i64 %i.cur, 1, !dbg !355
  store i64 %i.next, ptr %si, align 8, !dbg !355
  br label %for.cond97, !dbg !355

for.end100:                                       ; preds = %for.cond97
  br label %match.end, !dbg !355

match.arm110:                                     ; preds = %match.next86
  store i64 0, ptr %count, align 8, !dbg !342
  store i64 0, ptr %match.res, align 8, !dbg !342
  br label %match.end, !dbg !342

for.cond139:                                      ; preds = %for.inc141, %for.end
  %i143 = load i64, ptr %lid, align 8, !dbg !349
  %cmp144 = icmp slt i64 %i143, %next_local_id, !dbg !349
  br i1 %cmp144, label %for.body140, label %for.end142, !dbg !349

for.body140:                                      ; preds = %for.cond139
  %lid145 = load i64, ptr %lid, align 8, !dbg !349
  %mb146 = load ptr, ptr %mb, align 8, !dbg !349
  %v.i64147 = ptrtoint ptr %mb146 to i64, !dbg !349
  %s.ptr148 = inttoptr i64 %v.i64147 to ptr, !dbg !349
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 2, !dbg !349
  %locals = load i64, ptr %field149, align 8, !dbg !349
  %call150 = call i64 @List.len(i64 %locals), !dbg !349
  %lt = icmp slt i64 %lid145, %call150, !dbg !349
  %lt.i64 = zext i1 %lt to i64, !dbg !349
  %cond = trunc i64 %lt.i64 to i1, !dbg !349
  br i1 %cond, label %then, label %else, !dbg !349

for.inc141:                                       ; preds = %merge
  %i.cur164 = load i64, ptr %lid, align 8, !dbg !349
  %i.next165 = add i64 %i.cur164, 1, !dbg !349
  store i64 %i.next165, ptr %lid, align 8, !dbg !349
  br label %for.cond139, !dbg !349

for.end142:                                       ; preds = %for.cond139
  %mb166 = load ptr, ptr %mb, align 8, !dbg !356
  %v.i64167 = ptrtoint ptr %mb166 to i64, !dbg !356
  %a.ptr168 = inttoptr i64 %v.i64167 to ptr, !dbg !356
  %call169 = call i64 @MirBuilder.finish(ptr %a.ptr168), !dbg !356
  %mir_body = alloca i64, align 8, !dbg !356
  store i64 %call169, ptr %mir_body, align 8, !dbg !356
    #dbg_declare(ptr %mir_body, !321, !DIExpression(), !357)
  %call170 = call i64 @analyze_cfg(i64 %call169), !dbg !358
  %cfg_info = alloca i64, align 8, !dbg !358
  store i64 %call170, ptr %cfg_info, align 8, !dbg !358
    #dbg_declare(ptr %cfg_info, !322, !DIExpression(), !359)
  %call171 = call i64 @check_borrows(i64 %call169, i64 %call170), !dbg !360
  %borrow_result = alloca i64, align 8, !dbg !360
  store i64 %call171, ptr %borrow_result, align 8, !dbg !360
    #dbg_declare(ptr %borrow_result, !323, !DIExpression(), !361)
  %call172 = call i64 @check_lifetimes(i64 %call169, i64 %call170), !dbg !362
  %lifetime_result = alloca i64, align 8, !dbg !362
  store i64 %call172, ptr %lifetime_result, align 8, !dbg !362
    #dbg_declare(ptr %lifetime_result, !324, !DIExpression(), !363)
  %call173 = call i64 @analyze_escapes(i64 %call169, i64 %call170, i64 %call172), !dbg !364
  %escape_result = alloca i64, align 8, !dbg !364
  store i64 %call173, ptr %escape_result, align 8, !dbg !364
    #dbg_declare(ptr %escape_result, !325, !DIExpression(), !365)
  %call174 = call i64 @borrow_error_count(i64 %call171), !dbg !366
  store i64 %call174, ptr @_struct_borrow_errors, align 8, !dbg !366
  %call175 = call i64 @lifetime_error_count(i64 %call172), !dbg !367
  store i64 %call175, ptr @_struct_lifetime_errors, align 8, !dbg !367
  %call176 = call i64 @escape_error_count(i64 %call173), !dbg !368
  store i64 %call176, ptr @_struct_escape_errors, align 8, !dbg !368
  %call177 = call i64 @run_dce(i64 %call169, i64 %call170), !dbg !369
  %dce_result = alloca i64, align 8, !dbg !369
  store i64 %call177, ptr %dce_result, align 8, !dbg !369
    #dbg_declare(ptr %dce_result, !326, !DIExpression(), !370)
  %call178 = call i64 @dce_blocks_removed(i64 %call177), !dbg !371
  store i64 %call178, ptr @_struct_dce_blocks, align 8, !dbg !371
  %call179 = call i64 @dce_stmts_removed(i64 %call177), !dbg !372
  store i64 %call179, ptr @_struct_dce_stmts, align 8, !dbg !372
  %mb180 = load ptr, ptr %mb, align 8, !dbg !372
  %v.i64181 = ptrtoint ptr %mb180 to i64, !dbg !372
  %s.ptr182 = inttoptr i64 %v.i64181 to ptr, !dbg !372
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 10, !dbg !372
  %all_stmts = load i64, ptr %field183, align 8, !dbg !372
  %mb184 = load ptr, ptr %mb, align 8, !dbg !372
  %v.i64185 = ptrtoint ptr %mb184 to i64, !dbg !372
  %s.ptr186 = inttoptr i64 %v.i64185 to ptr, !dbg !372
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 11, !dbg !372
  %stmt_block_ids = load i64, ptr %field187, align 8, !dbg !372
  %mb188 = load ptr, ptr %mb, align 8, !dbg !372
  %v.i64189 = ptrtoint ptr %mb188 to i64, !dbg !372
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !372
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 6, !dbg !372
  %block_terminators192 = load i64, ptr %field191, align 8, !dbg !372
  %mb193 = load ptr, ptr %mb, align 8, !dbg !372
  %v.i64194 = ptrtoint ptr %mb193 to i64, !dbg !372
  %s.ptr195 = inttoptr i64 %v.i64194 to ptr, !dbg !372
  %field196 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr195, i32 0, i32 8, !dbg !372
  %next_block_id197 = load i64, ptr %field196, align 8, !dbg !372
  %mb198 = load ptr, ptr %mb, align 8, !dbg !372
  %v.i64199 = ptrtoint ptr %mb198 to i64, !dbg !372
  %s.ptr200 = inttoptr i64 %v.i64199 to ptr, !dbg !372
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr200, i32 0, i32 4, !dbg !372
  %next_local_id202 = load i64, ptr %field201, align 8, !dbg !372
  %succ_offsets203 = load i64, ptr %succ_offsets, align 8, !dbg !372
  %succ_counts204 = load i64, ptr %succ_counts, align 8, !dbg !372
  %succ_ids205 = load i64, ptr %succ_ids, align 8, !dbg !372
  %reachable206 = load i64, ptr %reachable, align 8, !dbg !372
  %rpo_order207 = load i64, ptr %rpo_order, align 8, !dbg !372
  %mb208 = load ptr, ptr %mb, align 8, !dbg !372
  %v.i64209 = ptrtoint ptr %mb208 to i64, !dbg !372
  %s.ptr210 = inttoptr i64 %v.i64209 to ptr, !dbg !372
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 0, !dbg !372
  %name = load i64, ptr %field211, align 8, !dbg !372
  %local_names212 = load i64, ptr %local_names, align 8, !dbg !372
  %call213 = call i64 @mir_run_passes_with_data(i64 %all_stmts, i64 %stmt_block_ids, i64 %block_terminators192, i64 %next_block_id197, i64 %next_local_id202, i64 %succ_offsets203, i64 %succ_counts204, i64 %succ_ids205, i64 %reachable206, i64 %rpo_order207, i64 %name, i64 %local_names212), !dbg !372
  ret void, !dbg !372

then:                                             ; preds = %for.body140
  %local_names151 = load i64, ptr %local_names, align 8, !dbg !349
  %mb152 = load ptr, ptr %mb, align 8, !dbg !349
  %v.i64153 = ptrtoint ptr %mb152 to i64, !dbg !349
  %s.ptr154 = inttoptr i64 %v.i64153 to ptr, !dbg !349
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 2, !dbg !349
  %locals156 = load i64, ptr %field155, align 8, !dbg !349
  %lid157 = load i64, ptr %lid, align 8, !dbg !349
  %idx158 = call i64 @List.__index(i64 %locals156, i64 %lid157), !dbg !349
  %a.ptr159 = inttoptr i64 %idx158 to ptr, !dbg !349
  %call160 = call ptr @_get_local_name(ptr %a.ptr159), !dbg !349
  %r.nat = ptrtoint ptr %call160 to i64, !dbg !349
  %call161 = call i64 @List.push(i64 %local_names151, i64 %r.nat), !dbg !349
  br label %merge, !dbg !349

else:                                             ; preds = %for.body140
  %local_names162 = load i64, ptr %local_names, align 8, !dbg !349
  %call163 = call i64 @List.push(i64 %local_names162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !349
  br label %merge, !dbg !349

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call161, %then ], [ %call163, %else ], !dbg !349
  br label %for.inc141, !dbg !349
}

declare i64 @MirTermKind.Switch()

declare i64 @SwitchMirTermKind.__field_get_otherwise(i64)

declare i64 @SwitchMirTermKind.__field_get_targets(i64)

declare i64 @cfg_analyze_full(i64, i64, i64, i64, i64, i64)

define internal ptr @_get_local_name(i64 %0) !dbg !373 {
entry:
  %local = alloca i64, align 8, !dbg !374
  store i64 %0, ptr %local, align 8, !dbg !374
  %local1 = load i64, ptr %local, align 8, !dbg !376
  %xm.ptr = inttoptr i64 %local1 to ptr, !dbg !376
  %fget = call i64 @MirLocal.__field_get_name(ptr %xm.ptr), !dbg !376
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !376
  ret ptr %ret.ptr, !dbg !376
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

define ptr @mir_result_fn_name() !dbg !377 {
entry:
  %_mir_fn_name = load i64, ptr @_mir_fn_name, align 8, !dbg !378
  %ret.ptr = inttoptr i64 %_mir_fn_name to ptr, !dbg !378
  ret ptr %ret.ptr, !dbg !378
}

define i64 @mir_result_blocks() !dbg !379 {
entry:
  %_mir_blocks = load i64, ptr @_mir_blocks, align 8, !dbg !380
  ret i64 %_mir_blocks, !dbg !380
}

define i64 @mir_result_locals() !dbg !381 {
entry:
  %_mir_locals = load i64, ptr @_mir_locals, align 8, !dbg !382
  ret i64 %_mir_locals, !dbg !382
}

define i64 @mir_result_stmts() !dbg !383 {
entry:
  %_mir_stmts = load i64, ptr @_mir_stmts, align 8, !dbg !384
  ret i64 %_mir_stmts, !dbg !384
}

define i64 @mir_result_params() !dbg !385 {
entry:
  %_mir_params = load i64, ptr @_mir_params, align 8, !dbg !386
  ret i64 %_mir_params, !dbg !386
}

define i64 @mir_result_struct_borrow_errors() !dbg !387 {
entry:
  %_struct_borrow_errors = load i64, ptr @_struct_borrow_errors, align 8, !dbg !388
  ret i64 %_struct_borrow_errors, !dbg !388
}

define i64 @mir_result_struct_lifetime_errors() !dbg !389 {
entry:
  %_struct_lifetime_errors = load i64, ptr @_struct_lifetime_errors, align 8, !dbg !390
  ret i64 %_struct_lifetime_errors, !dbg !390
}

define i64 @mir_result_struct_escape_errors() !dbg !391 {
entry:
  %_struct_escape_errors = load i64, ptr @_struct_escape_errors, align 8, !dbg !392
  ret i64 %_struct_escape_errors, !dbg !392
}

define i64 @mir_result_struct_dce_blocks() !dbg !393 {
entry:
  %_struct_dce_blocks = load i64, ptr @_struct_dce_blocks, align 8, !dbg !394
  ret i64 %_struct_dce_blocks, !dbg !394
}

define i64 @mir_result_struct_dce_stmts() !dbg !375 {
entry:
  %_struct_dce_stmts = load i64, ptr @_struct_dce_stmts, align 8, !dbg !374
  ret i64 %_struct_dce_stmts, !dbg !374
}

declare i64 @MirLocal.__field_get_name(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/builder.vl", directory: ".")
!2 = distinct !DISubprogram(name: "safe_const_unit", linkageName: "safe_const_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "c", scope: !2, file: !1, line: 42, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocation(line: 42, column: 5, scope: !2)
!9 = !DILocation(line: 42, scope: !2)
!10 = !DILocation(line: 43, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "MirBuilder.run", linkageName: "MirBuilder.run", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !14, !15, !16}
!13 = !DILocalVariable(name: "p", scope: !11, file: !1, line: 80, type: !7)
!14 = !DILocalVariable(name: "lid", scope: !11, file: !1, line: 81, type: !7)
!15 = !DILocalVariable(name: "val", scope: !11, file: !1, line: 89, type: !7)
!16 = !DILocalVariable(name: "pos", scope: !11, file: !1, line: 90, type: !7)
!17 = !DILocation(line: 79, column: 9, scope: !11)
!18 = !DILocation(line: 80, column: 13, scope: !11)
!19 = !DILocation(line: 80, scope: !11)
!20 = !DILocation(line: 81, column: 13, scope: !11)
!21 = !DILocation(line: 81, scope: !11)
!22 = !DILocation(line: 90, column: 21, scope: !11)
!23 = !DILocation(line: 89, column: 21, scope: !11)
!24 = !DILocation(line: 89, scope: !11)
!25 = !DILocation(line: 90, scope: !11)
!26 = distinct !DISubprogram(name: "MirBuilder.new_named_local", linkageName: "MirBuilder.new_named_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "id", scope: !26, file: !1, line: 209, type: !7)
!29 = !DILocation(line: 204, column: 9, scope: !30)
!30 = distinct !DISubprogram(name: "MirBuilder.new_temp", linkageName: "MirBuilder.new_temp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33}
!32 = !DILocalVariable(name: "id", scope: !30, file: !1, line: 200, type: !7)
!33 = !DILocalVariable(name: "name", scope: !30, file: !1, line: 202, type: !7)
!34 = !DILocation(line: 209, column: 9, scope: !26)
!35 = !DILocation(line: 209, scope: !26)
!36 = !DILocation(line: 210, column: 28, scope: !26)
!37 = !DILocation(line: 212, column: 9, scope: !26)
!38 = distinct !DISubprogram(name: "MirBuilder.bind", linkageName: "MirBuilder.bind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = distinct !DISubprogram(name: "MirBuilder.build_block_stmts", linkageName: "MirBuilder.build_block_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "s", scope: !39, file: !1, line: 340, type: !7)
!42 = !DILocation(line: 328, column: 9, scope: !43)
!43 = distinct !DISubprogram(name: "MirBuilder.loop_exit_target", linkageName: "MirBuilder.loop_exit_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "len", scope: !43, file: !1, line: 324, type: !7)
!46 = !DILocation(line: 336, column: 9, scope: !39)
!47 = !DILocation(line: 340, column: 13, scope: !39)
!48 = !DILocation(line: 338, column: 17, scope: !39)
!49 = !DILocation(line: 340, scope: !39)
!50 = distinct !DISubprogram(name: "MirBuilder.current_block_terminated", linkageName: "MirBuilder.current_block_terminated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 183, column: 31, scope: !52)
!52 = distinct !DISubprogram(name: "MirBuilder.terminate_block", linkageName: "MirBuilder.terminate_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55, !56}
!54 = !DILocalVariable(name: "target", scope: !52, file: !1, line: 170, type: !7)
!55 = !DILocalVariable(name: "new_terms", scope: !52, file: !1, line: 171, type: !7)
!56 = !DILocalVariable(name: "new_flags", scope: !52, file: !1, line: 172, type: !7)
!57 = !DILocation(line: 189, column: 13, scope: !50)
!58 = !DILocation(line: 191, column: 9, scope: !50)
!59 = distinct !DISubprogram(name: "MirBuilder.emit_assign", linkageName: "MirBuilder.emit_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "stmt", scope: !59, file: !1, line: 243, type: !7)
!62 = !DILocation(line: 231, column: 9, scope: !63)
!63 = distinct !DISubprogram(name: "MirBuilder.resolve_binding", linkageName: "MirBuilder.resolve_binding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65}
!65 = !DILocalVariable(name: "i", scope: !63, file: !1, line: 224, type: !7)
!66 = !DILocation(line: 241, column: 13, scope: !59)
!67 = !DILocation(line: 243, column: 9, scope: !59)
!68 = !DILocation(line: 243, scope: !59)
!69 = !DILocation(line: 160, column: 28, scope: !70)
!70 = distinct !DISubprogram(name: "MirBuilder.switch_to_block", linkageName: "MirBuilder.switch_to_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 166, column: 13, scope: !52)
!72 = !DILocation(line: 170, column: 9, scope: !52)
!73 = !DILocation(line: 170, scope: !52)
!74 = !DILocation(line: 171, column: 9, scope: !52)
!75 = !DILocation(line: 171, scope: !52)
!76 = !DILocation(line: 172, column: 9, scope: !52)
!77 = !DILocation(line: 172, scope: !52)
!78 = !DILocation(line: 173, column: 9, scope: !52)
!79 = !DILocation(line: 182, column: 32, scope: !52)
!80 = distinct !DISubprogram(name: "MirBuilder.terminate_void_return", linkageName: "MirBuilder.terminate_void_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 263, column: 9, scope: !82)
!82 = distinct !DISubprogram(name: "MirBuilder.emit_void_call", linkageName: "MirBuilder.emit_void_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "stmt", scope: !82, file: !1, line: 263, type: !7)
!85 = distinct !DISubprogram(name: "MirBuilder.finish", linkageName: "MirBuilder.finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89, !90, !91, !92}
!87 = !DILocalVariable(name: "body", scope: !85, file: !1, line: 109, type: !7)
!88 = !DILocalVariable(name: "body_params", scope: !85, file: !1, line: 110, type: !7)
!89 = !DILocalVariable(name: "body_locals", scope: !85, file: !1, line: 111, type: !7)
!90 = !DILocalVariable(name: "body_blocks", scope: !85, file: !1, line: 112, type: !7)
!91 = !DILocalVariable(name: "blk", scope: !85, file: !1, line: 123, type: !7)
!92 = !DILocalVariable(name: "blk_stmts", scope: !85, file: !1, line: 124, type: !7)
!93 = !DILocation(line: 109, column: 9, scope: !85)
!94 = !DILocation(line: 109, scope: !85)
!95 = !DILocation(line: 110, column: 9, scope: !85)
!96 = !DILocation(line: 110, scope: !85)
!97 = !DILocation(line: 111, column: 9, scope: !85)
!98 = !DILocation(line: 111, scope: !85)
!99 = !DILocation(line: 112, column: 9, scope: !85)
!100 = !DILocation(line: 112, scope: !85)
!101 = !DILocation(line: 114, column: 9, scope: !85)
!102 = !DILocation(line: 118, column: 9, scope: !85)
!103 = !DILocation(line: 122, column: 9, scope: !85)
!104 = !DILocation(line: 123, column: 13, scope: !85)
!105 = !DILocation(line: 123, scope: !85)
!106 = !DILocation(line: 124, column: 13, scope: !85)
!107 = !DILocation(line: 124, scope: !85)
!108 = !DILocation(line: 126, column: 13, scope: !85)
!109 = !DILocation(line: 134, column: 9, scope: !85)
!110 = distinct !DISubprogram(name: "MirBuilder.get_fn_name", linkageName: "MirBuilder.get_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 138, column: 52, scope: !110)
!112 = distinct !DISubprogram(name: "MirBuilder.get_block_count", linkageName: "MirBuilder.get_block_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 139, column: 53, scope: !112)
!114 = distinct !DISubprogram(name: "MirBuilder.get_local_count", linkageName: "MirBuilder.get_local_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 140, column: 53, scope: !114)
!116 = distinct !DISubprogram(name: "MirBuilder.get_param_count", linkageName: "MirBuilder.get_param_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 141, column: 53, scope: !116)
!118 = distinct !DISubprogram(name: "MirBuilder.get_stmt_count", linkageName: "MirBuilder.get_stmt_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 142, column: 52, scope: !118)
!120 = distinct !DISubprogram(name: "MirBuilder.create_block", linkageName: "MirBuilder.create_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122}
!122 = !DILocalVariable(name: "id", scope: !120, file: !1, line: 150, type: !7)
!123 = !DILocation(line: 150, column: 9, scope: !120)
!124 = !DILocation(line: 150, scope: !120)
!125 = !DILocation(line: 151, column: 28, scope: !120)
!126 = !DILocation(line: 155, column: 9, scope: !120)
!127 = !DILocation(line: 200, column: 9, scope: !30)
!128 = !DILocation(line: 200, scope: !30)
!129 = !DILocation(line: 201, column: 28, scope: !30)
!130 = !DILocation(line: 202, column: 9, scope: !30)
!131 = !DILocation(line: 202, scope: !30)
!132 = !DILocation(line: 224, column: 9, scope: !63)
!133 = !DILocation(line: 224, scope: !63)
!134 = !DILocation(line: 225, column: 9, scope: !63)
!135 = !DILocation(line: 226, column: 15, scope: !63)
!136 = !DILocation(line: 228, column: 17, scope: !63)
!137 = distinct !DISubprogram(name: "MirBuilder.emit_call", linkageName: "MirBuilder.emit_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139}
!139 = !DILocalVariable(name: "stmt", scope: !137, file: !1, line: 253, type: !7)
!140 = !DILocation(line: 251, column: 13, scope: !137)
!141 = !DILocation(line: 253, column: 9, scope: !137)
!142 = !DILocation(line: 253, scope: !137)
!143 = !DILocation(line: 261, column: 13, scope: !82)
!144 = !DILocation(line: 263, scope: !82)
!145 = distinct !DISubprogram(name: "MirBuilder.emit_goto", linkageName: "MirBuilder.emit_goto", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!146 = distinct !DISubprogram(name: "MirBuilder.emit_branch", linkageName: "MirBuilder.emit_branch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = distinct !DISubprogram(name: "MirBuilder.push_loop", linkageName: "MirBuilder.push_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = distinct !DISubprogram(name: "MirBuilder.pop_loop", linkageName: "MirBuilder.pop_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150, !151, !152}
!150 = !DILocalVariable(name: "len", scope: !148, file: !1, line: 301, type: !7)
!151 = !DILocalVariable(name: "new_conds", scope: !148, file: !1, line: 305, type: !7)
!152 = !DILocalVariable(name: "new_exits", scope: !148, file: !1, line: 306, type: !7)
!153 = !DILocation(line: 301, column: 9, scope: !148)
!154 = !DILocation(line: 301, scope: !148)
!155 = !DILocation(line: 303, column: 13, scope: !148)
!156 = !DILocation(line: 305, column: 9, scope: !148)
!157 = !DILocation(line: 305, scope: !148)
!158 = !DILocation(line: 306, column: 9, scope: !148)
!159 = !DILocation(line: 306, scope: !148)
!160 = !DILocation(line: 307, column: 9, scope: !148)
!161 = !DILocation(line: 311, column: 31, scope: !148)
!162 = !DILocation(line: 312, column: 31, scope: !148)
!163 = distinct !DISubprogram(name: "MirBuilder.loop_cond_target", linkageName: "MirBuilder.loop_cond_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165}
!165 = !DILocalVariable(name: "len", scope: !163, file: !1, line: 316, type: !7)
!166 = !DILocation(line: 316, column: 9, scope: !163)
!167 = !DILocation(line: 316, scope: !163)
!168 = !DILocation(line: 318, column: 13, scope: !163)
!169 = !DILocation(line: 320, column: 9, scope: !163)
!170 = !DILocation(line: 324, column: 9, scope: !43)
!171 = !DILocation(line: 324, scope: !43)
!172 = !DILocation(line: 326, column: 13, scope: !43)
!173 = distinct !DISubprogram(name: "MirBuilder.build_stmt", linkageName: "MirBuilder.build_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!174 = !DILocation(line: 347, column: 13, scope: !173)
!175 = distinct !DISubprogram(name: "MirBuilder.build_expr_stmt", linkageName: "MirBuilder.build_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!176 = distinct !DISubprogram(name: "MirBuilder.build_var_decl", linkageName: "MirBuilder.build_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !177)
!177 = !{!178, !179}
!178 = !DILocalVariable(name: "lid", scope: !176, file: !1, line: 384, type: !7)
!179 = !DILocalVariable(name: "val", scope: !176, file: !1, line: 388, type: !7)
!180 = !DILocation(line: 384, column: 9, scope: !176)
!181 = !DILocation(line: 384, scope: !176)
!182 = !DILocation(line: 388, column: 17, scope: !176)
!183 = !DILocation(line: 388, scope: !176)
!184 = distinct !DISubprogram(name: "MirBuilder.build_const_decl", linkageName: "MirBuilder.build_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !185)
!185 = !{!186, !187}
!186 = !DILocalVariable(name: "lid", scope: !184, file: !1, line: 396, type: !7)
!187 = !DILocalVariable(name: "val", scope: !184, file: !1, line: 398, type: !7)
!188 = !DILocation(line: 396, column: 9, scope: !184)
!189 = !DILocation(line: 396, scope: !184)
!190 = !DILocation(line: 398, column: 9, scope: !184)
!191 = !DILocation(line: 398, scope: !184)
!192 = distinct !DISubprogram(name: "MirBuilder.build_assign_stmt", linkageName: "MirBuilder.build_assign_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !193)
!193 = !{!194, !195}
!194 = !DILocalVariable(name: "val", scope: !192, file: !1, line: 403, type: !7)
!195 = !DILocalVariable(name: "dest", scope: !192, file: !1, line: 404, type: !7)
!196 = !DILocation(line: 403, column: 9, scope: !192)
!197 = !DILocation(line: 403, scope: !192)
!198 = !DILocation(line: 404, column: 9, scope: !192)
!199 = !DILocation(line: 404, scope: !192)
!200 = distinct !DISubprogram(name: "MirBuilder.build_return", linkageName: "MirBuilder.build_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202}
!202 = !DILocalVariable(name: "val", scope: !200, file: !1, line: 411, type: !7)
!203 = !DILocation(line: 411, column: 17, scope: !200)
!204 = !DILocation(line: 411, scope: !200)
!205 = distinct !DISubprogram(name: "MirBuilder.build_loop", linkageName: "MirBuilder.build_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!206 = distinct !DISubprogram(name: "MirBuilder.build_break", linkageName: "MirBuilder.build_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208}
!208 = !DILocalVariable(name: "target", scope: !206, file: !1, line: 481, type: !7)
!209 = !DILocation(line: 466, column: 9, scope: !210)
!210 = distinct !DISubprogram(name: "MirBuilder.build_infinite_loop", linkageName: "MirBuilder.build_infinite_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212, !213}
!212 = !DILocalVariable(name: "body_bb", scope: !210, file: !1, line: 465, type: !7)
!213 = !DILocalVariable(name: "exit_bb", scope: !210, file: !1, line: 466, type: !7)
!214 = !DILocation(line: 481, column: 9, scope: !206)
!215 = !DILocation(line: 481, scope: !206)
!216 = distinct !DISubprogram(name: "MirBuilder.build_continue", linkageName: "MirBuilder.build_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218}
!218 = !DILocalVariable(name: "target", scope: !216, file: !1, line: 486, type: !7)
!219 = !DILocation(line: 486, column: 9, scope: !216)
!220 = !DILocation(line: 486, scope: !216)
!221 = distinct !DISubprogram(name: "MirBuilder.build_place", linkageName: "MirBuilder.build_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223, !224, !225, !226}
!223 = !DILocalVariable(name: "lid", scope: !221, file: !1, line: 497, type: !7)
!224 = !DILocalVariable(name: "val", scope: !221, file: !1, line: 508, type: !7)
!225 = !DILocalVariable(name: "tid", scope: !221, file: !1, line: 509, type: !7)
!226 = !DILocalVariable(name: "pos", scope: !221, file: !1, line: 510, type: !7)
!227 = !DILocation(line: 512, column: 17, scope: !221)
!228 = !DILocation(line: 497, column: 17, scope: !221)
!229 = !DILocation(line: 497, scope: !221)
!230 = !DILocation(line: 498, column: 17, scope: !221)
!231 = !DILocation(line: 501, column: 17, scope: !221)
!232 = !DILocation(line: 504, column: 17, scope: !221)
!233 = !DILocation(line: 508, column: 17, scope: !221)
!234 = !DILocation(line: 508, scope: !221)
!235 = !DILocation(line: 509, column: 17, scope: !221)
!236 = !DILocation(line: 509, scope: !221)
!237 = !DILocation(line: 510, column: 17, scope: !221)
!238 = !DILocation(line: 510, scope: !221)
!239 = distinct !DISubprogram(name: "MirBuilder.build_while_loop", linkageName: "MirBuilder.build_while_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !240)
!240 = !{!241, !242, !243, !244}
!241 = !DILocalVariable(name: "cond_bb", scope: !239, file: !1, line: 436, type: !7)
!242 = !DILocalVariable(name: "body_bb", scope: !239, file: !1, line: 437, type: !7)
!243 = !DILocalVariable(name: "exit_bb", scope: !239, file: !1, line: 438, type: !7)
!244 = !DILocalVariable(name: "cond_op", scope: !239, file: !1, line: 445, type: !7)
!245 = !DILocation(line: 436, column: 9, scope: !239)
!246 = !DILocation(line: 436, scope: !239)
!247 = !DILocation(line: 437, column: 9, scope: !239)
!248 = !DILocation(line: 437, scope: !239)
!249 = !DILocation(line: 438, column: 9, scope: !239)
!250 = !DILocation(line: 438, scope: !239)
!251 = !DILocation(line: 445, column: 17, scope: !239)
!252 = !DILocation(line: 445, scope: !239)
!253 = !DILocation(line: 465, column: 9, scope: !210)
!254 = !DILocation(line: 465, scope: !210)
!255 = !DILocation(line: 466, scope: !210)
!256 = distinct !DISubprogram(name: "MirBuilder.build_field_place", linkageName: "MirBuilder.build_field_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !257)
!257 = !{!258, !259, !260}
!258 = !DILocalVariable(name: "base", scope: !256, file: !1, line: 520, type: !7)
!259 = !DILocalVariable(name: "projs", scope: !256, file: !1, line: 522, type: !7)
!260 = !DILocalVariable(name: "fp", scope: !256, file: !1, line: 523, type: !7)
!261 = !DILocation(line: 532, column: 17, scope: !256)
!262 = !DILocation(line: 520, column: 17, scope: !256)
!263 = !DILocation(line: 520, scope: !256)
!264 = !DILocation(line: 522, column: 17, scope: !256)
!265 = !DILocation(line: 522, scope: !256)
!266 = !DILocation(line: 523, column: 17, scope: !256)
!267 = !DILocation(line: 523, scope: !256)
!268 = !DILocation(line: 529, column: 17, scope: !256)
!269 = distinct !DISubprogram(name: "MirBuilder.build_index_place", linkageName: "MirBuilder.build_index_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !270)
!270 = !{!271, !272, !273, !274, !275, !276}
!271 = !DILocalVariable(name: "base", scope: !269, file: !1, line: 540, type: !7)
!272 = !DILocalVariable(name: "index_op", scope: !269, file: !1, line: 541, type: !7)
!273 = !DILocalVariable(name: "index_local", scope: !269, file: !1, line: 543, type: !7)
!274 = !DILocalVariable(name: "pos", scope: !269, file: !1, line: 544, type: !7)
!275 = !DILocalVariable(name: "projs", scope: !269, file: !1, line: 547, type: !7)
!276 = !DILocalVariable(name: "ip", scope: !269, file: !1, line: 548, type: !7)
!277 = !DILocation(line: 556, column: 17, scope: !269)
!278 = !DILocation(line: 540, column: 17, scope: !269)
!279 = !DILocation(line: 540, scope: !269)
!280 = !DILocation(line: 541, column: 17, scope: !269)
!281 = !DILocation(line: 541, scope: !269)
!282 = !DILocation(line: 543, column: 17, scope: !269)
!283 = !DILocation(line: 543, scope: !269)
!284 = !DILocation(line: 544, column: 17, scope: !269)
!285 = !DILocation(line: 544, scope: !269)
!286 = !DILocation(line: 547, column: 17, scope: !269)
!287 = !DILocation(line: 547, scope: !269)
!288 = !DILocation(line: 548, column: 17, scope: !269)
!289 = !DILocation(line: 548, scope: !269)
!290 = !DILocation(line: 553, column: 17, scope: !269)
!291 = distinct !DISubprogram(name: "_run_and_store", linkageName: "_run_and_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !292)
!292 = !{!293, !294}
!293 = !DILocalVariable(name: "ret_id", scope: !291, file: !1, line: 575, type: !7)
!294 = !DILocalVariable(name: "entry", scope: !291, file: !1, line: 576, type: !7)
!295 = !DILocation(line: 575, column: 5, scope: !291)
!296 = !DILocation(line: 575, scope: !291)
!297 = !DILocation(line: 576, column: 5, scope: !291)
!298 = !DILocation(line: 576, scope: !291)
!299 = !DILocation(line: 578, column: 18, scope: !291)
!300 = !DILocation(line: 579, column: 17, scope: !291)
!301 = !DILocation(line: 580, column: 17, scope: !291)
!302 = !DILocation(line: 581, column: 16, scope: !291)
!303 = !DILocation(line: 582, column: 17, scope: !291)
!304 = distinct !DISubprogram(name: "mir_build", linkageName: "mir_build", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306}
!306 = !DILocalVariable(name: "mb", scope: !304, file: !1, line: 586, type: !7)
!307 = !DILocation(line: 586, column: 5, scope: !304)
!308 = !DILocation(line: 586, scope: !304)
!309 = distinct !DISubprogram(name: "mir_build_and_cfg", linkageName: "mir_build_and_cfg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !310)
!310 = !{!311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326}
!311 = !DILocalVariable(name: "mb", scope: !309, file: !1, line: 602, type: !7)
!312 = !DILocalVariable(name: "succ_offsets", scope: !309, file: !1, line: 615, type: !7)
!313 = !DILocalVariable(name: "succ_counts", scope: !309, file: !1, line: 616, type: !7)
!314 = !DILocalVariable(name: "succ_ids", scope: !309, file: !1, line: 617, type: !7)
!315 = !DILocalVariable(name: "offset", scope: !309, file: !1, line: 619, type: !7)
!316 = !DILocalVariable(name: "term", scope: !309, file: !1, line: 621, type: !7)
!317 = !DILocalVariable(name: "count", scope: !309, file: !1, line: 622, type: !7)
!318 = !DILocalVariable(name: "reachable", scope: !309, file: !1, line: 647, type: !7)
!319 = !DILocalVariable(name: "rpo_order", scope: !309, file: !1, line: 648, type: !7)
!320 = !DILocalVariable(name: "local_names", scope: !309, file: !1, line: 654, type: !7)
!321 = !DILocalVariable(name: "mir_body", scope: !309, file: !1, line: 663, type: !7)
!322 = !DILocalVariable(name: "cfg_info", scope: !309, file: !1, line: 665, type: !7)
!323 = !DILocalVariable(name: "borrow_result", scope: !309, file: !1, line: 666, type: !7)
!324 = !DILocalVariable(name: "lifetime_result", scope: !309, file: !1, line: 667, type: !7)
!325 = !DILocalVariable(name: "escape_result", scope: !309, file: !1, line: 668, type: !7)
!326 = !DILocalVariable(name: "dce_result", scope: !309, file: !1, line: 675, type: !7)
!327 = !DILocation(line: 602, column: 5, scope: !309)
!328 = !DILocation(line: 602, scope: !309)
!329 = !DILocation(line: 615, column: 5, scope: !309)
!330 = !DILocation(line: 615, scope: !309)
!331 = !DILocation(line: 616, column: 5, scope: !309)
!332 = !DILocation(line: 616, scope: !309)
!333 = !DILocation(line: 617, column: 5, scope: !309)
!334 = !DILocation(line: 617, scope: !309)
!335 = !DILocation(line: 618, column: 5, scope: !309)
!336 = !DILocation(line: 619, column: 9, scope: !309)
!337 = !DILocation(line: 619, scope: !309)
!338 = !DILocation(line: 621, column: 9, scope: !309)
!339 = !DILocation(line: 621, scope: !309)
!340 = !DILocation(line: 622, column: 9, scope: !309)
!341 = !DILocation(line: 622, scope: !309)
!342 = !DILocation(line: 642, column: 48, scope: !309)
!343 = !DILocation(line: 647, column: 5, scope: !309)
!344 = !DILocation(line: 647, scope: !309)
!345 = !DILocation(line: 648, column: 5, scope: !309)
!346 = !DILocation(line: 648, scope: !309)
!347 = !DILocation(line: 654, column: 5, scope: !309)
!348 = !DILocation(line: 654, scope: !309)
!349 = !DILocation(line: 655, column: 5, scope: !309)
!350 = !DILocation(line: 626, column: 23, scope: !309)
!351 = !DILocation(line: 631, column: 23, scope: !309)
!352 = !DILocation(line: 633, column: 46, scope: !309)
!353 = !DILocation(line: 636, column: 23, scope: !309)
!354 = !DILocation(line: 637, column: 17, scope: !309)
!355 = !DILocation(line: 639, column: 27, scope: !309)
!356 = !DILocation(line: 663, column: 5, scope: !309)
!357 = !DILocation(line: 663, scope: !309)
!358 = !DILocation(line: 665, column: 5, scope: !309)
!359 = !DILocation(line: 665, scope: !309)
!360 = !DILocation(line: 666, column: 5, scope: !309)
!361 = !DILocation(line: 666, scope: !309)
!362 = !DILocation(line: 667, column: 5, scope: !309)
!363 = !DILocation(line: 667, scope: !309)
!364 = !DILocation(line: 668, column: 5, scope: !309)
!365 = !DILocation(line: 668, scope: !309)
!366 = !DILocation(line: 670, column: 27, scope: !309)
!367 = !DILocation(line: 671, column: 29, scope: !309)
!368 = !DILocation(line: 672, column: 27, scope: !309)
!369 = !DILocation(line: 675, column: 5, scope: !309)
!370 = !DILocation(line: 675, scope: !309)
!371 = !DILocation(line: 676, column: 24, scope: !309)
!372 = !DILocation(line: 677, column: 23, scope: !309)
!373 = distinct !DISubprogram(name: "_get_local_name", linkageName: "_get_local_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!374 = !DILocation(line: 694, column: 44, scope: !375)
!375 = distinct !DISubprogram(name: "mir_result_struct_dce_stmts", linkageName: "mir_result_struct_dce_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!376 = !DILocation(line: 698, column: 5, scope: !373)
!377 = distinct !DISubprogram(name: "mir_result_fn_name", linkageName: "mir_result_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!378 = !DILocation(line: 685, column: 38, scope: !377)
!379 = distinct !DISubprogram(name: "mir_result_blocks", linkageName: "mir_result_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!380 = !DILocation(line: 686, column: 34, scope: !379)
!381 = distinct !DISubprogram(name: "mir_result_locals", linkageName: "mir_result_locals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!382 = !DILocation(line: 687, column: 34, scope: !381)
!383 = distinct !DISubprogram(name: "mir_result_stmts", linkageName: "mir_result_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!384 = !DILocation(line: 688, column: 33, scope: !383)
!385 = distinct !DISubprogram(name: "mir_result_params", linkageName: "mir_result_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!386 = !DILocation(line: 689, column: 34, scope: !385)
!387 = distinct !DISubprogram(name: "mir_result_struct_borrow_errors", linkageName: "mir_result_struct_borrow_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!388 = !DILocation(line: 690, column: 48, scope: !387)
!389 = distinct !DISubprogram(name: "mir_result_struct_lifetime_errors", linkageName: "mir_result_struct_lifetime_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!390 = !DILocation(line: 691, column: 50, scope: !389)
!391 = distinct !DISubprogram(name: "mir_result_struct_escape_errors", linkageName: "mir_result_struct_escape_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!392 = !DILocation(line: 692, column: 48, scope: !391)
!393 = distinct !DISubprogram(name: "mir_result_struct_dce_blocks", linkageName: "mir_result_struct_dce_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!394 = !DILocation(line: 693, column: 45, scope: !393)
