; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/serde.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/serde.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"JsonSerializable\00" }>
@.vstr.1 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"JsonSerializable\00" }>
@.vstr.2 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"JsonSerializable\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"serialize\00" }>
@.vstr.4 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"JsonSerializable\00" }>
@.vstr.5 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"deserialize\00" }>
@.vstr.6 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"JsonSerializable\00" }>
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"JsonSerializable\00" }>
@.vstr.15 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.16 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @str_eq(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @json_format_string(i64)

declare i64 @json_format_number(i64)

declare i64 @json_format_bool(i64)

declare i64 @json_format_null()

declare i64 @json_dq_char()

declare i64 @json_build_new()

declare i64 @json_build_object_open(i64)

declare i64 @json_build_object_close(i64)

declare i64 @json_build_array_open(i64)

declare i64 @json_build_array_close(i64)

declare i64 @json_build_key(i64, i64)

declare i64 @json_build_string(i64, i64)

declare i64 @json_build_number(i64, i64)

declare i64 @json_build_bool(i64, i64)

declare i64 @json_build_finish(i64)

declare i64 @json_object_get_string(i64, i64)

declare i64 @json_object_get_int(i64, i64)

declare i64 @json_object_get_bool(i64, i64)

declare i64 @json_object_has(i64, i64)

define i64 @SerdeRegistry.__field_get_impl_type_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %impl_type_names = load i64, ptr %f.ptr, align 8
  ret i64 %impl_type_names
}

define i64 @SerdeRegistry.__field_set_impl_type_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_impl_trait_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %impl_trait_names = load i64, ptr %f.ptr, align 8
  ret i64 %impl_trait_names
}

define i64 @SerdeRegistry.__field_set_impl_trait_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_impl_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %impl_count = load i64, ptr %f.ptr, align 8
  ret i64 %impl_count
}

define i64 @SerdeRegistry.__field_set_impl_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_method_type_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %method_type_names = load i64, ptr %f.ptr, align 8
  ret i64 %method_type_names
}

define i64 @SerdeRegistry.__field_set_method_type_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_method_trait_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %method_trait_names = load i64, ptr %f.ptr, align 8
  ret i64 %method_trait_names
}

define i64 @SerdeRegistry.__field_set_method_trait_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_method_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %method_names = load i64, ptr %f.ptr, align 8
  ret i64 %method_names
}

define i64 @SerdeRegistry.__field_set_method_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_method_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %method_count = load i64, ptr %f.ptr, align 8
  ret i64 %method_count
}

define i64 @SerdeRegistry.__field_set_method_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_field_owner_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %field_owner_types = load i64, ptr %f.ptr, align 8
  ret i64 %field_owner_types
}

define i64 @SerdeRegistry.__field_set_field_owner_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_field_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %field_names = load i64, ptr %f.ptr, align 8
  ret i64 %field_names
}

define i64 @SerdeRegistry.__field_set_field_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_field_types(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %field_types = load i64, ptr %f.ptr, align 8
  ret i64 %field_types
}

define i64 @SerdeRegistry.__field_set_field_types(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_field_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %field_count = load i64, ptr %f.ptr, align 8
  ret i64 %field_count
}

define i64 @SerdeRegistry.__field_set_field_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_type_index_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %type_index_names = load i64, ptr %f.ptr, align 8
  ret i64 %type_index_names
}

define i64 @SerdeRegistry.__field_set_type_index_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_type_index_starts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %type_index_starts = load i64, ptr %f.ptr, align 8
  ret i64 %type_index_starts
}

define i64 @SerdeRegistry.__field_set_type_index_starts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_type_index_lengths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %type_index_lengths = load i64, ptr %f.ptr, align 8
  ret i64 %type_index_lengths
}

define i64 @SerdeRegistry.__field_set_type_index_lengths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SerdeRegistry.__field_get_type_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  %type_count = load i64, ptr %f.ptr, align 8
  ret i64 %type_count
}

