; ModuleID = 'bootstrap/stage2/src/stdlib/json/json.vl'
source_filename = "bootstrap/stage2/src/stdlib/json/json.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"null\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.2 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"int\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"float\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.6 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"object\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare ptr @__vela_string_concat(ptr, ptr)

define i64 @JsonValueKind.Null() {
entry:
  ret i64 0
}

define i64 @JsonValueKind.Bool() {
entry:
  ret i64 1
}

define i64 @JsonValueKind.Int() {
entry:
  ret i64 2
}

define i64 @JsonValueKind.Float() {
entry:
  ret i64 3
}

define i64 @JsonValueKind.String() {
entry:
  ret i64 4
}

define i64 @JsonValueKind.Array() {
entry:
  ret i64 5
}

define i64 @JsonValueKind.Object() {
entry:
  ret i64 6
}

define i64 @JsonValue.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @JsonValue.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_bool_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %bool_val = load i64, ptr %f.ptr, align 8
  ret i64 %bool_val
}

define i64 @JsonValue.__field_set_bool_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_int_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %int_val = load i64, ptr %f.ptr, align 8
  ret i64 %int_val
}

define i64 @JsonValue.__field_set_int_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_float_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %float_val = load i64, ptr %f.ptr, align 8
  ret i64 %float_val
}

define i64 @JsonValue.__field_set_float_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_str_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %str_val = load i64, ptr %f.ptr, align 8
  ret i64 %str_val
}

define i64 @JsonValue.__field_set_str_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_container_id(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %container_id = load i64, ptr %f.ptr, align 8
  ret i64 %container_id
}

