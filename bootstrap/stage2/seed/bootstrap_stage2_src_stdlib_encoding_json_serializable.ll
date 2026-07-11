; ModuleID = 'bootstrap/stage2/src/stdlib/encoding/json/serializable.vl'
source_filename = "bootstrap/stage2/src/stdlib/encoding/json/serializable.vl"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.1 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"age\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"active\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @__vela_f64_to_string(i64)

declare i64 @json_format_string(i64)

declare i64 @json_format_number(i64)

declare i64 @json_format_bool(i64)

declare i64 @json_build_new()

declare i64 @json_build_object_open(i64)

declare i64 @json_build_object_close(i64)

declare i64 @json_build_key(i64, i64)

declare i64 @json_build_string(i64, i64)

declare i64 @json_build_number(i64, i64)

declare i64 @json_build_bool(i64, i64)

declare i64 @json_build_finish(i64)

declare i64 @jv_as_int(i64)

declare i64 @jv_as_string(i64)

declare i64 @jv_as_bool(i64)

declare i64 @jv_as_float(i64)

define i64 @i64.serialize(i64 %0) {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 4
  %self1 = load i64, ptr %self, align 4
  %call = call i64 @json_format_number(i64 %self1)
  ret i64 %call
}

define i64 @i64.deserialize(i64 %0) {
entry:
  %json = alloca i64, align 8
  store i64 %0, ptr %json, align 4
  %json1 = load i64, ptr %json, align 4
  %call = call i64 @jv_as_int(i64 %json1)
  ret i64 %call
}

define i64 @string.serialize(i64 %0) {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 4
  %self1 = load i64, ptr %self, align 4
  %call = call i64 @json_format_string(i64 %self1)
  ret i64 %call
}

define i64 @string.deserialize(i64 %0) {
entry:
  %json = alloca i64, align 8
  store i64 %0, ptr %json, align 4
  %json1 = load i64, ptr %json, align 4
  %call = call i64 @jv_as_string(i64 %json1)
  ret i64 %call
}

define i64 @bool.serialize(i64 %0) {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 4
  %self1 = load i64, ptr %self, align 4
  %call = call i64 @json_format_bool(i64 %self1)
  ret i64 %call
}

define i64 @bool.deserialize(i64 %0) {
entry:
  %json = alloca i64, align 8
  store i64 %0, ptr %json, align 4
  %json1 = load i64, ptr %json, align 4
  %call = call i64 @jv_as_bool(i64 %json1)
  ret i64 %call
}

define i64 @f64.serialize(i64 %0) {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 4
  %self1 = load i64, ptr %self, align 4
  %call = call i64 @__vela_f64_to_string(i64 %self1)
  ret i64 %call
}

define i64 @f64.deserialize(i64 %0) {
entry:
  %json = alloca i64, align 8
  store i64 %0, ptr %json, align 4
  %json1 = load i64, ptr %json, align 4
  %call = call i64 @jv_as_float(i64 %json1)
  ret i64 %call
}

define i64 @Foo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 4
  ret i64 %name
}

define i64 @Foo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 4
  ret i64 0
}

define i64 @Foo.__field_get_age(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %age = load i64, ptr %f.ptr, align 4
  ret i64 %age
}

define i64 @Foo.__field_set_age(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 4
  ret i64 0
}

define i64 @Foo.__field_get_active(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %active = load i64, ptr %f.ptr, align 4
  ret i64 %active
}

define i64 @Foo.__field_set_active(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 4
  ret i64 0
}

define i64 @json_foo_new(i64 %0, i64 %1, i64 %2) {
entry:
  %name = alloca i64, align 8
  store i64 %0, ptr %name, align 4
  %age = alloca i64, align 8
  store i64 %1, ptr %age, align 4
  %active = alloca i64, align 8
  store i64 %2, ptr %active, align 4
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32))
  %name1 = load i64, ptr %name, align 4
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0
  store i64 %name1, ptr %field, align 4
  %age2 = load i64, ptr %age, align 4
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1
  store i64 %age2, ptr %field3, align 4
  %active4 = load i64, ptr %active, align 4
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2
  store i64 %active4, ptr %field5, align 4
  %struct.i64 = ptrtoint ptr %struct to i64
  ret i64 %struct.i64
}

declare noalias ptr @malloc(i32)

define i64 @Foo.serialize(i64 %0) {
entry:
  %self = alloca i64, align 8
  store i64 %0, ptr %self, align 4
  %s = alloca i64, align 8
  %call = call i64 @json_build_new()
  store i64 %call, ptr %s, align 4
  %s1 = load i64, ptr %s, align 4
  %call2 = call i64 @json_build_object_open(i64 %s1)
  store i64 %call2, ptr %s, align 4
  %s3 = load i64, ptr %s, align 4
  %call4 = call i64 @json_build_key(i64 %s3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  store i64 %call4, ptr %s, align 4
  %s5 = load i64, ptr %s, align 4
  %self6 = load i64, ptr %self, align 4
  %s.ptr = inttoptr i64 %self6 to ptr
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %field, align 4
  %call7 = call i64 @json_build_string(i64 %s5, i64 %name)
  store i64 %call7, ptr %s, align 4
  %s8 = load i64, ptr %s, align 4
  %call9 = call i64 @json_build_key(i64 %s8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64))
  store i64 %call9, ptr %s, align 4
  %s10 = load i64, ptr %s, align 4
  %self11 = load i64, ptr %self, align 4
  %s.ptr12 = inttoptr i64 %self11 to ptr
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1
  %age = load i64, ptr %field13, align 4
  %call14 = call i64 @json_build_number(i64 %s10, i64 %age)
  store i64 %call14, ptr %s, align 4
  %s15 = load i64, ptr %s, align 4
  %call16 = call i64 @json_build_key(i64 %s15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64))
  store i64 %call16, ptr %s, align 4
  %s17 = load i64, ptr %s, align 4
  %self18 = load i64, ptr %self, align 4
  %s.ptr19 = inttoptr i64 %self18 to ptr
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2
  %active = load i64, ptr %field20, align 4
  %call21 = call i64 @json_build_bool(i64 %s17, i64 %active)
  store i64 %call21, ptr %s, align 4
  %s22 = load i64, ptr %s, align 4
  %call23 = call i64 @json_build_object_close(i64 %s22)
  store i64 %call23, ptr %s, align 4
  %s24 = load i64, ptr %s, align 4
  %call25 = call i64 @json_build_finish(i64 %s24)
  ret i64 %call25
}

define i64 @Foo.deserialize(i64 %0) {
entry:
  %json = alloca i64, align 8
  store i64 %0, ptr %json, align 4
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32))
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field, align 4
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1
  store i64 0, ptr %field1, align 4
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2
  store i64 0, ptr %field2, align 4
  %struct.i64 = ptrtoint ptr %struct to i64
  ret i64 %struct.i64
}
