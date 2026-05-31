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

declare i64 @__vela_string_concat(i64, i64)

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

define i64 @JsonValue.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @JsonValue.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_bool_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %bool_val = load i64, ptr %f.ptr, align 8
  ret i64 %bool_val
}

define i64 @JsonValue.__field_set_bool_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_int_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %int_val = load i64, ptr %f.ptr, align 8
  ret i64 %int_val
}

define i64 @JsonValue.__field_set_int_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_float_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %float_val = load i64, ptr %f.ptr, align 8
  ret i64 %float_val
}

define i64 @JsonValue.__field_set_float_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_str_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %str_val = load i64, ptr %f.ptr, align 8
  ret i64 %str_val
}

define i64 @JsonValue.__field_set_str_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonValue.__field_get_container_id(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %container_id = load i64, ptr %f.ptr, align 8
  ret i64 %container_id
}

define i64 @JsonValue.__field_set_container_id(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @json_value_kind_id(i64 %0) !dbg !2 {
entry:
  %kind = alloca i64, align 8
  store i64 %0, ptr %kind, align 8
  %kind1 = load i64, ptr %kind, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %kind1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 0, !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !15

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !15
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !16

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !16
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !16

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !9
}

define internal i64 @json_value_kind_eq(i64 %0, i64 %1) !dbg !17 {
entry:
  %a = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %a, align 8, !dbg !10
  %b = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %b, align 8, !dbg !10
  %a1 = load i64, ptr %a, align 8, !dbg !18, !tbaa !5
  %call = call i64 @json_value_kind_id(i64 %a1), !dbg !18
  %b2 = load i64, ptr %b, align 8, !dbg !18, !tbaa !5
  %call3 = call i64 @json_value_kind_id(i64 %b2), !dbg !18
  %eq = icmp eq i64 %call, %call3, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  ret i64 %eq.i64, !dbg !18
}

define i64 @json_value_kind_name(i64 %0) !dbg !19 {
entry:
  %kind = alloca i64, align 8, !dbg !18
  store i64 %0, ptr %kind, align 8, !dbg !18
  %kind1 = load i64, ptr %kind, align 8, !dbg !18, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !18
  store i64 0, ptr %match.res, align 8, !dbg !18
  %tag = and i64 %kind1, 255, !dbg !18
  %match.cmp = icmp eq i64 %tag, 0, !dbg !18
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !18

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !21

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !22

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !22
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !22

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !23

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !23

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !24

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !24
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !24

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !25

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !25
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !25

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !26

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !26
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !26

match.arm14:                                      ; preds = %match.next13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !27

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !27
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !27

match.arm17:                                      ; preds = %match.next16
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !20
}

define i64 @jv_is_null(i64 %0) !dbg !28 {
entry:
  %val = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %val, align 8, !dbg !21
  %val1 = load i64, ptr %val, align 8, !dbg !29, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  %kind = load i64, ptr %field, align 8, !dbg !29
  %call = call i64 @json_value_kind_eq(i64 %kind, i64 0), !dbg !29
  ret i64 %call, !dbg !29
}

define i64 @jv_is_bool(i64 %0) !dbg !30 {
entry:
  %val = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %val, align 8, !dbg !29
  %val1 = load i64, ptr %val, align 8, !dbg !31, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !31
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !31
  %kind = load i64, ptr %field, align 8, !dbg !31
  %call = call i64 @json_value_kind_eq(i64 %kind, i64 1), !dbg !31
  ret i64 %call, !dbg !31
}

define i64 @jv_is_int(i64 %0) !dbg !32 {
entry:
  %val = alloca i64, align 8, !dbg !31
  store i64 %0, ptr %val, align 8, !dbg !31
  %val1 = load i64, ptr %val, align 8, !dbg !33, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !33
  %kind = load i64, ptr %field, align 8, !dbg !33
  %call = call i64 @json_value_kind_eq(i64 %kind, i64 2), !dbg !33
  ret i64 %call, !dbg !33
}

define i64 @jv_is_float(i64 %0) !dbg !34 {
entry:
  %val = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %val, align 8, !dbg !33
  %val1 = load i64, ptr %val, align 8, !dbg !35, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !35
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !35
  %kind = load i64, ptr %field, align 8, !dbg !35
  %call = call i64 @json_value_kind_eq(i64 %kind, i64 3), !dbg !35
  ret i64 %call, !dbg !35
}

define i64 @jv_is_string(i64 %0) !dbg !36 {
entry:
  %val = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %val, align 8, !dbg !35
  %val1 = load i64, ptr %val, align 8, !dbg !37, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !37
  %kind = load i64, ptr %field, align 8, !dbg !37
  %call = call i64 @json_value_kind_eq(i64 %kind, i64 4), !dbg !37
  ret i64 %call, !dbg !37
}

define i64 @jv_is_array(i64 %0) !dbg !38 {
entry:
  %val = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %val, align 8, !dbg !37
  %val1 = load i64, ptr %val, align 8, !dbg !39, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !39
  %kind = load i64, ptr %field, align 8, !dbg !39
  %call = call i64 @json_value_kind_eq(i64 %kind, i64 5), !dbg !39
  ret i64 %call, !dbg !39
}

define i64 @jv_is_object(i64 %0) !dbg !40 {
entry:
  %val = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %val, align 8, !dbg !39
  %val1 = load i64, ptr %val, align 8, !dbg !41, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !41
  %kind = load i64, ptr %field, align 8, !dbg !41
  %call = call i64 @json_value_kind_eq(i64 %kind, i64 6), !dbg !41
  ret i64 %call, !dbg !41
}

define i64 @jv_null() !dbg !42 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !43
  store i64 0, ptr %field, align 8, !dbg !43
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !43
  store i64 0, ptr %field1, align 8, !dbg !43
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !43
  store i64 0, ptr %field2, align 8, !dbg !43
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !43
  store i64 0, ptr %field3, align 8, !dbg !43
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !43
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !43
  store i64 0, ptr %field5, align 8, !dbg !43
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !43
  ret i64 %struct.i64, !dbg !43
}

