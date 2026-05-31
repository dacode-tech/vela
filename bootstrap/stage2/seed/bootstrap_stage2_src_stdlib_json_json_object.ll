; ModuleID = 'bootstrap/stage2/src/stdlib/json/json_object.vl'
source_filename = "bootstrap/stage2/src/stdlib/json/json_object.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @jv_kind_name(i64)

declare i64 @jv_is_string(i64)

declare i64 @jv_is_int(i64)

declare i64 @jv_is_bool(i64)

declare i64 @jv_is_float(i64)

declare i64 @jv_is_array(i64)

declare i64 @jv_is_object(i64)

declare i64 @jv_as_string(i64)

declare i64 @jv_as_int(i64)

declare i64 @jv_as_bool(i64)

declare i64 @jv_as_float(i64)

declare i64 @jv_container_id(i64)

define i64 @JsonObject.__field_get_keys(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %keys = load i64, ptr %f.ptr, align 8
  ret i64 %keys
}

define i64 @JsonObject.__field_set_keys(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonObject.__field_get_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %values = load i64, ptr %f.ptr, align 8
  ret i64 %values
}

define i64 @JsonObject.__field_set_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonArray.__field_get_elements(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  %elements = load i64, ptr %f.ptr, align 8
  ret i64 %elements
}