define i64 @SerdeRegistry.__field_set_type_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @json_serde_registry_new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %call1 = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call1, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %call4 = call i64 @List.new(), !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %call4, ptr %field5, align 8, !dbg !5
  %call6 = call i64 @List.new(), !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %call6, ptr %field7, align 8, !dbg !5
  %call8 = call i64 @List.new(), !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 %call8, ptr %field9, align 8, !dbg !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field10, align 8, !dbg !5
  %call11 = call i64 @List.new(), !dbg !5
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !5
  store i64 %call11, ptr %field12, align 8, !dbg !5
  %call13 = call i64 @List.new(), !dbg !5
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !5
  store i64 %call13, ptr %field14, align 8, !dbg !5
  %call15 = call i64 @List.new(), !dbg !5
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !5
  store i64 %call15, ptr %field16, align 8, !dbg !5
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !5
  store i64 0, ptr %field17, align 8, !dbg !5
  %call18 = call i64 @List.new(), !dbg !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !5
  store i64 %call18, ptr %field19, align 8, !dbg !5
  %call20 = call i64 @List.new(), !dbg !5
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !5
  store i64 %call20, ptr %field21, align 8, !dbg !5
  %call22 = call i64 @List.new(), !dbg !5
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !5
  store i64 %call22, ptr %field23, align 8, !dbg !5
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !5
  store i64 0, ptr %field24, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @json_serde_register_type(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !6 {
entry:
  %reg = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %reg, align 8, !dbg !5
  %type_name = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %type_name, align 8, !dbg !5
  %fields = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %fields, align 8, !dbg !5
  %field_types = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %field_types, align 8, !dbg !5
  %already = alloca i64, align 8, !dbg !15
  store i64 0, ptr %already, align 8, !dbg !15, !tbaa !16
    #dbg_declare(ptr %already, !8, !DIExpression(), !20)
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21, !tbaa !16
    #dbg_declare(ptr %i, !10, !DIExpression(), !22)
  %reg1 = load i64, ptr %reg, align 8, !dbg !23, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !23
  %impl_count = load i64, ptr %field, align 8, !dbg !23
  %n = alloca i64, align 8, !dbg !23
  store i64 %impl_count, ptr %n, align 8, !dbg !23
    #dbg_declare(ptr %n, !11, !DIExpression(), !24)
  br label %while.cond, !dbg !25

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !25, !tbaa !16
  %lt = icmp slt i64 %i2, %impl_count, !dbg !25
  %lt.i64 = zext i1 %lt to i64, !dbg !25
  %cond = trunc i64 %lt.i64 to i1, !dbg !25
  br i1 %cond, label %while.body, label %while.end, !dbg !25

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !25, !tbaa !16
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !25
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !25
  %impl_type_names = load i64, ptr %field5, align 8, !dbg !25
  %i6 = load i64, ptr %i, align 8, !dbg !25, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %impl_type_names, i64 %i6), !dbg !25
  %type_name7 = load i64, ptr %type_name, align 8, !dbg !25, !tbaa !16
  %call = call i64 @str_eq(i64 %tget, i64 %type_name7), !dbg !25
  %cond8 = trunc i64 %call to i1, !dbg !25
  br i1 %cond8, label %then, label %else, !dbg !25

while.end:                                        ; preds = %while.cond
  %already21 = load i64, ptr %already, align 8, !dbg !26, !tbaa !16
  %eq = icmp eq i64 %already21, 0, !dbg !26
  %eq.i64 = zext i1 %eq to i64, !dbg !26
  %cond22 = trunc i64 %eq.i64 to i1, !dbg !26
  br i1 %cond22, label %then23, label %else24, !dbg !26

then:                                             ; preds = %while.body
  %reg9 = load i64, ptr %reg, align 8, !dbg !25, !tbaa !16
  %s.ptr10 = inttoptr i64 %reg9 to ptr, !dbg !25
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !25
  %impl_trait_names = load i64, ptr %field11, align 8, !dbg !25
  %i12 = load i64, ptr %i, align 8, !dbg !25, !tbaa !16
  %tget13 = call i64 @__typed_list_get_8(i64 %impl_trait_names, i64 %i12), !dbg !25
  %call14 = call i64 @str_eq(i64 %tget13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !25
  %cond15 = trunc i64 %call14 to i1, !dbg !25
  br i1 %cond15, label %then16, label %else17, !dbg !25

else:                                             ; preds = %while.body
  br label %merge, !dbg !27

merge:                                            ; preds = %else, %merge18
  %ifval19 = phi i64 [ %ifval, %merge18 ], [ 0, %else ], !dbg !27
  %i20 = load i64, ptr %i, align 8, !dbg !26, !tbaa !16
  %add = add i64 %i20, 1, !dbg !26
  store i64 %add, ptr %i, align 8, !dbg !26, !tbaa !16
  br label %while.cond, !dbg !26

then16:                                           ; preds = %then
  store i64 1, ptr %already, align 8, !dbg !27, !tbaa !16
  br label %merge18, !dbg !27

else17:                                           ; preds = %then
  br label %merge18, !dbg !27

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ 1, %then16 ], [ 0, %else17 ], !dbg !27
  br label %merge, !dbg !27

then23:                                           ; preds = %while.end
  %reg26 = load i64, ptr %reg, align 8, !dbg !26, !tbaa !16
  %s.ptr27 = inttoptr i64 %reg26 to ptr, !dbg !26
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !26
  %impl_type_names29 = load i64, ptr %field28, align 8, !dbg !26
  %type_name30 = load i64, ptr %type_name, align 8, !dbg !26, !tbaa !16
  %call31 = call i64 @List.push(i64 %impl_type_names29, i64 %type_name30), !dbg !26
  %reg32 = load i64, ptr %reg, align 8, !dbg !26, !tbaa !16
  %s.ptr33 = inttoptr i64 %reg32 to ptr, !dbg !26
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !26
  %impl_trait_names35 = load i64, ptr %field34, align 8, !dbg !26
  %call36 = call i64 @List.push(i64 %impl_trait_names35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !26
  %reg37 = load i64, ptr %reg, align 8, !dbg !28, !tbaa !16
  %s.ptr38 = inttoptr i64 %reg37 to ptr, !dbg !28
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !28
  %impl_count40 = load i64, ptr %field39, align 8, !dbg !28
  %add41 = add i64 %impl_count40, 1, !dbg !28
  %reg42 = load i64, ptr %reg, align 8, !dbg !28, !tbaa !16
  %s.ptr43 = inttoptr i64 %reg42 to ptr, !dbg !28
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !28
  store i64 %add41, ptr %field44, align 8, !dbg !28
  br label %merge25, !dbg !28

else24:                                           ; preds = %while.end
  br label %merge25, !dbg !28

merge25:                                          ; preds = %else24, %then23
  %ifval45 = phi i64 [ %add41, %then23 ], [ 0, %else24 ], !dbg !28
  %reg46 = load i64, ptr %reg, align 8, !dbg !28, !tbaa !16
  %type_name47 = load i64, ptr %type_name, align 8, !dbg !28, !tbaa !16
  %call48 = call i64 @json_serde_register_method_internal(i64 %reg46, i64 %type_name47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !28
  %reg49 = load i64, ptr %reg, align 8, !dbg !28, !tbaa !16
  %type_name50 = load i64, ptr %type_name, align 8, !dbg !28, !tbaa !16
  %call51 = call i64 @json_serde_register_method_internal(i64 %reg49, i64 %type_name50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !28
  %reg52 = load i64, ptr %reg, align 8, !dbg !29, !tbaa !16
  %s.ptr53 = inttoptr i64 %reg52 to ptr, !dbg !29
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 10, !dbg !29
  %field_count = load i64, ptr %field54, align 8, !dbg !29
  %start = alloca i64, align 8, !dbg !29
  store i64 %field_count, ptr %start, align 8, !dbg !29
    #dbg_declare(ptr %start, !12, !DIExpression(), !30)
  %fields55 = load i64, ptr %fields, align 8, !dbg !31, !tbaa !16
  %call56 = call i64 @List.len(i64 %fields55), !dbg !31
  %field_len = alloca i64, align 8, !dbg !31
  store i64 %call56, ptr %field_len, align 8, !dbg !31
    #dbg_declare(ptr %field_len, !13, !DIExpression(), !32)
  %fi = alloca i64, align 8, !dbg !33
  store i64 0, ptr %fi, align 8, !dbg !33, !tbaa !16
    #dbg_declare(ptr %fi, !14, !DIExpression(), !34)
  br label %while.cond57, !dbg !35

while.cond57:                                     ; preds = %while.body58, %merge25
  %fi60 = load i64, ptr %fi, align 8, !dbg !35, !tbaa !16
  %lt61 = icmp slt i64 %fi60, %call56, !dbg !35
  %lt.i6462 = zext i1 %lt61 to i64, !dbg !35
  %cond63 = trunc i64 %lt.i6462 to i1, !dbg !35
  br i1 %cond63, label %while.body58, label %while.end59, !dbg !35

while.body58:                                     ; preds = %while.cond57
  %reg64 = load i64, ptr %reg, align 8, !dbg !35, !tbaa !16
  %s.ptr65 = inttoptr i64 %reg64 to ptr, !dbg !35
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 7, !dbg !35
  %field_owner_types = load i64, ptr %field66, align 8, !dbg !35
  %type_name67 = load i64, ptr %type_name, align 8, !dbg !35, !tbaa !16
  %call68 = call i64 @List.push(i64 %field_owner_types, i64 %type_name67), !dbg !35
  %reg69 = load i64, ptr %reg, align 8, !dbg !35, !tbaa !16
  %s.ptr70 = inttoptr i64 %reg69 to ptr, !dbg !35
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 8, !dbg !35
  %field_names = load i64, ptr %field71, align 8, !dbg !35
  %fields72 = load i64, ptr %fields, align 8, !dbg !35, !tbaa !16
  %fi73 = load i64, ptr %fi, align 8, !dbg !35, !tbaa !16
  %tget74 = call i64 @__typed_list_get_8(i64 %fields72, i64 %fi73), !dbg !35
  %call75 = call i64 @List.push(i64 %field_names, i64 %tget74), !dbg !35
  %reg76 = load i64, ptr %reg, align 8, !dbg !35, !tbaa !16
  %s.ptr77 = inttoptr i64 %reg76 to ptr, !dbg !35
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 9, !dbg !35
  %field_types79 = load i64, ptr %field78, align 8, !dbg !35
  %field_types80 = load i64, ptr %field_types, align 8, !dbg !35, !tbaa !16
  %fi81 = load i64, ptr %fi, align 8, !dbg !35, !tbaa !16
  %tget82 = call i64 @__typed_list_get_8(i64 %field_types80, i64 %fi81), !dbg !35
  %call83 = call i64 @List.push(i64 %field_types79, i64 %tget82), !dbg !35
  %reg84 = load i64, ptr %reg, align 8, !dbg !36, !tbaa !16
  %s.ptr85 = inttoptr i64 %reg84 to ptr, !dbg !36
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 10, !dbg !36
  %field_count87 = load i64, ptr %field86, align 8, !dbg !36
  %add88 = add i64 %field_count87, 1, !dbg !36
  %reg89 = load i64, ptr %reg, align 8, !dbg !36, !tbaa !16
  %s.ptr90 = inttoptr i64 %reg89 to ptr, !dbg !36
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 10, !dbg !36
  store i64 %add88, ptr %field91, align 8, !dbg !36
  %fi92 = load i64, ptr %fi, align 8, !dbg !37, !tbaa !16
  %add93 = add i64 %fi92, 1, !dbg !37
  store i64 %add93, ptr %fi, align 8, !dbg !37, !tbaa !16
  br label %while.cond57, !dbg !37

while.end59:                                      ; preds = %while.cond57
  %reg94 = load i64, ptr %reg, align 8, !dbg !37, !tbaa !16
  %s.ptr95 = inttoptr i64 %reg94 to ptr, !dbg !37
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 11, !dbg !37
  %type_index_names = load i64, ptr %field96, align 8, !dbg !37
  %type_name97 = load i64, ptr %type_name, align 8, !dbg !37, !tbaa !16
  %call98 = call i64 @List.push(i64 %type_index_names, i64 %type_name97), !dbg !37
  %reg99 = load i64, ptr %reg, align 8, !dbg !37, !tbaa !16
  %s.ptr100 = inttoptr i64 %reg99 to ptr, !dbg !37
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 12, !dbg !37
  %type_index_starts = load i64, ptr %field101, align 8, !dbg !37
  %call102 = call i64 @List.push(i64 %type_index_starts, i64 %field_count), !dbg !37
  %reg103 = load i64, ptr %reg, align 8, !dbg !37, !tbaa !16
  %s.ptr104 = inttoptr i64 %reg103 to ptr, !dbg !37
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 13, !dbg !37
  %type_index_lengths = load i64, ptr %field105, align 8, !dbg !37
  %call106 = call i64 @List.push(i64 %type_index_lengths, i64 %call56), !dbg !37
  %reg107 = load i64, ptr %reg, align 8, !dbg !38, !tbaa !16
  %s.ptr108 = inttoptr i64 %reg107 to ptr, !dbg !38
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 14, !dbg !38
  %type_count = load i64, ptr %field109, align 8, !dbg !38
  %add110 = add i64 %type_count, 1, !dbg !38
  %reg111 = load i64, ptr %reg, align 8, !dbg !38, !tbaa !16
  %s.ptr112 = inttoptr i64 %reg111 to ptr, !dbg !38
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 14, !dbg !38
  store i64 %add110, ptr %field113, align 8, !dbg !38
  ret i64 0, !dbg !39
}

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @List.push(i64, i64)

define internal i64 @json_serde_register_method_internal(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !40 {
entry:
  %reg = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %reg, align 8, !dbg !44
  %type_name = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %type_name, align 8, !dbg !44
  %trait_name = alloca i64, align 8, !dbg !44
  store i64 %2, ptr %trait_name, align 8, !dbg !44
  %method_name = alloca i64, align 8, !dbg !44
  store i64 %3, ptr %method_name, align 8, !dbg !44
  %i = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i, align 8, !dbg !55, !tbaa !16
    #dbg_declare(ptr %i, !42, !DIExpression(), !56)
  %reg1 = load i64, ptr %reg, align 8, !dbg !57, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !57
  %method_count = load i64, ptr %field, align 8, !dbg !57
  %n = alloca i64, align 8, !dbg !57
  store i64 %method_count, ptr %n, align 8, !dbg !57
    #dbg_declare(ptr %n, !43, !DIExpression(), !58)
  br label %while.cond, !dbg !59

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !59, !tbaa !16
  %lt = icmp slt i64 %i2, %method_count, !dbg !59
  %lt.i64 = zext i1 %lt to i64, !dbg !59
  %cond = trunc i64 %lt.i64 to i1, !dbg !59
  br i1 %cond, label %while.body, label %while.end, !dbg !59

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !59, !tbaa !16
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !59
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !59
  %method_type_names = load i64, ptr %field5, align 8, !dbg !59
  %i6 = load i64, ptr %i, align 8, !dbg !59, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %method_type_names, i64 %i6), !dbg !59
  %type_name7 = load i64, ptr %type_name, align 8, !dbg !59, !tbaa !16
  %call = call i64 @str_eq(i64 %tget, i64 %type_name7), !dbg !59
  %cond8 = trunc i64 %call to i1, !dbg !59
  br i1 %cond8, label %then, label %else, !dbg !59

while.end:                                        ; preds = %while.cond
  %reg33 = load i64, ptr %reg, align 8, !dbg !60, !tbaa !16
  %s.ptr34 = inttoptr i64 %reg33 to ptr, !dbg !60
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !60
  %method_type_names36 = load i64, ptr %field35, align 8, !dbg !60
  %type_name37 = load i64, ptr %type_name, align 8, !dbg !60, !tbaa !16
  %call38 = call i64 @List.push(i64 %method_type_names36, i64 %type_name37), !dbg !60
  %reg39 = load i64, ptr %reg, align 8, !dbg !60, !tbaa !16
  %s.ptr40 = inttoptr i64 %reg39 to ptr, !dbg !60
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !60
  %method_trait_names42 = load i64, ptr %field41, align 8, !dbg !60
  %trait_name43 = load i64, ptr %trait_name, align 8, !dbg !60, !tbaa !16
  %call44 = call i64 @List.push(i64 %method_trait_names42, i64 %trait_name43), !dbg !60
  %reg45 = load i64, ptr %reg, align 8, !dbg !60, !tbaa !16
  %s.ptr46 = inttoptr i64 %reg45 to ptr, !dbg !60
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 5, !dbg !60
  %method_names48 = load i64, ptr %field47, align 8, !dbg !60
  %method_name49 = load i64, ptr %method_name, align 8, !dbg !60, !tbaa !16
  %call50 = call i64 @List.push(i64 %method_names48, i64 %method_name49), !dbg !60
  %reg51 = load i64, ptr %reg, align 8, !dbg !61, !tbaa !16
  %s.ptr52 = inttoptr i64 %reg51 to ptr, !dbg !61
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 6, !dbg !61
  %method_count54 = load i64, ptr %field53, align 8, !dbg !61
  %add55 = add i64 %method_count54, 1, !dbg !61
  %reg56 = load i64, ptr %reg, align 8, !dbg !61, !tbaa !16
  %s.ptr57 = inttoptr i64 %reg56 to ptr, !dbg !61
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 6, !dbg !61
  store i64 %add55, ptr %field58, align 8, !dbg !61
  ret i64 0, !dbg !62

then:                                             ; preds = %while.body
  %reg9 = load i64, ptr %reg, align 8, !dbg !59, !tbaa !16
  %s.ptr10 = inttoptr i64 %reg9 to ptr, !dbg !59
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !59
  %method_trait_names = load i64, ptr %field11, align 8, !dbg !59
  %i12 = load i64, ptr %i, align 8, !dbg !59, !tbaa !16
  %tget13 = call i64 @__typed_list_get_8(i64 %method_trait_names, i64 %i12), !dbg !59
  %trait_name14 = load i64, ptr %trait_name, align 8, !dbg !59, !tbaa !16
  %call15 = call i64 @str_eq(i64 %tget13, i64 %trait_name14), !dbg !59
  %cond16 = trunc i64 %call15 to i1, !dbg !59
  br i1 %cond16, label %then17, label %else18, !dbg !59

else:                                             ; preds = %while.body
  br label %merge, !dbg !63

merge:                                            ; preds = %else, %merge19
  %ifval31 = phi i64 [ %ifval, %merge19 ], [ 0, %else ], !dbg !63
  %i32 = load i64, ptr %i, align 8, !dbg !60, !tbaa !16
  %add = add i64 %i32, 1, !dbg !60
  store i64 %add, ptr %i, align 8, !dbg !60, !tbaa !16
  br label %while.cond, !dbg !60

then17:                                           ; preds = %then
  %reg20 = load i64, ptr %reg, align 8, !dbg !59, !tbaa !16
  %s.ptr21 = inttoptr i64 %reg20 to ptr, !dbg !59
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 5, !dbg !59
  %method_names = load i64, ptr %field22, align 8, !dbg !59
  %i23 = load i64, ptr %i, align 8, !dbg !59, !tbaa !16
  %tget24 = call i64 @__typed_list_get_8(i64 %method_names, i64 %i23), !dbg !59
  %method_name25 = load i64, ptr %method_name, align 8, !dbg !59, !tbaa !16
  %call26 = call i64 @str_eq(i64 %tget24, i64 %method_name25), !dbg !59
  %cond27 = trunc i64 %call26 to i1, !dbg !59
  br i1 %cond27, label %then28, label %else29, !dbg !59

else18:                                           ; preds = %then
  br label %merge19, !dbg !63

merge19:                                          ; preds = %else18, %merge30
  %ifval = phi i64 [ 0, %merge30 ], [ 0, %else18 ], !dbg !63
  br label %merge, !dbg !63

then28:                                           ; preds = %then17
  ret i64 0, !dbg !63

else29:                                           ; preds = %then17
  br label %merge30, !dbg !63

merge30:                                          ; preds = %else29
  br label %merge19, !dbg !63
}

declare i64 @List.len(i64)

define i64 @json_serde_register_field(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !45 {
entry:
  %reg = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %reg, align 8, !dbg !39
  %type_name = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %type_name, align 8, !dbg !39
  %field_name = alloca i64, align 8, !dbg !39
  store i64 %2, ptr %field_name, align 8, !dbg !39
  %field_type = alloca i64, align 8, !dbg !39
  store i64 %3, ptr %field_type, align 8, !dbg !39
  %type_idx = alloca i64, align 8, !dbg !64
  store i64 -1, ptr %type_idx, align 8, !dbg !64, !tbaa !16
    #dbg_declare(ptr %type_idx, !47, !DIExpression(), !65)
  %i = alloca i64, align 8, !dbg !66
  store i64 0, ptr %i, align 8, !dbg !66, !tbaa !16
    #dbg_declare(ptr %i, !48, !DIExpression(), !67)
  %reg1 = load i64, ptr %reg, align 8, !dbg !68, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !68
  %type_count = load i64, ptr %field, align 8, !dbg !68
  %n = alloca i64, align 8, !dbg !68
  store i64 %type_count, ptr %n, align 8, !dbg !68
    #dbg_declare(ptr %n, !49, !DIExpression(), !69)
  br label %while.cond, !dbg !70

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !70, !tbaa !16
  %lt = icmp slt i64 %i2, %type_count, !dbg !70
  %lt.i64 = zext i1 %lt to i64, !dbg !70
  %cond = trunc i64 %lt.i64 to i1, !dbg !70
  br i1 %cond, label %while.body, label %while.end, !dbg !70

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !70, !tbaa !16
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !70
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 11, !dbg !70
  %type_index_names = load i64, ptr %field5, align 8, !dbg !70
  %i6 = load i64, ptr %i, align 8, !dbg !70, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %type_index_names, i64 %i6), !dbg !70
  %type_name7 = load i64, ptr %type_name, align 8, !dbg !70, !tbaa !16
  %call = call i64 @str_eq(i64 %tget, i64 %type_name7), !dbg !70
  %cond8 = trunc i64 %call to i1, !dbg !70
  br i1 %cond8, label %then, label %else, !dbg !70

while.end:                                        ; preds = %while.cond
  %type_idx11 = load i64, ptr %type_idx, align 8, !dbg !71, !tbaa !16
  %lt12 = icmp slt i64 %type_idx11, 0, !dbg !71
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !71
  %cond14 = trunc i64 %lt.i6413 to i1, !dbg !71
  br i1 %cond14, label %then15, label %else16, !dbg !71

then:                                             ; preds = %while.body
  %i9 = load i64, ptr %i, align 8, !dbg !72, !tbaa !16
  store i64 %i9, ptr %type_idx, align 8, !dbg !72, !tbaa !16
  br label %merge, !dbg !72

else:                                             ; preds = %while.body
  br label %merge, !dbg !72

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %i9, %then ], [ 0, %else ], !dbg !72
  %i10 = load i64, ptr %i, align 8, !dbg !71, !tbaa !16
  %add = add i64 %i10, 1, !dbg !71
  store i64 %add, ptr %i, align 8, !dbg !71, !tbaa !16
  br label %while.cond, !dbg !71

then15:                                           ; preds = %while.end
  ret i64 0, !dbg !73

else16:                                           ; preds = %while.end
  br label %merge17, !dbg !73

merge17:                                          ; preds = %else16
  %reg18 = load i64, ptr %reg, align 8, !dbg !74, !tbaa !16
  %s.ptr19 = inttoptr i64 %reg18 to ptr, !dbg !74
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 12, !dbg !74
  %type_index_starts = load i64, ptr %field20, align 8, !dbg !74
  %type_idx21 = load i64, ptr %type_idx, align 8, !dbg !74, !tbaa !16
  %tget22 = call i64 @__typed_list_get_8(i64 %type_index_starts, i64 %type_idx21), !dbg !74
  %start = alloca i64, align 8, !dbg !74
  store i64 %tget22, ptr %start, align 8, !dbg !74
    #dbg_declare(ptr %start, !50, !DIExpression(), !75)
  %reg23 = load i64, ptr %reg, align 8, !dbg !76, !tbaa !16
  %s.ptr24 = inttoptr i64 %reg23 to ptr, !dbg !76
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 13, !dbg !76
  %type_index_lengths = load i64, ptr %field25, align 8, !dbg !76
  %type_idx26 = load i64, ptr %type_idx, align 8, !dbg !76, !tbaa !16
  %tget27 = call i64 @__typed_list_get_8(i64 %type_index_lengths, i64 %type_idx26), !dbg !76
  %length = alloca i64, align 8, !dbg !76
  store i64 %tget27, ptr %length, align 8, !dbg !76
    #dbg_declare(ptr %length, !51, !DIExpression(), !77)
  %add28 = add i64 %tget22, %tget27, !dbg !78
  %expected_tail = alloca i64, align 8, !dbg !78
  store i64 %add28, ptr %expected_tail, align 8, !dbg !78
    #dbg_declare(ptr %expected_tail, !52, !DIExpression(), !79)
  %reg29 = load i64, ptr %reg, align 8, !dbg !78, !tbaa !16
  %s.ptr30 = inttoptr i64 %reg29 to ptr, !dbg !78
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 10, !dbg !78
  %field_count = load i64, ptr %field31, align 8, !dbg !78
  %ne = icmp ne i64 %add28, %field_count, !dbg !78
  %ne.i64 = zext i1 %ne to i64, !dbg !78
  %cond32 = trunc i64 %ne.i64 to i1, !dbg !78
  br i1 %cond32, label %then33, label %else34, !dbg !78

then33:                                           ; preds = %merge17
  ret i64 0, !dbg !80

else34:                                           ; preds = %merge17
  br label %merge35, !dbg !80

merge35:                                          ; preds = %else34
  %reg36 = load i64, ptr %reg, align 8, !dbg !80, !tbaa !16
  %s.ptr37 = inttoptr i64 %reg36 to ptr, !dbg !80
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 7, !dbg !80
  %field_owner_types = load i64, ptr %field38, align 8, !dbg !80
  %type_name39 = load i64, ptr %type_name, align 8, !dbg !80, !tbaa !16
  %call40 = call i64 @List.push(i64 %field_owner_types, i64 %type_name39), !dbg !80
  %reg41 = load i64, ptr %reg, align 8, !dbg !80, !tbaa !16
  %s.ptr42 = inttoptr i64 %reg41 to ptr, !dbg !80
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 8, !dbg !80
  %field_names = load i64, ptr %field43, align 8, !dbg !80
  %field_name44 = load i64, ptr %field_name, align 8, !dbg !80, !tbaa !16
  %call45 = call i64 @List.push(i64 %field_names, i64 %field_name44), !dbg !80
  %reg46 = load i64, ptr %reg, align 8, !dbg !80, !tbaa !16
  %s.ptr47 = inttoptr i64 %reg46 to ptr, !dbg !80
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 9, !dbg !80
  %field_types = load i64, ptr %field48, align 8, !dbg !80
  %field_type49 = load i64, ptr %field_type, align 8, !dbg !80, !tbaa !16
  %call50 = call i64 @List.push(i64 %field_types, i64 %field_type49), !dbg !80
  %reg51 = load i64, ptr %reg, align 8, !dbg !81, !tbaa !16
  %s.ptr52 = inttoptr i64 %reg51 to ptr, !dbg !81
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 10, !dbg !81
  %field_count54 = load i64, ptr %field53, align 8, !dbg !81
  %add55 = add i64 %field_count54, 1, !dbg !81
  %reg56 = load i64, ptr %reg, align 8, !dbg !81, !tbaa !16
  %s.ptr57 = inttoptr i64 %reg56 to ptr, !dbg !81
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 10, !dbg !81
  store i64 %add55, ptr %field58, align 8, !dbg !81
  %new_lengths = alloca i64, align 8, !dbg !82
  %call59 = call i64 @List.new(), !dbg !82
  store i64 %call59, ptr %new_lengths, align 8, !dbg !82, !tbaa !16
    #dbg_declare(ptr %new_lengths, !53, !DIExpression(), !83)
  %j = alloca i64, align 8, !dbg !84
  store i64 0, ptr %j, align 8, !dbg !84, !tbaa !16
    #dbg_declare(ptr %j, !54, !DIExpression(), !85)
  br label %while.cond60, !dbg !86

while.cond60:                                     ; preds = %merge72, %merge35
  %j63 = load i64, ptr %j, align 8, !dbg !86, !tbaa !16
  %lt64 = icmp slt i64 %j63, %type_count, !dbg !86
  %lt.i6465 = zext i1 %lt64 to i64, !dbg !86
  %cond66 = trunc i64 %lt.i6465 to i1, !dbg !86
  br i1 %cond66, label %while.body61, label %while.end62, !dbg !86

while.body61:                                     ; preds = %while.cond60
  %j67 = load i64, ptr %j, align 8, !dbg !86, !tbaa !16
  %type_idx68 = load i64, ptr %type_idx, align 8, !dbg !86, !tbaa !16
  %eq = icmp eq i64 %j67, %type_idx68, !dbg !86
  %eq.i64 = zext i1 %eq to i64, !dbg !86
  %cond69 = trunc i64 %eq.i64 to i1, !dbg !86
  br i1 %cond69, label %then70, label %else71, !dbg !86

while.end62:                                      ; preds = %while.cond60
  %new_lengths87 = load i64, ptr %new_lengths, align 8, !dbg !87, !tbaa !16
  %reg88 = load i64, ptr %reg, align 8, !dbg !87, !tbaa !16
  %s.ptr89 = inttoptr i64 %reg88 to ptr, !dbg !87
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 13, !dbg !87
  store i64 %new_lengths87, ptr %field90, align 8, !dbg !87
  ret i64 0, !dbg !44

then70:                                           ; preds = %while.body61
  %new_lengths73 = load i64, ptr %new_lengths, align 8, !dbg !86, !tbaa !16
  %add74 = add i64 %tget27, 1, !dbg !86
  %call75 = call i64 @List.push(i64 %new_lengths73, i64 %add74), !dbg !86
  br label %merge72, !dbg !86

else71:                                           ; preds = %while.body61
  %new_lengths76 = load i64, ptr %new_lengths, align 8, !dbg !86, !tbaa !16
  %reg77 = load i64, ptr %reg, align 8, !dbg !86, !tbaa !16
  %s.ptr78 = inttoptr i64 %reg77 to ptr, !dbg !86
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 13, !dbg !86
  %type_index_lengths80 = load i64, ptr %field79, align 8, !dbg !86
  %j81 = load i64, ptr %j, align 8, !dbg !86, !tbaa !16
  %tget82 = call i64 @__typed_list_get_8(i64 %type_index_lengths80, i64 %j81), !dbg !86
  %call83 = call i64 @List.push(i64 %new_lengths76, i64 %tget82), !dbg !86
  br label %merge72, !dbg !86

merge72:                                          ; preds = %else71, %then70
  %ifval84 = phi i64 [ %call75, %then70 ], [ %call83, %else71 ], !dbg !86
  %j85 = load i64, ptr %j, align 8, !dbg !88, !tbaa !16
  %add86 = add i64 %j85, 1, !dbg !88
  store i64 %add86, ptr %j, align 8, !dbg !88, !tbaa !16
  br label %while.cond60, !dbg !88
}

define i64 @json_serde_serialize_string(i64 %0) !dbg !89 {
entry:
  %val = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %val, align 8, !dbg !62
  %val1 = load i64, ptr %val, align 8, !dbg !90, !tbaa !16
  %call = call i64 @json_format_string(i64 %val1), !dbg !90
  ret i64 %call, !dbg !90
}

define i64 @json_serde_serialize_int(i64 %0) !dbg !91 {
entry:
  %val = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %val, align 8, !dbg !90
  %val1 = load i64, ptr %val, align 8, !dbg !92, !tbaa !16
  %call = call i64 @json_format_number(i64 %val1), !dbg !92
  ret i64 %call, !dbg !92
}

define i64 @json_serde_serialize_bool(i64 %0) !dbg !93 {
entry:
  %val = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %val, align 8, !dbg !92
  %val1 = load i64, ptr %val, align 8, !dbg !94, !tbaa !16
  %call = call i64 @json_format_bool(i64 %val1), !dbg !94
  ret i64 %call, !dbg !94
}

define i64 @json_serde_serialize_null() !dbg !95 {
entry:
  %call = call i64 @json_format_null(), !dbg !96
  ret i64 %call, !dbg !96
}

define i64 @json_serde_begin_object() !dbg !97 {
entry:
  %call = call i64 @json_build_new(), !dbg !100
  %state = alloca i64, align 8, !dbg !100
  store i64 %call, ptr %state, align 8, !dbg !100
    #dbg_declare(ptr %state, !99, !DIExpression(), !101)
  %call1 = call i64 @json_build_object_open(i64 %call), !dbg !102
  ret i64 %call1, !dbg !102
}

define i64 @json_serde_add_string_field(i64 %0, i64 %1, i64 %2) !dbg !103 {
entry:
  %state = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %state, align 8, !dbg !102
  %key = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %key, align 8, !dbg !102
  %val = alloca i64, align 8, !dbg !102
  store i64 %2, ptr %val, align 8, !dbg !102
  %state1 = load i64, ptr %state, align 8, !dbg !106, !tbaa !16
  %key2 = load i64, ptr %key, align 8, !dbg !106, !tbaa !16
  %call = call i64 @json_build_key(i64 %state1, i64 %key2), !dbg !106
  %s1 = alloca i64, align 8, !dbg !106
  store i64 %call, ptr %s1, align 8, !dbg !106
    #dbg_declare(ptr %s1, !105, !DIExpression(), !107)
  %val3 = load i64, ptr %val, align 8, !dbg !108, !tbaa !16
  %call4 = call i64 @json_build_string(i64 %call, i64 %val3), !dbg !108
  ret i64 %call4, !dbg !108
}

define i64 @json_serde_add_int_field(i64 %0, i64 %1, i64 %2) !dbg !109 {
entry:
  %state = alloca i64, align 8, !dbg !108
  store i64 %0, ptr %state, align 8, !dbg !108
  %key = alloca i64, align 8, !dbg !108
  store i64 %1, ptr %key, align 8, !dbg !108
  %val = alloca i64, align 8, !dbg !108
  store i64 %2, ptr %val, align 8, !dbg !108
  %state1 = load i64, ptr %state, align 8, !dbg !112, !tbaa !16
  %key2 = load i64, ptr %key, align 8, !dbg !112, !tbaa !16
  %call = call i64 @json_build_key(i64 %state1, i64 %key2), !dbg !112
  %s1 = alloca i64, align 8, !dbg !112
  store i64 %call, ptr %s1, align 8, !dbg !112
    #dbg_declare(ptr %s1, !111, !DIExpression(), !113)
  %val3 = load i64, ptr %val, align 8, !dbg !114, !tbaa !16
  %call4 = call i64 @json_build_number(i64 %call, i64 %val3), !dbg !114
  ret i64 %call4, !dbg !114
}

define i64 @json_serde_add_bool_field(i64 %0, i64 %1, i64 %2) !dbg !115 {
entry:
  %state = alloca i64, align 8, !dbg !114
  store i64 %0, ptr %state, align 8, !dbg !114
  %key = alloca i64, align 8, !dbg !114
  store i64 %1, ptr %key, align 8, !dbg !114
  %val = alloca i64, align 8, !dbg !114
  store i64 %2, ptr %val, align 8, !dbg !114
  %state1 = load i64, ptr %state, align 8, !dbg !118, !tbaa !16
  %key2 = load i64, ptr %key, align 8, !dbg !118, !tbaa !16
  %call = call i64 @json_build_key(i64 %state1, i64 %key2), !dbg !118
  %s1 = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %s1, align 8, !dbg !118
    #dbg_declare(ptr %s1, !117, !DIExpression(), !119)
  %val3 = load i64, ptr %val, align 8, !dbg !120, !tbaa !16
  %call4 = call i64 @json_build_bool(i64 %call, i64 %val3), !dbg !120
  ret i64 %call4, !dbg !120
}

define i64 @json_serde_end_object(i64 %0) !dbg !121 {
entry:
  %state = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %state, align 8, !dbg !120
  %state1 = load i64, ptr %state, align 8, !dbg !124, !tbaa !16
  %call = call i64 @json_build_object_close(i64 %state1), !dbg !124
  %s1 = alloca i64, align 8, !dbg !124
  store i64 %call, ptr %s1, align 8, !dbg !124
    #dbg_declare(ptr %s1, !123, !DIExpression(), !125)
  %call2 = call i64 @json_build_finish(i64 %call), !dbg !126
  ret i64 %call2, !dbg !126
}

define i64 @json_serde_serialize_list_strings(i64 %0) !dbg !127 {
entry:
  %items = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %items, align 8, !dbg !126
  %call = call i64 @json_build_new(), !dbg !133
  %state = alloca i64, align 8, !dbg !133
  store i64 %call, ptr %state, align 8, !dbg !133
    #dbg_declare(ptr %state, !129, !DIExpression(), !134)
  %s = alloca i64, align 8, !dbg !135
  %call1 = call i64 @json_build_array_open(i64 %call), !dbg !135
  store i64 %call1, ptr %s, align 8, !dbg !135, !tbaa !16
    #dbg_declare(ptr %s, !130, !DIExpression(), !136)
  %items2 = load i64, ptr %items, align 8, !dbg !137, !tbaa !16
  %call3 = call i64 @List.len(i64 %items2), !dbg !137
  %n = alloca i64, align 8, !dbg !137
  store i64 %call3, ptr %n, align 8, !dbg !137
    #dbg_declare(ptr %n, !131, !DIExpression(), !138)
  %i = alloca i64, align 8, !dbg !139
  store i64 0, ptr %i, align 8, !dbg !139, !tbaa !16
    #dbg_declare(ptr %i, !132, !DIExpression(), !140)
  br label %while.cond, !dbg !141

while.cond:                                       ; preds = %while.body, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !141, !tbaa !16
  %lt = icmp slt i64 %i4, %call3, !dbg !141
  %lt.i64 = zext i1 %lt to i64, !dbg !141
  %cond = trunc i64 %lt.i64 to i1, !dbg !141
  br i1 %cond, label %while.body, label %while.end, !dbg !141

while.body:                                       ; preds = %while.cond
  %s5 = load i64, ptr %s, align 8, !dbg !142, !tbaa !16
  %items6 = load i64, ptr %items, align 8, !dbg !142, !tbaa !16
  %i7 = load i64, ptr %i, align 8, !dbg !142, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %items6, i64 %i7), !dbg !142
  %call8 = call i64 @json_build_string(i64 %s5, i64 %tget), !dbg !142
  store i64 %call8, ptr %s, align 8, !dbg !142, !tbaa !16
  %i9 = load i64, ptr %i, align 8, !dbg !143, !tbaa !16
  %add = add i64 %i9, 1, !dbg !143
  store i64 %add, ptr %i, align 8, !dbg !143, !tbaa !16
  br label %while.cond, !dbg !143

while.end:                                        ; preds = %while.cond
  %s10 = load i64, ptr %s, align 8, !dbg !144, !tbaa !16
  %call11 = call i64 @json_build_array_close(i64 %s10), !dbg !144
  store i64 %call11, ptr %s, align 8, !dbg !144, !tbaa !16
  %s12 = load i64, ptr %s, align 8, !dbg !145, !tbaa !16
  %call13 = call i64 @json_build_finish(i64 %s12), !dbg !145
  ret i64 %call13, !dbg !145
}

define i64 @json_serde_serialize_list_ints(i64 %0) !dbg !146 {
entry:
  %items = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %items, align 8, !dbg !145
  %call = call i64 @json_build_new(), !dbg !152
  %state = alloca i64, align 8, !dbg !152
  store i64 %call, ptr %state, align 8, !dbg !152
    #dbg_declare(ptr %state, !148, !DIExpression(), !153)
  %s = alloca i64, align 8, !dbg !154
  %call1 = call i64 @json_build_array_open(i64 %call), !dbg !154
  store i64 %call1, ptr %s, align 8, !dbg !154, !tbaa !16
    #dbg_declare(ptr %s, !149, !DIExpression(), !155)
  %items2 = load i64, ptr %items, align 8, !dbg !156, !tbaa !16
  %call3 = call i64 @List.len(i64 %items2), !dbg !156
  %n = alloca i64, align 8, !dbg !156
  store i64 %call3, ptr %n, align 8, !dbg !156
    #dbg_declare(ptr %n, !150, !DIExpression(), !157)
  %i = alloca i64, align 8, !dbg !158
  store i64 0, ptr %i, align 8, !dbg !158, !tbaa !16
    #dbg_declare(ptr %i, !151, !DIExpression(), !159)
  br label %while.cond, !dbg !160

while.cond:                                       ; preds = %while.body, %entry
  %i4 = load i64, ptr %i, align 8, !dbg !160, !tbaa !16
  %lt = icmp slt i64 %i4, %call3, !dbg !160
  %lt.i64 = zext i1 %lt to i64, !dbg !160
  %cond = trunc i64 %lt.i64 to i1, !dbg !160
  br i1 %cond, label %while.body, label %while.end, !dbg !160

while.body:                                       ; preds = %while.cond
  %s5 = load i64, ptr %s, align 8, !dbg !161, !tbaa !16
  %items6 = load i64, ptr %items, align 8, !dbg !161, !tbaa !16
  %i7 = load i64, ptr %i, align 8, !dbg !161, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %items6, i64 %i7), !dbg !161
  %call8 = call i64 @json_build_number(i64 %s5, i64 %tget), !dbg !161
  store i64 %call8, ptr %s, align 8, !dbg !161, !tbaa !16
  %i9 = load i64, ptr %i, align 8, !dbg !162, !tbaa !16
  %add = add i64 %i9, 1, !dbg !162
  store i64 %add, ptr %i, align 8, !dbg !162, !tbaa !16
  br label %while.cond, !dbg !162

while.end:                                        ; preds = %while.cond
  %s10 = load i64, ptr %s, align 8, !dbg !163, !tbaa !16
  %call11 = call i64 @json_build_array_close(i64 %s10), !dbg !163
  store i64 %call11, ptr %s, align 8, !dbg !163, !tbaa !16
  %s12 = load i64, ptr %s, align 8, !dbg !164, !tbaa !16
  %call13 = call i64 @json_build_finish(i64 %s12), !dbg !164
  ret i64 %call13, !dbg !164
}