declare noalias ptr @malloc(i32)

define i64 @jv_bool(i64 %0) !dbg !44 {
entry:
  %val = alloca i64, align 8, !dbg !43
  store i64 %0, ptr %val, align 8, !dbg !43
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !45
  store i64 1, ptr %field, align 8, !dbg !45
  %val1 = load i64, ptr %val, align 8, !dbg !45, !tbaa !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !45
  store i64 %val1, ptr %field2, align 8, !dbg !45
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !45
  store i64 0, ptr %field3, align 8, !dbg !45
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !45
  store i64 0, ptr %field4, align 8, !dbg !45
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !45
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !45
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !45
  store i64 0, ptr %field6, align 8, !dbg !45
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !45
  ret i64 %struct.i64, !dbg !45
}

define i64 @jv_int(i64 %0) !dbg !46 {
entry:
  %val = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %val, align 8, !dbg !45
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !47
  store i64 2, ptr %field, align 8, !dbg !47
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !47
  store i64 0, ptr %field1, align 8, !dbg !47
  %val2 = load i64, ptr %val, align 8, !dbg !47, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !47
  store i64 %val2, ptr %field3, align 8, !dbg !47
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !47
  store i64 0, ptr %field4, align 8, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !47
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !47
  store i64 0, ptr %field6, align 8, !dbg !47
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !47
  ret i64 %struct.i64, !dbg !47
}

define i64 @jv_float(i64 %0) !dbg !48 {
entry:
  %val = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %val, align 8, !dbg !47
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !49
  store i64 3, ptr %field, align 8, !dbg !49
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !49
  store i64 0, ptr %field1, align 8, !dbg !49
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !49
  store i64 0, ptr %field2, align 8, !dbg !49
  %val3 = load i64, ptr %val, align 8, !dbg !49, !tbaa !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !49
  store i64 %val3, ptr %field4, align 8, !dbg !49
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !49
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !49
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !49
  store i64 0, ptr %field6, align 8, !dbg !49
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !49
  ret i64 %struct.i64, !dbg !49
}

define i64 @jv_string(i64 %0) !dbg !50 {
entry:
  %val = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %val, align 8, !dbg !49
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !51
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !51
  store i64 4, ptr %field, align 8, !dbg !51
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !51
  store i64 0, ptr %field1, align 8, !dbg !51
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !51
  store i64 0, ptr %field2, align 8, !dbg !51
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !51
  store i64 0, ptr %field3, align 8, !dbg !51
  %val4 = load i64, ptr %val, align 8, !dbg !51, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !51
  store i64 %val4, ptr %field5, align 8, !dbg !51
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !51
  store i64 0, ptr %field6, align 8, !dbg !51
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !51
  ret i64 %struct.i64, !dbg !51
}

