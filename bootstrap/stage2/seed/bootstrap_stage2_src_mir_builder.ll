; ModuleID = 'bootstrap/stage2/src/mir/builder.vl'
source_filename = "bootstrap/stage2/src/mir/builder.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @safe_const_unit() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !8
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !8
  store i64 4, ptr %field, align 8, !dbg !8
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !8, !tbaa !9
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !8
  store i64 %TYPE_VOID, ptr %field1, align 8, !dbg !8
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !8
  %c = alloca i64, align 8, !dbg !8
  store i64 %struct.i64, ptr %c, align 8, !dbg !8
    #dbg_declare(ptr %c, !6, !DIExpression(), !13)
  %shl = shl i64 %struct.i64, 8, !dbg !14
  %enum = or i64 %shl, 0, !dbg !14
  ret i64 %enum, !dbg !14
}

declare noalias ptr @malloc(i32)

define i64 @MirBuilder.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  %name = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %name, !dbg !14
}

define i64 @MirBuilder.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_ret_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !14
  %ret_type = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %ret_type, !dbg !14
}

define i64 @MirBuilder.__field_set_ret_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_locals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !14
  %locals = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %locals, !dbg !14
}

define i64 @MirBuilder.__field_set_locals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !14
  %params = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %params, !dbg !14
}

define i64 @MirBuilder.__field_set_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_next_local_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !14
  %next_local_id = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %next_local_id, !dbg !14
}

define i64 @MirBuilder.__field_set_next_local_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_block_labels(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !14
  %block_labels = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %block_labels, !dbg !14
}

define i64 @MirBuilder.__field_set_block_labels(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_block_terminators(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !14
  %block_terminators = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %block_terminators, !dbg !14
}

define i64 @MirBuilder.__field_set_block_terminators(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_block_terminated(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !14
  %block_terminated = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %block_terminated, !dbg !14
}

define i64 @MirBuilder.__field_set_block_terminated(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_next_block_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !14
  %next_block_id = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %next_block_id, !dbg !14
}

define i64 @MirBuilder.__field_set_next_block_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_current_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !14
  %current_block = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %current_block, !dbg !14
}

define i64 @MirBuilder.__field_set_current_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_all_stmts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !14
  %all_stmts = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %all_stmts, !dbg !14
}

define i64 @MirBuilder.__field_set_all_stmts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_stmt_block_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !14
  %stmt_block_ids = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %stmt_block_ids, !dbg !14
}

define i64 @MirBuilder.__field_set_stmt_block_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_loop_cond_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !14
  %loop_cond_blocks = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %loop_cond_blocks, !dbg !14
}

define i64 @MirBuilder.__field_set_loop_cond_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_loop_exit_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !14
  %loop_exit_blocks = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %loop_exit_blocks, !dbg !14
}

define i64 @MirBuilder.__field_set_loop_exit_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_binding_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !14
  %binding_ids = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %binding_ids, !dbg !14
}

define i64 @MirBuilder.__field_set_binding_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.__field_get_local_ids(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !14
  %local_ids = load i64, ptr %f.ptr, align 8, !dbg !14
  ret i64 %local_ids, !dbg !14
}

define i64 @MirBuilder.__field_set_local_ids(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !14
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15, !dbg !14
  store i64 %1, ptr %f.ptr, align 8, !dbg !14
  ret i64 0, !dbg !14
}

define i64 @MirBuilder.run(i64 %0, i64 %1) !dbg !15 {
entry:
  %self = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %self, align 8, !dbg !14
  %f = alloca i64, align 8, !dbg !14
  store i64 %1, ptr %f, align 8, !dbg !14
  %f1 = load i64, ptr %f, align 8, !dbg !25, !tbaa !9
  %s.ptr = inttoptr i64 %f1 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !25
  %params = load i64, ptr %field, align 8, !dbg !25
  %call = call i64 @List.len(i64 %params), !dbg !25
  %i = alloca i64, align 8, !dbg !25
  store i64 0, ptr %i, align 8, !dbg !25
  br label %for.cond, !dbg !25

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !25
  %cmp = icmp slt i64 %i2, %call, !dbg !25
  br i1 %cmp, label %for.body, label %for.end, !dbg !25

for.body:                                         ; preds = %for.cond
  %f3 = load i64, ptr %f, align 8, !dbg !26, !tbaa !9
  %s.ptr4 = inttoptr i64 %f3 to ptr, !dbg !26
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !26
  %params6 = load i64, ptr %field5, align 8, !dbg !26
  %i7 = load i64, ptr %i, align 8, !dbg !26, !tbaa !9
  %idx = call i64 @List.__index(i64 %params6, i64 %i7), !dbg !26
  %p = alloca i64, align 8, !dbg !26
  store i64 %idx, ptr %p, align 8, !dbg !26
    #dbg_declare(ptr %p, !17, !DIExpression(), !27)
  %call8 = call i64 @HirParam.__field_get_name(i64 %idx), !dbg !28
  %p_name = alloca i64, align 8, !dbg !28
  store i64 %call8, ptr %p_name, align 8, !dbg !28
    #dbg_declare(ptr %p_name, !18, !DIExpression(), !29)
  %call9 = call i64 @HirParam.__field_get_typ(i64 %idx), !dbg !30
  %p_typ = alloca i64, align 8, !dbg !30
  store i64 %call9, ptr %p_typ, align 8, !dbg !30
    #dbg_declare(ptr %p_typ, !19, !DIExpression(), !31)
  %call10 = call i64 @HirParam.__field_get_id(i64 %idx), !dbg !32
  %p_id = alloca i64, align 8, !dbg !32
  store i64 %call10, ptr %p_id, align 8, !dbg !32
    #dbg_declare(ptr %p_id, !20, !DIExpression(), !33)
  %self11 = load i64, ptr %self, align 8, !dbg !34, !tbaa !9
  %call12 = call i64 @MirBuilder.new_named_local(i64 %self11, i64 %call8, i64 %call9, i64 0), !dbg !34
  %lid = alloca i64, align 8, !dbg !34
  store i64 %call12, ptr %lid, align 8, !dbg !34
    #dbg_declare(ptr %lid, !21, !DIExpression(), !35)
  %self13 = load i64, ptr %self, align 8, !dbg !34, !tbaa !9
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !34
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !34
  %params16 = load i64, ptr %field15, align 8, !dbg !34
  %call17 = call i64 @new_local(i64 %call12, i64 %call8, i64 %call9, i64 0), !dbg !34
  %call18 = call i64 @List.push(i64 %params16, i64 %call17), !dbg !34
  %self19 = load i64, ptr %self, align 8, !dbg !34, !tbaa !9
  %call20 = call i64 @MirBuilder.bind(i64 %self19, i64 %call10, i64 %call12), !dbg !34
  br label %for.inc, !dbg !34

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !34
  %i.next = add i64 %i.cur, 1, !dbg !34
  store i64 %i.next, ptr %i, align 8, !dbg !34
  br label %for.cond, !dbg !34

for.end:                                          ; preds = %for.cond
  %self21 = load i64, ptr %self, align 8, !dbg !34, !tbaa !9
  %f22 = load i64, ptr %f, align 8, !dbg !34, !tbaa !9
  %s.ptr23 = inttoptr i64 %f22 to ptr, !dbg !34
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !34
  %body = load i64, ptr %field24, align 8, !dbg !34
  %call25 = call i64 @MirBuilder.build_block_stmts(i64 %self21, i64 %body), !dbg !34
  %self26 = load i64, ptr %self, align 8, !dbg !34, !tbaa !9
  %call27 = call i64 @MirBuilder.current_block_terminated(i64 %self26), !dbg !34
  %not.cmp = icmp eq i64 %call27, 0, !dbg !34
  %not = zext i1 %not.cmp to i64, !dbg !34
  %cond = trunc i64 %not to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %for.end
  %f28 = load i64, ptr %f, align 8, !dbg !36, !tbaa !9
  %call29 = call i64 @FnHirDecl.__field_get_body(i64 %f28), !dbg !36
  %f_body = alloca i64, align 8, !dbg !36
  store i64 %call29, ptr %f_body, align 8, !dbg !36
    #dbg_declare(ptr %f_body, !22, !DIExpression(), !37)
  %call30 = call i64 @BlockHirExpr.__field_get_result(i64 %call29), !dbg !36
  %match.res = alloca i64, align 8, !dbg !36
  store i64 0, ptr %match.res, align 8, !dbg !36
  %tag = and i64 %call30, 255, !dbg !36
  %tag.val = call i64 @Option.Some(), !dbg !36
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !36
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !36

else:                                             ; preds = %for.end
  br label %merge, !dbg !38

merge:                                            ; preds = %else, %match.end
  %ifval = phi i64 [ %match.val, %match.end ], [ 0, %else ], !dbg !38
  ret i64 %ifval, !dbg !38

match.end:                                        ; preds = %match.arm44, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !38
  br label %merge, !dbg !38

match.arm:                                        ; preds = %then
  %payload = ashr i64 %call30, 8, !dbg !36
  %self31 = load i64, ptr %self, align 8, !dbg !39, !tbaa !9
  %call32 = call i64 @MirBuilder.build_expr(i64 %self31, i64 %payload), !dbg !39
  %val = alloca i64, align 8, !dbg !39
  store i64 %call32, ptr %val, align 8, !dbg !39
    #dbg_declare(ptr %val, !23, !DIExpression(), !40)
  %call33 = call i64 @hir_expr_pos(i64 %payload), !dbg !38
  %pos = alloca i64, align 8, !dbg !38
  store i64 %call33, ptr %pos, align 8, !dbg !38
    #dbg_declare(ptr %pos, !24, !DIExpression(), !41)
  %self34 = load i64, ptr %self, align 8, !dbg !38, !tbaa !9
  %call35 = call i64 @local_place(i64 0), !dbg !38
  %call36 = call i64 @use_operand(i64 %call32), !dbg !38
  %call37 = call i64 @MirBuilder.emit_assign(i64 %self34, i64 %call35, i64 %call36, i64 %call33), !dbg !38
  %self38 = load i64, ptr %self, align 8, !dbg !38, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 1, ptr %field39, align 8, !dbg !38
  %call40 = call i64 @local_place(i64 0), !dbg !38
  %call41 = call i64 @place_operand(i64 %call40), !dbg !38
  %field42 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 %call41, ptr %field42, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  %shl = shl i64 %struct.i64, 8, !dbg !38
  %enum = or i64 %shl, 3, !dbg !38
  %call43 = call i64 @MirBuilder.terminate_block(i64 %self38, i64 %enum), !dbg !38
  store i64 %call43, ptr %match.res, align 8, !dbg !38
  br label %match.end, !dbg !38

match.next:                                       ; preds = %then
  %tag.val45 = call i64 @Option.None(), !dbg !38
  %match.cmp46 = icmp eq i64 %tag, %tag.val45, !dbg !38
  br i1 %match.cmp46, label %match.arm44, label %match.end, !dbg !38

match.arm44:                                      ; preds = %match.next
  %self47 = load i64, ptr %self, align 8, !dbg !38, !tbaa !9
  %call48 = call i64 @MirBuilder.terminate_void_return(i64 %self47), !dbg !38
  store i64 %call48, ptr %match.res, align 8, !dbg !38
  br label %match.end, !dbg !38
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @HirParam.__field_get_name(i64)

declare i64 @HirParam.__field_get_typ(i64)

declare i64 @HirParam.__field_get_id(i64)

define i64 @MirBuilder.new_named_local(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !42 {
entry:
  %self = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %self, align 8, !dbg !45
  %name = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %name, align 8, !dbg !45
  %typ = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %typ, align 8, !dbg !45
  %kind = alloca i64, align 8, !dbg !45
  store i64 %3, ptr %kind, align 8, !dbg !45
  %self1 = load i64, ptr %self, align 8, !dbg !50, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !50
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !50
  %next_local_id = load i64, ptr %field, align 8, !dbg !50
  %id = alloca i64, align 8, !dbg !50
  store i64 %next_local_id, ptr %id, align 8, !dbg !50
    #dbg_declare(ptr %id, !44, !DIExpression(), !51)
  %self2 = load i64, ptr %self, align 8, !dbg !52, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !52
  %next_local_id5 = load i64, ptr %field4, align 8, !dbg !52
  %add = add i64 %next_local_id5, 1, !dbg !52
  %self6 = load i64, ptr %self, align 8, !dbg !52, !tbaa !9
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !52
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !52
  store i64 %add, ptr %field8, align 8, !dbg !52
  %self9 = load i64, ptr %self, align 8, !dbg !52, !tbaa !9
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !52
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !52
  %locals = load i64, ptr %field11, align 8, !dbg !52
  %name12 = load i64, ptr %name, align 8, !dbg !52, !tbaa !9
  %typ13 = load i64, ptr %typ, align 8, !dbg !52, !tbaa !9
  %kind14 = load i64, ptr %kind, align 8, !dbg !52, !tbaa !9
  %call = call i64 @new_local(i64 %next_local_id, i64 %name12, i64 %typ13, i64 %kind14), !dbg !52
  %call15 = call i64 @List.push(i64 %locals, i64 %call), !dbg !52
  ret i64 %next_local_id, !dbg !53
}

declare i64 @List.push(i64, i64)

declare i64 @new_local(i64, i64, i64, i64)

define i64 @MirBuilder.bind(i64 %0, i64 %1, i64 %2) !dbg !54 {
entry:
  %self = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %self, align 8, !dbg !53
  %binding_id = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %binding_id, align 8, !dbg !53
  %local_id = alloca i64, align 8, !dbg !53
  store i64 %2, ptr %local_id, align 8, !dbg !53
  %self1 = load i64, ptr %self, align 8, !dbg !53, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !53
  %binding_ids = load i64, ptr %field, align 8, !dbg !53
  %binding_id2 = load i64, ptr %binding_id, align 8, !dbg !53, !tbaa !9
  %call = call i64 @List.push(i64 %binding_ids, i64 %binding_id2), !dbg !53
  %self3 = load i64, ptr %self, align 8, !dbg !53, !tbaa !9
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !53
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 15, !dbg !53
  %local_ids = load i64, ptr %field5, align 8, !dbg !53
  %local_id6 = load i64, ptr %local_id, align 8, !dbg !53, !tbaa !9
  %call7 = call i64 @List.push(i64 %local_ids, i64 %local_id6), !dbg !53
  ret i64 %call7, !dbg !53
}

define i64 @MirBuilder.build_block_stmts(i64 %0, i64 %1) !dbg !55 {
entry:
  %self = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %self, align 8, !dbg !59
  %b = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %b, align 8, !dbg !59
  %b1 = load i64, ptr %b, align 8, !dbg !63, !tbaa !9
  %s.ptr = inttoptr i64 %b1 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !63
  %stmts = load i64, ptr %field, align 8, !dbg !63
  %call = call i64 @List.len(i64 %stmts), !dbg !63
  %n = alloca i64, align 8, !dbg !63
  store i64 %call, ptr %n, align 8, !dbg !63
    #dbg_declare(ptr %n, !57, !DIExpression(), !64)
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
  br label %for.cond, !dbg !65

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !65
  %cmp = icmp slt i64 %i2, %call, !dbg !65
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %self3 = load i64, ptr %self, align 8, !dbg !65, !tbaa !9
  %call4 = call i64 @MirBuilder.current_block_terminated(i64 %self3), !dbg !65
  %cond = trunc i64 %call4 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !66
  %i.next = add i64 %i.cur, 1, !dbg !66
  store i64 %i.next, ptr %i, align 8, !dbg !66
  br label %for.cond, !dbg !66

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !66

then:                                             ; preds = %for.body
  ret i64 0, !dbg !67

else:                                             ; preds = %for.body
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %b5 = load i64, ptr %b, align 8, !dbg !66, !tbaa !9
  %s.ptr6 = inttoptr i64 %b5 to ptr, !dbg !66
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !66
  %stmts8 = load i64, ptr %field7, align 8, !dbg !66
  %i9 = load i64, ptr %i, align 8, !dbg !66, !tbaa !9
  %idx = call i64 @List.__index(i64 %stmts8, i64 %i9), !dbg !66
  %s = alloca i64, align 8, !dbg !66
  store i64 %idx, ptr %s, align 8, !dbg !66
    #dbg_declare(ptr %s, !58, !DIExpression(), !68)
  %self10 = load i64, ptr %self, align 8, !dbg !66, !tbaa !9
  %call11 = call i64 @MirBuilder.build_stmt(i64 %self10, i64 %idx), !dbg !66
  br label %for.inc, !dbg !66
}

define i64 @MirBuilder.current_block_terminated(i64 %0) !dbg !69 {
entry:
  %self = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %self, align 8, !dbg !70
  %self1 = load i64, ptr %self, align 8, !dbg !70, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !70
  %current_block = load i64, ptr %field, align 8, !dbg !70
  %self2 = load i64, ptr %self, align 8, !dbg !70, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !70
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 8, !dbg !70
  %next_block_id = load i64, ptr %field4, align 8, !dbg !70
  %ge = icmp sge i64 %current_block, %next_block_id, !dbg !70
  %ge.i64 = zext i1 %ge to i64, !dbg !70
  %cond = trunc i64 %ge.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  ret i64 0, !dbg !76

else:                                             ; preds = %entry
  br label %merge, !dbg !76

merge:                                            ; preds = %else
  %self5 = load i64, ptr %self, align 8, !dbg !77, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !77
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 7, !dbg !77
  %block_terminated = load i64, ptr %field7, align 8, !dbg !77
  %self8 = load i64, ptr %self, align 8, !dbg !77, !tbaa !9
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !77
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 9, !dbg !77
  %current_block11 = load i64, ptr %field10, align 8, !dbg !77
  %tget = call i64 @__typed_list_get_8(i64 %block_terminated, i64 %current_block11), !dbg !77
  %ne = icmp ne i64 %tget, 0, !dbg !77
  %ne.i64 = zext i1 %ne to i64, !dbg !77
  ret i64 %ne.i64, !dbg !77
}

declare i64 @FnHirDecl.__field_get_body(i64)

declare i64 @BlockHirExpr.__field_get_result(i64)

declare i64 @Option.Some()

declare i64 @MirBuilder.build_expr(i64, i64)

declare i64 @hir_expr_pos(i64)

define i64 @MirBuilder.emit_assign(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !78 {
entry:
  %self = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %self, align 8, !dbg !81
  %dest = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %dest, align 8, !dbg !81
  %rval = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %rval, align 8, !dbg !81
  %pos = alloca i64, align 8, !dbg !81
  store i64 %3, ptr %pos, align 8, !dbg !81
  %self1 = load i64, ptr %self, align 8, !dbg !81, !tbaa !9
  %call = call i64 @MirBuilder.current_block_terminated(i64 %self1), !dbg !81
  %cond = trunc i64 %call to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i64 0, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !86, !tbaa !9
  %dest3 = load i64, ptr %dest, align 8, !dbg !86, !tbaa !9
  %rval4 = load i64, ptr %rval, align 8, !dbg !86, !tbaa !9
  %call5 = call i64 @mk_assign(i64 %pos2, i64 %dest3, i64 %rval4), !dbg !86
  %stmt = alloca i64, align 8, !dbg !86
  store i64 %call5, ptr %stmt, align 8, !dbg !86
    #dbg_declare(ptr %stmt, !80, !DIExpression(), !87)
  %self6 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %s.ptr = inttoptr i64 %self6 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !86
  %all_stmts = load i64, ptr %field, align 8, !dbg !86
  %call7 = call i64 @List.push(i64 %all_stmts, i64 %call5), !dbg !86
  %self8 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !86
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 11, !dbg !86
  %stmt_block_ids = load i64, ptr %field10, align 8, !dbg !86
  %self11 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !86
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !86
  %current_block = load i64, ptr %field13, align 8, !dbg !86
  %call14 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !86
  ret i64 %call14, !dbg !86
}

declare i64 @local_place(i64)

declare i64 @use_operand(i64)

define i64 @MirBuilder.terminate_block(i64 %0, i64 %1) !dbg !71 {
entry:
  %self = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %self, align 8, !dbg !88
  %kind = alloca i64, align 8, !dbg !88
  store i64 %1, ptr %kind, align 8, !dbg !88
  %self1 = load i64, ptr %self, align 8, !dbg !88, !tbaa !9
  %call = call i64 @MirBuilder.current_block_terminated(i64 %self1), !dbg !88
  %cond = trunc i64 %call to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  ret i64 0, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !91, !tbaa !9
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !91
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !91
  %current_block = load i64, ptr %field, align 8, !dbg !91
  %target = alloca i64, align 8, !dbg !91
  store i64 %current_block, ptr %target, align 8, !dbg !91
    #dbg_declare(ptr %target, !73, !DIExpression(), !92)
  %new_terms = alloca i64, align 8, !dbg !93
  %call3 = call i64 @List.new(), !dbg !93
  store i64 %call3, ptr %new_terms, align 8, !dbg !93, !tbaa !9
    #dbg_declare(ptr %new_terms, !74, !DIExpression(), !94)
  %new_flags = alloca i64, align 8, !dbg !95
  %call4 = call i64 @List.new(), !dbg !95
  store i64 %call4, ptr %new_flags, align 8, !dbg !95, !tbaa !9
    #dbg_declare(ptr %new_flags, !75, !DIExpression(), !96)
  %self5 = load i64, ptr %self, align 8, !dbg !97, !tbaa !9
  %s.ptr6 = inttoptr i64 %self5 to ptr, !dbg !97
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 8, !dbg !97
  %next_block_id = load i64, ptr %field7, align 8, !dbg !97
  %i = alloca i64, align 8, !dbg !97
  store i64 0, ptr %i, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !97
  %cmp = icmp slt i64 %i8, %next_block_id, !dbg !97
  br i1 %cmp, label %for.body, label %for.end, !dbg !97

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !97, !tbaa !9
  %eq = icmp eq i64 %i9, %current_block, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond10, label %then11, label %else12, !dbg !97

for.inc:                                          ; preds = %merge13
  %i.cur = load i64, ptr %i, align 8, !dbg !97
  %i.next = add i64 %i.cur, 1, !dbg !97
  store i64 %i.next, ptr %i, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.end:                                          ; preds = %for.cond
  %new_terms33 = load i64, ptr %new_terms, align 8, !dbg !98, !tbaa !9
  %self34 = load i64, ptr %self, align 8, !dbg !98, !tbaa !9
  %s.ptr35 = inttoptr i64 %self34 to ptr, !dbg !98
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 6, !dbg !98
  store i64 %new_terms33, ptr %field36, align 8, !dbg !98
  %new_flags37 = load i64, ptr %new_flags, align 8, !dbg !70, !tbaa !9
  %self38 = load i64, ptr %self, align 8, !dbg !70, !tbaa !9
  %s.ptr39 = inttoptr i64 %self38 to ptr, !dbg !70
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 7, !dbg !70
  store i64 %new_flags37, ptr %field40, align 8, !dbg !70
  ret i64 %new_flags37, !dbg !70

then11:                                           ; preds = %for.body
  %new_terms14 = load i64, ptr %new_terms, align 8, !dbg !97, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !97
  %kind15 = load i64, ptr %kind, align 8, !dbg !97, !tbaa !9
  %field16 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !97
  store i64 %kind15, ptr %field16, align 8, !dbg !97
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !97
  %call17 = call i64 @List.push(i64 %new_terms14, i64 %struct.i64), !dbg !97
  %new_flags18 = load i64, ptr %new_flags, align 8, !dbg !97, !tbaa !9
  %call19 = call i64 @List.push(i64 %new_flags18, i64 1), !dbg !97
  br label %merge13, !dbg !97

else12:                                           ; preds = %for.body
  %new_terms20 = load i64, ptr %new_terms, align 8, !dbg !97, !tbaa !9
  %self21 = load i64, ptr %self, align 8, !dbg !97, !tbaa !9
  %s.ptr22 = inttoptr i64 %self21 to ptr, !dbg !97
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 6, !dbg !97
  %block_terminators = load i64, ptr %field23, align 8, !dbg !97
  %i24 = load i64, ptr %i, align 8, !dbg !97, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %block_terminators, i64 %i24), !dbg !97
  %call25 = call i64 @List.push(i64 %new_terms20, i64 %tget), !dbg !97
  %new_flags26 = load i64, ptr %new_flags, align 8, !dbg !97, !tbaa !9
  %self27 = load i64, ptr %self, align 8, !dbg !97, !tbaa !9
  %s.ptr28 = inttoptr i64 %self27 to ptr, !dbg !97
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 7, !dbg !97
  %block_terminated = load i64, ptr %field29, align 8, !dbg !97
  %i30 = load i64, ptr %i, align 8, !dbg !97, !tbaa !9
  %tget31 = call i64 @__typed_list_get_8(i64 %block_terminated, i64 %i30), !dbg !97
  %call32 = call i64 @List.push(i64 %new_flags26, i64 %tget31), !dbg !97
  br label %merge13, !dbg !97

merge13:                                          ; preds = %else12, %then11
  %ifval = phi i64 [ %call19, %then11 ], [ %call32, %else12 ], !dbg !97
  br label %for.inc, !dbg !97
}

declare i64 @place_operand(i64)

declare i64 @Option.None()

define i64 @MirBuilder.terminate_void_return(i64 %0) !dbg !99 {
entry:
  %self = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %self, align 8, !dbg !100
  %self1 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !100
  store i64 0, ptr %field, align 8, !dbg !100
  %call = call i64 @safe_const_unit(), !dbg !100
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !100
  store i64 %call, ptr %field2, align 8, !dbg !100
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !100
  %shl = shl i64 %struct.i64, 8, !dbg !100
  %enum = or i64 %shl, 3, !dbg !100
  %call3 = call i64 @MirBuilder.terminate_block(i64 %self1, i64 %enum), !dbg !100
  ret i64 %call3, !dbg !100
}

define i64 @MirBuilder.finish(i64 %0) !dbg !104 {
entry:
  %self = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %self, align 8, !dbg !38
  %body = alloca i64, align 8, !dbg !112
  %self1 = load i64, ptr %self, align 8, !dbg !112, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !112
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !112
  %name = load i64, ptr %field, align 8, !dbg !112
  %self2 = load i64, ptr %self, align 8, !dbg !112, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !112
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !112
  %ret_type = load i64, ptr %field4, align 8, !dbg !112
  %call = call i64 @new_body(i64 %name, i64 %ret_type), !dbg !112
  store i64 %call, ptr %body, align 8, !dbg !112, !tbaa !9
    #dbg_declare(ptr %body, !106, !DIExpression(), !113)
  %body5 = load i64, ptr %body, align 8, !dbg !114, !tbaa !9
  %call6 = call i64 @MirBody.__field_get_params(i64 %body5), !dbg !114
  %body_params = alloca i64, align 8, !dbg !114
  store i64 %call6, ptr %body_params, align 8, !dbg !114
    #dbg_declare(ptr %body_params, !107, !DIExpression(), !115)
  %body7 = load i64, ptr %body, align 8, !dbg !116, !tbaa !9
  %call8 = call i64 @MirBody.__field_get_locals(i64 %body7), !dbg !116
  %body_locals = alloca i64, align 8, !dbg !116
  store i64 %call8, ptr %body_locals, align 8, !dbg !116
    #dbg_declare(ptr %body_locals, !108, !DIExpression(), !117)
  %body9 = load i64, ptr %body, align 8, !dbg !118, !tbaa !9
  %call10 = call i64 @MirBody.__field_get_blocks(i64 %body9), !dbg !118
  %body_blocks = alloca i64, align 8, !dbg !118
  store i64 %call10, ptr %body_blocks, align 8, !dbg !118
    #dbg_declare(ptr %body_blocks, !109, !DIExpression(), !119)
  %self11 = load i64, ptr %self, align 8, !dbg !120, !tbaa !9
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !120
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !120
  %params = load i64, ptr %field13, align 8, !dbg !120
  %call14 = call i64 @List.len(i64 %params), !dbg !120
  %i = alloca i64, align 8, !dbg !120
  store i64 0, ptr %i, align 8, !dbg !120
  br label %for.cond, !dbg !120

for.cond:                                         ; preds = %for.inc, %entry
  %i15 = load i64, ptr %i, align 8, !dbg !120
  %cmp = icmp slt i64 %i15, %call14, !dbg !120
  br i1 %cmp, label %for.body, label %for.end, !dbg !120

for.body:                                         ; preds = %for.cond
  %self16 = load i64, ptr %self, align 8, !dbg !120, !tbaa !9
  %s.ptr17 = inttoptr i64 %self16 to ptr, !dbg !120
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !120
  %params19 = load i64, ptr %field18, align 8, !dbg !120
  %i20 = load i64, ptr %i, align 8, !dbg !120, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %params19, i64 %i20), !dbg !120
  %call21 = call i64 @List.push(i64 %call6, i64 %tget), !dbg !120
  br label %for.inc, !dbg !120

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !120
  %i.next = add i64 %i.cur, 1, !dbg !120
  store i64 %i.next, ptr %i, align 8, !dbg !120
  br label %for.cond, !dbg !120

for.end:                                          ; preds = %for.cond
  %self22 = load i64, ptr %self, align 8, !dbg !121, !tbaa !9
  %s.ptr23 = inttoptr i64 %self22 to ptr, !dbg !121
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !121
  %locals = load i64, ptr %field24, align 8, !dbg !121
  %call25 = call i64 @List.len(i64 %locals), !dbg !121
  %i26 = alloca i64, align 8, !dbg !121
  store i64 0, ptr %i26, align 8, !dbg !121
  br label %for.cond27, !dbg !121

for.cond27:                                       ; preds = %for.inc29, %for.end
  %i31 = load i64, ptr %i26, align 8, !dbg !121
  %cmp32 = icmp slt i64 %i31, %call25, !dbg !121
  br i1 %cmp32, label %for.body28, label %for.end30, !dbg !121

for.body28:                                       ; preds = %for.cond27
  %self33 = load i64, ptr %self, align 8, !dbg !121, !tbaa !9
  %s.ptr34 = inttoptr i64 %self33 to ptr, !dbg !121
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !121
  %locals36 = load i64, ptr %field35, align 8, !dbg !121
  %i37 = load i64, ptr %i26, align 8, !dbg !121, !tbaa !9
  %tget38 = call i64 @__typed_list_get_8(i64 %locals36, i64 %i37), !dbg !121
  %call39 = call i64 @List.push(i64 %call8, i64 %tget38), !dbg !121
  br label %for.inc29, !dbg !121

for.inc29:                                        ; preds = %for.body28
  %i.cur40 = load i64, ptr %i26, align 8, !dbg !121
  %i.next41 = add i64 %i.cur40, 1, !dbg !121
  store i64 %i.next41, ptr %i26, align 8, !dbg !121
  br label %for.cond27, !dbg !121

for.end30:                                        ; preds = %for.cond27
  %self42 = load i64, ptr %self, align 8, !dbg !122, !tbaa !9
  %s.ptr43 = inttoptr i64 %self42 to ptr, !dbg !122
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 8, !dbg !122
  %next_block_id = load i64, ptr %field44, align 8, !dbg !122
  %bid = alloca i64, align 8, !dbg !122
  store i64 0, ptr %bid, align 8, !dbg !122
  br label %for.cond45, !dbg !122

for.cond45:                                       ; preds = %for.inc47, %for.end30
  %i49 = load i64, ptr %bid, align 8, !dbg !122
  %cmp50 = icmp slt i64 %i49, %next_block_id, !dbg !122
  br i1 %cmp50, label %for.body46, label %for.end48, !dbg !122

for.body46:                                       ; preds = %for.cond45
  %blk = alloca i64, align 8, !dbg !123
  %bid51 = load i64, ptr %bid, align 8, !dbg !123, !tbaa !9
  %self52 = load i64, ptr %self, align 8, !dbg !123, !tbaa !9
  %s.ptr53 = inttoptr i64 %self52 to ptr, !dbg !123
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 5, !dbg !123
  %block_labels = load i64, ptr %field54, align 8, !dbg !123
  %bid55 = load i64, ptr %bid, align 8, !dbg !123, !tbaa !9
  %tget56 = call i64 @__typed_list_get_8(i64 %block_labels, i64 %bid55), !dbg !123
  %call57 = call i64 @new_block(i64 %bid51, i64 %tget56), !dbg !123
  store i64 %call57, ptr %blk, align 8, !dbg !123, !tbaa !9
    #dbg_declare(ptr %blk, !110, !DIExpression(), !124)
  %blk58 = load i64, ptr %blk, align 8, !dbg !125, !tbaa !9
  %call59 = call i64 @MirBlock.__field_get_stmts(i64 %blk58), !dbg !125
  %blk_stmts = alloca i64, align 8, !dbg !125
  store i64 %call59, ptr %blk_stmts, align 8, !dbg !125
    #dbg_declare(ptr %blk_stmts, !111, !DIExpression(), !126)
  %self60 = load i64, ptr %self, align 8, !dbg !127, !tbaa !9
  %s.ptr61 = inttoptr i64 %self60 to ptr, !dbg !127
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 10, !dbg !127
  %all_stmts = load i64, ptr %field62, align 8, !dbg !127
  %call63 = call i64 @List.len(i64 %all_stmts), !dbg !127
  %si = alloca i64, align 8, !dbg !127
  store i64 0, ptr %si, align 8, !dbg !127
  br label %for.cond64, !dbg !127

for.inc47:                                        ; preds = %for.end67
  %i.cur94 = load i64, ptr %bid, align 8, !dbg !127
  %i.next95 = add i64 %i.cur94, 1, !dbg !127
  store i64 %i.next95, ptr %bid, align 8, !dbg !127
  br label %for.cond45, !dbg !127

for.end48:                                        ; preds = %for.cond45
  %body96 = load i64, ptr %body, align 8, !dbg !128, !tbaa !9
  ret i64 %body96, !dbg !128

for.cond64:                                       ; preds = %for.inc66, %for.body46
  %i68 = load i64, ptr %si, align 8, !dbg !127
  %cmp69 = icmp slt i64 %i68, %call63, !dbg !127
  br i1 %cmp69, label %for.body65, label %for.end67, !dbg !127

for.body65:                                       ; preds = %for.cond64
  %self70 = load i64, ptr %self, align 8, !dbg !127, !tbaa !9
  %s.ptr71 = inttoptr i64 %self70 to ptr, !dbg !127
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 11, !dbg !127
  %stmt_block_ids = load i64, ptr %field72, align 8, !dbg !127
  %si73 = load i64, ptr %si, align 8, !dbg !127, !tbaa !9
  %tget74 = call i64 @__typed_list_get_8(i64 %stmt_block_ids, i64 %si73), !dbg !127
  %bid75 = load i64, ptr %bid, align 8, !dbg !127, !tbaa !9
  %eq = icmp eq i64 %tget74, %bid75, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

for.inc66:                                        ; preds = %merge
  %i.cur83 = load i64, ptr %si, align 8, !dbg !127
  %i.next84 = add i64 %i.cur83, 1, !dbg !127
  store i64 %i.next84, ptr %si, align 8, !dbg !127
  br label %for.cond64, !dbg !127

for.end67:                                        ; preds = %for.cond64
  %blk85 = load i64, ptr %blk, align 8, !dbg !127, !tbaa !9
  %self86 = load i64, ptr %self, align 8, !dbg !127, !tbaa !9
  %s.ptr87 = inttoptr i64 %self86 to ptr, !dbg !127
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 6, !dbg !127
  %block_terminators = load i64, ptr %field88, align 8, !dbg !127
  %bid89 = load i64, ptr %bid, align 8, !dbg !127, !tbaa !9
  %tget90 = call i64 @__typed_list_get_8(i64 %block_terminators, i64 %bid89), !dbg !127
  %call91 = call i64 @MirBlock.__field_set_terminator(i64 %blk85, i64 %tget90), !dbg !127
  %blk92 = load i64, ptr %blk, align 8, !dbg !127, !tbaa !9
  %call93 = call i64 @List.push(i64 %call10, i64 %blk92), !dbg !127
  br label %for.inc47, !dbg !127

then:                                             ; preds = %for.body65
  %self76 = load i64, ptr %self, align 8, !dbg !127, !tbaa !9
  %s.ptr77 = inttoptr i64 %self76 to ptr, !dbg !127
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 10, !dbg !127
  %all_stmts79 = load i64, ptr %field78, align 8, !dbg !127
  %si80 = load i64, ptr %si, align 8, !dbg !127, !tbaa !9
  %tget81 = call i64 @__typed_list_get_8(i64 %all_stmts79, i64 %si80), !dbg !127
  %call82 = call i64 @List.push(i64 %call59, i64 %tget81), !dbg !127
  br label %merge, !dbg !127

else:                                             ; preds = %for.body65
  br label %merge, !dbg !127

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call82, %then ], [ 0, %else ], !dbg !127
  br label %for.inc66, !dbg !127
}