define i64 @JsonValue.__field_set_container_id(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @json_value_kind_id(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 0, !dbg !6

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !10

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !10
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !10

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !11

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !11
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !12

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !12
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !12

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !5
}

define internal i1 @json_value_kind_eq(i64 %0, i64 %1) !dbg !13 {
entry:
  %a = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %a, align 8, !dbg !6
  %b = alloca i64, align 8, !dbg !6
  store i64 %1, ptr %b, align 8, !dbg !6
  %a1 = load i64, ptr %a, align 8, !dbg !14
  %a.ptr = inttoptr i64 %a1 to ptr, !dbg !14
  %call = call i64 @json_value_kind_id(ptr %a.ptr), !dbg !14
  %b2 = load i64, ptr %b, align 8, !dbg !14
  %a.ptr3 = inttoptr i64 %b2 to ptr, !dbg !14
  %call4 = call i64 @json_value_kind_id(ptr %a.ptr3), !dbg !14
  %eq = icmp eq i64 %call, %call4, !dbg !14
  %eq.i64 = zext i1 %eq to i64, !dbg !14
  %r.i1 = trunc i64 %eq.i64 to i1, !dbg !14
  ret i1 %r.i1, !dbg !14
}

define ptr @json_value_kind_name(i64 %0) !dbg !15 {
entry:
  %kind = alloca i64, align 8, !dbg !14
  store i64 %0, ptr %kind, align 8, !dbg !14
  %kind1 = load i64, ptr %kind, align 8, !dbg !14
  %match.res = alloca i64, align 8, !dbg !14
  store i64 0, ptr %match.res, align 8, !dbg !14
  %tag = and i64 %kind1, 255, !dbg !14
  %match.cmp = icmp eq i64 %tag, 0, !dbg !14
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !14

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !17

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !18

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !18
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !18

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !19

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !19
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !19

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !20

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !20
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !20

match.arm8:                                       ; preds = %match.next7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !21

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !21
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !21

match.arm11:                                      ; preds = %match.next10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !22

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !22
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !22

match.arm14:                                      ; preds = %match.next13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !23

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !23
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !23

match.arm17:                                      ; preds = %match.next16
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !16
}

define i1 @jv_is_null(ptr %0) !dbg !24 {
entry:
  %val = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %val, align 8, !dbg !17
  %val1 = load ptr, ptr %val, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !25
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %kind = load i64, ptr %field, align 8, !dbg !25
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !25
  %call = call i1 @json_value_kind_eq(ptr %a.ptr, ptr null), !dbg !25
  %p.i64 = zext i1 %call to i64, !dbg !25
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !25
  ret i1 %r.i1, !dbg !25
}

define i1 @jv_is_bool(ptr %0) !dbg !26 {
entry:
  %val = alloca ptr, align 8, !dbg !25
  store ptr %0, ptr %val, align 8, !dbg !25
  %val1 = load ptr, ptr %val, align 8, !dbg !27
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !27
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !27
  %kind = load i64, ptr %field, align 8, !dbg !27
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !27
  %call = call i1 @json_value_kind_eq(ptr %a.ptr, ptr inttoptr (i64 1 to ptr)), !dbg !27
  %p.i64 = zext i1 %call to i64, !dbg !27
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !27
  ret i1 %r.i1, !dbg !27
}

define i1 @jv_is_int(ptr %0) !dbg !28 {
entry:
  %val = alloca ptr, align 8, !dbg !27
  store ptr %0, ptr %val, align 8, !dbg !27
  %val1 = load ptr, ptr %val, align 8, !dbg !29
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !29
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  %kind = load i64, ptr %field, align 8, !dbg !29
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !29
  %call = call i1 @json_value_kind_eq(ptr %a.ptr, ptr inttoptr (i64 2 to ptr)), !dbg !29
  %p.i64 = zext i1 %call to i64, !dbg !29
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !29
  ret i1 %r.i1, !dbg !29
}

define i1 @jv_is_float(ptr %0) !dbg !30 {
entry:
  %val = alloca ptr, align 8, !dbg !29
  store ptr %0, ptr %val, align 8, !dbg !29
  %val1 = load ptr, ptr %val, align 8, !dbg !31
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !31
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %kind = load i64, ptr %field, align 8, !dbg !31
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !31
  %call = call i1 @json_value_kind_eq(ptr %a.ptr, ptr inttoptr (i64 3 to ptr)), !dbg !31
  %p.i64 = zext i1 %call to i64, !dbg !31
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !31
  ret i1 %r.i1, !dbg !31
}

define i1 @jv_is_string(ptr %0) !dbg !32 {
entry:
  %val = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %val, align 8, !dbg !31
  %val1 = load ptr, ptr %val, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !33
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !33
  %kind = load i64, ptr %field, align 8, !dbg !33
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !33
  %call = call i1 @json_value_kind_eq(ptr %a.ptr, ptr inttoptr (i64 4 to ptr)), !dbg !33
  %p.i64 = zext i1 %call to i64, !dbg !33
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !33
  ret i1 %r.i1, !dbg !33
}

define i1 @jv_is_array(ptr %0) !dbg !34 {
entry:
  %val = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %val, align 8, !dbg !33
  %val1 = load ptr, ptr %val, align 8, !dbg !35
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !35
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %kind = load i64, ptr %field, align 8, !dbg !35
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !35
  %call = call i1 @json_value_kind_eq(ptr %a.ptr, ptr inttoptr (i64 5 to ptr)), !dbg !35
  %p.i64 = zext i1 %call to i64, !dbg !35
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !35
  ret i1 %r.i1, !dbg !35
}

define i1 @jv_is_object(ptr %0) !dbg !36 {
entry:
  %val = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %val, align 8, !dbg !35
  %val1 = load ptr, ptr %val, align 8, !dbg !37
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !37
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %kind = load i64, ptr %field, align 8, !dbg !37
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !37
  %call = call i1 @json_value_kind_eq(ptr %a.ptr, ptr inttoptr (i64 6 to ptr)), !dbg !37
  %p.i64 = zext i1 %call to i64, !dbg !37
  %r.i1 = trunc i64 %p.i64 to i1, !dbg !37
  ret i1 %r.i1, !dbg !37
}

define ptr @jv_null() !dbg !38 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !39
  store i64 0, ptr %field, align 8, !dbg !39
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !39
  store i64 0, ptr %field1, align 8, !dbg !39
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !39
  store i64 0, ptr %field2, align 8, !dbg !39
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !39
  store i64 0, ptr %field3, align 8, !dbg !39
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !39
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !39
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !39
  store i64 0, ptr %field5, align 8, !dbg !39
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !39
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !39
  ret ptr %ret.ptr, !dbg !39
}

declare noalias ptr @malloc(i32)

define ptr @jv_bool(i1 %0) !dbg !40 {
entry:
  %val = alloca i64, align 8, !dbg !39
  %p.i64 = zext i1 %0 to i64, !dbg !39
  store i64 %p.i64, ptr %val, align 8, !dbg !39
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 1, ptr %field, align 8, !dbg !41
  %val1 = load i64, ptr %val, align 8, !dbg !41
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 %val1, ptr %field2, align 8, !dbg !41
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 0, ptr %field3, align 8, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !41
  store i64 0, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !41
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !41
  store i64 0, ptr %field6, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !41
  ret ptr %ret.ptr, !dbg !41
}

define ptr @jv_int(i64 %0) !dbg !42 {
entry:
  %val = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %val, align 8, !dbg !41
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 2, ptr %field, align 8, !dbg !43
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 0, ptr %field1, align 8, !dbg !43
  %val2 = load i64, ptr %val, align 8, !dbg !43
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 %val2, ptr %field3, align 8, !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 0, ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !43
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !43
  store i64 0, ptr %field6, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !43
  ret ptr %ret.ptr, !dbg !43
}