define i64 @json_serde_deserialize_string(i64 %0, i64 %1) !dbg !165 {
entry:
  %obj = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %obj, align 8, !dbg !164
  %key = alloca i64, align 8, !dbg !164
  store i64 %1, ptr %key, align 8, !dbg !164
  %obj1 = load i64, ptr %obj, align 8, !dbg !166, !tbaa !16
  %key2 = load i64, ptr %key, align 8, !dbg !166, !tbaa !16
  %call = call i64 @json_object_get_string(i64 %obj1, i64 %key2), !dbg !166
  ret i64 %call, !dbg !166
}

define i64 @json_serde_deserialize_int(i64 %0, i64 %1) !dbg !167 {
entry:
  %obj = alloca i64, align 8, !dbg !166
  store i64 %0, ptr %obj, align 8, !dbg !166
  %key = alloca i64, align 8, !dbg !166
  store i64 %1, ptr %key, align 8, !dbg !166
  %obj1 = load i64, ptr %obj, align 8, !dbg !168, !tbaa !16
  %key2 = load i64, ptr %key, align 8, !dbg !168, !tbaa !16
  %call = call i64 @json_object_get_int(i64 %obj1, i64 %key2), !dbg !168
  ret i64 %call, !dbg !168
}

define i64 @json_serde_deserialize_bool(i64 %0, i64 %1) !dbg !169 {
entry:
  %obj = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %obj, align 8, !dbg !168
  %key = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %key, align 8, !dbg !168
  %obj1 = load i64, ptr %obj, align 8, !dbg !170, !tbaa !16
  %key2 = load i64, ptr %key, align 8, !dbg !170, !tbaa !16
  %call = call i64 @json_object_get_bool(i64 %obj1, i64 %key2), !dbg !170
  ret i64 %call, !dbg !170
}

