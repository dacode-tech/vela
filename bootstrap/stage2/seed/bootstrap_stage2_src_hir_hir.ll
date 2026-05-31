; ModuleID = 'bootstrap/stage2/src/hir/hir.vl'
source_filename = "bootstrap/stage2/src/hir/hir.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>

define i64 @HirFile.__field_get_filename(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %filename = load i64, ptr %f.ptr, align 8
  ret i64 %filename
}

define i64 @HirFile.__field_set_filename(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFile.__field_get_decls(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %decls = load i64, ptr %f.ptr, align 8
  ret i64 %decls
}

define i64 @HirFile.__field_set_decls(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirDecl.Fn() {
entry:
  ret i64 0
}

define i64 @HirDecl.Struct() {
entry:
  ret i64 1
}

define i64 @HirDecl.Enum() {
entry:
  ret i64 2
}

define i64 @HirDecl.Impl() {
entry:
  ret i64 3
}

define i64 @HirDecl.Trait() {
entry:
  ret i64 4
}

define i64 @FnHirDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FnHirDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @FnHirDecl.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FnHirDecl.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @FnHirDecl.__field_set_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_ret_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @FnHirDecl.__field_set_ret_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @FnHirDecl.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_is_pub(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @FnHirDecl.__field_set_is_pub(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_is_async(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %is_async = load i64, ptr %f.ptr, align 8
  ret i64 %is_async
}

define i64 @FnHirDecl.__field_set_is_async(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FnHirDecl.__field_get_frame_struct_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %frame_struct_name = load i64, ptr %f.ptr, align 8
  ret i64 %frame_struct_name
}

define i64 @FnHirDecl.__field_set_frame_struct_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirParam.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirParam.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirParam.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @HirParam.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirParam.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirParam.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirParam.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @HirParam.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructHirDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @StructHirDecl.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_fields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructHirDecl.__field_set_fields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_methods(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @StructHirDecl.__field_set_methods(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructHirDecl.__field_get_is_pub(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @StructHirDecl.__field_set_is_pub(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirFieldDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldDecl.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirFieldDecl.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldDecl.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @HirFieldDecl.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumHirDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @EnumHirDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumHirDecl.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @EnumHirDecl.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumHirDecl.__field_get_variants(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %variants = load i64, ptr %f.ptr, align 8
  ret i64 %variants
}

define i64 @EnumHirDecl.__field_set_variants(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumHirDecl.__field_get_is_pub(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @EnumHirDecl.__field_set_is_pub(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirVariantDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirVariantDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirVariantDecl.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirVariantDecl.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirVariantDecl.__field_get_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %types = load i64, ptr %f.ptr, align 8
  ret i64 %types
}

define i64 @HirVariantDecl.__field_set_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplHirDecl.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ImplHirDecl.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplHirDecl.__field_get_trait_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %trait_name = load i64, ptr %f.ptr, align 8
  ret i64 %trait_name
}

define i64 @ImplHirDecl.__field_set_trait_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplHirDecl.__field_get_type_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %type_name = load i64, ptr %f.ptr, align 8
  ret i64 %type_name
}

define i64 @ImplHirDecl.__field_set_type_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ImplHirDecl.__field_get_methods(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @ImplHirDecl.__field_set_methods(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitHirDecl.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TraitHirDecl.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitHirDecl.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @TraitHirDecl.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitHirDecl.__field_get_methods(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @TraitHirDecl.__field_set_methods(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitHirDecl.__field_get_is_pub(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_pub = load i64, ptr %f.ptr, align 8
  ret i64 %is_pub
}

define i64 @TraitHirDecl.__field_set_is_pub(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BlockHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BlockHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BlockHirExpr.__field_get_stmts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %stmts = load i64, ptr %f.ptr, align 8
  ret i64 %stmts
}

define i64 @BlockHirExpr.__field_set_stmts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BlockHirExpr.__field_get_result(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %result = load i64, ptr %f.ptr, align 8
  ret i64 %result
}

define i64 @BlockHirExpr.__field_set_result(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BlockHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @BlockHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirStmt.Expr() {
entry:
  ret i64 0
}

define i64 @HirStmt.VarDecl() {
entry:
  ret i64 1
}

define i64 @HirStmt.ConstDecl() {
entry:
  ret i64 2
}

define i64 @HirStmt.Assign() {
entry:
  ret i64 3
}

define i64 @HirStmt.Return() {
entry:
  ret i64 4
}

define i64 @HirStmt.Loop() {
entry:
  ret i64 5
}

define i64 @HirStmt.Break() {
entry:
  ret i64 6
}

define i64 @HirStmt.Continue() {
entry:
  ret i64 7
}

define i64 @HirStmt.Defer() {
entry:
  ret i64 8
}

define i64 @HirStmt.Errdefer() {
entry:
  ret i64 9
}

define i64 @HirStmt.AwaitPoint() {
entry:
  ret i64 10
}

define i64 @HirStmt.Suspend() {
entry:
  ret i64 11
}

define i64 @HirStmt.Resume() {
entry:
  ret i64 12
}

define i64 @HirStmt.EntrySwitch() {
entry:
  ret i64 13
}

define i64 @ExprHirStmt.__field_get_expr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %expr = load i64, ptr %f.ptr, align 8
  ret i64 %expr
}

define i64 @ExprHirStmt.__field_set_expr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @VarDeclHirStmt.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @VarDeclHirStmt.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @VarDeclHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @VarDeclHirStmt.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VarDeclHirStmt.__field_get_init(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %init = load i64, ptr %f.ptr, align 8
  ret i64 %init
}

define i64 @VarDeclHirStmt.__field_set_init(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @ConstDeclHirStmt.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @ConstDeclHirStmt.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ConstDeclHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @ConstDeclHirStmt.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ConstDeclHirStmt.__field_get_init(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %init = load i64, ptr %f.ptr, align 8
  ret i64 %init
}

define i64 @ConstDeclHirStmt.__field_set_init(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignHirStmt.__field_get_target(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %target = load i64, ptr %f.ptr, align 8
  ret i64 %target
}

define i64 @AssignHirStmt.__field_set_target(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @AssignHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AssignHirStmt.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @AssignHirStmt.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ReturnHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ReturnHirStmt.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @ReturnHirStmt.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LoopHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @LoopHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LoopHirStmt.__field_get_cond(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %cond = load i64, ptr %f.ptr, align 8
  ret i64 %cond
}

define i64 @LoopHirStmt.__field_set_cond(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LoopHirStmt.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @LoopHirStmt.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BreakHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BreakHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ContinueHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ContinueHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DeferHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @DeferHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DeferHirStmt.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @DeferHirStmt.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ErrdeferHirStmt.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ErrdeferHirStmt.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ErrdeferHirStmt.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @ErrdeferHirStmt.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirAwaitPoint.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_site_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %site_index = load i64, ptr %f.ptr, align 8
  ret i64 %site_index
}

define i64 @HirAwaitPoint.__field_set_site_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_inner_pollable_field(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %inner_pollable_field = load i64, ptr %f.ptr, align 8
  ret i64 %inner_pollable_field
}

define i64 @HirAwaitPoint.__field_set_inner_pollable_field(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_inner_poll_fn(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %inner_poll_fn = load i64, ptr %f.ptr, align 8
  ret i64 %inner_poll_fn
}

define i64 @HirAwaitPoint.__field_set_inner_poll_fn(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirAwaitPoint.__field_get_resume_block_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %resume_block_id = load i64, ptr %f.ptr, align 8
  ret i64 %resume_block_id
}

define i64 @HirAwaitPoint.__field_set_resume_block_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirSuspend.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirSuspend.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirSuspend.__field_get_resume_point(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %resume_point = load i64, ptr %f.ptr, align 8
  ret i64 %resume_point
}

define i64 @HirSuspend.__field_set_resume_point(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirResume.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirResume.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirResume.__field_get_resume_point(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %resume_point = load i64, ptr %f.ptr, align 8
  ret i64 %resume_point
}

define i64 @HirResume.__field_set_resume_point(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirEntrySwitch.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirEntrySwitch.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirEntrySwitch.__field_get_cases(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %cases = load i64, ptr %f.ptr, align 8
  ret i64 %cases
}

define i64 @HirEntrySwitch.__field_set_cases(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirEntrySwitch.__field_get_blocks(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %blocks = load i64, ptr %f.ptr, align 8
  ret i64 %blocks
}

define i64 @HirEntrySwitch.__field_set_blocks(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirExpr.Ident() {
entry:
  ret i64 0
}

define i64 @HirExpr.IntLit() {
entry:
  ret i64 1
}

define i64 @HirExpr.FloatLit() {
entry:
  ret i64 2
}

define i64 @HirExpr.StringLit() {
entry:
  ret i64 3
}

define i64 @HirExpr.BoolLit() {
entry:
  ret i64 4
}

define i64 @HirExpr.Binary() {
entry:
  ret i64 5
}

define i64 @HirExpr.Unary() {
entry:
  ret i64 6
}

define i64 @HirExpr.Call() {
entry:
  ret i64 7
}

define i64 @HirExpr.FieldAccess() {
entry:
  ret i64 8
}

define i64 @HirExpr.Index() {
entry:
  ret i64 9
}

define i64 @HirExpr.StructLit() {
entry:
  ret i64 10
}

define i64 @HirExpr.ArrayLit() {
entry:
  ret i64 11
}

define i64 @HirExpr.If() {
entry:
  ret i64 12
}

define i64 @HirExpr.Match() {
entry:
  ret i64 13
}

define i64 @HirExpr.Block() {
entry:
  ret i64 14
}

define i64 @HirExpr.Closure() {
entry:
  ret i64 15
}

define i64 @IdentHirExpr.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @IdentHirExpr.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirExpr.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @IdentHirExpr.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IdentHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @IdentHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IntLitHirExpr.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @IntLitHirExpr.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IntLitHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IntLitHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IntLitHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @IntLitHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FloatLitHirExpr.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @FloatLitHirExpr.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FloatLitHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FloatLitHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FloatLitHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @FloatLitHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitHirExpr.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @StringLitHirExpr.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @StringLitHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StringLitHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @StringLitHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoolLitHirExpr.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @BoolLitHirExpr.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoolLitHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BoolLitHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BoolLitHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @BoolLitHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_left(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %left = load i64, ptr %f.ptr, align 8
  ret i64 %left
}

define i64 @BinaryHirExpr.__field_set_left(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @BinaryHirExpr.__field_set_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @BinaryHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_right(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %right = load i64, ptr %f.ptr, align 8
  ret i64 %right
}

define i64 @BinaryHirExpr.__field_set_right(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BinaryHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @BinaryHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryHirExpr.__field_get_op(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %op = load i64, ptr %f.ptr, align 8
  ret i64 %op
}

define i64 @UnaryHirExpr.__field_set_op(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @UnaryHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryHirExpr.__field_get_operand(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %operand = load i64, ptr %f.ptr, align 8
  ret i64 %operand
}

define i64 @UnaryHirExpr.__field_set_operand(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @UnaryHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @UnaryHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallHirExpr.__field_get_func(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %func = load i64, ptr %f.ptr, align 8
  ret i64 %func
}

define i64 @CallHirExpr.__field_set_func(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @CallHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallHirExpr.__field_get_args(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @CallHirExpr.__field_set_args(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CallHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @CallHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_object(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %object = load i64, ptr %f.ptr, align 8
  ret i64 %object
}

define i64 @FieldAccessHirExpr.__field_set_object(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_field_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @FieldAccessHirExpr.__field_set_field_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_field_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %field_index = load i64, ptr %f.ptr, align 8
  ret i64 %field_index
}

define i64 @FieldAccessHirExpr.__field_set_field_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @FieldAccessHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldAccessHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @FieldAccessHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexHirExpr.__field_get_object(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %object = load i64, ptr %f.ptr, align 8
  ret i64 %object
}

define i64 @IndexHirExpr.__field_set_object(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexHirExpr.__field_get_index(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %index = load i64, ptr %f.ptr, align 8
  ret i64 %index
}

define i64 @IndexHirExpr.__field_set_index(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IndexHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IndexHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @IndexHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitHirExpr.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructLitHirExpr.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @StructLitHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitHirExpr.__field_get_fields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructLitHirExpr.__field_set_fields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructLitHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @StructLitHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldInit.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirFieldInit.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldInit.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirFieldInit.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirFieldInit.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @HirFieldInit.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ArrayLitHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitHirExpr.__field_get_elems(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %elems = load i64, ptr %f.ptr, align 8
  ret i64 %elems
}

define i64 @ArrayLitHirExpr.__field_set_elems(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayLitHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @ArrayLitHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IfHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_cond(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %cond = load i64, ptr %f.ptr, align 8
  ret i64 %cond
}

define i64 @IfHirExpr.__field_set_cond(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_then_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %then_block = load i64, ptr %f.ptr, align 8
  ret i64 %then_block
}

define i64 @IfHirExpr.__field_set_then_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_else_branch(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %else_branch = load i64, ptr %f.ptr, align 8
  ret i64 %else_branch
}

define i64 @IfHirExpr.__field_set_else_branch(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IfHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @IfHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @MatchHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchHirExpr.__field_get_subject(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %subject = load i64, ptr %f.ptr, align 8
  ret i64 %subject
}

define i64 @MatchHirExpr.__field_set_subject(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchHirExpr.__field_get_arms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %arms = load i64, ptr %f.ptr, align 8
  ret i64 %arms
}

define i64 @MatchHirExpr.__field_set_arms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MatchHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @MatchHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirMatchArm.__field_get_pattern(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pattern = load i64, ptr %f.ptr, align 8
  ret i64 %pattern
}

define i64 @HirMatchArm.__field_set_pattern(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirMatchArm.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @HirMatchArm.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirMatchArm.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @HirMatchArm.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @ClosureHirExpr.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @ClosureHirExpr.__field_set_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_ret_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %ret_type = load i64, ptr %f.ptr, align 8
  ret i64 %ret_type
}

define i64 @ClosureHirExpr.__field_set_ret_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_body(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %body = load i64, ptr %f.ptr, align 8
  ret i64 %body
}

define i64 @ClosureHirExpr.__field_set_body(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_captures(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %captures = load i64, ptr %f.ptr, align 8
  ret i64 %captures
}

define i64 @ClosureHirExpr.__field_set_captures(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ClosureHirExpr.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @ClosureHirExpr.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirCapture.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @HirCapture.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirCapture.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @HirCapture.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirCapture.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @HirCapture.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirCapture.__field_get_by_ref(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %by_ref = load i64, ptr %f.ptr, align 8
  ret i64 %by_ref
}

define i64 @HirCapture.__field_set_by_ref(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @HirPattern.Ident() {
entry:
  ret i64 0
}

define i64 @HirPattern.Variant() {
entry:
  ret i64 1
}

define i64 @HirPattern.Literal() {
entry:
  ret i64 2
}

define i64 @HirPattern.Wildcard() {
entry:
  ret i64 3
}

define i64 @IdentHirPattern.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @IdentHirPattern.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirPattern.__field_get_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %id = load i64, ptr %f.ptr, align 8
  ret i64 %id
}

define i64 @IdentHirPattern.__field_set_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @IdentHirPattern.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @IdentHirPattern.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantHirPattern.__field_get_enum_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %enum_name = load i64, ptr %f.ptr, align 8
  ret i64 %enum_name
}

define i64 @VariantHirPattern.__field_set_enum_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantHirPattern.__field_get_variant_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %variant_name = load i64, ptr %f.ptr, align 8
  ret i64 %variant_name
}

define i64 @VariantHirPattern.__field_set_variant_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantHirPattern.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @VariantHirPattern.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantHirPattern.__field_get_inner(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %inner = load i64, ptr %f.ptr, align 8
  ret i64 %inner
}

define i64 @VariantHirPattern.__field_set_inner(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LiteralHirPattern.__field_get_expr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %expr = load i64, ptr %f.ptr, align 8
  ret i64 %expr
}

define i64 @LiteralHirPattern.__field_set_expr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @LiteralHirPattern.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @LiteralHirPattern.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @WildcardHirPattern.__field_get_pos(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %pos = load i64, ptr %f.ptr, align 8
  ret i64 %pos
}

define i64 @WildcardHirPattern.__field_set_pos(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @hir_int_lit(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %value = alloca i64, align 8
  store i64 %0, ptr %value, align 8
  %typ = alloca i64, align 8
  store i64 %1, ptr %typ, align 8
  %pos = alloca i64, align 8
  store i64 %2, ptr %pos, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %value1 = load i64, ptr %value, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %value1, ptr %field, align 8, !dbg !5
  %pos2 = load i64, ptr %pos, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %pos2, ptr %field3, align 8, !dbg !5
  %typ4 = load i64, ptr %typ, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %typ4, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %shl = shl i64 %struct.i64, 8, !dbg !5
  %enum = or i64 %shl, 1, !dbg !5
  ret i64 %enum, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @hir_float_lit(i64 %0, i64 %1, i64 %2) !dbg !10 {
entry:
  %value = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %value, align 8, !dbg !5
  %typ = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %typ, align 8, !dbg !5
  %pos = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %pos, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %value1 = load i64, ptr %value, align 8, !dbg !11, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %value1, ptr %field, align 8, !dbg !11
  %pos2 = load i64, ptr %pos, align 8, !dbg !11, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %pos2, ptr %field3, align 8, !dbg !11
  %typ4 = load i64, ptr %typ, align 8, !dbg !11, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %typ4, ptr %field5, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %shl = shl i64 %struct.i64, 8, !dbg !11
  %enum = or i64 %shl, 2, !dbg !11
  ret i64 %enum, !dbg !11
}

define i64 @hir_bool_lit(i64 %0, i64 %1) !dbg !12 {
entry:
  %value = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %value, align 8, !dbg !11
  %pos = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %pos, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !16
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  %shl = shl i64 %struct.i64, 8, !dbg !16
  %enum = or i64 %shl, 0, !dbg !16
  %typ = alloca i64, align 8, !dbg !16
  store i64 %enum, ptr %typ, align 8, !dbg !16
    #dbg_declare(ptr %typ, !14, !DIExpression(), !17)
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !18
  %value2 = load i64, ptr %value, align 8, !dbg !18, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 0, !dbg !18
  store i64 %value2, ptr %field3, align 8, !dbg !18
  %pos4 = load i64, ptr %pos, align 8, !dbg !18, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 1, !dbg !18
  store i64 %pos4, ptr %field5, align 8, !dbg !18
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 2, !dbg !18
  store i64 %enum, ptr %field6, align 8, !dbg !18
  %struct.i647 = ptrtoint ptr %struct1 to i64, !dbg !18
  %shl8 = shl i64 %struct.i647, 8, !dbg !18
  %enum9 = or i64 %shl8, 4, !dbg !18
  ret i64 %enum9, !dbg !18
}

define i64 @hir_string_lit(i64 %0, i64 %1) !dbg !19 {
entry:
  %value = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %value, align 8, !dbg !18
  %pos = alloca i64, align 8, !dbg !18
  store i64 %1, ptr %pos, align 8, !dbg !18
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !22
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %shl = shl i64 %struct.i64, 8, !dbg !22
  %enum = or i64 %shl, 0, !dbg !22
  %typ = alloca i64, align 8, !dbg !22
  store i64 %enum, ptr %typ, align 8, !dbg !22
    #dbg_declare(ptr %typ, !21, !DIExpression(), !23)
  %struct1 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %value2 = load i64, ptr %value, align 8, !dbg !24, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 0, !dbg !24
  store i64 %value2, ptr %field3, align 8, !dbg !24
  %pos4 = load i64, ptr %pos, align 8, !dbg !24, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 1, !dbg !24
  store i64 %pos4, ptr %field5, align 8, !dbg !24
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct1, i32 0, i32 2, !dbg !24
  store i64 %enum, ptr %field6, align 8, !dbg !24
  %struct.i647 = ptrtoint ptr %struct1 to i64, !dbg !24
  %shl8 = shl i64 %struct.i647, 8, !dbg !24
  %enum9 = or i64 %shl8, 3, !dbg !24
  ret i64 %enum9, !dbg !24
}

define i64 @hir_ident(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !25 {
entry:
  %name = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %name, align 8, !dbg !24
  %id = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %id, align 8, !dbg !24
  %typ = alloca i64, align 8, !dbg !24
  store i64 %2, ptr %typ, align 8, !dbg !24
  %pos = alloca i64, align 8, !dbg !24
  store i64 %3, ptr %pos, align 8, !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %name1 = load i64, ptr %name, align 8, !dbg !26, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %name1, ptr %field, align 8, !dbg !26
  %id2 = load i64, ptr %id, align 8, !dbg !26, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %id2, ptr %field3, align 8, !dbg !26
  %pos4 = load i64, ptr %pos, align 8, !dbg !26, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 %pos4, ptr %field5, align 8, !dbg !26
  %typ6 = load i64, ptr %typ, align 8, !dbg !26, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !26
  store i64 %typ6, ptr %field7, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  %shl = shl i64 %struct.i64, 8, !dbg !26
  %enum = or i64 %shl, 0, !dbg !26
  ret i64 %enum, !dbg !26
}

define i64 @hir_block_empty(i64 %0) !dbg !27 {
entry:
  %pos = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %pos, align 8, !dbg !26
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %pos1 = load i64, ptr %pos, align 8, !dbg !28, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 %pos1, ptr %field, align 8, !dbg !28
  %call = call i64 @List.new(), !dbg !28
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 %call, ptr %field2, align 8, !dbg !28
  %etag = call i64 @Option.None(), !dbg !28
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 %etag, ptr %field3, align 8, !dbg !28
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 1, ptr %field4, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  ret i64 %struct.i64, !dbg !28
}

declare i64 @List.new()

declare i64 @Option.None()

define i64 @hir_expr_type(i64 %0) !dbg !29 {
entry:
  %e = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %e, align 8, !dbg !28
  %e1 = load i64, ptr %e, align 8, !dbg !28, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !28
  store i64 0, ptr %match.res, align 8, !dbg !28
  %tag = and i64 %e1, 255, !dbg !28
  %match.cmp = icmp eq i64 %tag, 0, !dbg !28
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !28

match.end:                                        ; preds = %match.next95
  %match.val = load i64, ptr %match.res, align 8, !dbg !30
  ret i64 %match.val, !dbg !30

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !28
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !31
  %typ = load i64, ptr %field, align 8, !dbg !31
  ret i64 %typ, !dbg !31

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !31
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !31

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %e1, 8, !dbg !31
  %s.ptr6 = inttoptr i64 %payload5 to ptr, !dbg !32
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !32
  %typ8 = load i64, ptr %field7, align 8, !dbg !32
  ret i64 %typ8, !dbg !32

match.next4:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 2, !dbg !32
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !32

match.arm9:                                       ; preds = %match.next4
  %payload12 = ashr i64 %e1, 8, !dbg !32
  %s.ptr13 = inttoptr i64 %payload12 to ptr, !dbg !33
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !33
  %typ15 = load i64, ptr %field14, align 8, !dbg !33
  ret i64 %typ15, !dbg !33

match.next11:                                     ; preds = %match.next4
  %match.cmp17 = icmp eq i64 %tag, 3, !dbg !33
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !33

match.arm16:                                      ; preds = %match.next11
  %payload19 = ashr i64 %e1, 8, !dbg !33
  %s.ptr20 = inttoptr i64 %payload19 to ptr, !dbg !34
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !34
  %typ22 = load i64, ptr %field21, align 8, !dbg !34
  ret i64 %typ22, !dbg !34

match.next18:                                     ; preds = %match.next11
  %match.cmp24 = icmp eq i64 %tag, 4, !dbg !34
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !34

match.arm23:                                      ; preds = %match.next18
  %payload26 = ashr i64 %e1, 8, !dbg !34
  %s.ptr27 = inttoptr i64 %payload26 to ptr, !dbg !35
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !35
  %typ29 = load i64, ptr %field28, align 8, !dbg !35
  ret i64 %typ29, !dbg !35

match.next25:                                     ; preds = %match.next18
  %match.cmp31 = icmp eq i64 %tag, 5, !dbg !35
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !35

match.arm30:                                      ; preds = %match.next25
  %payload33 = ashr i64 %e1, 8, !dbg !35
  %s.ptr34 = inttoptr i64 %payload33 to ptr, !dbg !36
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 4, !dbg !36
  %typ36 = load i64, ptr %field35, align 8, !dbg !36
  ret i64 %typ36, !dbg !36

match.next32:                                     ; preds = %match.next25
  %match.cmp38 = icmp eq i64 %tag, 6, !dbg !36
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !36

match.arm37:                                      ; preds = %match.next32
  %payload40 = ashr i64 %e1, 8, !dbg !36
  %s.ptr41 = inttoptr i64 %payload40 to ptr, !dbg !37
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !37
  %typ43 = load i64, ptr %field42, align 8, !dbg !37
  ret i64 %typ43, !dbg !37

match.next39:                                     ; preds = %match.next32
  %match.cmp45 = icmp eq i64 %tag, 7, !dbg !37
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !37

match.arm44:                                      ; preds = %match.next39
  %payload47 = ashr i64 %e1, 8, !dbg !37
  %s.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !38
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 3, !dbg !38
  %typ50 = load i64, ptr %field49, align 8, !dbg !38
  ret i64 %typ50, !dbg !38

match.next46:                                     ; preds = %match.next39
  %match.cmp52 = icmp eq i64 %tag, 8, !dbg !38
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !38

match.arm51:                                      ; preds = %match.next46
  %payload54 = ashr i64 %e1, 8, !dbg !38
  %s.ptr55 = inttoptr i64 %payload54 to ptr, !dbg !39
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 4, !dbg !39
  %typ57 = load i64, ptr %field56, align 8, !dbg !39
  ret i64 %typ57, !dbg !39

match.next53:                                     ; preds = %match.next46
  %match.cmp59 = icmp eq i64 %tag, 9, !dbg !39
  br i1 %match.cmp59, label %match.arm58, label %match.next60, !dbg !39

match.arm58:                                      ; preds = %match.next53
  %payload61 = ashr i64 %e1, 8, !dbg !39
  %s.ptr62 = inttoptr i64 %payload61 to ptr, !dbg !40
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 3, !dbg !40
  %typ64 = load i64, ptr %field63, align 8, !dbg !40
  ret i64 %typ64, !dbg !40

match.next60:                                     ; preds = %match.next53
  %match.cmp66 = icmp eq i64 %tag, 10, !dbg !40
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !40

match.arm65:                                      ; preds = %match.next60
  %payload68 = ashr i64 %e1, 8, !dbg !40
  %s.ptr69 = inttoptr i64 %payload68 to ptr, !dbg !41
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 3, !dbg !41
  %typ71 = load i64, ptr %field70, align 8, !dbg !41
  ret i64 %typ71, !dbg !41

match.next67:                                     ; preds = %match.next60
  %match.cmp73 = icmp eq i64 %tag, 11, !dbg !41
  br i1 %match.cmp73, label %match.arm72, label %match.next74, !dbg !41

match.arm72:                                      ; preds = %match.next67
  %payload75 = ashr i64 %e1, 8, !dbg !41
  %s.ptr76 = inttoptr i64 %payload75 to ptr, !dbg !42
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !42
  %typ78 = load i64, ptr %field77, align 8, !dbg !42
  ret i64 %typ78, !dbg !42

match.next74:                                     ; preds = %match.next67
  %match.cmp80 = icmp eq i64 %tag, 12, !dbg !42
  br i1 %match.cmp80, label %match.arm79, label %match.next81, !dbg !42

match.arm79:                                      ; preds = %match.next74
  %payload82 = ashr i64 %e1, 8, !dbg !42
  %s.ptr83 = inttoptr i64 %payload82 to ptr, !dbg !43
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 4, !dbg !43
  %typ85 = load i64, ptr %field84, align 8, !dbg !43
  ret i64 %typ85, !dbg !43

match.next81:                                     ; preds = %match.next74
  %match.cmp87 = icmp eq i64 %tag, 13, !dbg !43
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !43

match.arm86:                                      ; preds = %match.next81
  %payload89 = ashr i64 %e1, 8, !dbg !43
  %s.ptr90 = inttoptr i64 %payload89 to ptr, !dbg !44
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 3, !dbg !44
  %typ92 = load i64, ptr %field91, align 8, !dbg !44
  ret i64 %typ92, !dbg !44

match.next88:                                     ; preds = %match.next81
  %match.cmp94 = icmp eq i64 %tag, 14, !dbg !44
  br i1 %match.cmp94, label %match.arm93, label %match.next95, !dbg !44

match.arm93:                                      ; preds = %match.next88
  %payload96 = ashr i64 %e1, 8, !dbg !44
  %s.ptr97 = inttoptr i64 %payload96 to ptr, !dbg !45
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 3, !dbg !45
  %typ99 = load i64, ptr %field98, align 8, !dbg !45
  ret i64 %typ99, !dbg !45

match.next95:                                     ; preds = %match.next88
  %match.cmp101 = icmp eq i64 %tag, 15, !dbg !45
  br i1 %match.cmp101, label %match.arm100, label %match.end, !dbg !45

match.arm100:                                     ; preds = %match.next95
  %payload102 = ashr i64 %e1, 8, !dbg !45
  %s.ptr103 = inttoptr i64 %payload102 to ptr, !dbg !30
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 5, !dbg !30
  %typ105 = load i64, ptr %field104, align 8, !dbg !30
  ret i64 %typ105, !dbg !30
}

define i64 @hir_expr_pos(i64 %0) !dbg !46 {
entry:
  %e = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %e, align 8, !dbg !30
  %e1 = load i64, ptr %e, align 8, !dbg !30, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !30
  store i64 0, ptr %match.res, align 8, !dbg !30
  %tag = and i64 %e1, 255, !dbg !30
  %match.cmp = icmp eq i64 %tag, 0, !dbg !30
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !30

match.end:                                        ; preds = %match.next95
  %match.val = load i64, ptr %match.res, align 8, !dbg !47
  ret i64 %match.val, !dbg !47

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %e1, 8, !dbg !30
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !48
  %pos = load i64, ptr %field, align 8, !dbg !48
  ret i64 %pos, !dbg !48

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !48
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !48

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %e1, 8, !dbg !48
  %s.ptr6 = inttoptr i64 %payload5 to ptr, !dbg !49
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !49
  %pos8 = load i64, ptr %field7, align 8, !dbg !49
  ret i64 %pos8, !dbg !49

match.next4:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 2, !dbg !49
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !49

match.arm9:                                       ; preds = %match.next4
  %payload12 = ashr i64 %e1, 8, !dbg !49
  %s.ptr13 = inttoptr i64 %payload12 to ptr, !dbg !50
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !50
  %pos15 = load i64, ptr %field14, align 8, !dbg !50
  ret i64 %pos15, !dbg !50

match.next11:                                     ; preds = %match.next4
  %match.cmp17 = icmp eq i64 %tag, 3, !dbg !50
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !50

match.arm16:                                      ; preds = %match.next11
  %payload19 = ashr i64 %e1, 8, !dbg !50
  %s.ptr20 = inttoptr i64 %payload19 to ptr, !dbg !51
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !51
  %pos22 = load i64, ptr %field21, align 8, !dbg !51
  ret i64 %pos22, !dbg !51

match.next18:                                     ; preds = %match.next11
  %match.cmp24 = icmp eq i64 %tag, 4, !dbg !51
  br i1 %match.cmp24, label %match.arm23, label %match.next25, !dbg !51

match.arm23:                                      ; preds = %match.next18
  %payload26 = ashr i64 %e1, 8, !dbg !51
  %s.ptr27 = inttoptr i64 %payload26 to ptr, !dbg !52
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !52
  %pos29 = load i64, ptr %field28, align 8, !dbg !52
  ret i64 %pos29, !dbg !52

match.next25:                                     ; preds = %match.next18
  %match.cmp31 = icmp eq i64 %tag, 5, !dbg !52
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !52

match.arm30:                                      ; preds = %match.next25
  %payload33 = ashr i64 %e1, 8, !dbg !52
  %s.ptr34 = inttoptr i64 %payload33 to ptr, !dbg !53
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !53
  %pos36 = load i64, ptr %field35, align 8, !dbg !53
  ret i64 %pos36, !dbg !53

match.next32:                                     ; preds = %match.next25
  %match.cmp38 = icmp eq i64 %tag, 6, !dbg !53
  br i1 %match.cmp38, label %match.arm37, label %match.next39, !dbg !53

match.arm37:                                      ; preds = %match.next32
  %payload40 = ashr i64 %e1, 8, !dbg !53
  %s.ptr41 = inttoptr i64 %payload40 to ptr, !dbg !54
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !54
  %pos43 = load i64, ptr %field42, align 8, !dbg !54
  ret i64 %pos43, !dbg !54

match.next39:                                     ; preds = %match.next32
  %match.cmp45 = icmp eq i64 %tag, 7, !dbg !54
  br i1 %match.cmp45, label %match.arm44, label %match.next46, !dbg !54

match.arm44:                                      ; preds = %match.next39
  %payload47 = ashr i64 %e1, 8, !dbg !54
  %s.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !55
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !55
  %pos50 = load i64, ptr %field49, align 8, !dbg !55
  ret i64 %pos50, !dbg !55

match.next46:                                     ; preds = %match.next39
  %match.cmp52 = icmp eq i64 %tag, 8, !dbg !55
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !55

match.arm51:                                      ; preds = %match.next46
  %payload54 = ashr i64 %e1, 8, !dbg !55
  %s.ptr55 = inttoptr i64 %payload54 to ptr, !dbg !56
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 3, !dbg !56
  %pos57 = load i64, ptr %field56, align 8, !dbg !56
  ret i64 %pos57, !dbg !56

match.next53:                                     ; preds = %match.next46
  %match.cmp59 = icmp eq i64 %tag, 9, !dbg !56
  br i1 %match.cmp59, label %match.arm58, label %match.next60, !dbg !56

match.arm58:                                      ; preds = %match.next53
  %payload61 = ashr i64 %e1, 8, !dbg !56
  %s.ptr62 = inttoptr i64 %payload61 to ptr, !dbg !57
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 2, !dbg !57
  %pos64 = load i64, ptr %field63, align 8, !dbg !57
  ret i64 %pos64, !dbg !57

match.next60:                                     ; preds = %match.next53
  %match.cmp66 = icmp eq i64 %tag, 10, !dbg !57
  br i1 %match.cmp66, label %match.arm65, label %match.next67, !dbg !57

match.arm65:                                      ; preds = %match.next60
  %payload68 = ashr i64 %e1, 8, !dbg !57
  %s.ptr69 = inttoptr i64 %payload68 to ptr, !dbg !58
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 1, !dbg !58
  %pos71 = load i64, ptr %field70, align 8, !dbg !58
  ret i64 %pos71, !dbg !58

match.next67:                                     ; preds = %match.next60
  %match.cmp73 = icmp eq i64 %tag, 11, !dbg !58
  br i1 %match.cmp73, label %match.arm72, label %match.next74, !dbg !58

match.arm72:                                      ; preds = %match.next67
  %payload75 = ashr i64 %e1, 8, !dbg !58
  %s.ptr76 = inttoptr i64 %payload75 to ptr, !dbg !59
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 0, !dbg !59
  %pos78 = load i64, ptr %field77, align 8, !dbg !59
  ret i64 %pos78, !dbg !59

match.next74:                                     ; preds = %match.next67
  %match.cmp80 = icmp eq i64 %tag, 12, !dbg !59
  br i1 %match.cmp80, label %match.arm79, label %match.next81, !dbg !59

match.arm79:                                      ; preds = %match.next74
  %payload82 = ashr i64 %e1, 8, !dbg !59
  %s.ptr83 = inttoptr i64 %payload82 to ptr, !dbg !60
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 0, !dbg !60
  %pos85 = load i64, ptr %field84, align 8, !dbg !60
  ret i64 %pos85, !dbg !60

match.next81:                                     ; preds = %match.next74
  %match.cmp87 = icmp eq i64 %tag, 13, !dbg !60
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !60

match.arm86:                                      ; preds = %match.next81
  %payload89 = ashr i64 %e1, 8, !dbg !60
  %s.ptr90 = inttoptr i64 %payload89 to ptr, !dbg !61
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 0, !dbg !61
  %pos92 = load i64, ptr %field91, align 8, !dbg !61
  ret i64 %pos92, !dbg !61

match.next88:                                     ; preds = %match.next81
  %match.cmp94 = icmp eq i64 %tag, 14, !dbg !61
  br i1 %match.cmp94, label %match.arm93, label %match.next95, !dbg !61

match.arm93:                                      ; preds = %match.next88
  %payload96 = ashr i64 %e1, 8, !dbg !61
  %s.ptr97 = inttoptr i64 %payload96 to ptr, !dbg !62
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 0, !dbg !62
  %pos99 = load i64, ptr %field98, align 8, !dbg !62
  ret i64 %pos99, !dbg !62

match.next95:                                     ; preds = %match.next88
  %match.cmp101 = icmp eq i64 %tag, 15, !dbg !62
  br i1 %match.cmp101, label %match.arm100, label %match.end, !dbg !62

match.arm100:                                     ; preds = %match.next95
  %payload102 = ashr i64 %e1, 8, !dbg !62
  %s.ptr103 = inttoptr i64 %payload102 to ptr, !dbg !47
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 0, !dbg !47
  %pos105 = load i64, ptr %field104, align 8, !dbg !47
  ret i64 %pos105, !dbg !47
}

define i64 @hir_pattern_pos(i64 %0) !dbg !63 {
entry:
  %p = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %p, align 8, !dbg !47
  %p1 = load i64, ptr %p, align 8, !dbg !47, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !47
  store i64 0, ptr %match.res, align 8, !dbg !47
  %tag = and i64 %p1, 255, !dbg !47
  %match.cmp = icmp eq i64 %tag, 0, !dbg !47
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !47

match.end:                                        ; preds = %match.next11
  %match.val = load i64, ptr %match.res, align 8, !dbg !64
  ret i64 %match.val, !dbg !64

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %p1, 8, !dbg !47
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !65
  %pos = load i64, ptr %field, align 8, !dbg !65
  ret i64 %pos, !dbg !65

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !65
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !65

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %p1, 8, !dbg !65
  %s.ptr6 = inttoptr i64 %payload5 to ptr, !dbg !66
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !66
  %pos8 = load i64, ptr %field7, align 8, !dbg !66
  ret i64 %pos8, !dbg !66

match.next4:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 2, !dbg !66
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !66

match.arm9:                                       ; preds = %match.next4
  %payload12 = ashr i64 %p1, 8, !dbg !66
  %s.ptr13 = inttoptr i64 %payload12 to ptr, !dbg !67
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !67
  %pos15 = load i64, ptr %field14, align 8, !dbg !67
  ret i64 %pos15, !dbg !67

match.next11:                                     ; preds = %match.next4
  %match.cmp17 = icmp eq i64 %tag, 3, !dbg !67
  br i1 %match.cmp17, label %match.arm16, label %match.end, !dbg !67

match.arm16:                                      ; preds = %match.next11
  %payload18 = ashr i64 %p1, 8, !dbg !67
  %s.ptr19 = inttoptr i64 %payload18 to ptr, !dbg !64
  %field20 = getelementptr inbounds nuw { i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !64
  %pos21 = load i64, ptr %field20, align 8, !dbg !64
  ret i64 %pos21, !dbg !64
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/hir/hir.vl", directory: ".")
!2 = distinct !DISubprogram(name: "hir_int_lit", linkageName: "hir_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 425, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "hir_float_lit", linkageName: "hir_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 429, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "hir_bool_lit", linkageName: "hir_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !13)
!13 = !{!14}
!14 = !DILocalVariable(name: "typ", scope: !12, file: !1, line: 433, type: !15)
!15 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!16 = !DILocation(line: 433, column: 5, scope: !12)
!17 = !DILocation(line: 433, scope: !12)
!18 = !DILocation(line: 434, column: 5, scope: !12)
!19 = distinct !DISubprogram(name: "hir_string_lit", linkageName: "hir_string_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !20)
!20 = !{!21}
!21 = !DILocalVariable(name: "typ", scope: !19, file: !1, line: 438, type: !15)
!22 = !DILocation(line: 438, column: 5, scope: !19)
!23 = !DILocation(line: 438, scope: !19)
!24 = !DILocation(line: 439, column: 5, scope: !19)
!25 = distinct !DISubprogram(name: "hir_ident", linkageName: "hir_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 443, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "hir_block_empty", linkageName: "hir_block_empty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 447, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "hir_expr_type", linkageName: "hir_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 472, column: 33, scope: !29)
!31 = !DILocation(line: 457, column: 31, scope: !29)
!32 = !DILocation(line: 458, column: 32, scope: !29)
!33 = !DILocation(line: 459, column: 34, scope: !29)
!34 = !DILocation(line: 460, column: 35, scope: !29)
!35 = !DILocation(line: 461, column: 33, scope: !29)
!36 = !DILocation(line: 462, column: 32, scope: !29)
!37 = !DILocation(line: 463, column: 31, scope: !29)
!38 = !DILocation(line: 464, column: 30, scope: !29)
!39 = !DILocation(line: 465, column: 37, scope: !29)
!40 = !DILocation(line: 466, column: 31, scope: !29)
!41 = !DILocation(line: 467, column: 35, scope: !29)
!42 = !DILocation(line: 468, column: 34, scope: !29)
!43 = !DILocation(line: 469, column: 28, scope: !29)
!44 = !DILocation(line: 470, column: 31, scope: !29)
!45 = !DILocation(line: 471, column: 31, scope: !29)
!46 = distinct !DISubprogram(name: "hir_expr_pos", linkageName: "hir_expr_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 494, column: 33, scope: !46)
!48 = !DILocation(line: 479, column: 31, scope: !46)
!49 = !DILocation(line: 480, column: 32, scope: !46)
!50 = !DILocation(line: 481, column: 34, scope: !46)
!51 = !DILocation(line: 482, column: 35, scope: !46)
!52 = !DILocation(line: 483, column: 33, scope: !46)
!53 = !DILocation(line: 484, column: 32, scope: !46)
!54 = !DILocation(line: 485, column: 31, scope: !46)
!55 = !DILocation(line: 486, column: 30, scope: !46)
!56 = !DILocation(line: 487, column: 37, scope: !46)
!57 = !DILocation(line: 488, column: 31, scope: !46)
!58 = !DILocation(line: 489, column: 35, scope: !46)
!59 = !DILocation(line: 490, column: 34, scope: !46)
!60 = !DILocation(line: 491, column: 28, scope: !46)
!61 = !DILocation(line: 492, column: 31, scope: !46)
!62 = !DILocation(line: 493, column: 31, scope: !46)
!63 = distinct !DISubprogram(name: "hir_pattern_pos", linkageName: "hir_pattern_pos", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 504, column: 37, scope: !63)
!65 = !DILocation(line: 501, column: 34, scope: !63)
!66 = !DILocation(line: 502, column: 36, scope: !63)
!67 = !DILocation(line: 503, column: 36, scope: !63)
