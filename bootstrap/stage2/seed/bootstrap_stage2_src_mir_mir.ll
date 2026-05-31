; ModuleID = 'bootstrap/stage2/src/mir/mir.vl'
source_filename = "bootstrap/stage2/src/mir/mir.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@TYPE_BOOL = external global i64
@TYPE_STRING = external global i64
@TYPE_VOID = external global i64

define i64 @MirBody.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @MirBody.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBody.__field_get_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @MirBody.__field_set_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBody.__field_get_ret_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @MirBody.__field_set_ret_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBody.__field_get_locals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %locals = load i64, ptr %f.ptr, align 8
  ret i64 %locals
}

define i64 @MirBody.__field_set_locals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBody.__field_get_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %blocks = load i64, ptr %f.ptr, align 8
  ret i64 %blocks
}

define i64 @MirBody.__field_set_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBlock.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @MirBlock.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBlock.__field_get_label(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %label = load i64, ptr %f.ptr, align 8
  ret i64 %label
}

define i64 @MirBlock.__field_set_label(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBlock.__field_get_stmts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %stmts = load i64, ptr %f.ptr, align 8
  ret i64 %stmts
}

define i64 @MirBlock.__field_set_stmts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirBlock.__field_get_terminator(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %terminator = load i64, ptr %f.ptr, align 8
  ret i64 %terminator
}