define i64 @json_serde_can_serialize(i64 %0, i64 %1) !dbg !171 {
entry:
  %reg = alloca i64, align 8, !dbg !170
  store i64 %0, ptr %reg, align 8, !dbg !170
  %type_name = alloca i64, align 8, !dbg !170
  store i64 %1, ptr %type_name, align 8, !dbg !170
  %i = alloca i64, align 8, !dbg !175
  store i64 0, ptr %i, align 8, !dbg !175, !tbaa !16
    #dbg_declare(ptr %i, !173, !DIExpression(), !176)
  %reg1 = load i64, ptr %reg, align 8, !dbg !177, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !177
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !177
  %impl_count = load i64, ptr %field, align 8, !dbg !177
  %n = alloca i64, align 8, !dbg !177
  store i64 %impl_count, ptr %n, align 8, !dbg !177
    #dbg_declare(ptr %n, !174, !DIExpression(), !178)
  br label %while.cond, !dbg !179

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !179, !tbaa !16
  %lt = icmp slt i64 %i2, %impl_count, !dbg !179
  %lt.i64 = zext i1 %lt to i64, !dbg !179
  %cond = trunc i64 %lt.i64 to i1, !dbg !179
  br i1 %cond, label %while.body, label %while.end, !dbg !179

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !179, !tbaa !16
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !179
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !179
  %impl_type_names = load i64, ptr %field5, align 8, !dbg !179
  %i6 = load i64, ptr %i, align 8, !dbg !179, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %impl_type_names, i64 %i6), !dbg !179
  %type_name7 = load i64, ptr %type_name, align 8, !dbg !179, !tbaa !16
  %call = call i64 @str_eq(i64 %tget, i64 %type_name7), !dbg !179
  %cond8 = trunc i64 %call to i1, !dbg !179
  br i1 %cond8, label %then, label %else, !dbg !179

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !180