define ptr @jv_float(double %0) !dbg !44 {
entry:
  %val = alloca i64, align 8, !dbg !43
  %p.i64 = bitcast double %0 to i64, !dbg !43
  store i64 %p.i64, ptr %val, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 3, ptr %field, align 8, !dbg !45
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 0, ptr %field1, align 8, !dbg !45
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 0, ptr %field2, align 8, !dbg !45
  %val3 = load i64, ptr %val, align 8, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 %val3, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 0, ptr %field6, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !45
  ret ptr %ret.ptr, !dbg !45
}

define ptr @jv_string(ptr %0) !dbg !46 {
entry:
  %val = alloca ptr, align 8, !dbg !45
  store ptr %0, ptr %val, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 4, ptr %field, align 8, !dbg !47
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 0, ptr %field1, align 8, !dbg !47
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 0, ptr %field2, align 8, !dbg !47
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 0, ptr %field3, align 8, !dbg !47
  %val4 = load ptr, ptr %val, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %val4 to i64, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 %v.i64, ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 0, ptr %field6, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !47
  ret ptr %ret.ptr, !dbg !47
}

define ptr @jv_array(i64 %0) !dbg !48 {
entry:
  %id = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %id, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 5, ptr %field, align 8, !dbg !49
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 0, ptr %field1, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 0, ptr %field2, align 8, !dbg !49
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 0, ptr %field3, align 8, !dbg !49
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !49
  %id5 = load i64, ptr %id, align 8, !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 %id5, ptr %field6, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !49
  ret ptr %ret.ptr, !dbg !49
}

define ptr @jv_object(i64 %0) !dbg !50 {
entry:
  %id = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %id, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 6, ptr %field, align 8, !dbg !51
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 0, ptr %field1, align 8, !dbg !51
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 0, ptr %field2, align 8, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 0, ptr %field3, align 8, !dbg !51
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !51
  %id5 = load i64, ptr %id, align 8, !dbg !51
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 %id5, ptr %field6, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !51
  ret ptr %ret.ptr, !dbg !51
}

define i64 @jv_container_id(ptr %0) !dbg !52 {
entry:
  %val = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %val, align 8, !dbg !51
  %val1 = load ptr, ptr %val, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !53
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !53
  %container_id = load i64, ptr %field, align 8, !dbg !53
  ret i64 %container_id, !dbg !53
}

define i1 @jv_as_bool(ptr %0) !dbg !54 {
entry:
  %val = alloca ptr, align 8, !dbg !53
  store ptr %0, ptr %val, align 8, !dbg !53
  %val1 = load ptr, ptr %val, align 8, !dbg !53
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !53
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !53
  %call = call i1 @jv_is_bool(ptr %a.ptr), !dbg !53
  %p.i64 = zext i1 %call to i64, !dbg !53
  %cond = trunc i64 %p.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %val2 = load ptr, ptr %val, align 8, !dbg !55
  %v.i643 = ptrtoint ptr %val2 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !55
  %bool_val = load i64, ptr %field, align 8, !dbg !55
  %r.i1 = trunc i64 %bool_val to i1, !dbg !55
  ret i1 %r.i1, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  ret i1 false, !dbg !56
}

define i64 @jv_as_int(ptr %0) !dbg !57 {
entry:
  %val = alloca ptr, align 8, !dbg !56
  store ptr %0, ptr %val, align 8, !dbg !56
  %val1 = load ptr, ptr %val, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !56
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !56
  %call = call i1 @jv_is_int(ptr %a.ptr), !dbg !56
  %p.i64 = zext i1 %call to i64, !dbg !56
  %cond = trunc i64 %p.i64 to i1, !dbg !56
  br i1 %cond, label %then, label %else, !dbg !56

then:                                             ; preds = %entry
  %val2 = load ptr, ptr %val, align 8, !dbg !58
  %v.i643 = ptrtoint ptr %val2 to i64, !dbg !58
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !58
  %int_val = load i64, ptr %field, align 8, !dbg !58
  ret i64 %int_val, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else
  ret i64 0, !dbg !59
}

define double @jv_as_float(ptr %0) !dbg !60 {
entry:
  %val = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %val, align 8, !dbg !59
  %val1 = load ptr, ptr %val, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !59
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %call = call i1 @jv_is_float(ptr %a.ptr), !dbg !59
  %p.i64 = zext i1 %call to i64, !dbg !59
  %cond = trunc i64 %p.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %val2 = load ptr, ptr %val, align 8, !dbg !61
  %v.i643 = ptrtoint ptr %val2 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !61
  %float_val = load i64, ptr %field, align 8, !dbg !61
  %r.f64 = bitcast i64 %float_val to double, !dbg !61
  ret double %r.f64, !dbg !61

else:                                             ; preds = %entry
  br label %merge, !dbg !61

merge:                                            ; preds = %else
  ret double 0.000000e+00, !dbg !62
}