define i64 @jv_array(i64 %0) !dbg !52 {
entry:
  %id = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %id, align 8, !dbg !51
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !53
  store i64 5, ptr %field, align 8, !dbg !53
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !53
  store i64 0, ptr %field1, align 8, !dbg !53
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !53
  store i64 0, ptr %field2, align 8, !dbg !53
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !53
  store i64 0, ptr %field3, align 8, !dbg !53
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !53
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !53
  %id5 = load i64, ptr %id, align 8, !dbg !53, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !53
  store i64 %id5, ptr %field6, align 8, !dbg !53
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !53
  ret i64 %struct.i64, !dbg !53
}

define i64 @jv_object(i64 %0) !dbg !54 {
entry:
  %id = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %id, align 8, !dbg !53
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !55
  store i64 6, ptr %field, align 8, !dbg !55
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !55
  store i64 0, ptr %field1, align 8, !dbg !55
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !55
  store i64 0, ptr %field2, align 8, !dbg !55
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !55
  store i64 0, ptr %field3, align 8, !dbg !55
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !55
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !55
  %id5 = load i64, ptr %id, align 8, !dbg !55, !tbaa !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !55
  store i64 %id5, ptr %field6, align 8, !dbg !55
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !55
  ret i64 %struct.i64, !dbg !55
}

define i64 @jv_container_id(i64 %0) !dbg !56 {
entry:
  %val = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %val, align 8, !dbg !55
  %val1 = load i64, ptr %val, align 8, !dbg !57, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !57
  %container_id = load i64, ptr %field, align 8, !dbg !57
  ret i64 %container_id, !dbg !57
}

define i64 @jv_as_bool(i64 %0) !dbg !58 {
entry:
  %val = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %val, align 8, !dbg !57
  %val1 = load i64, ptr %val, align 8, !dbg !57, !tbaa !5
  %call = call i64 @jv_is_bool(i64 %val1), !dbg !57
  %cond = trunc i64 %call to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !59, !tbaa !5
  %s.ptr = inttoptr i64 %val2 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !59
  %bool_val = load i64, ptr %field, align 8, !dbg !59
  ret i64 %bool_val, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else
  ret i64 0, !dbg !60
}

define i64 @jv_as_int(i64 %0) !dbg !61 {
entry:
  %val = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %val, align 8, !dbg !60
  %val1 = load i64, ptr %val, align 8, !dbg !60, !tbaa !5
  %call = call i64 @jv_is_int(i64 %val1), !dbg !60
  %cond = trunc i64 %call to i1, !dbg !60
  br i1 %cond, label %then, label %else, !dbg !60

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !62, !tbaa !5
  %s.ptr = inttoptr i64 %val2 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !62
  %int_val = load i64, ptr %field, align 8, !dbg !62
  ret i64 %int_val, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else
  ret i64 0, !dbg !63
}

define i64 @jv_as_float(i64 %0) !dbg !64 {
entry:
  %val = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %val, align 8, !dbg !63
  %val1 = load i64, ptr %val, align 8, !dbg !63, !tbaa !5
  %call = call i64 @jv_is_float(i64 %val1), !dbg !63
  %cond = trunc i64 %call to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !65, !tbaa !5
  %s.ptr = inttoptr i64 %val2 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !65
  %float_val = load i64, ptr %field, align 8, !dbg !65
  ret i64 %float_val, !dbg !65

else:                                             ; preds = %entry
  br label %merge, !dbg !65

merge:                                            ; preds = %else
  ret i64 0, !dbg !66
}

define i64 @jv_as_string(i64 %0) !dbg !67 {
entry:
  %val = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %val, align 8, !dbg !66
  %val1 = load i64, ptr %val, align 8, !dbg !66, !tbaa !5
  %call = call i64 @jv_is_string(i64 %val1), !dbg !66
  %cond = trunc i64 %call to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  %val2 = load i64, ptr %val, align 8, !dbg !68, !tbaa !5
  %s.ptr = inttoptr i64 %val2 to ptr, !dbg !68
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !68
  %str_val = load i64, ptr %field, align 8, !dbg !68
  ret i64 %str_val, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !69
}