then:                                             ; preds = %while.body
  %reg9 = load i64, ptr %reg, align 8, !dbg !179, !tbaa !16
  %s.ptr10 = inttoptr i64 %reg9 to ptr, !dbg !179
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !179
  %impl_trait_names = load i64, ptr %field11, align 8, !dbg !179
  %i12 = load i64, ptr %i, align 8, !dbg !179, !tbaa !16
  %tget13 = call i64 @__typed_list_get_8(i64 %impl_trait_names, i64 %i12), !dbg !179
  %call14 = call i64 @str_eq(i64 %tget13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !179
  %cond15 = trunc i64 %call14 to i1, !dbg !179
  br i1 %cond15, label %then16, label %else17, !dbg !179

else:                                             ; preds = %while.body
  br label %merge, !dbg !181

merge:                                            ; preds = %else, %merge18
  %ifval = phi i64 [ 0, %merge18 ], [ 0, %else ], !dbg !181
  %i19 = load i64, ptr %i, align 8, !dbg !182, !tbaa !16
  %add = add i64 %i19, 1, !dbg !182
  store i64 %add, ptr %i, align 8, !dbg !182, !tbaa !16
  br label %while.cond, !dbg !182

then16:                                           ; preds = %then
  ret i64 1, !dbg !181

else17:                                           ; preds = %then
  br label %merge18, !dbg !181

merge18:                                          ; preds = %else17
  br label %merge, !dbg !181
}

define i64 @json_serde_get_field_count(i64 %0, i64 %1) !dbg !183 {
entry:
  %reg = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %reg, align 8, !dbg !180
  %type_name = alloca i64, align 8, !dbg !180
  store i64 %1, ptr %type_name, align 8, !dbg !180
  %i = alloca i64, align 8, !dbg !187
  store i64 0, ptr %i, align 8, !dbg !187, !tbaa !16
    #dbg_declare(ptr %i, !185, !DIExpression(), !188)
  %reg1 = load i64, ptr %reg, align 8, !dbg !189, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !189
  %type_count = load i64, ptr %field, align 8, !dbg !189
  %n = alloca i64, align 8, !dbg !189
  store i64 %type_count, ptr %n, align 8, !dbg !189
    #dbg_declare(ptr %n, !186, !DIExpression(), !190)
  br label %while.cond, !dbg !191

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !191, !tbaa !16
  %lt = icmp slt i64 %i2, %type_count, !dbg !191
  %lt.i64 = zext i1 %lt to i64, !dbg !191
  %cond = trunc i64 %lt.i64 to i1, !dbg !191
  br i1 %cond, label %while.body, label %while.end, !dbg !191

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !191, !tbaa !16
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !191
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 11, !dbg !191
  %type_index_names = load i64, ptr %field5, align 8, !dbg !191
  %i6 = load i64, ptr %i, align 8, !dbg !191, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %type_index_names, i64 %i6), !dbg !191
  %type_name7 = load i64, ptr %type_name, align 8, !dbg !191, !tbaa !16
  %call = call i64 @str_eq(i64 %tget, i64 %type_name7), !dbg !191
  %cond8 = trunc i64 %call to i1, !dbg !191
  br i1 %cond8, label %then, label %else, !dbg !191

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !192

then:                                             ; preds = %while.body
  %reg9 = load i64, ptr %reg, align 8, !dbg !193, !tbaa !16
  %s.ptr10 = inttoptr i64 %reg9 to ptr, !dbg !193
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 13, !dbg !193
  %type_index_lengths = load i64, ptr %field11, align 8, !dbg !193
  %i12 = load i64, ptr %i, align 8, !dbg !193, !tbaa !16
  %tget13 = call i64 @__typed_list_get_8(i64 %type_index_lengths, i64 %i12), !dbg !193
  ret i64 %tget13, !dbg !193

else:                                             ; preds = %while.body
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %i14 = load i64, ptr %i, align 8, !dbg !194, !tbaa !16
  %add = add i64 %i14, 1, !dbg !194
  store i64 %add, ptr %i, align 8, !dbg !194, !tbaa !16
  br label %while.cond, !dbg !194
}

define i64 @json_serde_get_field_name(i64 %0, i64 %1, i64 %2) !dbg !195 {
entry:
  %reg = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %reg, align 8, !dbg !192
  %type_name = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %type_name, align 8, !dbg !192
  %idx = alloca i64, align 8, !dbg !192
  store i64 %2, ptr %idx, align 8, !dbg !192
  %i = alloca i64, align 8, !dbg !202
  store i64 0, ptr %i, align 8, !dbg !202, !tbaa !16
    #dbg_declare(ptr %i, !197, !DIExpression(), !203)
  %reg1 = load i64, ptr %reg, align 8, !dbg !204, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !204
  %type_count = load i64, ptr %field, align 8, !dbg !204
  %n = alloca i64, align 8, !dbg !204
  store i64 %type_count, ptr %n, align 8, !dbg !204
    #dbg_declare(ptr %n, !198, !DIExpression(), !205)
  br label %while.cond, !dbg !206

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !206, !tbaa !16
  %lt = icmp slt i64 %i2, %type_count, !dbg !206
  %lt.i64 = zext i1 %lt to i64, !dbg !206
  %cond = trunc i64 %lt.i64 to i1, !dbg !206
  br i1 %cond, label %while.body, label %while.end, !dbg !206

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !206, !tbaa !16
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !206
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 11, !dbg !206
  %type_index_names = load i64, ptr %field5, align 8, !dbg !206
  %i6 = load i64, ptr %i, align 8, !dbg !206, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %type_index_names, i64 %i6), !dbg !206
  %type_name7 = load i64, ptr %type_name, align 8, !dbg !206, !tbaa !16
  %call = call i64 @str_eq(i64 %tget, i64 %type_name7), !dbg !206
  %cond8 = trunc i64 %call to i1, !dbg !206
  br i1 %cond8, label %then, label %else, !dbg !206

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !207

