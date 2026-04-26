; ModuleID = 'bootstrap/stage2/src/mir/mir.vl'
source_filename = "bootstrap/stage2/src/mir/mir.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%enum.MirInstr = type { i8, i64 }
%enum.MirProj = type { i8, i64 }
%enum.MirRVal = type { i8, i64 }
%enum.MirOp = type { i8, i64 }
%enum.MirConstKind = type { i8, i64 }
%enum.MirAggKind = type { i8, i64 }
%enum.MirTermKind = type { i8, i64 }
%Type = type { i8, i64 }

@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64

define i64 @MirBody.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @MirBody.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBody.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @MirBody.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBody.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @MirBody.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBody.__field_get_locals(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %locals = load i64, ptr %f.ptr, align 8
  ret i64 %locals
}

define i64 @MirBody.__field_set_locals(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBody.__field_get_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %blocks = load i64, ptr %f.ptr, align 8
  ret i64 %blocks
}

define i64 @MirBody.__field_set_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBlock.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @MirBlock.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBlock.__field_get_label(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %label = load i64, ptr %f.ptr, align 8
  ret i64 %label
}

define i64 @MirBlock.__field_set_label(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBlock.__field_get_stmts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %stmts = load i64, ptr %f.ptr, align 8
  ret i64 %stmts
}

define i64 @MirBlock.__field_set_stmts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBlock.__field_get_terminator(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %terminator = load i64, ptr %f.ptr, align 8
  ret i64 %terminator
}