declare i64 @new_body(i64, i64)

declare i64 @MirBody.__field_get_params(i64)

declare i64 @MirBody.__field_get_locals(i64)

declare i64 @MirBody.__field_get_blocks(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @new_block(i64, i64)

declare i64 @MirBlock.__field_get_stmts(i64)

declare i64 @MirBlock.__field_set_terminator(i64, i64)

define i64 @MirBuilder.get_fn_name(i64 %0) !dbg !129 {
entry:
  %self = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %self, align 8, !dbg !128
  %self1 = load i64, ptr %self, align 8, !dbg !130, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !130
  %name = load i64, ptr %field, align 8, !dbg !130
  ret i64 %name, !dbg !130
}

define i64 @MirBuilder.get_block_count(i64 %0) !dbg !131 {
entry:
  %self = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %self, align 8, !dbg !130
  %self1 = load i64, ptr %self, align 8, !dbg !132, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !132
  %next_block_id = load i64, ptr %field, align 8, !dbg !132
  ret i64 %next_block_id, !dbg !132
}

define i64 @MirBuilder.get_local_count(i64 %0) !dbg !133 {
entry:
  %self = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %self, align 8, !dbg !132
  %self1 = load i64, ptr %self, align 8, !dbg !134, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !134
  %locals = load i64, ptr %field, align 8, !dbg !134
  %call = call i64 @List.len(i64 %locals), !dbg !134
  ret i64 %call, !dbg !134
}

define i64 @MirBuilder.get_param_count(i64 %0) !dbg !135 {
entry:
  %self = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %self, align 8, !dbg !134
  %self1 = load i64, ptr %self, align 8, !dbg !136, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !136
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !136
  %params = load i64, ptr %field, align 8, !dbg !136
  %call = call i64 @List.len(i64 %params), !dbg !136
  ret i64 %call, !dbg !136
}

define i64 @MirBuilder.get_stmt_count(i64 %0) !dbg !137 {
entry:
  %self = alloca i64, align 8, !dbg !136
  store i64 %0, ptr %self, align 8, !dbg !136
  %self1 = load i64, ptr %self, align 8, !dbg !138, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !138
  %all_stmts = load i64, ptr %field, align 8, !dbg !138
  %call = call i64 @List.len(i64 %all_stmts), !dbg !138
  ret i64 %call, !dbg !138
}

define i64 @MirBuilder.create_block(i64 %0, i64 %1) !dbg !139 {
entry:
  %self = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %self, align 8, !dbg !138
  %label = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %label, align 8, !dbg !138
  %self1 = load i64, ptr %self, align 8, !dbg !142, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !142
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !142
  %next_block_id = load i64, ptr %field, align 8, !dbg !142
  %id = alloca i64, align 8, !dbg !142
  store i64 %next_block_id, ptr %id, align 8, !dbg !142
    #dbg_declare(ptr %id, !141, !DIExpression(), !143)
  %self2 = load i64, ptr %self, align 8, !dbg !144, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !144
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 8, !dbg !144
  %next_block_id5 = load i64, ptr %field4, align 8, !dbg !144
  %add = add i64 %next_block_id5, 1, !dbg !144
  %self6 = load i64, ptr %self, align 8, !dbg !144, !tbaa !9
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !144
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 8, !dbg !144
  store i64 %add, ptr %field8, align 8, !dbg !144
  %self9 = load i64, ptr %self, align 8, !dbg !144, !tbaa !9
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !144
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 5, !dbg !144
  %block_labels = load i64, ptr %field11, align 8, !dbg !144
  %label12 = load i64, ptr %label, align 8, !dbg !144, !tbaa !9
  %call = call i64 @List.push(i64 %block_labels, i64 %label12), !dbg !144
  %self13 = load i64, ptr %self, align 8, !dbg !144, !tbaa !9
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !144
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 6, !dbg !144
  %block_terminators = load i64, ptr %field15, align 8, !dbg !144
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !144
  %field16 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !144
  store i64 0, ptr %field16, align 8, !dbg !144
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !144
  %call17 = call i64 @List.push(i64 %block_terminators, i64 %struct.i64), !dbg !144
  %self18 = load i64, ptr %self, align 8, !dbg !144, !tbaa !9
  %s.ptr19 = inttoptr i64 %self18 to ptr, !dbg !144
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 7, !dbg !144
  %block_terminated = load i64, ptr %field20, align 8, !dbg !144
  %call21 = call i64 @List.push(i64 %block_terminated, i64 0), !dbg !144
  ret i64 %next_block_id, !dbg !145
}

define i64 @MirBuilder.switch_to_block(i64 %0, i64 %1) !dbg !89 {
entry:
  %self = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %self, align 8, !dbg !145
  %block_id = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %block_id, align 8, !dbg !145
  %block_id1 = load i64, ptr %block_id, align 8, !dbg !88, !tbaa !9
  %self2 = load i64, ptr %self, align 8, !dbg !88, !tbaa !9
  %s.ptr = inttoptr i64 %self2 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !88
  store i64 %block_id1, ptr %field, align 8, !dbg !88
  ret i64 %block_id1, !dbg !88
}

declare i64 @List.new()

define i64 @MirBuilder.new_temp(i64 %0, i64 %1) !dbg !46 {
entry:
  %self = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %self, align 8, !dbg !77
  %typ = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %typ, align 8, !dbg !77
  %self1 = load i64, ptr %self, align 8, !dbg !146, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !146
  %next_local_id = load i64, ptr %field, align 8, !dbg !146
  %id = alloca i64, align 8, !dbg !146
  store i64 %next_local_id, ptr %id, align 8, !dbg !146
    #dbg_declare(ptr %id, !48, !DIExpression(), !147)
  %self2 = load i64, ptr %self, align 8, !dbg !148, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !148
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !148
  %next_local_id5 = load i64, ptr %field4, align 8, !dbg !148
  %add = add i64 %next_local_id5, 1, !dbg !148
  %self6 = load i64, ptr %self, align 8, !dbg !148, !tbaa !9
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !148
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 4, !dbg !148
  store i64 %add, ptr %field8, align 8, !dbg !148
  %istr = call i64 @__vela_i64_to_string(i64 %next_local_id), !dbg !149
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %istr), !dbg !149
  %name = alloca i64, align 8, !dbg !149
  store i64 %concat, ptr %name, align 8, !dbg !149
    #dbg_declare(ptr %name, !49, !DIExpression(), !150)
  %self9 = load i64, ptr %self, align 8, !dbg !149, !tbaa !9
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !149
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !149
  %locals = load i64, ptr %field11, align 8, !dbg !149
  %typ12 = load i64, ptr %typ, align 8, !dbg !149, !tbaa !9
  %call = call i64 @new_local(i64 %next_local_id, i64 %concat, i64 %typ12, i64 2), !dbg !149
  %call13 = call i64 @List.push(i64 %locals, i64 %call), !dbg !149
  ret i64 %next_local_id, !dbg !45
}

