; ModuleID = 'bootstrap/stage2/src/hir/hir.vl'
source_filename = "bootstrap/stage2/src/hir/hir.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%enum.HirDecl = type { i8, i64 }
%enum.HirStmt = type { i8, i64 }
%enum.HirExpr = type { i8, i64 }
%enum.HirPattern = type { i8, i64 }

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>

define i64 @HirFile.__field_get_filename(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %filename = load i64, ptr %f.ptr, align 8
  ret i64 %filename
}

define i64 @HirFile.__field_set_filename(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFile.__field_get_decls(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %decls = load i64, ptr %f.ptr, align 8
  ret i64 %decls
}

define i64 @HirFile.__field_set_decls(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @HirDecl.Fn(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirDecl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

declare noalias ptr @malloc(i32)

define ptr @HirDecl.Struct(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirDecl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirDecl.Enum(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirDecl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirDecl.Impl(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirDecl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirDecl.Trait(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirDecl, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirDecl, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @FnHirDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FnHirDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @FnHirDecl.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FnHirDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @FnHirDecl.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @FnHirDecl.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @FnHirDecl.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @FnHirDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_is_async(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %is_async = load i64, ptr %f.ptr, align 8
  ret i64 %is_async
}

define i64 @FnHirDecl.__field_set_is_async(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_frame_struct_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %frame_struct_name = load i64, ptr %f.ptr, align 8
  ret i64 %frame_struct_name
}

define i64 @FnHirDecl.__field_set_frame_struct_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirParam.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirParam.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirParam.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @HirParam.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirParam.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirParam.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirParam.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @HirParam.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructHirDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @StructHirDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructHirDecl.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_methods(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @StructHirDecl.__field_set_methods(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @StructHirDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirFieldDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirFieldDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldDecl.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @HirFieldDecl.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumHirDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @EnumHirDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumHirDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @EnumHirDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumHirDecl.__field_get_variants(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %variants = load i64, ptr %f.ptr, align 8
  ret i64 %variants
}

define i64 @EnumHirDecl.__field_set_variants(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumHirDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @EnumHirDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirVariantDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirVariantDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirVariantDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirVariantDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirVariantDecl.__field_get_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %types = load i64, ptr %f.ptr, align 8
  ret i64 %types
}

define i64 @HirVariantDecl.__field_set_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplHirDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ImplHirDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplHirDecl.__field_get_trait_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %trait_name = load i64, ptr %f.ptr, align 8
  ret i64 %trait_name
}

define i64 @ImplHirDecl.__field_set_trait_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplHirDecl.__field_get_type_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @ImplHirDecl.__field_set_type_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplHirDecl.__field_get_methods(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @ImplHirDecl.__field_set_methods(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitHirDecl.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TraitHirDecl.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitHirDecl.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @TraitHirDecl.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitHirDecl.__field_get_methods(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @TraitHirDecl.__field_set_methods(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitHirDecl.__field_get_is_pub(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @TraitHirDecl.__field_set_is_pub(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BlockHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BlockHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BlockHirExpr.__field_get_stmts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %stmts = load i64, ptr %f.ptr, align 8
  ret i64 %stmts
}

define i64 @BlockHirExpr.__field_set_stmts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BlockHirExpr.__field_get_result(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %result = load i64, ptr %f.ptr, align 8
  ret i64 %result
}

define i64 @BlockHirExpr.__field_set_result(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BlockHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @BlockHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @HirStmt.Expr(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.VarDecl(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.ConstDecl(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Assign(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Return(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Loop(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Break(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 6, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Continue(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 7, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Defer(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 8, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Errdefer(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 9, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.AwaitPoint(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 10, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Suspend(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 11, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.Resume(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 12, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirStmt.EntrySwitch(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirStmt, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 0
  store i8 13, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirStmt, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @ExprHirStmt.__field_get_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %expr = load i64, ptr %f.ptr, align 8
  ret i64 %expr
}

define i64 @ExprHirStmt.__field_set_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @VarDeclHirStmt.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @VarDeclHirStmt.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @VarDeclHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @VarDeclHirStmt.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_init(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %init = load i64, ptr %f.ptr, align 8
  ret i64 %init
}

define i64 @VarDeclHirStmt.__field_set_init(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ConstDeclHirStmt.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @ConstDeclHirStmt.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ConstDeclHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @ConstDeclHirStmt.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_init(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %init = load i64, ptr %f.ptr, align 8
  ret i64 %init
}

define i64 @ConstDeclHirStmt.__field_set_init(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignHirStmt.__field_get_target(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %target = load i64, ptr %f.ptr, align 8
  ret i64 %target
}

define i64 @AssignHirStmt.__field_set_target(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @AssignHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignHirStmt.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AssignHirStmt.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ReturnHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnHirStmt.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ReturnHirStmt.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LoopHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @LoopHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LoopHirStmt.__field_get_cond(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %cond = load i64, ptr %f.ptr, align 8
  ret i64 %cond
}

define i64 @LoopHirStmt.__field_set_cond(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LoopHirStmt.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @LoopHirStmt.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BreakHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BreakHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ContinueHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ContinueHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DeferHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @DeferHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DeferHirStmt.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @DeferHirStmt.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ErrdeferHirStmt.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ErrdeferHirStmt.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ErrdeferHirStmt.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @ErrdeferHirStmt.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirAwaitPoint.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_site_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %site_index = load i64, ptr %f.ptr, align 8
  ret i64 %site_index
}

define i64 @HirAwaitPoint.__field_set_site_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_inner_pollable_field(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %inner_pollable_field = load i64, ptr %f.ptr, align 8
  ret i64 %inner_pollable_field
}

define i64 @HirAwaitPoint.__field_set_inner_pollable_field(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_inner_poll_fn(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %inner_poll_fn = load i64, ptr %f.ptr, align 8
  ret i64 %inner_poll_fn
}

define i64 @HirAwaitPoint.__field_set_inner_poll_fn(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_resume_block_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %resume_block_id = load i64, ptr %f.ptr, align 8
  ret i64 %resume_block_id
}

define i64 @HirAwaitPoint.__field_set_resume_block_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirSuspend.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirSuspend.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirSuspend.__field_get_resume_point(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %resume_point = load i64, ptr %f.ptr, align 8
  ret i64 %resume_point
}

define i64 @HirSuspend.__field_set_resume_point(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirResume.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirResume.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirResume.__field_get_resume_point(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %resume_point = load i64, ptr %f.ptr, align 8
  ret i64 %resume_point
}

define i64 @HirResume.__field_set_resume_point(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirEntrySwitch.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirEntrySwitch.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirEntrySwitch.__field_get_cases(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %cases = load i64, ptr %f.ptr, align 8
  ret i64 %cases
}

define i64 @HirEntrySwitch.__field_set_cases(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirEntrySwitch.__field_get_blocks(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %blocks = load i64, ptr %f.ptr, align 8
  ret i64 %blocks
}

define i64 @HirEntrySwitch.__field_set_blocks(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @HirExpr.Ident(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.IntLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.FloatLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.StringLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.BoolLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.Binary(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.Unary(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 6, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.Call(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 7, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.FieldAccess(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 8, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.Index(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 9, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.StructLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 10, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.ArrayLit(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 11, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.If(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 12, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.Match(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 13, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.Block(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 14, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirExpr.Closure(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirExpr, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 0
  store i8 15, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @IdentHirExpr.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @IdentHirExpr.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirExpr.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @IdentHirExpr.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IdentHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @IdentHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IntLitHirExpr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @IntLitHirExpr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IntLitHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IntLitHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IntLitHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @IntLitHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FloatLitHirExpr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @FloatLitHirExpr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FloatLitHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FloatLitHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FloatLitHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @FloatLitHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitHirExpr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @StringLitHirExpr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @StringLitHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @StringLitHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoolLitHirExpr.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @BoolLitHirExpr.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoolLitHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BoolLitHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoolLitHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @BoolLitHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_left(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %left = load i64, ptr %f.ptr, align 8
  ret i64 %left
}

define i64 @BinaryHirExpr.__field_set_left(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @BinaryHirExpr.__field_set_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BinaryHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_right(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %right = load i64, ptr %f.ptr, align 8
  ret i64 %right
}

define i64 @BinaryHirExpr.__field_set_right(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @BinaryHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryHirExpr.__field_get_op(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @UnaryHirExpr.__field_set_op(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @UnaryHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryHirExpr.__field_get_operand(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %operand = load i64, ptr %f.ptr, align 8
  ret i64 %operand
}

define i64 @UnaryHirExpr.__field_set_operand(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @UnaryHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallHirExpr.__field_get_func(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %func = load i64, ptr %f.ptr, align 8
  ret i64 %func
}

define i64 @CallHirExpr.__field_set_func(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @CallHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallHirExpr.__field_get_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @CallHirExpr.__field_set_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @CallHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_object(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %object = load i64, ptr %f.ptr, align 8
  ret i64 %object
}

define i64 @FieldAccessHirExpr.__field_set_object(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_field_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @FieldAccessHirExpr.__field_set_field_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_field_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %field_index = load i64, ptr %f.ptr, align 8
  ret i64 %field_index
}

define i64 @FieldAccessHirExpr.__field_set_field_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FieldAccessHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @FieldAccessHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexHirExpr.__field_get_object(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %object = load i64, ptr %f.ptr, align 8
  ret i64 %object
}

define i64 @IndexHirExpr.__field_set_object(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexHirExpr.__field_get_index(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %index = load i64, ptr %f.ptr, align 8
  ret i64 %index
}

define i64 @IndexHirExpr.__field_set_index(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IndexHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @IndexHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitHirExpr.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructLitHirExpr.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @StructLitHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitHirExpr.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructLitHirExpr.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @StructLitHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldInit.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirFieldInit.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldInit.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirFieldInit.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldInit.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @HirFieldInit.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ArrayLitHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitHirExpr.__field_get_elems(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %elems = load i64, ptr %f.ptr, align 8
  ret i64 %elems
}

define i64 @ArrayLitHirExpr.__field_set_elems(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @ArrayLitHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IfHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_cond(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %cond = load i64, ptr %f.ptr, align 8
  ret i64 %cond
}

define i64 @IfHirExpr.__field_set_cond(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_then_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %then_block = load i64, ptr %f.ptr, align 8
  ret i64 %then_block
}

define i64 @IfHirExpr.__field_set_then_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_else_branch(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %else_branch = load i64, ptr %f.ptr, align 8
  ret i64 %else_branch
}

define i64 @IfHirExpr.__field_set_else_branch(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @IfHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @MatchHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchHirExpr.__field_get_subject(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %subject = load i64, ptr %f.ptr, align 8
  ret i64 %subject
}

define i64 @MatchHirExpr.__field_set_subject(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchHirExpr.__field_get_arms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %arms = load i64, ptr %f.ptr, align 8
  ret i64 %arms
}

define i64 @MatchHirExpr.__field_set_arms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @MatchHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirMatchArm.__field_get_pattern(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pattern = load i64, ptr %f.ptr, align 8
  ret i64 %pattern
}

define i64 @HirMatchArm.__field_set_pattern(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirMatchArm.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirMatchArm.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirMatchArm.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @HirMatchArm.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ClosureHirExpr.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @ClosureHirExpr.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_ret_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @ClosureHirExpr.__field_set_ret_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_body(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @ClosureHirExpr.__field_set_body(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_captures(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %captures = load i64, ptr %f.ptr, align 8
  ret i64 %captures
}

define i64 @ClosureHirExpr.__field_set_captures(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @ClosureHirExpr.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirCapture.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirCapture.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirCapture.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @HirCapture.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirCapture.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @HirCapture.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirCapture.__field_get_by_ref(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %by_ref = load i64, ptr %f.ptr, align 8
  ret i64 %by_ref
}

define i64 @HirCapture.__field_set_by_ref(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @HirPattern.Ident(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirPattern, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirPattern.Variant(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirPattern, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirPattern.Literal(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirPattern, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @HirPattern.Wildcard(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.HirPattern, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define i64 @IdentHirPattern.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @IdentHirPattern.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirPattern.__field_get_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @IdentHirPattern.__field_set_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirPattern.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IdentHirPattern.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantHirPattern.__field_get_enum_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %enum_name = load i64, ptr %f.ptr, align 8
  ret i64 %enum_name
}

define i64 @VariantHirPattern.__field_set_enum_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantHirPattern.__field_get_variant_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %variant_name = load i64, ptr %f.ptr, align 8
  ret i64 %variant_name
}

define i64 @VariantHirPattern.__field_set_variant_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantHirPattern.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @VariantHirPattern.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantHirPattern.__field_get_inner(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %inner = load i64, ptr %f.ptr, align 8
  ret i64 %inner
}

define i64 @VariantHirPattern.__field_set_inner(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LiteralHirPattern.__field_get_expr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %expr = load i64, ptr %f.ptr, align 8
  ret i64 %expr
}

define i64 @LiteralHirPattern.__field_set_expr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LiteralHirPattern.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @LiteralHirPattern.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WildcardHirPattern.__field_get_pos(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @WildcardHirPattern.__field_set_pos(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @hir_int_lit(i64 %0, ptr %1, i64 %2) !dbg !2 {
entry:
  %value = alloca i64, align 8
  store i64 %0, ptr %value, align 8
  %typ = alloca ptr, align 8
  store ptr %1, ptr %typ, align 8
  %pos = alloca i64, align 8
  store i64 %2, ptr %pos, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %value1 = load i64, ptr %value, align 8, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %value1, ptr %field, align 8, !dbg !5
  %pos2 = load i64, ptr %pos, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %pos2, ptr %field3, align 8, !dbg !5
  %typ4 = load ptr, ptr %typ, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %typ4 to i64, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %v.i64, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %enum.ptr = call ptr @HirExpr.IntLit(i64 %struct.i64), !dbg !5
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !5
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define ptr @hir_float_lit(double %0, ptr %1, i64 %2) !dbg !6 {
entry:
  %value = alloca i64, align 8, !dbg !5
  %p.nat = bitcast double %0 to i64, !dbg !5
  store i64 %p.nat, ptr %value, align 8, !dbg !5
  %typ = alloca ptr, align 8, !dbg !5
  store ptr %1, ptr %typ, align 8, !dbg !5
  %pos = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %pos, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %value1 = load i64, ptr %value, align 8, !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %value1, ptr %field, align 8, !dbg !7
  %pos2 = load i64, ptr %pos, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 %pos2, ptr %field3, align 8, !dbg !7
  %typ4 = load ptr, ptr %typ, align 8, !dbg !7
  %v.i64 = ptrtoint ptr %typ4 to i64, !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 %v.i64, ptr %field5, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %enum.ptr = call ptr @HirExpr.FloatLit(i64 %struct.i64), !dbg !7
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !7
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @hir_bool_lit(i1 %0, i64 %1) !dbg !8 {
entry:
  %value = alloca i64, align 8, !dbg !7
  %p.nat = zext i1 %0 to i64, !dbg !7
  store i64 %p.nat, ptr %value, align 8, !dbg !7
  %pos = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %pos, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !12
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !12
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !12
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !12
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !12
  %typ = alloca i64, align 8, !dbg !12
  store i64 %enum.i64, ptr %typ, align 8, !dbg !12
    #dbg_declare(ptr %typ, !10, !DIExpression(), !13)
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !14
  %value2 = load i64, ptr %value, align 8, !dbg !14
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 0, !dbg !14
  store i64 %value2, ptr %field3, align 8, !dbg !14
  %pos4 = load i64, ptr %pos, align 8, !dbg !14
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 1, !dbg !14
  store i64 %pos4, ptr %field5, align 8, !dbg !14
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 2, !dbg !14
  store i64 %enum.i64, ptr %field6, align 8, !dbg !14
  %struct.i647 = ptrtoint ptr %struct1 to i64, !dbg !14
  %enum.ptr8 = call ptr @HirExpr.BoolLit(i64 %struct.i647), !dbg !14
  %enum.i649 = ptrtoint ptr %enum.ptr8 to i64, !dbg !14
  %ret.ptr = inttoptr i64 %enum.i649 to ptr, !dbg !14
  ret ptr %ret.ptr, !dbg !14
}

declare ptr @Type.Prim(i64)

define ptr @hir_string_lit(ptr %0, i64 %1) !dbg !15 {
entry:
  %value = alloca ptr, align 8, !dbg !14
  store ptr %0, ptr %value, align 8, !dbg !14
  %pos = alloca i64, align 8, !dbg !14
  store i64 %1, ptr %pos, align 8, !dbg !14
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !18
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !18
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !18
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !18
  %enum.ptr = call ptr @Type.Prim(i64 %struct.i64), !dbg !18
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !18
  %typ = alloca i64, align 8, !dbg !18
  store i64 %enum.i64, ptr %typ, align 8, !dbg !18
    #dbg_declare(ptr %typ, !17, !DIExpression(), !19)
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !20
  %value2 = load ptr, ptr %value, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %value2 to i64, !dbg !20
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 0, !dbg !20
  store i64 %v.i64, ptr %field3, align 8, !dbg !20
  %pos4 = load i64, ptr %pos, align 8, !dbg !20
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 1, !dbg !20
  store i64 %pos4, ptr %field5, align 8, !dbg !20
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 2, !dbg !20
  store i64 %enum.i64, ptr %field6, align 8, !dbg !20
  %struct.i647 = ptrtoint ptr %struct1 to i64, !dbg !20
  %enum.ptr8 = call ptr @HirExpr.StringLit(i64 %struct.i647), !dbg !20
  %enum.i649 = ptrtoint ptr %enum.ptr8 to i64, !dbg !20
  %ret.ptr = inttoptr i64 %enum.i649 to ptr, !dbg !20
  ret ptr %ret.ptr, !dbg !20
}

define ptr @hir_ident(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !21 {
entry:
  %name = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %name, align 8, !dbg !20
  %id = alloca i64, align 8, !dbg !20
  store i64 %1, ptr %id, align 8, !dbg !20
  %typ = alloca ptr, align 8, !dbg !20
  store ptr %2, ptr %typ, align 8, !dbg !20
  %pos = alloca i64, align 8, !dbg !20
  store i64 %3, ptr %pos, align 8, !dbg !20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %name1 = load ptr, ptr %name, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %v.i64, ptr %field, align 8, !dbg !22
  %id2 = load i64, ptr %id, align 8, !dbg !22
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 %id2, ptr %field3, align 8, !dbg !22
  %pos4 = load i64, ptr %pos, align 8, !dbg !22
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 %pos4, ptr %field5, align 8, !dbg !22
  %typ6 = load ptr, ptr %typ, align 8, !dbg !22
  %v.i647 = ptrtoint ptr %typ6 to i64, !dbg !22
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !22
  store i64 %v.i647, ptr %field8, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %enum.ptr = call ptr @HirExpr.Ident(i64 %struct.i64), !dbg !22
  %enum.i64 = ptrtoint ptr %enum.ptr to i64, !dbg !22
  %ret.ptr = inttoptr i64 %enum.i64 to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22
}

define ptr @hir_block_empty(i64 %0) !dbg !23 {
entry:
  %pos = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %pos, align 8, !dbg !22
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %pos1 = load i64, ptr %pos, align 8, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !24
  store i64 %pos1, ptr %field, align 8, !dbg !24
  %call = call i64 @List.new(), !dbg !24
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !24
  store i64 %call, ptr %field2, align 8, !dbg !24
  %etag = call i64 @Option.None(), !dbg !24
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !24
  store i64 %etag, ptr %field3, align 8, !dbg !24
  %etag4 = call ptr @Type.Void(), !dbg !24
  %enum.i64 = ptrtoint ptr %etag4 to i64, !dbg !24
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !24
  store i64 %enum.i64, ptr %field5, align 8, !dbg !24
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !24
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !24
  ret ptr %ret.ptr, !dbg !24
}

declare i64 @List.new()

declare i64 @Option.None()

declare ptr @Type.Void()

define ptr @hir_expr_type(ptr %0) !dbg !25 {
entry:
  %e = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %e, align 8, !dbg !24
  %e1 = load ptr, ptr %e, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !24
  %match.res = alloca i64, align 8, !dbg !24
  store i64 0, ptr %match.res, align 8, !dbg !24
  %is.null = icmp eq i64 %v.i64, 0, !dbg !24
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !24

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !24
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !24
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !24
  br label %tag.done, !dbg !24

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !24
  br label %tag.done, !dbg !24

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !24
  %match.cmp = icmp eq i64 %tag, 0, !dbg !24
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !24

match.end:                                        ; preds = %match.next134
  %match.val = load i64, ptr %match.res, align 8, !dbg !26
  %ret.ptr151 = inttoptr i64 %match.val to ptr, !dbg !26
  ret ptr %ret.ptr151, !dbg !26

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !24
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !24
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !27
  %typ = load i64, ptr %field, align 8, !dbg !27
  %ret.ptr = inttoptr i64 %typ to ptr, !dbg !27
  ret ptr %ret.ptr, !dbg !27

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !27
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !27

match.arm2:                                       ; preds = %match.next
  %subj.ptr25 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr6 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr25, i32 0, i32 1, !dbg !27
  %payload7 = load i64, ptr %pay.ptr6, align 8, !dbg !27
  %s.ptr8 = inttoptr i64 %payload7 to ptr, !dbg !28
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !28
  %typ10 = load i64, ptr %field9, align 8, !dbg !28
  %ret.ptr11 = inttoptr i64 %typ10 to ptr, !dbg !28
  ret ptr %ret.ptr11, !dbg !28

match.next4:                                      ; preds = %match.next
  %match.cmp13 = icmp eq i64 %tag, 2, !dbg !28
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !28

match.arm12:                                      ; preds = %match.next4
  %subj.ptr215 = inttoptr i64 %v.i64 to ptr, !dbg !28
  %pay.ptr16 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr215, i32 0, i32 1, !dbg !28
  %payload17 = load i64, ptr %pay.ptr16, align 8, !dbg !28
  %s.ptr18 = inttoptr i64 %payload17 to ptr, !dbg !29
  %field19 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !29
  %typ20 = load i64, ptr %field19, align 8, !dbg !29
  %ret.ptr21 = inttoptr i64 %typ20 to ptr, !dbg !29
  ret ptr %ret.ptr21, !dbg !29

match.next14:                                     ; preds = %match.next4
  %match.cmp23 = icmp eq i64 %tag, 3, !dbg !29
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !29

match.arm22:                                      ; preds = %match.next14
  %subj.ptr225 = inttoptr i64 %v.i64 to ptr, !dbg !29
  %pay.ptr26 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr225, i32 0, i32 1, !dbg !29
  %payload27 = load i64, ptr %pay.ptr26, align 8, !dbg !29
  %s.ptr28 = inttoptr i64 %payload27 to ptr, !dbg !30
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !30
  %typ30 = load i64, ptr %field29, align 8, !dbg !30
  %ret.ptr31 = inttoptr i64 %typ30 to ptr, !dbg !30
  ret ptr %ret.ptr31, !dbg !30

match.next24:                                     ; preds = %match.next14
  %match.cmp33 = icmp eq i64 %tag, 4, !dbg !30
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !30

match.arm32:                                      ; preds = %match.next24
  %subj.ptr235 = inttoptr i64 %v.i64 to ptr, !dbg !30
  %pay.ptr36 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr235, i32 0, i32 1, !dbg !30
  %payload37 = load i64, ptr %pay.ptr36, align 8, !dbg !30
  %s.ptr38 = inttoptr i64 %payload37 to ptr, !dbg !31
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !31
  %typ40 = load i64, ptr %field39, align 8, !dbg !31
  %ret.ptr41 = inttoptr i64 %typ40 to ptr, !dbg !31
  ret ptr %ret.ptr41, !dbg !31

match.next34:                                     ; preds = %match.next24
  %match.cmp43 = icmp eq i64 %tag, 5, !dbg !31
  br i1 %match.cmp43, label %match.arm42, label %match.next44, !dbg !31

match.arm42:                                      ; preds = %match.next34
  %subj.ptr245 = inttoptr i64 %v.i64 to ptr, !dbg !31
  %pay.ptr46 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr245, i32 0, i32 1, !dbg !31
  %payload47 = load i64, ptr %pay.ptr46, align 8, !dbg !31
  %s.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !32
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 4, !dbg !32
  %typ50 = load i64, ptr %field49, align 8, !dbg !32
  %ret.ptr51 = inttoptr i64 %typ50 to ptr, !dbg !32
  ret ptr %ret.ptr51, !dbg !32

match.next44:                                     ; preds = %match.next34
  %match.cmp53 = icmp eq i64 %tag, 6, !dbg !32
  br i1 %match.cmp53, label %match.arm52, label %match.next54, !dbg !32

match.arm52:                                      ; preds = %match.next44
  %subj.ptr255 = inttoptr i64 %v.i64 to ptr, !dbg !32
  %pay.ptr56 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr255, i32 0, i32 1, !dbg !32
  %payload57 = load i64, ptr %pay.ptr56, align 8, !dbg !32
  %s.ptr58 = inttoptr i64 %payload57 to ptr, !dbg !33
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 3, !dbg !33
  %typ60 = load i64, ptr %field59, align 8, !dbg !33
  %ret.ptr61 = inttoptr i64 %typ60 to ptr, !dbg !33
  ret ptr %ret.ptr61, !dbg !33

match.next54:                                     ; preds = %match.next44
  %match.cmp63 = icmp eq i64 %tag, 7, !dbg !33
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !33

match.arm62:                                      ; preds = %match.next54
  %subj.ptr265 = inttoptr i64 %v.i64 to ptr, !dbg !33
  %pay.ptr66 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr265, i32 0, i32 1, !dbg !33
  %payload67 = load i64, ptr %pay.ptr66, align 8, !dbg !33
  %s.ptr68 = inttoptr i64 %payload67 to ptr, !dbg !34
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !34
  %typ70 = load i64, ptr %field69, align 8, !dbg !34
  %ret.ptr71 = inttoptr i64 %typ70 to ptr, !dbg !34
  ret ptr %ret.ptr71, !dbg !34

match.next64:                                     ; preds = %match.next54
  %match.cmp73 = icmp eq i64 %tag, 8, !dbg !34
  br i1 %match.cmp73, label %match.arm72, label %match.next74, !dbg !34

match.arm72:                                      ; preds = %match.next64
  %subj.ptr275 = inttoptr i64 %v.i64 to ptr, !dbg !34
  %pay.ptr76 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr275, i32 0, i32 1, !dbg !34
  %payload77 = load i64, ptr %pay.ptr76, align 8, !dbg !34
  %s.ptr78 = inttoptr i64 %payload77 to ptr, !dbg !35
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 4, !dbg !35
  %typ80 = load i64, ptr %field79, align 8, !dbg !35
  %ret.ptr81 = inttoptr i64 %typ80 to ptr, !dbg !35
  ret ptr %ret.ptr81, !dbg !35

match.next74:                                     ; preds = %match.next64
  %match.cmp83 = icmp eq i64 %tag, 9, !dbg !35
  br i1 %match.cmp83, label %match.arm82, label %match.next84, !dbg !35

match.arm82:                                      ; preds = %match.next74
  %subj.ptr285 = inttoptr i64 %v.i64 to ptr, !dbg !35
  %pay.ptr86 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr285, i32 0, i32 1, !dbg !35
  %payload87 = load i64, ptr %pay.ptr86, align 8, !dbg !35
  %s.ptr88 = inttoptr i64 %payload87 to ptr, !dbg !36
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 3, !dbg !36
  %typ90 = load i64, ptr %field89, align 8, !dbg !36
  %ret.ptr91 = inttoptr i64 %typ90 to ptr, !dbg !36
  ret ptr %ret.ptr91, !dbg !36

match.next84:                                     ; preds = %match.next74
  %match.cmp93 = icmp eq i64 %tag, 10, !dbg !36
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !36

match.arm92:                                      ; preds = %match.next84
  %subj.ptr295 = inttoptr i64 %v.i64 to ptr, !dbg !36
  %pay.ptr96 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr295, i32 0, i32 1, !dbg !36
  %payload97 = load i64, ptr %pay.ptr96, align 8, !dbg !36
  %s.ptr98 = inttoptr i64 %payload97 to ptr, !dbg !37
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 3, !dbg !37
  %typ100 = load i64, ptr %field99, align 8, !dbg !37
  %ret.ptr101 = inttoptr i64 %typ100 to ptr, !dbg !37
  ret ptr %ret.ptr101, !dbg !37

match.next94:                                     ; preds = %match.next84
  %match.cmp103 = icmp eq i64 %tag, 11, !dbg !37
  br i1 %match.cmp103, label %match.arm102, label %match.next104, !dbg !37

match.arm102:                                     ; preds = %match.next94
  %subj.ptr2105 = inttoptr i64 %v.i64 to ptr, !dbg !37
  %pay.ptr106 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2105, i32 0, i32 1, !dbg !37
  %payload107 = load i64, ptr %pay.ptr106, align 8, !dbg !37
  %s.ptr108 = inttoptr i64 %payload107 to ptr, !dbg !38
  %field109 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !38
  %typ110 = load i64, ptr %field109, align 8, !dbg !38
  %ret.ptr111 = inttoptr i64 %typ110 to ptr, !dbg !38
  ret ptr %ret.ptr111, !dbg !38

match.next104:                                    ; preds = %match.next94
  %match.cmp113 = icmp eq i64 %tag, 12, !dbg !38
  br i1 %match.cmp113, label %match.arm112, label %match.next114, !dbg !38

match.arm112:                                     ; preds = %match.next104
  %subj.ptr2115 = inttoptr i64 %v.i64 to ptr, !dbg !38
  %pay.ptr116 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2115, i32 0, i32 1, !dbg !38
  %payload117 = load i64, ptr %pay.ptr116, align 8, !dbg !38
  %s.ptr118 = inttoptr i64 %payload117 to ptr, !dbg !39
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 4, !dbg !39
  %typ120 = load i64, ptr %field119, align 8, !dbg !39
  %ret.ptr121 = inttoptr i64 %typ120 to ptr, !dbg !39
  ret ptr %ret.ptr121, !dbg !39

match.next114:                                    ; preds = %match.next104
  %match.cmp123 = icmp eq i64 %tag, 13, !dbg !39
  br i1 %match.cmp123, label %match.arm122, label %match.next124, !dbg !39

match.arm122:                                     ; preds = %match.next114
  %subj.ptr2125 = inttoptr i64 %v.i64 to ptr, !dbg !39
  %pay.ptr126 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2125, i32 0, i32 1, !dbg !39
  %payload127 = load i64, ptr %pay.ptr126, align 8, !dbg !39
  %s.ptr128 = inttoptr i64 %payload127 to ptr, !dbg !40
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 3, !dbg !40
  %typ130 = load i64, ptr %field129, align 8, !dbg !40
  %ret.ptr131 = inttoptr i64 %typ130 to ptr, !dbg !40
  ret ptr %ret.ptr131, !dbg !40

match.next124:                                    ; preds = %match.next114
  %match.cmp133 = icmp eq i64 %tag, 14, !dbg !40
  br i1 %match.cmp133, label %match.arm132, label %match.next134, !dbg !40

match.arm132:                                     ; preds = %match.next124
  %subj.ptr2135 = inttoptr i64 %v.i64 to ptr, !dbg !40
  %pay.ptr136 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2135, i32 0, i32 1, !dbg !40
  %payload137 = load i64, ptr %pay.ptr136, align 8, !dbg !40
  %s.ptr138 = inttoptr i64 %payload137 to ptr, !dbg !41
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 3, !dbg !41
  %typ140 = load i64, ptr %field139, align 8, !dbg !41
  %ret.ptr141 = inttoptr i64 %typ140 to ptr, !dbg !41
  ret ptr %ret.ptr141, !dbg !41

match.next134:                                    ; preds = %match.next124
  %match.cmp143 = icmp eq i64 %tag, 15, !dbg !41
  br i1 %match.cmp143, label %match.arm142, label %match.end, !dbg !41

match.arm142:                                     ; preds = %match.next134
  %subj.ptr2144 = inttoptr i64 %v.i64 to ptr, !dbg !41
  %pay.ptr145 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2144, i32 0, i32 1, !dbg !41
  %payload146 = load i64, ptr %pay.ptr145, align 8, !dbg !41
  %s.ptr147 = inttoptr i64 %payload146 to ptr, !dbg !26
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 5, !dbg !26
  %typ149 = load i64, ptr %field148, align 8, !dbg !26
  %ret.ptr150 = inttoptr i64 %typ149 to ptr, !dbg !26
  ret ptr %ret.ptr150, !dbg !26
}

define i64 @hir_expr_pos(ptr %0) !dbg !42 {
entry:
  %e = alloca ptr, align 8, !dbg !26
  store ptr %0, ptr %e, align 8, !dbg !26
  %e1 = load ptr, ptr %e, align 8, !dbg !26
  %v.i64 = ptrtoint ptr %e1 to i64, !dbg !26
  %match.res = alloca i64, align 8, !dbg !26
  store i64 0, ptr %match.res, align 8, !dbg !26
  %is.null = icmp eq i64 %v.i64, 0, !dbg !26
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !26

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !26
  %tag.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !26
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !26
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !26
  br label %tag.done, !dbg !26

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !26
  br label %tag.done, !dbg !26

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !26
  %match.cmp = icmp eq i64 %tag, 0, !dbg !26
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !26

match.end:                                        ; preds = %match.next121
  %match.val = load i64, ptr %match.res, align 8, !dbg !43
  ret i64 %match.val, !dbg !43

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !26
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !26
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !44
  %pos = load i64, ptr %field, align 8, !dbg !44
  ret i64 %pos, !dbg !44

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !44
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !44

match.arm2:                                       ; preds = %match.next
  %subj.ptr25 = inttoptr i64 %v.i64 to ptr, !dbg !44
  %pay.ptr6 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr25, i32 0, i32 1, !dbg !44
  %payload7 = load i64, ptr %pay.ptr6, align 8, !dbg !44
  %s.ptr8 = inttoptr i64 %payload7 to ptr, !dbg !45
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !45
  %pos10 = load i64, ptr %field9, align 8, !dbg !45
  ret i64 %pos10, !dbg !45

match.next4:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 2, !dbg !45
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !45

match.arm11:                                      ; preds = %match.next4
  %subj.ptr214 = inttoptr i64 %v.i64 to ptr, !dbg !45
  %pay.ptr15 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr214, i32 0, i32 1, !dbg !45
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !45
  %s.ptr17 = inttoptr i64 %payload16 to ptr, !dbg !46
  %field18 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !46
  %pos19 = load i64, ptr %field18, align 8, !dbg !46
  ret i64 %pos19, !dbg !46

match.next13:                                     ; preds = %match.next4
  %match.cmp21 = icmp eq i64 %tag, 3, !dbg !46
  br i1 %match.cmp21, label %match.arm20, label %match.next22, !dbg !46

match.arm20:                                      ; preds = %match.next13
  %subj.ptr223 = inttoptr i64 %v.i64 to ptr, !dbg !46
  %pay.ptr24 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr223, i32 0, i32 1, !dbg !46
  %payload25 = load i64, ptr %pay.ptr24, align 8, !dbg !46
  %s.ptr26 = inttoptr i64 %payload25 to ptr, !dbg !47
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !47
  %pos28 = load i64, ptr %field27, align 8, !dbg !47
  ret i64 %pos28, !dbg !47

match.next22:                                     ; preds = %match.next13
  %match.cmp30 = icmp eq i64 %tag, 4, !dbg !47
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !47

match.arm29:                                      ; preds = %match.next22
  %subj.ptr232 = inttoptr i64 %v.i64 to ptr, !dbg !47
  %pay.ptr33 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr232, i32 0, i32 1, !dbg !47
  %payload34 = load i64, ptr %pay.ptr33, align 8, !dbg !47
  %s.ptr35 = inttoptr i64 %payload34 to ptr, !dbg !48
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !48
  %pos37 = load i64, ptr %field36, align 8, !dbg !48
  ret i64 %pos37, !dbg !48

match.next31:                                     ; preds = %match.next22
  %match.cmp39 = icmp eq i64 %tag, 5, !dbg !48
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !48

match.arm38:                                      ; preds = %match.next31
  %subj.ptr241 = inttoptr i64 %v.i64 to ptr, !dbg !48
  %pay.ptr42 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr241, i32 0, i32 1, !dbg !48
  %payload43 = load i64, ptr %pay.ptr42, align 8, !dbg !48
  %s.ptr44 = inttoptr i64 %payload43 to ptr, !dbg !49
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !49
  %pos46 = load i64, ptr %field45, align 8, !dbg !49
  ret i64 %pos46, !dbg !49

match.next40:                                     ; preds = %match.next31
  %match.cmp48 = icmp eq i64 %tag, 6, !dbg !49
  br i1 %match.cmp48, label %match.arm47, label %match.next49, !dbg !49

match.arm47:                                      ; preds = %match.next40
  %subj.ptr250 = inttoptr i64 %v.i64 to ptr, !dbg !49
  %pay.ptr51 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr250, i32 0, i32 1, !dbg !49
  %payload52 = load i64, ptr %pay.ptr51, align 8, !dbg !49
  %s.ptr53 = inttoptr i64 %payload52 to ptr, !dbg !50
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !50
  %pos55 = load i64, ptr %field54, align 8, !dbg !50
  ret i64 %pos55, !dbg !50

match.next49:                                     ; preds = %match.next40
  %match.cmp57 = icmp eq i64 %tag, 7, !dbg !50
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !50

match.arm56:                                      ; preds = %match.next49
  %subj.ptr259 = inttoptr i64 %v.i64 to ptr, !dbg !50
  %pay.ptr60 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr259, i32 0, i32 1, !dbg !50
  %payload61 = load i64, ptr %pay.ptr60, align 8, !dbg !50
  %s.ptr62 = inttoptr i64 %payload61 to ptr, !dbg !51
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 1, !dbg !51
  %pos64 = load i64, ptr %field63, align 8, !dbg !51
  ret i64 %pos64, !dbg !51

match.next58:                                     ; preds = %match.next49
  %match.cmp66 = icmp eq i64 %tag, 8, !dbg !51
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !51

match.arm65:                                      ; preds = %match.next58
  %subj.ptr268 = inttoptr i64 %v.i64 to ptr, !dbg !51
  %pay.ptr69 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr268, i32 0, i32 1, !dbg !51
  %payload70 = load i64, ptr %pay.ptr69, align 8, !dbg !51
  %s.ptr71 = inttoptr i64 %payload70 to ptr, !dbg !52
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 3, !dbg !52
  %pos73 = load i64, ptr %field72, align 8, !dbg !52
  ret i64 %pos73, !dbg !52

match.next67:                                     ; preds = %match.next58
  %match.cmp75 = icmp eq i64 %tag, 9, !dbg !52
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !52

match.arm74:                                      ; preds = %match.next67
  %subj.ptr277 = inttoptr i64 %v.i64 to ptr, !dbg !52
  %pay.ptr78 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr277, i32 0, i32 1, !dbg !52
  %payload79 = load i64, ptr %pay.ptr78, align 8, !dbg !52
  %s.ptr80 = inttoptr i64 %payload79 to ptr, !dbg !53
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 2, !dbg !53
  %pos82 = load i64, ptr %field81, align 8, !dbg !53
  ret i64 %pos82, !dbg !53

match.next76:                                     ; preds = %match.next67
  %match.cmp84 = icmp eq i64 %tag, 10, !dbg !53
  br i1 %match.cmp84, label %match.arm83, label %match.next85, !dbg !53

match.arm83:                                      ; preds = %match.next76
  %subj.ptr286 = inttoptr i64 %v.i64 to ptr, !dbg !53
  %pay.ptr87 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr286, i32 0, i32 1, !dbg !53
  %payload88 = load i64, ptr %pay.ptr87, align 8, !dbg !53
  %s.ptr89 = inttoptr i64 %payload88 to ptr, !dbg !54
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 1, !dbg !54
  %pos91 = load i64, ptr %field90, align 8, !dbg !54
  ret i64 %pos91, !dbg !54

match.next85:                                     ; preds = %match.next76
  %match.cmp93 = icmp eq i64 %tag, 11, !dbg !54
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !54

match.arm92:                                      ; preds = %match.next85
  %subj.ptr295 = inttoptr i64 %v.i64 to ptr, !dbg !54
  %pay.ptr96 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr295, i32 0, i32 1, !dbg !54
  %payload97 = load i64, ptr %pay.ptr96, align 8, !dbg !54
  %s.ptr98 = inttoptr i64 %payload97 to ptr, !dbg !55
  %field99 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 0, !dbg !55
  %pos100 = load i64, ptr %field99, align 8, !dbg !55
  ret i64 %pos100, !dbg !55

match.next94:                                     ; preds = %match.next85
  %match.cmp102 = icmp eq i64 %tag, 12, !dbg !55
  br i1 %match.cmp102, label %match.arm101, label %match.next103, !dbg !55

match.arm101:                                     ; preds = %match.next94
  %subj.ptr2104 = inttoptr i64 %v.i64 to ptr, !dbg !55
  %pay.ptr105 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2104, i32 0, i32 1, !dbg !55
  %payload106 = load i64, ptr %pay.ptr105, align 8, !dbg !55
  %s.ptr107 = inttoptr i64 %payload106 to ptr, !dbg !56
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 0, !dbg !56
  %pos109 = load i64, ptr %field108, align 8, !dbg !56
  ret i64 %pos109, !dbg !56

match.next103:                                    ; preds = %match.next94
  %match.cmp111 = icmp eq i64 %tag, 13, !dbg !56
  br i1 %match.cmp111, label %match.arm110, label %match.next112, !dbg !56

match.arm110:                                     ; preds = %match.next103
  %subj.ptr2113 = inttoptr i64 %v.i64 to ptr, !dbg !56
  %pay.ptr114 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2113, i32 0, i32 1, !dbg !56
  %payload115 = load i64, ptr %pay.ptr114, align 8, !dbg !56
  %s.ptr116 = inttoptr i64 %payload115 to ptr, !dbg !57
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 0, !dbg !57
  %pos118 = load i64, ptr %field117, align 8, !dbg !57
  ret i64 %pos118, !dbg !57

match.next112:                                    ; preds = %match.next103
  %match.cmp120 = icmp eq i64 %tag, 14, !dbg !57
  br i1 %match.cmp120, label %match.arm119, label %match.next121, !dbg !57

match.arm119:                                     ; preds = %match.next112
  %subj.ptr2122 = inttoptr i64 %v.i64 to ptr, !dbg !57
  %pay.ptr123 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2122, i32 0, i32 1, !dbg !57
  %payload124 = load i64, ptr %pay.ptr123, align 8, !dbg !57
  %s.ptr125 = inttoptr i64 %payload124 to ptr, !dbg !58
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 0, !dbg !58
  %pos127 = load i64, ptr %field126, align 8, !dbg !58
  ret i64 %pos127, !dbg !58

match.next121:                                    ; preds = %match.next112
  %match.cmp129 = icmp eq i64 %tag, 15, !dbg !58
  br i1 %match.cmp129, label %match.arm128, label %match.end, !dbg !58

match.arm128:                                     ; preds = %match.next121
  %subj.ptr2130 = inttoptr i64 %v.i64 to ptr, !dbg !58
  %pay.ptr131 = getelementptr inbounds nuw %enum.HirExpr, ptr %subj.ptr2130, i32 0, i32 1, !dbg !58
  %payload132 = load i64, ptr %pay.ptr131, align 8, !dbg !58
  %s.ptr133 = inttoptr i64 %payload132 to ptr, !dbg !43
  %field134 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr133, i32 0, i32 0, !dbg !43
  %pos135 = load i64, ptr %field134, align 8, !dbg !43
  ret i64 %pos135, !dbg !43
}

define i64 @hir_pattern_pos(ptr %0) !dbg !59 {
entry:
  %p = alloca ptr, align 8, !dbg !43
  store ptr %0, ptr %p, align 8, !dbg !43
  %p1 = load ptr, ptr %p, align 8, !dbg !43
  %v.i64 = ptrtoint ptr %p1 to i64, !dbg !43
  %match.res = alloca i64, align 8, !dbg !43
  store i64 0, ptr %match.res, align 8, !dbg !43
  %is.null = icmp eq i64 %v.i64, 0, !dbg !43
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !43

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !43
  %tag.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %subj.ptr, i32 0, i32 0, !dbg !43
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !43
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !43
  br label %tag.done, !dbg !43

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !43
  br label %tag.done, !dbg !43

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !43
  %match.cmp = icmp eq i64 %tag, 0, !dbg !43
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !43

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !60
  ret i64 %match.val, !dbg !60

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !43
  %pay.ptr = getelementptr inbounds nuw %enum.HirPattern, ptr %subj.ptr2, i32 0, i32 1, !dbg !43
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !43
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !61
  %pos = load i64, ptr %field, align 8, !dbg !61
  ret i64 %pos, !dbg !61

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !61
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !61

match.arm2:                                       ; preds = %match.next
  %subj.ptr25 = inttoptr i64 %v.i64 to ptr, !dbg !61
  %pay.ptr6 = getelementptr inbounds nuw %enum.HirPattern, ptr %subj.ptr25, i32 0, i32 1, !dbg !61
  %payload7 = load i64, ptr %pay.ptr6, align 8, !dbg !61
  %s.ptr8 = inttoptr i64 %payload7 to ptr, !dbg !62
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !62
  %pos10 = load i64, ptr %field9, align 8, !dbg !62
  ret i64 %pos10, !dbg !62

match.next4:                                      ; preds = %match.next
  %match.cmp12 = icmp eq i64 %tag, 2, !dbg !62
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !62

match.arm11:                                      ; preds = %match.next4
  %subj.ptr214 = inttoptr i64 %v.i64 to ptr, !dbg !62
  %pay.ptr15 = getelementptr inbounds nuw %enum.HirPattern, ptr %subj.ptr214, i32 0, i32 1, !dbg !62
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !62
  %s.ptr17 = inttoptr i64 %payload16 to ptr, !dbg !63
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr17, i32 0, i32 1, !dbg !63
  %pos19 = load i64, ptr %field18, align 8, !dbg !63
  ret i64 %pos19, !dbg !63

match.next13:                                     ; preds = %match.next4
  %match.cmp21 = icmp eq i64 %tag, 3, !dbg !63
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !63

match.arm20:                                      ; preds = %match.next13
  %subj.ptr222 = inttoptr i64 %v.i64 to ptr, !dbg !63
  %pay.ptr23 = getelementptr inbounds nuw %enum.HirPattern, ptr %subj.ptr222, i32 0, i32 1, !dbg !63
  %payload24 = load i64, ptr %pay.ptr23, align 8, !dbg !63
  %s.ptr25 = inttoptr i64 %payload24 to ptr, !dbg !60
  %field26 = getelementptr inbounds nuw { i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !60
  %pos27 = load i64, ptr %field26, align 8, !dbg !60
  ret i64 %pos27, !dbg !60
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/hir.vl", directory: ".")
!2 = distinct !DISubprogram(name: "hir_int_lit", linkageName: "hir_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 425, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "hir_float_lit", linkageName: "hir_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 429, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "hir_bool_lit", linkageName: "hir_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !9)
!9 = !{!10}
!10 = !DILocalVariable(name: "typ", scope: !8, file: !1, line: 433, type: !11)
!11 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!12 = !DILocation(line: 433, column: 5, scope: !8)
!13 = !DILocation(line: 433, scope: !8)
!14 = !DILocation(line: 434, column: 5, scope: !8)
!15 = distinct !DISubprogram(name: "hir_string_lit", linkageName: "hir_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !16)
!16 = !{!17}
!17 = !DILocalVariable(name: "typ", scope: !15, file: !1, line: 438, type: !11)
!18 = !DILocation(line: 438, column: 5, scope: !15)
!19 = !DILocation(line: 438, scope: !15)
!20 = !DILocation(line: 439, column: 5, scope: !15)
!21 = distinct !DISubprogram(name: "hir_ident", linkageName: "hir_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 443, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "hir_block_empty", linkageName: "hir_block_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = !DILocation(line: 447, column: 5, scope: !23)
!25 = distinct !DISubprogram(name: "hir_expr_type", linkageName: "hir_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 472, column: 33, scope: !25)
!27 = !DILocation(line: 457, column: 31, scope: !25)
!28 = !DILocation(line: 458, column: 32, scope: !25)
!29 = !DILocation(line: 459, column: 34, scope: !25)
!30 = !DILocation(line: 460, column: 35, scope: !25)
!31 = !DILocation(line: 461, column: 33, scope: !25)
!32 = !DILocation(line: 462, column: 32, scope: !25)
!33 = !DILocation(line: 463, column: 31, scope: !25)
!34 = !DILocation(line: 464, column: 30, scope: !25)
!35 = !DILocation(line: 465, column: 37, scope: !25)
!36 = !DILocation(line: 466, column: 31, scope: !25)
!37 = !DILocation(line: 467, column: 35, scope: !25)
!38 = !DILocation(line: 468, column: 34, scope: !25)
!39 = !DILocation(line: 469, column: 28, scope: !25)
!40 = !DILocation(line: 470, column: 31, scope: !25)
!41 = !DILocation(line: 471, column: 31, scope: !25)
!42 = distinct !DISubprogram(name: "hir_expr_pos", linkageName: "hir_expr_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 494, column: 33, scope: !42)
!44 = !DILocation(line: 479, column: 31, scope: !42)
!45 = !DILocation(line: 480, column: 32, scope: !42)
!46 = !DILocation(line: 481, column: 34, scope: !42)
!47 = !DILocation(line: 482, column: 35, scope: !42)
!48 = !DILocation(line: 483, column: 33, scope: !42)
!49 = !DILocation(line: 484, column: 32, scope: !42)
!50 = !DILocation(line: 485, column: 31, scope: !42)
!51 = !DILocation(line: 486, column: 30, scope: !42)
!52 = !DILocation(line: 487, column: 37, scope: !42)
!53 = !DILocation(line: 488, column: 31, scope: !42)
!54 = !DILocation(line: 489, column: 35, scope: !42)
!55 = !DILocation(line: 490, column: 34, scope: !42)
!56 = !DILocation(line: 491, column: 28, scope: !42)
!57 = !DILocation(line: 492, column: 31, scope: !42)
!58 = !DILocation(line: 493, column: 31, scope: !42)
!59 = distinct !DISubprogram(name: "hir_pattern_pos", linkageName: "hir_pattern_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 504, column: 37, scope: !59)
!61 = !DILocation(line: 501, column: 34, scope: !59)
!62 = !DILocation(line: 502, column: 36, scope: !59)
!63 = !DILocation(line: 503, column: 36, scope: !59)