define i64 @MirBlock.__field_set_terminator(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocal.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @MirLocal.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocal.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @MirLocal.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocal.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @MirLocal.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocal.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @MirLocal.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocalKind.Parameter() {
entry:
  ret i64 0
}

define i64 @MirLocalKind.Variable() {
entry:
  ret i64 1
}

define i64 @MirLocalKind.Temporary() {
entry:
  ret i64 2
}

define i64 @MirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @MirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirStmt.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @MirStmt.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @MirInstr.Assign(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirInstr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirInstr, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirInstr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

declare noalias ptr @malloc(i32)

define ptr @MirInstr.Call(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirInstr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirInstr, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirInstr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirInstr.Drop(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirInstr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirInstr, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirInstr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirInstr.Phi(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirInstr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirInstr, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirInstr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @AssignMirInstr.__field_get_dest(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %dest = load i64, ptr %f.ptr, align 8
  ret i64 %dest
}

define i64 @AssignMirInstr.__field_set_dest(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignMirInstr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AssignMirInstr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlaceMirOp.__field_get_local_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %local_id = load i64, ptr %f.ptr, align 8
  ret i64 %local_id
}

define i64 @PlaceMirOp.__field_set_local_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlaceMirOp.__field_get_projections(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %projections = load i64, ptr %f.ptr, align 8
  ret i64 %projections
}

define i64 @PlaceMirOp.__field_set_projections(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @MirProj.Deref() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirProj, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirProj, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @MirProj.Field(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirProj, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirProj, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirProj, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirProj.Index(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirProj, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirProj, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirProj, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @FieldMirProj.__field_get_field_idx(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %field_idx = load i64, ptr %f.ptr, align 8
  ret i64 %field_idx
}

define i64 @FieldMirProj.__field_set_field_idx(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldMirProj.__field_get_field_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @FieldMirProj.__field_set_field_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldMirProj.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @FieldMirProj.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexMirProj.__field_get_index_local(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %index_local = load i64, ptr %f.ptr, align 8
  ret i64 %index_local
}

define i64 @IndexMirProj.__field_set_index_local(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexMirProj.__field_get_elem_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %elem_type = load i64, ptr %f.ptr, align 8
  ret i64 %elem_type
}

define i64 @IndexMirProj.__field_set_elem_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @MirRVal.Use(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirRVal, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirRVal.BinaryOp(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirRVal, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirRVal.UnaryOp(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirRVal, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirRVal.Ref(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirRVal, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirRVal.Aggregate(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirRVal, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirRVal.Cast(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirRVal, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirRVal, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirOp.Constant(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirOp, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirOp, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirOp, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirOp.Place(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirOp, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirOp, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirOp, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @ConstantMirOp.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @ConstantMirOp.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstantMirOp.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @ConstantMirOp.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @MirConstKind.Int(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirConstKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirConstKind.Float(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirConstKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirConstKind.Bool(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirConstKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirConstKind.Str(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirConstKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirConstKind.Unit() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirConstKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirConstKind, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define i64 @BinaryOpMirRVal.__field_get_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @BinaryOpMirRVal.__field_set_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryOpMirRVal.__field_get_left(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %left = load i64, ptr %f.ptr, align 8
  ret i64 %left
}

define i64 @BinaryOpMirRVal.__field_set_left(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryOpMirRVal.__field_get_right(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %right = load i64, ptr %f.ptr, align 8
  ret i64 %right
}

define i64 @BinaryOpMirRVal.__field_set_right(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryOpMirRVal.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @BinaryOpMirRVal.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryOpMirRVal.__field_get_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @UnaryOpMirRVal.__field_set_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryOpMirRVal.__field_get_operand(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %operand = load i64, ptr %f.ptr, align 8
  ret i64 %operand
}

define i64 @UnaryOpMirRVal.__field_set_operand(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryOpMirRVal.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @UnaryOpMirRVal.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefMirRVal.__field_get_place(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %place = load i64, ptr %f.ptr, align 8
  ret i64 %place
}

define i64 @RefMirRVal.__field_set_place(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefMirRVal.__field_get_mutable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @RefMirRVal.__field_set_mutable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefMirRVal.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @RefMirRVal.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AggregateMirRVal.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @AggregateMirRVal.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AggregateMirRVal.__field_get_operands(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %operands = load i64, ptr %f.ptr, align 8
  ret i64 %operands
}

define i64 @AggregateMirRVal.__field_set_operands(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AggregateMirRVal.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @AggregateMirRVal.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @MirAggKind.Struct(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirAggKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirAggKind, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirAggKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirAggKind.Array() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirAggKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirAggKind, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @MirAggKind.Enum(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirAggKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirAggKind, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirAggKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @EnumMirAggKind.__field_get_enum_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %enum_name = load i64, ptr %f.ptr, align 8
  ret i64 %enum_name
}

define i64 @EnumMirAggKind.__field_set_enum_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumMirAggKind.__field_get_variant_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %variant_name = load i64, ptr %f.ptr, align 8
  ret i64 %variant_name
}

define i64 @EnumMirAggKind.__field_set_variant_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CastMirRVal.__field_get_operand(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %operand = load i64, ptr %f.ptr, align 8
  ret i64 %operand
}

define i64 @CastMirRVal.__field_set_operand(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CastMirRVal.__field_get_from_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %from_type = load i64, ptr %f.ptr, align 8
  ret i64 %from_type
}

define i64 @CastMirRVal.__field_set_from_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CastMirRVal.__field_get_to_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %to_type = load i64, ptr %f.ptr, align 8
  ret i64 %to_type
}

define i64 @CastMirRVal.__field_set_to_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_has_dest(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %has_dest = load i64, ptr %f.ptr, align 8
  ret i64 %has_dest
}

define i64 @CallMirInstr.__field_set_has_dest(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_dest(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %dest = load i64, ptr %f.ptr, align 8
  ret i64 %dest
}

define i64 @CallMirInstr.__field_set_dest(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_func_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %func_name = load i64, ptr %f.ptr, align 8
  ret i64 %func_name
}

define i64 @CallMirInstr.__field_set_func_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @CallMirInstr.__field_set_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @CallMirInstr.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DropMirInstr.__field_get_place(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %place = load i64, ptr %f.ptr, align 8
  ret i64 %place
}

define i64 @DropMirInstr.__field_set_place(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiMirInstr.__field_get_dest(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %dest = load i64, ptr %f.ptr, align 8
  ret i64 %dest
}

define i64 @PhiMirInstr.__field_set_dest(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiMirInstr.__field_get_sources(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %sources = load i64, ptr %f.ptr, align 8
  ret i64 %sources
}

define i64 @PhiMirInstr.__field_set_sources(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiMirInstr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @PhiMirInstr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiSourceMirInstr.__field_get_block_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %block_id = load i64, ptr %f.ptr, align 8
  ret i64 %block_id
}

define i64 @PhiSourceMirInstr.__field_set_block_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiSourceMirInstr.__field_get_operand(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %operand = load i64, ptr %f.ptr, align 8
  ret i64 %operand
}

define i64 @PhiSourceMirInstr.__field_set_operand(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirTerminator.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @MirTerminator.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @MirTermKind.Unreachable() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirTermKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @MirTermKind.Goto(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirTermKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirTermKind.Branch(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirTermKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirTermKind.Return(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirTermKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @MirTermKind.Switch(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.MirTermKind, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.MirTermKind, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @GotoMirTermKind.__field_get_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %target = load i64, ptr %f.ptr, align 8
  ret i64 %target
}

define i64 @GotoMirTermKind.__field_set_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BranchMirTermKind.__field_get_cond(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %cond = load i64, ptr %f.ptr, align 8
  ret i64 %cond
}

define i64 @BranchMirTermKind.__field_set_cond(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BranchMirTermKind.__field_get_then_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %then_block = load i64, ptr %f.ptr, align 8
  ret i64 %then_block
}

define i64 @BranchMirTermKind.__field_set_then_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BranchMirTermKind.__field_get_else_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %else_block = load i64, ptr %f.ptr, align 8
  ret i64 %else_block
}

define i64 @BranchMirTermKind.__field_set_else_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnMirTermKind.__field_get_has_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %has_value = load i64, ptr %f.ptr, align 8
  ret i64 %has_value
}

define i64 @ReturnMirTermKind.__field_set_has_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnMirTermKind.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ReturnMirTermKind.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchMirTermKind.__field_get_discriminant(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %discriminant = load i64, ptr %f.ptr, align 8
  ret i64 %discriminant
}

define i64 @SwitchMirTermKind.__field_set_discriminant(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchMirTermKind.__field_get_targets(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %targets = load i64, ptr %f.ptr, align 8
  ret i64 %targets
}

define i64 @SwitchMirTermKind.__field_set_targets(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchMirTermKind.__field_get_otherwise(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %otherwise = load i64, ptr %f.ptr, align 8
  ret i64 %otherwise
}

define i64 @SwitchMirTermKind.__field_set_otherwise(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchTargetMirTermKind.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @SwitchTargetMirTermKind.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchTargetMirTermKind.__field_get_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %block = load i64, ptr %f.ptr, align 8
  ret i64 %block
}

define i64 @SwitchTargetMirTermKind.__field_set_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @new_body(ptr %0, ptr %1) !dbg !2 {
entry:
  %name = alloca ptr, align 8
  store ptr %0, ptr %name, align 8
  %ret_type = alloca ptr, align 8
  store ptr %1, ptr %ret_type, align 8
  %call = call i64 @List.new(), !dbg !10
  %params = alloca i64, align 8, !dbg !10
  store i64 %call, ptr %params, align 8, !dbg !10
    #dbg_declare(ptr %params, !6, !DIExpression(), !11)
  %call1 = call i64 @List.new(), !dbg !12
  %locals = alloca i64, align 8, !dbg !12
  store i64 %call1, ptr %locals, align 8, !dbg !12
    #dbg_declare(ptr %locals, !8, !DIExpression(), !13)
  %call2 = call i64 @List.new(), !dbg !14
  %blocks = alloca i64, align 8, !dbg !14
  store i64 %call2, ptr %blocks, align 8, !dbg !14
    #dbg_declare(ptr %blocks, !9, !DIExpression(), !15)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %name3 = load ptr, ptr %name, align 8, !dbg !16
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 %v.i64, ptr %field, align 8, !dbg !16
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %call, ptr %field4, align 8, !dbg !16
  %ret_type5 = load ptr, ptr %ret_type, align 8, !dbg !16
  %v.i646 = ptrtoint ptr %ret_type5 to i64, !dbg !16
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 %v.i646, ptr %field7, align 8, !dbg !16
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !16
  store i64 %call1, ptr %field8, align 8, !dbg !16
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !16
  store i64 %call2, ptr %field9, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !16
  ret ptr %ret.ptr, !dbg !16
}

declare i64 @List.new()

define ptr @new_block(i64 %0, ptr %1) !dbg !17 {
entry:
  %id = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %id, align 8, !dbg !16
  %label = alloca ptr, align 8, !dbg !16
  store ptr %1, ptr %label, align 8, !dbg !16
  %call = call i64 @List.new(), !dbg !21
  %stmts = alloca i64, align 8, !dbg !21
  store i64 %call, ptr %stmts, align 8, !dbg !21
    #dbg_declare(ptr %stmts, !19, !DIExpression(), !22)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !23
  %enum.ptr = call ptr @MirTermKind.Unreachable(), !dbg !23
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !23
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %enum.i64, ptr %field, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  %term = alloca i64, align 8, !dbg !23
  store i64 %struct.i64, ptr %term, align 8, !dbg !23
    #dbg_declare(ptr %term, !20, !DIExpression(), !24)
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !25
  %id2 = load i64, ptr %id, align 8, !dbg !25
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct1, i32 0, i32 0, !dbg !25
  store i64 %id2, ptr %field3, align 8, !dbg !25
  %label4 = load ptr, ptr %label, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %label4 to i64, !dbg !25
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct1, i32 0, i32 1, !dbg !25
  store i64 %v.i64, ptr %field5, align 8, !dbg !25
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct1, i32 0, i32 2, !dbg !25
  store i64 %call, ptr %field6, align 8, !dbg !25
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct1, i32 0, i32 3, !dbg !25
  store i64 %struct.i64, ptr %field7, align 8, !dbg !25
  %struct.i648 = ptrtoint ptr %struct1 to i64, !dbg !25
  %ret.ptr = inttoptr i64 %struct.i648 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25
}

define ptr @new_local(i64 %0, ptr %1, ptr %2, i64 %3) !dbg !26 {
entry:
  %id = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %id, align 8, !dbg !25
  %name = alloca ptr, align 8, !dbg !25
  store ptr %1, ptr %name, align 8, !dbg !25
  %typ = alloca ptr, align 8, !dbg !25
  store ptr %2, ptr %typ, align 8, !dbg !25
  %kind = alloca i64, align 8, !dbg !25
  store i64 %3, ptr %kind, align 8, !dbg !25
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %id1 = load i64, ptr %id, align 8, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 %id1, ptr %field, align 8, !dbg !27
  %name2 = load ptr, ptr %name, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !27
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !27
  store i64 %v.i64, ptr %field3, align 8, !dbg !27
  %typ4 = load ptr, ptr %typ, align 8, !dbg !27
  %v.i645 = ptrtoint ptr %typ4 to i64, !dbg !27
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !27
  store i64 %v.i645, ptr %field6, align 8, !dbg !27
  %kind7 = load i64, ptr %kind, align 8, !dbg !27
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !27
  store i64 %kind7, ptr %field8, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27
}

define ptr @local_place(i64 %0) !dbg !28 {
entry:
  %local_id = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %local_id, align 8, !dbg !27
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 %local_id1, ptr %field, align 8, !dbg !29
  %call = call i64 @List.new(), !dbg !29
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 %call, ptr %field2, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29
}

define ptr @const_int(i64 %0, ptr %1) !dbg !30 {
entry:
  %value = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %value, align 8, !dbg !29
  %typ = alloca ptr, align 8, !dbg !29
  store ptr %1, ptr %typ, align 8, !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %value1 = load i64, ptr %value, align 8, !dbg !33
  %enum.ptr = call ptr @MirConstKind.Int(i64 %value1), !dbg !33
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 %enum.i64, ptr %field, align 8, !dbg !33
  %typ2 = load ptr, ptr %typ, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %typ2 to i64, !dbg !33
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !33
  store i64 %v.i64, ptr %field3, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  %c = alloca i64, align 8, !dbg !33
  store i64 %struct.i64, ptr %c, align 8, !dbg !33
    #dbg_declare(ptr %c, !32, !DIExpression(), !34)
  %enum.ptr4 = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !35
  %enum.i645 = ptrtoint ptr %enum.ptr4 to i64, !dbg !35
  %ret.ptr = inttoptr i64 %enum.i645 to ptr, !dbg !35
  ret ptr %ret.ptr, !dbg !35
}

define ptr @const_bool(i1 %0) !dbg !36 {
entry:
  %value = alloca i64, align 8, !dbg !35
  %p.nat = zext i1 %0 to i64, !dbg !35
  store i64 %p.nat, ptr %value, align 8, !dbg !35
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %value1 = load i64, ptr %value, align 8, !dbg !39
  %enum.ptr = call ptr @MirConstKind.Bool(i64 %value1), !dbg !39
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 %enum.i64, ptr %field, align 8, !dbg !39
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !39
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 %TYPE_BOOL, ptr %field2, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  %c = alloca i64, align 8, !dbg !39
  store i64 %struct.i64, ptr %c, align 8, !dbg !39
    #dbg_declare(ptr %c, !38, !DIExpression(), !40)
  %enum.ptr3 = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !41
  %enum.i644 = ptrtoint ptr %enum.ptr3 to i64, !dbg !41
  %ret.ptr = inttoptr i64 %enum.i644 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

define ptr @const_string(ptr %0) !dbg !42 {
entry:
  %value = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %value, align 8, !dbg !41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %value1 = load ptr, ptr %value, align 8, !dbg !45
  %v.i64 = ptrtoint ptr %value1 to i64, !dbg !45
  %enum.ptr = call ptr @MirConstKind.Str(i64 %v.i64), !dbg !45
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !45
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 %enum.i64, ptr %field, align 8, !dbg !45
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %TYPE_STRING, ptr %field2, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %c = alloca i64, align 8, !dbg !45
  store i64 %struct.i64, ptr %c, align 8, !dbg !45
    #dbg_declare(ptr %c, !44, !DIExpression(), !46)
  %enum.ptr3 = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !47
  %enum.i644 = ptrtoint ptr %enum.ptr3 to i64, !dbg !47
  %ret.ptr = inttoptr i64 %enum.i644 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47
}

define ptr @const_unit() !dbg !48 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %enum.ptr = call ptr @MirConstKind.Unit(), !dbg !51
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !51
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 %enum.i64, ptr %field, align 8, !dbg !51
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !51
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 %TYPE_VOID, ptr %field1, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %c = alloca i64, align 8, !dbg !51
  store i64 %struct.i64, ptr %c, align 8, !dbg !51
    #dbg_declare(ptr %c, !50, !DIExpression(), !52)
  %enum.ptr2 = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !53
  %enum.i643 = ptrtoint ptr %enum.ptr2 to i64, !dbg !53
  %ret.ptr = inttoptr i64 %enum.i643 to ptr, !dbg !53
  ret ptr %ret.ptr, !dbg !53
}

define ptr @const_float(ptr %0, ptr %1) !dbg !54 {
entry:
  %value = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %value, align 8, !dbg !53
  %typ = alloca ptr, align 8, !dbg !53
  store ptr %1, ptr %typ, align 8, !dbg !53
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !57
  %value1 = load ptr, ptr %value, align 8, !dbg !57
  %v.i64 = ptrtoint ptr %value1 to i64, !dbg !57
  %enum.ptr = call ptr @MirConstKind.Float(i64 %v.i64), !dbg !57
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !57
  store i64 %enum.i64, ptr %field, align 8, !dbg !57
  %typ2 = load ptr, ptr %typ, align 8, !dbg !57
  %v.i643 = ptrtoint ptr %typ2 to i64, !dbg !57
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !57
  store i64 %v.i643, ptr %field4, align 8, !dbg !57
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !57
  %c = alloca i64, align 8, !dbg !57
  store i64 %struct.i64, ptr %c, align 8, !dbg !57
    #dbg_declare(ptr %c, !56, !DIExpression(), !58)
  %enum.ptr5 = call ptr @MirOp.Constant(i64 %struct.i64), !dbg !59
  %enum.i646 = ptrtoint ptr %enum.ptr5 to i64, !dbg !59
  %ret.ptr = inttoptr i64 %enum.i646 to ptr, !dbg !59
  ret ptr %ret.ptr, !dbg !59
}

define ptr @place_operand(ptr %0) !dbg !60 {
entry:
  %place = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %place, align 8, !dbg !59
  %place1 = load ptr, ptr %place, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %place1 to i64, !dbg !61
  %enum.ptr = call ptr @MirOp.Place(i64 %v.i64), !dbg !61
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !61
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !61
  ret ptr %ret.ptr, !dbg !61
}

define ptr @goto_term(i64 %0) !dbg !62 {
entry:
  %target = alloca i64, align 8, !dbg !61
  store i64 %0, ptr %target, align 8, !dbg !61
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !63
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !63
  %target2 = load i64, ptr %target, align 8, !dbg !63
  %field = getelementptr inbounds nuw { i64 }, ptr %struct1, i32 0, i32 0, !dbg !63
  store i64 %target2, ptr %field, align 8, !dbg !63
  %struct.i64 = ptrtoint ptr %struct1 to i64, !dbg !63
  %enum.ptr = call ptr @MirTermKind.Goto(i64 %struct.i64), !dbg !63
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !63
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !63
  store i64 %enum.i64, ptr %field3, align 8, !dbg !63
  %struct.i644 = ptrtoint ptr %struct to i64, !dbg !63
  %ret.ptr = inttoptr i64 %struct.i644 to ptr, !dbg !63
  ret ptr %ret.ptr, !dbg !63
}

define ptr @branch_term(ptr %0, i64 %1, i64 %2) !dbg !64 {
entry:
  %cond = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %cond, align 8, !dbg !63
  %then_blk = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %then_blk, align 8, !dbg !63
  %else_blk = alloca i64, align 8, !dbg !63
  store i64 %2, ptr %else_blk, align 8, !dbg !63
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !67
  %cond1 = load ptr, ptr %cond, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %cond1 to i64, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !67
  store i64 %v.i64, ptr %field, align 8, !dbg !67
  %then_blk2 = load i64, ptr %then_blk, align 8, !dbg !67
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !67
  store i64 %then_blk2, ptr %field3, align 8, !dbg !67
  %else_blk4 = load i64, ptr %else_blk, align 8, !dbg !67
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !67
  store i64 %else_blk4, ptr %field5, align 8, !dbg !67
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !67
  %br = alloca i64, align 8, !dbg !67
  store i64 %struct.i64, ptr %br, align 8, !dbg !67
    #dbg_declare(ptr %br, !66, !DIExpression(), !68)
  %struct6 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !69
  %enum.ptr = call ptr @MirTermKind.Branch(i64 %struct.i64), !dbg !69
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !69
  %field7 = getelementptr inbounds nuw { i64 }, ptr %struct6, i32 0, i32 0, !dbg !69
  store i64 %enum.i64, ptr %field7, align 8, !dbg !69
  %struct.i648 = ptrtoint ptr %struct6 to i64, !dbg !69
  %ret.ptr = inttoptr i64 %struct.i648 to ptr, !dbg !69
  ret ptr %ret.ptr, !dbg !69
}

define ptr @return_term(ptr %0) !dbg !70 {
entry:
  %value = alloca ptr, align 8, !dbg !69
  store ptr %0, ptr %value, align 8, !dbg !69
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !73
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !73
  store i64 1, ptr %field, align 8, !dbg !73
  %value1 = load ptr, ptr %value, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %value1 to i64, !dbg !73
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !73
  store i64 %v.i64, ptr %field2, align 8, !dbg !73
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !73
  %ret = alloca i64, align 8, !dbg !73
  store i64 %struct.i64, ptr %ret, align 8, !dbg !73
    #dbg_declare(ptr %ret, !72, !DIExpression(), !74)
  %struct3 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !75
  %enum.ptr = call ptr @MirTermKind.Return(i64 %struct.i64), !dbg !75
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !75
  %field4 = getelementptr inbounds nuw { i64 }, ptr %struct3, i32 0, i32 0, !dbg !75
  store i64 %enum.i64, ptr %field4, align 8, !dbg !75
  %struct.i645 = ptrtoint ptr %struct3 to i64, !dbg !75
  %ret.ptr = inttoptr i64 %struct.i645 to ptr, !dbg !75
  ret ptr %ret.ptr, !dbg !75
}

define ptr @return_void_term() !dbg !76 {
entry:
  %call = call ptr @const_unit(), !dbg !80
  %r.nat = ptrtoint ptr %call to i64, !dbg !80
  %dummy = alloca i64, align 8, !dbg !80
  store i64 %r.nat, ptr %dummy, align 8, !dbg !80
    #dbg_declare(ptr %dummy, !78, !DIExpression(), !81)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !82
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !82
  store i64 0, ptr %field, align 8, !dbg !82
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !82
  store i64 %r.nat, ptr %field1, align 8, !dbg !82
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !82
  %ret = alloca i64, align 8, !dbg !82
  store i64 %struct.i64, ptr %ret, align 8, !dbg !82
    #dbg_declare(ptr %ret, !79, !DIExpression(), !83)
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !84
  %enum.ptr = call ptr @MirTermKind.Return(i64 %struct.i64), !dbg !84
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !84
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct2, i32 0, i32 0, !dbg !84
  store i64 %enum.i64, ptr %field3, align 8, !dbg !84
  %struct.i644 = ptrtoint ptr %struct2 to i64, !dbg !84
  %ret.ptr = inttoptr i64 %struct.i644 to ptr, !dbg !84
  ret ptr %ret.ptr, !dbg !84
}

define ptr @mk_assign(i64 %0, ptr %1, ptr %2) !dbg !85 {
entry:
  %pos = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %pos, align 8, !dbg !84
  %dest = alloca ptr, align 8, !dbg !84
  store ptr %1, ptr %dest, align 8, !dbg !84
  %value = alloca ptr, align 8, !dbg !84
  store ptr %2, ptr %value, align 8, !dbg !84
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !88
  %dest1 = load ptr, ptr %dest, align 8, !dbg !88
  %v.i64 = ptrtoint ptr %dest1 to i64, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !88
  store i64 %v.i64, ptr %field, align 8, !dbg !88
  %value2 = load ptr, ptr %value, align 8, !dbg !88
  %v.i643 = ptrtoint ptr %value2 to i64, !dbg !88
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !88
  store i64 %v.i643, ptr %field4, align 8, !dbg !88
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !88
  %assign = alloca i64, align 8, !dbg !88
  store i64 %struct.i64, ptr %assign, align 8, !dbg !88
    #dbg_declare(ptr %assign, !87, !DIExpression(), !89)
  %struct5 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !90
  %pos6 = load i64, ptr %pos, align 8, !dbg !90
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %struct5, i32 0, i32 0, !dbg !90
  store i64 %pos6, ptr %field7, align 8, !dbg !90
  %enum.ptr = call ptr @MirInstr.Assign(i64 %struct.i64), !dbg !90
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !90
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %struct5, i32 0, i32 1, !dbg !90
  store i64 %enum.i64, ptr %field8, align 8, !dbg !90
  %struct.i649 = ptrtoint ptr %struct5 to i64, !dbg !90
  %ret.ptr = inttoptr i64 %struct.i649 to ptr, !dbg !90
  ret ptr %ret.ptr, !dbg !90
}

define ptr @use_operand(ptr %0) !dbg !91 {
entry:
  %op = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %op, align 8, !dbg !90
  %op1 = load ptr, ptr %op, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !92
  %enum.ptr = call ptr @MirRVal.Use(i64 %v.i64), !dbg !92
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !92
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !92
  ret ptr %ret.ptr, !dbg !92
}

define ptr @operand_type(ptr %0) !dbg !93 {
entry:
  %op = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %op, align 8, !dbg !92
  %op1 = load ptr, ptr %op, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !92
  %match.res = alloca i64, align 8, !dbg !92
  store i64 0, ptr %match.res, align 8, !dbg !92
  %is.null = icmp eq i64 %v.i64, 0, !dbg !92
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !92

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %tag.ptr = getelementptr inbounds nuw %enum.MirOp, ptr %subj.ptr, i32 0, i32 0, !dbg !92
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !92
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !92
  br label %tag.done, !dbg !92

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !92
  br label %tag.done, !dbg !92

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !92
  %match.cmp = icmp eq i64 %tag, 0, !dbg !92
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !92

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !94
  %etag8 = call ptr @Type.Error(), !dbg !95
  %enum.i649 = ptrtoint ptr %etag8 to i64, !dbg !95
  %ret.ptr10 = inttoptr i64 %enum.i649 to ptr, !dbg !95
  ret ptr %ret.ptr10, !dbg !95

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !92
  %pay.ptr = getelementptr inbounds nuw %enum.MirOp, ptr %subj.ptr2, i32 0, i32 1, !dbg !92
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !92
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !96
  %typ = load i64, ptr %field, align 8, !dbg !96
  %ret.ptr = inttoptr i64 %typ to ptr, !dbg !96
  ret ptr %ret.ptr, !dbg !96

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !96
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !96

match.arm2:                                       ; preds = %match.next
  %subj.ptr24 = inttoptr i64 %v.i64 to ptr, !dbg !96
  %pay.ptr5 = getelementptr inbounds nuw %enum.MirOp, ptr %subj.ptr24, i32 0, i32 1, !dbg !96
  %payload6 = load i64, ptr %pay.ptr5, align 8, !dbg !96
  %etag = call ptr @Type.Error(), !dbg !94
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !94
  %ret.ptr7 = inttoptr i64 %enum.i64 to ptr, !dbg !94
  ret ptr %ret.ptr7, !dbg !94
}

declare ptr @Type.Error()

define ptr @place_type(ptr %0, ptr %1) !dbg !97 {
entry:
  %place = alloca ptr, align 8, !dbg !95
  store ptr %0, ptr %place, align 8, !dbg !95
  %locals = alloca ptr, align 8, !dbg !95
  store ptr %1, ptr %locals, align 8, !dbg !95
  %base_type = alloca i64, align 8, !dbg !101
  %etag = call ptr @Type.Error(), !dbg !101
  %enum.i64 = ptrtoint ptr %etag to i64, !dbg !101
  store i64 %enum.i64, ptr %base_type, align 8, !dbg !101
    #dbg_declare(ptr %base_type, !99, !DIExpression(), !102)
  %locals1 = load i64, ptr %locals, align 8, !dbg !103
  %call = call i64 @List.len(i64 %locals1), !dbg !103
  %i = alloca i64, align 8, !dbg !103
  store i64 0, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !103
  %cmp = icmp slt i64 %i2, %call, !dbg !103
  br i1 %cmp, label %for.body, label %for.end, !dbg !103

for.body:                                         ; preds = %for.cond
  %locals3 = load i64, ptr %locals, align 8, !dbg !103
  %i4 = load i64, ptr %i, align 8, !dbg !103
  %idx = call i64 @List.__index(i64 %locals3, i64 %i4), !dbg !103
  %s.ptr = inttoptr i64 %idx to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %id = load i64, ptr %field, align 8, !dbg !103
  %place5 = load ptr, ptr %place, align 8, !dbg !103
  %v.i64 = ptrtoint ptr %place5 to i64, !dbg !103
  %s.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !103
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !103
  %local_id = load i64, ptr %field7, align 8, !dbg !103
  %eq = icmp eq i64 %id, %local_id, !dbg !103
  %eq.i64 = zext i1 %eq to i64, !dbg !103
  %cond = trunc i64 %eq.i64 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !104
  %i.next = add i64 %i.cur, 1, !dbg !104
  store i64 %i.next, ptr %i, align 8, !dbg !104
  br label %for.cond, !dbg !104

for.end:                                          ; preds = %for.cond
  %place13 = load ptr, ptr %place, align 8, !dbg !105
  %v.i6414 = ptrtoint ptr %place13 to i64, !dbg !105
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !105
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !105
  %projections = load i64, ptr %field16, align 8, !dbg !105
  %call17 = call i64 @List.len(i64 %projections), !dbg !105
  %i18 = alloca i64, align 8, !dbg !105
  store i64 0, ptr %i18, align 8, !dbg !105
  br label %for.cond19, !dbg !105

then:                                             ; preds = %for.body
  %locals8 = load i64, ptr %locals, align 8, !dbg !106
  %i9 = load i64, ptr %i, align 8, !dbg !106
  %idx10 = call i64 @List.__index(i64 %locals8, i64 %i9), !dbg !106
  %s.ptr11 = inttoptr i64 %idx10 to ptr, !dbg !106
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !106
  %typ = load i64, ptr %field12, align 8, !dbg !106
  store i64 %typ, ptr %base_type, align 8, !dbg !106
  br label %merge, !dbg !104

else:                                             ; preds = %for.body
  br label %merge, !dbg !104

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !104
  br label %for.inc, !dbg !104

for.cond19:                                       ; preds = %for.inc21, %for.end
  %i23 = load i64, ptr %i18, align 8, !dbg !105
  %cmp24 = icmp slt i64 %i23, %call17, !dbg !105
  br i1 %cmp24, label %for.body20, label %for.end22, !dbg !105

for.body20:                                       ; preds = %for.cond19
  %place25 = load ptr, ptr %place, align 8, !dbg !107
  %v.i6426 = ptrtoint ptr %place25 to i64, !dbg !107
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !107
  %field28 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !107
  %projections29 = load i64, ptr %field28, align 8, !dbg !107
  %i30 = load i64, ptr %i18, align 8, !dbg !107
  %idx31 = call i64 @List.__index(i64 %projections29, i64 %i30), !dbg !107
  %proj = alloca i64, align 8, !dbg !107
  store i64 %idx31, ptr %proj, align 8, !dbg !107
    #dbg_declare(ptr %proj, !100, !DIExpression(), !108)
  %match.res = alloca i64, align 8, !dbg !107
  store i64 0, ptr %match.res, align 8, !dbg !107
  %is.null = icmp eq i64 %idx31, 0, !dbg !107
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !107

for.inc21:                                        ; preds = %match.end
  %i.cur68 = load i64, ptr %i18, align 8, !dbg !109
  %i.next69 = add i64 %i.cur68, 1, !dbg !109
  store i64 %i.next69, ptr %i18, align 8, !dbg !109
  br label %for.cond19, !dbg !109

for.end22:                                        ; preds = %for.cond19
  %base_type70 = load i64, ptr %base_type, align 8, !dbg !110
  %ret.ptr = inttoptr i64 %base_type70 to ptr, !dbg !110
  ret ptr %ret.ptr, !dbg !110

tag.gep:                                          ; preds = %for.body20
  %subj.ptr = inttoptr i64 %idx31 to ptr, !dbg !107
  %tag.ptr = getelementptr inbounds nuw %enum.MirProj, ptr %subj.ptr, i32 0, i32 0, !dbg !107
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !107
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !107
  br label %tag.done, !dbg !107

tag.null:                                         ; preds = %for.body20
  %tag.mask = and i64 %idx31, 255, !dbg !107
  br label %tag.done, !dbg !107

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !107
  %match.cmp = icmp eq i64 %tag, 1, !dbg !107
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !107

match.end:                                        ; preds = %match.arm60, %match.next37, %match.end50, %match.arm
  %match.val67 = load i64, ptr %match.res, align 8, !dbg !109
  br label %for.inc21, !dbg !109

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx31 to ptr, !dbg !107
  %pay.ptr = getelementptr inbounds nuw %enum.MirProj, ptr %subj.ptr2, i32 0, i32 1, !dbg !107
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !107
  %s.ptr32 = inttoptr i64 %payload to ptr, !dbg !111
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !111
  %typ34 = load i64, ptr %field33, align 8, !dbg !111
  store i64 %typ34, ptr %base_type, align 8, !dbg !111
  store i64 %typ34, ptr %match.res, align 8, !dbg !111
  br label %match.end, !dbg !111

match.next:                                       ; preds = %tag.done
  %match.cmp36 = icmp eq i64 %tag, 0, !dbg !111
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !111

match.arm35:                                      ; preds = %match.next
  %base_type38 = load i64, ptr %base_type, align 8, !dbg !111
  %match.res39 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res39, align 8, !dbg !111
  %is.null40 = icmp eq i64 %base_type38, 0, !dbg !111
  br i1 %is.null40, label %tag.null42, label %tag.gep41, !dbg !111

match.next37:                                     ; preds = %match.next
  %match.cmp61 = icmp eq i64 %tag, 2, !dbg !112
  br i1 %match.cmp61, label %match.arm60, label %match.end, !dbg !112

tag.gep41:                                        ; preds = %match.arm35
  %subj.ptr44 = inttoptr i64 %base_type38 to ptr, !dbg !111
  %tag.ptr45 = getelementptr inbounds nuw %Type, ptr %subj.ptr44, i32 0, i32 0, !dbg !111
  %tag.i846 = load i8, ptr %tag.ptr45, align 1, !dbg !111
  %tag.ext47 = zext i8 %tag.i846 to i64, !dbg !111
  br label %tag.done43, !dbg !111

tag.null42:                                       ; preds = %match.arm35
  %tag.mask48 = and i64 %base_type38, 255, !dbg !111
  br label %tag.done43, !dbg !111

tag.done43:                                       ; preds = %tag.null42, %tag.gep41
  %tag49 = phi i64 [ %tag.ext47, %tag.gep41 ], [ %tag.mask48, %tag.null42 ], !dbg !111
  %ctor.ptr = call ptr @Type.Ref(), !dbg !111
  %ctag.ptr = getelementptr inbounds nuw %Type, ptr %ctor.ptr, i32 0, i32 0, !dbg !111
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !111
  %ctag = zext i8 %ctag.i8 to i64, !dbg !111
  %match.cmp52 = icmp eq i64 %tag49, %ctag, !dbg !111
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !111

match.end50:                                      ; preds = %match.arm57, %match.arm51
  %match.val = load i64, ptr %match.res39, align 8, !dbg !112
  store i64 %match.val, ptr %match.res, align 8, !dbg !112
  br label %match.end, !dbg !112

match.arm51:                                      ; preds = %tag.done43
  %subj.ptr254 = inttoptr i64 %base_type38 to ptr, !dbg !111
  %pay.ptr55 = getelementptr inbounds nuw %Type, ptr %subj.ptr254, i32 0, i32 1, !dbg !111
  %payload56 = load i64, ptr %pay.ptr55, align 8, !dbg !111
  %xm.ptr = inttoptr i64 %payload56 to ptr, !dbg !113
  %fget = call i64 @RefTypeInfo.__field_get_elem(ptr %xm.ptr), !dbg !113
  store i64 %fget, ptr %base_type, align 8, !dbg !113
  store i64 %fget, ptr %match.res39, align 8, !dbg !113
  br label %match.end50, !dbg !113

match.next53:                                     ; preds = %tag.done43
  br label %match.arm57, !dbg !113

match.arm57:                                      ; preds = %match.next53
  %etag58 = call ptr @Type.Error(), !dbg !112
  %enum.i6459 = ptrtoint ptr %etag58 to i64, !dbg !112
  store i64 %enum.i6459, ptr %base_type, align 8, !dbg !112
  store i64 %enum.i6459, ptr %match.res39, align 8, !dbg !112
  br label %match.end50, !dbg !112

match.arm60:                                      ; preds = %match.next37
  %subj.ptr262 = inttoptr i64 %idx31 to ptr, !dbg !112
  %pay.ptr63 = getelementptr inbounds nuw %enum.MirProj, ptr %subj.ptr262, i32 0, i32 1, !dbg !112
  %payload64 = load i64, ptr %pay.ptr63, align 8, !dbg !112
  %s.ptr65 = inttoptr i64 %payload64 to ptr, !dbg !109
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr65, i32 0, i32 1, !dbg !109
  %elem_type = load i64, ptr %field66, align 8, !dbg !109
  store i64 %elem_type, ptr %base_type, align 8, !dbg !109
  store i64 %elem_type, ptr %match.res, align 8, !dbg !109
  br label %match.end, !dbg !109
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @Type.Ref(i64)

declare i64 @RefTypeInfo.__field_get_elem(i64)

define ptr @dummy_place() !dbg !114 {
entry:
  %call = call ptr @local_place(i64 0), !dbg !115
  %r.nat = ptrtoint ptr %call to i64, !dbg !115
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !115
  ret ptr %ret.ptr, !dbg !115
}

define ptr @void_call(i64 %0, ptr %1, ptr %2) !dbg !116 {
entry:
  %pos = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %pos, align 8, !dbg !115
  %func_name = alloca ptr, align 8, !dbg !115
  store ptr %1, ptr %func_name, align 8, !dbg !115
  %args = alloca i64, align 8, !dbg !115
  store ptr %2, ptr %args, align 8, !dbg !115
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !119
  store i64 0, ptr %field, align 8, !dbg !119
  %call = call ptr @dummy_place(), !dbg !119
  %r.nat = ptrtoint ptr %call to i64, !dbg !119
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !119
  store i64 %r.nat, ptr %field1, align 8, !dbg !119
  %func_name2 = load ptr, ptr %func_name, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %func_name2 to i64, !dbg !119
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !119
  store i64 %v.i64, ptr %field3, align 8, !dbg !119
  %args4 = load i64, ptr %args, align 8, !dbg !119
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !119
  store i64 %args4, ptr %field5, align 8, !dbg !119
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !119
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !119
  store i64 %TYPE_VOID, ptr %field6, align 8, !dbg !119
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !119
  %call7 = alloca i64, align 8, !dbg !119
  store i64 %struct.i64, ptr %call7, align 8, !dbg !119
    #dbg_declare(ptr %call7, !118, !DIExpression(), !120)
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !121
  %pos9 = load i64, ptr %pos, align 8, !dbg !121
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !121
  store i64 %pos9, ptr %field10, align 8, !dbg !121
  %enum.ptr = call ptr @MirInstr.Call(i64 %struct.i64), !dbg !121
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !121
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !121
  store i64 %enum.i64, ptr %field11, align 8, !dbg !121
  %struct.i6412 = ptrtoint ptr %struct8 to i64, !dbg !121
  %ret.ptr = inttoptr i64 %struct.i6412 to ptr, !dbg !121
  ret ptr %ret.ptr, !dbg !121
}

define ptr @call_with_dest(i64 %0, ptr %1, ptr %2, ptr %3, ptr %4) !dbg !122 {
entry:
  %pos = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %pos, align 8, !dbg !121
  %dest = alloca ptr, align 8, !dbg !121
  store ptr %1, ptr %dest, align 8, !dbg !121
  %func_name = alloca ptr, align 8, !dbg !121
  store ptr %2, ptr %func_name, align 8, !dbg !121
  %args = alloca i64, align 8, !dbg !121
  store ptr %3, ptr %args, align 8, !dbg !121
  %ret_type = alloca ptr, align 8, !dbg !121
  store ptr %4, ptr %ret_type, align 8, !dbg !121
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 1, ptr %field, align 8, !dbg !125
  %dest1 = load ptr, ptr %dest, align 8, !dbg !125
  %v.i64 = ptrtoint ptr %dest1 to i64, !dbg !125
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !125
  store i64 %v.i64, ptr %field2, align 8, !dbg !125
  %func_name3 = load ptr, ptr %func_name, align 8, !dbg !125
  %v.i644 = ptrtoint ptr %func_name3 to i64, !dbg !125
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !125
  store i64 %v.i644, ptr %field5, align 8, !dbg !125
  %args6 = load i64, ptr %args, align 8, !dbg !125
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !125
  store i64 %args6, ptr %field7, align 8, !dbg !125
  %ret_type8 = load ptr, ptr %ret_type, align 8, !dbg !125
  %v.i649 = ptrtoint ptr %ret_type8 to i64, !dbg !125
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !125
  store i64 %v.i649, ptr %field10, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  %call = alloca i64, align 8, !dbg !125
  store i64 %struct.i64, ptr %call, align 8, !dbg !125
    #dbg_declare(ptr %call, !124, !DIExpression(), !126)
  %struct11 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %pos12 = load i64, ptr %pos, align 8, !dbg !127
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 0, !dbg !127
  store i64 %pos12, ptr %field13, align 8, !dbg !127
  %enum.ptr = call ptr @MirInstr.Call(i64 %struct.i64), !dbg !127
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !127
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct11, i32 0, i32 1, !dbg !127
  store i64 %enum.i64, ptr %field14, align 8, !dbg !127
  %struct.i6415 = ptrtoint ptr %struct11 to i64, !dbg !127
  %ret.ptr = inttoptr i64 %struct.i6415 to ptr, !dbg !127
  ret ptr %ret.ptr, !dbg !127
}

define ptr @mk_drop(i64 %0, ptr %1) !dbg !128 {
entry:
  %pos = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %pos, align 8, !dbg !127
  %place = alloca ptr, align 8, !dbg !127
  store ptr %1, ptr %place, align 8, !dbg !127
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !129
  %pos1 = load i64, ptr %pos, align 8, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !129
  store i64 %pos1, ptr %field, align 8, !dbg !129
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !129
  %place3 = load ptr, ptr %place, align 8, !dbg !129
  %v.i64 = ptrtoint ptr %place3 to i64, !dbg !129
  %field4 = getelementptr inbounds nuw { i64 }, ptr %struct2, i32 0, i32 0, !dbg !129
  store i64 %v.i64, ptr %field4, align 8, !dbg !129
  %struct.i64 = ptrtoint ptr %struct2 to i64, !dbg !129
  %enum.ptr = call ptr @MirInstr.Drop(i64 %struct.i64), !dbg !129
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !129
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !129
  store i64 %enum.i64, ptr %field5, align 8, !dbg !129
  %struct.i646 = ptrtoint ptr %struct to i64, !dbg !129
  %ret.ptr = inttoptr i64 %struct.i646 to ptr, !dbg !129
  ret ptr %ret.ptr, !dbg !129
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/mir/mir.vl", directory: ".")
!2 = distinct !DISubprogram(name: "new_body", linkageName: "new_body", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "params", scope: !2, file: !1, line: 270, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "locals", scope: !2, file: !1, line: 271, type: !7)
!9 = !DILocalVariable(name: "blocks", scope: !2, file: !1, line: 272, type: !7)
!10 = !DILocation(line: 270, column: 5, scope: !2)
!11 = !DILocation(line: 270, scope: !2)
!12 = !DILocation(line: 271, column: 5, scope: !2)
!13 = !DILocation(line: 271, scope: !2)
!14 = !DILocation(line: 272, column: 5, scope: !2)
!15 = !DILocation(line: 272, scope: !2)
!16 = !DILocation(line: 273, column: 5, scope: !2)
!17 = distinct !DISubprogram(name: "new_block", linkageName: "new_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !18)
!18 = !{!19, !20}
!19 = !DILocalVariable(name: "stmts", scope: !17, file: !1, line: 283, type: !7)
!20 = !DILocalVariable(name: "term", scope: !17, file: !1, line: 284, type: !7)
!21 = !DILocation(line: 283, column: 5, scope: !17)
!22 = !DILocation(line: 283, scope: !17)
!23 = !DILocation(line: 284, column: 5, scope: !17)
!24 = !DILocation(line: 284, scope: !17)
!25 = !DILocation(line: 285, column: 5, scope: !17)
!26 = distinct !DISubprogram(name: "new_local", linkageName: "new_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 294, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "local_place", linkageName: "local_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 298, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "const_int", linkageName: "const_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "c", scope: !30, file: !1, line: 306, type: !7)
!33 = !DILocation(line: 306, column: 5, scope: !30)
!34 = !DILocation(line: 306, scope: !30)
!35 = !DILocation(line: 307, column: 5, scope: !30)
!36 = distinct !DISubprogram(name: "const_bool", linkageName: "const_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38}
!38 = !DILocalVariable(name: "c", scope: !36, file: !1, line: 311, type: !7)
!39 = !DILocation(line: 311, column: 5, scope: !36)
!40 = !DILocation(line: 311, scope: !36)
!41 = !DILocation(line: 312, column: 5, scope: !36)
!42 = distinct !DISubprogram(name: "const_string", linkageName: "const_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44}
!44 = !DILocalVariable(name: "c", scope: !42, file: !1, line: 316, type: !7)
!45 = !DILocation(line: 316, column: 5, scope: !42)
!46 = !DILocation(line: 316, scope: !42)
!47 = !DILocation(line: 317, column: 5, scope: !42)
!48 = distinct !DISubprogram(name: "const_unit", linkageName: "const_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50}
!50 = !DILocalVariable(name: "c", scope: !48, file: !1, line: 321, type: !7)
!51 = !DILocation(line: 321, column: 5, scope: !48)
!52 = !DILocation(line: 321, scope: !48)
!53 = !DILocation(line: 322, column: 5, scope: !48)
!54 = distinct !DISubprogram(name: "const_float", linkageName: "const_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "c", scope: !54, file: !1, line: 326, type: !7)
!57 = !DILocation(line: 326, column: 5, scope: !54)
!58 = !DILocation(line: 326, scope: !54)
!59 = !DILocation(line: 327, column: 5, scope: !54)
!60 = distinct !DISubprogram(name: "place_operand", linkageName: "place_operand", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 331, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "goto_term", linkageName: "goto_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 339, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "branch_term", linkageName: "branch_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !65)
!65 = !{!66}
!66 = !DILocalVariable(name: "br", scope: !64, file: !1, line: 343, type: !7)
!67 = !DILocation(line: 343, column: 5, scope: !64)
!68 = !DILocation(line: 343, scope: !64)
!69 = !DILocation(line: 344, column: 5, scope: !64)
!70 = distinct !DISubprogram(name: "return_term", linkageName: "return_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72}
!72 = !DILocalVariable(name: "ret", scope: !70, file: !1, line: 348, type: !7)
!73 = !DILocation(line: 348, column: 5, scope: !70)
!74 = !DILocation(line: 348, scope: !70)
!75 = !DILocation(line: 349, column: 5, scope: !70)
!76 = distinct !DISubprogram(name: "return_void_term", linkageName: "return_void_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !77)
!77 = !{!78, !79}
!78 = !DILocalVariable(name: "dummy", scope: !76, file: !1, line: 353, type: !7)
!79 = !DILocalVariable(name: "ret", scope: !76, file: !1, line: 354, type: !7)
!80 = !DILocation(line: 353, column: 5, scope: !76)
!81 = !DILocation(line: 353, scope: !76)
!82 = !DILocation(line: 354, column: 5, scope: !76)
!83 = !DILocation(line: 354, scope: !76)
!84 = !DILocation(line: 355, column: 5, scope: !76)
!85 = distinct !DISubprogram(name: "mk_assign", linkageName: "mk_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87}
!87 = !DILocalVariable(name: "assign", scope: !85, file: !1, line: 363, type: !7)
!88 = !DILocation(line: 363, column: 5, scope: !85)
!89 = !DILocation(line: 363, scope: !85)
!90 = !DILocation(line: 364, column: 5, scope: !85)
!91 = distinct !DISubprogram(name: "use_operand", linkageName: "use_operand", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 368, column: 5, scope: !91)
!93 = distinct !DISubprogram(name: "operand_type", linkageName: "operand_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 383, column: 13, scope: !93)
!95 = !DILocation(line: 386, column: 5, scope: !93)
!96 = !DILocation(line: 380, column: 13, scope: !93)
!97 = distinct !DISubprogram(name: "place_type", linkageName: "place_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100}
!99 = !DILocalVariable(name: "base_type", scope: !97, file: !1, line: 391, type: !7)
!100 = !DILocalVariable(name: "proj", scope: !97, file: !1, line: 399, type: !7)
!101 = !DILocation(line: 391, column: 5, scope: !97)
!102 = !DILocation(line: 391, scope: !97)
!103 = !DILocation(line: 392, column: 5, scope: !97)
!104 = !DILocation(line: 395, column: 13, scope: !97)
!105 = !DILocation(line: 398, column: 5, scope: !97)
!106 = !DILocation(line: 394, column: 23, scope: !97)
!107 = !DILocation(line: 399, column: 9, scope: !97)
!108 = !DILocation(line: 399, scope: !97)
!109 = !DILocation(line: 415, column: 27, scope: !97)
!110 = !DILocation(line: 419, column: 5, scope: !97)
!111 = !DILocation(line: 402, column: 27, scope: !97)
!112 = !DILocation(line: 410, column: 35, scope: !97)
!113 = !DILocation(line: 407, column: 35, scope: !97)
!114 = distinct !DISubprogram(name: "dummy_place", linkageName: "dummy_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 424, column: 5, scope: !114)
!116 = distinct !DISubprogram(name: "void_call", linkageName: "void_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118}
!118 = !DILocalVariable(name: "call", scope: !116, file: !1, line: 429, type: !7)
!119 = !DILocation(line: 429, column: 5, scope: !116)
!120 = !DILocation(line: 429, scope: !116)
!121 = !DILocation(line: 436, column: 5, scope: !116)
!122 = distinct !DISubprogram(name: "call_with_dest", linkageName: "call_with_dest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124}
!124 = !DILocalVariable(name: "call", scope: !122, file: !1, line: 441, type: !7)
!125 = !DILocation(line: 441, column: 5, scope: !122)
!126 = !DILocation(line: 441, scope: !122)
!127 = !DILocation(line: 448, column: 5, scope: !122)
!128 = distinct !DISubprogram(name: "mk_drop", linkageName: "mk_drop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 453, column: 5, scope: !128)