define i64 @MirBlock.__field_set_terminator(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocal.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @MirLocal.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocal.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @MirLocal.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocal.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @MirLocal.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirLocal.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @MirLocal.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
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

define i64 @MirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @MirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirStmt.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @MirStmt.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirInstr.Assign() {
entry:
  ret i64 0
}

define i64 @MirInstr.Call() {
entry:
  ret i64 1
}

define i64 @MirInstr.Drop() {
entry:
  ret i64 2
}

define i64 @MirInstr.Phi() {
entry:
  ret i64 3
}

define i64 @AssignMirInstr.__field_get_dest(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %dest = load i64, ptr %f.ptr, align 8
  ret i64 %dest
}

define i64 @AssignMirInstr.__field_set_dest(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignMirInstr.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AssignMirInstr.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlaceMirOp.__field_get_local_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %local_id = load i64, ptr %f.ptr, align 8
  ret i64 %local_id
}

define i64 @PlaceMirOp.__field_set_local_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PlaceMirOp.__field_get_projections(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %projections = load i64, ptr %f.ptr, align 8
  ret i64 %projections
}

define i64 @PlaceMirOp.__field_set_projections(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirProj.Deref() {
entry:
  ret i64 0
}

define i64 @MirProj.Field() {
entry:
  ret i64 1
}

define i64 @MirProj.Index() {
entry:
  ret i64 2
}

define i64 @FieldMirProj.__field_get_field_idx(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %field_idx = load i64, ptr %f.ptr, align 8
  ret i64 %field_idx
}

define i64 @FieldMirProj.__field_set_field_idx(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldMirProj.__field_get_field_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @FieldMirProj.__field_set_field_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldMirProj.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @FieldMirProj.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexMirProj.__field_get_index_local(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %index_local = load i64, ptr %f.ptr, align 8
  ret i64 %index_local
}

define i64 @IndexMirProj.__field_set_index_local(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexMirProj.__field_get_elem_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %elem_type = load i64, ptr %f.ptr, align 8
  ret i64 %elem_type
}

define i64 @IndexMirProj.__field_set_elem_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirRVal.Use() {
entry:
  ret i64 0
}

define i64 @MirRVal.BinaryOp() {
entry:
  ret i64 1
}

define i64 @MirRVal.UnaryOp() {
entry:
  ret i64 2
}

define i64 @MirRVal.Ref() {
entry:
  ret i64 3
}

define i64 @MirRVal.Aggregate() {
entry:
  ret i64 4
}

define i64 @MirRVal.Cast() {
entry:
  ret i64 5
}

define i64 @MirOp.Constant() {
entry:
  ret i64 0
}

define i64 @MirOp.Place() {
entry:
  ret i64 1
}

define i64 @ConstantMirOp.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @ConstantMirOp.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstantMirOp.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @ConstantMirOp.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirConstKind.Int() {
entry:
  ret i64 0
}

define i64 @MirConstKind.Float() {
entry:
  ret i64 1
}

define i64 @MirConstKind.Bool() {
entry:
  ret i64 2
}

define i64 @MirConstKind.Str() {
entry:
  ret i64 3
}

define i64 @MirConstKind.Unit() {
entry:
  ret i64 4
}

define i64 @BinaryOpMirRVal.__field_get_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @BinaryOpMirRVal.__field_set_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryOpMirRVal.__field_get_left(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %left = load i64, ptr %f.ptr, align 8
  ret i64 %left
}

define i64 @BinaryOpMirRVal.__field_set_left(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryOpMirRVal.__field_get_right(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %right = load i64, ptr %f.ptr, align 8
  ret i64 %right
}

define i64 @BinaryOpMirRVal.__field_set_right(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryOpMirRVal.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @BinaryOpMirRVal.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryOpMirRVal.__field_get_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @UnaryOpMirRVal.__field_set_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryOpMirRVal.__field_get_operand(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %operand = load i64, ptr %f.ptr, align 8
  ret i64 %operand
}

define i64 @UnaryOpMirRVal.__field_set_operand(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryOpMirRVal.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @UnaryOpMirRVal.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefMirRVal.__field_get_place(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %place = load i64, ptr %f.ptr, align 8
  ret i64 %place
}

define i64 @RefMirRVal.__field_set_place(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefMirRVal.__field_get_mutable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @RefMirRVal.__field_set_mutable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefMirRVal.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @RefMirRVal.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AggregateMirRVal.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @AggregateMirRVal.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AggregateMirRVal.__field_get_operands(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %operands = load i64, ptr %f.ptr, align 8
  ret i64 %operands
}

define i64 @AggregateMirRVal.__field_set_operands(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AggregateMirRVal.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @AggregateMirRVal.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirAggKind.Struct() {
entry:
  ret i64 0
}

define i64 @MirAggKind.Array() {
entry:
  ret i64 1
}

define i64 @MirAggKind.Enum() {
entry:
  ret i64 2
}

define i64 @EnumMirAggKind.__field_get_enum_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %enum_name = load i64, ptr %f.ptr, align 8
  ret i64 %enum_name
}

define i64 @EnumMirAggKind.__field_set_enum_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumMirAggKind.__field_get_variant_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %variant_name = load i64, ptr %f.ptr, align 8
  ret i64 %variant_name
}

define i64 @EnumMirAggKind.__field_set_variant_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CastMirRVal.__field_get_operand(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %operand = load i64, ptr %f.ptr, align 8
  ret i64 %operand
}

define i64 @CastMirRVal.__field_set_operand(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CastMirRVal.__field_get_from_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %from_type = load i64, ptr %f.ptr, align 8
  ret i64 %from_type
}

define i64 @CastMirRVal.__field_set_from_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CastMirRVal.__field_get_to_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %to_type = load i64, ptr %f.ptr, align 8
  ret i64 %to_type
}

define i64 @CastMirRVal.__field_set_to_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_has_dest(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %has_dest = load i64, ptr %f.ptr, align 8
  ret i64 %has_dest
}

define i64 @CallMirInstr.__field_set_has_dest(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_dest(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %dest = load i64, ptr %f.ptr, align 8
  ret i64 %dest
}

define i64 @CallMirInstr.__field_set_dest(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_func_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %func_name = load i64, ptr %f.ptr, align 8
  ret i64 %func_name
}

define i64 @CallMirInstr.__field_set_func_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_args(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @CallMirInstr.__field_set_args(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallMirInstr.__field_get_ret_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @CallMirInstr.__field_set_ret_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DropMirInstr.__field_get_place(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %place = load i64, ptr %f.ptr, align 8
  ret i64 %place
}

define i64 @DropMirInstr.__field_set_place(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiMirInstr.__field_get_dest(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %dest = load i64, ptr %f.ptr, align 8
  ret i64 %dest
}

define i64 @PhiMirInstr.__field_set_dest(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiMirInstr.__field_get_sources(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %sources = load i64, ptr %f.ptr, align 8
  ret i64 %sources
}

define i64 @PhiMirInstr.__field_set_sources(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiMirInstr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @PhiMirInstr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiSourceMirInstr.__field_get_block_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %block_id = load i64, ptr %f.ptr, align 8
  ret i64 %block_id
}

define i64 @PhiSourceMirInstr.__field_set_block_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PhiSourceMirInstr.__field_get_operand(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %operand = load i64, ptr %f.ptr, align 8
  ret i64 %operand
}

define i64 @PhiSourceMirInstr.__field_set_operand(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirTerminator.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @MirTerminator.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MirTermKind.Unreachable() {
entry:
  ret i64 0
}

define i64 @MirTermKind.Goto() {
entry:
  ret i64 1
}

define i64 @MirTermKind.Branch() {
entry:
  ret i64 2
}

define i64 @MirTermKind.Return() {
entry:
  ret i64 3
}

define i64 @MirTermKind.Switch() {
entry:
  ret i64 4
}

define i64 @GotoMirTermKind.__field_get_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %target = load i64, ptr %f.ptr, align 8
  ret i64 %target
}

define i64 @GotoMirTermKind.__field_set_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BranchMirTermKind.__field_get_cond(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %cond = load i64, ptr %f.ptr, align 8
  ret i64 %cond
}

define i64 @BranchMirTermKind.__field_set_cond(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BranchMirTermKind.__field_get_then_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %then_block = load i64, ptr %f.ptr, align 8
  ret i64 %then_block
}

define i64 @BranchMirTermKind.__field_set_then_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BranchMirTermKind.__field_get_else_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %else_block = load i64, ptr %f.ptr, align 8
  ret i64 %else_block
}

define i64 @BranchMirTermKind.__field_set_else_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnMirTermKind.__field_get_has_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %has_value = load i64, ptr %f.ptr, align 8
  ret i64 %has_value
}

define i64 @ReturnMirTermKind.__field_set_has_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnMirTermKind.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ReturnMirTermKind.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchMirTermKind.__field_get_discriminant(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %discriminant = load i64, ptr %f.ptr, align 8
  ret i64 %discriminant
}

define i64 @SwitchMirTermKind.__field_set_discriminant(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchMirTermKind.__field_get_targets(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %targets = load i64, ptr %f.ptr, align 8
  ret i64 %targets
}

define i64 @SwitchMirTermKind.__field_set_targets(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchMirTermKind.__field_get_otherwise(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %otherwise = load i64, ptr %f.ptr, align 8
  ret i64 %otherwise
}

define i64 @SwitchMirTermKind.__field_set_otherwise(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchTargetMirTermKind.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @SwitchTargetMirTermKind.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SwitchTargetMirTermKind.__field_get_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %block = load i64, ptr %f.ptr, align 8
  ret i64 %block
}

define i64 @SwitchTargetMirTermKind.__field_set_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @new_body(i64 %0, i64 %1) !dbg !2 {
entry:
  %name = alloca i64, align 8
  store i64 %0, ptr %name, align 8
  %ret_type = alloca i64, align 8
  store i64 %1, ptr %ret_type, align 8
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
  %name3 = load i64, ptr %name, align 8, !dbg !16, !tbaa !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 %name3, ptr %field, align 8, !dbg !16
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 %call, ptr %field4, align 8, !dbg !16
  %ret_type5 = load i64, ptr %ret_type, align 8, !dbg !16, !tbaa !17
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 %ret_type5, ptr %field6, align 8, !dbg !16
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !16
  store i64 %call1, ptr %field7, align 8, !dbg !16
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !16
  store i64 %call2, ptr %field8, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  ret i64 %struct.i64, !dbg !16
}

declare i64 @List.new()

declare noalias ptr @malloc(i32)

define i64 @new_block(i64 %0, i64 %1) !dbg !21 {
entry:
  %id = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %id, align 8, !dbg !16
  %label = alloca i64, align 8, !dbg !16
  store i64 %1, ptr %label, align 8, !dbg !16
  %call = call i64 @List.new(), !dbg !25
  %stmts = alloca i64, align 8, !dbg !25
  store i64 %call, ptr %stmts, align 8, !dbg !25
    #dbg_declare(ptr %stmts, !23, !DIExpression(), !26)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !27
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !27
  store i64 0, ptr %field, align 8, !dbg !27
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !27
  %term = alloca i64, align 8, !dbg !27
  store i64 %struct.i64, ptr %term, align 8, !dbg !27
    #dbg_declare(ptr %term, !24, !DIExpression(), !28)
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %id2 = load i64, ptr %id, align 8, !dbg !29, !tbaa !17
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct1, i32 0, i32 0, !dbg !29
  store i64 %id2, ptr %field3, align 8, !dbg !29
  %label4 = load i64, ptr %label, align 8, !dbg !29, !tbaa !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct1, i32 0, i32 1, !dbg !29
  store i64 %label4, ptr %field5, align 8, !dbg !29
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct1, i32 0, i32 2, !dbg !29
  store i64 %call, ptr %field6, align 8, !dbg !29
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct1, i32 0, i32 3, !dbg !29
  store i64 %struct.i64, ptr %field7, align 8, !dbg !29
  %struct.i648 = ptrtoint ptr %struct1 to i64, !dbg !29
  ret i64 %struct.i648, !dbg !29
}

define i64 @new_local(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !30 {
entry:
  %id = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %id, align 8, !dbg !29
  %name = alloca i64, align 8, !dbg !29
  store i64 %1, ptr %name, align 8, !dbg !29
  %typ = alloca i64, align 8, !dbg !29
  store i64 %2, ptr %typ, align 8, !dbg !29
  %kind = alloca i64, align 8, !dbg !29
  store i64 %3, ptr %kind, align 8, !dbg !29
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !31
  %id1 = load i64, ptr %id, align 8, !dbg !31, !tbaa !17
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !31
  store i64 %id1, ptr %field, align 8, !dbg !31
  %name2 = load i64, ptr %name, align 8, !dbg !31, !tbaa !17
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !31
  store i64 %name2, ptr %field3, align 8, !dbg !31
  %typ4 = load i64, ptr %typ, align 8, !dbg !31, !tbaa !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !31
  store i64 %typ4, ptr %field5, align 8, !dbg !31
  %kind6 = load i64, ptr %kind, align 8, !dbg !31, !tbaa !17
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !31
  store i64 %kind6, ptr %field7, align 8, !dbg !31
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !31
  ret i64 %struct.i64, !dbg !31
}

define i64 @local_place(i64 %0) !dbg !32 {
entry:
  %local_id = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %local_id, align 8, !dbg !31
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %local_id1 = load i64, ptr %local_id, align 8, !dbg !33, !tbaa !17
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 %local_id1, ptr %field, align 8, !dbg !33
  %call = call i64 @List.new(), !dbg !33
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !33
  store i64 %call, ptr %field2, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  ret i64 %struct.i64, !dbg !33
}

define i64 @const_int(i64 %0, i64 %1) !dbg !34 {
entry:
  %value = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %value, align 8, !dbg !33
  %typ = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %typ, align 8, !dbg !33
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %value1 = load i64, ptr %value, align 8, !dbg !37, !tbaa !17
  %shl = shl i64 %value1, 8, !dbg !37
  %enum = or i64 %shl, 0, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %enum, ptr %field, align 8, !dbg !37
  %typ2 = load i64, ptr %typ, align 8, !dbg !37, !tbaa !17
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 %typ2, ptr %field3, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %c = alloca i64, align 8, !dbg !37
  store i64 %struct.i64, ptr %c, align 8, !dbg !37
    #dbg_declare(ptr %c, !36, !DIExpression(), !38)
  %shl4 = shl i64 %struct.i64, 8, !dbg !39
  %enum5 = or i64 %shl4, 0, !dbg !39
  ret i64 %enum5, !dbg !39
}

define i64 @const_bool(i64 %0) !dbg !40 {
entry:
  %value = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %value, align 8, !dbg !39
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %value1 = load i64, ptr %value, align 8, !dbg !43, !tbaa !17
  %shl = shl i64 %value1, 8, !dbg !43
  %enum = or i64 %shl, 2, !dbg !43
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 %enum, ptr %field, align 8, !dbg !43
  %TYPE_BOOL = load i64, ptr @TYPE_BOOL, align 8, !dbg !43, !tbaa !17
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 %TYPE_BOOL, ptr %field2, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %c = alloca i64, align 8, !dbg !43
  store i64 %struct.i64, ptr %c, align 8, !dbg !43
    #dbg_declare(ptr %c, !42, !DIExpression(), !44)
  %shl3 = shl i64 %struct.i64, 8, !dbg !45
  %enum4 = or i64 %shl3, 0, !dbg !45
  ret i64 %enum4, !dbg !45
}

define i64 @const_string(i64 %0) !dbg !46 {
entry:
  %value = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %value, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %value1 = load i64, ptr %value, align 8, !dbg !49, !tbaa !17
  %shl = shl i64 %value1, 8, !dbg !49
  %enum = or i64 %shl, 3, !dbg !49
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 %enum, ptr %field, align 8, !dbg !49
  %TYPE_STRING = load i64, ptr @TYPE_STRING, align 8, !dbg !49, !tbaa !17
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 %TYPE_STRING, ptr %field2, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %c = alloca i64, align 8, !dbg !49
  store i64 %struct.i64, ptr %c, align 8, !dbg !49
    #dbg_declare(ptr %c, !48, !DIExpression(), !50)
  %shl3 = shl i64 %struct.i64, 8, !dbg !51
  %enum4 = or i64 %shl3, 0, !dbg !51
  ret i64 %enum4, !dbg !51
}

define i64 @const_unit() !dbg !52 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 4, ptr %field, align 8, !dbg !55
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !55, !tbaa !17
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 %TYPE_VOID, ptr %field1, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  %c = alloca i64, align 8, !dbg !55
  store i64 %struct.i64, ptr %c, align 8, !dbg !55
    #dbg_declare(ptr %c, !54, !DIExpression(), !56)
  %shl = shl i64 %struct.i64, 8, !dbg !57
  %enum = or i64 %shl, 0, !dbg !57
  ret i64 %enum, !dbg !57
}

define i64 @const_float(i64 %0, i64 %1) !dbg !58 {
entry:
  %value = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %value, align 8, !dbg !57
  %typ = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %typ, align 8, !dbg !57
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !61
  %value1 = load i64, ptr %value, align 8, !dbg !61, !tbaa !17
  %shl = shl i64 %value1, 8, !dbg !61
  %enum = or i64 %shl, 1, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !61
  store i64 %enum, ptr %field, align 8, !dbg !61
  %typ2 = load i64, ptr %typ, align 8, !dbg !61, !tbaa !17
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !61
  store i64 %typ2, ptr %field3, align 8, !dbg !61
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !61
  %c = alloca i64, align 8, !dbg !61
  store i64 %struct.i64, ptr %c, align 8, !dbg !61
    #dbg_declare(ptr %c, !60, !DIExpression(), !62)
  %shl4 = shl i64 %struct.i64, 8, !dbg !63
  %enum5 = or i64 %shl4, 0, !dbg !63
  ret i64 %enum5, !dbg !63
}

define i64 @place_operand(i64 %0) !dbg !64 {
entry:
  %place = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %place, align 8, !dbg !63
  %place1 = load i64, ptr %place, align 8, !dbg !65, !tbaa !17
  %shl = shl i64 %place1, 8, !dbg !65
  %enum = or i64 %shl, 1, !dbg !65
  ret i64 %enum, !dbg !65
}

define i64 @goto_term(i64 %0) !dbg !66 {
entry:
  %target = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %target, align 8, !dbg !65
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !67
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !67
  %target2 = load i64, ptr %target, align 8, !dbg !67, !tbaa !17
  %field = getelementptr inbounds nuw { i64 }, ptr %struct1, i32 0, i32 0, !dbg !67
  store i64 %target2, ptr %field, align 8, !dbg !67
  %struct.i64 = ptrtoint ptr %struct1 to i64, !dbg !67
  %shl = shl i64 %struct.i64, 8, !dbg !67
  %enum = or i64 %shl, 1, !dbg !67
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !67
  store i64 %enum, ptr %field3, align 8, !dbg !67
  %struct.i644 = ptrtoint ptr %struct to i64, !dbg !67
  ret i64 %struct.i644, !dbg !67
}

define i64 @branch_term(i64 %0, i64 %1, i64 %2) !dbg !68 {
entry:
  %cond = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %cond, align 8, !dbg !67
  %then_blk = alloca i64, align 8, !dbg !67
  store i64 %1, ptr %then_blk, align 8, !dbg !67
  %else_blk = alloca i64, align 8, !dbg !67
  store i64 %2, ptr %else_blk, align 8, !dbg !67
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %cond1 = load i64, ptr %cond, align 8, !dbg !71, !tbaa !17
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !71
  store i64 %cond1, ptr %field, align 8, !dbg !71
  %then_blk2 = load i64, ptr %then_blk, align 8, !dbg !71, !tbaa !17
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !71
  store i64 %then_blk2, ptr %field3, align 8, !dbg !71
  %else_blk4 = load i64, ptr %else_blk, align 8, !dbg !71, !tbaa !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !71
  store i64 %else_blk4, ptr %field5, align 8, !dbg !71
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !71
  %br = alloca i64, align 8, !dbg !71
  store i64 %struct.i64, ptr %br, align 8, !dbg !71
    #dbg_declare(ptr %br, !70, !DIExpression(), !72)
  %struct6 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !73
  %shl = shl i64 %struct.i64, 8, !dbg !73
  %enum = or i64 %shl, 2, !dbg !73
  %field7 = getelementptr inbounds nuw { i64 }, ptr %struct6, i32 0, i32 0, !dbg !73
  store i64 %enum, ptr %field7, align 8, !dbg !73
  %struct.i648 = ptrtoint ptr %struct6 to i64, !dbg !73
  ret i64 %struct.i648, !dbg !73
}

define i64 @return_term(i64 %0) !dbg !74 {
entry:
  %value = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %value, align 8, !dbg !73
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !77
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !77
  store i64 1, ptr %field, align 8, !dbg !77
  %value1 = load i64, ptr %value, align 8, !dbg !77, !tbaa !17
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !77
  store i64 %value1, ptr %field2, align 8, !dbg !77
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !77
  %ret = alloca i64, align 8, !dbg !77
  store i64 %struct.i64, ptr %ret, align 8, !dbg !77
    #dbg_declare(ptr %ret, !76, !DIExpression(), !78)
  %struct3 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !79
  %shl = shl i64 %struct.i64, 8, !dbg !79
  %enum = or i64 %shl, 3, !dbg !79
  %field4 = getelementptr inbounds nuw { i64 }, ptr %struct3, i32 0, i32 0, !dbg !79
  store i64 %enum, ptr %field4, align 8, !dbg !79
  %struct.i645 = ptrtoint ptr %struct3 to i64, !dbg !79
  ret i64 %struct.i645, !dbg !79
}

define i64 @return_void_term() !dbg !80 {
entry:
  %call = call i64 @const_unit(), !dbg !84
  %dummy = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %dummy, align 8, !dbg !84
    #dbg_declare(ptr %dummy, !82, !DIExpression(), !85)
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !86
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !86
  store i64 0, ptr %field, align 8, !dbg !86
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !86
  store i64 %call, ptr %field1, align 8, !dbg !86
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !86
  %ret = alloca i64, align 8, !dbg !86
  store i64 %struct.i64, ptr %ret, align 8, !dbg !86
    #dbg_declare(ptr %ret, !83, !DIExpression(), !87)
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !88
  %shl = shl i64 %struct.i64, 8, !dbg !88
  %enum = or i64 %shl, 3, !dbg !88
  %field3 = getelementptr inbounds nuw { i64 }, ptr %struct2, i32 0, i32 0, !dbg !88
  store i64 %enum, ptr %field3, align 8, !dbg !88
  %struct.i644 = ptrtoint ptr %struct2 to i64, !dbg !88
  ret i64 %struct.i644, !dbg !88
}

define i64 @mk_assign(i64 %0, i64 %1, i64 %2) !dbg !89 {
entry:
  %pos = alloca i64, align 8, !dbg !88
  store i64 %0, ptr %pos, align 8, !dbg !88
  %dest = alloca i64, align 8, !dbg !88
  store i64 %1, ptr %dest, align 8, !dbg !88
  %value = alloca i64, align 8, !dbg !88
  store i64 %2, ptr %value, align 8, !dbg !88
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !92
  %dest1 = load i64, ptr %dest, align 8, !dbg !92, !tbaa !17
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !92
  store i64 %dest1, ptr %field, align 8, !dbg !92
  %value2 = load i64, ptr %value, align 8, !dbg !92, !tbaa !17
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !92
  store i64 %value2, ptr %field3, align 8, !dbg !92
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !92
  %assign = alloca i64, align 8, !dbg !92
  store i64 %struct.i64, ptr %assign, align 8, !dbg !92
    #dbg_declare(ptr %assign, !91, !DIExpression(), !93)
  %struct4 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !94
  %pos5 = load i64, ptr %pos, align 8, !dbg !94, !tbaa !17
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %struct4, i32 0, i32 0, !dbg !94
  store i64 %pos5, ptr %field6, align 8, !dbg !94
  %shl = shl i64 %struct.i64, 8, !dbg !94
  %enum = or i64 %shl, 0, !dbg !94
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %struct4, i32 0, i32 1, !dbg !94
  store i64 %enum, ptr %field7, align 8, !dbg !94
  %struct.i648 = ptrtoint ptr %struct4 to i64, !dbg !94
  ret i64 %struct.i648, !dbg !94
}

define i64 @use_operand(i64 %0) !dbg !95 {
entry:
  %op = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %op, align 8, !dbg !94
  %op1 = load i64, ptr %op, align 8, !dbg !96, !tbaa !17
  %shl = shl i64 %op1, 8, !dbg !96
  %enum = or i64 %shl, 0, !dbg !96
  ret i64 %enum, !dbg !96
}

define i64 @operand_type(i64 %0) !dbg !97 {
entry:
  %op = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %op, align 8, !dbg !96
  %op1 = load i64, ptr %op, align 8, !dbg !96, !tbaa !17
  %match.res = alloca i64, align 8, !dbg !96
  store i64 0, ptr %match.res, align 8, !dbg !96
  %tag = and i64 %op1, 255, !dbg !96
  %match.cmp = icmp eq i64 %tag, 0, !dbg !96
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !96

match.end:                                        ; preds = %match.next
  %match.val = load i64, ptr %match.res, align 8, !dbg !98
  ret i64 11, !dbg !99

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %op1, 8, !dbg !96
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !100
  %typ = load i64, ptr %field, align 8, !dbg !100
  ret i64 %typ, !dbg !100

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !100
  br i1 %match.cmp3, label %match.arm2, label %match.end, !dbg !100

match.arm2:                                       ; preds = %match.next
  %payload4 = ashr i64 %op1, 8, !dbg !100
  ret i64 11, !dbg !98
}

define i64 @place_type(i64 %0, i64 %1) !dbg !101 {
entry:
  %place = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %place, align 8, !dbg !99
  %locals = alloca i64, align 8, !dbg !99
  store i64 %1, ptr %locals, align 8, !dbg !99
  %base_type = alloca i64, align 8, !dbg !105
  store i64 11, ptr %base_type, align 8, !dbg !105, !tbaa !17
    #dbg_declare(ptr %base_type, !103, !DIExpression(), !106)
  %locals1 = load i64, ptr %locals, align 8, !dbg !107, !tbaa !17
  %tlen = call i64 @__typed_list_len(i64 %locals1), !dbg !107
  %i = alloca i64, align 8, !dbg !107
  store i64 0, ptr %i, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !107
  %cmp = icmp slt i64 %i2, %tlen, !dbg !107
  br i1 %cmp, label %for.body, label %for.end, !dbg !107

for.body:                                         ; preds = %for.cond
  %locals3 = load i64, ptr %locals, align 8, !dbg !107, !tbaa !17
  %i4 = load i64, ptr %i, align 8, !dbg !107, !tbaa !17
  %tget = call i64 @__typed_list_get_8(i64 %locals3, i64 %i4), !dbg !107
  %s.ptr = inttoptr i64 %tget to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %id = load i64, ptr %field, align 8, !dbg !107
  %place5 = load i64, ptr %place, align 8, !dbg !107, !tbaa !17
  %s.ptr6 = inttoptr i64 %place5 to ptr, !dbg !107
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !107
  %local_id = load i64, ptr %field7, align 8, !dbg !107
  %eq = icmp eq i64 %id, %local_id, !dbg !107
  %eq.i64 = zext i1 %eq to i64, !dbg !107
  %cond = trunc i64 %eq.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !108
  %i.next = add i64 %i.cur, 1, !dbg !108
  store i64 %i.next, ptr %i, align 8, !dbg !108
  br label %for.cond, !dbg !108

for.end:                                          ; preds = %for.cond
  %place13 = load i64, ptr %place, align 8, !dbg !109, !tbaa !17
  %s.ptr14 = inttoptr i64 %place13 to ptr, !dbg !109
  %field15 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !109
  %projections = load i64, ptr %field15, align 8, !dbg !109
  %call = call i64 @List.len(i64 %projections), !dbg !109
  %i16 = alloca i64, align 8, !dbg !109
  store i64 0, ptr %i16, align 8, !dbg !109
  br label %for.cond17, !dbg !109

then:                                             ; preds = %for.body
  %locals8 = load i64, ptr %locals, align 8, !dbg !110, !tbaa !17
  %i9 = load i64, ptr %i, align 8, !dbg !110, !tbaa !17
  %tget10 = call i64 @__typed_list_get_8(i64 %locals8, i64 %i9), !dbg !110
  %s.ptr11 = inttoptr i64 %tget10 to ptr, !dbg !110
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !110
  %typ = load i64, ptr %field12, align 8, !dbg !110
  store i64 %typ, ptr %base_type, align 8, !dbg !110, !tbaa !17
  br label %merge, !dbg !108

else:                                             ; preds = %for.body
  br label %merge, !dbg !108

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !108
  br label %for.inc, !dbg !108

for.cond17:                                       ; preds = %for.inc19, %for.end
  %i21 = load i64, ptr %i16, align 8, !dbg !109
  %cmp22 = icmp slt i64 %i21, %call, !dbg !109
  br i1 %cmp22, label %for.body18, label %for.end20, !dbg !109

for.body18:                                       ; preds = %for.cond17
  %place23 = load i64, ptr %place, align 8, !dbg !111, !tbaa !17
  %s.ptr24 = inttoptr i64 %place23 to ptr, !dbg !111
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !111
  %projections26 = load i64, ptr %field25, align 8, !dbg !111
  %i27 = load i64, ptr %i16, align 8, !dbg !111, !tbaa !17
  %tget28 = call i64 @__typed_list_get_8(i64 %projections26, i64 %i27), !dbg !111
  %proj = alloca i64, align 8, !dbg !111
  store i64 %tget28, ptr %proj, align 8, !dbg !111
    #dbg_declare(ptr %proj, !104, !DIExpression(), !112)
  %match.res = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res, align 8, !dbg !111
  %tag = and i64 %tget28, 255, !dbg !111
  %match.cmp = icmp eq i64 %tag, 1, !dbg !111
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !111

for.inc19:                                        ; preds = %match.end
  %i.cur52 = load i64, ptr %i16, align 8, !dbg !113
  %i.next53 = add i64 %i.cur52, 1, !dbg !113
  store i64 %i.next53, ptr %i16, align 8, !dbg !113
  br label %for.cond17, !dbg !113

for.end20:                                        ; preds = %for.cond17
  %base_type54 = load i64, ptr %base_type, align 8, !dbg !114, !tbaa !17
  ret i64 %base_type54, !dbg !114

match.end:                                        ; preds = %match.arm46, %match.next34, %match.end38, %match.arm
  %match.val51 = load i64, ptr %match.res, align 8, !dbg !113
  br label %for.inc19, !dbg !113

match.arm:                                        ; preds = %for.body18
  %payload = ashr i64 %tget28, 8, !dbg !111
  %s.ptr29 = inttoptr i64 %payload to ptr, !dbg !115
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !115
  %typ31 = load i64, ptr %field30, align 8, !dbg !115
  store i64 %typ31, ptr %base_type, align 8, !dbg !115, !tbaa !17
  store i64 %typ31, ptr %match.res, align 8, !dbg !115
  br label %match.end, !dbg !115

match.next:                                       ; preds = %for.body18
  %match.cmp33 = icmp eq i64 %tag, 0, !dbg !115
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !115

match.arm32:                                      ; preds = %match.next
  %base_type35 = load i64, ptr %base_type, align 8, !dbg !115, !tbaa !17
  %match.res36 = alloca i64, align 8, !dbg !115
  store i64 0, ptr %match.res36, align 8, !dbg !115
  %tag37 = and i64 %base_type35, 255, !dbg !115
  %match.cmp40 = icmp eq i64 %tag37, 2, !dbg !115
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !115

match.next34:                                     ; preds = %match.next
  %match.cmp47 = icmp eq i64 %tag, 2, !dbg !116
  br i1 %match.cmp47, label %match.arm46, label %match.end, !dbg !116

match.end38:                                      ; preds = %match.arm45, %match.arm39
  %match.val = load i64, ptr %match.res36, align 8, !dbg !116
  store i64 %match.val, ptr %match.res, align 8, !dbg !116
  br label %match.end, !dbg !116

match.arm39:                                      ; preds = %match.arm32
  %payload42 = ashr i64 %base_type35, 8, !dbg !115
  %s.ptr43 = inttoptr i64 %payload42 to ptr, !dbg !117
  %field44 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !117
  %elem = load i64, ptr %field44, align 8, !dbg !117
  store i64 %elem, ptr %base_type, align 8, !dbg !117, !tbaa !17
  store i64 %elem, ptr %match.res36, align 8, !dbg !117
  br label %match.end38, !dbg !117

match.next41:                                     ; preds = %match.arm32
  br label %match.arm45, !dbg !117

match.arm45:                                      ; preds = %match.next41
  store i64 11, ptr %base_type, align 8, !dbg !116, !tbaa !17
  store i64 11, ptr %match.res36, align 8, !dbg !116
  br label %match.end38, !dbg !116

match.arm46:                                      ; preds = %match.next34
  %payload48 = ashr i64 %tget28, 8, !dbg !116
  %s.ptr49 = inttoptr i64 %payload48 to ptr, !dbg !113
  %field50 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr49, i32 0, i32 1, !dbg !113
  %elem_type = load i64, ptr %field50, align 8, !dbg !113
  store i64 %elem_type, ptr %base_type, align 8, !dbg !113, !tbaa !17
  store i64 %elem_type, ptr %match.res, align 8, !dbg !113
  br label %match.end, !dbg !113
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @List.len(i64)

define i64 @dummy_place() !dbg !118 {
entry:
  %call = call i64 @local_place(i64 0), !dbg !119
  ret i64 %call, !dbg !119
}

define i64 @void_call(i64 %0, i64 %1, i64 %2) !dbg !120 {
entry:
  %pos = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %pos, align 8, !dbg !119
  %func_name = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %func_name, align 8, !dbg !119
  %args = alloca i64, align 8, !dbg !119
  store i64 %2, ptr %args, align 8, !dbg !119
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !123
  store i64 0, ptr %field, align 8, !dbg !123
  %call = call i64 @dummy_place(), !dbg !123
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !123
  store i64 %call, ptr %field1, align 8, !dbg !123
  %func_name2 = load i64, ptr %func_name, align 8, !dbg !123, !tbaa !17
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !123
  store i64 %func_name2, ptr %field3, align 8, !dbg !123
  %args4 = load i64, ptr %args, align 8, !dbg !123, !tbaa !17
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !123
  store i64 %args4, ptr %field5, align 8, !dbg !123
  %TYPE_VOID = load i64, ptr @TYPE_VOID, align 8, !dbg !123, !tbaa !17
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !123
  store i64 %TYPE_VOID, ptr %field6, align 8, !dbg !123
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !123
  %call7 = alloca i64, align 8, !dbg !123
  store i64 %struct.i64, ptr %call7, align 8, !dbg !123
    #dbg_declare(ptr %call7, !122, !DIExpression(), !124)
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %pos9 = load i64, ptr %pos, align 8, !dbg !125, !tbaa !17
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !125
  store i64 %pos9, ptr %field10, align 8, !dbg !125
  %shl = shl i64 %struct.i64, 8, !dbg !125
  %enum = or i64 %shl, 1, !dbg !125
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !125
  store i64 %enum, ptr %field11, align 8, !dbg !125
  %struct.i6412 = ptrtoint ptr %struct8 to i64, !dbg !125
  ret i64 %struct.i6412, !dbg !125
}

define i64 @call_with_dest(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !126 {
entry:
  %pos = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %pos, align 8, !dbg !125
  %dest = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %dest, align 8, !dbg !125
  %func_name = alloca i64, align 8, !dbg !125
  store i64 %2, ptr %func_name, align 8, !dbg !125
  %args = alloca i64, align 8, !dbg !125
  store i64 %3, ptr %args, align 8, !dbg !125
  %ret_type = alloca i64, align 8, !dbg !125
  store i64 %4, ptr %ret_type, align 8, !dbg !125
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !129
  store i64 1, ptr %field, align 8, !dbg !129
  %dest1 = load i64, ptr %dest, align 8, !dbg !129, !tbaa !17
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !129
  store i64 %dest1, ptr %field2, align 8, !dbg !129
  %func_name3 = load i64, ptr %func_name, align 8, !dbg !129, !tbaa !17
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !129
  store i64 %func_name3, ptr %field4, align 8, !dbg !129
  %args5 = load i64, ptr %args, align 8, !dbg !129, !tbaa !17
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !129
  store i64 %args5, ptr %field6, align 8, !dbg !129
  %ret_type7 = load i64, ptr %ret_type, align 8, !dbg !129, !tbaa !17
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !129
  store i64 %ret_type7, ptr %field8, align 8, !dbg !129
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !129
  %call = alloca i64, align 8, !dbg !129
  store i64 %struct.i64, ptr %call, align 8, !dbg !129
    #dbg_declare(ptr %call, !128, !DIExpression(), !130)
  %struct9 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !131
  %pos10 = load i64, ptr %pos, align 8, !dbg !131, !tbaa !17
  %field11 = getelementptr inbounds nuw { i64, i64 }, ptr %struct9, i32 0, i32 0, !dbg !131
  store i64 %pos10, ptr %field11, align 8, !dbg !131
  %shl = shl i64 %struct.i64, 8, !dbg !131
  %enum = or i64 %shl, 1, !dbg !131
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %struct9, i32 0, i32 1, !dbg !131
  store i64 %enum, ptr %field12, align 8, !dbg !131
  %struct.i6413 = ptrtoint ptr %struct9 to i64, !dbg !131
  ret i64 %struct.i6413, !dbg !131
}

define i64 @mk_drop(i64 %0, i64 %1) !dbg !132 {
entry:
  %pos = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %pos, align 8, !dbg !131
  %place = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %place, align 8, !dbg !131
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !133
  %pos1 = load i64, ptr %pos, align 8, !dbg !133, !tbaa !17
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !133
  store i64 %pos1, ptr %field, align 8, !dbg !133
  %struct2 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !133
  %place3 = load i64, ptr %place, align 8, !dbg !133, !tbaa !17
  %field4 = getelementptr inbounds nuw { i64 }, ptr %struct2, i32 0, i32 0, !dbg !133
  store i64 %place3, ptr %field4, align 8, !dbg !133
  %struct.i64 = ptrtoint ptr %struct2 to i64, !dbg !133
  %shl = shl i64 %struct.i64, 8, !dbg !133
  %enum = or i64 %shl, 2, !dbg !133
  %field5 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !133
  store i64 %enum, ptr %field5, align 8, !dbg !133
  %struct.i646 = ptrtoint ptr %struct to i64, !dbg !133
  ret i64 %struct.i646, !dbg !133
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
!17 = !{!18, !18, i64 0}
!18 = !{!"vela_i64", !19, i64 0}
!19 = !{!"omnipotent_char", !20, i64 0}
!20 = !{!"Vela TBAA"}
!21 = distinct !DISubprogram(name: "new_block", linkageName: "new_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "stmts", scope: !21, file: !1, line: 283, type: !7)
!24 = !DILocalVariable(name: "term", scope: !21, file: !1, line: 284, type: !7)
!25 = !DILocation(line: 283, column: 5, scope: !21)
!26 = !DILocation(line: 283, scope: !21)
!27 = !DILocation(line: 284, column: 5, scope: !21)
!28 = !DILocation(line: 284, scope: !21)
!29 = !DILocation(line: 285, column: 5, scope: !21)
!30 = distinct !DISubprogram(name: "new_local", linkageName: "new_local", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 294, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "local_place", linkageName: "local_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 298, column: 5, scope: !32)
!34 = distinct !DISubprogram(name: "const_int", linkageName: "const_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36}
!36 = !DILocalVariable(name: "c", scope: !34, file: !1, line: 306, type: !7)
!37 = !DILocation(line: 306, column: 5, scope: !34)
!38 = !DILocation(line: 306, scope: !34)
!39 = !DILocation(line: 307, column: 5, scope: !34)
!40 = distinct !DISubprogram(name: "const_bool", linkageName: "const_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42}
!42 = !DILocalVariable(name: "c", scope: !40, file: !1, line: 311, type: !7)
!43 = !DILocation(line: 311, column: 5, scope: !40)
!44 = !DILocation(line: 311, scope: !40)
!45 = !DILocation(line: 312, column: 5, scope: !40)
!46 = distinct !DISubprogram(name: "const_string", linkageName: "const_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "c", scope: !46, file: !1, line: 316, type: !7)
!49 = !DILocation(line: 316, column: 5, scope: !46)
!50 = !DILocation(line: 316, scope: !46)
!51 = !DILocation(line: 317, column: 5, scope: !46)
!52 = distinct !DISubprogram(name: "const_unit", linkageName: "const_unit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54}
!54 = !DILocalVariable(name: "c", scope: !52, file: !1, line: 321, type: !7)
!55 = !DILocation(line: 321, column: 5, scope: !52)
!56 = !DILocation(line: 321, scope: !52)
!57 = !DILocation(line: 322, column: 5, scope: !52)
!58 = distinct !DISubprogram(name: "const_float", linkageName: "const_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60}
!60 = !DILocalVariable(name: "c", scope: !58, file: !1, line: 326, type: !7)
!61 = !DILocation(line: 326, column: 5, scope: !58)
!62 = !DILocation(line: 326, scope: !58)
!63 = !DILocation(line: 327, column: 5, scope: !58)
!64 = distinct !DISubprogram(name: "place_operand", linkageName: "place_operand", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 331, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "goto_term", linkageName: "goto_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 339, column: 5, scope: !66)
!68 = distinct !DISubprogram(name: "branch_term", linkageName: "branch_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !69)
!69 = !{!70}
!70 = !DILocalVariable(name: "br", scope: !68, file: !1, line: 343, type: !7)
!71 = !DILocation(line: 343, column: 5, scope: !68)
!72 = !DILocation(line: 343, scope: !68)
!73 = !DILocation(line: 344, column: 5, scope: !68)
!74 = distinct !DISubprogram(name: "return_term", linkageName: "return_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76}
!76 = !DILocalVariable(name: "ret", scope: !74, file: !1, line: 348, type: !7)
!77 = !DILocation(line: 348, column: 5, scope: !74)
!78 = !DILocation(line: 348, scope: !74)
!79 = !DILocation(line: 349, column: 5, scope: !74)
!80 = distinct !DISubprogram(name: "return_void_term", linkageName: "return_void_term", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "dummy", scope: !80, file: !1, line: 353, type: !7)
!83 = !DILocalVariable(name: "ret", scope: !80, file: !1, line: 354, type: !7)
!84 = !DILocation(line: 353, column: 5, scope: !80)
!85 = !DILocation(line: 353, scope: !80)
!86 = !DILocation(line: 354, column: 5, scope: !80)
!87 = !DILocation(line: 354, scope: !80)
!88 = !DILocation(line: 355, column: 5, scope: !80)
!89 = distinct !DISubprogram(name: "mk_assign", linkageName: "mk_assign", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !90)
!90 = !{!91}
!91 = !DILocalVariable(name: "assign", scope: !89, file: !1, line: 363, type: !7)
!92 = !DILocation(line: 363, column: 5, scope: !89)
!93 = !DILocation(line: 363, scope: !89)
!94 = !DILocation(line: 364, column: 5, scope: !89)
!95 = distinct !DISubprogram(name: "use_operand", linkageName: "use_operand", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 368, column: 5, scope: !95)
!97 = distinct !DISubprogram(name: "operand_type", linkageName: "operand_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!98 = !DILocation(line: 383, column: 13, scope: !97)
!99 = !DILocation(line: 386, column: 5, scope: !97)
!100 = !DILocation(line: 380, column: 13, scope: !97)
!101 = distinct !DISubprogram(name: "place_type", linkageName: "place_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !102)
!102 = !{!103, !104}
!103 = !DILocalVariable(name: "base_type", scope: !101, file: !1, line: 391, type: !7)
!104 = !DILocalVariable(name: "proj", scope: !101, file: !1, line: 399, type: !7)
!105 = !DILocation(line: 391, column: 5, scope: !101)
!106 = !DILocation(line: 391, scope: !101)
!107 = !DILocation(line: 392, column: 5, scope: !101)
!108 = !DILocation(line: 395, column: 13, scope: !101)
!109 = !DILocation(line: 398, column: 5, scope: !101)
!110 = !DILocation(line: 394, column: 23, scope: !101)
!111 = !DILocation(line: 399, column: 9, scope: !101)
!112 = !DILocation(line: 399, scope: !101)
!113 = !DILocation(line: 415, column: 27, scope: !101)
!114 = !DILocation(line: 419, column: 5, scope: !101)
!115 = !DILocation(line: 402, column: 27, scope: !101)
!116 = !DILocation(line: 410, column: 35, scope: !101)
!117 = !DILocation(line: 407, column: 35, scope: !101)
!118 = distinct !DISubprogram(name: "dummy_place", linkageName: "dummy_place", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 424, column: 5, scope: !118)
!120 = distinct !DISubprogram(name: "void_call", linkageName: "void_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122}
!122 = !DILocalVariable(name: "call", scope: !120, file: !1, line: 429, type: !7)
!123 = !DILocation(line: 429, column: 5, scope: !120)
!124 = !DILocation(line: 429, scope: !120)
!125 = !DILocation(line: 436, column: 5, scope: !120)
!126 = distinct !DISubprogram(name: "call_with_dest", linkageName: "call_with_dest", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128}
!128 = !DILocalVariable(name: "call", scope: !126, file: !1, line: 441, type: !7)
!129 = !DILocation(line: 441, column: 5, scope: !126)
!130 = !DILocation(line: 441, scope: !126)
!131 = !DILocation(line: 448, column: 5, scope: !126)
!132 = distinct !DISubprogram(name: "mk_drop", linkageName: "mk_drop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 453, column: 5, scope: !132)
