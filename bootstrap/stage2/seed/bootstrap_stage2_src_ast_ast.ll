; ModuleID = 'bootstrap/stage2/src/ast/ast.vl'
source_filename = "bootstrap/stage2/src/ast/ast.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%enum.TypeExpr = type { i8, i64 }
%enum.Decl = type { i8, i64 }
%enum.Stmt = type { i8, i64 }
%enum.Expr = type { i8, i64 }

define i64 @File.__field_get_filename(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %filename = load i64, ptr %f.ptr, align 8
  ret i64 %filename
}

define i64 @File.__field_set_filename(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @File.__field_get_decls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %decls = load i64, ptr %f.ptr, align 8
  ret i64 %decls
}

define i64 @File.__field_set_decls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @TypeExpr.Named(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.TypeExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

declare noalias ptr @malloc(i32)

define ptr @TypeExpr.Generic(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.TypeExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @TypeExpr.Ref(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.TypeExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @TypeExpr.RawPtr(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.TypeExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @TypeExpr.Slice(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.TypeExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @TypeExpr.Array(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.TypeExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @TypeExpr.Func(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.TypeExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 0
  store i8 6, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @TypeExpr.Infer() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.TypeExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.TypeExpr, ptr %enum.mem, i32 0, i32 0
  store i8 7, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define i64 @NamedTypeExpr.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @NamedTypeExpr.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @NamedTypeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @NamedTypeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @GenericTypeExpr.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @GenericTypeExpr.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @GenericTypeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @GenericTypeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @GenericTypeExpr.__field_get_type_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_args = load i64, ptr %f.ptr, align 8
  ret i64 %type_args
}

define i64 @GenericTypeExpr.__field_set_type_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefTypeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @RefTypeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefTypeExpr.__field_get_mutable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @RefTypeExpr.__field_set_mutable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefTypeExpr.__field_get_elem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @RefTypeExpr.__field_set_elem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RawPtrTypeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @RawPtrTypeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RawPtrTypeExpr.__field_get_mutable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @RawPtrTypeExpr.__field_set_mutable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RawPtrTypeExpr.__field_get_elem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @RawPtrTypeExpr.__field_set_elem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceTypeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @SliceTypeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceTypeExpr.__field_get_mutable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @SliceTypeExpr.__field_set_mutable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceTypeExpr.__field_get_elem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @SliceTypeExpr.__field_set_elem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayTypeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ArrayTypeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayTypeExpr.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @ArrayTypeExpr.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayTypeExpr.__field_get_elem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @ArrayTypeExpr.__field_set_elem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FuncTypeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeExpr.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @FuncTypeExpr.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeExpr.__field_get_ret(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %ret = load i64, ptr %f.ptr, align 8
  ret i64 %ret
}

define i64 @FuncTypeExpr.__field_set_ret(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Decl.Fn(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Struct(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Enum(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Bitfield(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Register(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Periph(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Impl(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 6, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Trait(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 7, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Use(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 8, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Test(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 9, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.TypeAlias(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 10, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Const(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 11, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Var(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 12, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.Feature(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 13, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Decl.ForeignBlock(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Decl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 0
  store i8 14, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Decl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @FeatureDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FeatureDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FeatureDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FeatureDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FeatureDecl.__field_get_default_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %default_val = load i64, ptr %f.ptr, align 8
  ret i64 %default_val
}

define i64 @FeatureDecl.__field_set_default_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FeatureDecl.__field_get_description(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @FeatureDecl.__field_set_description(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FeatureDecl.__field_get_requires(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %requires = load i64, ptr %f.ptr, align 8
  ret i64 %requires
}

define i64 @FeatureDecl.__field_set_requires(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleConst.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @ModuleConst.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleConst.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ModuleConst.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleConst.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ModuleConst.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleConst.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @ModuleConst.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleConst.__field_get_int_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %int_value = load i64, ptr %f.ptr, align 8
  ret i64 %int_value
}

define i64 @ModuleConst.__field_set_int_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleVar.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @ModuleVar.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleVar.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ModuleVar.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleVar.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ModuleVar.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleVar.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @ModuleVar.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModuleVar.__field_get_int_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %int_value = load i64, ptr %f.ptr, align 8
  ret i64 %int_value
}

define i64 @ModuleVar.__field_set_int_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @FnDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FnDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FnDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @FnDecl.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @FnDecl.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @FnDecl.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_where_clauses(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %where_clauses = load i64, ptr %f.ptr, align 8
  ret i64 %where_clauses
}

define i64 @FnDecl.__field_set_where_clauses(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_has_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %has_body = load i64, ptr %f.ptr, align 8
  ret i64 %has_body
}

define i64 @FnDecl.__field_set_has_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_body_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %body_block = load i64, ptr %f.ptr, align 8
  ret i64 %body_block
}

define i64 @FnDecl.__field_set_body_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @FnDecl.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_effect(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %effect = load i64, ptr %f.ptr, align 8
  ret i64 %effect
}

define i64 @FnDecl.__field_set_effect(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnDecl.__field_get_annotations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %annotations = load i64, ptr %f.ptr, align 8
  ret i64 %annotations
}

define i64 @FnDecl.__field_set_annotations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeParam.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TypeParam.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeParam.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @TypeParam.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeParam.__field_get_bounds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %bounds = load i64, ptr %f.ptr, align 8
  ret i64 %bounds
}

define i64 @TypeParam.__field_set_bounds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WhereClause.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @WhereClause.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WhereClause.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @WhereClause.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WhereClause.__field_get_bounds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %bounds = load i64, ptr %f.ptr, align 8
  ret i64 %bounds
}

define i64 @WhereClause.__field_set_bounds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Param.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @Param.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Param.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @Param.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Param.__field_get_type_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_expr = load i64, ptr %f.ptr, align 8
  ret i64 %type_expr
}

define i64 @Param.__field_set_type_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Param.__field_get_default_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %default_value = load i64, ptr %f.ptr, align 8
  ret i64 %default_value
}

define i64 @Param.__field_set_default_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @StructDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @StructDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructDecl.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @StructDecl.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructDecl.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructDecl.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructDecl.__field_get_methods(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @StructDecl.__field_set_methods(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructDecl.__field_get_embeds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %embeds = load i64, ptr %f.ptr, align 8
  ret i64 %embeds
}

define i64 @StructDecl.__field_set_embeds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FieldDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FieldDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldDecl.__field_get_type_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_expr = load i64, ptr %f.ptr, align 8
  ret i64 %type_expr
}

define i64 @FieldDecl.__field_set_type_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldDecl.__field_get_default_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %default_value = load i64, ptr %f.ptr, align 8
  ret i64 %default_value
}

define i64 @FieldDecl.__field_set_default_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @EnumDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @EnumDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @EnumDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumDecl.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @EnumDecl.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumDecl.__field_get_variants(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %variants = load i64, ptr %f.ptr, align 8
  ret i64 %variants
}

define i64 @EnumDecl.__field_set_variants(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @VariantDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @VariantDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantDecl.__field_get_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %types = load i64, ptr %f.ptr, align 8
  ret i64 %types
}

define i64 @VariantDecl.__field_set_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @BitfieldDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BitfieldDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @BitfieldDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDecl.__field_get_backing_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %backing_type = load i64, ptr %f.ptr, align 8
  ret i64 %backing_type
}

define i64 @BitfieldDecl.__field_set_backing_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDecl.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @BitfieldDecl.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldFieldDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @BitfieldFieldDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldFieldDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BitfieldFieldDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldFieldDecl.__field_get_hi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %hi = load i64, ptr %f.ptr, align 8
  ret i64 %hi
}

define i64 @BitfieldFieldDecl.__field_set_hi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldFieldDecl.__field_get_lo(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %lo = load i64, ptr %f.ptr, align 8
  ret i64 %lo
}

define i64 @BitfieldFieldDecl.__field_set_lo(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @RegisterDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @RegisterDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @RegisterDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDecl.__field_get_bitfield_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %bitfield_type = load i64, ptr %f.ptr, align 8
  ret i64 %bitfield_type
}

define i64 @RegisterDecl.__field_set_bitfield_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDecl.__field_get_address(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %address = load i64, ptr %f.ptr, align 8
  ret i64 %address
}

define i64 @RegisterDecl.__field_set_address(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @PeriphDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @PeriphDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @PeriphDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphDecl.__field_get_base_address(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %base_address = load i64, ptr %f.ptr, align 8
  ret i64 %base_address
}

define i64 @PeriphDecl.__field_set_base_address(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphDecl.__field_get_stride(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %stride = load i64, ptr %f.ptr, align 8
  ret i64 %stride
}

define i64 @PeriphDecl.__field_set_stride(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphDecl.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @PeriphDecl.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphRegEntry.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @PeriphRegEntry.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphRegEntry.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @PeriphRegEntry.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphRegEntry.__field_get_bitfield_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %bitfield_type = load i64, ptr %f.ptr, align 8
  ret i64 %bitfield_type
}

define i64 @PeriphRegEntry.__field_set_bitfield_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeriphRegEntry.__field_get_offset(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %offset = load i64, ptr %f.ptr, align 8
  ret i64 %offset
}

define i64 @PeriphRegEntry.__field_set_offset(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ImplDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplDecl.__field_get_trait_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %trait_name = load i64, ptr %f.ptr, align 8
  ret i64 %trait_name
}

define i64 @ImplDecl.__field_set_trait_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplDecl.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @ImplDecl.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplDecl.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @ImplDecl.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplDecl.__field_get_where_clauses(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %where_clauses = load i64, ptr %f.ptr, align 8
  ret i64 %where_clauses
}

define i64 @ImplDecl.__field_set_where_clauses(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplDecl.__field_get_methods(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @ImplDecl.__field_set_methods(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @TraitDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @TraitDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TraitDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitDecl.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @TraitDecl.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitDecl.__field_get_methods(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @TraitDecl.__field_set_methods(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitDecl.__field_get_where_clauses(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %where_clauses = load i64, ptr %f.ptr, align 8
  ret i64 %where_clauses
}

define i64 @TraitDecl.__field_set_where_clauses(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UseDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @UseDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UseDecl.__field_get_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %path = load i64, ptr %f.ptr, align 8
  ret i64 %path
}

define i64 @UseDecl.__field_set_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UseDecl.__field_get_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %names = load i64, ptr %f.ptr, align 8
  ret i64 %names
}

define i64 @UseDecl.__field_set_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @TestDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestDecl.__field_get_description(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @TestDecl.__field_set_description(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TestDecl.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @TestDecl.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignBlockDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ForeignBlockDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignBlockDecl.__field_get_abi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %abi = load i64, ptr %f.ptr, align 8
  ret i64 %abi
}

define i64 @ForeignBlockDecl.__field_set_abi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignBlockDecl.__field_get_link_lib(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %link_lib = load i64, ptr %f.ptr, align 8
  ret i64 %link_lib
}

define i64 @ForeignBlockDecl.__field_set_link_lib(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignBlockDecl.__field_get_funcs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %funcs = load i64, ptr %f.ptr, align 8
  ret i64 %funcs
}

define i64 @ForeignBlockDecl.__field_set_funcs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignBlockDecl.__field_get_annotations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %annotations = load i64, ptr %f.ptr, align 8
  ret i64 %annotations
}

define i64 @ForeignBlockDecl.__field_set_annotations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignFnDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ForeignFnDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignFnDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ForeignFnDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignFnDecl.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @ForeignFnDecl.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForeignFnDecl.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @ForeignFnDecl.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeAliasDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @TypeAliasDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeAliasDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @TypeAliasDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeAliasDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TypeAliasDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeAliasDecl.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @TypeAliasDecl.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeAliasDecl.__field_get_type_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %type_expr = load i64, ptr %f.ptr, align 8
  ret i64 %type_expr
}

define i64 @TypeAliasDecl.__field_set_type_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Stmt.Expr(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.Return(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.Assign(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.VarDecl(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.ConstDecl(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.For(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.Break(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 6, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.Continue(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 7, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.Defer(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 8, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Stmt.Errdefer(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Stmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 0
  store i8 9, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Stmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @ExprStmt.__field_get_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %expr = load i64, ptr %f.ptr, align 8
  ret i64 %expr
}

define i64 @ExprStmt.__field_set_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ReturnStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnStmt.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ReturnStmt.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignStmt.__field_get_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %target = load i64, ptr %f.ptr, align 8
  ret i64 %target
}

define i64 @AssignStmt.__field_set_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignStmt.__field_get_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @AssignStmt.__field_set_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignStmt.__field_get_op_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %op_pos = load i64, ptr %f.ptr, align 8
  ret i64 %op_pos
}

define i64 @AssignStmt.__field_set_op_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignStmt.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AssignStmt.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @VarDeclStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclStmt.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @VarDeclStmt.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclStmt.__field_get_type_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_expr = load i64, ptr %f.ptr, align 8
  ret i64 %type_expr
}

define i64 @VarDeclStmt.__field_set_type_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclStmt.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @VarDeclStmt.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ConstDeclStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclStmt.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ConstDeclStmt.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclStmt.__field_get_type_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_expr = load i64, ptr %f.ptr, align 8
  ret i64 %type_expr
}

define i64 @ConstDeclStmt.__field_set_type_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclStmt.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ConstDeclStmt.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ForStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForStmt.__field_get_iter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %iter = load i64, ptr %f.ptr, align 8
  ret i64 %iter
}

define i64 @ForStmt.__field_set_iter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForStmt.__field_get_range(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %range = load i64, ptr %f.ptr, align 8
  ret i64 %range
}

define i64 @ForStmt.__field_set_range(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForStmt.__field_get_cond(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %cond = load i64, ptr %f.ptr, align 8
  ret i64 %cond
}

define i64 @ForStmt.__field_set_cond(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForStmt.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @ForStmt.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForIter.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ForIter.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForIter.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ForIter.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForIter.__field_get_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %expr = load i64, ptr %f.ptr, align 8
  ret i64 %expr
}

define i64 @ForIter.__field_set_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForRange.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ForRange.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForRange.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ForRange.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForRange.__field_get_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %start = load i64, ptr %f.ptr, align 8
  ret i64 %start
}

define i64 @ForRange.__field_set_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForRange.__field_get_end(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %end = load i64, ptr %f.ptr, align 8
  ret i64 %end
}

define i64 @ForRange.__field_set_end(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ForRange.__field_get_inclusive(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %inclusive = load i64, ptr %f.ptr, align 8
  ret i64 %inclusive
}

define i64 @ForRange.__field_set_inclusive(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BreakStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BreakStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ContinueStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ContinueStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DeferStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @DeferStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DeferStmt.__field_get_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %call = load i64, ptr %f.ptr, align 8
  ret i64 %call
}

define i64 @DeferStmt.__field_set_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ErrdeferStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ErrdeferStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ErrdeferStmt.__field_get_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %call = load i64, ptr %f.ptr, align 8
  ret i64 %call
}

define i64 @ErrdeferStmt.__field_set_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @Expr.Ident(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.IntLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.FloatLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.StringLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.BoolLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Binary(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Unary(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 6, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Call(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 7, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Field(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 8, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Index(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 9, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Slice(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 10, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.BitSlice(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 11, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Propagate(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 12, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Fallback(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 13, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.StructLiteral(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 14, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.ArrayLiteral(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 15, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.If(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 16, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Match(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 17, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Block(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 18, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Range(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 19, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Closure(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 20, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Spread(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 21, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Unsafe(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 22, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Expr.Await(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Expr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 0
  store i8 23, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Expr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @IdentExpr.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @IdentExpr.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IdentExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IntLitExpr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @IntLitExpr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IntLitExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IntLitExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FloatLitExpr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @FloatLitExpr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FloatLitExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FloatLitExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitExpr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @StringLitExpr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @StringLitExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitExpr.__field_get_raw(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %raw = load i64, ptr %f.ptr, align 8
  ret i64 %raw
}

define i64 @StringLitExpr.__field_set_raw(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitExpr.__field_get_multiline(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %multiline = load i64, ptr %f.ptr, align 8
  ret i64 %multiline
}

define i64 @StringLitExpr.__field_set_multiline(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoolLitExpr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @BoolLitExpr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoolLitExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BoolLitExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryExpr.__field_get_left(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %left = load i64, ptr %f.ptr, align 8
  ret i64 %left
}

define i64 @BinaryExpr.__field_set_left(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryExpr.__field_get_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @BinaryExpr.__field_set_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryExpr.__field_get_op_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %op_pos = load i64, ptr %f.ptr, align 8
  ret i64 %op_pos
}

define i64 @BinaryExpr.__field_set_op_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryExpr.__field_get_right(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %right = load i64, ptr %f.ptr, align 8
  ret i64 %right
}

define i64 @BinaryExpr.__field_set_right(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryExpr.__field_get_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @UnaryExpr.__field_set_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryExpr.__field_get_op_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %op_pos = load i64, ptr %f.ptr, align 8
  ret i64 %op_pos
}

define i64 @UnaryExpr.__field_set_op_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryExpr.__field_get_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %x = load i64, ptr %f.ptr, align 8
  ret i64 %x
}

define i64 @UnaryExpr.__field_set_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryExpr.__field_get_is_mut(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_mut = load i64, ptr %f.ptr, align 8
  ret i64 %is_mut
}

define i64 @UnaryExpr.__field_set_is_mut(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallExpr.__field_get_func(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %func = load i64, ptr %f.ptr, align 8
  ret i64 %func
}

define i64 @CallExpr.__field_set_func(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallExpr.__field_get_lp_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %lp_pos = load i64, ptr %f.ptr, align 8
  ret i64 %lp_pos
}

define i64 @CallExpr.__field_set_lp_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallExpr.__field_get_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @CallExpr.__field_set_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallExpr.__field_get_rp_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %rp_pos = load i64, ptr %f.ptr, align 8
  ret i64 %rp_pos
}

define i64 @CallExpr.__field_set_rp_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallExpr.__field_get_type_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %type_args = load i64, ptr %f.ptr, align 8
  ret i64 %type_args
}

define i64 @CallExpr.__field_set_type_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldExpr.__field_get_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %x = load i64, ptr %f.ptr, align 8
  ret i64 %x
}

define i64 @FieldExpr.__field_set_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldExpr.__field_get_field(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %field = load i64, ptr %f.ptr, align 8
  ret i64 %field
}

define i64 @FieldExpr.__field_set_field(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldExpr.__field_get_dot_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %dot_pos = load i64, ptr %f.ptr, align 8
  ret i64 %dot_pos
}

define i64 @FieldExpr.__field_set_dot_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexExpr.__field_get_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %x = load i64, ptr %f.ptr, align 8
  ret i64 %x
}

define i64 @IndexExpr.__field_set_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexExpr.__field_get_lb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %lb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %lb_pos
}

define i64 @IndexExpr.__field_set_lb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexExpr.__field_get_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %index = load i64, ptr %f.ptr, align 8
  ret i64 %index
}

define i64 @IndexExpr.__field_set_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexExpr.__field_get_rb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %rb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %rb_pos
}

define i64 @IndexExpr.__field_set_rb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceExpr.__field_get_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %x = load i64, ptr %f.ptr, align 8
  ret i64 %x
}

define i64 @SliceExpr.__field_set_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceExpr.__field_get_lb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %lb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %lb_pos
}

define i64 @SliceExpr.__field_set_lb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceExpr.__field_get_low(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %low = load i64, ptr %f.ptr, align 8
  ret i64 %low
}

define i64 @SliceExpr.__field_set_low(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceExpr.__field_get_high(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %high = load i64, ptr %f.ptr, align 8
  ret i64 %high
}

define i64 @SliceExpr.__field_set_high(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceExpr.__field_get_rb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %rb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %rb_pos
}

define i64 @SliceExpr.__field_set_rb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitSliceExpr.__field_get_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %x = load i64, ptr %f.ptr, align 8
  ret i64 %x
}

define i64 @BitSliceExpr.__field_set_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitSliceExpr.__field_get_dot_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %dot_pos = load i64, ptr %f.ptr, align 8
  ret i64 %dot_pos
}

define i64 @BitSliceExpr.__field_set_dot_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitSliceExpr.__field_get_hi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %hi = load i64, ptr %f.ptr, align 8
  ret i64 %hi
}

define i64 @BitSliceExpr.__field_set_hi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitSliceExpr.__field_get_lo(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %lo = load i64, ptr %f.ptr, align 8
  ret i64 %lo
}

define i64 @BitSliceExpr.__field_set_lo(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PropagateExpr.__field_get_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %x = load i64, ptr %f.ptr, align 8
  ret i64 %x
}

define i64 @PropagateExpr.__field_set_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PropagateExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @PropagateExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FallbackExpr.__field_get_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %x = load i64, ptr %f.ptr, align 8
  ret i64 %x
}

define i64 @FallbackExpr.__field_set_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FallbackExpr.__field_get_op_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %op_pos = load i64, ptr %f.ptr, align 8
  ret i64 %op_pos
}

define i64 @FallbackExpr.__field_set_op_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FallbackExpr.__field_get_is_or(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %is_or = load i64, ptr %f.ptr, align 8
  ret i64 %is_or
}

define i64 @FallbackExpr.__field_set_is_or(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FallbackExpr.__field_get_default(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %default = load i64, ptr %f.ptr, align 8
  ret i64 %default
}

define i64 @FallbackExpr.__field_set_default(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitExpr.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @StructLitExpr.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitExpr.__field_get_type_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %type_pos = load i64, ptr %f.ptr, align 8
  ret i64 %type_pos
}

define i64 @StructLitExpr.__field_set_type_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitExpr.__field_get_lb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %lb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %lb_pos
}

define i64 @StructLitExpr.__field_set_lb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitExpr.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructLitExpr.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitExpr.__field_get_spread(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %spread = load i64, ptr %f.ptr, align 8
  ret i64 %spread
}

define i64 @StructLitExpr.__field_set_spread(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitExpr.__field_get_rb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %rb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %rb_pos
}

define i64 @StructLitExpr.__field_set_rb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInit.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FieldInit.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInit.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FieldInit.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInit.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @FieldInit.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitExpr.__field_get_lb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %lb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %lb_pos
}

define i64 @ArrayLitExpr.__field_set_lb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitExpr.__field_get_elems(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %elems = load i64, ptr %f.ptr, align 8
  ret i64 %elems
}

define i64 @ArrayLitExpr.__field_set_elems(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitExpr.__field_get_rb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %rb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %rb_pos
}

define i64 @ArrayLitExpr.__field_set_rb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IfExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfExpr.__field_get_cond(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %cond = load i64, ptr %f.ptr, align 8
  ret i64 %cond
}

define i64 @IfExpr.__field_set_cond(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfExpr.__field_get_then_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %then_block = load i64, ptr %f.ptr, align 8
  ret i64 %then_block
}

define i64 @IfExpr.__field_set_then_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfExpr.__field_get_else_branch(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %else_branch = load i64, ptr %f.ptr, align 8
  ret i64 %else_branch
}

define i64 @IfExpr.__field_set_else_branch(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @MatchExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchExpr.__field_get_subject(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %subject = load i64, ptr %f.ptr, align 8
  ret i64 %subject
}

define i64 @MatchExpr.__field_set_subject(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchExpr.__field_get_arms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %arms = load i64, ptr %f.ptr, align 8
  ret i64 %arms
}

define i64 @MatchExpr.__field_set_arms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchArm.__field_get_pattern(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pattern = load i64, ptr %f.ptr, align 8
  ret i64 %pattern
}

define i64 @MatchArm.__field_set_pattern(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchArm.__field_get_arrow_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %arrow_pos = load i64, ptr %f.ptr, align 8
  ret i64 %arrow_pos
}

define i64 @MatchArm.__field_set_arrow_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchArm.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @MatchArm.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Block.__field_get_stmts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %stmts = load i64, ptr %f.ptr, align 8
  ret i64 %stmts
}

define i64 @Block.__field_set_stmts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Block.__field_get_lb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %lb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %lb_pos
}

define i64 @Block.__field_set_lb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @Block.__field_get_rb_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %rb_pos = load i64, ptr %f.ptr, align 8
  ret i64 %rb_pos
}

define i64 @Block.__field_set_rb_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RangeExpr.__field_get_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %start = load i64, ptr %f.ptr, align 8
  ret i64 %start
}

define i64 @RangeExpr.__field_set_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RangeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @RangeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RangeExpr.__field_get_inclusive(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %inclusive = load i64, ptr %f.ptr, align 8
  ret i64 %inclusive
}

define i64 @RangeExpr.__field_set_inclusive(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RangeExpr.__field_get_end(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %end = load i64, ptr %f.ptr, align 8
  ret i64 %end
}

define i64 @RangeExpr.__field_set_end(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ClosureExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureExpr.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @ClosureExpr.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureExpr.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @ClosureExpr.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureExpr.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @ClosureExpr.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureParam.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ClosureParam.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureParam.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ClosureParam.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureParam.__field_get_type_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_expr = load i64, ptr %f.ptr, align 8
  ret i64 %type_expr
}

define i64 @ClosureParam.__field_set_type_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SpreadExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @SpreadExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SpreadExpr.__field_get_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %x = load i64, ptr %f.ptr, align 8
  ret i64 %x
}

define i64 @SpreadExpr.__field_set_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnsafeExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @UnsafeExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnsafeExpr.__field_get_reason(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %reason = load i64, ptr %f.ptr, align 8
  ret i64 %reason
}

define i64 @UnsafeExpr.__field_set_reason(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnsafeExpr.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @UnsafeExpr.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AwaitExpr.__field_get_inner(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %inner = load i64, ptr %f.ptr, align 8
  ret i64 %inner
}

define i64 @AwaitExpr.__field_set_inner(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AwaitExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @AwaitExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/ast/ast.vl", directory: ".")