then:                                             ; preds = %while.body
  %reg9 = load i64, ptr %reg, align 8, !dbg !208, !tbaa !16
  %s.ptr10 = inttoptr i64 %reg9 to ptr, !dbg !208
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 12, !dbg !208
  %type_index_starts = load i64, ptr %field11, align 8, !dbg !208
  %i12 = load i64, ptr %i, align 8, !dbg !208, !tbaa !16
  %tget13 = call i64 @__typed_list_get_8(i64 %type_index_starts, i64 %i12), !dbg !208
  %start = alloca i64, align 8, !dbg !208
  store i64 %tget13, ptr %start, align 8, !dbg !208
    #dbg_declare(ptr %start, !199, !DIExpression(), !209)
  %reg14 = load i64, ptr %reg, align 8, !dbg !210, !tbaa !16
  %s.ptr15 = inttoptr i64 %reg14 to ptr, !dbg !210
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 13, !dbg !210
  %type_index_lengths = load i64, ptr %field16, align 8, !dbg !210
  %i17 = load i64, ptr %i, align 8, !dbg !210, !tbaa !16
  %tget18 = call i64 @__typed_list_get_8(i64 %type_index_lengths, i64 %i17), !dbg !210
  %length = alloca i64, align 8, !dbg !210
  store i64 %tget18, ptr %length, align 8, !dbg !210
    #dbg_declare(ptr %length, !200, !DIExpression(), !211)
  %idx19 = load i64, ptr %idx, align 8, !dbg !210, !tbaa !16
  %lt20 = icmp slt i64 %idx19, 0, !dbg !210
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !210
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !210
  br i1 %cond22, label %then23, label %else24, !dbg !210

else:                                             ; preds = %while.body
  br label %merge, !dbg !212

merge:                                            ; preds = %else
  %i36 = load i64, ptr %i, align 8, !dbg !213, !tbaa !16
  %add37 = add i64 %i36, 1, !dbg !213
  store i64 %add37, ptr %i, align 8, !dbg !213, !tbaa !16
  br label %while.cond, !dbg !213

then23:                                           ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !214

else24:                                           ; preds = %then
  br label %merge25, !dbg !214

merge25:                                          ; preds = %else24
  %idx26 = load i64, ptr %idx, align 8, !dbg !214, !tbaa !16
  %ge = icmp sge i64 %idx26, %tget18, !dbg !214
  %ge.i64 = zext i1 %ge to i64, !dbg !214
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !214
  br i1 %cond27, label %then28, label %else29, !dbg !214

then28:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !215

else29:                                           ; preds = %merge25
  br label %merge30, !dbg !215

merge30:                                          ; preds = %else29
  %idx31 = load i64, ptr %idx, align 8, !dbg !216, !tbaa !16
  %add = add i64 %tget13, %idx31, !dbg !216
  %offset = alloca i64, align 8, !dbg !216
  store i64 %add, ptr %offset, align 8, !dbg !216
    #dbg_declare(ptr %offset, !201, !DIExpression(), !217)
  %reg32 = load i64, ptr %reg, align 8, !dbg !212, !tbaa !16
  %s.ptr33 = inttoptr i64 %reg32 to ptr, !dbg !212
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 8, !dbg !212
  %field_names = load i64, ptr %field34, align 8, !dbg !212
  %tget35 = call i64 @__typed_list_get_8(i64 %field_names, i64 %add), !dbg !212
  ret i64 %tget35, !dbg !212
}

define i64 @json_serde_get_field_type(i64 %0, i64 %1, i64 %2) !dbg !218 {
entry:
  %reg = alloca i64, align 8, !dbg !207
  store i64 %0, ptr %reg, align 8, !dbg !207
  %type_name = alloca i64, align 8, !dbg !207
  store i64 %1, ptr %type_name, align 8, !dbg !207
  %idx = alloca i64, align 8, !dbg !207
  store i64 %2, ptr %idx, align 8, !dbg !207
  %i = alloca i64, align 8, !dbg !225
  store i64 0, ptr %i, align 8, !dbg !225, !tbaa !16
    #dbg_declare(ptr %i, !220, !DIExpression(), !226)
  %reg1 = load i64, ptr %reg, align 8, !dbg !227, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !227
  %type_count = load i64, ptr %field, align 8, !dbg !227
  %n = alloca i64, align 8, !dbg !227
  store i64 %type_count, ptr %n, align 8, !dbg !227
    #dbg_declare(ptr %n, !221, !DIExpression(), !228)
  br label %while.cond, !dbg !229

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !229, !tbaa !16
  %lt = icmp slt i64 %i2, %type_count, !dbg !229
  %lt.i64 = zext i1 %lt to i64, !dbg !229
  %cond = trunc i64 %lt.i64 to i1, !dbg !229
  br i1 %cond, label %while.body, label %while.end, !dbg !229

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !229, !tbaa !16
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !229
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 11, !dbg !229
  %type_index_names = load i64, ptr %field5, align 8, !dbg !229
  %i6 = load i64, ptr %i, align 8, !dbg !229, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %type_index_names, i64 %i6), !dbg !229
  %type_name7 = load i64, ptr %type_name, align 8, !dbg !229, !tbaa !16
  %call = call i64 @str_eq(i64 %tget, i64 %type_name7), !dbg !229
  %cond8 = trunc i64 %call to i1, !dbg !229
  br i1 %cond8, label %then, label %else, !dbg !229

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !230

then:                                             ; preds = %while.body
  %reg9 = load i64, ptr %reg, align 8, !dbg !231, !tbaa !16
  %s.ptr10 = inttoptr i64 %reg9 to ptr, !dbg !231
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 12, !dbg !231
  %type_index_starts = load i64, ptr %field11, align 8, !dbg !231
  %i12 = load i64, ptr %i, align 8, !dbg !231, !tbaa !16
  %tget13 = call i64 @__typed_list_get_8(i64 %type_index_starts, i64 %i12), !dbg !231
  %start = alloca i64, align 8, !dbg !231
  store i64 %tget13, ptr %start, align 8, !dbg !231
    #dbg_declare(ptr %start, !222, !DIExpression(), !232)
  %reg14 = load i64, ptr %reg, align 8, !dbg !233, !tbaa !16
  %s.ptr15 = inttoptr i64 %reg14 to ptr, !dbg !233
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 13, !dbg !233
  %type_index_lengths = load i64, ptr %field16, align 8, !dbg !233
  %i17 = load i64, ptr %i, align 8, !dbg !233, !tbaa !16
  %tget18 = call i64 @__typed_list_get_8(i64 %type_index_lengths, i64 %i17), !dbg !233
  %length = alloca i64, align 8, !dbg !233
  store i64 %tget18, ptr %length, align 8, !dbg !233
    #dbg_declare(ptr %length, !223, !DIExpression(), !234)
  %idx19 = load i64, ptr %idx, align 8, !dbg !233, !tbaa !16
  %lt20 = icmp slt i64 %idx19, 0, !dbg !233
  %lt.i6421 = zext i1 %lt20 to i64, !dbg !233
  %cond22 = trunc i64 %lt.i6421 to i1, !dbg !233
  br i1 %cond22, label %then23, label %else24, !dbg !233

else:                                             ; preds = %while.body
  br label %merge, !dbg !235

merge:                                            ; preds = %else
  %i36 = load i64, ptr %i, align 8, !dbg !236, !tbaa !16
  %add37 = add i64 %i36, 1, !dbg !236
  store i64 %add37, ptr %i, align 8, !dbg !236, !tbaa !16
  br label %while.cond, !dbg !236

then23:                                           ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !237

else24:                                           ; preds = %then
  br label %merge25, !dbg !237

merge25:                                          ; preds = %else24
  %idx26 = load i64, ptr %idx, align 8, !dbg !237, !tbaa !16
  %ge = icmp sge i64 %idx26, %tget18, !dbg !237
  %ge.i64 = zext i1 %ge to i64, !dbg !237
  %cond27 = trunc i64 %ge.i64 to i1, !dbg !237
  br i1 %cond27, label %then28, label %else29, !dbg !237

then28:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !238

else29:                                           ; preds = %merge25
  br label %merge30, !dbg !238

merge30:                                          ; preds = %else29
  %idx31 = load i64, ptr %idx, align 8, !dbg !239, !tbaa !16
  %add = add i64 %tget13, %idx31, !dbg !239
  %offset = alloca i64, align 8, !dbg !239
  store i64 %add, ptr %offset, align 8, !dbg !239
    #dbg_declare(ptr %offset, !224, !DIExpression(), !240)
  %reg32 = load i64, ptr %reg, align 8, !dbg !235, !tbaa !16
  %s.ptr33 = inttoptr i64 %reg32 to ptr, !dbg !235
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 9, !dbg !235
  %field_types = load i64, ptr %field34, align 8, !dbg !235
  %tget35 = call i64 @__typed_list_get_8(i64 %field_types, i64 %add), !dbg !235
  ret i64 %tget35, !dbg !235
}

define i64 @json_serde_resolve_method(i64 %0, i64 %1, i64 %2) !dbg !241 {
entry:
  %reg = alloca i64, align 8, !dbg !230
  store i64 %0, ptr %reg, align 8, !dbg !230
  %type_name = alloca i64, align 8, !dbg !230
  store i64 %1, ptr %type_name, align 8, !dbg !230
  %method = alloca i64, align 8, !dbg !230
  store i64 %2, ptr %method, align 8, !dbg !230
  %reg1 = load i64, ptr %reg, align 8, !dbg !247, !tbaa !16
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !247, !tbaa !16
  %call = call i64 @json_serde_can_serialize(i64 %reg1, i64 %type_name2), !dbg !247
  %can = alloca i64, align 8, !dbg !247
  store i64 %call, ptr %can, align 8, !dbg !247
    #dbg_declare(ptr %can, !243, !DIExpression(), !248)
  %eq = icmp eq i64 %call, 0, !dbg !247
  %eq.i64 = zext i1 %eq to i64, !dbg !247
  %cond = trunc i64 %eq.i64 to i1, !dbg !247
  br i1 %cond, label %then, label %else, !dbg !247

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !249

else:                                             ; preds = %entry
  br label %merge, !dbg !249

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !250
  store i64 0, ptr %i, align 8, !dbg !250, !tbaa !16
    #dbg_declare(ptr %i, !244, !DIExpression(), !251)
  %reg3 = load i64, ptr %reg, align 8, !dbg !252, !tbaa !16
  %s.ptr = inttoptr i64 %reg3 to ptr, !dbg !252
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !252
  %method_count = load i64, ptr %field, align 8, !dbg !252
  %n = alloca i64, align 8, !dbg !252
  store i64 %method_count, ptr %n, align 8, !dbg !252
    #dbg_declare(ptr %n, !245, !DIExpression(), !253)
  br label %while.cond, !dbg !254

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !254, !tbaa !16
  %lt = icmp slt i64 %i4, %method_count, !dbg !254
  %lt.i64 = zext i1 %lt to i64, !dbg !254
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !254
  br i1 %cond5, label %while.body, label %while.end, !dbg !254

while.body:                                       ; preds = %while.cond
  %reg6 = load i64, ptr %reg, align 8, !dbg !254, !tbaa !16
  %s.ptr7 = inttoptr i64 %reg6 to ptr, !dbg !254
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !254
  %method_type_names = load i64, ptr %field8, align 8, !dbg !254
  %i9 = load i64, ptr %i, align 8, !dbg !254, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %method_type_names, i64 %i9), !dbg !254
  %type_name10 = load i64, ptr %type_name, align 8, !dbg !254, !tbaa !16
  %call11 = call i64 @str_eq(i64 %tget, i64 %type_name10), !dbg !254
  %cond12 = trunc i64 %call11 to i1, !dbg !254
  br i1 %cond12, label %then13, label %else14, !dbg !254

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !255

