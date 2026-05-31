; ModuleID = 'bootstrap/stage2/src/types/types.vl'
source_filename = "bootstrap/stage2/src/types/types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"&mut \00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.3 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"&[\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.6 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.7 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.10 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.13 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" ![\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.20 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>

define i64 @Type.Prim() {
entry:
  ret i64 0
}

define i64 @Type.Void() {
entry:
  ret i64 1
}

define i64 @Type.Ref() {
entry:
  ret i64 2
}

define i64 @Type.Slice() {
entry:
  ret i64 3
}

define i64 @Type.Array() {
entry:
  ret i64 4
}

define i64 @Type.Struct() {
entry:
  ret i64 5
}

define i64 @Type.Enum() {
entry:
  ret i64 6
}

define i64 @Type.Func() {
entry:
  ret i64 7
}

define i64 @Type.GenericInst() {
entry:
  ret i64 8
}

define i64 @Type.TypeParam() {
entry:
  ret i64 9
}

define i64 @Type.Trait() {
entry:
  ret i64 10
}

define i64 @Type.Error() {
entry:
  ret i64 11
}

define i64 @PrimType.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @PrimType.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefTypeInfo.__field_get_mutable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @RefTypeInfo.__field_set_mutable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefTypeInfo.__field_get_elem(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @RefTypeInfo.__field_set_elem(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceTypeInfo.__field_get_elem(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @SliceTypeInfo.__field_set_elem(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayTypeInfo.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @ArrayTypeInfo.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayTypeInfo.__field_get_elem(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @ArrayTypeInfo.__field_set_elem(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructTypeInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructTypeInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructTypeInfo.__field_get_fields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructTypeInfo.__field_set_fields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructTypeInfo.__field_get_type_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @StructTypeInfo.__field_set_type_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FieldInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInfo.__field_get_typ(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @FieldInfo.__field_set_typ(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInfo.__field_get_has_default(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_default = load i64, ptr %f.ptr, align 8
  ret i64 %has_default
}

define i64 @FieldInfo.__field_set_has_default(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumTypeInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @EnumTypeInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumTypeInfo.__field_get_variants(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %variants = load i64, ptr %f.ptr, align 8
  ret i64 %variants
}

define i64 @EnumTypeInfo.__field_set_variants(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumTypeInfo.__field_get_type_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @EnumTypeInfo.__field_set_type_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @VariantInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantInfo.__field_get_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %types = load i64, ptr %f.ptr, align 8
  ret i64 %types
}

define i64 @VariantInfo.__field_set_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FuncTypeInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @FuncTypeInfo.__field_set_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_ret(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %ret = load i64, ptr %f.ptr, align 8
  ret i64 %ret
}

define i64 @FuncTypeInfo.__field_set_ret(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_type_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @FuncTypeInfo.__field_set_type_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_effects(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %effects = load i64, ptr %f.ptr, align 8
  ret i64 %effects
}

define i64 @FuncTypeInfo.__field_set_effects(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @GenericInstInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @GenericInstInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @GenericInstInfo.__field_get_args(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @GenericInstInfo.__field_set_args(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeParamInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TypeParamInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeParamInfo.__field_get_bounds(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %bounds = load i64, ptr %f.ptr, align 8
  ret i64 %bounds
}

define i64 @TypeParamInfo.__field_set_bounds(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitTypeInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TraitTypeInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitTypeInfo.__field_get_methods(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @TraitTypeInfo.__field_set_methods(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitTypeInfo.__field_get_type_params(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @TraitTypeInfo.__field_set_type_params(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @str_eq(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !tbaa !5
  %call = call i64 @len(i64 %a1)
  %b2 = load i64, ptr %b, align 8, !tbaa !5
  %call3 = call i64 @len(i64 %b2)
  %ne = icmp ne i64 %call, %call3
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %a4 = load i64, ptr %a, align 8, !dbg !10, !tbaa !5
  %call5 = call i64 @len(i64 %a4), !dbg !10
  %i = alloca i64, align 8, !dbg !10
  store i64 0, ptr %i, align 8, !dbg !10
  br label %for.cond, !dbg !10

for.cond:                                         ; preds = %for.inc, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !10
  %cmp = icmp slt i64 %i6, %call5, !dbg !10
  br i1 %cmp, label %for.body, label %for.end, !dbg !10

for.body:                                         ; preds = %for.cond
  %a7 = load i64, ptr %a, align 8, !dbg !10, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !10, !tbaa !5
  %chr = call i64 @byte_at(i64 %a7, i64 %i8), !dbg !10
  %b9 = load i64, ptr %b, align 8, !dbg !10, !tbaa !5
  %i10 = load i64, ptr %i, align 8, !dbg !10, !tbaa !5
  %chr11 = call i64 @byte_at(i64 %b9, i64 %i10), !dbg !10
  %ne12 = icmp ne i64 %chr, %chr11, !dbg !10
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !10
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !10
  br i1 %cond14, label %then15, label %else16, !dbg !10

for.inc:                                          ; preds = %merge17
  %i.cur = load i64, ptr %i, align 8, !dbg !11
  %i.next = add i64 %i.cur, 1, !dbg !11
  store i64 %i.next, ptr %i, align 8, !dbg !11
  br label %for.cond, !dbg !11

for.end:                                          ; preds = %for.cond
  ret i64 1, !dbg !12

then15:                                           ; preds = %for.body
  ret i64 0, !dbg !11

else16:                                           ; preds = %for.body
  br label %merge17, !dbg !11

merge17:                                          ; preds = %else16
  br label %for.inc, !dbg !11
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @starts_with(i64 %0, i64 %1) !dbg !13 {
entry:
  %s = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %s, align 8, !dbg !12
  %prefix = alloca i64, align 8, !dbg !12
  store i64 %1, ptr %prefix, align 8, !dbg !12
  %prefix1 = load i64, ptr %prefix, align 8, !dbg !12, !tbaa !5
  %call = call i64 @len(i64 %prefix1), !dbg !12
  %s2 = load i64, ptr %s, align 8, !dbg !12, !tbaa !5
  %call3 = call i64 @len(i64 %s2), !dbg !12
  %gt = icmp sgt i64 %call, %call3, !dbg !12
  %gt.i64 = zext i1 %gt to i64, !dbg !12
  %cond = trunc i64 %gt.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i64 0, !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !18
  store i64 0, ptr %i, align 8, !dbg !18, !tbaa !5
    #dbg_declare(ptr %i, !15, !DIExpression(), !19)
  br label %while.cond, !dbg !20

while.cond:                                       ; preds = %merge16, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !20, !tbaa !5
  %prefix5 = load i64, ptr %prefix, align 8, !dbg !20, !tbaa !5
  %call6 = call i64 @len(i64 %prefix5), !dbg !20
  %lt = icmp slt i64 %i4, %call6, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond7, label %while.body, label %while.end, !dbg !20

while.body:                                       ; preds = %while.cond
  %s8 = load i64, ptr %s, align 8, !dbg !20, !tbaa !5
  %i9 = load i64, ptr %i, align 8, !dbg !20, !tbaa !5
  %chr = call i64 @byte_at(i64 %s8, i64 %i9), !dbg !20
  %prefix10 = load i64, ptr %prefix, align 8, !dbg !20, !tbaa !5
  %i11 = load i64, ptr %i, align 8, !dbg !20, !tbaa !5
  %chr12 = call i64 @byte_at(i64 %prefix10, i64 %i11), !dbg !20
  %ne = icmp ne i64 %chr, %chr12, !dbg !20
  %ne.i64 = zext i1 %ne to i64, !dbg !20
  %cond13 = trunc i64 %ne.i64 to i1, !dbg !20
  br i1 %cond13, label %then14, label %else15, !dbg !20

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !21

then14:                                           ; preds = %while.body
  ret i64 0, !dbg !22

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !22

merge16:                                          ; preds = %else15
  %i17 = load i64, ptr %i, align 8, !dbg !23, !tbaa !5
  %add = add i64 %i17, 1, !dbg !23
  store i64 %add, ptr %i, align 8, !dbg !23, !tbaa !5
  br label %while.cond, !dbg !23
}

define i64 @type_name(i64 %0) !dbg !24 {
entry:
  %t = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %t, align 8, !dbg !21
  %t1 = load i64, ptr %t, align 8, !dbg !21, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !21
  store i64 0, ptr %match.res, align 8, !dbg !21
  %tag = and i64 %t1, 255, !dbg !21
  %match.cmp = icmp eq i64 %tag, 0, !dbg !21
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !21

match.end:                                        ; preds = %match.next97
  %match.val = load i64, ptr %match.res, align 8, !dbg !25
  ret i64 %match.val, !dbg !25

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !21
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !26
  %name = load i64, ptr %field, align 8, !dbg !26
  ret i64 %name, !dbg !26

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !26
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !26

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !27

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !27
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !27

match.arm5:                                       ; preds = %match.next4
  %payload8 = ashr i64 %t1, 8, !dbg !27
  %s.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !27
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !27
  %mutable = load i64, ptr %field10, align 8, !dbg !27
  %cond = trunc i64 %mutable to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

match.next7:                                      ; preds = %match.next4
  %match.cmp19 = icmp eq i64 %tag, 3, !dbg !28
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !28

then:                                             ; preds = %match.arm5
  %s.ptr11 = inttoptr i64 %payload8 to ptr, !dbg !29
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !29
  %elem = load i64, ptr %field12, align 8, !dbg !29
  %call = call i64 @type_name(i64 %elem), !dbg !29
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call), !dbg !29
  ret i64 %concat, !dbg !29

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %s.ptr13 = inttoptr i64 %payload8 to ptr, !dbg !28
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !28
  %elem15 = load i64, ptr %field14, align 8, !dbg !28
  %call16 = call i64 @type_name(i64 %elem15), !dbg !28
  %concat17 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call16), !dbg !28
  ret i64 %concat17, !dbg !28

match.arm18:                                      ; preds = %match.next7
  %payload21 = ashr i64 %t1, 8, !dbg !28
  %s.ptr22 = inttoptr i64 %payload21 to ptr, !dbg !30
  %field23 = getelementptr inbounds nuw { i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !30
  %elem24 = load i64, ptr %field23, align 8, !dbg !30
  %call25 = call i64 @type_name(i64 %elem24), !dbg !30
  %concat26 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call25), !dbg !30
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !30
  ret i64 %concat27, !dbg !30

match.next20:                                     ; preds = %match.next7
  %match.cmp29 = icmp eq i64 %tag, 4, !dbg !30
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !30

match.arm28:                                      ; preds = %match.next20
  %payload31 = ashr i64 %t1, 8, !dbg !30
  %s.ptr32 = inttoptr i64 %payload31 to ptr, !dbg !31
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !31
  %size = load i64, ptr %field33, align 8, !dbg !31
  %istr = call i64 @__vela_i64_to_string(i64 %size), !dbg !31
  %concat34 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %istr), !dbg !31
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !31
  %s.ptr36 = inttoptr i64 %payload31 to ptr, !dbg !31
  %field37 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !31
  %elem38 = load i64, ptr %field37, align 8, !dbg !31
  %call39 = call i64 @type_name(i64 %elem38), !dbg !31
  %concat40 = call i64 @__vela_string_concat(i64 %concat35, i64 %call39), !dbg !31
  ret i64 %concat40, !dbg !31

match.next30:                                     ; preds = %match.next20
  %match.cmp42 = icmp eq i64 %tag, 5, !dbg !31
  br i1 %match.cmp42, label %match.arm41, label %match.next43, !dbg !31

match.arm41:                                      ; preds = %match.next30
  %payload44 = ashr i64 %t1, 8, !dbg !31
  %s.ptr45 = inttoptr i64 %payload44 to ptr, !dbg !32
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !32
  %name47 = load i64, ptr %field46, align 8, !dbg !32
  %s.ptr48 = inttoptr i64 %payload44 to ptr, !dbg !32
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !32
  %type_params = load i64, ptr %field49, align 8, !dbg !32
  %call50 = call i64 @render_named_type(i64 %name47, i64 %type_params), !dbg !32
  ret i64 %call50, !dbg !32

match.next43:                                     ; preds = %match.next30
  %match.cmp52 = icmp eq i64 %tag, 6, !dbg !32
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !32

match.arm51:                                      ; preds = %match.next43
  %payload54 = ashr i64 %t1, 8, !dbg !32
  %s.ptr55 = inttoptr i64 %payload54 to ptr, !dbg !33
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !33
  %name57 = load i64, ptr %field56, align 8, !dbg !33
  %s.ptr58 = inttoptr i64 %payload54 to ptr, !dbg !33
  %field59 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !33
  %type_params60 = load i64, ptr %field59, align 8, !dbg !33
  %call61 = call i64 @render_named_type(i64 %name57, i64 %type_params60), !dbg !33
  ret i64 %call61, !dbg !33

match.next53:                                     ; preds = %match.next43
  %match.cmp63 = icmp eq i64 %tag, 7, !dbg !33
  br i1 %match.cmp63, label %match.arm62, label %match.next64, !dbg !33

match.arm62:                                      ; preds = %match.next53
  %payload65 = ashr i64 %t1, 8, !dbg !33
  %call66 = call i64 @render_func_type(i64 %payload65), !dbg !34
  ret i64 %call66, !dbg !34

match.next64:                                     ; preds = %match.next53
  %match.cmp68 = icmp eq i64 %tag, 8, !dbg !34
  br i1 %match.cmp68, label %match.arm67, label %match.next69, !dbg !34

match.arm67:                                      ; preds = %match.next64
  %payload70 = ashr i64 %t1, 8, !dbg !34
  %call71 = call i64 @render_generic_inst(i64 %payload70), !dbg !35
  ret i64 %call71, !dbg !35

match.next69:                                     ; preds = %match.next64
  %match.cmp73 = icmp eq i64 %tag, 9, !dbg !35
  br i1 %match.cmp73, label %match.arm72, label %match.next74, !dbg !35

match.arm72:                                      ; preds = %match.next69
  %payload75 = ashr i64 %t1, 8, !dbg !35
  %s.ptr76 = inttoptr i64 %payload75 to ptr, !dbg !35
  %field77 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr76, i32 0, i32 1, !dbg !35
  %bounds = load i64, ptr %field77, align 8, !dbg !35
  %call78 = call i64 @List.len(i64 %bounds), !dbg !35
  %eq = icmp eq i64 %call78, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond79 = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond79, label %then80, label %else81, !dbg !35

match.next74:                                     ; preds = %match.next69
  %match.cmp96 = icmp eq i64 %tag, 10, !dbg !36
  br i1 %match.cmp96, label %match.arm95, label %match.next97, !dbg !36

then80:                                           ; preds = %match.arm72
  %s.ptr83 = inttoptr i64 %payload75 to ptr, !dbg !37
  %field84 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr83, i32 0, i32 0, !dbg !37
  %name85 = load i64, ptr %field84, align 8, !dbg !37
  ret i64 %name85, !dbg !37

else81:                                           ; preds = %match.arm72
  br label %merge82, !dbg !37

merge82:                                          ; preds = %else81
  %s.ptr86 = inttoptr i64 %payload75 to ptr, !dbg !36
  %field87 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !36
  %name88 = load i64, ptr %field87, align 8, !dbg !36
  %concat89 = call i64 @__vela_string_concat(i64 %name88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !36
  %s.ptr90 = inttoptr i64 %payload75 to ptr, !dbg !36
  %field91 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr90, i32 0, i32 1, !dbg !36
  %bounds92 = load i64, ptr %field91, align 8, !dbg !36
  %call93 = call i64 @render_type_list(i64 %bounds92), !dbg !36
  %concat94 = call i64 @__vela_string_concat(i64 %concat89, i64 %call93), !dbg !36
  ret i64 %concat94, !dbg !36

match.arm95:                                      ; preds = %match.next74
  %payload98 = ashr i64 %t1, 8, !dbg !36
  %s.ptr99 = inttoptr i64 %payload98 to ptr, !dbg !38
  %field100 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 0, !dbg !38
  %name101 = load i64, ptr %field100, align 8, !dbg !38
  %s.ptr102 = inttoptr i64 %payload98 to ptr, !dbg !38
  %field103 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 2, !dbg !38
  %type_params104 = load i64, ptr %field103, align 8, !dbg !38
  %call105 = call i64 @render_named_type(i64 %name101, i64 %type_params104), !dbg !38
  ret i64 %call105, !dbg !38

match.next97:                                     ; preds = %match.next74
  %match.cmp107 = icmp eq i64 %tag, 11, !dbg !38
  br i1 %match.cmp107, label %match.arm106, label %match.end, !dbg !38

match.arm106:                                     ; preds = %match.next97
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !25
}

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define internal i64 @render_named_type(i64 %0, i64 %1) !dbg !39 {
entry:
  %name = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %name, align 8, !dbg !25
  %type_params = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %type_params, align 8, !dbg !25
  %type_params1 = load i64, ptr %type_params, align 8, !dbg !25, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %type_params1), !dbg !25
  %eq = icmp eq i64 %tlen, 0, !dbg !25
  %eq.i64 = zext i1 %eq to i64, !dbg !25
  %cond = trunc i64 %eq.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  %name2 = load i64, ptr %name, align 8, !dbg !40, !tbaa !5
  ret i64 %name2, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %name3 = load i64, ptr %name, align 8, !dbg !41, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %name3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !41
  %type_params4 = load i64, ptr %type_params, align 8, !dbg !41, !tbaa !5
  %call = call i64 @render_string_list(i64 %type_params4), !dbg !41
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %call), !dbg !41
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !41
  ret i64 %concat6, !dbg !41
}

define internal i64 @render_func_type(i64 %0) !dbg !42 {
entry:
  %info = alloca i64, align 8, !dbg !46
  store i64 %0, ptr %info, align 8, !dbg !46
  %prefix = alloca i64, align 8, !dbg !48
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !48, !tbaa !5
    #dbg_declare(ptr %prefix, !44, !DIExpression(), !49)
  %info1 = load i64, ptr %info, align 8, !dbg !48, !tbaa !5
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !48
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !48
  %type_params = load i64, ptr %field, align 8, !dbg !48
  %call = call i64 @List.len(i64 %type_params), !dbg !48
  %gt = icmp sgt i64 %call, 0, !dbg !48
  %gt.i64 = zext i1 %gt to i64, !dbg !48
  %cond = trunc i64 %gt.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !50, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %prefix2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !50
  %info3 = load i64, ptr %info, align 8, !dbg !50, !tbaa !5
  %s.ptr4 = inttoptr i64 %info3 to ptr, !dbg !50
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !50
  %type_params6 = load i64, ptr %field5, align 8, !dbg !50
  %call7 = call i64 @render_string_list(i64 %type_params6), !dbg !50
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 %call7), !dbg !50
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !50
  store i64 %concat9, ptr %prefix, align 8, !dbg !50, !tbaa !5
  br label %merge, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat9, %then ], [ 0, %else ], !dbg !50
  %result = alloca i64, align 8, !dbg !51
  %prefix10 = load i64, ptr %prefix, align 8, !dbg !51, !tbaa !5
  %concat11 = call i64 @__vela_string_concat(i64 %prefix10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !51
  %info12 = load i64, ptr %info, align 8, !dbg !51, !tbaa !5
  %s.ptr13 = inttoptr i64 %info12 to ptr, !dbg !51
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !51
  %params = load i64, ptr %field14, align 8, !dbg !51
  %call15 = call i64 @render_type_list(i64 %params), !dbg !51
  %concat16 = call i64 @__vela_string_concat(i64 %concat11, i64 %call15), !dbg !51
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !51
  store i64 %concat17, ptr %result, align 8, !dbg !51, !tbaa !5
    #dbg_declare(ptr %result, !45, !DIExpression(), !52)
  %info18 = load i64, ptr %info, align 8, !dbg !51, !tbaa !5
  %s.ptr19 = inttoptr i64 %info18 to ptr, !dbg !51
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 4, !dbg !51
  %effects = load i64, ptr %field20, align 8, !dbg !51
  %call21 = call i64 @List.len(i64 %effects), !dbg !51
  %gt22 = icmp sgt i64 %call21, 0, !dbg !51
  %gt.i6423 = zext i1 %gt22 to i64, !dbg !51
  %cond24 = trunc i64 %gt.i6423 to i1, !dbg !51
  br i1 %cond24, label %then25, label %else26, !dbg !51

then25:                                           ; preds = %merge
  %result28 = load i64, ptr %result, align 8, !dbg !53, !tbaa !5
  %istr = call i64 @__vela_i64_to_string(i64 %result28), !dbg !53
  %concat29 = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !53
  %info30 = load i64, ptr %info, align 8, !dbg !53, !tbaa !5
  %s.ptr31 = inttoptr i64 %info30 to ptr, !dbg !53
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !53
  %effects33 = load i64, ptr %field32, align 8, !dbg !53
  %call34 = call i64 @render_string_list(i64 %effects33), !dbg !53
  %concat35 = call i64 @__vela_string_concat(i64 %concat29, i64 %call34), !dbg !53
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !53
  store i64 %concat36, ptr %result, align 8, !dbg !53, !tbaa !5
  br label %merge27, !dbg !53

else26:                                           ; preds = %merge
  br label %merge27, !dbg !53

merge27:                                          ; preds = %else26, %then25
  %ifval37 = phi i64 [ %concat36, %then25 ], [ 0, %else26 ], !dbg !53
  %info38 = load i64, ptr %info, align 8, !dbg !53, !tbaa !5
  %s.ptr39 = inttoptr i64 %info38 to ptr, !dbg !53
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !53
  %ret = load i64, ptr %field40, align 8, !dbg !53
  %call41 = call i64 @is_void_type(i64 %ret), !dbg !53
  %not.cmp = icmp eq i64 %call41, 0, !dbg !53
  %not = zext i1 %not.cmp to i64, !dbg !53
  %cond42 = trunc i64 %not to i1, !dbg !53
  br i1 %cond42, label %then43, label %else44, !dbg !53

then43:                                           ; preds = %merge27
  %result46 = load i64, ptr %result, align 8, !dbg !54, !tbaa !5
  %istr47 = call i64 @__vela_i64_to_string(i64 %result46), !dbg !54
  %concat48 = call i64 @__vela_string_concat(i64 %istr47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !54
  %info49 = load i64, ptr %info, align 8, !dbg !54, !tbaa !5
  %s.ptr50 = inttoptr i64 %info49 to ptr, !dbg !54
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !54
  %ret52 = load i64, ptr %field51, align 8, !dbg !54
  %call53 = call i64 @type_name(i64 %ret52), !dbg !54
  %concat54 = call i64 @__vela_string_concat(i64 %concat48, i64 %call53), !dbg !54
  store i64 %concat54, ptr %result, align 8, !dbg !54, !tbaa !5
  br label %merge45, !dbg !54

else44:                                           ; preds = %merge27
  br label %merge45, !dbg !54

merge45:                                          ; preds = %else44, %then43
  %ifval55 = phi i64 [ %concat54, %then43 ], [ 0, %else44 ], !dbg !54
  %result56 = load i64, ptr %result, align 8, !dbg !55, !tbaa !5
  ret i64 %result56, !dbg !55
}

define internal i64 @render_generic_inst(i64 %0) !dbg !47 {
entry:
  %info = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %info, align 8, !dbg !41
  %info1 = load i64, ptr %info, align 8, !dbg !46, !tbaa !5
  %s.ptr = inttoptr i64 %info1 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  %name = load i64, ptr %field, align 8, !dbg !46
  %concat = call i64 @__vela_string_concat(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !46
  %info2 = load i64, ptr %info, align 8, !dbg !46, !tbaa !5
  %s.ptr3 = inttoptr i64 %info2 to ptr, !dbg !46
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !46
  %args = load i64, ptr %field4, align 8, !dbg !46
  %call = call i64 @render_type_list(i64 %args), !dbg !46
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %call), !dbg !46
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !46
  ret i64 %concat6, !dbg !46
}

declare i64 @List.len(i64)

define internal i64 @render_type_list(i64 %0) !dbg !56 {
entry:
  %items = alloca i64, align 8, !dbg !59
  store i64 %0, ptr %items, align 8, !dbg !59
  %out = alloca i64, align 8, !dbg !63
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !63, !tbaa !5
    #dbg_declare(ptr %out, !58, !DIExpression(), !64)
  %items1 = load i64, ptr %items, align 8, !dbg !65, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %items1), !dbg !65
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
  br label %for.cond, !dbg !65

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !65
  %cmp = icmp slt i64 %i2, %tlen, !dbg !65
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !65, !tbaa !5
  %gt = icmp sgt i64 %i3, 0, !dbg !65
  %gt.i64 = zext i1 %gt to i64, !dbg !65
  %cond = trunc i64 %gt.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !66
  %i.next = add i64 %i.cur, 1, !dbg !66
  store i64 %i.next, ptr %i, align 8, !dbg !66
  br label %for.cond, !dbg !66

for.end:                                          ; preds = %for.cond
  %out9 = load i64, ptr %out, align 8, !dbg !67, !tbaa !5
  ret i64 %out9, !dbg !67

then:                                             ; preds = %for.body
  %out4 = load i64, ptr %out, align 8, !dbg !68, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !68
  store i64 %concat, ptr %out, align 8, !dbg !68, !tbaa !5
  br label %merge, !dbg !68

else:                                             ; preds = %for.body
  br label %merge, !dbg !68

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !68
  %out5 = load i64, ptr %out, align 8, !dbg !66, !tbaa !5
  %items6 = load i64, ptr %items, align 8, !dbg !66, !tbaa !5
  %i7 = load i64, ptr %i, align 8, !dbg !66, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %items6, i64 %i7), !dbg !66
  %call = call i64 @type_name(i64 %tget), !dbg !66
  %concat8 = call i64 @__vela_string_concat(i64 %out5, i64 %call), !dbg !66
  store i64 %concat8, ptr %out, align 8, !dbg !66, !tbaa !5
  br label %for.inc, !dbg !66
}

declare i64 @__typed_list_len(i64)

define internal i64 @render_string_list(i64 %0) !dbg !60 {
entry:
  %items = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %items, align 8, !dbg !55
  %out = alloca i64, align 8, !dbg !69
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !69, !tbaa !5
    #dbg_declare(ptr %out, !62, !DIExpression(), !70)
  %items1 = load i64, ptr %items, align 8, !dbg !71, !tbaa !5
  %tlen = call i64 @__typed_list_len(i64 %items1), !dbg !71
  %i = alloca i64, align 8, !dbg !71
  store i64 0, ptr %i, align 8, !dbg !71
  br label %for.cond, !dbg !71

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !71
  %cmp = icmp slt i64 %i2, %tlen, !dbg !71
  br i1 %cmp, label %for.body, label %for.end, !dbg !71

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !71, !tbaa !5
  %gt = icmp sgt i64 %i3, 0, !dbg !71
  %gt.i64 = zext i1 %gt to i64, !dbg !71
  %cond = trunc i64 %gt.i64 to i1, !dbg !71
  br i1 %cond, label %then, label %else, !dbg !71

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !72
  %i.next = add i64 %i.cur, 1, !dbg !72
  store i64 %i.next, ptr %i, align 8, !dbg !72
  br label %for.cond, !dbg !72

for.end:                                          ; preds = %for.cond
  %out9 = load i64, ptr %out, align 8, !dbg !59, !tbaa !5
  ret i64 %out9, !dbg !59

then:                                             ; preds = %for.body
  %out4 = load i64, ptr %out, align 8, !dbg !73, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !73
  store i64 %concat, ptr %out, align 8, !dbg !73, !tbaa !5
  br label %merge, !dbg !73

else:                                             ; preds = %for.body
  br label %merge, !dbg !73

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !73
  %out5 = load i64, ptr %out, align 8, !dbg !72, !tbaa !5
  %items6 = load i64, ptr %items, align 8, !dbg !72, !tbaa !5
  %i7 = load i64, ptr %i, align 8, !dbg !72, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %items6, i64 %i7), !dbg !72
  %istr = call i64 @__vela_i64_to_string(i64 %tget), !dbg !72
  %concat8 = call i64 @__vela_string_concat(i64 %out5, i64 %istr), !dbg !72
  store i64 %concat8, ptr %out, align 8, !dbg !72, !tbaa !5
  br label %for.inc, !dbg !72
}

define internal i64 @is_void_type(i64 %0) !dbg !74 {
entry:
  %t = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %t, align 8, !dbg !67
  %t1 = load i64, ptr %t, align 8, !dbg !67, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !67
  store i64 0, ptr %match.res, align 8, !dbg !67
  %tag = and i64 %t1, 255, !dbg !67
  %match.cmp = icmp eq i64 %tag, 1, !dbg !67
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !67

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !75
  ret i64 %match.val, !dbg !75

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !76

match.next:                                       ; preds = %entry
  br label %match.arm2, !dbg !76

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !75
}

declare i64 @__typed_list_get_8(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_eq", linkageName: "str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 86, column: 9, scope: !2)
!10 = !DILocation(line: 88, column: 5, scope: !2)
!11 = !DILocation(line: 90, column: 13, scope: !2)
!12 = !DILocation(line: 93, column: 5, scope: !2)
!13 = distinct !DISubprogram(name: "starts_with", linkageName: "starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!14 = !{!15}
!15 = !DILocalVariable(name: "i", scope: !13, file: !1, line: 98, type: !16)
!16 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!17 = !DILocation(line: 97, column: 33, scope: !13)
!18 = !DILocation(line: 98, column: 5, scope: !13)
!19 = !DILocation(line: 98, scope: !13)
!20 = !DILocation(line: 99, column: 5, scope: !13)
!21 = !DILocation(line: 103, column: 5, scope: !13)
!22 = !DILocation(line: 100, column: 32, scope: !13)
!23 = !DILocation(line: 101, column: 11, scope: !13)
!24 = distinct !DISubprogram(name: "type_name", linkageName: "type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 148, column: 13, scope: !24)
!26 = !DILocation(line: 109, column: 13, scope: !24)
!27 = !DILocation(line: 112, column: 13, scope: !24)
!28 = !DILocation(line: 118, column: 13, scope: !24)
!29 = !DILocation(line: 116, column: 17, scope: !24)
!30 = !DILocation(line: 121, column: 13, scope: !24)
!31 = !DILocation(line: 124, column: 13, scope: !24)
!32 = !DILocation(line: 127, column: 13, scope: !24)
!33 = !DILocation(line: 130, column: 13, scope: !24)
!34 = !DILocation(line: 133, column: 13, scope: !24)
!35 = !DILocation(line: 136, column: 13, scope: !24)
!36 = !DILocation(line: 142, column: 13, scope: !24)
!37 = !DILocation(line: 140, column: 17, scope: !24)
!38 = !DILocation(line: 145, column: 13, scope: !24)
!39 = distinct !DISubprogram(name: "render_named_type", linkageName: "render_named_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 155, column: 9, scope: !39)
!41 = !DILocation(line: 157, column: 5, scope: !39)
!42 = distinct !DISubprogram(name: "render_func_type", linkageName: "render_func_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45}
!44 = !DILocalVariable(name: "prefix", scope: !42, file: !1, line: 165, type: !16)
!45 = !DILocalVariable(name: "result", scope: !42, file: !1, line: 170, type: !16)
!46 = !DILocation(line: 161, column: 5, scope: !47)
!47 = distinct !DISubprogram(name: "render_generic_inst", linkageName: "render_generic_inst", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!48 = !DILocation(line: 165, column: 5, scope: !42)
!49 = !DILocation(line: 165, scope: !42)
!50 = !DILocation(line: 167, column: 16, scope: !42)
!51 = !DILocation(line: 170, column: 5, scope: !42)
!52 = !DILocation(line: 170, scope: !42)
!53 = !DILocation(line: 172, column: 16, scope: !42)
!54 = !DILocation(line: 175, column: 16, scope: !42)
!55 = !DILocation(line: 177, column: 5, scope: !42)
!56 = distinct !DISubprogram(name: "render_type_list", linkageName: "render_type_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58}
!58 = !DILocalVariable(name: "out", scope: !56, file: !1, line: 192, type: !16)
!59 = !DILocation(line: 188, column: 5, scope: !60)
!60 = distinct !DISubprogram(name: "render_string_list", linkageName: "render_string_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62}
!62 = !DILocalVariable(name: "out", scope: !60, file: !1, line: 181, type: !16)
!63 = !DILocation(line: 192, column: 5, scope: !56)
!64 = !DILocation(line: 192, scope: !56)
!65 = !DILocation(line: 193, column: 5, scope: !56)
!66 = !DILocation(line: 197, column: 13, scope: !56)
!67 = !DILocation(line: 199, column: 5, scope: !56)
!68 = !DILocation(line: 195, column: 17, scope: !56)
!69 = !DILocation(line: 181, column: 5, scope: !60)
!70 = !DILocation(line: 181, scope: !60)
!71 = !DILocation(line: 182, column: 5, scope: !60)
!72 = !DILocation(line: 186, column: 13, scope: !60)
!73 = !DILocation(line: 184, column: 17, scope: !60)
!74 = distinct !DISubprogram(name: "is_void_type", linkageName: "is_void_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!75 = !DILocation(line: 208, column: 13, scope: !74)
!76 = !DILocation(line: 205, column: 13, scope: !74)