define i64 @JsonArray.__field_set_elements(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @json_object_find_index(i64 %0, i64 %1) !dbg !2 {
entry:
  %obj = alloca i64, align 8
  store i64 %0, ptr %obj, align 8
  %key = alloca i64, align 8
  store i64 %1, ptr %key, align 8
  %obj1 = load i64, ptr %obj, align 8, !dbg !10, !tbaa !11
  %s.ptr = inttoptr i64 %obj1 to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !10
  %keys = load i64, ptr %field, align 8, !dbg !10
  %keys2 = alloca i64, align 8, !dbg !10
  store i64 %keys, ptr %keys2, align 8, !dbg !10
    #dbg_declare(ptr %keys2, !6, !DIExpression(), !15)
  %call = call i64 @List.len(i64 %keys), !dbg !16
  %n = alloca i64, align 8, !dbg !16
  store i64 %call, ptr %n, align 8, !dbg !16
    #dbg_declare(ptr %n, !8, !DIExpression(), !17)
  %i = alloca i64, align 8, !dbg !18
  store i64 0, ptr %i, align 8, !dbg !18, !tbaa !11
    #dbg_declare(ptr %i, !9, !DIExpression(), !19)
  br label %while.cond, !dbg !20

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !20, !tbaa !11
  %lt = icmp slt i64 %i3, %call, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond, label %while.body, label %while.end, !dbg !20

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !20, !tbaa !11
  %idx = call i64 @List.__index(i64 %keys, i64 %i4), !dbg !20
  %key5 = load i64, ptr %key, align 8, !dbg !20, !tbaa !11
  %streq = call i64 @str_eq(i64 %idx, i64 %key5), !dbg !20
  %cond6 = trunc i64 %streq to i1, !dbg !20
  br i1 %cond6, label %then, label %else, !dbg !20

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !21

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !22, !tbaa !11
  ret i64 %i7, !dbg !22

else:                                             ; preds = %while.body
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  %i8 = load i64, ptr %i, align 8, !dbg !23, !tbaa !11
  %add = add i64 %i8, 1, !dbg !23
  store i64 %add, ptr %i, align 8, !dbg !23, !tbaa !11
  br label %while.cond, !dbg !23
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @json_array_in_bounds(i64 %0, i64 %1) !dbg !24 {
entry:
  %arr = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %arr, align 8, !dbg !21
  %index = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %index, align 8, !dbg !21
  %index1 = load i64, ptr %index, align 8, !dbg !21, !tbaa !11
  %lt = icmp slt i64 %index1, 0, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 0, !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %arr2 = load i64, ptr %arr, align 8, !dbg !29, !tbaa !11
  %s.ptr = inttoptr i64 %arr2 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !29
  %elements = load i64, ptr %field, align 8, !dbg !29
  %elements3 = alloca i64, align 8, !dbg !29
  store i64 %elements, ptr %elements3, align 8, !dbg !29
    #dbg_declare(ptr %elements3, !26, !DIExpression(), !30)
  %call = call i64 @List.len(i64 %elements), !dbg !31
  %n = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %n, align 8, !dbg !31
    #dbg_declare(ptr %n, !27, !DIExpression(), !32)
  %index4 = load i64, ptr %index, align 8, !dbg !31, !tbaa !11
  %ge = icmp sge i64 %index4, %call, !dbg !31
  %ge.i64 = zext i1 %ge to i64, !dbg !31
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !31
  br i1 %cond5, label %then6, label %else7, !dbg !31

then6:                                            ; preds = %merge
  ret i64 0, !dbg !33

else7:                                            ; preds = %merge
  br label %merge8, !dbg !33

merge8:                                           ; preds = %else7
  ret i64 1, !dbg !34
}

define i64 @json_object_new() !dbg !35 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %call = call i64 @List.new(), !dbg !36
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 %call, ptr %field, align 8, !dbg !36
  %call1 = call i64 @List.new(), !dbg !36
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 %call1, ptr %field2, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  ret i64 %struct.i64, !dbg !36
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @json_object_set(i64 %0, i64 %1, i64 %2) !dbg !37 {
entry:
  %obj = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %obj, align 8, !dbg !36
  %key = alloca i64, align 8, !dbg !36
  store i64 %1, ptr %key, align 8, !dbg !36
  %val = alloca i64, align 8, !dbg !36
  store i64 %2, ptr %val, align 8, !dbg !36
  %obj1 = load i64, ptr %obj, align 8, !dbg !46, !tbaa !11
  %key2 = load i64, ptr %key, align 8, !dbg !46, !tbaa !11
  %call = call i64 @json_object_find_index(i64 %obj1, i64 %key2), !dbg !46
  %idx = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %idx, align 8, !dbg !46
    #dbg_declare(ptr %idx, !39, !DIExpression(), !47)
  %lt = icmp slt i64 %call, 0, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  %obj3 = load i64, ptr %obj, align 8, !dbg !46, !tbaa !11
  %s.ptr = inttoptr i64 %obj3 to ptr, !dbg !46
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !46
  %keys = load i64, ptr %field, align 8, !dbg !46
  %key4 = load i64, ptr %key, align 8, !dbg !46, !tbaa !11
  %call5 = call i64 @List.push(i64 %keys, i64 %key4), !dbg !46
  %obj6 = load i64, ptr %obj, align 8, !dbg !46, !tbaa !11
  %s.ptr7 = inttoptr i64 %obj6 to ptr, !dbg !46
  %field8 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !46
  %values = load i64, ptr %field8, align 8, !dbg !46
  %val9 = load i64, ptr %val, align 8, !dbg !46, !tbaa !11
  %call10 = call i64 @List.push(i64 %values, i64 %val9), !dbg !46
  ret i64 0, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %obj11 = load i64, ptr %obj, align 8, !dbg !49, !tbaa !11
  %s.ptr12 = inttoptr i64 %obj11 to ptr, !dbg !49
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !49
  %keys14 = load i64, ptr %field13, align 8, !dbg !49
  %old_keys = alloca i64, align 8, !dbg !49
  store i64 %keys14, ptr %old_keys, align 8, !dbg !49
    #dbg_declare(ptr %old_keys, !40, !DIExpression(), !50)
  %obj15 = load i64, ptr %obj, align 8, !dbg !51, !tbaa !11
  %s.ptr16 = inttoptr i64 %obj15 to ptr, !dbg !51
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !51
  %values18 = load i64, ptr %field17, align 8, !dbg !51
  %old_values = alloca i64, align 8, !dbg !51
  store i64 %values18, ptr %old_values, align 8, !dbg !51
    #dbg_declare(ptr %old_values, !41, !DIExpression(), !52)
  %call19 = call i64 @List.len(i64 %keys14), !dbg !53
  %n = alloca i64, align 8, !dbg !53
  store i64 %call19, ptr %n, align 8, !dbg !53
    #dbg_declare(ptr %n, !42, !DIExpression(), !54)
  %new_keys = alloca i64, align 8, !dbg !55
  %call20 = call i64 @List.new(), !dbg !55
  store i64 %call20, ptr %new_keys, align 8, !dbg !55, !tbaa !11
    #dbg_declare(ptr %new_keys, !43, !DIExpression(), !56)
  %new_values = alloca i64, align 8, !dbg !57
  %call21 = call i64 @List.new(), !dbg !57
  store i64 %call21, ptr %new_values, align 8, !dbg !57, !tbaa !11
    #dbg_declare(ptr %new_values, !44, !DIExpression(), !58)
  %i = alloca i64, align 8, !dbg !59
  store i64 0, ptr %i, align 8, !dbg !59, !tbaa !11
    #dbg_declare(ptr %i, !45, !DIExpression(), !60)
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %merge30, %merge
  %i22 = load i64, ptr %i, align 8, !dbg !61, !tbaa !11
  %lt23 = icmp slt i64 %i22, %call19, !dbg !61
  %lt.i6424 = zext i1 %lt23 to i64, !dbg !61
  %cond25 = trunc i64 %lt.i6424 to i1, !dbg !61
  br i1 %cond25, label %while.body, label %while.end, !dbg !61

while.body:                                       ; preds = %while.cond
  %i26 = load i64, ptr %i, align 8, !dbg !61, !tbaa !11
  %eq = icmp eq i64 %i26, %call, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond27 = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond27, label %then28, label %else29, !dbg !61

while.end:                                        ; preds = %while.cond
  %new_keys46 = load i64, ptr %new_keys, align 8, !dbg !62, !tbaa !11
  %obj47 = load i64, ptr %obj, align 8, !dbg !62, !tbaa !11
  %s.ptr48 = inttoptr i64 %obj47 to ptr, !dbg !62
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !62
  store i64 %new_keys46, ptr %field49, align 8, !dbg !62
  %new_values50 = load i64, ptr %new_values, align 8, !dbg !63, !tbaa !11
  %obj51 = load i64, ptr %obj, align 8, !dbg !63, !tbaa !11
  %s.ptr52 = inttoptr i64 %obj51 to ptr, !dbg !63
  %field53 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr52, i32 0, i32 1, !dbg !63
  store i64 %new_values50, ptr %field53, align 8, !dbg !63
  ret i64 %new_values50, !dbg !63

then28:                                           ; preds = %while.body
  %new_keys31 = load i64, ptr %new_keys, align 8, !dbg !61, !tbaa !11
  %key32 = load i64, ptr %key, align 8, !dbg !61, !tbaa !11
  %call33 = call i64 @List.push(i64 %new_keys31, i64 %key32), !dbg !61
  %new_values34 = load i64, ptr %new_values, align 8, !dbg !61, !tbaa !11
  %val35 = load i64, ptr %val, align 8, !dbg !61, !tbaa !11
  %call36 = call i64 @List.push(i64 %new_values34, i64 %val35), !dbg !61
  br label %merge30, !dbg !61

else29:                                           ; preds = %while.body
  %new_keys37 = load i64, ptr %new_keys, align 8, !dbg !61, !tbaa !11
  %i38 = load i64, ptr %i, align 8, !dbg !61, !tbaa !11
  %idx39 = call i64 @List.__index(i64 %keys14, i64 %i38), !dbg !61
  %call40 = call i64 @List.push(i64 %new_keys37, i64 %idx39), !dbg !61
  %new_values41 = load i64, ptr %new_values, align 8, !dbg !61, !tbaa !11
  %i42 = load i64, ptr %i, align 8, !dbg !61, !tbaa !11
  %idx43 = call i64 @List.__index(i64 %values18, i64 %i42), !dbg !61
  %call44 = call i64 @List.push(i64 %new_values41, i64 %idx43), !dbg !61
  br label %merge30, !dbg !61

merge30:                                          ; preds = %else29, %then28
  %ifval = phi i64 [ %call36, %then28 ], [ %call44, %else29 ], !dbg !61
  %i45 = load i64, ptr %i, align 8, !dbg !64, !tbaa !11
  %add = add i64 %i45, 1, !dbg !64
  store i64 %add, ptr %i, align 8, !dbg !64, !tbaa !11
  br label %while.cond, !dbg !64
}

declare i64 @List.push(i64, i64)

define i64 @json_object_get_kind(i64 %0, i64 %1) !dbg !65 {
entry:
  %obj = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %obj, align 8, !dbg !63
  %key = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %key, align 8, !dbg !63
  %obj1 = load i64, ptr %obj, align 8, !dbg !70, !tbaa !11
  %key2 = load i64, ptr %key, align 8, !dbg !70, !tbaa !11
  %call = call i64 @json_object_find_index(i64 %obj1, i64 %key2), !dbg !70
  %idx = alloca i64, align 8, !dbg !70
  store i64 %call, ptr %idx, align 8, !dbg !70
    #dbg_declare(ptr %idx, !67, !DIExpression(), !71)
  %lt = icmp slt i64 %call, 0, !dbg !70
  %lt.i64 = zext i1 %lt to i64, !dbg !70
  %cond = trunc i64 %lt.i64 to i1, !dbg !70
  br i1 %cond, label %then, label %else, !dbg !70

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !72

else:                                             ; preds = %entry
  br label %merge, !dbg !72

merge:                                            ; preds = %else
  %obj3 = load i64, ptr %obj, align 8, !dbg !73, !tbaa !11
  %s.ptr = inttoptr i64 %obj3 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !73
  %values = load i64, ptr %field, align 8, !dbg !73
  %values4 = alloca i64, align 8, !dbg !73
  store i64 %values, ptr %values4, align 8, !dbg !73
    #dbg_declare(ptr %values4, !68, !DIExpression(), !74)
  %idx5 = call i64 @List.__index(i64 %values, i64 %call), !dbg !75
  %val = alloca i64, align 8, !dbg !75
  store i64 %idx5, ptr %val, align 8, !dbg !75
    #dbg_declare(ptr %val, !69, !DIExpression(), !76)
  %call6 = call i64 @jv_kind_name(i64 %idx5), !dbg !77
  ret i64 %call6, !dbg !77
}

define i64 @json_object_get_string(i64 %0, i64 %1) !dbg !78 {
entry:
  %obj = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %obj, align 8, !dbg !77
  %key = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %key, align 8, !dbg !77
  %obj1 = load i64, ptr %obj, align 8, !dbg !83, !tbaa !11
  %key2 = load i64, ptr %key, align 8, !dbg !83, !tbaa !11
  %call = call i64 @json_object_find_index(i64 %obj1, i64 %key2), !dbg !83
  %idx = alloca i64, align 8, !dbg !83
  store i64 %call, ptr %idx, align 8, !dbg !83
    #dbg_declare(ptr %idx, !80, !DIExpression(), !84)
  %lt = icmp slt i64 %call, 0, !dbg !83
  %lt.i64 = zext i1 %lt to i64, !dbg !83
  %cond = trunc i64 %lt.i64 to i1, !dbg !83
  br i1 %cond, label %then, label %else, !dbg !83

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %obj3 = load i64, ptr %obj, align 8, !dbg !86, !tbaa !11
  %s.ptr = inttoptr i64 %obj3 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !86
  %values = load i64, ptr %field, align 8, !dbg !86
  %values4 = alloca i64, align 8, !dbg !86
  store i64 %values, ptr %values4, align 8, !dbg !86
    #dbg_declare(ptr %values4, !81, !DIExpression(), !87)
  %idx5 = call i64 @List.__index(i64 %values, i64 %call), !dbg !88
  %val = alloca i64, align 8, !dbg !88
  store i64 %idx5, ptr %val, align 8, !dbg !88
    #dbg_declare(ptr %val, !82, !DIExpression(), !89)
  %call6 = call i64 @jv_is_string(i64 %idx5), !dbg !88
  %eq = icmp eq i64 %call6, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond7, label %then8, label %else9, !dbg !88

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !90

else9:                                            ; preds = %merge
  br label %merge10, !dbg !90

merge10:                                          ; preds = %else9
  %call11 = call i64 @jv_as_string(i64 %idx5), !dbg !91
  ret i64 %call11, !dbg !91
}

define i64 @json_object_get_int(i64 %0, i64 %1) !dbg !92 {
entry:
  %obj = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %obj, align 8, !dbg !91
  %key = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %key, align 8, !dbg !91
  %obj1 = load i64, ptr %obj, align 8, !dbg !97, !tbaa !11
  %key2 = load i64, ptr %key, align 8, !dbg !97, !tbaa !11
  %call = call i64 @json_object_find_index(i64 %obj1, i64 %key2), !dbg !97
  %idx = alloca i64, align 8, !dbg !97
  store i64 %call, ptr %idx, align 8, !dbg !97
    #dbg_declare(ptr %idx, !94, !DIExpression(), !98)
  %lt = icmp slt i64 %call, 0, !dbg !97
  %lt.i64 = zext i1 %lt to i64, !dbg !97
  %cond = trunc i64 %lt.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret i64 0, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %obj3 = load i64, ptr %obj, align 8, !dbg !100, !tbaa !11
  %s.ptr = inttoptr i64 %obj3 to ptr, !dbg !100
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !100
  %values = load i64, ptr %field, align 8, !dbg !100
  %values4 = alloca i64, align 8, !dbg !100
  store i64 %values, ptr %values4, align 8, !dbg !100
    #dbg_declare(ptr %values4, !95, !DIExpression(), !101)
  %idx5 = call i64 @List.__index(i64 %values, i64 %call), !dbg !102
  %val = alloca i64, align 8, !dbg !102
  store i64 %idx5, ptr %val, align 8, !dbg !102
    #dbg_declare(ptr %val, !96, !DIExpression(), !103)
  %call6 = call i64 @jv_is_int(i64 %idx5), !dbg !102
  %eq = icmp eq i64 %call6, 0, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond7, label %then8, label %else9, !dbg !102

then8:                                            ; preds = %merge
  ret i64 0, !dbg !104

else9:                                            ; preds = %merge
  br label %merge10, !dbg !104

merge10:                                          ; preds = %else9
  %call11 = call i64 @jv_as_int(i64 %idx5), !dbg !105
  ret i64 %call11, !dbg !105
}

define i64 @json_object_get_bool(i64 %0, i64 %1) !dbg !106 {
entry:
  %obj = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %obj, align 8, !dbg !105
  %key = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %key, align 8, !dbg !105
  %obj1 = load i64, ptr %obj, align 8, !dbg !111, !tbaa !11
  %key2 = load i64, ptr %key, align 8, !dbg !111, !tbaa !11
  %call = call i64 @json_object_find_index(i64 %obj1, i64 %key2), !dbg !111
  %idx = alloca i64, align 8, !dbg !111
  store i64 %call, ptr %idx, align 8, !dbg !111
    #dbg_declare(ptr %idx, !108, !DIExpression(), !112)
  %lt = icmp slt i64 %call, 0, !dbg !111
  %lt.i64 = zext i1 %lt to i64, !dbg !111
  %cond = trunc i64 %lt.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  ret i64 0, !dbg !113

else:                                             ; preds = %entry
  br label %merge, !dbg !113

merge:                                            ; preds = %else
  %obj3 = load i64, ptr %obj, align 8, !dbg !114, !tbaa !11
  %s.ptr = inttoptr i64 %obj3 to ptr, !dbg !114
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !114
  %values = load i64, ptr %field, align 8, !dbg !114
  %values4 = alloca i64, align 8, !dbg !114
  store i64 %values, ptr %values4, align 8, !dbg !114
    #dbg_declare(ptr %values4, !109, !DIExpression(), !115)
  %idx5 = call i64 @List.__index(i64 %values, i64 %call), !dbg !116
  %val = alloca i64, align 8, !dbg !116
  store i64 %idx5, ptr %val, align 8, !dbg !116
    #dbg_declare(ptr %val, !110, !DIExpression(), !117)
  %call6 = call i64 @jv_is_bool(i64 %idx5), !dbg !116
  %eq = icmp eq i64 %call6, 0, !dbg !116
  %eq.i64 = zext i1 %eq to i64, !dbg !116
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !116
  br i1 %cond7, label %then8, label %else9, !dbg !116

then8:                                            ; preds = %merge
  ret i64 0, !dbg !118

else9:                                            ; preds = %merge
  br label %merge10, !dbg !118

merge10:                                          ; preds = %else9
  %call11 = call i64 @jv_as_bool(i64 %idx5), !dbg !119
  ret i64 %call11, !dbg !119
}

define i64 @json_object_has(i64 %0, i64 %1) !dbg !120 {
entry:
  %obj = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %obj, align 8, !dbg !119
  %key = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %key, align 8, !dbg !119
  %obj1 = load i64, ptr %obj, align 8, !dbg !123, !tbaa !11
  %key2 = load i64, ptr %key, align 8, !dbg !123, !tbaa !11
  %call = call i64 @json_object_find_index(i64 %obj1, i64 %key2), !dbg !123
  %idx = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %idx, align 8, !dbg !123
    #dbg_declare(ptr %idx, !122, !DIExpression(), !124)
  %ge = icmp sge i64 %call, 0, !dbg !123
  %ge.i64 = zext i1 %ge to i64, !dbg !123
  %cond = trunc i64 %ge.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i64 1, !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  ret i64 0, !dbg !126
}

define i64 @json_object_len(i64 %0) !dbg !127 {
entry:
  %obj = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %obj, align 8, !dbg !126
  %obj1 = load i64, ptr %obj, align 8, !dbg !130, !tbaa !11
  %s.ptr = inttoptr i64 %obj1 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !130
  %keys = load i64, ptr %field, align 8, !dbg !130
  %keys2 = alloca i64, align 8, !dbg !130
  store i64 %keys, ptr %keys2, align 8, !dbg !130
    #dbg_declare(ptr %keys2, !129, !DIExpression(), !131)
  %call = call i64 @List.len(i64 %keys), !dbg !132
  ret i64 %call, !dbg !132
}

define i64 @json_object_key_at(i64 %0, i64 %1) !dbg !133 {
entry:
  %obj = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %obj, align 8, !dbg !132
  %index = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %index, align 8, !dbg !132
  %index1 = load i64, ptr %index, align 8, !dbg !132, !tbaa !11
  %lt = icmp slt i64 %index1, 0, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond, label %then, label %else, !dbg !132

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !137

else:                                             ; preds = %entry
  br label %merge, !dbg !137

merge:                                            ; preds = %else
  %obj2 = load i64, ptr %obj, align 8, !dbg !138, !tbaa !11
  %s.ptr = inttoptr i64 %obj2 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !138
  %keys = load i64, ptr %field, align 8, !dbg !138
  %keys3 = alloca i64, align 8, !dbg !138
  store i64 %keys, ptr %keys3, align 8, !dbg !138
    #dbg_declare(ptr %keys3, !135, !DIExpression(), !139)
  %call = call i64 @List.len(i64 %keys), !dbg !140
  %n = alloca i64, align 8, !dbg !140
  store i64 %call, ptr %n, align 8, !dbg !140
    #dbg_declare(ptr %n, !136, !DIExpression(), !141)
  %index4 = load i64, ptr %index, align 8, !dbg !140, !tbaa !11
  %ge = icmp sge i64 %index4, %call, !dbg !140
  %ge.i64 = zext i1 %ge to i64, !dbg !140
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !140
  br i1 %cond5, label %then6, label %else7, !dbg !140

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !142

else7:                                            ; preds = %merge
  br label %merge8, !dbg !142

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !143, !tbaa !11
  %idx = call i64 @List.__index(i64 %keys, i64 %index9), !dbg !143
  ret i64 %idx, !dbg !143
}

define i64 @json_array_new() !dbg !144 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !145
  %call = call i64 @List.new(), !dbg !145
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !145
  store i64 %call, ptr %field, align 8, !dbg !145
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !145
  ret i64 %struct.i64, !dbg !145
}

define i64 @json_array_push(i64 %0, i64 %1) !dbg !146 {
entry:
  %arr = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %arr, align 8, !dbg !145
  %val = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %val, align 8, !dbg !145
  %arr1 = load i64, ptr %arr, align 8, !dbg !145, !tbaa !11
  %s.ptr = inttoptr i64 %arr1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !145
  %elements = load i64, ptr %field, align 8, !dbg !145
  %val2 = load i64, ptr %val, align 8, !dbg !145, !tbaa !11
  %call = call i64 @List.push(i64 %elements, i64 %val2), !dbg !145
  ret i64 %call, !dbg !145
}

define i64 @json_array_len(i64 %0) !dbg !147 {
entry:
  %arr = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %arr, align 8, !dbg !145
  %arr1 = load i64, ptr %arr, align 8, !dbg !150, !tbaa !11
  %s.ptr = inttoptr i64 %arr1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !150
  %elements = load i64, ptr %field, align 8, !dbg !150
  %elements2 = alloca i64, align 8, !dbg !150
  store i64 %elements, ptr %elements2, align 8, !dbg !150
    #dbg_declare(ptr %elements2, !149, !DIExpression(), !151)
  %call = call i64 @List.len(i64 %elements), !dbg !152
  ret i64 %call, !dbg !152
}

define i64 @json_array_get_kind(i64 %0, i64 %1) !dbg !153 {
entry:
  %arr = alloca i64, align 8, !dbg !152
  store i64 %0, ptr %arr, align 8, !dbg !152
  %index = alloca i64, align 8, !dbg !152
  store i64 %1, ptr %index, align 8, !dbg !152
  %arr1 = load i64, ptr %arr, align 8, !dbg !152, !tbaa !11
  %index2 = load i64, ptr %index, align 8, !dbg !152, !tbaa !11
  %call = call i64 @json_array_in_bounds(i64 %arr1, i64 %index2), !dbg !152
  %eq = icmp eq i64 %call, 0, !dbg !152
  %eq.i64 = zext i1 %eq to i64, !dbg !152
  %cond = trunc i64 %eq.i64 to i1, !dbg !152
  br i1 %cond, label %then, label %else, !dbg !152

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %arr3 = load i64, ptr %arr, align 8, !dbg !158, !tbaa !11
  %s.ptr = inttoptr i64 %arr3 to ptr, !dbg !158
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !158
  %elements = load i64, ptr %field, align 8, !dbg !158
  %elements4 = alloca i64, align 8, !dbg !158
  store i64 %elements, ptr %elements4, align 8, !dbg !158
    #dbg_declare(ptr %elements4, !155, !DIExpression(), !159)
  %index5 = load i64, ptr %index, align 8, !dbg !160, !tbaa !11
  %idx = call i64 @List.__index(i64 %elements, i64 %index5), !dbg !160
  %val = alloca i64, align 8, !dbg !160
  store i64 %idx, ptr %val, align 8, !dbg !160
    #dbg_declare(ptr %val, !156, !DIExpression(), !161)
  %call6 = call i64 @jv_kind_name(i64 %idx), !dbg !162
  ret i64 %call6, !dbg !162
}

define i64 @json_array_get_string(i64 %0, i64 %1) !dbg !163 {
entry:
  %arr = alloca i64, align 8, !dbg !162
  store i64 %0, ptr %arr, align 8, !dbg !162
  %index = alloca i64, align 8, !dbg !162
  store i64 %1, ptr %index, align 8, !dbg !162
  %arr1 = load i64, ptr %arr, align 8, !dbg !162, !tbaa !11
  %index2 = load i64, ptr %index, align 8, !dbg !162, !tbaa !11
  %call = call i64 @json_array_in_bounds(i64 %arr1, i64 %index2), !dbg !162
  %eq = icmp eq i64 %call, 0, !dbg !162
  %eq.i64 = zext i1 %eq to i64, !dbg !162
  %cond = trunc i64 %eq.i64 to i1, !dbg !162
  br i1 %cond, label %then, label %else, !dbg !162

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !167

else:                                             ; preds = %entry
  br label %merge, !dbg !167

merge:                                            ; preds = %else
  %arr3 = load i64, ptr %arr, align 8, !dbg !168, !tbaa !11
  %s.ptr = inttoptr i64 %arr3 to ptr, !dbg !168
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !168
  %elements = load i64, ptr %field, align 8, !dbg !168
  %elements4 = alloca i64, align 8, !dbg !168
  store i64 %elements, ptr %elements4, align 8, !dbg !168
    #dbg_declare(ptr %elements4, !165, !DIExpression(), !169)
  %index5 = load i64, ptr %index, align 8, !dbg !170, !tbaa !11
  %idx = call i64 @List.__index(i64 %elements, i64 %index5), !dbg !170
  %val = alloca i64, align 8, !dbg !170
  store i64 %idx, ptr %val, align 8, !dbg !170
    #dbg_declare(ptr %val, !166, !DIExpression(), !171)
  %call6 = call i64 @jv_is_string(i64 %idx), !dbg !170
  %eq7 = icmp eq i64 %call6, 0, !dbg !170
  %eq.i648 = zext i1 %eq7 to i64, !dbg !170
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !170
  br i1 %cond9, label %then10, label %else11, !dbg !170

then10:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !172

else11:                                           ; preds = %merge
  br label %merge12, !dbg !172

merge12:                                          ; preds = %else11
  %call13 = call i64 @jv_as_string(i64 %idx), !dbg !173
  ret i64 %call13, !dbg !173
}

define i64 @json_array_get_int(i64 %0, i64 %1) !dbg !174 {
entry:
  %arr = alloca i64, align 8, !dbg !173
  store i64 %0, ptr %arr, align 8, !dbg !173
  %index = alloca i64, align 8, !dbg !173
  store i64 %1, ptr %index, align 8, !dbg !173
  %arr1 = load i64, ptr %arr, align 8, !dbg !173, !tbaa !11
  %index2 = load i64, ptr %index, align 8, !dbg !173, !tbaa !11
  %call = call i64 @json_array_in_bounds(i64 %arr1, i64 %index2), !dbg !173
  %eq = icmp eq i64 %call, 0, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %cond = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %entry
  ret i64 0, !dbg !178

else:                                             ; preds = %entry
  br label %merge, !dbg !178

merge:                                            ; preds = %else
  %arr3 = load i64, ptr %arr, align 8, !dbg !179, !tbaa !11
  %s.ptr = inttoptr i64 %arr3 to ptr, !dbg !179
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !179
  %elements = load i64, ptr %field, align 8, !dbg !179
  %elements4 = alloca i64, align 8, !dbg !179
  store i64 %elements, ptr %elements4, align 8, !dbg !179
    #dbg_declare(ptr %elements4, !176, !DIExpression(), !180)
  %index5 = load i64, ptr %index, align 8, !dbg !181, !tbaa !11
  %idx = call i64 @List.__index(i64 %elements, i64 %index5), !dbg !181
  %val = alloca i64, align 8, !dbg !181
  store i64 %idx, ptr %val, align 8, !dbg !181
    #dbg_declare(ptr %val, !177, !DIExpression(), !182)
  %call6 = call i64 @jv_is_int(i64 %idx), !dbg !181
  %eq7 = icmp eq i64 %call6, 0, !dbg !181
  %eq.i648 = zext i1 %eq7 to i64, !dbg !181
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !181
  br i1 %cond9, label %then10, label %else11, !dbg !181

then10:                                           ; preds = %merge
  ret i64 0, !dbg !183

else11:                                           ; preds = %merge
  br label %merge12, !dbg !183

merge12:                                          ; preds = %else11
  %call13 = call i64 @jv_as_int(i64 %idx), !dbg !184
  ret i64 %call13, !dbg !184
}

define i64 @json_object_get_float(i64 %0, i64 %1) !dbg !185 {
entry:
  %obj = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %obj, align 8, !dbg !184
  %key = alloca i64, align 8, !dbg !184
  store i64 %1, ptr %key, align 8, !dbg !184
  %obj1 = load i64, ptr %obj, align 8, !dbg !190, !tbaa !11
  %key2 = load i64, ptr %key, align 8, !dbg !190, !tbaa !11
  %call = call i64 @json_object_find_index(i64 %obj1, i64 %key2), !dbg !190
  %idx = alloca i64, align 8, !dbg !190
  store i64 %call, ptr %idx, align 8, !dbg !190
    #dbg_declare(ptr %idx, !187, !DIExpression(), !191)
  %lt = icmp slt i64 %call, 0, !dbg !190
  %lt.i64 = zext i1 %lt to i64, !dbg !190
  %cond = trunc i64 %lt.i64 to i1, !dbg !190
  br i1 %cond, label %then, label %else, !dbg !190

then:                                             ; preds = %entry
  ret i64 0, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %obj3 = load i64, ptr %obj, align 8, !dbg !193, !tbaa !11
  %s.ptr = inttoptr i64 %obj3 to ptr, !dbg !193
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !193
  %values = load i64, ptr %field, align 8, !dbg !193
  %values4 = alloca i64, align 8, !dbg !193
  store i64 %values, ptr %values4, align 8, !dbg !193
    #dbg_declare(ptr %values4, !188, !DIExpression(), !194)
  %idx5 = call i64 @List.__index(i64 %values, i64 %call), !dbg !195
  %val = alloca i64, align 8, !dbg !195
  store i64 %idx5, ptr %val, align 8, !dbg !195
    #dbg_declare(ptr %val, !189, !DIExpression(), !196)
  %call6 = call i64 @jv_is_float(i64 %idx5), !dbg !195
  %eq = icmp eq i64 %call6, 0, !dbg !195
  %eq.i64 = zext i1 %eq to i64, !dbg !195
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !195
  br i1 %cond7, label %then8, label %else9, !dbg !195

then8:                                            ; preds = %merge
  ret i64 0, !dbg !197

else9:                                            ; preds = %merge
  br label %merge10, !dbg !197

merge10:                                          ; preds = %else9
  %call11 = call i64 @jv_as_float(i64 %idx5), !dbg !198
  ret i64 %call11, !dbg !198
}

define i64 @json_array_get_bool(i64 %0, i64 %1) !dbg !199 {
entry:
  %arr = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %arr, align 8, !dbg !198
  %index = alloca i64, align 8, !dbg !198
  store i64 %1, ptr %index, align 8, !dbg !198
  %arr1 = load i64, ptr %arr, align 8, !dbg !198, !tbaa !11
  %index2 = load i64, ptr %index, align 8, !dbg !198, !tbaa !11
  %call = call i64 @json_array_in_bounds(i64 %arr1, i64 %index2), !dbg !198
  %eq = icmp eq i64 %call, 0, !dbg !198
  %eq.i64 = zext i1 %eq to i64, !dbg !198
  %cond = trunc i64 %eq.i64 to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

then:                                             ; preds = %entry
  ret i64 0, !dbg !203

else:                                             ; preds = %entry
  br label %merge, !dbg !203

merge:                                            ; preds = %else
  %arr3 = load i64, ptr %arr, align 8, !dbg !204, !tbaa !11
  %s.ptr = inttoptr i64 %arr3 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !204
  %elements = load i64, ptr %field, align 8, !dbg !204
  %elements4 = alloca i64, align 8, !dbg !204
  store i64 %elements, ptr %elements4, align 8, !dbg !204
    #dbg_declare(ptr %elements4, !201, !DIExpression(), !205)
  %index5 = load i64, ptr %index, align 8, !dbg !206, !tbaa !11
  %idx = call i64 @List.__index(i64 %elements, i64 %index5), !dbg !206
  %val = alloca i64, align 8, !dbg !206
  store i64 %idx, ptr %val, align 8, !dbg !206
    #dbg_declare(ptr %val, !202, !DIExpression(), !207)
  %call6 = call i64 @jv_is_bool(i64 %idx), !dbg !206
  %eq7 = icmp eq i64 %call6, 0, !dbg !206
  %eq.i648 = zext i1 %eq7 to i64, !dbg !206
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !206
  br i1 %cond9, label %then10, label %else11, !dbg !206

then10:                                           ; preds = %merge
  ret i64 0, !dbg !208

else11:                                           ; preds = %merge
  br label %merge12, !dbg !208

merge12:                                          ; preds = %else11
  %call13 = call i64 @jv_as_bool(i64 %idx), !dbg !209
  ret i64 %call13, !dbg !209
}

define i64 @json_array_get_float(i64 %0, i64 %1) !dbg !210 {
entry:
  %arr = alloca i64, align 8, !dbg !209
  store i64 %0, ptr %arr, align 8, !dbg !209
  %index = alloca i64, align 8, !dbg !209
  store i64 %1, ptr %index, align 8, !dbg !209
  %arr1 = load i64, ptr %arr, align 8, !dbg !209, !tbaa !11
  %index2 = load i64, ptr %index, align 8, !dbg !209, !tbaa !11
  %call = call i64 @json_array_in_bounds(i64 %arr1, i64 %index2), !dbg !209
  %eq = icmp eq i64 %call, 0, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %cond = trunc i64 %eq.i64 to i1, !dbg !209
  br i1 %cond, label %then, label %else, !dbg !209

then:                                             ; preds = %entry
  ret i64 0, !dbg !214

else:                                             ; preds = %entry
  br label %merge, !dbg !214

merge:                                            ; preds = %else
  %arr3 = load i64, ptr %arr, align 8, !dbg !215, !tbaa !11
  %s.ptr = inttoptr i64 %arr3 to ptr, !dbg !215
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !215
  %elements = load i64, ptr %field, align 8, !dbg !215
  %elements4 = alloca i64, align 8, !dbg !215
  store i64 %elements, ptr %elements4, align 8, !dbg !215
    #dbg_declare(ptr %elements4, !212, !DIExpression(), !216)
  %index5 = load i64, ptr %index, align 8, !dbg !217, !tbaa !11
  %idx = call i64 @List.__index(i64 %elements, i64 %index5), !dbg !217
  %val = alloca i64, align 8, !dbg !217
  store i64 %idx, ptr %val, align 8, !dbg !217
    #dbg_declare(ptr %val, !213, !DIExpression(), !218)
  %call6 = call i64 @jv_is_float(i64 %idx), !dbg !217
  %eq7 = icmp eq i64 %call6, 0, !dbg !217
  %eq.i648 = zext i1 %eq7 to i64, !dbg !217
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !217
  br i1 %cond9, label %then10, label %else11, !dbg !217

then10:                                           ; preds = %merge
  ret i64 0, !dbg !219

else11:                                           ; preds = %merge
  br label %merge12, !dbg !219

merge12:                                          ; preds = %else11
  %call13 = call i64 @jv_as_float(i64 %idx), !dbg !220
  ret i64 %call13, !dbg !220
}

define i64 @json_object_get_container_id(i64 %0, i64 %1) !dbg !221 {
entry:
  %obj = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %obj, align 8, !dbg !220
  %key = alloca i64, align 8, !dbg !220
  store i64 %1, ptr %key, align 8, !dbg !220
  %obj1 = load i64, ptr %obj, align 8, !dbg !226, !tbaa !11
  %key2 = load i64, ptr %key, align 8, !dbg !226, !tbaa !11
  %call = call i64 @json_object_find_index(i64 %obj1, i64 %key2), !dbg !226
  %idx = alloca i64, align 8, !dbg !226
  store i64 %call, ptr %idx, align 8, !dbg !226
    #dbg_declare(ptr %idx, !223, !DIExpression(), !227)
  %lt = icmp slt i64 %call, 0, !dbg !226
  %lt.i64 = zext i1 %lt to i64, !dbg !226
  %cond = trunc i64 %lt.i64 to i1, !dbg !226
  br i1 %cond, label %then, label %else, !dbg !226

then:                                             ; preds = %entry
  ret i64 -1, !dbg !228

else:                                             ; preds = %entry
  br label %merge, !dbg !228

merge:                                            ; preds = %else
  %obj3 = load i64, ptr %obj, align 8, !dbg !229, !tbaa !11
  %s.ptr = inttoptr i64 %obj3 to ptr, !dbg !229
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !229
  %values = load i64, ptr %field, align 8, !dbg !229
  %values4 = alloca i64, align 8, !dbg !229
  store i64 %values, ptr %values4, align 8, !dbg !229
    #dbg_declare(ptr %values4, !224, !DIExpression(), !230)
  %idx5 = call i64 @List.__index(i64 %values, i64 %call), !dbg !231
  %val = alloca i64, align 8, !dbg !231
  store i64 %idx5, ptr %val, align 8, !dbg !231
    #dbg_declare(ptr %val, !225, !DIExpression(), !232)
  %call6 = call i64 @jv_is_array(i64 %idx5), !dbg !231
  %eq = icmp eq i64 %call6, 0, !dbg !231
  %eq.i64 = zext i1 %eq to i64, !dbg !231
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !231
  br i1 %cond7, label %then8, label %else9, !dbg !231

then8:                                            ; preds = %merge
  %call11 = call i64 @jv_is_object(i64 %idx5), !dbg !231
  %eq12 = icmp eq i64 %call11, 0, !dbg !231
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !231
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !231
  br i1 %cond14, label %then15, label %else16, !dbg !231

else9:                                            ; preds = %merge
  br label %merge10, !dbg !233

merge10:                                          ; preds = %else9, %merge17
  %ifval = phi i64 [ 0, %merge17 ], [ 0, %else9 ], !dbg !233
  %call18 = call i64 @jv_container_id(i64 %idx5), !dbg !234
  ret i64 %call18, !dbg !234

then15:                                           ; preds = %then8
  ret i64 -1, !dbg !233

else16:                                           ; preds = %then8
  br label %merge17, !dbg !233

merge17:                                          ; preds = %else16
  br label %merge10, !dbg !233
}

define i64 @json_array_get_container_id(i64 %0, i64 %1) !dbg !235 {
entry:
  %arr = alloca i64, align 8, !dbg !234
  store i64 %0, ptr %arr, align 8, !dbg !234
  %index = alloca i64, align 8, !dbg !234
  store i64 %1, ptr %index, align 8, !dbg !234
  %arr1 = load i64, ptr %arr, align 8, !dbg !234, !tbaa !11
  %index2 = load i64, ptr %index, align 8, !dbg !234, !tbaa !11
  %call = call i64 @json_array_in_bounds(i64 %arr1, i64 %index2), !dbg !234
  %eq = icmp eq i64 %call, 0, !dbg !234
  %eq.i64 = zext i1 %eq to i64, !dbg !234
  %cond = trunc i64 %eq.i64 to i1, !dbg !234
  br i1 %cond, label %then, label %else, !dbg !234

then:                                             ; preds = %entry
  ret i64 -1, !dbg !239

else:                                             ; preds = %entry
  br label %merge, !dbg !239

merge:                                            ; preds = %else
  %arr3 = load i64, ptr %arr, align 8, !dbg !240, !tbaa !11
  %s.ptr = inttoptr i64 %arr3 to ptr, !dbg !240
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !240
  %elements = load i64, ptr %field, align 8, !dbg !240
  %elements4 = alloca i64, align 8, !dbg !240
  store i64 %elements, ptr %elements4, align 8, !dbg !240
    #dbg_declare(ptr %elements4, !237, !DIExpression(), !241)
  %index5 = load i64, ptr %index, align 8, !dbg !242, !tbaa !11
  %idx = call i64 @List.__index(i64 %elements, i64 %index5), !dbg !242
  %val = alloca i64, align 8, !dbg !242
  store i64 %idx, ptr %val, align 8, !dbg !242
    #dbg_declare(ptr %val, !238, !DIExpression(), !243)
  %call6 = call i64 @jv_is_array(i64 %idx), !dbg !242
  %eq7 = icmp eq i64 %call6, 0, !dbg !242
  %eq.i648 = zext i1 %eq7 to i64, !dbg !242
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !242
  br i1 %cond9, label %then10, label %else11, !dbg !242

then10:                                           ; preds = %merge
  %call13 = call i64 @jv_is_object(i64 %idx), !dbg !242
  %eq14 = icmp eq i64 %call13, 0, !dbg !242
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !242
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !242
  br i1 %cond16, label %then17, label %else18, !dbg !242

else11:                                           ; preds = %merge
  br label %merge12, !dbg !244

merge12:                                          ; preds = %else11, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else11 ], !dbg !244
  %call20 = call i64 @jv_container_id(i64 %idx), !dbg !245
  ret i64 %call20, !dbg !245

then17:                                           ; preds = %then10
  ret i64 -1, !dbg !244

else18:                                           ; preds = %then10
  br label %merge19, !dbg !244

merge19:                                          ; preds = %else18
  br label %merge12, !dbg !244
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/json/json_object.vl", directory: ".")
!2 = distinct !DISubprogram(name: "json_object_find_index", linkageName: "json_object_find_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "keys", scope: !2, file: !1, line: 24, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "n", scope: !2, file: !1, line: 25, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 26, type: !7)
!10 = !DILocation(line: 24, column: 5, scope: !2)
!11 = !{!12, !12, i64 0}
!12 = !{!"vela_i64", !13, i64 0}
!13 = !{!"omnipotent_char", !14, i64 0}
!14 = !{!"Vela TBAA"}
!15 = !DILocation(line: 24, scope: !2)
!16 = !DILocation(line: 25, column: 5, scope: !2)
!17 = !DILocation(line: 25, scope: !2)
!18 = !DILocation(line: 26, column: 5, scope: !2)
!19 = !DILocation(line: 26, scope: !2)
!20 = !DILocation(line: 27, column: 5, scope: !2)
!21 = !DILocation(line: 33, column: 5, scope: !2)
!22 = !DILocation(line: 29, column: 13, scope: !2)
!23 = !DILocation(line: 31, column: 11, scope: !2)
!24 = distinct !DISubprogram(name: "json_array_in_bounds", linkageName: "json_array_in_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !27}
!26 = !DILocalVariable(name: "elements", scope: !24, file: !1, line: 38, type: !7)
!27 = !DILocalVariable(name: "n", scope: !24, file: !1, line: 39, type: !7)
!28 = !DILocation(line: 37, column: 20, scope: !24)
!29 = !DILocation(line: 38, column: 5, scope: !24)
!30 = !DILocation(line: 38, scope: !24)
!31 = !DILocation(line: 39, column: 5, scope: !24)
!32 = !DILocation(line: 39, scope: !24)
!33 = !DILocation(line: 40, column: 21, scope: !24)
!34 = !DILocation(line: 41, column: 5, scope: !24)
!35 = distinct !DISubprogram(name: "json_object_new", linkageName: "json_object_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 45, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "json_object_set", linkageName: "json_object_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39, !40, !41, !42, !43, !44, !45}
!39 = !DILocalVariable(name: "idx", scope: !37, file: !1, line: 52, type: !7)
!40 = !DILocalVariable(name: "old_keys", scope: !37, file: !1, line: 59, type: !7)
!41 = !DILocalVariable(name: "old_values", scope: !37, file: !1, line: 60, type: !7)
!42 = !DILocalVariable(name: "n", scope: !37, file: !1, line: 61, type: !7)
!43 = !DILocalVariable(name: "new_keys", scope: !37, file: !1, line: 62, type: !7)
!44 = !DILocalVariable(name: "new_values", scope: !37, file: !1, line: 63, type: !7)
!45 = !DILocalVariable(name: "i", scope: !37, file: !1, line: 64, type: !7)
!46 = !DILocation(line: 52, column: 5, scope: !37)
!47 = !DILocation(line: 52, scope: !37)
!48 = !DILocation(line: 56, column: 9, scope: !37)
!49 = !DILocation(line: 59, column: 5, scope: !37)
!50 = !DILocation(line: 59, scope: !37)
!51 = !DILocation(line: 60, column: 5, scope: !37)
!52 = !DILocation(line: 60, scope: !37)
!53 = !DILocation(line: 61, column: 5, scope: !37)
!54 = !DILocation(line: 61, scope: !37)
!55 = !DILocation(line: 62, column: 5, scope: !37)
!56 = !DILocation(line: 62, scope: !37)
!57 = !DILocation(line: 63, column: 5, scope: !37)
!58 = !DILocation(line: 63, scope: !37)
!59 = !DILocation(line: 64, column: 5, scope: !37)
!60 = !DILocation(line: 64, scope: !37)
!61 = !DILocation(line: 65, column: 5, scope: !37)
!62 = !DILocation(line: 75, column: 14, scope: !37)
!63 = !DILocation(line: 76, column: 16, scope: !37)
!64 = !DILocation(line: 73, column: 11, scope: !37)
!65 = distinct !DISubprogram(name: "json_object_get_kind", linkageName: "json_object_get_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69}
!67 = !DILocalVariable(name: "idx", scope: !65, file: !1, line: 80, type: !7)
!68 = !DILocalVariable(name: "values", scope: !65, file: !1, line: 82, type: !7)
!69 = !DILocalVariable(name: "val", scope: !65, file: !1, line: 83, type: !7)
!70 = !DILocation(line: 80, column: 5, scope: !65)
!71 = !DILocation(line: 80, scope: !65)
!72 = !DILocation(line: 81, column: 18, scope: !65)
!73 = !DILocation(line: 82, column: 5, scope: !65)
!74 = !DILocation(line: 82, scope: !65)
!75 = !DILocation(line: 83, column: 5, scope: !65)
!76 = !DILocation(line: 83, scope: !65)
!77 = !DILocation(line: 84, column: 5, scope: !65)
!78 = distinct !DISubprogram(name: "json_object_get_string", linkageName: "json_object_get_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82}
!80 = !DILocalVariable(name: "idx", scope: !78, file: !1, line: 88, type: !7)
!81 = !DILocalVariable(name: "values", scope: !78, file: !1, line: 90, type: !7)
!82 = !DILocalVariable(name: "val", scope: !78, file: !1, line: 91, type: !7)
!83 = !DILocation(line: 88, column: 5, scope: !78)
!84 = !DILocation(line: 88, scope: !78)
!85 = !DILocation(line: 89, column: 18, scope: !78)
!86 = !DILocation(line: 90, column: 5, scope: !78)
!87 = !DILocation(line: 90, scope: !78)
!88 = !DILocation(line: 91, column: 5, scope: !78)
!89 = !DILocation(line: 91, scope: !78)
!90 = !DILocation(line: 92, column: 38, scope: !78)
!91 = !DILocation(line: 93, column: 5, scope: !78)
!92 = distinct !DISubprogram(name: "json_object_get_int", linkageName: "json_object_get_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96}
!94 = !DILocalVariable(name: "idx", scope: !92, file: !1, line: 97, type: !7)
!95 = !DILocalVariable(name: "values", scope: !92, file: !1, line: 99, type: !7)
!96 = !DILocalVariable(name: "val", scope: !92, file: !1, line: 100, type: !7)
!97 = !DILocation(line: 97, column: 5, scope: !92)
!98 = !DILocation(line: 97, scope: !92)
!99 = !DILocation(line: 98, column: 18, scope: !92)
!100 = !DILocation(line: 99, column: 5, scope: !92)
!101 = !DILocation(line: 99, scope: !92)
!102 = !DILocation(line: 100, column: 5, scope: !92)
!103 = !DILocation(line: 100, scope: !92)
!104 = !DILocation(line: 101, column: 35, scope: !92)
!105 = !DILocation(line: 102, column: 5, scope: !92)
!106 = distinct !DISubprogram(name: "json_object_get_bool", linkageName: "json_object_get_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110}
!108 = !DILocalVariable(name: "idx", scope: !106, file: !1, line: 106, type: !7)
!109 = !DILocalVariable(name: "values", scope: !106, file: !1, line: 108, type: !7)
!110 = !DILocalVariable(name: "val", scope: !106, file: !1, line: 109, type: !7)
!111 = !DILocation(line: 106, column: 5, scope: !106)
!112 = !DILocation(line: 106, scope: !106)
!113 = !DILocation(line: 107, column: 18, scope: !106)
!114 = !DILocation(line: 108, column: 5, scope: !106)
!115 = !DILocation(line: 108, scope: !106)
!116 = !DILocation(line: 109, column: 5, scope: !106)
!117 = !DILocation(line: 109, scope: !106)
!118 = !DILocation(line: 110, column: 36, scope: !106)
!119 = !DILocation(line: 111, column: 5, scope: !106)
!120 = distinct !DISubprogram(name: "json_object_has", linkageName: "json_object_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122}
!122 = !DILocalVariable(name: "idx", scope: !120, file: !1, line: 115, type: !7)
!123 = !DILocation(line: 115, column: 5, scope: !120)
!124 = !DILocation(line: 115, scope: !120)
!125 = !DILocation(line: 116, column: 19, scope: !120)
!126 = !DILocation(line: 117, column: 5, scope: !120)
!127 = distinct !DISubprogram(name: "json_object_len", linkageName: "json_object_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !128)
!128 = !{!129}
!129 = !DILocalVariable(name: "keys", scope: !127, file: !1, line: 121, type: !7)
!130 = !DILocation(line: 121, column: 5, scope: !127)
!131 = !DILocation(line: 121, scope: !127)
!132 = !DILocation(line: 122, column: 5, scope: !127)
!133 = distinct !DISubprogram(name: "json_object_key_at", linkageName: "json_object_key_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136}
!135 = !DILocalVariable(name: "keys", scope: !133, file: !1, line: 127, type: !7)
!136 = !DILocalVariable(name: "n", scope: !133, file: !1, line: 128, type: !7)
!137 = !DILocation(line: 126, column: 20, scope: !133)
!138 = !DILocation(line: 127, column: 5, scope: !133)
!139 = !DILocation(line: 127, scope: !133)
!140 = !DILocation(line: 128, column: 5, scope: !133)
!141 = !DILocation(line: 128, scope: !133)
!142 = !DILocation(line: 129, column: 21, scope: !133)
!143 = !DILocation(line: 130, column: 5, scope: !133)
!144 = distinct !DISubprogram(name: "json_array_new", linkageName: "json_array_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 134, column: 5, scope: !144)
!146 = distinct !DISubprogram(name: "json_array_push", linkageName: "json_array_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = distinct !DISubprogram(name: "json_array_len", linkageName: "json_array_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !148)
!148 = !{!149}
!149 = !DILocalVariable(name: "elements", scope: !147, file: !1, line: 144, type: !7)
!150 = !DILocation(line: 144, column: 5, scope: !147)
!151 = !DILocation(line: 144, scope: !147)
!152 = !DILocation(line: 145, column: 5, scope: !147)
!153 = distinct !DISubprogram(name: "json_array_get_kind", linkageName: "json_array_get_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !154)
!154 = !{!155, !156}
!155 = !DILocalVariable(name: "elements", scope: !153, file: !1, line: 150, type: !7)
!156 = !DILocalVariable(name: "val", scope: !153, file: !1, line: 151, type: !7)
!157 = !DILocation(line: 149, column: 52, scope: !153)
!158 = !DILocation(line: 150, column: 5, scope: !153)
!159 = !DILocation(line: 150, scope: !153)
!160 = !DILocation(line: 151, column: 5, scope: !153)
!161 = !DILocation(line: 151, scope: !153)
!162 = !DILocation(line: 152, column: 5, scope: !153)
!163 = distinct !DISubprogram(name: "json_array_get_string", linkageName: "json_array_get_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165, !166}
!165 = !DILocalVariable(name: "elements", scope: !163, file: !1, line: 157, type: !7)
!166 = !DILocalVariable(name: "val", scope: !163, file: !1, line: 158, type: !7)
!167 = !DILocation(line: 156, column: 52, scope: !163)
!168 = !DILocation(line: 157, column: 5, scope: !163)
!169 = !DILocation(line: 157, scope: !163)
!170 = !DILocation(line: 158, column: 5, scope: !163)
!171 = !DILocation(line: 158, scope: !163)
!172 = !DILocation(line: 159, column: 38, scope: !163)
!173 = !DILocation(line: 160, column: 5, scope: !163)
!174 = distinct !DISubprogram(name: "json_array_get_int", linkageName: "json_array_get_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !175)
!175 = !{!176, !177}
!176 = !DILocalVariable(name: "elements", scope: !174, file: !1, line: 165, type: !7)
!177 = !DILocalVariable(name: "val", scope: !174, file: !1, line: 166, type: !7)
!178 = !DILocation(line: 164, column: 52, scope: !174)
!179 = !DILocation(line: 165, column: 5, scope: !174)
!180 = !DILocation(line: 165, scope: !174)
!181 = !DILocation(line: 166, column: 5, scope: !174)
!182 = !DILocation(line: 166, scope: !174)
!183 = !DILocation(line: 167, column: 35, scope: !174)
!184 = !DILocation(line: 168, column: 5, scope: !174)
!185 = distinct !DISubprogram(name: "json_object_get_float", linkageName: "json_object_get_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187, !188, !189}
!187 = !DILocalVariable(name: "idx", scope: !185, file: !1, line: 172, type: !7)
!188 = !DILocalVariable(name: "values", scope: !185, file: !1, line: 174, type: !7)
!189 = !DILocalVariable(name: "val", scope: !185, file: !1, line: 175, type: !7)
!190 = !DILocation(line: 172, column: 5, scope: !185)
!191 = !DILocation(line: 172, scope: !185)
!192 = !DILocation(line: 173, column: 18, scope: !185)
!193 = !DILocation(line: 174, column: 5, scope: !185)
!194 = !DILocation(line: 174, scope: !185)
!195 = !DILocation(line: 175, column: 5, scope: !185)
!196 = !DILocation(line: 175, scope: !185)
!197 = !DILocation(line: 176, column: 37, scope: !185)
!198 = !DILocation(line: 177, column: 5, scope: !185)
!199 = distinct !DISubprogram(name: "json_array_get_bool", linkageName: "json_array_get_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201, !202}
!201 = !DILocalVariable(name: "elements", scope: !199, file: !1, line: 182, type: !7)
!202 = !DILocalVariable(name: "val", scope: !199, file: !1, line: 183, type: !7)
!203 = !DILocation(line: 181, column: 52, scope: !199)
!204 = !DILocation(line: 182, column: 5, scope: !199)
!205 = !DILocation(line: 182, scope: !199)
!206 = !DILocation(line: 183, column: 5, scope: !199)
!207 = !DILocation(line: 183, scope: !199)
!208 = !DILocation(line: 184, column: 36, scope: !199)
!209 = !DILocation(line: 185, column: 5, scope: !199)
!210 = distinct !DISubprogram(name: "json_array_get_float", linkageName: "json_array_get_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !211)
!211 = !{!212, !213}
!212 = !DILocalVariable(name: "elements", scope: !210, file: !1, line: 190, type: !7)
!213 = !DILocalVariable(name: "val", scope: !210, file: !1, line: 191, type: !7)
!214 = !DILocation(line: 189, column: 52, scope: !210)
!215 = !DILocation(line: 190, column: 5, scope: !210)
!216 = !DILocation(line: 190, scope: !210)
!217 = !DILocation(line: 191, column: 5, scope: !210)
!218 = !DILocation(line: 191, scope: !210)
!219 = !DILocation(line: 192, column: 37, scope: !210)
!220 = !DILocation(line: 193, column: 5, scope: !210)
!221 = distinct !DISubprogram(name: "json_object_get_container_id", linkageName: "json_object_get_container_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223, !224, !225}
!223 = !DILocalVariable(name: "idx", scope: !221, file: !1, line: 198, type: !7)
!224 = !DILocalVariable(name: "values", scope: !221, file: !1, line: 200, type: !7)
!225 = !DILocalVariable(name: "val", scope: !221, file: !1, line: 201, type: !7)
!226 = !DILocation(line: 198, column: 5, scope: !221)
!227 = !DILocation(line: 198, scope: !221)
!228 = !DILocation(line: 199, column: 18, scope: !221)
!229 = !DILocation(line: 200, column: 5, scope: !221)
!230 = !DILocation(line: 200, scope: !221)
!231 = !DILocation(line: 201, column: 5, scope: !221)
!232 = !DILocation(line: 201, scope: !221)
!233 = !DILocation(line: 203, column: 42, scope: !221)
!234 = !DILocation(line: 205, column: 5, scope: !221)
!235 = distinct !DISubprogram(name: "json_array_get_container_id", linkageName: "json_array_get_container_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237, !238}
!237 = !DILocalVariable(name: "elements", scope: !235, file: !1, line: 210, type: !7)
!238 = !DILocalVariable(name: "val", scope: !235, file: !1, line: 211, type: !7)
!239 = !DILocation(line: 209, column: 52, scope: !235)
!240 = !DILocation(line: 210, column: 5, scope: !235)
!241 = !DILocation(line: 210, scope: !235)
!242 = !DILocation(line: 211, column: 5, scope: !235)
!243 = !DILocation(line: 211, scope: !235)
!244 = !DILocation(line: 213, column: 42, scope: !235)
!245 = !DILocation(line: 215, column: 5, scope: !235)