then13:                                           ; preds = %while.body
  %reg16 = load i64, ptr %reg, align 8, !dbg !254, !tbaa !16
  %s.ptr17 = inttoptr i64 %reg16 to ptr, !dbg !254
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 4, !dbg !254
  %method_trait_names = load i64, ptr %field18, align 8, !dbg !254
  %i19 = load i64, ptr %i, align 8, !dbg !254, !tbaa !16
  %tget20 = call i64 @__typed_list_get_8(i64 %method_trait_names, i64 %i19), !dbg !254
  %call21 = call i64 @str_eq(i64 %tget20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !254
  %cond22 = trunc i64 %call21 to i1, !dbg !254
  br i1 %cond22, label %then23, label %else24, !dbg !254

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !256

merge15:                                          ; preds = %else14, %merge25
  %ifval41 = phi i64 [ %ifval, %merge25 ], [ 0, %else14 ], !dbg !256
  %i42 = load i64, ptr %i, align 8, !dbg !257, !tbaa !16
  %add = add i64 %i42, 1, !dbg !257
  store i64 %add, ptr %i, align 8, !dbg !257, !tbaa !16
  br label %while.cond, !dbg !257

then23:                                           ; preds = %then13
  %reg26 = load i64, ptr %reg, align 8, !dbg !254, !tbaa !16
  %s.ptr27 = inttoptr i64 %reg26 to ptr, !dbg !254
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 5, !dbg !254
  %method_names = load i64, ptr %field28, align 8, !dbg !254
  %i29 = load i64, ptr %i, align 8, !dbg !254, !tbaa !16
  %tget30 = call i64 @__typed_list_get_8(i64 %method_names, i64 %i29), !dbg !254
  %method31 = load i64, ptr %method, align 8, !dbg !254, !tbaa !16
  %call32 = call i64 @str_eq(i64 %tget30, i64 %method31), !dbg !254
  %cond33 = trunc i64 %call32 to i1, !dbg !254
  br i1 %cond33, label %then34, label %else35, !dbg !254

else24:                                           ; preds = %then13
  br label %merge25, !dbg !256

merge25:                                          ; preds = %else24, %merge36
  %ifval = phi i64 [ 0, %merge36 ], [ 0, %else24 ], !dbg !256
  br label %merge15, !dbg !256

then34:                                           ; preds = %then23
  %method37 = load i64, ptr %method, align 8, !dbg !258, !tbaa !16
  %call38 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %method37), !dbg !258
  %dot_method = alloca i64, align 8, !dbg !258
  store i64 %call38, ptr %dot_method, align 8, !dbg !258
    #dbg_declare(ptr %dot_method, !246, !DIExpression(), !259)
  %type_name39 = load i64, ptr %type_name, align 8, !dbg !256, !tbaa !16
  %call40 = call i64 @__vela_string_concat(i64 %type_name39, i64 %call38), !dbg !256
  ret i64 %call40, !dbg !256

else35:                                           ; preds = %then23
  br label %merge36, !dbg !256

merge36:                                          ; preds = %else35
  br label %merge25, !dbg !256
}

define i64 @json_serde_get_type_count(i64 %0) !dbg !260 {
entry:
  %reg = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %reg, align 8, !dbg !255
  %reg1 = load i64, ptr %reg, align 8, !dbg !261, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !261
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !261
  %type_count = load i64, ptr %field, align 8, !dbg !261
  ret i64 %type_count, !dbg !261
}

define i64 @json_serde_get_impl_count(i64 %0) !dbg !262 {
entry:
  %reg = alloca i64, align 8, !dbg !261
  store i64 %0, ptr %reg, align 8, !dbg !261
  %reg1 = load i64, ptr %reg, align 8, !dbg !263, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !263
  %impl_count = load i64, ptr %field, align 8, !dbg !263
  ret i64 %impl_count, !dbg !263
}

