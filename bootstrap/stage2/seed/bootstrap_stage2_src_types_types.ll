; ModuleID = 'bootstrap/stage2/src/types/types.vl'
source_filename = "bootstrap/stage2/src/types/types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%enum.Type = type { i8, i64 }

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"&mut \00" }>
@.vstr.2 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"type_name(&r.elem)}\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"&\00" }>
@.vstr.4 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"type_name(&r.elem)}\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"&[\00" }>
@.vstr.6 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"type_name(&s.elem)}\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.9 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.10 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"type_name(&a.elem)}\00" }>
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.12 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"render_type_list(&tp.bounds)}\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"<error>\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.15 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"render_string_list(type_params)}\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.17 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.18 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"render_type_list(&info.args)}\00" }>
@.vstr.19 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fn\00" }>
@.vstr.21 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"<\00" }>
@.vstr.22 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"render_string_list(&info.type_params)}\00" }>
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c">\00" }>
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"(\00" }>
@.vstr.25 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"render_type_list(&info.params)}\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" ![\00" }>
@.vstr.28 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"render_string_list(&info.effects)}\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.30 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c" \00" }>
@.vstr.31 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"type_name(&info.ret)}\00" }>
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"items[i]}\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.37 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"type_name(&items[i])}\00" }>

define ptr @Type.Prim(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 0, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

declare noalias ptr @malloc(i32)

define ptr @Type.Void() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 1, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define ptr @Type.Ref(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 2, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.Slice(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 3, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.Array(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 4, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.Struct(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 5, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.Enum(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 6, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.Func(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 7, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.GenericInst(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 8, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.TypeParam(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 9, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.Trait(i64 %0) {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 10, ptr %tag.ptr, align 1
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 1
  store i64 %0, ptr %pay.ptr, align 8
  ret ptr %enum.mem
}

define ptr @Type.Error() {
entry:
  %enum.mem = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr (%enum.Type, ptr null, i32 1) to i32))
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %enum.mem, i32 0, i32 0
  store i8 11, ptr %tag.ptr, align 1
  ret ptr %enum.mem
}

define i64 @PrimType.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @PrimType.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefTypeInfo.__field_get_mutable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %mutable = load i64, ptr %f.ptr, align 8
  ret i64 %mutable
}

define i64 @RefTypeInfo.__field_set_mutable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RefTypeInfo.__field_get_elem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @RefTypeInfo.__field_set_elem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SliceTypeInfo.__field_get_elem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @SliceTypeInfo.__field_set_elem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayTypeInfo.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @ArrayTypeInfo.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ArrayTypeInfo.__field_get_elem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %elem = load i64, ptr %f.ptr, align 8
  ret i64 %elem
}

define i64 @ArrayTypeInfo.__field_set_elem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructTypeInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @StructTypeInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructTypeInfo.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @StructTypeInfo.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @StructTypeInfo.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @StructTypeInfo.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FieldInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInfo.__field_get_typ(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %typ = load i64, ptr %f.ptr, align 8
  ret i64 %typ
}

define i64 @FieldInfo.__field_set_typ(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FieldInfo.__field_get_has_default(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_default = load i64, ptr %f.ptr, align 8
  ret i64 %has_default
}

define i64 @FieldInfo.__field_set_has_default(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumTypeInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @EnumTypeInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumTypeInfo.__field_get_variants(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %variants = load i64, ptr %f.ptr, align 8
  ret i64 %variants
}

define i64 @EnumTypeInfo.__field_set_variants(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @EnumTypeInfo.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @EnumTypeInfo.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @VariantInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VariantInfo.__field_get_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %types = load i64, ptr %f.ptr, align 8
  ret i64 %types
}

define i64 @VariantInfo.__field_set_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FuncTypeInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %params = load i64, ptr %f.ptr, align 8
  ret i64 %params
}

define i64 @FuncTypeInfo.__field_set_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_ret(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %ret = load i64, ptr %f.ptr, align 8
  ret i64 %ret
}

define i64 @FuncTypeInfo.__field_set_ret(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @FuncTypeInfo.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuncTypeInfo.__field_get_effects(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %effects = load i64, ptr %f.ptr, align 8
  ret i64 %effects
}

define i64 @FuncTypeInfo.__field_set_effects(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @GenericInstInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @GenericInstInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @GenericInstInfo.__field_get_args(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %args = load i64, ptr %f.ptr, align 8
  ret i64 %args
}

define i64 @GenericInstInfo.__field_set_args(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeParamInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TypeParamInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TypeParamInfo.__field_get_bounds(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %bounds = load i64, ptr %f.ptr, align 8
  ret i64 %bounds
}

define i64 @TypeParamInfo.__field_set_bounds(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitTypeInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @TraitTypeInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitTypeInfo.__field_get_methods(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %methods = load i64, ptr %f.ptr, align 8
  ret i64 %methods
}

define i64 @TraitTypeInfo.__field_set_methods(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @TraitTypeInfo.__field_get_type_params(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %type_params = load i64, ptr %f.ptr, align 8
  ret i64 %type_params
}

define i64 @TraitTypeInfo.__field_set_type_params(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i1 @str_eq(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8
  %v.i64 = ptrtoint ptr %a1 to i64
  %call = call i64 @len(i64 %v.i64)
  %b2 = load ptr, ptr %b, align 8
  %v.i643 = ptrtoint ptr %b2 to i64
  %call4 = call i64 @len(i64 %v.i643)
  %ne = icmp ne i64 %call, %call4
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 false, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %a5 = load ptr, ptr %a, align 8, !dbg !6
  %v.i646 = ptrtoint ptr %a5 to i64, !dbg !6
  %call7 = call i64 @len(i64 %v.i646), !dbg !6
  %i = alloca i64, align 8, !dbg !6
  store i64 0, ptr %i, align 8, !dbg !6
  br label %for.cond, !dbg !6

for.cond:                                         ; preds = %for.inc, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !6
  %cmp = icmp slt i64 %i8, %call7, !dbg !6
  br i1 %cmp, label %for.body, label %for.end, !dbg !6

for.body:                                         ; preds = %for.cond
  %a9 = load ptr, ptr %a, align 8, !dbg !6
  %v.i6410 = ptrtoint ptr %a9 to i64, !dbg !6
  %i11 = load i64, ptr %i, align 8, !dbg !6
  %chr = call i64 @byte_at(i64 %v.i6410, i64 %i11), !dbg !6
  %b12 = load ptr, ptr %b, align 8, !dbg !6
  %v.i6413 = ptrtoint ptr %b12 to i64, !dbg !6
  %i14 = load i64, ptr %i, align 8, !dbg !6
  %chr15 = call i64 @byte_at(i64 %v.i6413, i64 %i14), !dbg !6
  %ne16 = icmp ne i64 %chr, %chr15, !dbg !6
  %ne.i6417 = zext i1 %ne16 to i64, !dbg !6
  %cond18 = trunc i64 %ne.i6417 to i1, !dbg !6
  br i1 %cond18, label %then19, label %else20, !dbg !6

for.inc:                                          ; preds = %merge21
  %i.cur = load i64, ptr %i, align 8, !dbg !7
  %i.next = add i64 %i.cur, 1, !dbg !7
  store i64 %i.next, ptr %i, align 8, !dbg !7
  br label %for.cond, !dbg !7

for.end:                                          ; preds = %for.cond
  ret i1 true, !dbg !8

then19:                                           ; preds = %for.body
  ret i1 false, !dbg !7

else20:                                           ; preds = %for.body
  br label %merge21, !dbg !7

merge21:                                          ; preds = %else20
  br label %for.inc, !dbg !7
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i1 @starts_with(ptr %0, ptr %1) !dbg !9 {
entry:
  %s = alloca ptr, align 8, !dbg !8
  store ptr %0, ptr %s, align 8, !dbg !8
  %prefix = alloca ptr, align 8, !dbg !8
  store ptr %1, ptr %prefix, align 8, !dbg !8
  %prefix1 = load ptr, ptr %prefix, align 8, !dbg !8
  %v.i64 = ptrtoint ptr %prefix1 to i64, !dbg !8
  %call = call i64 @len(i64 %v.i64), !dbg !8
  %s2 = load ptr, ptr %s, align 8, !dbg !8
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !8
  %call4 = call i64 @len(i64 %v.i643), !dbg !8
  %gt = icmp sgt i64 %call, %call4, !dbg !8
  %gt.i64 = zext i1 %gt to i64, !dbg !8
  %cond = trunc i64 %gt.i64 to i1, !dbg !8
  br i1 %cond, label %then, label %else, !dbg !8

then:                                             ; preds = %entry
  ret i1 false, !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !14
  store i64 0, ptr %i, align 8, !dbg !14
    #dbg_declare(ptr %i, !11, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge20, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !16
  %prefix6 = load ptr, ptr %prefix, align 8, !dbg !16
  %v.i647 = ptrtoint ptr %prefix6 to i64, !dbg !16
  %call8 = call i64 @len(i64 %v.i647), !dbg !16
  %lt = icmp slt i64 %i5, %call8, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond9, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %s10 = load ptr, ptr %s, align 8, !dbg !16
  %v.i6411 = ptrtoint ptr %s10 to i64, !dbg !16
  %i12 = load i64, ptr %i, align 8, !dbg !16
  %chr = call i64 @byte_at(i64 %v.i6411, i64 %i12), !dbg !16
  %prefix13 = load ptr, ptr %prefix, align 8, !dbg !16
  %v.i6414 = ptrtoint ptr %prefix13 to i64, !dbg !16
  %i15 = load i64, ptr %i, align 8, !dbg !16
  %chr16 = call i64 @byte_at(i64 %v.i6414, i64 %i15), !dbg !16
  %ne = icmp ne i64 %chr, %chr16, !dbg !16
  %ne.i64 = zext i1 %ne to i64, !dbg !16
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !16
  br i1 %cond17, label %then18, label %else19, !dbg !16

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !17

then18:                                           ; preds = %while.body
  ret i1 false, !dbg !18

else19:                                           ; preds = %while.body
  br label %merge20, !dbg !18

merge20:                                          ; preds = %else19
  %i21 = load i64, ptr %i, align 8, !dbg !19
  %add = add i64 %i21, 1, !dbg !19
  store i64 %add, ptr %i, align 8, !dbg !19
  br label %while.cond, !dbg !19
}

define ptr @type_name(ptr %0) !dbg !20 {
entry:
  %t = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %t, align 8, !dbg !17
  %t1 = load ptr, ptr %t, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !17
  %match.res = alloca i64, align 8, !dbg !17
  store i64 0, ptr %match.res, align 8, !dbg !17
  %is.null = icmp eq i64 %v.i64, 0, !dbg !17
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !17

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !17
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr, i32 0, i32 0, !dbg !17
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !17
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !17
  br label %tag.done, !dbg !17

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !17
  br label %tag.done, !dbg !17

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !17
  %match.cmp = icmp eq i64 %tag, 0, !dbg !17
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !17

match.end:                                        ; preds = %match.next117
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  %ret.ptr134 = inttoptr i64 %match.val to ptr, !dbg !21
  ret ptr %ret.ptr134, !dbg !21

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !17
  %pay.ptr = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr2, i32 0, i32 1, !dbg !17
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !17
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !22
  %name = load i64, ptr %field, align 8, !dbg !22
  %ret.ptr = inttoptr i64 %name to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22

match.next:                                       ; preds = %tag.done
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  %subj.ptr28 = inttoptr i64 %v.i64 to ptr, !dbg !23
  %pay.ptr9 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr28, i32 0, i32 1, !dbg !23
  %payload10 = load i64, ptr %pay.ptr9, align 8, !dbg !23
  %s.ptr11 = inttoptr i64 %payload10 to ptr, !dbg !23
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !23
  %mutable = load i64, ptr %field12, align 8, !dbg !23
  %cond = trunc i64 %mutable to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

match.next7:                                      ; preds = %match.next4
  %match.cmp18 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !24

then:                                             ; preds = %match.arm5
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !25
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !25
  %ret.ptr13 = inttoptr i64 %concat.i64 to ptr, !dbg !25
  ret ptr %ret.ptr13, !dbg !25

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %concat14 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !24
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !24
  %ret.ptr16 = inttoptr i64 %concat.i6415 to ptr, !dbg !24
  ret ptr %ret.ptr16, !dbg !24

match.arm17:                                      ; preds = %match.next7
  %subj.ptr220 = inttoptr i64 %v.i64 to ptr, !dbg !24
  %pay.ptr21 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr220, i32 0, i32 1, !dbg !24
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !24
  %concat23 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !26
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !26
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !26
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !26
  %ret.ptr27 = inttoptr i64 %concat.i6426 to ptr, !dbg !26
  ret ptr %ret.ptr27, !dbg !26

match.next19:                                     ; preds = %match.next7
  %match.cmp29 = icmp eq i64 %tag, 4, !dbg !26
  br i1 %match.cmp29, label %match.arm28, label %match.next30, !dbg !26

match.arm28:                                      ; preds = %match.next19
  %subj.ptr231 = inttoptr i64 %v.i64 to ptr, !dbg !26
  %pay.ptr32 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr231, i32 0, i32 1, !dbg !26
  %payload33 = load i64, ptr %pay.ptr32, align 8, !dbg !26
  %field34 = call i64 @ArrayTypeInfo.__field_get_size(i64 %payload33), !dbg !27
  %istr = call ptr @__vela_i64_to_string(i64 %field34), !dbg !27
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !27
  %concat35 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !27
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !27
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !27
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !27
  %concat39 = call ptr @__vela_string_concat(i64 %concat.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !27
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !27
  %ret.ptr41 = inttoptr i64 %concat.i6440 to ptr, !dbg !27
  ret ptr %ret.ptr41, !dbg !27

match.next30:                                     ; preds = %match.next19
  %match.cmp43 = icmp eq i64 %tag, 5, !dbg !27
  br i1 %match.cmp43, label %match.arm42, label %match.next44, !dbg !27

match.arm42:                                      ; preds = %match.next30
  %subj.ptr245 = inttoptr i64 %v.i64 to ptr, !dbg !27
  %pay.ptr46 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr245, i32 0, i32 1, !dbg !27
  %payload47 = load i64, ptr %pay.ptr46, align 8, !dbg !27
  %s.ptr48 = inttoptr i64 %payload47 to ptr, !dbg !28
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !28
  %name50 = load i64, ptr %field49, align 8, !dbg !28
  %s.ptr51 = inttoptr i64 %payload47 to ptr, !dbg !28
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !28
  %type_params = load i64, ptr %field52, align 8, !dbg !28
  %a.ptr = inttoptr i64 %name50 to ptr, !dbg !28
  %a.ptr53 = inttoptr i64 %type_params to ptr, !dbg !28
  %call = call ptr @render_named_type(ptr %a.ptr, ptr %a.ptr53), !dbg !28
  %r.nat = ptrtoint ptr %call to i64, !dbg !28
  %ret.ptr54 = inttoptr i64 %r.nat to ptr, !dbg !28
  ret ptr %ret.ptr54, !dbg !28

match.next44:                                     ; preds = %match.next30
  %match.cmp56 = icmp eq i64 %tag, 6, !dbg !28
  br i1 %match.cmp56, label %match.arm55, label %match.next57, !dbg !28

match.arm55:                                      ; preds = %match.next44
  %subj.ptr258 = inttoptr i64 %v.i64 to ptr, !dbg !28
  %pay.ptr59 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr258, i32 0, i32 1, !dbg !28
  %payload60 = load i64, ptr %pay.ptr59, align 8, !dbg !28
  %s.ptr61 = inttoptr i64 %payload60 to ptr, !dbg !29
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !29
  %name63 = load i64, ptr %field62, align 8, !dbg !29
  %s.ptr64 = inttoptr i64 %payload60 to ptr, !dbg !29
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !29
  %type_params66 = load i64, ptr %field65, align 8, !dbg !29
  %a.ptr67 = inttoptr i64 %name63 to ptr, !dbg !29
  %a.ptr68 = inttoptr i64 %type_params66 to ptr, !dbg !29
  %call69 = call ptr @render_named_type(ptr %a.ptr67, ptr %a.ptr68), !dbg !29
  %r.nat70 = ptrtoint ptr %call69 to i64, !dbg !29
  %ret.ptr71 = inttoptr i64 %r.nat70 to ptr, !dbg !29
  ret ptr %ret.ptr71, !dbg !29

match.next57:                                     ; preds = %match.next44
  %match.cmp73 = icmp eq i64 %tag, 7, !dbg !29
  br i1 %match.cmp73, label %match.arm72, label %match.next74, !dbg !29

match.arm72:                                      ; preds = %match.next57
  %subj.ptr275 = inttoptr i64 %v.i64 to ptr, !dbg !29
  %pay.ptr76 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr275, i32 0, i32 1, !dbg !29
  %payload77 = load i64, ptr %pay.ptr76, align 8, !dbg !29
  %a.ptr78 = inttoptr i64 %payload77 to ptr, !dbg !30
  %call79 = call ptr @render_func_type(ptr %a.ptr78), !dbg !30
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !30
  %ret.ptr81 = inttoptr i64 %r.nat80 to ptr, !dbg !30
  ret ptr %ret.ptr81, !dbg !30

match.next74:                                     ; preds = %match.next57
  %match.cmp83 = icmp eq i64 %tag, 8, !dbg !30
  br i1 %match.cmp83, label %match.arm82, label %match.next84, !dbg !30

match.arm82:                                      ; preds = %match.next74
  %subj.ptr285 = inttoptr i64 %v.i64 to ptr, !dbg !30
  %pay.ptr86 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr285, i32 0, i32 1, !dbg !30
  %payload87 = load i64, ptr %pay.ptr86, align 8, !dbg !30
  %a.ptr88 = inttoptr i64 %payload87 to ptr, !dbg !31
  %call89 = call ptr @render_generic_inst(ptr %a.ptr88), !dbg !31
  %r.nat90 = ptrtoint ptr %call89 to i64, !dbg !31
  %ret.ptr91 = inttoptr i64 %r.nat90 to ptr, !dbg !31
  ret ptr %ret.ptr91, !dbg !31

match.next84:                                     ; preds = %match.next74
  %match.cmp93 = icmp eq i64 %tag, 9, !dbg !31
  br i1 %match.cmp93, label %match.arm92, label %match.next94, !dbg !31

match.arm92:                                      ; preds = %match.next84
  %subj.ptr295 = inttoptr i64 %v.i64 to ptr, !dbg !31
  %pay.ptr96 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr295, i32 0, i32 1, !dbg !31
  %payload97 = load i64, ptr %pay.ptr96, align 8, !dbg !31
  %s.ptr98 = inttoptr i64 %payload97 to ptr, !dbg !31
  %field99 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr98, i32 0, i32 1, !dbg !31
  %bounds = load i64, ptr %field99, align 8, !dbg !31
  %call100 = call i64 @List.len(i64 %bounds), !dbg !31
  %eq = icmp eq i64 %call100, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond101 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond101, label %then102, label %else103, !dbg !31

match.next94:                                     ; preds = %match.next84
  %match.cmp116 = icmp eq i64 %tag, 10, !dbg !32
  br i1 %match.cmp116, label %match.arm115, label %match.next117, !dbg !32

then102:                                          ; preds = %match.arm92
  %s.ptr105 = inttoptr i64 %payload97 to ptr, !dbg !33
  %field106 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr105, i32 0, i32 0, !dbg !33
  %name107 = load i64, ptr %field106, align 8, !dbg !33
  %ret.ptr108 = inttoptr i64 %name107 to ptr, !dbg !33
  ret ptr %ret.ptr108, !dbg !33

else103:                                          ; preds = %match.arm92
  br label %merge104, !dbg !33

merge104:                                         ; preds = %else103
  %field109 = call i64 @TypeParamInfo.__field_get_name(i64 %payload97), !dbg !32
  %concat110 = call ptr @__vela_string_concat(i64 %field109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !32
  %concat.i64111 = ptrtoint ptr %concat110 to i64, !dbg !32
  %concat112 = call ptr @__vela_string_concat(i64 %concat.i64111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !32
  %concat.i64113 = ptrtoint ptr %concat112 to i64, !dbg !32
  %ret.ptr114 = inttoptr i64 %concat.i64113 to ptr, !dbg !32
  ret ptr %ret.ptr114, !dbg !32

match.arm115:                                     ; preds = %match.next94
  %subj.ptr2118 = inttoptr i64 %v.i64 to ptr, !dbg !32
  %pay.ptr119 = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr2118, i32 0, i32 1, !dbg !32
  %payload120 = load i64, ptr %pay.ptr119, align 8, !dbg !32
  %s.ptr121 = inttoptr i64 %payload120 to ptr, !dbg !34
  %field122 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 0, !dbg !34
  %name123 = load i64, ptr %field122, align 8, !dbg !34
  %s.ptr124 = inttoptr i64 %payload120 to ptr, !dbg !34
  %field125 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 2, !dbg !34
  %type_params126 = load i64, ptr %field125, align 8, !dbg !34
  %a.ptr127 = inttoptr i64 %name123 to ptr, !dbg !34
  %a.ptr128 = inttoptr i64 %type_params126 to ptr, !dbg !34
  %call129 = call ptr @render_named_type(ptr %a.ptr127, ptr %a.ptr128), !dbg !34
  %r.nat130 = ptrtoint ptr %call129 to i64, !dbg !34
  %ret.ptr131 = inttoptr i64 %r.nat130 to ptr, !dbg !34
  ret ptr %ret.ptr131, !dbg !34

match.next117:                                    ; preds = %match.next94
  %match.cmp133 = icmp eq i64 %tag, 11, !dbg !34
  br i1 %match.cmp133, label %match.arm132, label %match.end, !dbg !34

match.arm132:                                     ; preds = %match.next117
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !21
}

declare ptr @__vela_string_concat(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

define internal ptr @render_named_type(ptr %0, ptr %1) !dbg !35 {
entry:
  %name = alloca ptr, align 8, !dbg !21
  store ptr %0, ptr %name, align 8, !dbg !21
  %type_params = alloca ptr, align 8, !dbg !21
  store ptr %1, ptr %type_params, align 8, !dbg !21
  %type_params1 = load i64, ptr %type_params, align 8, !dbg !21
  %call = call i64 @List.len(i64 %type_params1), !dbg !21
  %eq = icmp eq i64 %call, 0, !dbg !21
  %eq.i64 = zext i1 %eq to i64, !dbg !21
  %cond = trunc i64 %eq.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  %name2 = load ptr, ptr %name, align 8, !dbg !36
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !36
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %name3 = load ptr, ptr %name, align 8, !dbg !37
  %concat = call ptr @__vela_string_concat(ptr %name3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !37
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !37
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !37
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !37
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !37
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !37
  %ret.ptr8 = inttoptr i64 %concat.i647 to ptr, !dbg !37
  ret ptr %ret.ptr8, !dbg !37
}

define internal ptr @render_func_type(i64 %0) !dbg !38 {
entry:
  %info = alloca ptr, align 8, !dbg !42
  store i64 %0, ptr %info, align 8, !dbg !42
  %prefix = alloca ptr, align 8, !dbg !44
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !44
    #dbg_declare(ptr %prefix, !40, !DIExpression(), !45)
  %info1 = load ptr, ptr %info, align 8, !dbg !44
  %v.i64 = ptrtoint ptr %info1 to i64, !dbg !44
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !44
  %type_params = load i64, ptr %field, align 8, !dbg !44
  %call = call i64 @List.len(i64 %type_params), !dbg !44
  %gt = icmp sgt i64 %call, 0, !dbg !44
  %gt.i64 = zext i1 %gt to i64, !dbg !44
  %cond = trunc i64 %gt.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !46
  %concat = call ptr @__vela_string_concat(ptr %prefix2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !46
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !46
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !46
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !46
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !46
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !46
  store i64 %concat.i646, ptr %prefix, align 8, !dbg !46
  br label %merge, !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i646, %then ], [ 0, %else ], !dbg !46
  %result = alloca ptr, align 8, !dbg !47
  %prefix7 = load ptr, ptr %prefix, align 8, !dbg !47
  %concat8 = call ptr @__vela_string_concat(ptr %prefix7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !47
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !47
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !47
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !47
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !47
  store i64 %concat.i6413, ptr %result, align 8, !dbg !47
    #dbg_declare(ptr %result, !41, !DIExpression(), !48)
  %info14 = load ptr, ptr %info, align 8, !dbg !47
  %v.i6415 = ptrtoint ptr %info14 to i64, !dbg !47
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !47
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 4, !dbg !47
  %effects = load i64, ptr %field17, align 8, !dbg !47
  %call18 = call i64 @List.len(i64 %effects), !dbg !47
  %gt19 = icmp sgt i64 %call18, 0, !dbg !47
  %gt.i6420 = zext i1 %gt19 to i64, !dbg !47
  %cond21 = trunc i64 %gt.i6420 to i1, !dbg !47
  br i1 %cond21, label %then22, label %else23, !dbg !47

then22:                                           ; preds = %merge
  %result25 = load ptr, ptr %result, align 8, !dbg !49
  %concat26 = call ptr @__vela_string_concat(ptr %result25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !49
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !49
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !49
  store i64 %concat.i6431, ptr %result, align 8, !dbg !49
  br label %merge24, !dbg !49

else23:                                           ; preds = %merge
  br label %merge24, !dbg !49

merge24:                                          ; preds = %else23, %then22
  %ifval32 = phi i64 [ %concat.i6431, %then22 ], [ 0, %else23 ], !dbg !49
  %info33 = load ptr, ptr %info, align 8, !dbg !49
  %v.i6434 = ptrtoint ptr %info33 to i64, !dbg !49
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !49
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !49
  %ret = load i64, ptr %field36, align 8, !dbg !49
  %a.ptr = inttoptr i64 %ret to ptr, !dbg !49
  %call37 = call i1 @is_void_type(ptr %a.ptr), !dbg !49
  %p.nat = zext i1 %call37 to i64, !dbg !49
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !49
  %not = zext i1 %not.cmp to i64, !dbg !49
  %cond38 = trunc i64 %not to i1, !dbg !49
  br i1 %cond38, label %then39, label %else40, !dbg !49

then39:                                           ; preds = %merge24
  %result42 = load ptr, ptr %result, align 8, !dbg !50
  %concat43 = call ptr @__vela_string_concat(ptr %result42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !50
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !50
  %concat45 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !50
  %concat.i6446 = ptrtoint ptr %concat45 to i64, !dbg !50
  store i64 %concat.i6446, ptr %result, align 8, !dbg !50
  br label %merge41, !dbg !50

else40:                                           ; preds = %merge24
  br label %merge41, !dbg !50

merge41:                                          ; preds = %else40, %then39
  %ifval47 = phi i64 [ %concat.i6446, %then39 ], [ 0, %else40 ], !dbg !50
  %result48 = load ptr, ptr %result, align 8, !dbg !51
  %v.i6449 = ptrtoint ptr %result48 to i64, !dbg !51
  %ret.ptr = inttoptr i64 %v.i6449 to ptr, !dbg !51
  ret ptr %ret.ptr, !dbg !51
}

define internal ptr @render_generic_inst(i64 %0) !dbg !43 {
entry:
  %info = alloca ptr, align 8, !dbg !37
  store i64 %0, ptr %info, align 8, !dbg !37
  %info1 = load ptr, ptr %info, align 8, !dbg !42
  %field = call i64 @GenericInstInfo.__field_get_name(ptr %info1), !dbg !42
  %concat = call ptr @__vela_string_concat(i64 %field, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !42
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !42
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !42
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !42
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !42
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !42
  %ret.ptr = inttoptr i64 %concat.i645 to ptr, !dbg !42
  ret ptr %ret.ptr, !dbg !42
}

declare i64 @List.len(i64)

define internal i1 @is_void_type(ptr %0) !dbg !52 {
entry:
  %t = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %t, align 8, !dbg !53
  %t1 = load ptr, ptr %t, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %t1 to i64, !dbg !53
  %match.res = alloca i64, align 8, !dbg !53
  store i64 0, ptr %match.res, align 8, !dbg !53
  %is.null = icmp eq i64 %v.i64, 0, !dbg !53
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !53

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %tag.ptr = getelementptr inbounds nuw %enum.Type, ptr %subj.ptr, i32 0, i32 0, !dbg !53
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !53
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !53
  br label %tag.done, !dbg !53

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !53
  br label %tag.done, !dbg !53

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !53
  %match.cmp = icmp eq i64 %tag, 1, !dbg !53
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !53

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !57
  %r.i1 = trunc i64 %match.val to i1, !dbg !57
  ret i1 %r.i1, !dbg !57

match.arm:                                        ; preds = %tag.done
  ret i1 true, !dbg !58

match.next:                                       ; preds = %tag.done
  br label %match.arm2, !dbg !58

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !57
}

define internal ptr @render_string_list(ptr %0) !dbg !59 {
entry:
  %items = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %items, align 8, !dbg !51
  %out = alloca ptr, align 8, !dbg !62
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !62
    #dbg_declare(ptr %out, !61, !DIExpression(), !63)
  %items1 = load i64, ptr %items, align 8, !dbg !64
  %call = call i64 @List.len(i64 %items1), !dbg !64
  %i = alloca i64, align 8, !dbg !64
  store i64 0, ptr %i, align 8, !dbg !64
  br label %for.cond, !dbg !64

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !64
  %cmp = icmp slt i64 %i2, %call, !dbg !64
  br i1 %cmp, label %for.body, label %for.end, !dbg !64

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !64
  %gt = icmp sgt i64 %i3, 0, !dbg !64
  %gt.i64 = zext i1 %gt to i64, !dbg !64
  %cond = trunc i64 %gt.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !65
  %i.next = add i64 %i.cur, 1, !dbg !65
  store i64 %i.next, ptr %i, align 8, !dbg !65
  br label %for.cond, !dbg !65

for.end:                                          ; preds = %for.cond
  %out8 = load ptr, ptr %out, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %out8 to i64, !dbg !66
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !66
  ret ptr %ret.ptr, !dbg !66

then:                                             ; preds = %for.body
  %out4 = load ptr, ptr %out, align 8, !dbg !67
  %concat = call ptr @__vela_string_concat(ptr %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !67
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !67
  store i64 %concat.i64, ptr %out, align 8, !dbg !67
  br label %merge, !dbg !67

else:                                             ; preds = %for.body
  br label %merge, !dbg !67

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !67
  %out5 = load ptr, ptr %out, align 8, !dbg !65
  %concat6 = call ptr @__vela_string_concat(ptr %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !65
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !65
  store i64 %concat.i647, ptr %out, align 8, !dbg !65
  br label %for.inc, !dbg !65
}

define internal ptr @render_type_list(ptr %0) !dbg !54 {
entry:
  %items = alloca ptr, align 8, !dbg !66
  store ptr %0, ptr %items, align 8, !dbg !66
  %out = alloca ptr, align 8, !dbg !68
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !68
    #dbg_declare(ptr %out, !56, !DIExpression(), !69)
  %items1 = load i64, ptr %items, align 8, !dbg !70
  %call = call i64 @List.len(i64 %items1), !dbg !70
  %i = alloca i64, align 8, !dbg !70
  store i64 0, ptr %i, align 8, !dbg !70
  br label %for.cond, !dbg !70

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !70
  %cmp = icmp slt i64 %i2, %call, !dbg !70
  br i1 %cmp, label %for.body, label %for.end, !dbg !70

for.body:                                         ; preds = %for.cond
  %i3 = load i64, ptr %i, align 8, !dbg !70
  %gt = icmp sgt i64 %i3, 0, !dbg !70
  %gt.i64 = zext i1 %gt to i64, !dbg !70
  %cond = trunc i64 %gt.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !71
  %i.next = add i64 %i.cur, 1, !dbg !71
  store i64 %i.next, ptr %i, align 8, !dbg !71
  br label %for.cond, !dbg !71

for.end:                                          ; preds = %for.cond
  %out8 = load ptr, ptr %out, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %out8 to i64, !dbg !53
  %ret.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  ret ptr %ret.ptr, !dbg !53

then:                                             ; preds = %for.body
  %out4 = load ptr, ptr %out, align 8, !dbg !72
  %concat = call ptr @__vela_string_concat(ptr %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !72
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !72
  store i64 %concat.i64, ptr %out, align 8, !dbg !72
  br label %merge, !dbg !72

else:                                             ; preds = %for.body
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !72
  %out5 = load ptr, ptr %out, align 8, !dbg !71
  %concat6 = call ptr @__vela_string_concat(ptr %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !71
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !71
  store i64 %concat.i647, ptr %out, align 8, !dbg !71
  br label %for.inc, !dbg !71
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "str_eq", linkageName: "str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 86, column: 9, scope: !2)
!6 = !DILocation(line: 88, column: 5, scope: !2)
!7 = !DILocation(line: 90, column: 13, scope: !2)
!8 = !DILocation(line: 93, column: 5, scope: !2)
!9 = distinct !DISubprogram(name: "starts_with", linkageName: "starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !10)
!10 = !{!11}
!11 = !DILocalVariable(name: "i", scope: !9, file: !1, line: 98, type: !12)
!12 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!13 = !DILocation(line: 97, column: 33, scope: !9)
!14 = !DILocation(line: 98, column: 5, scope: !9)
!15 = !DILocation(line: 98, scope: !9)
!16 = !DILocation(line: 99, column: 5, scope: !9)
!17 = !DILocation(line: 103, column: 5, scope: !9)
!18 = !DILocation(line: 100, column: 32, scope: !9)
!19 = !DILocation(line: 101, column: 11, scope: !9)
!20 = distinct !DISubprogram(name: "type_name", linkageName: "type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 148, column: 13, scope: !20)
!22 = !DILocation(line: 109, column: 13, scope: !20)
!23 = !DILocation(line: 112, column: 13, scope: !20)
!24 = !DILocation(line: 118, column: 13, scope: !20)
!25 = !DILocation(line: 116, column: 17, scope: !20)
!26 = !DILocation(line: 121, column: 13, scope: !20)
!27 = !DILocation(line: 124, column: 13, scope: !20)
!28 = !DILocation(line: 127, column: 13, scope: !20)
!29 = !DILocation(line: 130, column: 13, scope: !20)
!30 = !DILocation(line: 133, column: 13, scope: !20)
!31 = !DILocation(line: 136, column: 13, scope: !20)
!32 = !DILocation(line: 142, column: 13, scope: !20)
!33 = !DILocation(line: 140, column: 17, scope: !20)
!34 = !DILocation(line: 145, column: 13, scope: !20)
!35 = distinct !DISubprogram(name: "render_named_type", linkageName: "render_named_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 155, column: 9, scope: !35)
!37 = !DILocation(line: 157, column: 5, scope: !35)
!38 = distinct !DISubprogram(name: "render_func_type", linkageName: "render_func_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41}
!40 = !DILocalVariable(name: "prefix", scope: !38, file: !1, line: 165, type: !12)
!41 = !DILocalVariable(name: "result", scope: !38, file: !1, line: 170, type: !12)
!42 = !DILocation(line: 161, column: 5, scope: !43)
!43 = distinct !DISubprogram(name: "render_generic_inst", linkageName: "render_generic_inst", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!44 = !DILocation(line: 165, column: 5, scope: !38)
!45 = !DILocation(line: 165, scope: !38)
!46 = !DILocation(line: 167, column: 16, scope: !38)
!47 = !DILocation(line: 170, column: 5, scope: !38)
!48 = !DILocation(line: 170, scope: !38)
!49 = !DILocation(line: 172, column: 16, scope: !38)
!50 = !DILocation(line: 175, column: 16, scope: !38)
!51 = !DILocation(line: 177, column: 5, scope: !38)
!52 = distinct !DISubprogram(name: "is_void_type", linkageName: "is_void_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 199, column: 5, scope: !54)
!54 = distinct !DISubprogram(name: "render_type_list", linkageName: "render_type_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "out", scope: !54, file: !1, line: 192, type: !12)
!57 = !DILocation(line: 208, column: 13, scope: !52)
!58 = !DILocation(line: 205, column: 13, scope: !52)
!59 = distinct !DISubprogram(name: "render_string_list", linkageName: "render_string_list", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "out", scope: !59, file: !1, line: 181, type: !12)
!62 = !DILocation(line: 181, column: 5, scope: !59)
!63 = !DILocation(line: 181, scope: !59)
!64 = !DILocation(line: 182, column: 5, scope: !59)
!65 = !DILocation(line: 186, column: 13, scope: !59)
!66 = !DILocation(line: 188, column: 5, scope: !59)
!67 = !DILocation(line: 184, column: 17, scope: !59)
!68 = !DILocation(line: 192, column: 5, scope: !54)
!69 = !DILocation(line: 192, scope: !54)
!70 = !DILocation(line: 193, column: 5, scope: !54)
!71 = !DILocation(line: 197, column: 13, scope: !54)
!72 = !DILocation(line: 195, column: 17, scope: !54)