declare i64 @__vela_string_concat(i64, i64)

define i64 @MirBuilder.resolve_binding(i64 %0, i64 %1) !dbg !82 {
entry:
  %self = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %self, align 8, !dbg !53
  %binding_id = alloca i64, align 8, !dbg !53
  store i64 %1, ptr %binding_id, align 8, !dbg !53
  %i = alloca i64, align 8, !dbg !151
  %self1 = load i64, ptr %self, align 8, !dbg !151, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !151
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !151
  %binding_ids = load i64, ptr %field, align 8, !dbg !151
  %call = call i64 @List.len(i64 %binding_ids), !dbg !151
  store i64 %call, ptr %i, align 8, !dbg !151, !tbaa !9
    #dbg_declare(ptr %i, !84, !DIExpression(), !152)
  %self2 = load i64, ptr %self, align 8, !dbg !153, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !153
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 14, !dbg !153
  %binding_ids5 = load i64, ptr %field4, align 8, !dbg !153
  %call6 = call i64 @List.len(i64 %binding_ids5), !dbg !153
  %_ = alloca i64, align 8, !dbg !153
  store i64 0, ptr %_, align 8, !dbg !153
  br label %for.cond, !dbg !153

for.cond:                                         ; preds = %for.inc, %entry
  %i7 = load i64, ptr %_, align 8, !dbg !153
  %cmp = icmp slt i64 %i7, %call6, !dbg !153
  br i1 %cmp, label %for.body, label %for.end, !dbg !153

for.body:                                         ; preds = %for.cond
  %i8 = load i64, ptr %i, align 8, !dbg !154, !tbaa !9
  %sub = sub i64 %i8, 1, !dbg !154
  store i64 %sub, ptr %i, align 8, !dbg !154, !tbaa !9
  %self9 = load i64, ptr %self, align 8, !dbg !154, !tbaa !9
  %s.ptr10 = inttoptr i64 %self9 to ptr, !dbg !154
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 14, !dbg !154
  %binding_ids12 = load i64, ptr %field11, align 8, !dbg !154
  %i13 = load i64, ptr %i, align 8, !dbg !154, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %binding_ids12, i64 %i13), !dbg !154
  %binding_id14 = load i64, ptr %binding_id, align 8, !dbg !154, !tbaa !9
  %eq = icmp eq i64 %tget, %binding_id14, !dbg !154
  %eq.i64 = zext i1 %eq to i64, !dbg !154
  %cond = trunc i64 %eq.i64 to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %_, align 8, !dbg !155
  %i.next = add i64 %i.cur, 1, !dbg !155
  store i64 %i.next, ptr %_, align 8, !dbg !155
  br label %for.cond, !dbg !155

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !81

then:                                             ; preds = %for.body
  %self15 = load i64, ptr %self, align 8, !dbg !155, !tbaa !9
  %s.ptr16 = inttoptr i64 %self15 to ptr, !dbg !155
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 15, !dbg !155
  %local_ids = load i64, ptr %field17, align 8, !dbg !155
  %i18 = load i64, ptr %i, align 8, !dbg !155, !tbaa !9
  %tget19 = call i64 @__typed_list_get_8(i64 %local_ids, i64 %i18), !dbg !155
  ret i64 %tget19, !dbg !155

else:                                             ; preds = %for.body
  br label %merge, !dbg !155

merge:                                            ; preds = %else
  br label %for.inc, !dbg !155
}

declare i64 @mk_assign(i64, i64, i64)

define i64 @MirBuilder.emit_call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !156 {
entry:
  %self = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %self, align 8, !dbg !86
  %dest = alloca i64, align 8, !dbg !86
  store i64 %1, ptr %dest, align 8, !dbg !86
  %func_name = alloca i64, align 8, !dbg !86
  store i64 %2, ptr %func_name, align 8, !dbg !86
  %args = alloca i64, align 8, !dbg !86
  store i64 %3, ptr %args, align 8, !dbg !86
  %ret_type = alloca i64, align 8, !dbg !86
  store i64 %4, ptr %ret_type, align 8, !dbg !86
  %pos = alloca i64, align 8, !dbg !86
  store i64 %5, ptr %pos, align 8, !dbg !86
  %self1 = load i64, ptr %self, align 8, !dbg !86, !tbaa !9
  %call = call i64 @MirBuilder.current_block_terminated(i64 %self1), !dbg !86
  %cond = trunc i64 %call to i1, !dbg !86
  br i1 %cond, label %then, label %else, !dbg !86

then:                                             ; preds = %entry
  ret i64 0, !dbg !159

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !160, !tbaa !9
  %dest3 = load i64, ptr %dest, align 8, !dbg !160, !tbaa !9
  %func_name4 = load i64, ptr %func_name, align 8, !dbg !160, !tbaa !9
  %args5 = load i64, ptr %args, align 8, !dbg !160, !tbaa !9
  %ret_type6 = load i64, ptr %ret_type, align 8, !dbg !160, !tbaa !9
  %call7 = call i64 @call_with_dest(i64 %pos2, i64 %dest3, i64 %func_name4, i64 %args5, i64 %ret_type6), !dbg !160
  %stmt = alloca i64, align 8, !dbg !160
  store i64 %call7, ptr %stmt, align 8, !dbg !160
    #dbg_declare(ptr %stmt, !158, !DIExpression(), !161)
  %self8 = load i64, ptr %self, align 8, !dbg !160, !tbaa !9
  %s.ptr = inttoptr i64 %self8 to ptr, !dbg !160
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !160
  %all_stmts = load i64, ptr %field, align 8, !dbg !160
  %call9 = call i64 @List.push(i64 %all_stmts, i64 %call7), !dbg !160
  %self10 = load i64, ptr %self, align 8, !dbg !160, !tbaa !9
  %s.ptr11 = inttoptr i64 %self10 to ptr, !dbg !160
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 11, !dbg !160
  %stmt_block_ids = load i64, ptr %field12, align 8, !dbg !160
  %self13 = load i64, ptr %self, align 8, !dbg !160, !tbaa !9
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !160
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 9, !dbg !160
  %current_block = load i64, ptr %field15, align 8, !dbg !160
  %call16 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !160
  ret i64 %call16, !dbg !160
}

declare i64 @call_with_dest(i64, i64, i64, i64, i64)