define i64 @json_serde_get_method_count(i64 %0) !dbg !264 {
entry:
  %reg = alloca i64, align 8, !dbg !263
  store i64 %0, ptr %reg, align 8, !dbg !263
  %reg1 = load i64, ptr %reg, align 8, !dbg !265, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !265
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !265
  %method_count = load i64, ptr %field, align 8, !dbg !265
  ret i64 %method_count, !dbg !265
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/encoding/json/serde.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_serde_registry_new", linkageName: "json_serde_registry_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 69, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "json_serde_register_type", linkageName: "json_serde_register_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13, !14}
!8 = !DILocalVariable(name: "already", scope: !6, file: !1, line: 92, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 93, type: !9)
!11 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 94, type: !9)
!12 = !DILocalVariable(name: "start", scope: !6, file: !1, line: 114, type: !9)
!13 = !DILocalVariable(name: "field_len", scope: !6, file: !1, line: 115, type: !9)
!14 = !DILocalVariable(name: "fi", scope: !6, file: !1, line: 116, type: !9)
!15 = !DILocation(line: 92, column: 5, scope: !6)
!16 = !{!17, !17, i64 0}
!17 = !{!"vela_i64", !18, i64 0}
!18 = !{!"omnipotent_char", !19, i64 0}
!19 = !{!"Vela TBAA"}
!20 = !DILocation(line: 92, scope: !6)
!21 = !DILocation(line: 93, column: 5, scope: !6)
!22 = !DILocation(line: 93, scope: !6)
!23 = !DILocation(line: 94, column: 5, scope: !6)
!24 = !DILocation(line: 94, scope: !6)
!25 = !DILocation(line: 95, column: 5, scope: !6)
!26 = !DILocation(line: 101, column: 11, scope: !6)
!27 = !DILocation(line: 98, column: 25, scope: !6)
!28 = !DILocation(line: 106, column: 24, scope: !6)
!29 = !DILocation(line: 114, column: 5, scope: !6)
!30 = !DILocation(line: 114, scope: !6)
!31 = !DILocation(line: 115, column: 5, scope: !6)
!32 = !DILocation(line: 115, scope: !6)
!33 = !DILocation(line: 116, column: 5, scope: !6)
!34 = !DILocation(line: 116, scope: !6)
!35 = !DILocation(line: 117, column: 5, scope: !6)
!36 = !DILocation(line: 121, column: 25, scope: !6)
!37 = !DILocation(line: 122, column: 12, scope: !6)
!38 = !DILocation(line: 129, column: 20, scope: !6)
!39 = !DILocation(line: 130, column: 5, scope: !6)
!40 = distinct !DISubprogram(name: "json_serde_register_method_internal", linkageName: "json_serde_register_method_internal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43}
!42 = !DILocalVariable(name: "i", scope: !40, file: !1, line: 185, type: !9)
!43 = !DILocalVariable(name: "n", scope: !40, file: !1, line: 186, type: !9)
!44 = !DILocation(line: 180, column: 5, scope: !45)
!45 = distinct !DISubprogram(name: "json_serde_register_field", linkageName: "json_serde_register_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48, !49, !50, !51, !52, !53, !54}
!47 = !DILocalVariable(name: "type_idx", scope: !45, file: !1, line: 139, type: !9)
!48 = !DILocalVariable(name: "i", scope: !45, file: !1, line: 140, type: !9)
!49 = !DILocalVariable(name: "n", scope: !45, file: !1, line: 141, type: !9)
!50 = !DILocalVariable(name: "start", scope: !45, file: !1, line: 155, type: !9)
!51 = !DILocalVariable(name: "length", scope: !45, file: !1, line: 156, type: !9)
!52 = !DILocalVariable(name: "expected_tail", scope: !45, file: !1, line: 157, type: !9)
!53 = !DILocalVariable(name: "new_lengths", scope: !45, file: !1, line: 169, type: !9)
!54 = !DILocalVariable(name: "j", scope: !45, file: !1, line: 170, type: !9)
!55 = !DILocation(line: 185, column: 5, scope: !40)
!56 = !DILocation(line: 185, scope: !40)
!57 = !DILocation(line: 186, column: 5, scope: !40)
!58 = !DILocation(line: 186, scope: !40)
!59 = !DILocation(line: 187, column: 5, scope: !40)
!60 = !DILocation(line: 195, column: 11, scope: !40)
!61 = !DILocation(line: 200, column: 22, scope: !40)
!62 = !DILocation(line: 201, column: 5, scope: !40)
!63 = !DILocation(line: 191, column: 21, scope: !40)
!64 = !DILocation(line: 139, column: 5, scope: !45)
!65 = !DILocation(line: 139, scope: !45)
!66 = !DILocation(line: 140, column: 5, scope: !45)
!67 = !DILocation(line: 140, scope: !45)
!68 = !DILocation(line: 141, column: 5, scope: !45)
!69 = !DILocation(line: 141, scope: !45)
!70 = !DILocation(line: 142, column: 5, scope: !45)
!71 = !DILocation(line: 146, column: 11, scope: !45)
!72 = !DILocation(line: 144, column: 22, scope: !45)
!73 = !DILocation(line: 150, column: 9, scope: !45)
!74 = !DILocation(line: 155, column: 5, scope: !45)
!75 = !DILocation(line: 155, scope: !45)
!76 = !DILocation(line: 156, column: 5, scope: !45)
!77 = !DILocation(line: 156, scope: !45)
!78 = !DILocation(line: 157, column: 5, scope: !45)
!79 = !DILocation(line: 157, scope: !45)
!80 = !DILocation(line: 160, column: 9, scope: !45)
!81 = !DILocation(line: 166, column: 21, scope: !45)
!82 = !DILocation(line: 169, column: 5, scope: !45)
!83 = !DILocation(line: 169, scope: !45)
!84 = !DILocation(line: 170, column: 5, scope: !45)
!85 = !DILocation(line: 170, scope: !45)
!86 = !DILocation(line: 171, column: 5, scope: !45)
!87 = !DILocation(line: 179, column: 28, scope: !45)
!88 = !DILocation(line: 177, column: 11, scope: !45)
!89 = distinct !DISubprogram(name: "json_serde_serialize_string", linkageName: "json_serde_serialize_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!90 = !DILocation(line: 210, column: 5, scope: !89)
!91 = distinct !DISubprogram(name: "json_serde_serialize_int", linkageName: "json_serde_serialize_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 215, column: 5, scope: !91)
!93 = distinct !DISubprogram(name: "json_serde_serialize_bool", linkageName: "json_serde_serialize_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!94 = !DILocation(line: 220, column: 5, scope: !93)
!95 = distinct !DISubprogram(name: "json_serde_serialize_null", linkageName: "json_serde_serialize_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 225, column: 5, scope: !95)
!97 = distinct !DISubprogram(name: "json_serde_begin_object", linkageName: "json_serde_begin_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99}
!99 = !DILocalVariable(name: "state", scope: !97, file: !1, line: 234, type: !9)
!100 = !DILocation(line: 234, column: 5, scope: !97)
!101 = !DILocation(line: 234, scope: !97)
!102 = !DILocation(line: 235, column: 5, scope: !97)
!103 = distinct !DISubprogram(name: "json_serde_add_string_field", linkageName: "json_serde_add_string_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105}
!105 = !DILocalVariable(name: "s1", scope: !103, file: !1, line: 240, type: !9)
!106 = !DILocation(line: 240, column: 5, scope: !103)
!107 = !DILocation(line: 240, scope: !103)
!108 = !DILocation(line: 241, column: 5, scope: !103)
!109 = distinct !DISubprogram(name: "json_serde_add_int_field", linkageName: "json_serde_add_int_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111}
!111 = !DILocalVariable(name: "s1", scope: !109, file: !1, line: 246, type: !9)
!112 = !DILocation(line: 246, column: 5, scope: !109)
!113 = !DILocation(line: 246, scope: !109)
!114 = !DILocation(line: 247, column: 5, scope: !109)
!115 = distinct !DISubprogram(name: "json_serde_add_bool_field", linkageName: "json_serde_add_bool_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117}
!117 = !DILocalVariable(name: "s1", scope: !115, file: !1, line: 252, type: !9)
!118 = !DILocation(line: 252, column: 5, scope: !115)
!119 = !DILocation(line: 252, scope: !115)
!120 = !DILocation(line: 253, column: 5, scope: !115)
!121 = distinct !DISubprogram(name: "json_serde_end_object", linkageName: "json_serde_end_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123}
!123 = !DILocalVariable(name: "s1", scope: !121, file: !1, line: 258, type: !9)
!124 = !DILocation(line: 258, column: 5, scope: !121)
!125 = !DILocation(line: 258, scope: !121)
!126 = !DILocation(line: 259, column: 5, scope: !121)
!127 = distinct !DISubprogram(name: "json_serde_serialize_list_strings", linkageName: "json_serde_serialize_list_strings", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129, !130, !131, !132}
!129 = !DILocalVariable(name: "state", scope: !127, file: !1, line: 268, type: !9)
!130 = !DILocalVariable(name: "s", scope: !127, file: !1, line: 269, type: !9)
!131 = !DILocalVariable(name: "n", scope: !127, file: !1, line: 270, type: !9)
!132 = !DILocalVariable(name: "i", scope: !127, file: !1, line: 271, type: !9)
!133 = !DILocation(line: 268, column: 5, scope: !127)
!134 = !DILocation(line: 268, scope: !127)
!135 = !DILocation(line: 269, column: 5, scope: !127)
!136 = !DILocation(line: 269, scope: !127)
!137 = !DILocation(line: 270, column: 5, scope: !127)
!138 = !DILocation(line: 270, scope: !127)
!139 = !DILocation(line: 271, column: 5, scope: !127)
!140 = !DILocation(line: 271, scope: !127)
!141 = !DILocation(line: 272, column: 5, scope: !127)
!142 = !DILocation(line: 273, column: 11, scope: !127)
!143 = !DILocation(line: 274, column: 11, scope: !127)
!144 = !DILocation(line: 276, column: 7, scope: !127)
!145 = !DILocation(line: 277, column: 5, scope: !127)
!146 = distinct !DISubprogram(name: "json_serde_serialize_list_ints", linkageName: "json_serde_serialize_list_ints", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149, !150, !151}
!148 = !DILocalVariable(name: "state", scope: !146, file: !1, line: 282, type: !9)
!149 = !DILocalVariable(name: "s", scope: !146, file: !1, line: 283, type: !9)
!150 = !DILocalVariable(name: "n", scope: !146, file: !1, line: 284, type: !9)
!151 = !DILocalVariable(name: "i", scope: !146, file: !1, line: 285, type: !9)
!152 = !DILocation(line: 282, column: 5, scope: !146)
!153 = !DILocation(line: 282, scope: !146)
!154 = !DILocation(line: 283, column: 5, scope: !146)
!155 = !DILocation(line: 283, scope: !146)
!156 = !DILocation(line: 284, column: 5, scope: !146)
!157 = !DILocation(line: 284, scope: !146)
!158 = !DILocation(line: 285, column: 5, scope: !146)
!159 = !DILocation(line: 285, scope: !146)
!160 = !DILocation(line: 286, column: 5, scope: !146)
!161 = !DILocation(line: 287, column: 11, scope: !146)
!162 = !DILocation(line: 288, column: 11, scope: !146)
!163 = !DILocation(line: 290, column: 7, scope: !146)
!164 = !DILocation(line: 291, column: 5, scope: !146)
!165 = distinct !DISubprogram(name: "json_serde_deserialize_string", linkageName: "json_serde_deserialize_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!166 = !DILocation(line: 300, column: 5, scope: !165)
!167 = distinct !DISubprogram(name: "json_serde_deserialize_int", linkageName: "json_serde_deserialize_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!168 = !DILocation(line: 305, column: 5, scope: !167)
!169 = distinct !DISubprogram(name: "json_serde_deserialize_bool", linkageName: "json_serde_deserialize_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!170 = !DILocation(line: 310, column: 5, scope: !169)
!171 = distinct !DISubprogram(name: "json_serde_can_serialize", linkageName: "json_serde_can_serialize", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174}
!173 = !DILocalVariable(name: "i", scope: !171, file: !1, line: 319, type: !9)
!174 = !DILocalVariable(name: "n", scope: !171, file: !1, line: 320, type: !9)
!175 = !DILocation(line: 319, column: 5, scope: !171)
!176 = !DILocation(line: 319, scope: !171)
!177 = !DILocation(line: 320, column: 5, scope: !171)
!178 = !DILocation(line: 320, scope: !171)
!179 = !DILocation(line: 321, column: 5, scope: !171)
!180 = !DILocation(line: 329, column: 5, scope: !171)
!181 = !DILocation(line: 324, column: 17, scope: !171)
!182 = !DILocation(line: 327, column: 11, scope: !171)
!183 = distinct !DISubprogram(name: "json_serde_get_field_count", linkageName: "json_serde_get_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !184)
!184 = !{!185, !186}
!185 = !DILocalVariable(name: "i", scope: !183, file: !1, line: 334, type: !9)
!186 = !DILocalVariable(name: "n", scope: !183, file: !1, line: 335, type: !9)
!187 = !DILocation(line: 334, column: 5, scope: !183)
!188 = !DILocation(line: 334, scope: !183)
!189 = !DILocation(line: 335, column: 5, scope: !183)
!190 = !DILocation(line: 335, scope: !183)
!191 = !DILocation(line: 336, column: 5, scope: !183)
!192 = !DILocation(line: 342, column: 5, scope: !183)
!193 = !DILocation(line: 338, column: 13, scope: !183)
!194 = !DILocation(line: 340, column: 11, scope: !183)
!195 = distinct !DISubprogram(name: "json_serde_get_field_name", linkageName: "json_serde_get_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200, !201}
!197 = !DILocalVariable(name: "i", scope: !195, file: !1, line: 347, type: !9)
!198 = !DILocalVariable(name: "n", scope: !195, file: !1, line: 348, type: !9)
!199 = !DILocalVariable(name: "start", scope: !195, file: !1, line: 351, type: !9)
!200 = !DILocalVariable(name: "length", scope: !195, file: !1, line: 352, type: !9)
!201 = !DILocalVariable(name: "offset", scope: !195, file: !1, line: 355, type: !9)
!202 = !DILocation(line: 347, column: 5, scope: !195)
!203 = !DILocation(line: 347, scope: !195)
!204 = !DILocation(line: 348, column: 5, scope: !195)
!205 = !DILocation(line: 348, scope: !195)
!206 = !DILocation(line: 349, column: 5, scope: !195)
!207 = !DILocation(line: 360, column: 5, scope: !195)
!208 = !DILocation(line: 351, column: 13, scope: !195)
!209 = !DILocation(line: 351, scope: !195)
!210 = !DILocation(line: 352, column: 13, scope: !195)
!211 = !DILocation(line: 352, scope: !195)
!212 = !DILocation(line: 356, column: 13, scope: !195)
!213 = !DILocation(line: 358, column: 11, scope: !195)
!214 = !DILocation(line: 353, column: 26, scope: !195)
!215 = !DILocation(line: 354, column: 32, scope: !195)
!216 = !DILocation(line: 355, column: 13, scope: !195)
!217 = !DILocation(line: 355, scope: !195)
!218 = distinct !DISubprogram(name: "json_serde_get_field_type", linkageName: "json_serde_get_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220, !221, !222, !223, !224}
!220 = !DILocalVariable(name: "i", scope: !218, file: !1, line: 365, type: !9)
!221 = !DILocalVariable(name: "n", scope: !218, file: !1, line: 366, type: !9)
!222 = !DILocalVariable(name: "start", scope: !218, file: !1, line: 369, type: !9)
!223 = !DILocalVariable(name: "length", scope: !218, file: !1, line: 370, type: !9)
!224 = !DILocalVariable(name: "offset", scope: !218, file: !1, line: 373, type: !9)
!225 = !DILocation(line: 365, column: 5, scope: !218)
!226 = !DILocation(line: 365, scope: !218)
!227 = !DILocation(line: 366, column: 5, scope: !218)
!228 = !DILocation(line: 366, scope: !218)
!229 = !DILocation(line: 367, column: 5, scope: !218)
!230 = !DILocation(line: 378, column: 5, scope: !218)
!231 = !DILocation(line: 369, column: 13, scope: !218)
!232 = !DILocation(line: 369, scope: !218)
!233 = !DILocation(line: 370, column: 13, scope: !218)
!234 = !DILocation(line: 370, scope: !218)
!235 = !DILocation(line: 374, column: 13, scope: !218)
!236 = !DILocation(line: 376, column: 11, scope: !218)
!237 = !DILocation(line: 371, column: 26, scope: !218)
!238 = !DILocation(line: 372, column: 32, scope: !218)
!239 = !DILocation(line: 373, column: 13, scope: !218)
!240 = !DILocation(line: 373, scope: !218)
!241 = distinct !DISubprogram(name: "json_serde_resolve_method", linkageName: "json_serde_resolve_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !242)
!242 = !{!243, !244, !245, !246}
!243 = !DILocalVariable(name: "can", scope: !241, file: !1, line: 385, type: !9)
!244 = !DILocalVariable(name: "i", scope: !241, file: !1, line: 390, type: !9)
!245 = !DILocalVariable(name: "n", scope: !241, file: !1, line: 391, type: !9)
!246 = !DILocalVariable(name: "dot_method", scope: !241, file: !1, line: 396, type: !9)
!247 = !DILocation(line: 385, column: 5, scope: !241)
!248 = !DILocation(line: 385, scope: !241)
!249 = !DILocation(line: 387, column: 9, scope: !241)
!250 = !DILocation(line: 390, column: 5, scope: !241)
!251 = !DILocation(line: 390, scope: !241)
!252 = !DILocation(line: 391, column: 5, scope: !241)
!253 = !DILocation(line: 391, scope: !241)
!254 = !DILocation(line: 392, column: 5, scope: !241)
!255 = !DILocation(line: 403, column: 5, scope: !241)
!256 = !DILocation(line: 397, column: 21, scope: !241)
!257 = !DILocation(line: 401, column: 11, scope: !241)
!258 = !DILocation(line: 396, column: 21, scope: !241)
!259 = !DILocation(line: 396, scope: !241)
!260 = distinct !DISubprogram(name: "json_serde_get_type_count", linkageName: "json_serde_get_type_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!261 = !DILocation(line: 408, column: 5, scope: !260)
!262 = distinct !DISubprogram(name: "json_serde_get_impl_count", linkageName: "json_serde_get_impl_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!263 = !DILocation(line: 413, column: 5, scope: !262)
!264 = distinct !DISubprogram(name: "json_serde_get_method_count", linkageName: "json_serde_get_method_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!265 = !DILocation(line: 418, column: 5, scope: !264)