define i64 @jv_kind_name(i64 %0) !dbg !70 {
entry:
  %val = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %val, align 8, !dbg !69
  %val1 = load i64, ptr %val, align 8, !dbg !71, !tbaa !5
  %s.ptr = inttoptr i64 %val1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !71
  %kind = load i64, ptr %field, align 8, !dbg !71
  %call = call i64 @json_value_kind_name(i64 %kind), !dbg !71
  ret i64 %call, !dbg !71
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/json/json.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_value_kind_id", linkageName: "json_value_kind_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 33, column: 35, scope: !2)
!10 = !DILocation(line: 35, column: 5, scope: !2)
!11 = !DILocation(line: 27, column: 33, scope: !2)
!12 = !DILocation(line: 28, column: 33, scope: !2)
!13 = !DILocation(line: 29, column: 32, scope: !2)
!14 = !DILocation(line: 30, column: 34, scope: !2)
!15 = !DILocation(line: 31, column: 35, scope: !2)
!16 = !DILocation(line: 32, column: 34, scope: !2)
!17 = distinct !DISubprogram(name: "json_value_kind_eq", linkageName: "json_value_kind_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 39, column: 5, scope: !17)
!19 = distinct !DISubprogram(name: "json_value_kind_name", linkageName: "json_value_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!20 = !DILocation(line: 50, column: 35, scope: !19)
!21 = !DILocation(line: 52, column: 5, scope: !19)
!22 = !DILocation(line: 44, column: 33, scope: !19)
!23 = !DILocation(line: 45, column: 33, scope: !19)
!24 = !DILocation(line: 46, column: 32, scope: !19)
!25 = !DILocation(line: 47, column: 34, scope: !19)
!26 = !DILocation(line: 48, column: 35, scope: !19)
!27 = !DILocation(line: 49, column: 34, scope: !19)
!28 = distinct !DISubprogram(name: "jv_is_null", linkageName: "jv_is_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 56, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "jv_is_bool", linkageName: "jv_is_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!31 = !DILocation(line: 60, column: 5, scope: !30)
!32 = distinct !DISubprogram(name: "jv_is_int", linkageName: "jv_is_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!33 = !DILocation(line: 64, column: 5, scope: !32)
!34 = distinct !DISubprogram(name: "jv_is_float", linkageName: "jv_is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!35 = !DILocation(line: 68, column: 5, scope: !34)
!36 = distinct !DISubprogram(name: "jv_is_string", linkageName: "jv_is_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 72, column: 5, scope: !36)
!38 = distinct !DISubprogram(name: "jv_is_array", linkageName: "jv_is_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!39 = !DILocation(line: 76, column: 5, scope: !38)
!40 = distinct !DISubprogram(name: "jv_is_object", linkageName: "jv_is_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 80, column: 5, scope: !40)
!42 = distinct !DISubprogram(name: "jv_null", linkageName: "jv_null", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 84, column: 5, scope: !42)
!44 = distinct !DISubprogram(name: "jv_bool", linkageName: "jv_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!45 = !DILocation(line: 95, column: 5, scope: !44)
!46 = distinct !DISubprogram(name: "jv_int", linkageName: "jv_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 106, column: 5, scope: !46)
!48 = distinct !DISubprogram(name: "jv_float", linkageName: "jv_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 117, column: 5, scope: !48)
!50 = distinct !DISubprogram(name: "jv_string", linkageName: "jv_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 128, column: 5, scope: !50)
!52 = distinct !DISubprogram(name: "jv_array", linkageName: "jv_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 139, column: 5, scope: !52)
!54 = distinct !DISubprogram(name: "jv_object", linkageName: "jv_object", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 150, column: 5, scope: !54)
!56 = distinct !DISubprogram(name: "jv_container_id", linkageName: "jv_container_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!57 = !DILocation(line: 161, column: 5, scope: !56)
!58 = distinct !DISubprogram(name: "jv_as_bool", linkageName: "jv_as_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!59 = !DILocation(line: 165, column: 26, scope: !58)
!60 = !DILocation(line: 166, column: 5, scope: !58)
!61 = distinct !DISubprogram(name: "jv_as_int", linkageName: "jv_as_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 170, column: 25, scope: !61)
!63 = !DILocation(line: 171, column: 5, scope: !61)
!64 = distinct !DISubprogram(name: "jv_as_float", linkageName: "jv_as_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 175, column: 27, scope: !64)
!66 = !DILocation(line: 176, column: 5, scope: !64)
!67 = distinct !DISubprogram(name: "jv_as_string", linkageName: "jv_as_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 180, column: 28, scope: !67)
!69 = !DILocation(line: 181, column: 5, scope: !67)
!70 = distinct !DISubprogram(name: "jv_kind_name", linkageName: "jv_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 185, column: 5, scope: !70)