define i64 @MirBuilder.emit_void_call(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !101 {
entry:
  %self = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %self, align 8, !dbg !160
  %func_name = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %func_name, align 8, !dbg !160
  %args = alloca i64, align 8, !dbg !160
  store i64 %2, ptr %args, align 8, !dbg !160
  %pos = alloca i64, align 8, !dbg !160
  store i64 %3, ptr %pos, align 8, !dbg !160
  %self1 = load i64, ptr %self, align 8, !dbg !160, !tbaa !9
  %call = call i64 @MirBuilder.current_block_terminated(i64 %self1), !dbg !160
  %cond = trunc i64 %call to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret i64 0, !dbg !162

else:                                             ; preds = %entry
  br label %merge, !dbg !162

merge:                                            ; preds = %else
  %pos2 = load i64, ptr %pos, align 8, !dbg !100, !tbaa !9
  %func_name3 = load i64, ptr %func_name, align 8, !dbg !100, !tbaa !9
  %args4 = load i64, ptr %args, align 8, !dbg !100, !tbaa !9
  %call5 = call i64 @void_call(i64 %pos2, i64 %func_name3, i64 %args4), !dbg !100
  %stmt = alloca i64, align 8, !dbg !100
  store i64 %call5, ptr %stmt, align 8, !dbg !100
    #dbg_declare(ptr %stmt, !103, !DIExpression(), !163)
  %self6 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %s.ptr = inttoptr i64 %self6 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !100
  %all_stmts = load i64, ptr %field, align 8, !dbg !100
  %call7 = call i64 @List.push(i64 %all_stmts, i64 %call5), !dbg !100
  %self8 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %s.ptr9 = inttoptr i64 %self8 to ptr, !dbg !100
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 11, !dbg !100
  %stmt_block_ids = load i64, ptr %field10, align 8, !dbg !100
  %self11 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %s.ptr12 = inttoptr i64 %self11 to ptr, !dbg !100
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 9, !dbg !100
  %current_block = load i64, ptr %field13, align 8, !dbg !100
  %call14 = call i64 @List.push(i64 %stmt_block_ids, i64 %current_block), !dbg !100
  ret i64 %call14, !dbg !100
}

declare i64 @void_call(i64, i64, i64)

define i64 @MirBuilder.emit_goto(i64 %0, i64 %1) !dbg !164 {
entry:
  %self = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %self, align 8, !dbg !100
  %target = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %target, align 8, !dbg !100
  %self1 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !100
  %target2 = load i64, ptr %target, align 8, !dbg !100, !tbaa !9
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !100
  store i64 %target2, ptr %field, align 8, !dbg !100
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !100
  %shl = shl i64 %struct.i64, 8, !dbg !100
  %enum = or i64 %shl, 1, !dbg !100
  %call = call i64 @MirBuilder.terminate_block(i64 %self1, i64 %enum), !dbg !100
  ret i64 %call, !dbg !100
}

define i64 @MirBuilder.emit_branch(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !165 {
entry:
  %self = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %self, align 8, !dbg !100
  %cond = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %cond, align 8, !dbg !100
  %then_blk = alloca i64, align 8, !dbg !100
  store i64 %2, ptr %then_blk, align 8, !dbg !100
  %else_blk = alloca i64, align 8, !dbg !100
  store i64 %3, ptr %else_blk, align 8, !dbg !100
  %self1 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !100
  %cond2 = load i64, ptr %cond, align 8, !dbg !100, !tbaa !9
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !100
  store i64 %cond2, ptr %field, align 8, !dbg !100
  %then_blk3 = load i64, ptr %then_blk, align 8, !dbg !100, !tbaa !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !100
  store i64 %then_blk3, ptr %field4, align 8, !dbg !100
  %else_blk5 = load i64, ptr %else_blk, align 8, !dbg !100, !tbaa !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !100
  store i64 %else_blk5, ptr %field6, align 8, !dbg !100
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !100
  %shl = shl i64 %struct.i64, 8, !dbg !100
  %enum = or i64 %shl, 2, !dbg !100
  %call = call i64 @MirBuilder.terminate_block(i64 %self1, i64 %enum), !dbg !100
  ret i64 %call, !dbg !100
}

define i64 @MirBuilder.push_loop(i64 %0, i64 %1, i64 %2) !dbg !166 {
entry:
  %self = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %self, align 8, !dbg !100
  %cond_block = alloca i64, align 8, !dbg !100
  store i64 %1, ptr %cond_block, align 8, !dbg !100
  %exit_block = alloca i64, align 8, !dbg !100
  store i64 %2, ptr %exit_block, align 8, !dbg !100
  %self1 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !100
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !100
  %cond_block2 = load i64, ptr %cond_block, align 8, !dbg !100, !tbaa !9
  %call = call i64 @List.push(i64 %loop_cond_blocks, i64 %cond_block2), !dbg !100
  %self3 = load i64, ptr %self, align 8, !dbg !100, !tbaa !9
  %s.ptr4 = inttoptr i64 %self3 to ptr, !dbg !100
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 13, !dbg !100
  %loop_exit_blocks = load i64, ptr %field5, align 8, !dbg !100
  %exit_block6 = load i64, ptr %exit_block, align 8, !dbg !100, !tbaa !9
  %call7 = call i64 @List.push(i64 %loop_exit_blocks, i64 %exit_block6), !dbg !100
  ret i64 %call7, !dbg !100
}

define i64 @MirBuilder.pop_loop(i64 %0) !dbg !167 {
entry:
  %self = alloca i64, align 8, !dbg !100
  store i64 %0, ptr %self, align 8, !dbg !100
  %self1 = load i64, ptr %self, align 8, !dbg !172, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !172
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !172
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !172
  %call = call i64 @List.len(i64 %loop_cond_blocks), !dbg !172
  %len = alloca i64, align 8, !dbg !172
  store i64 %call, ptr %len, align 8, !dbg !172
    #dbg_declare(ptr %len, !169, !DIExpression(), !173)
  %eq = icmp eq i64 %call, 0, !dbg !172
  %eq.i64 = zext i1 %eq to i64, !dbg !172
  %cond = trunc i64 %eq.i64 to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

then:                                             ; preds = %entry
  ret i64 0, !dbg !174

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else
  %new_conds = alloca i64, align 8, !dbg !175
  %call2 = call i64 @List.new(), !dbg !175
  store i64 %call2, ptr %new_conds, align 8, !dbg !175, !tbaa !9
    #dbg_declare(ptr %new_conds, !170, !DIExpression(), !176)
  %new_exits = alloca i64, align 8, !dbg !177
  %call3 = call i64 @List.new(), !dbg !177
  store i64 %call3, ptr %new_exits, align 8, !dbg !177, !tbaa !9
    #dbg_declare(ptr %new_exits, !171, !DIExpression(), !178)
  %sub = sub i64 %call, 1, !dbg !179
  %i = alloca i64, align 8, !dbg !179
  store i64 0, ptr %i, align 8, !dbg !179
  br label %for.cond, !dbg !179

for.cond:                                         ; preds = %for.inc, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !179
  %cmp = icmp slt i64 %i4, %sub, !dbg !179
  br i1 %cmp, label %for.body, label %for.end, !dbg !179

for.body:                                         ; preds = %for.cond
  %new_conds5 = load i64, ptr %new_conds, align 8, !dbg !179, !tbaa !9
  %self6 = load i64, ptr %self, align 8, !dbg !179, !tbaa !9
  %s.ptr7 = inttoptr i64 %self6 to ptr, !dbg !179
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 12, !dbg !179
  %loop_cond_blocks9 = load i64, ptr %field8, align 8, !dbg !179
  %i10 = load i64, ptr %i, align 8, !dbg !179, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %loop_cond_blocks9, i64 %i10), !dbg !179
  %call11 = call i64 @List.push(i64 %new_conds5, i64 %tget), !dbg !179
  %new_exits12 = load i64, ptr %new_exits, align 8, !dbg !179, !tbaa !9
  %self13 = load i64, ptr %self, align 8, !dbg !179, !tbaa !9
  %s.ptr14 = inttoptr i64 %self13 to ptr, !dbg !179
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 13, !dbg !179
  %loop_exit_blocks = load i64, ptr %field15, align 8, !dbg !179
  %i16 = load i64, ptr %i, align 8, !dbg !179, !tbaa !9
  %tget17 = call i64 @__typed_list_get_8(i64 %loop_exit_blocks, i64 %i16), !dbg !179
  %call18 = call i64 @List.push(i64 %new_exits12, i64 %tget17), !dbg !179
  br label %for.inc, !dbg !179

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !179
  %i.next = add i64 %i.cur, 1, !dbg !179
  store i64 %i.next, ptr %i, align 8, !dbg !179
  br label %for.cond, !dbg !179

for.end:                                          ; preds = %for.cond
  %new_conds19 = load i64, ptr %new_conds, align 8, !dbg !180, !tbaa !9
  %self20 = load i64, ptr %self, align 8, !dbg !180, !tbaa !9
  %s.ptr21 = inttoptr i64 %self20 to ptr, !dbg !180
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 12, !dbg !180
  store i64 %new_conds19, ptr %field22, align 8, !dbg !180
  %new_exits23 = load i64, ptr %new_exits, align 8, !dbg !181, !tbaa !9
  %self24 = load i64, ptr %self, align 8, !dbg !181, !tbaa !9
  %s.ptr25 = inttoptr i64 %self24 to ptr, !dbg !181
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 13, !dbg !181
  store i64 %new_exits23, ptr %field26, align 8, !dbg !181
  ret i64 %new_exits23, !dbg !181
}

define i64 @MirBuilder.loop_cond_target(i64 %0) !dbg !182 {
entry:
  %self = alloca i64, align 8, !dbg !181
  store i64 %0, ptr %self, align 8, !dbg !181
  %self1 = load i64, ptr %self, align 8, !dbg !185, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !185
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12, !dbg !185
  %loop_cond_blocks = load i64, ptr %field, align 8, !dbg !185
  %call = call i64 @List.len(i64 %loop_cond_blocks), !dbg !185
  %len = alloca i64, align 8, !dbg !185
  store i64 %call, ptr %len, align 8, !dbg !185
    #dbg_declare(ptr %len, !184, !DIExpression(), !186)
  %eq = icmp eq i64 %call, 0, !dbg !185
  %eq.i64 = zext i1 %eq to i64, !dbg !185
  %cond = trunc i64 %eq.i64 to i1, !dbg !185
  br i1 %cond, label %then, label %else, !dbg !185

then:                                             ; preds = %entry
  ret i64 0, !dbg !187

else:                                             ; preds = %entry
  br label %merge, !dbg !187

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !188, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !188
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 12, !dbg !188
  %loop_cond_blocks5 = load i64, ptr %field4, align 8, !dbg !188
  %sub = sub i64 %call, 1, !dbg !188
  %tget = call i64 @__typed_list_get_8(i64 %loop_cond_blocks5, i64 %sub), !dbg !188
  ret i64 %tget, !dbg !188
}

define i64 @MirBuilder.loop_exit_target(i64 %0) !dbg !60 {
entry:
  %self = alloca i64, align 8, !dbg !188
  store i64 %0, ptr %self, align 8, !dbg !188
  %self1 = load i64, ptr %self, align 8, !dbg !189, !tbaa !9
  %s.ptr = inttoptr i64 %self1 to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !189
  %loop_exit_blocks = load i64, ptr %field, align 8, !dbg !189
  %call = call i64 @List.len(i64 %loop_exit_blocks), !dbg !189
  %len = alloca i64, align 8, !dbg !189
  store i64 %call, ptr %len, align 8, !dbg !189
    #dbg_declare(ptr %len, !62, !DIExpression(), !190)
  %eq = icmp eq i64 %call, 0, !dbg !189
  %eq.i64 = zext i1 %eq to i64, !dbg !189
  %cond = trunc i64 %eq.i64 to i1, !dbg !189
  br i1 %cond, label %then, label %else, !dbg !189

then:                                             ; preds = %entry
  ret i64 0, !dbg !191

else:                                             ; preds = %entry
  br label %merge, !dbg !191

merge:                                            ; preds = %else
  %self2 = load i64, ptr %self, align 8, !dbg !59, !tbaa !9
  %s.ptr3 = inttoptr i64 %self2 to ptr, !dbg !59
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 13, !dbg !59
  %loop_exit_blocks5 = load i64, ptr %field4, align 8, !dbg !59
  %sub = sub i64 %call, 1, !dbg !59
  %tget = call i64 @__typed_list_get_8(i64 %loop_exit_blocks5, i64 %sub), !dbg !59
  ret i64 %tget, !dbg !59
}

define i64 @MirBuilder.build_stmt(i64 %0, i64 %1) !dbg !192 {
entry:
  %self = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %self, align 8, !dbg !66
  %s = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %s, align 8, !dbg !66
  %self1 = load i64, ptr %self, align 8, !dbg !66, !tbaa !9
  %call = call i64 @MirBuilder.current_block_terminated(i64 %self1), !dbg !66
  %cond = trunc i64 %call to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 0, !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !193, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !193
  store i64 0, ptr %match.res, align 8, !dbg !193
  %tag = and i64 %s2, 255, !dbg !193
  %match.cmp = icmp eq i64 %tag, 0, !dbg !193
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !193

match.end:                                        ; preds = %match.arm67, %match.next65, %match.arm63, %match.arm59, %match.arm55, %match.arm51, %match.arm47, %match.arm41, %match.arm35, %match.arm29, %match.arm23, %match.arm17, %match.arm11, %match.arm5, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !193
  ret i64 %match.val, !dbg !193

match.arm:                                        ; preds = %merge
  %payload = ashr i64 %s2, 8, !dbg !193
  %self3 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %call4 = call i64 @MirBuilder.build_expr_stmt(i64 %self3, i64 %payload), !dbg !193
  store i64 %call4, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next:                                       ; preds = %merge
  %match.cmp6 = icmp eq i64 %tag, 1, !dbg !193
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !193

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %s2, 8, !dbg !193
  %self9 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %call10 = call i64 @MirBuilder.build_var_decl(i64 %self9, i64 %payload8), !dbg !193
  store i64 %call10, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next7:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 2, !dbg !193
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !193

match.arm11:                                      ; preds = %match.next7
  %payload14 = ashr i64 %s2, 8, !dbg !193
  %self15 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %call16 = call i64 @MirBuilder.build_const_decl(i64 %self15, i64 %payload14), !dbg !193
  store i64 %call16, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next13:                                     ; preds = %match.next7
  %match.cmp18 = icmp eq i64 %tag, 3, !dbg !193
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !193

match.arm17:                                      ; preds = %match.next13
  %payload20 = ashr i64 %s2, 8, !dbg !193
  %self21 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %call22 = call i64 @MirBuilder.build_assign_stmt(i64 %self21, i64 %payload20), !dbg !193
  store i64 %call22, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next19:                                     ; preds = %match.next13
  %match.cmp24 = icmp eq i64 %tag, 4, !dbg !193
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !193

match.arm23:                                      ; preds = %match.next19
  %payload26 = ashr i64 %s2, 8, !dbg !193
  %self27 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %call28 = call i64 @MirBuilder.build_return(i64 %self27, i64 %payload26), !dbg !193
  store i64 %call28, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next25:                                     ; preds = %match.next19
  %match.cmp30 = icmp eq i64 %tag, 5, !dbg !193
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !193

match.arm29:                                      ; preds = %match.next25
  %payload32 = ashr i64 %s2, 8, !dbg !193
  %self33 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %call34 = call i64 @MirBuilder.build_loop(i64 %self33, i64 %payload32), !dbg !193
  store i64 %call34, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next31:                                     ; preds = %match.next25
  %match.cmp36 = icmp eq i64 %tag, 6, !dbg !193
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !193

match.arm35:                                      ; preds = %match.next31
  %payload38 = ashr i64 %s2, 8, !dbg !193
  %self39 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %call40 = call i64 @MirBuilder.build_break(i64 %self39, i64 %payload38), !dbg !193
  store i64 %call40, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next37:                                     ; preds = %match.next31
  %match.cmp42 = icmp eq i64 %tag, 7, !dbg !193
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !193

match.arm41:                                      ; preds = %match.next37
  %payload44 = ashr i64 %s2, 8, !dbg !193
  %self45 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %call46 = call i64 @MirBuilder.build_continue(i64 %self45, i64 %payload44), !dbg !193
  store i64 %call46, ptr %match.res, align 8, !dbg !193
  br label %match.end, !dbg !193

match.next43:                                     ; preds = %match.next37
  %match.cmp48 = icmp eq i64 %tag, 8, !dbg !193
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !193

match.arm47:                                      ; preds = %match.next43
  %payload50 = ashr i64 %s2, 8, !dbg !193
  br label %match.end, !dbg !193

match.next49:                                     ; preds = %match.next43
  %match.cmp52 = icmp eq i64 %tag, 9, !dbg !193
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !193

match.arm51:                                      ; preds = %match.next49
  %payload54 = ashr i64 %s2, 8, !dbg !193
  br label %match.end, !dbg !193

match.next53:                                     ; preds = %match.next49
  %match.cmp56 = icmp eq i64 %tag, 10, !dbg !193
  br i1 %match.cmp56, label %match.arm55, label %match.next57, !dbg !193

match.arm55:                                      ; preds = %match.next53
  %payload58 = ashr i64 %s2, 8, !dbg !193
  br label %match.end, !dbg !193

match.next57:                                     ; preds = %match.next53
  %match.cmp60 = icmp eq i64 %tag, 11, !dbg !193
  br i1 %match.cmp60, label %match.arm59, label %match.next61, !dbg !193

match.arm59:                                      ; preds = %match.next57
  %payload62 = ashr i64 %s2, 8, !dbg !193
  br label %match.end, !dbg !193

match.next61:                                     ; preds = %match.next57
  %match.cmp64 = icmp eq i64 %tag, 12, !dbg !193
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !193

match.arm63:                                      ; preds = %match.next61
  %payload66 = ashr i64 %s2, 8, !dbg !193
  br label %match.end, !dbg !193

match.next65:                                     ; preds = %match.next61
  %match.cmp68 = icmp eq i64 %tag, 13, !dbg !193
  br i1 %match.cmp68, label %match.arm67, label %match.end, !dbg !193

match.arm67:                                      ; preds = %match.next65
  %payload69 = ashr i64 %s2, 8, !dbg !193
  br label %match.end, !dbg !193
}

define i64 @MirBuilder.build_expr_stmt(i64 %0, i64 %1) !dbg !194 {
entry:
  %self = alloca i64, align 8, !dbg !193
  store i64 %0, ptr %self, align 8, !dbg !193
  %e = alloca i64, align 8, !dbg !193
  store i64 %1, ptr %e, align 8, !dbg !193
  %self1 = load i64, ptr %self, align 8, !dbg !193, !tbaa !9
  %e2 = load i64, ptr %e, align 8, !dbg !193, !tbaa !9
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !193
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !193
  %expr = load i64, ptr %field, align 8, !dbg !193
  %call = call i64 @MirBuilder.build_expr(i64 %self1, i64 %expr), !dbg !193
  ret i64 %call, !dbg !193
}

define i64 @MirBuilder.build_var_decl(i64 %0, i64 %1) !dbg !195 {
entry:
  %self = alloca i64, align 8, !dbg !193
  store i64 %0, ptr %self, align 8, !dbg !193
  %v = alloca i64, align 8, !dbg !193
  store i64 %1, ptr %v, align 8, !dbg !193
  %v1 = load i64, ptr %v, align 8, !dbg !202, !tbaa !9
  %call = call i64 @VarDeclHirStmt.__field_get_name(i64 %v1), !dbg !202
  %v_name = alloca i64, align 8, !dbg !202
  store i64 %call, ptr %v_name, align 8, !dbg !202
    #dbg_declare(ptr %v_name, !197, !DIExpression(), !203)
  %v2 = load i64, ptr %v, align 8, !dbg !204, !tbaa !9
  %call3 = call i64 @VarDeclHirStmt.__field_get_typ(i64 %v2), !dbg !204
  %v_typ = alloca i64, align 8, !dbg !204
  store i64 %call3, ptr %v_typ, align 8, !dbg !204
    #dbg_declare(ptr %v_typ, !198, !DIExpression(), !205)
  %v4 = load i64, ptr %v, align 8, !dbg !206, !tbaa !9
  %call5 = call i64 @VarDeclHirStmt.__field_get_id(i64 %v4), !dbg !206
  %v_id = alloca i64, align 8, !dbg !206
  store i64 %call5, ptr %v_id, align 8, !dbg !206
    #dbg_declare(ptr %v_id, !199, !DIExpression(), !207)
  %self6 = load i64, ptr %self, align 8, !dbg !208, !tbaa !9
  %call7 = call i64 @MirBuilder.new_named_local(i64 %self6, i64 %call, i64 %call3, i64 1), !dbg !208
  %lid = alloca i64, align 8, !dbg !208
  store i64 %call7, ptr %lid, align 8, !dbg !208
    #dbg_declare(ptr %lid, !200, !DIExpression(), !209)
  %self8 = load i64, ptr %self, align 8, !dbg !208, !tbaa !9
  %call9 = call i64 @MirBuilder.bind(i64 %self8, i64 %call5, i64 %call7), !dbg !208
  %v10 = load i64, ptr %v, align 8, !dbg !208, !tbaa !9
  %s.ptr = inttoptr i64 %v10 to ptr, !dbg !208
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !208
  %init = load i64, ptr %field, align 8, !dbg !208
  %match.res = alloca i64, align 8, !dbg !208
  store i64 0, ptr %match.res, align 8, !dbg !208
  %tag = and i64 %init, 255, !dbg !208
  %tag.val = call i64 @Option.Some(), !dbg !208
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !208
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !208

match.end:                                        ; preds = %match.arm20, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !210
  ret i64 %match.val, !dbg !210

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %init, 8, !dbg !208
  %self11 = load i64, ptr %self, align 8, !dbg !210, !tbaa !9
  %call12 = call i64 @MirBuilder.build_expr(i64 %self11, i64 %payload), !dbg !210
  %val = alloca i64, align 8, !dbg !210
  store i64 %call12, ptr %val, align 8, !dbg !210
    #dbg_declare(ptr %val, !201, !DIExpression(), !211)
  %self13 = load i64, ptr %self, align 8, !dbg !210, !tbaa !9
  %call14 = call i64 @local_place(i64 %call7), !dbg !210
  %call15 = call i64 @use_operand(i64 %call12), !dbg !210
  %v16 = load i64, ptr %v, align 8, !dbg !210, !tbaa !9
  %s.ptr17 = inttoptr i64 %v16 to ptr, !dbg !210
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !210
  %pos = load i64, ptr %field18, align 8, !dbg !210
  %call19 = call i64 @MirBuilder.emit_assign(i64 %self13, i64 %call14, i64 %call15, i64 %pos), !dbg !210
  store i64 %call19, ptr %match.res, align 8, !dbg !210
  br label %match.end, !dbg !210

match.next:                                       ; preds = %entry
  %tag.val21 = call i64 @Option.None(), !dbg !210
  %match.cmp22 = icmp eq i64 %tag, %tag.val21, !dbg !210
  br i1 %match.cmp22, label %match.arm20, label %match.end, !dbg !210

match.arm20:                                      ; preds = %match.next
  br label %match.end, !dbg !210
}

define i64 @MirBuilder.build_const_decl(i64 %0, i64 %1) !dbg !212 {
entry:
  %self = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %self, align 8, !dbg !210
  %c = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %c, align 8, !dbg !210
  %c1 = load i64, ptr %c, align 8, !dbg !219, !tbaa !9
  %call = call i64 @ConstDeclHirStmt.__field_get_name(i64 %c1), !dbg !219
  %c_name = alloca i64, align 8, !dbg !219
  store i64 %call, ptr %c_name, align 8, !dbg !219
    #dbg_declare(ptr %c_name, !214, !DIExpression(), !220)
  %c2 = load i64, ptr %c, align 8, !dbg !221, !tbaa !9
  %call3 = call i64 @ConstDeclHirStmt.__field_get_typ(i64 %c2), !dbg !221
  %c_typ = alloca i64, align 8, !dbg !221
  store i64 %call3, ptr %c_typ, align 8, !dbg !221
    #dbg_declare(ptr %c_typ, !215, !DIExpression(), !222)
  %c4 = load i64, ptr %c, align 8, !dbg !223, !tbaa !9
  %call5 = call i64 @ConstDeclHirStmt.__field_get_id(i64 %c4), !dbg !223
  %c_id = alloca i64, align 8, !dbg !223
  store i64 %call5, ptr %c_id, align 8, !dbg !223
    #dbg_declare(ptr %c_id, !216, !DIExpression(), !224)
  %self6 = load i64, ptr %self, align 8, !dbg !225, !tbaa !9
  %call7 = call i64 @MirBuilder.new_named_local(i64 %self6, i64 %call, i64 %call3, i64 1), !dbg !225
  %lid = alloca i64, align 8, !dbg !225
  store i64 %call7, ptr %lid, align 8, !dbg !225
    #dbg_declare(ptr %lid, !217, !DIExpression(), !226)
  %self8 = load i64, ptr %self, align 8, !dbg !225, !tbaa !9
  %call9 = call i64 @MirBuilder.bind(i64 %self8, i64 %call5, i64 %call7), !dbg !225
  %self10 = load i64, ptr %self, align 8, !dbg !227, !tbaa !9
  %c11 = load i64, ptr %c, align 8, !dbg !227, !tbaa !9
  %s.ptr = inttoptr i64 %c11 to ptr, !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !227
  %init = load i64, ptr %field, align 8, !dbg !227
  %call12 = call i64 @MirBuilder.build_expr(i64 %self10, i64 %init), !dbg !227
  %val = alloca i64, align 8, !dbg !227
  store i64 %call12, ptr %val, align 8, !dbg !227
    #dbg_declare(ptr %val, !218, !DIExpression(), !228)
  %self13 = load i64, ptr %self, align 8, !dbg !227, !tbaa !9
  %call14 = call i64 @local_place(i64 %call7), !dbg !227
  %call15 = call i64 @use_operand(i64 %call12), !dbg !227
  %c16 = load i64, ptr %c, align 8, !dbg !227, !tbaa !9
  %s.ptr17 = inttoptr i64 %c16 to ptr, !dbg !227
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !227
  %pos = load i64, ptr %field18, align 8, !dbg !227
  %call19 = call i64 @MirBuilder.emit_assign(i64 %self13, i64 %call14, i64 %call15, i64 %pos), !dbg !227
  ret i64 %call19, !dbg !227
}

define i64 @MirBuilder.build_assign_stmt(i64 %0, i64 %1) !dbg !229 {
entry:
  %self = alloca i64, align 8, !dbg !227
  store i64 %0, ptr %self, align 8, !dbg !227
  %a = alloca i64, align 8, !dbg !227
  store i64 %1, ptr %a, align 8, !dbg !227
  %self1 = load i64, ptr %self, align 8, !dbg !233, !tbaa !9
  %a2 = load i64, ptr %a, align 8, !dbg !233, !tbaa !9
  %s.ptr = inttoptr i64 %a2 to ptr, !dbg !233
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !233
  %value = load i64, ptr %field, align 8, !dbg !233
  %call = call i64 @MirBuilder.build_expr(i64 %self1, i64 %value), !dbg !233
  %val = alloca i64, align 8, !dbg !233
  store i64 %call, ptr %val, align 8, !dbg !233
    #dbg_declare(ptr %val, !231, !DIExpression(), !234)
  %self3 = load i64, ptr %self, align 8, !dbg !235, !tbaa !9
  %a4 = load i64, ptr %a, align 8, !dbg !235, !tbaa !9
  %s.ptr5 = inttoptr i64 %a4 to ptr, !dbg !235
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !235
  %target = load i64, ptr %field6, align 8, !dbg !235
  %call7 = call i64 @MirBuilder.build_place(i64 %self3, i64 %target), !dbg !235
  %dest = alloca i64, align 8, !dbg !235
  store i64 %call7, ptr %dest, align 8, !dbg !235
    #dbg_declare(ptr %dest, !232, !DIExpression(), !236)
  %self8 = load i64, ptr %self, align 8, !dbg !235, !tbaa !9
  %call9 = call i64 @use_operand(i64 %call), !dbg !235
  %a10 = load i64, ptr %a, align 8, !dbg !235, !tbaa !9
  %s.ptr11 = inttoptr i64 %a10 to ptr, !dbg !235
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !235
  %pos = load i64, ptr %field12, align 8, !dbg !235
  %call13 = call i64 @MirBuilder.emit_assign(i64 %self8, i64 %call7, i64 %call9, i64 %pos), !dbg !235
  ret i64 %call13, !dbg !235
}

define i64 @MirBuilder.build_return(i64 %0, i64 %1) !dbg !237 {
entry:
  %self = alloca i64, align 8, !dbg !235
  store i64 %0, ptr %self, align 8, !dbg !235
  %r = alloca i64, align 8, !dbg !235
  store i64 %1, ptr %r, align 8, !dbg !235
  %r1 = load i64, ptr %r, align 8, !dbg !235, !tbaa !9
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !235
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !235
  %value = load i64, ptr %field, align 8, !dbg !235
  %match.res = alloca i64, align 8, !dbg !235
  store i64 0, ptr %match.res, align 8, !dbg !235
  %tag = and i64 %value, 255, !dbg !235
  %tag.val = call i64 @Option.Some(), !dbg !235
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !235
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !235

match.end:                                        ; preds = %match.arm16, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !240
  ret i64 %match.val, !dbg !240

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %value, 8, !dbg !235
  %self2 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %call = call i64 @MirBuilder.build_expr(i64 %self2, i64 %payload), !dbg !240
  %val = alloca i64, align 8, !dbg !240
  store i64 %call, ptr %val, align 8, !dbg !240
    #dbg_declare(ptr %val, !239, !DIExpression(), !241)
  %self3 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %call4 = call i64 @local_place(i64 0), !dbg !240
  %call5 = call i64 @use_operand(i64 %call), !dbg !240
  %r6 = load i64, ptr %r, align 8, !dbg !240, !tbaa !9
  %s.ptr7 = inttoptr i64 %r6 to ptr, !dbg !240
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !240
  %pos = load i64, ptr %field8, align 8, !dbg !240
  %call9 = call i64 @MirBuilder.emit_assign(i64 %self3, i64 %call4, i64 %call5, i64 %pos), !dbg !240
  %self10 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !240
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !240
  store i64 1, ptr %field11, align 8, !dbg !240
  %call12 = call i64 @local_place(i64 0), !dbg !240
  %call13 = call i64 @place_operand(i64 %call12), !dbg !240
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !240
  store i64 %call13, ptr %field14, align 8, !dbg !240
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !240
  %shl = shl i64 %struct.i64, 8, !dbg !240
  %enum = or i64 %shl, 3, !dbg !240
  %call15 = call i64 @MirBuilder.terminate_block(i64 %self10, i64 %enum), !dbg !240
  store i64 %call15, ptr %match.res, align 8, !dbg !240
  br label %match.end, !dbg !240

match.next:                                       ; preds = %entry
  %tag.val17 = call i64 @Option.None(), !dbg !240
  %match.cmp18 = icmp eq i64 %tag, %tag.val17, !dbg !240
  br i1 %match.cmp18, label %match.arm16, label %match.end, !dbg !240

match.arm16:                                      ; preds = %match.next
  %self19 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %call20 = call i64 @MirBuilder.terminate_void_return(i64 %self19), !dbg !240
  store i64 %call20, ptr %match.res, align 8, !dbg !240
  br label %match.end, !dbg !240
}

define i64 @MirBuilder.build_loop(i64 %0, i64 %1) !dbg !242 {
entry:
  %self = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %self, align 8, !dbg !240
  %l = alloca i64, align 8, !dbg !240
  store i64 %1, ptr %l, align 8, !dbg !240
  %l1 = load i64, ptr %l, align 8, !dbg !240, !tbaa !9
  %s.ptr = inttoptr i64 %l1 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !240
  %cond = load i64, ptr %field, align 8, !dbg !240
  %match.res = alloca i64, align 8, !dbg !240
  store i64 0, ptr %match.res, align 8, !dbg !240
  %tag = and i64 %cond, 255, !dbg !240
  %tag.val = call i64 @Option.Some(), !dbg !240
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !240
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !240

match.end:                                        ; preds = %match.arm4, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !240
  ret i64 %match.val, !dbg !240

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %cond, 8, !dbg !240
  %self2 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %l3 = load i64, ptr %l, align 8, !dbg !240, !tbaa !9
  %call = call i64 @MirBuilder.build_while_loop(i64 %self2, i64 %l3), !dbg !240
  store i64 %call, ptr %match.res, align 8, !dbg !240
  br label %match.end, !dbg !240

match.next:                                       ; preds = %entry
  %tag.val5 = call i64 @Option.None(), !dbg !240
  %match.cmp6 = icmp eq i64 %tag, %tag.val5, !dbg !240
  br i1 %match.cmp6, label %match.arm4, label %match.end, !dbg !240

match.arm4:                                       ; preds = %match.next
  %self7 = load i64, ptr %self, align 8, !dbg !240, !tbaa !9
  %l8 = load i64, ptr %l, align 8, !dbg !240, !tbaa !9
  %call9 = call i64 @MirBuilder.build_infinite_loop(i64 %self7, i64 %l8), !dbg !240
  store i64 %call9, ptr %match.res, align 8, !dbg !240
  br label %match.end, !dbg !240
}

define i64 @MirBuilder.build_break(i64 %0, i64 %1) !dbg !243 {
entry:
  %self = alloca i64, align 8, !dbg !246
  store i64 %0, ptr %self, align 8, !dbg !246
  %b = alloca i64, align 8, !dbg !246
  store i64 %1, ptr %b, align 8, !dbg !246
  %self1 = load i64, ptr %self, align 8, !dbg !251, !tbaa !9
  %call = call i64 @MirBuilder.loop_exit_target(i64 %self1), !dbg !251
  %target = alloca i64, align 8, !dbg !251
  store i64 %call, ptr %target, align 8, !dbg !251
    #dbg_declare(ptr %target, !245, !DIExpression(), !252)
  %self2 = load i64, ptr %self, align 8, !dbg !251, !tbaa !9
  %call3 = call i64 @MirBuilder.emit_goto(i64 %self2, i64 %call), !dbg !251
  ret i64 %call3, !dbg !251
}

define i64 @MirBuilder.build_continue(i64 %0, i64 %1) !dbg !253 {
entry:
  %self = alloca i64, align 8, !dbg !251
  store i64 %0, ptr %self, align 8, !dbg !251
  %c = alloca i64, align 8, !dbg !251
  store i64 %1, ptr %c, align 8, !dbg !251
  %self1 = load i64, ptr %self, align 8, !dbg !256, !tbaa !9
  %call = call i64 @MirBuilder.loop_cond_target(i64 %self1), !dbg !256
  %target = alloca i64, align 8, !dbg !256
  store i64 %call, ptr %target, align 8, !dbg !256
    #dbg_declare(ptr %target, !255, !DIExpression(), !257)
  %self2 = load i64, ptr %self, align 8, !dbg !256, !tbaa !9
  %call3 = call i64 @MirBuilder.emit_goto(i64 %self2, i64 %call), !dbg !256
  ret i64 %call3, !dbg !256
}

declare i64 @VarDeclHirStmt.__field_get_name(i64)

declare i64 @VarDeclHirStmt.__field_get_typ(i64)

declare i64 @VarDeclHirStmt.__field_get_id(i64)

declare i64 @ConstDeclHirStmt.__field_get_name(i64)

declare i64 @ConstDeclHirStmt.__field_get_typ(i64)

declare i64 @ConstDeclHirStmt.__field_get_id(i64)

define i64 @MirBuilder.build_place(i64 %0, i64 %1) !dbg !258 {
entry:
  %self = alloca i64, align 8, !dbg !256
  store i64 %0, ptr %self, align 8, !dbg !256
  %e = alloca i64, align 8, !dbg !256
  store i64 %1, ptr %e, align 8, !dbg !256
  %e1 = load i64, ptr %e, align 8, !dbg !256, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !256
  store i64 0, ptr %match.res, align 8, !dbg !256
  %tag = and i64 %e1, 255, !dbg !256
  %match.cmp = icmp eq i64 %tag, 0, !dbg !256
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !256

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !264
  ret i64 %match.val, !dbg !264

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !256
  %self2 = load i64, ptr %self, align 8, !dbg !265, !tbaa !9
  %call = call i64 @IdentHirExpr.__field_get_id(i64 %payload), !dbg !265
  %call3 = call i64 @MirBuilder.resolve_binding(i64 %self2, i64 %call), !dbg !265
  %lid = alloca i64, align 8, !dbg !265
  store i64 %call3, ptr %lid, align 8, !dbg !265
    #dbg_declare(ptr %lid, !260, !DIExpression(), !266)
  %call4 = call i64 @local_place(i64 %call3), !dbg !267
  ret i64 %call4, !dbg !267

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 8, !dbg !267
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !267

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %e1, 8, !dbg !267
  %self9 = load i64, ptr %self, align 8, !dbg !268, !tbaa !9
  %e10 = load i64, ptr %e, align 8, !dbg !268, !tbaa !9
  %call11 = call i64 @MirBuilder.build_field_place(i64 %self9, i64 %e10), !dbg !268
  ret i64 %call11, !dbg !268

match.next7:                                      ; preds = %match.next
  %match.cmp13 = icmp eq i64 %tag, 9, !dbg !268
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !268

match.arm12:                                      ; preds = %match.next7
  %payload15 = ashr i64 %e1, 8, !dbg !268
  %self16 = load i64, ptr %self, align 8, !dbg !269, !tbaa !9
  %e17 = load i64, ptr %e, align 8, !dbg !269, !tbaa !9
  %call18 = call i64 @MirBuilder.build_index_place(i64 %self16, i64 %e17), !dbg !269
  ret i64 %call18, !dbg !269

match.next14:                                     ; preds = %match.next7
  br label %match.arm19, !dbg !269

match.arm19:                                      ; preds = %match.next14
  %self20 = load i64, ptr %self, align 8, !dbg !270, !tbaa !9
  %e21 = load i64, ptr %e, align 8, !dbg !270, !tbaa !9
  %call22 = call i64 @MirBuilder.build_expr(i64 %self20, i64 %e21), !dbg !270
  %val = alloca i64, align 8, !dbg !270
  store i64 %call22, ptr %val, align 8, !dbg !270
    #dbg_declare(ptr %val, !261, !DIExpression(), !271)
  %self23 = load i64, ptr %self, align 8, !dbg !272, !tbaa !9
  %e24 = load i64, ptr %e, align 8, !dbg !272, !tbaa !9
  %call25 = call i64 @hir_expr_type(i64 %e24), !dbg !272
  %call26 = call i64 @MirBuilder.new_temp(i64 %self23, i64 %call25), !dbg !272
  %tid = alloca i64, align 8, !dbg !272
  store i64 %call26, ptr %tid, align 8, !dbg !272
    #dbg_declare(ptr %tid, !262, !DIExpression(), !273)
  %e27 = load i64, ptr %e, align 8, !dbg !274, !tbaa !9
  %call28 = call i64 @hir_expr_pos(i64 %e27), !dbg !274
  %pos = alloca i64, align 8, !dbg !274
  store i64 %call28, ptr %pos, align 8, !dbg !274
    #dbg_declare(ptr %pos, !263, !DIExpression(), !275)
  %self29 = load i64, ptr %self, align 8, !dbg !274, !tbaa !9
  %call30 = call i64 @local_place(i64 %call26), !dbg !274
  %call31 = call i64 @use_operand(i64 %call22), !dbg !274
  %call32 = call i64 @MirBuilder.emit_assign(i64 %self29, i64 %call30, i64 %call31, i64 %call28), !dbg !274
  %call33 = call i64 @local_place(i64 %call26), !dbg !264
  ret i64 %call33, !dbg !264
}

define i64 @MirBuilder.build_while_loop(i64 %0, i64 %1) !dbg !276 {
entry:
  %self = alloca i64, align 8, !dbg !240
  store i64 %0, ptr %self, align 8, !dbg !240
  %l = alloca i64, align 8, !dbg !240
  store i64 %1, ptr %l, align 8, !dbg !240
  %self1 = load i64, ptr %self, align 8, !dbg !282, !tbaa !9
  %call = call i64 @MirBuilder.create_block(i64 %self1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !282
  %cond_bb = alloca i64, align 8, !dbg !282
  store i64 %call, ptr %cond_bb, align 8, !dbg !282
    #dbg_declare(ptr %cond_bb, !278, !DIExpression(), !283)
  %self2 = load i64, ptr %self, align 8, !dbg !284, !tbaa !9
  %call3 = call i64 @MirBuilder.create_block(i64 %self2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !284
  %body_bb = alloca i64, align 8, !dbg !284
  store i64 %call3, ptr %body_bb, align 8, !dbg !284
    #dbg_declare(ptr %body_bb, !279, !DIExpression(), !285)
  %self4 = load i64, ptr %self, align 8, !dbg !286, !tbaa !9
  %call5 = call i64 @MirBuilder.create_block(i64 %self4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !286
  %exit_bb = alloca i64, align 8, !dbg !286
  store i64 %call5, ptr %exit_bb, align 8, !dbg !286
    #dbg_declare(ptr %exit_bb, !280, !DIExpression(), !287)
  %self6 = load i64, ptr %self, align 8, !dbg !286, !tbaa !9
  %call7 = call i64 @MirBuilder.emit_goto(i64 %self6, i64 %call), !dbg !286
  %self8 = load i64, ptr %self, align 8, !dbg !286, !tbaa !9
  %call9 = call i64 @MirBuilder.switch_to_block(i64 %self8, i64 %call), !dbg !286
  %l10 = load i64, ptr %l, align 8, !dbg !286, !tbaa !9
  %s.ptr = inttoptr i64 %l10 to ptr, !dbg !286
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !286
  %cond = load i64, ptr %field, align 8, !dbg !286
  %match.res = alloca i64, align 8, !dbg !286
  store i64 0, ptr %match.res, align 8, !dbg !286
  %tag = and i64 %cond, 255, !dbg !286
  %tag.val = call i64 @Option.Some(), !dbg !286
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !286
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !286

match.end:                                        ; preds = %match.arm15, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !288
  %self20 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call21 = call i64 @MirBuilder.push_loop(i64 %self20, i64 %call, i64 %call5), !dbg !288
  %self22 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call23 = call i64 @MirBuilder.switch_to_block(i64 %self22, i64 %call3), !dbg !288
  %self24 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %l25 = load i64, ptr %l, align 8, !dbg !288, !tbaa !9
  %s.ptr26 = inttoptr i64 %l25 to ptr, !dbg !288
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !288
  %body = load i64, ptr %field27, align 8, !dbg !288
  %call28 = call i64 @MirBuilder.build_block_stmts(i64 %self24, i64 %body), !dbg !288
  %self29 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call30 = call i64 @MirBuilder.current_block_terminated(i64 %self29), !dbg !288
  %not.cmp = icmp eq i64 %call30, 0, !dbg !288
  %not = zext i1 %not.cmp to i64, !dbg !288
  %cond31 = trunc i64 %not to i1, !dbg !288
  br i1 %cond31, label %then, label %else, !dbg !288

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %cond, 8, !dbg !286
  %self11 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call12 = call i64 @MirBuilder.build_expr(i64 %self11, i64 %payload), !dbg !288
  %cond_op = alloca i64, align 8, !dbg !288
  store i64 %call12, ptr %cond_op, align 8, !dbg !288
    #dbg_declare(ptr %cond_op, !281, !DIExpression(), !289)
  %self13 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call14 = call i64 @MirBuilder.emit_branch(i64 %self13, i64 %call12, i64 %call3, i64 %call5), !dbg !288
  store i64 %call14, ptr %match.res, align 8, !dbg !288
  br label %match.end, !dbg !288

match.next:                                       ; preds = %entry
  %tag.val16 = call i64 @Option.None(), !dbg !288
  %match.cmp17 = icmp eq i64 %tag, %tag.val16, !dbg !288
  br i1 %match.cmp17, label %match.arm15, label %match.end, !dbg !288

match.arm15:                                      ; preds = %match.next
  %self18 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call19 = call i64 @MirBuilder.emit_goto(i64 %self18, i64 %call3), !dbg !288
  store i64 %call19, ptr %match.res, align 8, !dbg !288
  br label %match.end, !dbg !288

then:                                             ; preds = %match.end
  %self32 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call33 = call i64 @MirBuilder.emit_goto(i64 %self32, i64 %call), !dbg !288
  br label %merge, !dbg !288

else:                                             ; preds = %match.end
  br label %merge, !dbg !288

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call33, %then ], [ 0, %else ], !dbg !288
  %self34 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call35 = call i64 @MirBuilder.pop_loop(i64 %self34), !dbg !288
  %self36 = load i64, ptr %self, align 8, !dbg !288, !tbaa !9
  %call37 = call i64 @MirBuilder.switch_to_block(i64 %self36, i64 %call5), !dbg !288
  ret i64 %call37, !dbg !288
}

define i64 @MirBuilder.build_infinite_loop(i64 %0, i64 %1) !dbg !247 {
entry:
  %self = alloca i64, align 8, !dbg !288
  store i64 %0, ptr %self, align 8, !dbg !288
  %l = alloca i64, align 8, !dbg !288
  store i64 %1, ptr %l, align 8, !dbg !288
  %self1 = load i64, ptr %self, align 8, !dbg !290, !tbaa !9
  %call = call i64 @MirBuilder.create_block(i64 %self1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !290
  %body_bb = alloca i64, align 8, !dbg !290
  store i64 %call, ptr %body_bb, align 8, !dbg !290
    #dbg_declare(ptr %body_bb, !249, !DIExpression(), !291)
  %self2 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call3 = call i64 @MirBuilder.create_block(i64 %self2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !246
  %exit_bb = alloca i64, align 8, !dbg !246
  store i64 %call3, ptr %exit_bb, align 8, !dbg !246
    #dbg_declare(ptr %exit_bb, !250, !DIExpression(), !292)
  %self4 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call5 = call i64 @MirBuilder.emit_goto(i64 %self4, i64 %call), !dbg !246
  %self6 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call7 = call i64 @MirBuilder.push_loop(i64 %self6, i64 %call, i64 %call3), !dbg !246
  %self8 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call9 = call i64 @MirBuilder.switch_to_block(i64 %self8, i64 %call), !dbg !246
  %self10 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %l11 = load i64, ptr %l, align 8, !dbg !246, !tbaa !9
  %s.ptr = inttoptr i64 %l11 to ptr, !dbg !246
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !246
  %body = load i64, ptr %field, align 8, !dbg !246
  %call12 = call i64 @MirBuilder.build_block_stmts(i64 %self10, i64 %body), !dbg !246
  %self13 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call14 = call i64 @MirBuilder.current_block_terminated(i64 %self13), !dbg !246
  %not.cmp = icmp eq i64 %call14, 0, !dbg !246
  %not = zext i1 %not.cmp to i64, !dbg !246
  %cond = trunc i64 %not to i1, !dbg !246
  br i1 %cond, label %then, label %else, !dbg !246

then:                                             ; preds = %entry
  %self15 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call16 = call i64 @MirBuilder.emit_goto(i64 %self15, i64 %call), !dbg !246
  br label %merge, !dbg !246

else:                                             ; preds = %entry
  br label %merge, !dbg !246

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call16, %then ], [ 0, %else ], !dbg !246
  %self17 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call18 = call i64 @MirBuilder.pop_loop(i64 %self17), !dbg !246
  %self19 = load i64, ptr %self, align 8, !dbg !246, !tbaa !9
  %call20 = call i64 @MirBuilder.switch_to_block(i64 %self19, i64 %call3), !dbg !246
  ret i64 %call20, !dbg !246
}

declare i64 @IdentHirExpr.__field_get_id(i64)

define i64 @MirBuilder.build_field_place(i64 %0, i64 %1) !dbg !293 {
entry:
  %self = alloca i64, align 8, !dbg !264
  store i64 %0, ptr %self, align 8, !dbg !264
  %e = alloca i64, align 8, !dbg !264
  store i64 %1, ptr %e, align 8, !dbg !264
  %e1 = load i64, ptr %e, align 8, !dbg !264, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !264
  store i64 0, ptr %match.res, align 8, !dbg !264
  %tag = and i64 %e1, 255, !dbg !264
  %match.cmp = icmp eq i64 %tag, 8, !dbg !264
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !264

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !298
  ret i64 %match.val, !dbg !298

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !264
  %self2 = load i64, ptr %self, align 8, !dbg !299, !tbaa !9
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !299
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !299
  %object = load i64, ptr %field, align 8, !dbg !299
  %call = call i64 @MirBuilder.build_place(i64 %self2, i64 %object), !dbg !299
  %base = alloca i64, align 8, !dbg !299
  store i64 %call, ptr %base, align 8, !dbg !299
    #dbg_declare(ptr %base, !295, !DIExpression(), !300)
  %projs = alloca i64, align 8, !dbg !301
  %call3 = call i64 @List.new(), !dbg !301
  store i64 %call3, ptr %projs, align 8, !dbg !301, !tbaa !9
    #dbg_declare(ptr %projs, !296, !DIExpression(), !302)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !303
  %s.ptr4 = inttoptr i64 %payload to ptr, !dbg !303
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !303
  %field_index = load i64, ptr %field5, align 8, !dbg !303
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !303
  store i64 %field_index, ptr %field6, align 8, !dbg !303
  %s.ptr7 = inttoptr i64 %payload to ptr, !dbg !303
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !303
  %field_name = load i64, ptr %field8, align 8, !dbg !303
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !303
  store i64 %field_name, ptr %field9, align 8, !dbg !303
  %s.ptr10 = inttoptr i64 %payload to ptr, !dbg !303
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !303
  %typ = load i64, ptr %field11, align 8, !dbg !303
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !303
  store i64 %typ, ptr %field12, align 8, !dbg !303
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !303
  %shl = shl i64 %struct.i64, 8, !dbg !303
  %enum = or i64 %shl, 1, !dbg !303
  %fp = alloca i64, align 8, !dbg !303
  store i64 %enum, ptr %fp, align 8, !dbg !303
    #dbg_declare(ptr %fp, !297, !DIExpression(), !304)
  %projs13 = load i64, ptr %projs, align 8, !dbg !303, !tbaa !9
  %call14 = call i64 @List.push(i64 %projs13, i64 %enum), !dbg !303
  %struct15 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !305
  %s.ptr16 = inttoptr i64 %call to ptr, !dbg !305
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !305
  %local_id = load i64, ptr %field17, align 8, !dbg !305
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct15, i32 0, i32 0, !dbg !305
  store i64 %local_id, ptr %field18, align 8, !dbg !305
  %projs19 = load i64, ptr %projs, align 8, !dbg !305, !tbaa !9
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %struct15, i32 0, i32 1, !dbg !305
  store i64 %projs19, ptr %field20, align 8, !dbg !305
  %struct.i6421 = ptrtoint ptr %struct15 to i64, !dbg !305
  ret i64 %struct.i6421, !dbg !305

match.next:                                       ; preds = %entry
  br label %match.arm22, !dbg !305

match.arm22:                                      ; preds = %match.next
  %call23 = call i64 @local_place(i64 0), !dbg !298
  ret i64 %call23, !dbg !298
}

define i64 @MirBuilder.build_index_place(i64 %0, i64 %1) !dbg !306 {
entry:
  %self = alloca i64, align 8, !dbg !298
  store i64 %0, ptr %self, align 8, !dbg !298
  %e = alloca i64, align 8, !dbg !298
  store i64 %1, ptr %e, align 8, !dbg !298
  %e1 = load i64, ptr %e, align 8, !dbg !298, !tbaa !9
  %match.res = alloca i64, align 8, !dbg !298
  store i64 0, ptr %match.res, align 8, !dbg !298
  %tag = and i64 %e1, 255, !dbg !298
  %match.cmp = icmp eq i64 %tag, 9, !dbg !298
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !298

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !314
  ret i64 %match.val, !dbg !314

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !298
  %self2 = load i64, ptr %self, align 8, !dbg !315, !tbaa !9
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !315
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !315
  %object = load i64, ptr %field, align 8, !dbg !315
  %call = call i64 @MirBuilder.build_place(i64 %self2, i64 %object), !dbg !315
  %base = alloca i64, align 8, !dbg !315
  store i64 %call, ptr %base, align 8, !dbg !315
    #dbg_declare(ptr %base, !308, !DIExpression(), !316)
  %self3 = load i64, ptr %self, align 8, !dbg !317, !tbaa !9
  %s.ptr4 = inttoptr i64 %payload to ptr, !dbg !317
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !317
  %index = load i64, ptr %field5, align 8, !dbg !317
  %call6 = call i64 @MirBuilder.build_expr(i64 %self3, i64 %index), !dbg !317
  %index_op = alloca i64, align 8, !dbg !317
  store i64 %call6, ptr %index_op, align 8, !dbg !317
    #dbg_declare(ptr %index_op, !309, !DIExpression(), !318)
  %self7 = load i64, ptr %self, align 8, !dbg !319, !tbaa !9
  %s.ptr8 = inttoptr i64 %payload to ptr, !dbg !319
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !319
  %index10 = load i64, ptr %field9, align 8, !dbg !319
  %call11 = call i64 @hir_expr_type(i64 %index10), !dbg !319
  %call12 = call i64 @MirBuilder.new_temp(i64 %self7, i64 %call11), !dbg !319
  %index_local = alloca i64, align 8, !dbg !319
  store i64 %call12, ptr %index_local, align 8, !dbg !319
    #dbg_declare(ptr %index_local, !310, !DIExpression(), !320)
  %s.ptr13 = inttoptr i64 %payload to ptr, !dbg !321
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !321
  %index15 = load i64, ptr %field14, align 8, !dbg !321
  %call16 = call i64 @hir_expr_pos(i64 %index15), !dbg !321
  %pos = alloca i64, align 8, !dbg !321
  store i64 %call16, ptr %pos, align 8, !dbg !321
    #dbg_declare(ptr %pos, !311, !DIExpression(), !322)
  %self17 = load i64, ptr %self, align 8, !dbg !321, !tbaa !9
  %call18 = call i64 @local_place(i64 %call12), !dbg !321
  %call19 = call i64 @use_operand(i64 %call6), !dbg !321
  %call20 = call i64 @MirBuilder.emit_assign(i64 %self17, i64 %call18, i64 %call19, i64 %call16), !dbg !321
  %projs = alloca i64, align 8, !dbg !323
  %call21 = call i64 @List.new(), !dbg !323
  store i64 %call21, ptr %projs, align 8, !dbg !323, !tbaa !9
    #dbg_declare(ptr %projs, !312, !DIExpression(), !324)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !325
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !325
  store i64 %call12, ptr %field22, align 8, !dbg !325
  %s.ptr23 = inttoptr i64 %payload to ptr, !dbg !325
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !325
  %typ = load i64, ptr %field24, align 8, !dbg !325
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !325
  store i64 %typ, ptr %field25, align 8, !dbg !325
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !325
  %shl = shl i64 %struct.i64, 8, !dbg !325
  %enum = or i64 %shl, 2, !dbg !325
  %ip = alloca i64, align 8, !dbg !325
  store i64 %enum, ptr %ip, align 8, !dbg !325
    #dbg_declare(ptr %ip, !313, !DIExpression(), !326)
  %projs26 = load i64, ptr %projs, align 8, !dbg !325, !tbaa !9
  %call27 = call i64 @List.push(i64 %projs26, i64 %enum), !dbg !325
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !327
  %s.ptr29 = inttoptr i64 %call to ptr, !dbg !327
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !327
  %local_id = load i64, ptr %field30, align 8, !dbg !327
  %field31 = getelementptr inbounds nuw { i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !327
  store i64 %local_id, ptr %field31, align 8, !dbg !327
  %projs32 = load i64, ptr %projs, align 8, !dbg !327, !tbaa !9
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !327
  store i64 %projs32, ptr %field33, align 8, !dbg !327
  %struct.i6434 = ptrtoint ptr %struct28 to i64, !dbg !327
  ret i64 %struct.i6434, !dbg !327

match.next:                                       ; preds = %entry
  br label %match.arm35, !dbg !327

match.arm35:                                      ; preds = %match.next
  %call36 = call i64 @local_place(i64 0), !dbg !314
  ret i64 %call36, !dbg !314
}

declare i64 @hir_expr_type(i64)

define internal i64 @_run_and_store(i64 %0, i64 %1) !dbg !328 {
entry:
  %mb = alloca i64, align 8, !dbg !314
  store i64 %0, ptr %mb, align 8, !dbg !314
  %f = alloca i64, align 8, !dbg !314
  store i64 %1, ptr %f, align 8, !dbg !314
  %mb1 = load i64, ptr %mb, align 8, !dbg !332, !tbaa !9
  %f2 = load i64, ptr %f, align 8, !dbg !332, !tbaa !9
  %s.ptr = inttoptr i64 %f2 to ptr, !dbg !332
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !332
  %ret_type = load i64, ptr %field, align 8, !dbg !332
  %call = call i64 @MirBuilder.new_named_local(i64 %mb1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %ret_type, i64 2), !dbg !332
  %ret_id = alloca i64, align 8, !dbg !332
  store i64 %call, ptr %ret_id, align 8, !dbg !332
    #dbg_declare(ptr %ret_id, !330, !DIExpression(), !333)
  %mb3 = load i64, ptr %mb, align 8, !dbg !334, !tbaa !9
  %call4 = call i64 @MirBuilder.create_block(i64 %mb3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !334
  %entry5 = alloca i64, align 8, !dbg !334
  store i64 %call4, ptr %entry5, align 8, !dbg !334
    #dbg_declare(ptr %entry5, !331, !DIExpression(), !335)
  %mb6 = load i64, ptr %mb, align 8, !dbg !334, !tbaa !9
  %f7 = load i64, ptr %f, align 8, !dbg !334, !tbaa !9
  %call8 = call i64 @MirBuilder.run(i64 %mb6, i64 %f7), !dbg !334
  %mb9 = load i64, ptr %mb, align 8, !dbg !336, !tbaa !9
  %s.ptr10 = inttoptr i64 %mb9 to ptr, !dbg !336
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 0, !dbg !336
  %name = load i64, ptr %field11, align 8, !dbg !336
  store i64 %name, ptr @_mir_fn_name, align 8, !dbg !336, !tbaa !9
  %mb12 = load i64, ptr %mb, align 8, !dbg !337, !tbaa !9
  %call13 = call i64 @MirBuilder.get_block_count(i64 %mb12), !dbg !337
  store i64 %call13, ptr @_mir_blocks, align 8, !dbg !337, !tbaa !9
  %mb14 = load i64, ptr %mb, align 8, !dbg !338, !tbaa !9
  %call15 = call i64 @MirBuilder.get_local_count(i64 %mb14), !dbg !338
  store i64 %call15, ptr @_mir_locals, align 8, !dbg !338, !tbaa !9
  %mb16 = load i64, ptr %mb, align 8, !dbg !339, !tbaa !9
  %call17 = call i64 @MirBuilder.get_stmt_count(i64 %mb16), !dbg !339
  store i64 %call17, ptr @_mir_stmts, align 8, !dbg !339, !tbaa !9
  %mb18 = load i64, ptr %mb, align 8, !dbg !340, !tbaa !9
  %call19 = call i64 @MirBuilder.get_param_count(i64 %mb18), !dbg !340
  store i64 %call19, ptr @_mir_params, align 8, !dbg !340, !tbaa !9
  ret i64 %call19, !dbg !340
}

define i64 @mir_build(i64 %0) !dbg !341 {
entry:
  %f = alloca i64, align 8, !dbg !340
  store i64 %0, ptr %f, align 8, !dbg !340
  %mb = alloca i64, align 8, !dbg !344
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !344
  %f1 = load i64, ptr %f, align 8, !dbg !344, !tbaa !9
  %s.ptr = inttoptr i64 %f1 to ptr, !dbg !344
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !344
  %name = load i64, ptr %field, align 8, !dbg !344
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !344
  store i64 %name, ptr %field2, align 8, !dbg !344
  %f3 = load i64, ptr %f, align 8, !dbg !344, !tbaa !9
  %s.ptr4 = inttoptr i64 %f3 to ptr, !dbg !344
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !344
  %ret_type = load i64, ptr %field5, align 8, !dbg !344
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !344
  store i64 %ret_type, ptr %field6, align 8, !dbg !344
  %call = call i64 @List.new(), !dbg !344
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !344
  store i64 %call, ptr %field7, align 8, !dbg !344
  %call8 = call i64 @List.new(), !dbg !344
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !344
  store i64 %call8, ptr %field9, align 8, !dbg !344
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !344
  store i64 0, ptr %field10, align 8, !dbg !344
  %call11 = call i64 @List.new(), !dbg !344
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !344
  store i64 %call11, ptr %field12, align 8, !dbg !344
  %call13 = call i64 @List.new(), !dbg !344
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !344
  store i64 %call13, ptr %field14, align 8, !dbg !344
  %call15 = call i64 @List.new(), !dbg !344
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !344
  store i64 %call15, ptr %field16, align 8, !dbg !344
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !344
  store i64 0, ptr %field17, align 8, !dbg !344
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !344
  store i64 0, ptr %field18, align 8, !dbg !344
  %call19 = call i64 @List.new(), !dbg !344
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !344
  store i64 %call19, ptr %field20, align 8, !dbg !344
  %call21 = call i64 @List.new(), !dbg !344
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !344
  store i64 %call21, ptr %field22, align 8, !dbg !344
  %call23 = call i64 @List.new(), !dbg !344
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !344
  store i64 %call23, ptr %field24, align 8, !dbg !344
  %call25 = call i64 @List.new(), !dbg !344
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !344
  store i64 %call25, ptr %field26, align 8, !dbg !344
  %call27 = call i64 @List.new(), !dbg !344
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !344
  store i64 %call27, ptr %field28, align 8, !dbg !344
  %call29 = call i64 @List.new(), !dbg !344
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !344
  store i64 %call29, ptr %field30, align 8, !dbg !344
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !344
  store i64 %struct.i64, ptr %mb, align 8, !dbg !344, !tbaa !9
    #dbg_declare(ptr %mb, !343, !DIExpression(), !345)
  %mb31 = load i64, ptr %mb, align 8, !dbg !344, !tbaa !9
  %ref = load ptr, ptr %mb, align 8, !dbg !344, !tbaa !346
  %f32 = load i64, ptr %f, align 8, !dbg !344, !tbaa !9
  %call33 = call i64 @_run_and_store(ptr %ref, i64 %f32), !dbg !344
  ret i64 %call33, !dbg !344
}

define i64 @mir_build_and_cfg(i64 %0) !dbg !348 {
entry:
  %f = alloca i64, align 8, !dbg !344
  store i64 %0, ptr %f, align 8, !dbg !344
  %mb = alloca i64, align 8, !dbg !367
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !367
  %f1 = load i64, ptr %f, align 8, !dbg !367, !tbaa !9
  %s.ptr = inttoptr i64 %f1 to ptr, !dbg !367
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !367
  %name = load i64, ptr %field, align 8, !dbg !367
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !367
  store i64 %name, ptr %field2, align 8, !dbg !367
  %f3 = load i64, ptr %f, align 8, !dbg !367, !tbaa !9
  %s.ptr4 = inttoptr i64 %f3 to ptr, !dbg !367
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !367
  %ret_type = load i64, ptr %field5, align 8, !dbg !367
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !367
  store i64 %ret_type, ptr %field6, align 8, !dbg !367
  %call = call i64 @List.new(), !dbg !367
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !367
  store i64 %call, ptr %field7, align 8, !dbg !367
  %call8 = call i64 @List.new(), !dbg !367
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !367
  store i64 %call8, ptr %field9, align 8, !dbg !367
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !367
  store i64 0, ptr %field10, align 8, !dbg !367
  %call11 = call i64 @List.new(), !dbg !367
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !367
  store i64 %call11, ptr %field12, align 8, !dbg !367
  %call13 = call i64 @List.new(), !dbg !367
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !367
  store i64 %call13, ptr %field14, align 8, !dbg !367
  %call15 = call i64 @List.new(), !dbg !367
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !367
  store i64 %call15, ptr %field16, align 8, !dbg !367
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !367
  store i64 0, ptr %field17, align 8, !dbg !367
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !367
  store i64 0, ptr %field18, align 8, !dbg !367
  %call19 = call i64 @List.new(), !dbg !367
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !367
  store i64 %call19, ptr %field20, align 8, !dbg !367
  %call21 = call i64 @List.new(), !dbg !367
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !367
  store i64 %call21, ptr %field22, align 8, !dbg !367
  %call23 = call i64 @List.new(), !dbg !367
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !367
  store i64 %call23, ptr %field24, align 8, !dbg !367
  %call25 = call i64 @List.new(), !dbg !367
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !367
  store i64 %call25, ptr %field26, align 8, !dbg !367
  %call27 = call i64 @List.new(), !dbg !367
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !367
  store i64 %call27, ptr %field28, align 8, !dbg !367
  %call29 = call i64 @List.new(), !dbg !367
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !367
  store i64 %call29, ptr %field30, align 8, !dbg !367
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !367
  store i64 %struct.i64, ptr %mb, align 8, !dbg !367, !tbaa !9
    #dbg_declare(ptr %mb, !350, !DIExpression(), !368)
  %mb31 = load i64, ptr %mb, align 8, !dbg !367, !tbaa !9
  %ref = load ptr, ptr %mb, align 8, !dbg !367, !tbaa !346
  %f32 = load i64, ptr %f, align 8, !dbg !367, !tbaa !9
  %call33 = call i64 @_run_and_store(ptr %ref, i64 %f32), !dbg !367
  %succ_offsets = alloca i64, align 8, !dbg !369
  %call34 = call i64 @List.new(), !dbg !369
  store i64 %call34, ptr %succ_offsets, align 8, !dbg !369, !tbaa !9
    #dbg_declare(ptr %succ_offsets, !351, !DIExpression(), !370)
  %succ_counts = alloca i64, align 8, !dbg !371
  %call35 = call i64 @List.new(), !dbg !371
  store i64 %call35, ptr %succ_counts, align 8, !dbg !371, !tbaa !9
    #dbg_declare(ptr %succ_counts, !352, !DIExpression(), !372)
  %succ_ids = alloca i64, align 8, !dbg !373
  %call36 = call i64 @List.new(), !dbg !373
  store i64 %call36, ptr %succ_ids, align 8, !dbg !373, !tbaa !9
    #dbg_declare(ptr %succ_ids, !353, !DIExpression(), !374)
  %mb37 = load i64, ptr %mb, align 8, !dbg !375, !tbaa !9
  %s.ptr38 = inttoptr i64 %mb37 to ptr, !dbg !375
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 8, !dbg !375
  %next_block_id = load i64, ptr %field39, align 8, !dbg !375
  %bid = alloca i64, align 8, !dbg !375
  store i64 0, ptr %bid, align 8, !dbg !375
  br label %for.cond, !dbg !375

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %bid, align 8, !dbg !375
  %cmp = icmp slt i64 %i, %next_block_id, !dbg !375
  br i1 %cmp, label %for.body, label %for.end, !dbg !375

for.body:                                         ; preds = %for.cond
  %succ_ids40 = load i64, ptr %succ_ids, align 8, !dbg !376, !tbaa !9
  %call41 = call i64 @List.len(i64 %succ_ids40), !dbg !376
  %offset = alloca i64, align 8, !dbg !376
  store i64 %call41, ptr %offset, align 8, !dbg !376
    #dbg_declare(ptr %offset, !354, !DIExpression(), !377)
  %succ_offsets42 = load i64, ptr %succ_offsets, align 8, !dbg !376, !tbaa !9
  %call43 = call i64 @List.push(i64 %succ_offsets42, i64 %call41), !dbg !376
  %mb44 = load i64, ptr %mb, align 8, !dbg !378, !tbaa !9
  %s.ptr45 = inttoptr i64 %mb44 to ptr, !dbg !378
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 6, !dbg !378
  %block_terminators = load i64, ptr %field46, align 8, !dbg !378
  %bid47 = load i64, ptr %bid, align 8, !dbg !378, !tbaa !9
  %tget = call i64 @__typed_list_get_8(i64 %block_terminators, i64 %bid47), !dbg !378
  %term = alloca i64, align 8, !dbg !378
  store i64 %tget, ptr %term, align 8, !dbg !378
    #dbg_declare(ptr %term, !355, !DIExpression(), !379)
  %count = alloca i64, align 8, !dbg !380
  store i64 0, ptr %count, align 8, !dbg !380, !tbaa !9
    #dbg_declare(ptr %count, !356, !DIExpression(), !381)
  %call48 = call i64 @MirTerminator.__field_get_kind(i64 %tget), !dbg !380
  %match.res = alloca i64, align 8, !dbg !380
  store i64 0, ptr %match.res, align 8, !dbg !380
  %tag = and i64 %call48, 255, !dbg !380
  %match.cmp = icmp eq i64 %tag, 1, !dbg !380
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !380

for.inc:                                          ; preds = %match.end
  %i.cur99 = load i64, ptr %bid, align 8, !dbg !382
  %i.next100 = add i64 %i.cur99, 1, !dbg !382
  store i64 %i.next100, ptr %bid, align 8, !dbg !382
  br label %for.cond, !dbg !382

for.end:                                          ; preds = %for.cond
  %reachable = alloca i64, align 8, !dbg !383
  %call101 = call i64 @List.new(), !dbg !383
  store i64 %call101, ptr %reachable, align 8, !dbg !383, !tbaa !9
    #dbg_declare(ptr %reachable, !358, !DIExpression(), !384)
  %rpo_order = alloca i64, align 8, !dbg !385
  %call102 = call i64 @List.new(), !dbg !385
  store i64 %call102, ptr %rpo_order, align 8, !dbg !385, !tbaa !9
    #dbg_declare(ptr %rpo_order, !359, !DIExpression(), !386)
  %succ_offsets103 = load i64, ptr %succ_offsets, align 8, !dbg !385, !tbaa !9
  %ref104 = load ptr, ptr %succ_offsets, align 8, !dbg !385, !tbaa !346
  %succ_counts105 = load i64, ptr %succ_counts, align 8, !dbg !385, !tbaa !9
  %ref106 = load ptr, ptr %succ_counts, align 8, !dbg !385, !tbaa !346
  %succ_ids107 = load i64, ptr %succ_ids, align 8, !dbg !385, !tbaa !9
  %ref108 = load ptr, ptr %succ_ids, align 8, !dbg !385, !tbaa !346
  %mb109 = load i64, ptr %mb, align 8, !dbg !385, !tbaa !9
  %s.ptr110 = inttoptr i64 %mb109 to ptr, !dbg !385
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 8, !dbg !385
  %next_block_id112 = load i64, ptr %field111, align 8, !dbg !385
  %reachable113 = load i64, ptr %reachable, align 8, !dbg !385, !tbaa !9
  %ref114 = load ptr, ptr %reachable, align 8, !dbg !385, !tbaa !346
  %rpo_order115 = load i64, ptr %rpo_order, align 8, !dbg !385, !tbaa !9
  %ref116 = load ptr, ptr %rpo_order, align 8, !dbg !385, !tbaa !346
  %call117 = call i64 @cfg_analyze_full(ptr %ref104, ptr %ref106, ptr %ref108, i64 %next_block_id112, ptr %ref114, ptr %ref116), !dbg !385
  %local_names = alloca i64, align 8, !dbg !387
  %call118 = call i64 @List.new(), !dbg !387
  store i64 %call118, ptr %local_names, align 8, !dbg !387, !tbaa !9
    #dbg_declare(ptr %local_names, !360, !DIExpression(), !388)
  %mb119 = load i64, ptr %mb, align 8, !dbg !389, !tbaa !9
  %s.ptr120 = inttoptr i64 %mb119 to ptr, !dbg !389
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 4, !dbg !389
  %next_local_id = load i64, ptr %field121, align 8, !dbg !389
  %lid = alloca i64, align 8, !dbg !389
  store i64 0, ptr %lid, align 8, !dbg !389
  br label %for.cond122, !dbg !389

match.end:                                        ; preds = %match.arm94, %match.next71, %for.end83, %match.arm65, %match.arm53, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !382
  %succ_counts96 = load i64, ptr %succ_counts, align 8, !dbg !382, !tbaa !9
  %count97 = load i64, ptr %count, align 8, !dbg !382, !tbaa !9
  %call98 = call i64 @List.push(i64 %succ_counts96, i64 %count97), !dbg !382
  br label %for.inc, !dbg !382

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %call48, 8, !dbg !380
  %succ_ids49 = load i64, ptr %succ_ids, align 8, !dbg !380, !tbaa !9
  %s.ptr50 = inttoptr i64 %payload to ptr, !dbg !380
  %field51 = getelementptr inbounds nuw { i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !380
  %target = load i64, ptr %field51, align 8, !dbg !380
  %call52 = call i64 @List.push(i64 %succ_ids49, i64 %target), !dbg !380
  store i64 1, ptr %count, align 8, !dbg !390, !tbaa !9
  store i64 1, ptr %match.res, align 8, !dbg !390
  br label %match.end, !dbg !390

match.next:                                       ; preds = %for.body
  %match.cmp54 = icmp eq i64 %tag, 2, !dbg !390
  br i1 %match.cmp54, label %match.arm53, label %match.next55, !dbg !390

match.arm53:                                      ; preds = %match.next
  %payload56 = ashr i64 %call48, 8, !dbg !390
  %succ_ids57 = load i64, ptr %succ_ids, align 8, !dbg !390, !tbaa !9
  %s.ptr58 = inttoptr i64 %payload56 to ptr, !dbg !390
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !390
  %then_block = load i64, ptr %field59, align 8, !dbg !390
  %call60 = call i64 @List.push(i64 %succ_ids57, i64 %then_block), !dbg !390
  %succ_ids61 = load i64, ptr %succ_ids, align 8, !dbg !390, !tbaa !9
  %s.ptr62 = inttoptr i64 %payload56 to ptr, !dbg !390
  %field63 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !390
  %else_block = load i64, ptr %field63, align 8, !dbg !390
  %call64 = call i64 @List.push(i64 %succ_ids61, i64 %else_block), !dbg !390
  store i64 2, ptr %count, align 8, !dbg !391, !tbaa !9
  store i64 2, ptr %match.res, align 8, !dbg !391
  br label %match.end, !dbg !391

match.next55:                                     ; preds = %match.next
  %match.cmp66 = icmp eq i64 %tag, 3, !dbg !391
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !391

match.arm65:                                      ; preds = %match.next55
  %payload68 = ashr i64 %call48, 8, !dbg !391
  store i64 0, ptr %count, align 8, !dbg !392, !tbaa !9
  store i64 0, ptr %match.res, align 8, !dbg !392
  br label %match.end, !dbg !392

match.next67:                                     ; preds = %match.next55
  %match.cmp70 = icmp eq i64 %tag, 4, !dbg !392
  br i1 %match.cmp70, label %match.arm69, label %match.next71, !dbg !392

match.arm69:                                      ; preds = %match.next67
  %payload72 = ashr i64 %call48, 8, !dbg !392
  %succ_ids73 = load i64, ptr %succ_ids, align 8, !dbg !392, !tbaa !9
  %s.ptr74 = inttoptr i64 %payload72 to ptr, !dbg !392
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !392
  %otherwise = load i64, ptr %field75, align 8, !dbg !392
  %call76 = call i64 @List.push(i64 %succ_ids73, i64 %otherwise), !dbg !392
  store i64 1, ptr %count, align 8, !dbg !393, !tbaa !9
  %s.ptr77 = inttoptr i64 %payload72 to ptr, !dbg !394
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 1, !dbg !394
  %targets = load i64, ptr %field78, align 8, !dbg !394
  %call79 = call i64 @List.len(i64 %targets), !dbg !394
  %si = alloca i64, align 8, !dbg !394
  store i64 0, ptr %si, align 8, !dbg !394
  br label %for.cond80, !dbg !394

match.next71:                                     ; preds = %match.next67
  %match.cmp95 = icmp eq i64 %tag, 0, !dbg !395
  br i1 %match.cmp95, label %match.arm94, label %match.end, !dbg !395

for.cond80:                                       ; preds = %for.inc82, %match.arm69
  %i84 = load i64, ptr %si, align 8, !dbg !394
  %cmp85 = icmp slt i64 %i84, %call79, !dbg !394
  br i1 %cmp85, label %for.body81, label %for.end83, !dbg !394

for.body81:                                       ; preds = %for.cond80
  %s.ptr86 = inttoptr i64 %payload72 to ptr, !dbg !396
  %field87 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 1, !dbg !396
  %targets88 = load i64, ptr %field87, align 8, !dbg !396
  %si89 = load i64, ptr %si, align 8, !dbg !396, !tbaa !9
  %idx = call i64 @List.__index(i64 %targets88, i64 %si89), !dbg !396
  %tgt = alloca i64, align 8, !dbg !396
  store i64 %idx, ptr %tgt, align 8, !dbg !396
    #dbg_declare(ptr %tgt, !357, !DIExpression(), !397)
  %succ_ids90 = load i64, ptr %succ_ids, align 8, !dbg !396, !tbaa !9
  %call91 = call i64 @SwitchTargetMirTermKind.__field_get_block(i64 %idx), !dbg !396
  %call92 = call i64 @List.push(i64 %succ_ids90, i64 %call91), !dbg !396
  %count93 = load i64, ptr %count, align 8, !dbg !395, !tbaa !9
  %add = add i64 %count93, 1, !dbg !395
  store i64 %add, ptr %count, align 8, !dbg !395, !tbaa !9
  br label %for.inc82, !dbg !395

for.inc82:                                        ; preds = %for.body81
  %i.cur = load i64, ptr %si, align 8, !dbg !395
  %i.next = add i64 %i.cur, 1, !dbg !395
  store i64 %i.next, ptr %si, align 8, !dbg !395
  br label %for.cond80, !dbg !395

for.end83:                                        ; preds = %for.cond80
  br label %match.end, !dbg !395

match.arm94:                                      ; preds = %match.next71
  store i64 0, ptr %count, align 8, !dbg !382, !tbaa !9
  store i64 0, ptr %match.res, align 8, !dbg !382
  br label %match.end, !dbg !382

for.cond122:                                      ; preds = %for.inc124, %for.end
  %i126 = load i64, ptr %lid, align 8, !dbg !389
  %cmp127 = icmp slt i64 %i126, %next_local_id, !dbg !389
  br i1 %cmp127, label %for.body123, label %for.end125, !dbg !389

for.body123:                                      ; preds = %for.cond122
  %lid128 = load i64, ptr %lid, align 8, !dbg !389, !tbaa !9
  %mb129 = load i64, ptr %mb, align 8, !dbg !389, !tbaa !9
  %s.ptr130 = inttoptr i64 %mb129 to ptr, !dbg !389
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 2, !dbg !389
  %locals = load i64, ptr %field131, align 8, !dbg !389
  %call132 = call i64 @List.len(i64 %locals), !dbg !389
  %lt = icmp slt i64 %lid128, %call132, !dbg !389
  %lt.i64 = zext i1 %lt to i64, !dbg !389
  %cond = trunc i64 %lt.i64 to i1, !dbg !389
  br i1 %cond, label %then, label %else, !dbg !389

for.inc124:                                       ; preds = %merge
  %i.cur144 = load i64, ptr %lid, align 8, !dbg !389
  %i.next145 = add i64 %i.cur144, 1, !dbg !389
  store i64 %i.next145, ptr %lid, align 8, !dbg !389
  br label %for.cond122, !dbg !389

for.end125:                                       ; preds = %for.cond122
  %mb146 = load i64, ptr %mb, align 8, !dbg !398, !tbaa !9
  %call147 = call i64 @MirBuilder.finish(i64 %mb146), !dbg !398
  %mir_body = alloca i64, align 8, !dbg !398
  store i64 %call147, ptr %mir_body, align 8, !dbg !398
    #dbg_declare(ptr %mir_body, !361, !DIExpression(), !399)
  %call148 = call i64 @analyze_cfg(i64 %call147), !dbg !400
  %cfg_info = alloca i64, align 8, !dbg !400
  store i64 %call148, ptr %cfg_info, align 8, !dbg !400
    #dbg_declare(ptr %cfg_info, !362, !DIExpression(), !401)
  %call149 = call i64 @check_borrows(i64 %call147, i64 %call148), !dbg !402
  %borrow_result = alloca i64, align 8, !dbg !402
  store i64 %call149, ptr %borrow_result, align 8, !dbg !402
    #dbg_declare(ptr %borrow_result, !363, !DIExpression(), !403)
  %call150 = call i64 @check_lifetimes(i64 %call147, i64 %call148), !dbg !404
  %lifetime_result = alloca i64, align 8, !dbg !404
  store i64 %call150, ptr %lifetime_result, align 8, !dbg !404
    #dbg_declare(ptr %lifetime_result, !364, !DIExpression(), !405)
  %call151 = call i64 @analyze_escapes(i64 %call147, i64 %call148, i64 %call150), !dbg !406
  %escape_result = alloca i64, align 8, !dbg !406
  store i64 %call151, ptr %escape_result, align 8, !dbg !406
    #dbg_declare(ptr %escape_result, !365, !DIExpression(), !407)
  %call152 = call i64 @borrow_error_count(i64 %call149), !dbg !408
  store i64 %call152, ptr @_struct_borrow_errors, align 8, !dbg !408, !tbaa !9
  %call153 = call i64 @lifetime_error_count(i64 %call150), !dbg !409
  store i64 %call153, ptr @_struct_lifetime_errors, align 8, !dbg !409, !tbaa !9
  %call154 = call i64 @escape_error_count(i64 %call151), !dbg !410
  store i64 %call154, ptr @_struct_escape_errors, align 8, !dbg !410, !tbaa !9
  %call155 = call i64 @run_dce(i64 %call147, i64 %call148), !dbg !411
  %dce_result = alloca i64, align 8, !dbg !411
  store i64 %call155, ptr %dce_result, align 8, !dbg !411
    #dbg_declare(ptr %dce_result, !366, !DIExpression(), !412)
  %call156 = call i64 @dce_blocks_removed(i64 %call155), !dbg !413
  store i64 %call156, ptr @_struct_dce_blocks, align 8, !dbg !413, !tbaa !9
  %call157 = call i64 @dce_stmts_removed(i64 %call155), !dbg !414
  store i64 %call157, ptr @_struct_dce_stmts, align 8, !dbg !414, !tbaa !9
  %mb158 = load i64, ptr %mb, align 8, !dbg !414, !tbaa !9
  %s.ptr159 = inttoptr i64 %mb158 to ptr, !dbg !414
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 10, !dbg !414
  %all_stmts = load i64, ptr %field160, align 8, !dbg !414
  %mb161 = load i64, ptr %mb, align 8, !dbg !414, !tbaa !9
  %s.ptr162 = inttoptr i64 %mb161 to ptr, !dbg !414
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 11, !dbg !414
  %stmt_block_ids = load i64, ptr %field163, align 8, !dbg !414
  %mb164 = load i64, ptr %mb, align 8, !dbg !414, !tbaa !9
  %s.ptr165 = inttoptr i64 %mb164 to ptr, !dbg !414
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 6, !dbg !414
  %block_terminators167 = load i64, ptr %field166, align 8, !dbg !414
  %mb168 = load i64, ptr %mb, align 8, !dbg !414, !tbaa !9
  %s.ptr169 = inttoptr i64 %mb168 to ptr, !dbg !414
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 8, !dbg !414
  %next_block_id171 = load i64, ptr %field170, align 8, !dbg !414
  %mb172 = load i64, ptr %mb, align 8, !dbg !414, !tbaa !9
  %s.ptr173 = inttoptr i64 %mb172 to ptr, !dbg !414
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 4, !dbg !414
  %next_local_id175 = load i64, ptr %field174, align 8, !dbg !414
  %succ_offsets176 = load i64, ptr %succ_offsets, align 8, !dbg !414, !tbaa !9
  %succ_counts177 = load i64, ptr %succ_counts, align 8, !dbg !414, !tbaa !9
  %succ_ids178 = load i64, ptr %succ_ids, align 8, !dbg !414, !tbaa !9
  %reachable179 = load i64, ptr %reachable, align 8, !dbg !414, !tbaa !9
  %rpo_order180 = load i64, ptr %rpo_order, align 8, !dbg !414, !tbaa !9
  %mb181 = load i64, ptr %mb, align 8, !dbg !414, !tbaa !9
  %s.ptr182 = inttoptr i64 %mb181 to ptr, !dbg !414
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr182, i32 0, i32 0, !dbg !414
  %name184 = load i64, ptr %field183, align 8, !dbg !414
  %local_names185 = load i64, ptr %local_names, align 8, !dbg !414, !tbaa !9
  %call186 = call i64 @mir_run_passes_with_data(i64 %all_stmts, i64 %stmt_block_ids, i64 %block_terminators167, i64 %next_block_id171, i64 %next_local_id175, i64 %succ_offsets176, i64 %succ_counts177, i64 %succ_ids178, i64 %reachable179, i64 %rpo_order180, i64 %name184, i64 %local_names185), !dbg !414
  ret i64 %call186, !dbg !414

then:                                             ; preds = %for.body123
  %local_names133 = load i64, ptr %local_names, align 8, !dbg !389, !tbaa !9
  %mb134 = load i64, ptr %mb, align 8, !dbg !389, !tbaa !9
  %s.ptr135 = inttoptr i64 %mb134 to ptr, !dbg !389
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 2, !dbg !389
  %locals137 = load i64, ptr %field136, align 8, !dbg !389
  %lid138 = load i64, ptr %lid, align 8, !dbg !389, !tbaa !9
  %tget139 = call i64 @__typed_list_get_8(i64 %locals137, i64 %lid138), !dbg !389
  %call140 = call i64 @_get_local_name(i64 %tget139), !dbg !389
  %call141 = call i64 @List.push(i64 %local_names133, i64 %call140), !dbg !389
  br label %merge, !dbg !389

else:                                             ; preds = %for.body123
  %local_names142 = load i64, ptr %local_names, align 8, !dbg !389, !tbaa !9
  %call143 = call i64 @List.push(i64 %local_names142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !389
  br label %merge, !dbg !389

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call141, %then ], [ %call143, %else ], !dbg !389
  br label %for.inc124, !dbg !389
}

declare i64 @MirTerminator.__field_get_kind(i64)

declare i64 @SwitchTargetMirTermKind.__field_get_block(i64)

declare i64 @cfg_analyze_full(i64, i64, i64, i64, i64, i64)

define internal i64 @_get_local_name(i64 %0) !dbg !415 {
entry:
  %local = alloca i64, align 8, !dbg !416
  store i64 %0, ptr %local, align 8, !dbg !416
  %local1 = load i64, ptr %local, align 8, !dbg !418, !tbaa !9
  %s.ptr = inttoptr i64 %local1 to ptr, !dbg !418
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !418
  %name = load i64, ptr %field, align 8, !dbg !418
  ret i64 %name, !dbg !418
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

define i64 @mir_result_fn_name() !dbg !419 {
entry:
  %_mir_fn_name = load i64, ptr @_mir_fn_name, align 8, !dbg !420, !tbaa !9
  ret i64 %_mir_fn_name, !dbg !420
}

define i64 @mir_result_blocks() !dbg !421 {
entry:
  %_mir_blocks = load i64, ptr @_mir_blocks, align 8, !dbg !422, !tbaa !9
  ret i64 %_mir_blocks, !dbg !422
}

define i64 @mir_result_locals() !dbg !423 {
entry:
  %_mir_locals = load i64, ptr @_mir_locals, align 8, !dbg !424, !tbaa !9
  ret i64 %_mir_locals, !dbg !424
}

define i64 @mir_result_stmts() !dbg !425 {
entry:
  %_mir_stmts = load i64, ptr @_mir_stmts, align 8, !dbg !426, !tbaa !9
  ret i64 %_mir_stmts, !dbg !426
}

define i64 @mir_result_params() !dbg !427 {
entry:
  %_mir_params = load i64, ptr @_mir_params, align 8, !dbg !428, !tbaa !9
  ret i64 %_mir_params, !dbg !428
}

define i64 @mir_result_struct_borrow_errors() !dbg !429 {
entry:
  %_struct_borrow_errors = load i64, ptr @_struct_borrow_errors, align 8, !dbg !430, !tbaa !9
  ret i64 %_struct_borrow_errors, !dbg !430
}

define i64 @mir_result_struct_lifetime_errors() !dbg !431 {
entry:
  %_struct_lifetime_errors = load i64, ptr @_struct_lifetime_errors, align 8, !dbg !432, !tbaa !9
  ret i64 %_struct_lifetime_errors, !dbg !432
}

define i64 @mir_result_struct_escape_errors() !dbg !433 {
entry:
  %_struct_escape_errors = load i64, ptr @_struct_escape_errors, align 8, !dbg !434, !tbaa !9
  ret i64 %_struct_escape_errors, !dbg !434
}

define i64 @mir_result_struct_dce_blocks() !dbg !435 {
entry:
  %_struct_dce_blocks = load i64, ptr @_struct_dce_blocks, align 8, !dbg !436, !tbaa !9
  ret i64 %_struct_dce_blocks, !dbg !436
}

define i64 @mir_result_struct_dce_stmts() !dbg !417 {
entry:
  %_struct_dce_stmts = load i64, ptr @_struct_dce_stmts, align 8, !dbg !416, !tbaa !9
  ret i64 %_struct_dce_stmts, !dbg !416
}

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
!9 = !{!10, !10, i64 0}
!10 = !{!"vela_i64", !11, i64 0}
!11 = !{!"omnipotent_char", !12, i64 0}
!12 = !{!"Vela TBAA"}
!13 = !DILocation(line: 43, scope: !2)
!14 = !DILocation(line: 44, column: 5, scope: !2)
!15 = distinct !DISubprogram(name: "MirBuilder.run", linkageName: "MirBuilder.run", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17, !18, !19, !20, !21, !22, !23, !24}
!17 = !DILocalVariable(name: "p", scope: !15, file: !1, line: 82, type: !7)
!18 = !DILocalVariable(name: "p_name", scope: !15, file: !1, line: 83, type: !7)
!19 = !DILocalVariable(name: "p_typ", scope: !15, file: !1, line: 84, type: !7)
!20 = !DILocalVariable(name: "p_id", scope: !15, file: !1, line: 85, type: !7)
!21 = !DILocalVariable(name: "lid", scope: !15, file: !1, line: 86, type: !7)
!22 = !DILocalVariable(name: "f_body", scope: !15, file: !1, line: 93, type: !7)
!23 = !DILocalVariable(name: "val", scope: !15, file: !1, line: 96, type: !7)
!24 = !DILocalVariable(name: "pos", scope: !15, file: !1, line: 97, type: !7)
!25 = !DILocation(line: 80, column: 9, scope: !15)
!26 = !DILocation(line: 82, column: 13, scope: !15)
!27 = !DILocation(line: 82, scope: !15)
!28 = !DILocation(line: 83, column: 13, scope: !15)
!29 = !DILocation(line: 83, scope: !15)
!30 = !DILocation(line: 84, column: 13, scope: !15)
!31 = !DILocation(line: 84, scope: !15)
!32 = !DILocation(line: 85, column: 13, scope: !15)
!33 = !DILocation(line: 85, scope: !15)
!34 = !DILocation(line: 86, column: 13, scope: !15)
!35 = !DILocation(line: 86, scope: !15)
!36 = !DILocation(line: 93, column: 13, scope: !15)
!37 = !DILocation(line: 93, scope: !15)
!38 = !DILocation(line: 97, column: 21, scope: !15)
!39 = !DILocation(line: 96, column: 21, scope: !15)
!40 = !DILocation(line: 96, scope: !15)
!41 = !DILocation(line: 97, scope: !15)
!42 = distinct !DISubprogram(name: "MirBuilder.new_named_local", linkageName: "MirBuilder.new_named_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "id", scope: !42, file: !1, line: 216, type: !7)
!45 = !DILocation(line: 211, column: 9, scope: !46)
!46 = distinct !DISubprogram(name: "MirBuilder.new_temp", linkageName: "MirBuilder.new_temp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49}
!48 = !DILocalVariable(name: "id", scope: !46, file: !1, line: 207, type: !7)
!49 = !DILocalVariable(name: "name", scope: !46, file: !1, line: 209, type: !7)
!50 = !DILocation(line: 216, column: 9, scope: !42)
!51 = !DILocation(line: 216, scope: !42)
!52 = !DILocation(line: 217, column: 28, scope: !42)
!53 = !DILocation(line: 219, column: 9, scope: !42)
!54 = distinct !DISubprogram(name: "MirBuilder.bind", linkageName: "MirBuilder.bind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = distinct !DISubprogram(name: "MirBuilder.build_block_stmts", linkageName: "MirBuilder.build_block_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57, !58}
!57 = !DILocalVariable(name: "n", scope: !55, file: !1, line: 343, type: !7)
!58 = !DILocalVariable(name: "s", scope: !55, file: !1, line: 348, type: !7)
!59 = !DILocation(line: 335, column: 9, scope: !60)
!60 = distinct !DISubprogram(name: "MirBuilder.loop_exit_target", linkageName: "MirBuilder.loop_exit_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62}
!62 = !DILocalVariable(name: "len", scope: !60, file: !1, line: 331, type: !7)
!63 = !DILocation(line: 343, column: 9, scope: !55)
!64 = !DILocation(line: 343, scope: !55)
!65 = !DILocation(line: 344, column: 9, scope: !55)
!66 = !DILocation(line: 348, column: 13, scope: !55)
!67 = !DILocation(line: 346, column: 17, scope: !55)
!68 = !DILocation(line: 348, scope: !55)
!69 = distinct !DISubprogram(name: "MirBuilder.current_block_terminated", linkageName: "MirBuilder.current_block_terminated", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 190, column: 31, scope: !71)
!71 = distinct !DISubprogram(name: "MirBuilder.terminate_block", linkageName: "MirBuilder.terminate_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74, !75}
!73 = !DILocalVariable(name: "target", scope: !71, file: !1, line: 177, type: !7)
!74 = !DILocalVariable(name: "new_terms", scope: !71, file: !1, line: 178, type: !7)
!75 = !DILocalVariable(name: "new_flags", scope: !71, file: !1, line: 179, type: !7)
!76 = !DILocation(line: 196, column: 13, scope: !69)
!77 = !DILocation(line: 198, column: 9, scope: !69)
!78 = distinct !DISubprogram(name: "MirBuilder.emit_assign", linkageName: "MirBuilder.emit_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80}
!80 = !DILocalVariable(name: "stmt", scope: !78, file: !1, line: 250, type: !7)
!81 = !DILocation(line: 238, column: 9, scope: !82)
!82 = distinct !DISubprogram(name: "MirBuilder.resolve_binding", linkageName: "MirBuilder.resolve_binding", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "i", scope: !82, file: !1, line: 231, type: !7)
!85 = !DILocation(line: 248, column: 13, scope: !78)
!86 = !DILocation(line: 250, column: 9, scope: !78)
!87 = !DILocation(line: 250, scope: !78)
!88 = !DILocation(line: 167, column: 28, scope: !89)
!89 = distinct !DISubprogram(name: "MirBuilder.switch_to_block", linkageName: "MirBuilder.switch_to_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 173, column: 13, scope: !71)
!91 = !DILocation(line: 177, column: 9, scope: !71)
!92 = !DILocation(line: 177, scope: !71)
!93 = !DILocation(line: 178, column: 9, scope: !71)
!94 = !DILocation(line: 178, scope: !71)
!95 = !DILocation(line: 179, column: 9, scope: !71)
!96 = !DILocation(line: 179, scope: !71)
!97 = !DILocation(line: 180, column: 9, scope: !71)
!98 = !DILocation(line: 189, column: 32, scope: !71)
!99 = distinct !DISubprogram(name: "MirBuilder.terminate_void_return", linkageName: "MirBuilder.terminate_void_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!100 = !DILocation(line: 270, column: 9, scope: !101)
!101 = distinct !DISubprogram(name: "MirBuilder.emit_void_call", linkageName: "MirBuilder.emit_void_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103}
!103 = !DILocalVariable(name: "stmt", scope: !101, file: !1, line: 270, type: !7)
!104 = distinct !DISubprogram(name: "MirBuilder.finish", linkageName: "MirBuilder.finish", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106, !107, !108, !109, !110, !111}
!106 = !DILocalVariable(name: "body", scope: !104, file: !1, line: 116, type: !7)
!107 = !DILocalVariable(name: "body_params", scope: !104, file: !1, line: 117, type: !7)
!108 = !DILocalVariable(name: "body_locals", scope: !104, file: !1, line: 118, type: !7)
!109 = !DILocalVariable(name: "body_blocks", scope: !104, file: !1, line: 119, type: !7)
!110 = !DILocalVariable(name: "blk", scope: !104, file: !1, line: 130, type: !7)
!111 = !DILocalVariable(name: "blk_stmts", scope: !104, file: !1, line: 131, type: !7)
!112 = !DILocation(line: 116, column: 9, scope: !104)
!113 = !DILocation(line: 116, scope: !104)
!114 = !DILocation(line: 117, column: 9, scope: !104)
!115 = !DILocation(line: 117, scope: !104)
!116 = !DILocation(line: 118, column: 9, scope: !104)
!117 = !DILocation(line: 118, scope: !104)
!118 = !DILocation(line: 119, column: 9, scope: !104)
!119 = !DILocation(line: 119, scope: !104)
!120 = !DILocation(line: 121, column: 9, scope: !104)
!121 = !DILocation(line: 125, column: 9, scope: !104)
!122 = !DILocation(line: 129, column: 9, scope: !104)
!123 = !DILocation(line: 130, column: 13, scope: !104)
!124 = !DILocation(line: 130, scope: !104)
!125 = !DILocation(line: 131, column: 13, scope: !104)
!126 = !DILocation(line: 131, scope: !104)
!127 = !DILocation(line: 133, column: 13, scope: !104)
!128 = !DILocation(line: 141, column: 9, scope: !104)
!129 = distinct !DISubprogram(name: "MirBuilder.get_fn_name", linkageName: "MirBuilder.get_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 145, column: 52, scope: !129)
!131 = distinct !DISubprogram(name: "MirBuilder.get_block_count", linkageName: "MirBuilder.get_block_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = !DILocation(line: 146, column: 53, scope: !131)
!133 = distinct !DISubprogram(name: "MirBuilder.get_local_count", linkageName: "MirBuilder.get_local_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 147, column: 53, scope: !133)
!135 = distinct !DISubprogram(name: "MirBuilder.get_param_count", linkageName: "MirBuilder.get_param_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!136 = !DILocation(line: 148, column: 53, scope: !135)
!137 = distinct !DISubprogram(name: "MirBuilder.get_stmt_count", linkageName: "MirBuilder.get_stmt_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 149, column: 52, scope: !137)
!139 = distinct !DISubprogram(name: "MirBuilder.create_block", linkageName: "MirBuilder.create_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141}
!141 = !DILocalVariable(name: "id", scope: !139, file: !1, line: 157, type: !7)
!142 = !DILocation(line: 157, column: 9, scope: !139)
!143 = !DILocation(line: 157, scope: !139)
!144 = !DILocation(line: 158, column: 28, scope: !139)
!145 = !DILocation(line: 162, column: 9, scope: !139)
!146 = !DILocation(line: 207, column: 9, scope: !46)
!147 = !DILocation(line: 207, scope: !46)
!148 = !DILocation(line: 208, column: 28, scope: !46)
!149 = !DILocation(line: 209, column: 9, scope: !46)
!150 = !DILocation(line: 209, scope: !46)
!151 = !DILocation(line: 231, column: 9, scope: !82)
!152 = !DILocation(line: 231, scope: !82)
!153 = !DILocation(line: 232, column: 9, scope: !82)
!154 = !DILocation(line: 233, column: 15, scope: !82)
!155 = !DILocation(line: 235, column: 17, scope: !82)
!156 = distinct !DISubprogram(name: "MirBuilder.emit_call", linkageName: "MirBuilder.emit_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158}
!158 = !DILocalVariable(name: "stmt", scope: !156, file: !1, line: 260, type: !7)
!159 = !DILocation(line: 258, column: 13, scope: !156)
!160 = !DILocation(line: 260, column: 9, scope: !156)
!161 = !DILocation(line: 260, scope: !156)
!162 = !DILocation(line: 268, column: 13, scope: !101)
!163 = !DILocation(line: 270, scope: !101)
!164 = distinct !DISubprogram(name: "MirBuilder.emit_goto", linkageName: "MirBuilder.emit_goto", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!165 = distinct !DISubprogram(name: "MirBuilder.emit_branch", linkageName: "MirBuilder.emit_branch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = distinct !DISubprogram(name: "MirBuilder.push_loop", linkageName: "MirBuilder.push_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!167 = distinct !DISubprogram(name: "MirBuilder.pop_loop", linkageName: "MirBuilder.pop_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169, !170, !171}
!169 = !DILocalVariable(name: "len", scope: !167, file: !1, line: 308, type: !7)
!170 = !DILocalVariable(name: "new_conds", scope: !167, file: !1, line: 312, type: !7)
!171 = !DILocalVariable(name: "new_exits", scope: !167, file: !1, line: 313, type: !7)
!172 = !DILocation(line: 308, column: 9, scope: !167)
!173 = !DILocation(line: 308, scope: !167)
!174 = !DILocation(line: 310, column: 13, scope: !167)
!175 = !DILocation(line: 312, column: 9, scope: !167)
!176 = !DILocation(line: 312, scope: !167)
!177 = !DILocation(line: 313, column: 9, scope: !167)
!178 = !DILocation(line: 313, scope: !167)
!179 = !DILocation(line: 314, column: 9, scope: !167)
!180 = !DILocation(line: 318, column: 31, scope: !167)
!181 = !DILocation(line: 319, column: 31, scope: !167)
!182 = distinct !DISubprogram(name: "MirBuilder.loop_cond_target", linkageName: "MirBuilder.loop_cond_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !183)
!183 = !{!184}
!184 = !DILocalVariable(name: "len", scope: !182, file: !1, line: 323, type: !7)
!185 = !DILocation(line: 323, column: 9, scope: !182)
!186 = !DILocation(line: 323, scope: !182)
!187 = !DILocation(line: 325, column: 13, scope: !182)
!188 = !DILocation(line: 327, column: 9, scope: !182)
!189 = !DILocation(line: 331, column: 9, scope: !60)
!190 = !DILocation(line: 331, scope: !60)
!191 = !DILocation(line: 333, column: 13, scope: !60)
!192 = distinct !DISubprogram(name: "MirBuilder.build_stmt", linkageName: "MirBuilder.build_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!193 = !DILocation(line: 355, column: 13, scope: !192)
!194 = distinct !DISubprogram(name: "MirBuilder.build_expr_stmt", linkageName: "MirBuilder.build_expr_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!195 = distinct !DISubprogram(name: "MirBuilder.build_var_decl", linkageName: "MirBuilder.build_var_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200, !201}
!197 = !DILocalVariable(name: "v_name", scope: !195, file: !1, line: 399, type: !7)
!198 = !DILocalVariable(name: "v_typ", scope: !195, file: !1, line: 400, type: !7)
!199 = !DILocalVariable(name: "v_id", scope: !195, file: !1, line: 401, type: !7)
!200 = !DILocalVariable(name: "lid", scope: !195, file: !1, line: 402, type: !7)
!201 = !DILocalVariable(name: "val", scope: !195, file: !1, line: 406, type: !7)
!202 = !DILocation(line: 399, column: 9, scope: !195)
!203 = !DILocation(line: 399, scope: !195)
!204 = !DILocation(line: 400, column: 9, scope: !195)
!205 = !DILocation(line: 400, scope: !195)
!206 = !DILocation(line: 401, column: 9, scope: !195)
!207 = !DILocation(line: 401, scope: !195)
!208 = !DILocation(line: 402, column: 9, scope: !195)
!209 = !DILocation(line: 402, scope: !195)
!210 = !DILocation(line: 406, column: 17, scope: !195)
!211 = !DILocation(line: 406, scope: !195)
!212 = distinct !DISubprogram(name: "MirBuilder.build_const_decl", linkageName: "MirBuilder.build_const_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214, !215, !216, !217, !218}
!214 = !DILocalVariable(name: "c_name", scope: !212, file: !1, line: 414, type: !7)
!215 = !DILocalVariable(name: "c_typ", scope: !212, file: !1, line: 415, type: !7)
!216 = !DILocalVariable(name: "c_id", scope: !212, file: !1, line: 416, type: !7)
!217 = !DILocalVariable(name: "lid", scope: !212, file: !1, line: 417, type: !7)
!218 = !DILocalVariable(name: "val", scope: !212, file: !1, line: 419, type: !7)
!219 = !DILocation(line: 414, column: 9, scope: !212)
!220 = !DILocation(line: 414, scope: !212)
!221 = !DILocation(line: 415, column: 9, scope: !212)
!222 = !DILocation(line: 415, scope: !212)
!223 = !DILocation(line: 416, column: 9, scope: !212)
!224 = !DILocation(line: 416, scope: !212)
!225 = !DILocation(line: 417, column: 9, scope: !212)
!226 = !DILocation(line: 417, scope: !212)
!227 = !DILocation(line: 419, column: 9, scope: !212)
!228 = !DILocation(line: 419, scope: !212)
!229 = distinct !DISubprogram(name: "MirBuilder.build_assign_stmt", linkageName: "MirBuilder.build_assign_stmt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !230)
!230 = !{!231, !232}
!231 = !DILocalVariable(name: "val", scope: !229, file: !1, line: 424, type: !7)
!232 = !DILocalVariable(name: "dest", scope: !229, file: !1, line: 425, type: !7)
!233 = !DILocation(line: 424, column: 9, scope: !229)
!234 = !DILocation(line: 424, scope: !229)
!235 = !DILocation(line: 425, column: 9, scope: !229)
!236 = !DILocation(line: 425, scope: !229)
!237 = distinct !DISubprogram(name: "MirBuilder.build_return", linkageName: "MirBuilder.build_return", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239}
!239 = !DILocalVariable(name: "val", scope: !237, file: !1, line: 432, type: !7)
!240 = !DILocation(line: 432, column: 17, scope: !237)
!241 = !DILocation(line: 432, scope: !237)
!242 = distinct !DISubprogram(name: "MirBuilder.build_loop", linkageName: "MirBuilder.build_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!243 = distinct !DISubprogram(name: "MirBuilder.build_break", linkageName: "MirBuilder.build_break", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !244)
!244 = !{!245}
!245 = !DILocalVariable(name: "target", scope: !243, file: !1, line: 502, type: !7)
!246 = !DILocation(line: 487, column: 9, scope: !247)
!247 = distinct !DISubprogram(name: "MirBuilder.build_infinite_loop", linkageName: "MirBuilder.build_infinite_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250}
!249 = !DILocalVariable(name: "body_bb", scope: !247, file: !1, line: 486, type: !7)
!250 = !DILocalVariable(name: "exit_bb", scope: !247, file: !1, line: 487, type: !7)
!251 = !DILocation(line: 502, column: 9, scope: !243)
!252 = !DILocation(line: 502, scope: !243)
!253 = distinct !DISubprogram(name: "MirBuilder.build_continue", linkageName: "MirBuilder.build_continue", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !254)
!254 = !{!255}
!255 = !DILocalVariable(name: "target", scope: !253, file: !1, line: 507, type: !7)
!256 = !DILocation(line: 507, column: 9, scope: !253)
!257 = !DILocation(line: 507, scope: !253)
!258 = distinct !DISubprogram(name: "MirBuilder.build_place", linkageName: "MirBuilder.build_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !259)
!259 = !{!260, !261, !262, !263}
!260 = !DILocalVariable(name: "lid", scope: !258, file: !1, line: 519, type: !7)
!261 = !DILocalVariable(name: "val", scope: !258, file: !1, line: 530, type: !7)
!262 = !DILocalVariable(name: "tid", scope: !258, file: !1, line: 531, type: !7)
!263 = !DILocalVariable(name: "pos", scope: !258, file: !1, line: 532, type: !7)
!264 = !DILocation(line: 534, column: 17, scope: !258)
!265 = !DILocation(line: 519, column: 17, scope: !258)
!266 = !DILocation(line: 519, scope: !258)
!267 = !DILocation(line: 520, column: 17, scope: !258)
!268 = !DILocation(line: 523, column: 17, scope: !258)
!269 = !DILocation(line: 526, column: 17, scope: !258)
!270 = !DILocation(line: 530, column: 17, scope: !258)
!271 = !DILocation(line: 530, scope: !258)
!272 = !DILocation(line: 531, column: 17, scope: !258)
!273 = !DILocation(line: 531, scope: !258)
!274 = !DILocation(line: 532, column: 17, scope: !258)
!275 = !DILocation(line: 532, scope: !258)
!276 = distinct !DISubprogram(name: "MirBuilder.build_while_loop", linkageName: "MirBuilder.build_while_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !277)
!277 = !{!278, !279, !280, !281}
!278 = !DILocalVariable(name: "cond_bb", scope: !276, file: !1, line: 457, type: !7)
!279 = !DILocalVariable(name: "body_bb", scope: !276, file: !1, line: 458, type: !7)
!280 = !DILocalVariable(name: "exit_bb", scope: !276, file: !1, line: 459, type: !7)
!281 = !DILocalVariable(name: "cond_op", scope: !276, file: !1, line: 466, type: !7)
!282 = !DILocation(line: 457, column: 9, scope: !276)
!283 = !DILocation(line: 457, scope: !276)
!284 = !DILocation(line: 458, column: 9, scope: !276)
!285 = !DILocation(line: 458, scope: !276)
!286 = !DILocation(line: 459, column: 9, scope: !276)
!287 = !DILocation(line: 459, scope: !276)
!288 = !DILocation(line: 466, column: 17, scope: !276)
!289 = !DILocation(line: 466, scope: !276)
!290 = !DILocation(line: 486, column: 9, scope: !247)
!291 = !DILocation(line: 486, scope: !247)
!292 = !DILocation(line: 487, scope: !247)
!293 = distinct !DISubprogram(name: "MirBuilder.build_field_place", linkageName: "MirBuilder.build_field_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !294)
!294 = !{!295, !296, !297}
!295 = !DILocalVariable(name: "base", scope: !293, file: !1, line: 542, type: !7)
!296 = !DILocalVariable(name: "projs", scope: !293, file: !1, line: 544, type: !7)
!297 = !DILocalVariable(name: "fp", scope: !293, file: !1, line: 545, type: !7)
!298 = !DILocation(line: 554, column: 17, scope: !293)
!299 = !DILocation(line: 542, column: 17, scope: !293)
!300 = !DILocation(line: 542, scope: !293)
!301 = !DILocation(line: 544, column: 17, scope: !293)
!302 = !DILocation(line: 544, scope: !293)
!303 = !DILocation(line: 545, column: 17, scope: !293)
!304 = !DILocation(line: 545, scope: !293)
!305 = !DILocation(line: 551, column: 17, scope: !293)
!306 = distinct !DISubprogram(name: "MirBuilder.build_index_place", linkageName: "MirBuilder.build_index_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !307)
!307 = !{!308, !309, !310, !311, !312, !313}
!308 = !DILocalVariable(name: "base", scope: !306, file: !1, line: 562, type: !7)
!309 = !DILocalVariable(name: "index_op", scope: !306, file: !1, line: 563, type: !7)
!310 = !DILocalVariable(name: "index_local", scope: !306, file: !1, line: 565, type: !7)
!311 = !DILocalVariable(name: "pos", scope: !306, file: !1, line: 566, type: !7)
!312 = !DILocalVariable(name: "projs", scope: !306, file: !1, line: 569, type: !7)
!313 = !DILocalVariable(name: "ip", scope: !306, file: !1, line: 570, type: !7)
!314 = !DILocation(line: 578, column: 17, scope: !306)
!315 = !DILocation(line: 562, column: 17, scope: !306)
!316 = !DILocation(line: 562, scope: !306)
!317 = !DILocation(line: 563, column: 17, scope: !306)
!318 = !DILocation(line: 563, scope: !306)
!319 = !DILocation(line: 565, column: 17, scope: !306)
!320 = !DILocation(line: 565, scope: !306)
!321 = !DILocation(line: 566, column: 17, scope: !306)
!322 = !DILocation(line: 566, scope: !306)
!323 = !DILocation(line: 569, column: 17, scope: !306)
!324 = !DILocation(line: 569, scope: !306)
!325 = !DILocation(line: 570, column: 17, scope: !306)
!326 = !DILocation(line: 570, scope: !306)
!327 = !DILocation(line: 575, column: 17, scope: !306)
!328 = distinct !DISubprogram(name: "_run_and_store", linkageName: "_run_and_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !329)
!329 = !{!330, !331}
!330 = !DILocalVariable(name: "ret_id", scope: !328, file: !1, line: 597, type: !7)
!331 = !DILocalVariable(name: "entry", scope: !328, file: !1, line: 598, type: !7)
!332 = !DILocation(line: 597, column: 5, scope: !328)
!333 = !DILocation(line: 597, scope: !328)
!334 = !DILocation(line: 598, column: 5, scope: !328)
!335 = !DILocation(line: 598, scope: !328)
!336 = !DILocation(line: 600, column: 18, scope: !328)
!337 = !DILocation(line: 601, column: 17, scope: !328)
!338 = !DILocation(line: 602, column: 17, scope: !328)
!339 = !DILocation(line: 603, column: 16, scope: !328)
!340 = !DILocation(line: 604, column: 17, scope: !328)
!341 = distinct !DISubprogram(name: "mir_build", linkageName: "mir_build", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !342)
!342 = !{!343}
!343 = !DILocalVariable(name: "mb", scope: !341, file: !1, line: 608, type: !7)
!344 = !DILocation(line: 608, column: 5, scope: !341)
!345 = !DILocation(line: 608, scope: !341)
!346 = !{!347, !347, i64 0}
!347 = !{!"vela_ptr", !11, i64 0}
!348 = distinct !DISubprogram(name: "mir_build_and_cfg", linkageName: "mir_build_and_cfg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !349)
!349 = !{!350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366}
!350 = !DILocalVariable(name: "mb", scope: !348, file: !1, line: 624, type: !7)
!351 = !DILocalVariable(name: "succ_offsets", scope: !348, file: !1, line: 637, type: !7)
!352 = !DILocalVariable(name: "succ_counts", scope: !348, file: !1, line: 638, type: !7)
!353 = !DILocalVariable(name: "succ_ids", scope: !348, file: !1, line: 639, type: !7)
!354 = !DILocalVariable(name: "offset", scope: !348, file: !1, line: 641, type: !7)
!355 = !DILocalVariable(name: "term", scope: !348, file: !1, line: 643, type: !7)
!356 = !DILocalVariable(name: "count", scope: !348, file: !1, line: 644, type: !7)
!357 = !DILocalVariable(name: "tgt", scope: !348, file: !1, line: 661, type: !7)
!358 = !DILocalVariable(name: "reachable", scope: !348, file: !1, line: 671, type: !7)
!359 = !DILocalVariable(name: "rpo_order", scope: !348, file: !1, line: 672, type: !7)
!360 = !DILocalVariable(name: "local_names", scope: !348, file: !1, line: 678, type: !7)
!361 = !DILocalVariable(name: "mir_body", scope: !348, file: !1, line: 687, type: !7)
!362 = !DILocalVariable(name: "cfg_info", scope: !348, file: !1, line: 689, type: !7)
!363 = !DILocalVariable(name: "borrow_result", scope: !348, file: !1, line: 690, type: !7)
!364 = !DILocalVariable(name: "lifetime_result", scope: !348, file: !1, line: 691, type: !7)
!365 = !DILocalVariable(name: "escape_result", scope: !348, file: !1, line: 692, type: !7)
!366 = !DILocalVariable(name: "dce_result", scope: !348, file: !1, line: 699, type: !7)
!367 = !DILocation(line: 624, column: 5, scope: !348)
!368 = !DILocation(line: 624, scope: !348)
!369 = !DILocation(line: 637, column: 5, scope: !348)
!370 = !DILocation(line: 637, scope: !348)
!371 = !DILocation(line: 638, column: 5, scope: !348)
!372 = !DILocation(line: 638, scope: !348)
!373 = !DILocation(line: 639, column: 5, scope: !348)
!374 = !DILocation(line: 639, scope: !348)
!375 = !DILocation(line: 640, column: 5, scope: !348)
!376 = !DILocation(line: 641, column: 9, scope: !348)
!377 = !DILocation(line: 641, scope: !348)
!378 = !DILocation(line: 643, column: 9, scope: !348)
!379 = !DILocation(line: 643, scope: !348)
!380 = !DILocation(line: 644, column: 9, scope: !348)
!381 = !DILocation(line: 644, scope: !348)
!382 = !DILocation(line: 666, column: 48, scope: !348)
!383 = !DILocation(line: 671, column: 5, scope: !348)
!384 = !DILocation(line: 671, scope: !348)
!385 = !DILocation(line: 672, column: 5, scope: !348)
!386 = !DILocation(line: 672, scope: !348)
!387 = !DILocation(line: 678, column: 5, scope: !348)
!388 = !DILocation(line: 678, scope: !348)
!389 = !DILocation(line: 679, column: 5, scope: !348)
!390 = !DILocation(line: 649, column: 23, scope: !348)
!391 = !DILocation(line: 654, column: 23, scope: !348)
!392 = !DILocation(line: 656, column: 46, scope: !348)
!393 = !DILocation(line: 659, column: 23, scope: !348)
!394 = !DILocation(line: 660, column: 17, scope: !348)
!395 = !DILocation(line: 663, column: 27, scope: !348)
!396 = !DILocation(line: 661, column: 21, scope: !348)
!397 = !DILocation(line: 661, scope: !348)
!398 = !DILocation(line: 687, column: 5, scope: !348)
!399 = !DILocation(line: 687, scope: !348)
!400 = !DILocation(line: 689, column: 5, scope: !348)
!401 = !DILocation(line: 689, scope: !348)
!402 = !DILocation(line: 690, column: 5, scope: !348)
!403 = !DILocation(line: 690, scope: !348)
!404 = !DILocation(line: 691, column: 5, scope: !348)
!405 = !DILocation(line: 691, scope: !348)
!406 = !DILocation(line: 692, column: 5, scope: !348)
!407 = !DILocation(line: 692, scope: !348)
!408 = !DILocation(line: 694, column: 27, scope: !348)
!409 = !DILocation(line: 695, column: 29, scope: !348)
!410 = !DILocation(line: 696, column: 27, scope: !348)
!411 = !DILocation(line: 699, column: 5, scope: !348)
!412 = !DILocation(line: 699, scope: !348)
!413 = !DILocation(line: 700, column: 24, scope: !348)
!414 = !DILocation(line: 701, column: 23, scope: !348)
!415 = distinct !DISubprogram(name: "_get_local_name", linkageName: "_get_local_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!416 = !DILocation(line: 718, column: 44, scope: !417)
!417 = distinct !DISubprogram(name: "mir_result_struct_dce_stmts", linkageName: "mir_result_struct_dce_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!418 = !DILocation(line: 722, column: 5, scope: !415)
!419 = distinct !DISubprogram(name: "mir_result_fn_name", linkageName: "mir_result_fn_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!420 = !DILocation(line: 709, column: 38, scope: !419)
!421 = distinct !DISubprogram(name: "mir_result_blocks", linkageName: "mir_result_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!422 = !DILocation(line: 710, column: 34, scope: !421)
!423 = distinct !DISubprogram(name: "mir_result_locals", linkageName: "mir_result_locals", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!424 = !DILocation(line: 711, column: 34, scope: !423)
!425 = distinct !DISubprogram(name: "mir_result_stmts", linkageName: "mir_result_stmts", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!426 = !DILocation(line: 712, column: 33, scope: !425)
!427 = distinct !DISubprogram(name: "mir_result_params", linkageName: "mir_result_params", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!428 = !DILocation(line: 713, column: 34, scope: !427)
!429 = distinct !DISubprogram(name: "mir_result_struct_borrow_errors", linkageName: "mir_result_struct_borrow_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!430 = !DILocation(line: 714, column: 48, scope: !429)
!431 = distinct !DISubprogram(name: "mir_result_struct_lifetime_errors", linkageName: "mir_result_struct_lifetime_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!432 = !DILocation(line: 715, column: 50, scope: !431)
!433 = distinct !DISubprogram(name: "mir_result_struct_escape_errors", linkageName: "mir_result_struct_escape_errors", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!434 = !DILocation(line: 716, column: 48, scope: !433)
!435 = distinct !DISubprogram(name: "mir_result_struct_dce_blocks", linkageName: "mir_result_struct_dce_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!436 = !DILocation(line: 717, column: 45, scope: !435)