define ptr @jv_as_string(ptr %0) !dbg !63 {
entry:
  %val = alloca ptr, align 8, !dbg !62
  store ptr %0, ptr %val, align 8, !dbg !62
  %val1 = load ptr, ptr %val, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !62
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %call = call i1 @jv_is_string(ptr %a.ptr), !dbg !62
  %p.i64 = zext i1 %call to i64, !dbg !62
  %cond = trunc i64 %p.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %val2 = load ptr, ptr %val, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %val2 to i64, !dbg !64
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !64
  %str_val = load i64, ptr %field, align 8, !dbg !64
  %ret.ptr = inttoptr i64 %str_val to ptr, !dbg !64
  ret ptr %ret.ptr, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !65
}

define ptr @jv_kind_name(ptr %0) !dbg !66 {
entry:
  %val = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %val, align 8, !dbg !65
  %val1 = load ptr, ptr %val, align 8, !dbg !67
  %v.i64 = ptrtoint ptr %val1 to i64, !dbg !67
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !67
  %kind = load i64, ptr %field, align 8, !dbg !67
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !67
  %call = call ptr @json_value_kind_name(ptr %a.ptr), !dbg !67
  %r.i64 = ptrtoint ptr %call to i64, !dbg !67
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !67
  ret ptr %ret.ptr, !dbg !67
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/json/json.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_value_kind_id", linkageName: "json_value_kind_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 33, column: 35, scope: !2)
!6 = !DILocation(line: 35, column: 5, scope: !2)
!7 = !DILocation(line: 27, column: 33, scope: !2)
!8 = !DILocation(line: 28, column: 33, scope: !2)
!9 = !DILocation(line: 29, column: 32, scope: !2)
!10 = !DILocation(line: 30, column: 34, scope: !2)
!11 = !DILocation(line: 31, column: 35, scope: !2)
!12 = !DILocation(line: 32, column: 34, scope: !2)
!13 = distinct !DISubprogram(name: "json_value_kind_eq", linkageName: "json_value_kind_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 39, column: 5, scope: !13)
!15 = distinct !DISubprogram(name: "json_value_kind_name", linkageName: "json_value_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!16 = !DILocation(line: 50, column: 35, scope: !15)
!17 = !DILocation(line: 52, column: 5, scope: !15)
!18 = !DILocation(line: 44, column: 33, scope: !15)
!19 = !DILocation(line: 45, column: 33, scope: !15)
!20 = !DILocation(line: 46, column: 32, scope: !15)
!21 = !DILocation(line: 47, column: 34, scope: !15)
!22 = !DILocation(line: 48, column: 35, scope: !15)
!23 = !DILocation(line: 49, column: 34, scope: !15)
!24 = distinct !DISubprogram(name: "jv_is_null", linkageName: "jv_is_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 56, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "jv_is_bool", linkageName: "jv_is_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 60, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "jv_is_int", linkageName: "jv_is_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 64, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "jv_is_float", linkageName: "jv_is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 68, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "jv_is_string", linkageName: "jv_is_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 72, column: 5, scope: !32)
!34 = distinct !DISubprogram(name: "jv_is_array", linkageName: "jv_is_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 76, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "jv_is_object", linkageName: "jv_is_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 80, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "jv_null", linkageName: "jv_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 84, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "jv_bool", linkageName: "jv_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 95, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "jv_int", linkageName: "jv_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 106, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "jv_float", linkageName: "jv_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 117, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "jv_string", linkageName: "jv_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 128, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "jv_array", linkageName: "jv_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 139, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "jv_object", linkageName: "jv_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 150, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "jv_container_id", linkageName: "jv_container_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 161, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "jv_as_bool", linkageName: "jv_as_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 165, column: 26, scope: !54)
!56 = !DILocation(line: 166, column: 5, scope: !54)
!57 = distinct !DISubprogram(name: "jv_as_int", linkageName: "jv_as_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 170, column: 25, scope: !57)
!59 = !DILocation(line: 171, column: 5, scope: !57)
!60 = distinct !DISubprogram(name: "jv_as_float", linkageName: "jv_as_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 175, column: 27, scope: !60)
!62 = !DILocation(line: 176, column: 5, scope: !60)
!63 = distinct !DISubprogram(name: "jv_as_string", linkageName: "jv_as_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 180, column: 28, scope: !63)
!65 = !DILocation(line: 181, column: 5, scope: !63)
!66 = distinct !DISubprogram(name: "jv_kind_name", linkageName: "jv_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 185, column: 5, scope: !66)
