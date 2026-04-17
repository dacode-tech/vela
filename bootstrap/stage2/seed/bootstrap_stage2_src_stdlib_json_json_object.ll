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

declare ptr @jv_kind_name(ptr)

declare i1 @jv_is_string(ptr)

declare i1 @jv_is_int(ptr)

declare i1 @jv_is_bool(ptr)

declare i1 @jv_is_float(ptr)

declare i1 @jv_is_array(ptr)

declare i1 @jv_is_object(ptr)

declare ptr @jv_as_string(ptr)

declare i64 @jv_as_int(ptr)

declare i1 @jv_as_bool(ptr)

declare double @jv_as_float(ptr)

declare i64 @jv_container_id(ptr)

define i64 @JsonObject.__field_get_keys(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %keys = load i64, ptr %f.ptr, align 8
  ret i64 %keys
}

define i64 @JsonObject.__field_set_keys(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonObject.__field_get_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %values = load i64, ptr %f.ptr, align 8
  ret i64 %values
}

define i64 @JsonObject.__field_set_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @JsonArray.__field_get_elements(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  %elements = load i64, ptr %f.ptr, align 8
  ret i64 %elements
}

define i64 @JsonArray.__field_set_elements(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @json_object_find_index(ptr %0, ptr %1) !dbg !2 {
entry:
  %obj = alloca ptr, align 8
  store ptr %0, ptr %obj, align 8
  %key = alloca ptr, align 8
  store ptr %1, ptr %key, align 8
  %obj1 = load ptr, ptr %obj, align 8, !dbg !10
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !10
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !10
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !10
  %keys = load i64, ptr %field, align 8, !dbg !10
  %keys2 = alloca i64, align 8, !dbg !10
  store i64 %keys, ptr %keys2, align 8, !dbg !10
    #dbg_declare(ptr %keys2, !6, !DIExpression(), !11)
  %call = call i64 @List.len(i64 %keys), !dbg !12
  %n = alloca i64, align 8, !dbg !12
  store i64 %call, ptr %n, align 8, !dbg !12
    #dbg_declare(ptr %n, !8, !DIExpression(), !13)
  %i = alloca i64, align 8, !dbg !14
  store i64 0, ptr %i, align 8, !dbg !14
    #dbg_declare(ptr %i, !9, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !16
  %lt = icmp slt i64 %i3, %call, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !16
  %idx = call i64 @List.__index(i64 %keys, i64 %i4), !dbg !16
  %key5 = load ptr, ptr %key, align 8, !dbg !16
  %v.i646 = ptrtoint ptr %key5 to i64, !dbg !16
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i646), !dbg !16
  %cond7 = trunc i64 %streq to i1, !dbg !16
  br i1 %cond7, label %then, label %else, !dbg !16

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !17

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !18
  ret i64 %i8, !dbg !18

else:                                             ; preds = %while.body
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !19
  %add = add i64 %i9, 1, !dbg !19
  store i64 %add, ptr %i, align 8, !dbg !19
  br label %while.cond, !dbg !19
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @str_eq(ptr, ptr)

define internal i1 @json_array_in_bounds(ptr %0, i64 %1) !dbg !20 {
entry:
  %arr = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %arr, align 8, !dbg !17
  %index = alloca i64, align 8, !dbg !17
  store i64 %1, ptr %index, align 8, !dbg !17
  %index1 = load i64, ptr %index, align 8, !dbg !17
  %lt = icmp slt i64 %index1, 0, !dbg !17
  %lt.i64 = zext i1 %lt to i64, !dbg !17
  %cond = trunc i64 %lt.i64 to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret i1 false, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %arr2 = load ptr, ptr %arr, align 8, !dbg !25
  %v.i64 = ptrtoint ptr %arr2 to i64, !dbg !25
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !25
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !25
  %elements = load i64, ptr %field, align 8, !dbg !25
  %elements3 = alloca i64, align 8, !dbg !25
  store i64 %elements, ptr %elements3, align 8, !dbg !25
    #dbg_declare(ptr %elements3, !22, !DIExpression(), !26)
  %call = call i64 @List.len(i64 %elements), !dbg !27
  %n = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %n, align 8, !dbg !27
    #dbg_declare(ptr %n, !23, !DIExpression(), !28)
  %index4 = load i64, ptr %index, align 8, !dbg !27
  %ge = icmp sge i64 %index4, %call, !dbg !27
  %ge.i64 = zext i1 %ge to i64, !dbg !27
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !27
  br i1 %cond5, label %then6, label %else7, !dbg !27

then6:                                            ; preds = %merge
  ret i1 false, !dbg !29

else7:                                            ; preds = %merge
  br label %merge8, !dbg !29

merge8:                                           ; preds = %else7
  ret i1 true, !dbg !30
}

define ptr @json_object_new() !dbg !31 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %call = call i64 @List.new(), !dbg !32
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %call, ptr %field, align 8, !dbg !32
  %call1 = call i64 @List.new(), !dbg !32
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %call1, ptr %field2, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define void @json_object_set(ptr %0, ptr %1, i64 %2) !dbg !33 {
entry:
  %obj = alloca ptr, align 8, !dbg !32
  store ptr %0, ptr %obj, align 8, !dbg !32
  %key = alloca ptr, align 8, !dbg !32
  store ptr %1, ptr %key, align 8, !dbg !32
  %val = alloca i64, align 8, !dbg !32
  store i64 %2, ptr %val, align 8, !dbg !32
  %obj1 = load ptr, ptr %obj, align 8, !dbg !42
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !42
  %key2 = load ptr, ptr %key, align 8, !dbg !42
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !42
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !42
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !42
  %call = call i64 @json_object_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !42
  %idx = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %idx, align 8, !dbg !42
    #dbg_declare(ptr %idx, !35, !DIExpression(), !43)
  %lt = icmp slt i64 %call, 0, !dbg !42
  %lt.i64 = zext i1 %lt to i64, !dbg !42
  %cond = trunc i64 %lt.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  %obj5 = load ptr, ptr %obj, align 8, !dbg !42
  %v.i646 = ptrtoint ptr %obj5 to i64, !dbg !42
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !42
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !42
  %keys = load i64, ptr %field, align 8, !dbg !42
  %key7 = load ptr, ptr %key, align 8, !dbg !42
  %v.i648 = ptrtoint ptr %key7 to i64, !dbg !42
  %call9 = call i64 @List.push(i64 %keys, i64 %v.i648), !dbg !42
  %obj10 = load ptr, ptr %obj, align 8, !dbg !42
  %v.i6411 = ptrtoint ptr %obj10 to i64, !dbg !42
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !42
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !42
  %values = load i64, ptr %field13, align 8, !dbg !42
  %val14 = load i64, ptr %val, align 8, !dbg !42
  %call15 = call i64 @List.push(i64 %values, i64 %val14), !dbg !42
  ret void, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %obj16 = load ptr, ptr %obj, align 8, !dbg !45
  %v.i6417 = ptrtoint ptr %obj16 to i64, !dbg !45
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !45
  %field19 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !45
  %keys20 = load i64, ptr %field19, align 8, !dbg !45
  %old_keys = alloca i64, align 8, !dbg !45
  store i64 %keys20, ptr %old_keys, align 8, !dbg !45
    #dbg_declare(ptr %old_keys, !36, !DIExpression(), !46)
  %obj21 = load ptr, ptr %obj, align 8, !dbg !47
  %v.i6422 = ptrtoint ptr %obj21 to i64, !dbg !47
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !47
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !47
  %values25 = load i64, ptr %field24, align 8, !dbg !47
  %old_values = alloca i64, align 8, !dbg !47
  store i64 %values25, ptr %old_values, align 8, !dbg !47
    #dbg_declare(ptr %old_values, !37, !DIExpression(), !48)
  %call26 = call i64 @List.len(i64 %keys20), !dbg !49
  %n = alloca i64, align 8, !dbg !49
  store i64 %call26, ptr %n, align 8, !dbg !49
    #dbg_declare(ptr %n, !38, !DIExpression(), !50)
  %new_keys = alloca i64, align 8, !dbg !51
  %call27 = call i64 @List.new(), !dbg !51
  store i64 %call27, ptr %new_keys, align 8, !dbg !51
    #dbg_declare(ptr %new_keys, !39, !DIExpression(), !52)
  %new_values = alloca i64, align 8, !dbg !53
  %call28 = call i64 @List.new(), !dbg !53
  store i64 %call28, ptr %new_values, align 8, !dbg !53
    #dbg_declare(ptr %new_values, !40, !DIExpression(), !54)
  %i = alloca i64, align 8, !dbg !55
  store i64 0, ptr %i, align 8, !dbg !55
    #dbg_declare(ptr %i, !41, !DIExpression(), !56)
  br label %while.cond, !dbg !57

while.cond:                                       ; preds = %merge37, %merge
  %i29 = load i64, ptr %i, align 8, !dbg !57
  %lt30 = icmp slt i64 %i29, %call26, !dbg !57
  %lt.i6431 = zext i1 %lt30 to i64, !dbg !57
  %cond32 = trunc i64 %lt.i6431 to i1, !dbg !57
  br i1 %cond32, label %while.body, label %while.end, !dbg !57

while.body:                                       ; preds = %while.cond
  %i33 = load i64, ptr %i, align 8, !dbg !57
  %eq = icmp eq i64 %i33, %call, !dbg !57
  %eq.i64 = zext i1 %eq to i64, !dbg !57
  %cond34 = trunc i64 %eq.i64 to i1, !dbg !57
  br i1 %cond34, label %then35, label %else36, !dbg !57

while.end:                                        ; preds = %while.cond
  %new_keys54 = load i64, ptr %new_keys, align 8, !dbg !58
  %obj55 = load ptr, ptr %obj, align 8, !dbg !58
  %v.i6456 = ptrtoint ptr %obj55 to i64, !dbg !58
  %s.ptr57 = inttoptr i64 %v.i6456 to ptr, !dbg !58
  %field58 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !58
  store i64 %new_keys54, ptr %field58, align 8, !dbg !58
  %new_values59 = load i64, ptr %new_values, align 8, !dbg !59
  %obj60 = load ptr, ptr %obj, align 8, !dbg !59
  %v.i6461 = ptrtoint ptr %obj60 to i64, !dbg !59
  %s.ptr62 = inttoptr i64 %v.i6461 to ptr, !dbg !59
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr62, i32 0, i32 1, !dbg !59
  store i64 %new_values59, ptr %field63, align 8, !dbg !59
  ret void, !dbg !59

then35:                                           ; preds = %while.body
  %new_keys38 = load i64, ptr %new_keys, align 8, !dbg !57
  %key39 = load ptr, ptr %key, align 8, !dbg !57
  %v.i6440 = ptrtoint ptr %key39 to i64, !dbg !57
  %call41 = call i64 @List.push(i64 %new_keys38, i64 %v.i6440), !dbg !57
  %new_values42 = load i64, ptr %new_values, align 8, !dbg !57
  %val43 = load i64, ptr %val, align 8, !dbg !57
  %call44 = call i64 @List.push(i64 %new_values42, i64 %val43), !dbg !57
  br label %merge37, !dbg !57

else36:                                           ; preds = %while.body
  %new_keys45 = load i64, ptr %new_keys, align 8, !dbg !57
  %i46 = load i64, ptr %i, align 8, !dbg !57
  %idx47 = call i64 @List.__index(i64 %keys20, i64 %i46), !dbg !57
  %call48 = call i64 @List.push(i64 %new_keys45, i64 %idx47), !dbg !57
  %new_values49 = load i64, ptr %new_values, align 8, !dbg !57
  %i50 = load i64, ptr %i, align 8, !dbg !57
  %idx51 = call i64 @List.__index(i64 %values25, i64 %i50), !dbg !57
  %call52 = call i64 @List.push(i64 %new_values49, i64 %idx51), !dbg !57
  br label %merge37, !dbg !57

merge37:                                          ; preds = %else36, %then35
  %ifval = phi i64 [ %call44, %then35 ], [ %call52, %else36 ], !dbg !57
  %i53 = load i64, ptr %i, align 8, !dbg !60
  %add = add i64 %i53, 1, !dbg !60
  store i64 %add, ptr %i, align 8, !dbg !60
  br label %while.cond, !dbg !60
}

declare i64 @List.push(i64, i64)

define ptr @json_object_get_kind(ptr %0, ptr %1) !dbg !61 {
entry:
  %obj = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %obj, align 8, !dbg !59
  %key = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %key, align 8, !dbg !59
  %obj1 = load ptr, ptr %obj, align 8, !dbg !66
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !66
  %key2 = load ptr, ptr %key, align 8, !dbg !66
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !66
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !66
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !66
  %call = call i64 @json_object_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !66
  %idx = alloca i64, align 8, !dbg !66
  store i64 %call, ptr %idx, align 8, !dbg !66
    #dbg_declare(ptr %idx, !63, !DIExpression(), !67)
  %lt = icmp slt i64 %call, 0, !dbg !66
  %lt.i64 = zext i1 %lt to i64, !dbg !66
  %cond = trunc i64 %lt.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %obj5 = load ptr, ptr %obj, align 8, !dbg !69
  %v.i646 = ptrtoint ptr %obj5 to i64, !dbg !69
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !69
  %values = load i64, ptr %field, align 8, !dbg !69
  %values7 = alloca i64, align 8, !dbg !69
  store i64 %values, ptr %values7, align 8, !dbg !69
    #dbg_declare(ptr %values7, !64, !DIExpression(), !70)
  %idx8 = call i64 @List.__index(i64 %values, i64 %call), !dbg !71
  %val = alloca i64, align 8, !dbg !71
  store i64 %idx8, ptr %val, align 8, !dbg !71
    #dbg_declare(ptr %val, !65, !DIExpression(), !72)
  %a.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !73
  %call10 = call ptr @jv_kind_name(ptr %a.ptr9), !dbg !73
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !73
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !73
  ret ptr %ret.ptr, !dbg !73
}

define ptr @json_object_get_string(ptr %0, ptr %1) !dbg !74 {
entry:
  %obj = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %obj, align 8, !dbg !73
  %key = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %key, align 8, !dbg !73
  %obj1 = load ptr, ptr %obj, align 8, !dbg !79
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !79
  %key2 = load ptr, ptr %key, align 8, !dbg !79
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !79
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !79
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !79
  %call = call i64 @json_object_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !79
  %idx = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %idx, align 8, !dbg !79
    #dbg_declare(ptr %idx, !76, !DIExpression(), !80)
  %lt = icmp slt i64 %call, 0, !dbg !79
  %lt.i64 = zext i1 %lt to i64, !dbg !79
  %cond = trunc i64 %lt.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %obj5 = load ptr, ptr %obj, align 8, !dbg !82
  %v.i646 = ptrtoint ptr %obj5 to i64, !dbg !82
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !82
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !82
  %values = load i64, ptr %field, align 8, !dbg !82
  %values7 = alloca i64, align 8, !dbg !82
  store i64 %values, ptr %values7, align 8, !dbg !82
    #dbg_declare(ptr %values7, !77, !DIExpression(), !83)
  %idx8 = call i64 @List.__index(i64 %values, i64 %call), !dbg !84
  %val = alloca i64, align 8, !dbg !84
  store i64 %idx8, ptr %val, align 8, !dbg !84
    #dbg_declare(ptr %val, !78, !DIExpression(), !85)
  %a.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !84
  %call10 = call i1 @jv_is_string(ptr %a.ptr9), !dbg !84
  %p.nat = zext i1 %call10 to i64, !dbg !84
  %eq = icmp eq i64 %p.nat, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond11, label %then12, label %else13, !dbg !84

then12:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !86

else13:                                           ; preds = %merge
  br label %merge14, !dbg !86

merge14:                                          ; preds = %else13
  %a.ptr15 = inttoptr i64 %idx8 to ptr, !dbg !87
  %call16 = call ptr @jv_as_string(ptr %a.ptr15), !dbg !87
  %r.nat = ptrtoint ptr %call16 to i64, !dbg !87
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !87
  ret ptr %ret.ptr, !dbg !87
}

define i64 @json_object_get_int(ptr %0, ptr %1) !dbg !88 {
entry:
  %obj = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %obj, align 8, !dbg !87
  %key = alloca ptr, align 8, !dbg !87
  store ptr %1, ptr %key, align 8, !dbg !87
  %obj1 = load ptr, ptr %obj, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !93
  %key2 = load ptr, ptr %key, align 8, !dbg !93
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !93
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !93
  %call = call i64 @json_object_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !93
  %idx = alloca i64, align 8, !dbg !93
  store i64 %call, ptr %idx, align 8, !dbg !93
    #dbg_declare(ptr %idx, !90, !DIExpression(), !94)
  %lt = icmp slt i64 %call, 0, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i64 0, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %obj5 = load ptr, ptr %obj, align 8, !dbg !96
  %v.i646 = ptrtoint ptr %obj5 to i64, !dbg !96
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !96
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !96
  %values = load i64, ptr %field, align 8, !dbg !96
  %values7 = alloca i64, align 8, !dbg !96
  store i64 %values, ptr %values7, align 8, !dbg !96
    #dbg_declare(ptr %values7, !91, !DIExpression(), !97)
  %idx8 = call i64 @List.__index(i64 %values, i64 %call), !dbg !98
  %val = alloca i64, align 8, !dbg !98
  store i64 %idx8, ptr %val, align 8, !dbg !98
    #dbg_declare(ptr %val, !92, !DIExpression(), !99)
  %a.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !98
  %call10 = call i1 @jv_is_int(ptr %a.ptr9), !dbg !98
  %p.nat = zext i1 %call10 to i64, !dbg !98
  %eq = icmp eq i64 %p.nat, 0, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %cond11, label %then12, label %else13, !dbg !98

then12:                                           ; preds = %merge
  ret i64 0, !dbg !100

else13:                                           ; preds = %merge
  br label %merge14, !dbg !100

merge14:                                          ; preds = %else13
  %a.ptr15 = inttoptr i64 %idx8 to ptr, !dbg !101
  %call16 = call i64 @jv_as_int(ptr %a.ptr15), !dbg !101
  ret i64 %call16, !dbg !101
}

define i1 @json_object_get_bool(ptr %0, ptr %1) !dbg !102 {
entry:
  %obj = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %obj, align 8, !dbg !101
  %key = alloca ptr, align 8, !dbg !101
  store ptr %1, ptr %key, align 8, !dbg !101
  %obj1 = load ptr, ptr %obj, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !107
  %key2 = load ptr, ptr %key, align 8, !dbg !107
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !107
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !107
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !107
  %call = call i64 @json_object_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !107
  %idx = alloca i64, align 8, !dbg !107
  store i64 %call, ptr %idx, align 8, !dbg !107
    #dbg_declare(ptr %idx, !104, !DIExpression(), !108)
  %lt = icmp slt i64 %call, 0, !dbg !107
  %lt.i64 = zext i1 %lt to i64, !dbg !107
  %cond = trunc i64 %lt.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  ret i1 false, !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %obj5 = load ptr, ptr %obj, align 8, !dbg !110
  %v.i646 = ptrtoint ptr %obj5 to i64, !dbg !110
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !110
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !110
  %values = load i64, ptr %field, align 8, !dbg !110
  %values7 = alloca i64, align 8, !dbg !110
  store i64 %values, ptr %values7, align 8, !dbg !110
    #dbg_declare(ptr %values7, !105, !DIExpression(), !111)
  %idx8 = call i64 @List.__index(i64 %values, i64 %call), !dbg !112
  %val = alloca i64, align 8, !dbg !112
  store i64 %idx8, ptr %val, align 8, !dbg !112
    #dbg_declare(ptr %val, !106, !DIExpression(), !113)
  %a.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !112
  %call10 = call i1 @jv_is_bool(ptr %a.ptr9), !dbg !112
  %p.nat = zext i1 %call10 to i64, !dbg !112
  %eq = icmp eq i64 %p.nat, 0, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond11, label %then12, label %else13, !dbg !112

then12:                                           ; preds = %merge
  ret i1 false, !dbg !114

else13:                                           ; preds = %merge
  br label %merge14, !dbg !114

merge14:                                          ; preds = %else13
  %a.ptr15 = inttoptr i64 %idx8 to ptr, !dbg !115
  %call16 = call i1 @jv_as_bool(ptr %a.ptr15), !dbg !115
  %p.nat17 = zext i1 %call16 to i64, !dbg !115
  %r.i1 = trunc i64 %p.nat17 to i1, !dbg !115
  ret i1 %r.i1, !dbg !115
}

define i1 @json_object_has(ptr %0, ptr %1) !dbg !116 {
entry:
  %obj = alloca ptr, align 8, !dbg !115
  store ptr %0, ptr %obj, align 8, !dbg !115
  %key = alloca ptr, align 8, !dbg !115
  store ptr %1, ptr %key, align 8, !dbg !115
  %obj1 = load ptr, ptr %obj, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !119
  %key2 = load ptr, ptr %key, align 8, !dbg !119
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !119
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !119
  %call = call i64 @json_object_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !119
  %idx = alloca i64, align 8, !dbg !119
  store i64 %call, ptr %idx, align 8, !dbg !119
    #dbg_declare(ptr %idx, !118, !DIExpression(), !120)
  %ge = icmp sge i64 %call, 0, !dbg !119
  %ge.i64 = zext i1 %ge to i64, !dbg !119
  %cond = trunc i64 %ge.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  ret i1 true, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  ret i1 false, !dbg !122
}

define i64 @json_object_len(ptr %0) !dbg !123 {
entry:
  %obj = alloca ptr, align 8, !dbg !122
  store ptr %0, ptr %obj, align 8, !dbg !122
  %obj1 = load ptr, ptr %obj, align 8, !dbg !126
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !126
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !126
  %keys = load i64, ptr %field, align 8, !dbg !126
  %keys2 = alloca i64, align 8, !dbg !126
  store i64 %keys, ptr %keys2, align 8, !dbg !126
    #dbg_declare(ptr %keys2, !125, !DIExpression(), !127)
  %call = call i64 @List.len(i64 %keys), !dbg !128
  ret i64 %call, !dbg !128
}

define ptr @json_object_key_at(ptr %0, i64 %1) !dbg !129 {
entry:
  %obj = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %obj, align 8, !dbg !128
  %index = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %index, align 8, !dbg !128
  %index1 = load i64, ptr %index, align 8, !dbg !128
  %lt = icmp slt i64 %index1, 0, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !133

else:                                             ; preds = %entry
  br label %merge, !dbg !133

merge:                                            ; preds = %else
  %obj2 = load ptr, ptr %obj, align 8, !dbg !134
  %v.i64 = ptrtoint ptr %obj2 to i64, !dbg !134
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !134
  %keys = load i64, ptr %field, align 8, !dbg !134
  %keys3 = alloca i64, align 8, !dbg !134
  store i64 %keys, ptr %keys3, align 8, !dbg !134
    #dbg_declare(ptr %keys3, !131, !DIExpression(), !135)
  %call = call i64 @List.len(i64 %keys), !dbg !136
  %n = alloca i64, align 8, !dbg !136
  store i64 %call, ptr %n, align 8, !dbg !136
    #dbg_declare(ptr %n, !132, !DIExpression(), !137)
  %index4 = load i64, ptr %index, align 8, !dbg !136
  %ge = icmp sge i64 %index4, %call, !dbg !136
  %ge.i64 = zext i1 %ge to i64, !dbg !136
  %cond5 = trunc i64 %ge.i64 to i1, !dbg !136
  br i1 %cond5, label %then6, label %else7, !dbg !136

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !138

else7:                                            ; preds = %merge
  br label %merge8, !dbg !138

merge8:                                           ; preds = %else7
  %index9 = load i64, ptr %index, align 8, !dbg !139
  %idx = call i64 @List.__index(i64 %keys, i64 %index9), !dbg !139
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !139
  ret ptr %ret.ptr, !dbg !139
}

define ptr @json_array_new() !dbg !140 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !141
  %call = call i64 @List.new(), !dbg !141
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !141
  store i64 %call, ptr %field, align 8, !dbg !141
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !141
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !141
  ret ptr %ret.ptr, !dbg !141
}

define void @json_array_push(ptr %0, i64 %1) !dbg !142 {
entry:
  %arr = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %arr, align 8, !dbg !141
  %val = alloca i64, align 8, !dbg !141
  store i64 %1, ptr %val, align 8, !dbg !141
  %arr1 = load ptr, ptr %arr, align 8, !dbg !141
  %v.i64 = ptrtoint ptr %arr1 to i64, !dbg !141
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !141
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !141
  %elements = load i64, ptr %field, align 8, !dbg !141
  %val2 = load i64, ptr %val, align 8, !dbg !141
  %call = call i64 @List.push(i64 %elements, i64 %val2), !dbg !141
  ret void, !dbg !141
}

define i64 @json_array_len(ptr %0) !dbg !143 {
entry:
  %arr = alloca ptr, align 8, !dbg !141
  store ptr %0, ptr %arr, align 8, !dbg !141
  %arr1 = load ptr, ptr %arr, align 8, !dbg !146
  %v.i64 = ptrtoint ptr %arr1 to i64, !dbg !146
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !146
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !146
  %elements = load i64, ptr %field, align 8, !dbg !146
  %elements2 = alloca i64, align 8, !dbg !146
  store i64 %elements, ptr %elements2, align 8, !dbg !146
    #dbg_declare(ptr %elements2, !145, !DIExpression(), !147)
  %call = call i64 @List.len(i64 %elements), !dbg !148
  ret i64 %call, !dbg !148
}

define ptr @json_array_get_kind(ptr %0, i64 %1) !dbg !149 {
entry:
  %arr = alloca ptr, align 8, !dbg !148
  store ptr %0, ptr %arr, align 8, !dbg !148
  %index = alloca i64, align 8, !dbg !148
  store i64 %1, ptr %index, align 8, !dbg !148
  %arr1 = load ptr, ptr %arr, align 8, !dbg !148
  %v.i64 = ptrtoint ptr %arr1 to i64, !dbg !148
  %index2 = load i64, ptr %index, align 8, !dbg !148
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !148
  %call = call i1 @json_array_in_bounds(ptr %a.ptr, i64 %index2), !dbg !148
  %p.nat = zext i1 %call to i64, !dbg !148
  %eq = icmp eq i64 %p.nat, 0, !dbg !148
  %eq.i64 = zext i1 %eq to i64, !dbg !148
  %cond = trunc i64 %eq.i64 to i1, !dbg !148
  br i1 %cond, label %then, label %else, !dbg !148

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %arr3 = load ptr, ptr %arr, align 8, !dbg !154
  %v.i644 = ptrtoint ptr %arr3 to i64, !dbg !154
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !154
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !154
  %elements = load i64, ptr %field, align 8, !dbg !154
  %elements5 = alloca i64, align 8, !dbg !154
  store i64 %elements, ptr %elements5, align 8, !dbg !154
    #dbg_declare(ptr %elements5, !151, !DIExpression(), !155)
  %index6 = load i64, ptr %index, align 8, !dbg !156
  %idx = call i64 @List.__index(i64 %elements, i64 %index6), !dbg !156
  %val = alloca i64, align 8, !dbg !156
  store i64 %idx, ptr %val, align 8, !dbg !156
    #dbg_declare(ptr %val, !152, !DIExpression(), !157)
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !158
  %call8 = call ptr @jv_kind_name(ptr %a.ptr7), !dbg !158
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !158
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !158
  ret ptr %ret.ptr, !dbg !158
}

define ptr @json_array_get_string(ptr %0, i64 %1) !dbg !159 {
entry:
  %arr = alloca ptr, align 8, !dbg !158
  store ptr %0, ptr %arr, align 8, !dbg !158
  %index = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %index, align 8, !dbg !158
  %arr1 = load ptr, ptr %arr, align 8, !dbg !158
  %v.i64 = ptrtoint ptr %arr1 to i64, !dbg !158
  %index2 = load i64, ptr %index, align 8, !dbg !158
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !158
  %call = call i1 @json_array_in_bounds(ptr %a.ptr, i64 %index2), !dbg !158
  %p.nat = zext i1 %call to i64, !dbg !158
  %eq = icmp eq i64 %p.nat, 0, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else
  %arr3 = load ptr, ptr %arr, align 8, !dbg !164
  %v.i644 = ptrtoint ptr %arr3 to i64, !dbg !164
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !164
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !164
  %elements = load i64, ptr %field, align 8, !dbg !164
  %elements5 = alloca i64, align 8, !dbg !164
  store i64 %elements, ptr %elements5, align 8, !dbg !164
    #dbg_declare(ptr %elements5, !161, !DIExpression(), !165)
  %index6 = load i64, ptr %index, align 8, !dbg !166
  %idx = call i64 @List.__index(i64 %elements, i64 %index6), !dbg !166
  %val = alloca i64, align 8, !dbg !166
  store i64 %idx, ptr %val, align 8, !dbg !166
    #dbg_declare(ptr %val, !162, !DIExpression(), !167)
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !166
  %call8 = call i1 @jv_is_string(ptr %a.ptr7), !dbg !166
  %p.nat9 = zext i1 %call8 to i64, !dbg !166
  %eq10 = icmp eq i64 %p.nat9, 0, !dbg !166
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !166
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !166
  br i1 %cond12, label %then13, label %else14, !dbg !166

then13:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !168

else14:                                           ; preds = %merge
  br label %merge15, !dbg !168

merge15:                                          ; preds = %else14
  %a.ptr16 = inttoptr i64 %idx to ptr, !dbg !169
  %call17 = call ptr @jv_as_string(ptr %a.ptr16), !dbg !169
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !169
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !169
  ret ptr %ret.ptr, !dbg !169
}

define i64 @json_array_get_int(ptr %0, i64 %1) !dbg !170 {
entry:
  %arr = alloca ptr, align 8, !dbg !169
  store ptr %0, ptr %arr, align 8, !dbg !169
  %index = alloca i64, align 8, !dbg !169
  store i64 %1, ptr %index, align 8, !dbg !169
  %arr1 = load ptr, ptr %arr, align 8, !dbg !169
  %v.i64 = ptrtoint ptr %arr1 to i64, !dbg !169
  %index2 = load i64, ptr %index, align 8, !dbg !169
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !169
  %call = call i1 @json_array_in_bounds(ptr %a.ptr, i64 %index2), !dbg !169
  %p.nat = zext i1 %call to i64, !dbg !169
  %eq = icmp eq i64 %p.nat, 0, !dbg !169
  %eq.i64 = zext i1 %eq to i64, !dbg !169
  %cond = trunc i64 %eq.i64 to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

then:                                             ; preds = %entry
  ret i64 0, !dbg !174

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else
  %arr3 = load ptr, ptr %arr, align 8, !dbg !175
  %v.i644 = ptrtoint ptr %arr3 to i64, !dbg !175
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !175
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !175
  %elements = load i64, ptr %field, align 8, !dbg !175
  %elements5 = alloca i64, align 8, !dbg !175
  store i64 %elements, ptr %elements5, align 8, !dbg !175
    #dbg_declare(ptr %elements5, !172, !DIExpression(), !176)
  %index6 = load i64, ptr %index, align 8, !dbg !177
  %idx = call i64 @List.__index(i64 %elements, i64 %index6), !dbg !177
  %val = alloca i64, align 8, !dbg !177
  store i64 %idx, ptr %val, align 8, !dbg !177
    #dbg_declare(ptr %val, !173, !DIExpression(), !178)
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !177
  %call8 = call i1 @jv_is_int(ptr %a.ptr7), !dbg !177
  %p.nat9 = zext i1 %call8 to i64, !dbg !177
  %eq10 = icmp eq i64 %p.nat9, 0, !dbg !177
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !177
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !177
  br i1 %cond12, label %then13, label %else14, !dbg !177

then13:                                           ; preds = %merge
  ret i64 0, !dbg !179

else14:                                           ; preds = %merge
  br label %merge15, !dbg !179

merge15:                                          ; preds = %else14
  %a.ptr16 = inttoptr i64 %idx to ptr, !dbg !180
  %call17 = call i64 @jv_as_int(ptr %a.ptr16), !dbg !180
  ret i64 %call17, !dbg !180
}

define double @json_object_get_float(ptr %0, ptr %1) !dbg !181 {
entry:
  %obj = alloca ptr, align 8, !dbg !180
  store ptr %0, ptr %obj, align 8, !dbg !180
  %key = alloca ptr, align 8, !dbg !180
  store ptr %1, ptr %key, align 8, !dbg !180
  %obj1 = load ptr, ptr %obj, align 8, !dbg !186
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !186
  %key2 = load ptr, ptr %key, align 8, !dbg !186
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !186
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !186
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !186
  %call = call i64 @json_object_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !186
  %idx = alloca i64, align 8, !dbg !186
  store i64 %call, ptr %idx, align 8, !dbg !186
    #dbg_declare(ptr %idx, !183, !DIExpression(), !187)
  %lt = icmp slt i64 %call, 0, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond, label %then, label %else, !dbg !186

then:                                             ; preds = %entry
  ret double 0.000000e+00, !dbg !188

else:                                             ; preds = %entry
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %obj5 = load ptr, ptr %obj, align 8, !dbg !189
  %v.i646 = ptrtoint ptr %obj5 to i64, !dbg !189
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !189
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !189
  %values = load i64, ptr %field, align 8, !dbg !189
  %values7 = alloca i64, align 8, !dbg !189
  store i64 %values, ptr %values7, align 8, !dbg !189
    #dbg_declare(ptr %values7, !184, !DIExpression(), !190)
  %idx8 = call i64 @List.__index(i64 %values, i64 %call), !dbg !191
  %val = alloca i64, align 8, !dbg !191
  store i64 %idx8, ptr %val, align 8, !dbg !191
    #dbg_declare(ptr %val, !185, !DIExpression(), !192)
  %a.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !191
  %call10 = call i1 @jv_is_float(ptr %a.ptr9), !dbg !191
  %p.nat = zext i1 %call10 to i64, !dbg !191
  %eq = icmp eq i64 %p.nat, 0, !dbg !191
  %eq.i64 = zext i1 %eq to i64, !dbg !191
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !191
  br i1 %cond11, label %then12, label %else13, !dbg !191

then12:                                           ; preds = %merge
  ret double 0.000000e+00, !dbg !193

else13:                                           ; preds = %merge
  br label %merge14, !dbg !193

merge14:                                          ; preds = %else13
  %a.ptr15 = inttoptr i64 %idx8 to ptr, !dbg !194
  %call16 = call double @jv_as_float(ptr %a.ptr15), !dbg !194
  %p.nat17 = bitcast double %call16 to i64, !dbg !194
  %r.f64 = bitcast i64 %p.nat17 to double, !dbg !194
  ret double %r.f64, !dbg !194
}

define i1 @json_array_get_bool(ptr %0, i64 %1) !dbg !195 {
entry:
  %arr = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %arr, align 8, !dbg !194
  %index = alloca i64, align 8, !dbg !194
  store i64 %1, ptr %index, align 8, !dbg !194
  %arr1 = load ptr, ptr %arr, align 8, !dbg !194
  %v.i64 = ptrtoint ptr %arr1 to i64, !dbg !194
  %index2 = load i64, ptr %index, align 8, !dbg !194
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !194
  %call = call i1 @json_array_in_bounds(ptr %a.ptr, i64 %index2), !dbg !194
  %p.nat = zext i1 %call to i64, !dbg !194
  %eq = icmp eq i64 %p.nat, 0, !dbg !194
  %eq.i64 = zext i1 %eq to i64, !dbg !194
  %cond = trunc i64 %eq.i64 to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

then:                                             ; preds = %entry
  ret i1 false, !dbg !199

else:                                             ; preds = %entry
  br label %merge, !dbg !199

merge:                                            ; preds = %else
  %arr3 = load ptr, ptr %arr, align 8, !dbg !200
  %v.i644 = ptrtoint ptr %arr3 to i64, !dbg !200
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !200
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !200
  %elements = load i64, ptr %field, align 8, !dbg !200
  %elements5 = alloca i64, align 8, !dbg !200
  store i64 %elements, ptr %elements5, align 8, !dbg !200
    #dbg_declare(ptr %elements5, !197, !DIExpression(), !201)
  %index6 = load i64, ptr %index, align 8, !dbg !202
  %idx = call i64 @List.__index(i64 %elements, i64 %index6), !dbg !202
  %val = alloca i64, align 8, !dbg !202
  store i64 %idx, ptr %val, align 8, !dbg !202
    #dbg_declare(ptr %val, !198, !DIExpression(), !203)
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !202
  %call8 = call i1 @jv_is_bool(ptr %a.ptr7), !dbg !202
  %p.nat9 = zext i1 %call8 to i64, !dbg !202
  %eq10 = icmp eq i64 %p.nat9, 0, !dbg !202
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !202
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !202
  br i1 %cond12, label %then13, label %else14, !dbg !202

then13:                                           ; preds = %merge
  ret i1 false, !dbg !204

else14:                                           ; preds = %merge
  br label %merge15, !dbg !204

merge15:                                          ; preds = %else14
  %a.ptr16 = inttoptr i64 %idx to ptr, !dbg !205
  %call17 = call i1 @jv_as_bool(ptr %a.ptr16), !dbg !205
  %p.nat18 = zext i1 %call17 to i64, !dbg !205
  %r.i1 = trunc i64 %p.nat18 to i1, !dbg !205
  ret i1 %r.i1, !dbg !205
}

define double @json_array_get_float(ptr %0, i64 %1) !dbg !206 {
entry:
  %arr = alloca ptr, align 8, !dbg !205
  store ptr %0, ptr %arr, align 8, !dbg !205
  %index = alloca i64, align 8, !dbg !205
  store i64 %1, ptr %index, align 8, !dbg !205
  %arr1 = load ptr, ptr %arr, align 8, !dbg !205
  %v.i64 = ptrtoint ptr %arr1 to i64, !dbg !205
  %index2 = load i64, ptr %index, align 8, !dbg !205
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !205
  %call = call i1 @json_array_in_bounds(ptr %a.ptr, i64 %index2), !dbg !205
  %p.nat = zext i1 %call to i64, !dbg !205
  %eq = icmp eq i64 %p.nat, 0, !dbg !205
  %eq.i64 = zext i1 %eq to i64, !dbg !205
  %cond = trunc i64 %eq.i64 to i1, !dbg !205
  br i1 %cond, label %then, label %else, !dbg !205

then:                                             ; preds = %entry
  ret double 0.000000e+00, !dbg !210

else:                                             ; preds = %entry
  br label %merge, !dbg !210

merge:                                            ; preds = %else
  %arr3 = load ptr, ptr %arr, align 8, !dbg !211
  %v.i644 = ptrtoint ptr %arr3 to i64, !dbg !211
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !211
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !211
  %elements = load i64, ptr %field, align 8, !dbg !211
  %elements5 = alloca i64, align 8, !dbg !211
  store i64 %elements, ptr %elements5, align 8, !dbg !211
    #dbg_declare(ptr %elements5, !208, !DIExpression(), !212)
  %index6 = load i64, ptr %index, align 8, !dbg !213
  %idx = call i64 @List.__index(i64 %elements, i64 %index6), !dbg !213
  %val = alloca i64, align 8, !dbg !213
  store i64 %idx, ptr %val, align 8, !dbg !213
    #dbg_declare(ptr %val, !209, !DIExpression(), !214)
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !213
  %call8 = call i1 @jv_is_float(ptr %a.ptr7), !dbg !213
  %p.nat9 = zext i1 %call8 to i64, !dbg !213
  %eq10 = icmp eq i64 %p.nat9, 0, !dbg !213
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !213
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !213
  br i1 %cond12, label %then13, label %else14, !dbg !213

then13:                                           ; preds = %merge
  ret double 0.000000e+00, !dbg !215

else14:                                           ; preds = %merge
  br label %merge15, !dbg !215

merge15:                                          ; preds = %else14
  %a.ptr16 = inttoptr i64 %idx to ptr, !dbg !216
  %call17 = call double @jv_as_float(ptr %a.ptr16), !dbg !216
  %p.nat18 = bitcast double %call17 to i64, !dbg !216
  %r.f64 = bitcast i64 %p.nat18 to double, !dbg !216
  ret double %r.f64, !dbg !216
}

define i64 @json_object_get_container_id(ptr %0, ptr %1) !dbg !217 {
entry:
  %obj = alloca ptr, align 8, !dbg !216
  store ptr %0, ptr %obj, align 8, !dbg !216
  %key = alloca ptr, align 8, !dbg !216
  store ptr %1, ptr %key, align 8, !dbg !216
  %obj1 = load ptr, ptr %obj, align 8, !dbg !222
  %v.i64 = ptrtoint ptr %obj1 to i64, !dbg !222
  %key2 = load ptr, ptr %key, align 8, !dbg !222
  %v.i643 = ptrtoint ptr %key2 to i64, !dbg !222
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !222
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !222
  %call = call i64 @json_object_find_index(ptr %a.ptr, ptr %a.ptr4), !dbg !222
  %idx = alloca i64, align 8, !dbg !222
  store i64 %call, ptr %idx, align 8, !dbg !222
    #dbg_declare(ptr %idx, !219, !DIExpression(), !223)
  %lt = icmp slt i64 %call, 0, !dbg !222
  %lt.i64 = zext i1 %lt to i64, !dbg !222
  %cond = trunc i64 %lt.i64 to i1, !dbg !222
  br i1 %cond, label %then, label %else, !dbg !222

then:                                             ; preds = %entry
  ret i64 -1, !dbg !224

else:                                             ; preds = %entry
  br label %merge, !dbg !224

merge:                                            ; preds = %else
  %obj5 = load ptr, ptr %obj, align 8, !dbg !225
  %v.i646 = ptrtoint ptr %obj5 to i64, !dbg !225
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !225
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !225
  %values = load i64, ptr %field, align 8, !dbg !225
  %values7 = alloca i64, align 8, !dbg !225
  store i64 %values, ptr %values7, align 8, !dbg !225
    #dbg_declare(ptr %values7, !220, !DIExpression(), !226)
  %idx8 = call i64 @List.__index(i64 %values, i64 %call), !dbg !227
  %val = alloca i64, align 8, !dbg !227
  store i64 %idx8, ptr %val, align 8, !dbg !227
    #dbg_declare(ptr %val, !221, !DIExpression(), !228)
  %a.ptr9 = inttoptr i64 %idx8 to ptr, !dbg !227
  %call10 = call i1 @jv_is_array(ptr %a.ptr9), !dbg !227
  %p.nat = zext i1 %call10 to i64, !dbg !227
  %eq = icmp eq i64 %p.nat, 0, !dbg !227
  %eq.i64 = zext i1 %eq to i64, !dbg !227
  %cond11 = trunc i64 %eq.i64 to i1, !dbg !227
  br i1 %cond11, label %then12, label %else13, !dbg !227

then12:                                           ; preds = %merge
  %a.ptr15 = inttoptr i64 %idx8 to ptr, !dbg !227
  %call16 = call i1 @jv_is_object(ptr %a.ptr15), !dbg !227
  %p.nat17 = zext i1 %call16 to i64, !dbg !227
  %eq18 = icmp eq i64 %p.nat17, 0, !dbg !227
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !227
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !227
  br i1 %cond20, label %then21, label %else22, !dbg !227

else13:                                           ; preds = %merge
  br label %merge14, !dbg !229

merge14:                                          ; preds = %else13, %merge23
  %ifval = phi i64 [ 0, %merge23 ], [ 0, %else13 ], !dbg !229
  %a.ptr24 = inttoptr i64 %idx8 to ptr, !dbg !230
  %call25 = call i64 @jv_container_id(ptr %a.ptr24), !dbg !230
  ret i64 %call25, !dbg !230

then21:                                           ; preds = %then12
  ret i64 -1, !dbg !229

else22:                                           ; preds = %then12
  br label %merge23, !dbg !229

merge23:                                          ; preds = %else22
  br label %merge14, !dbg !229
}

define i64 @json_array_get_container_id(ptr %0, i64 %1) !dbg !231 {
entry:
  %arr = alloca ptr, align 8, !dbg !230
  store ptr %0, ptr %arr, align 8, !dbg !230
  %index = alloca i64, align 8, !dbg !230
  store i64 %1, ptr %index, align 8, !dbg !230
  %arr1 = load ptr, ptr %arr, align 8, !dbg !230
  %v.i64 = ptrtoint ptr %arr1 to i64, !dbg !230
  %index2 = load i64, ptr %index, align 8, !dbg !230
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !230
  %call = call i1 @json_array_in_bounds(ptr %a.ptr, i64 %index2), !dbg !230
  %p.nat = zext i1 %call to i64, !dbg !230
  %eq = icmp eq i64 %p.nat, 0, !dbg !230
  %eq.i64 = zext i1 %eq to i64, !dbg !230
  %cond = trunc i64 %eq.i64 to i1, !dbg !230
  br i1 %cond, label %then, label %else, !dbg !230

then:                                             ; preds = %entry
  ret i64 -1, !dbg !235

else:                                             ; preds = %entry
  br label %merge, !dbg !235

merge:                                            ; preds = %else
  %arr3 = load ptr, ptr %arr, align 8, !dbg !236
  %v.i644 = ptrtoint ptr %arr3 to i64, !dbg !236
  %s.ptr = inttoptr i64 %v.i644 to ptr, !dbg !236
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !236
  %elements = load i64, ptr %field, align 8, !dbg !236
  %elements5 = alloca i64, align 8, !dbg !236
  store i64 %elements, ptr %elements5, align 8, !dbg !236
    #dbg_declare(ptr %elements5, !233, !DIExpression(), !237)
  %index6 = load i64, ptr %index, align 8, !dbg !238
  %idx = call i64 @List.__index(i64 %elements, i64 %index6), !dbg !238
  %val = alloca i64, align 8, !dbg !238
  store i64 %idx, ptr %val, align 8, !dbg !238
    #dbg_declare(ptr %val, !234, !DIExpression(), !239)
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !238
  %call8 = call i1 @jv_is_array(ptr %a.ptr7), !dbg !238
  %p.nat9 = zext i1 %call8 to i64, !dbg !238
  %eq10 = icmp eq i64 %p.nat9, 0, !dbg !238
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !238
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !238
  br i1 %cond12, label %then13, label %else14, !dbg !238

then13:                                           ; preds = %merge
  %a.ptr16 = inttoptr i64 %idx to ptr, !dbg !238
  %call17 = call i1 @jv_is_object(ptr %a.ptr16), !dbg !238
  %p.nat18 = zext i1 %call17 to i64, !dbg !238
  %eq19 = icmp eq i64 %p.nat18, 0, !dbg !238
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !238
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !238
  br i1 %cond21, label %then22, label %else23, !dbg !238

else14:                                           ; preds = %merge
  br label %merge15, !dbg !240

merge15:                                          ; preds = %else14, %merge24
  %ifval = phi i64 [ 0, %merge24 ], [ 0, %else14 ], !dbg !240
  %a.ptr25 = inttoptr i64 %idx to ptr, !dbg !241
  %call26 = call i64 @jv_container_id(ptr %a.ptr25), !dbg !241
  ret i64 %call26, !dbg !241

then22:                                           ; preds = %then13
  ret i64 -1, !dbg !240

else23:                                           ; preds = %then13
  br label %merge24, !dbg !240

merge24:                                          ; preds = %else23
  br label %merge15, !dbg !240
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
!11 = !DILocation(line: 24, scope: !2)
!12 = !DILocation(line: 25, column: 5, scope: !2)
!13 = !DILocation(line: 25, scope: !2)
!14 = !DILocation(line: 26, column: 5, scope: !2)
!15 = !DILocation(line: 26, scope: !2)
!16 = !DILocation(line: 27, column: 5, scope: !2)
!17 = !DILocation(line: 33, column: 5, scope: !2)
!18 = !DILocation(line: 29, column: 13, scope: !2)
!19 = !DILocation(line: 31, column: 11, scope: !2)
!20 = distinct !DISubprogram(name: "json_array_in_bounds", linkageName: "json_array_in_bounds", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23}
!22 = !DILocalVariable(name: "elements", scope: !20, file: !1, line: 38, type: !7)
!23 = !DILocalVariable(name: "n", scope: !20, file: !1, line: 39, type: !7)
!24 = !DILocation(line: 37, column: 20, scope: !20)
!25 = !DILocation(line: 38, column: 5, scope: !20)
!26 = !DILocation(line: 38, scope: !20)
!27 = !DILocation(line: 39, column: 5, scope: !20)
!28 = !DILocation(line: 39, scope: !20)
!29 = !DILocation(line: 40, column: 21, scope: !20)
!30 = !DILocation(line: 41, column: 5, scope: !20)
!31 = distinct !DISubprogram(name: "json_object_new", linkageName: "json_object_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 45, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "json_object_set", linkageName: "json_object_set", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37, !38, !39, !40, !41}
!35 = !DILocalVariable(name: "idx", scope: !33, file: !1, line: 52, type: !7)
!36 = !DILocalVariable(name: "old_keys", scope: !33, file: !1, line: 59, type: !7)
!37 = !DILocalVariable(name: "old_values", scope: !33, file: !1, line: 60, type: !7)
!38 = !DILocalVariable(name: "n", scope: !33, file: !1, line: 61, type: !7)
!39 = !DILocalVariable(name: "new_keys", scope: !33, file: !1, line: 62, type: !7)
!40 = !DILocalVariable(name: "new_values", scope: !33, file: !1, line: 63, type: !7)
!41 = !DILocalVariable(name: "i", scope: !33, file: !1, line: 64, type: !7)
!42 = !DILocation(line: 52, column: 5, scope: !33)
!43 = !DILocation(line: 52, scope: !33)
!44 = !DILocation(line: 56, column: 9, scope: !33)
!45 = !DILocation(line: 59, column: 5, scope: !33)
!46 = !DILocation(line: 59, scope: !33)
!47 = !DILocation(line: 60, column: 5, scope: !33)
!48 = !DILocation(line: 60, scope: !33)
!49 = !DILocation(line: 61, column: 5, scope: !33)
!50 = !DILocation(line: 61, scope: !33)
!51 = !DILocation(line: 62, column: 5, scope: !33)
!52 = !DILocation(line: 62, scope: !33)
!53 = !DILocation(line: 63, column: 5, scope: !33)
!54 = !DILocation(line: 63, scope: !33)
!55 = !DILocation(line: 64, column: 5, scope: !33)
!56 = !DILocation(line: 64, scope: !33)
!57 = !DILocation(line: 65, column: 5, scope: !33)
!58 = !DILocation(line: 75, column: 14, scope: !33)
!59 = !DILocation(line: 76, column: 16, scope: !33)
!60 = !DILocation(line: 73, column: 11, scope: !33)
!61 = distinct !DISubprogram(name: "json_object_get_kind", linkageName: "json_object_get_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !62)
!62 = !{!63, !64, !65}
!63 = !DILocalVariable(name: "idx", scope: !61, file: !1, line: 80, type: !7)
!64 = !DILocalVariable(name: "values", scope: !61, file: !1, line: 82, type: !7)
!65 = !DILocalVariable(name: "val", scope: !61, file: !1, line: 83, type: !7)
!66 = !DILocation(line: 80, column: 5, scope: !61)
!67 = !DILocation(line: 80, scope: !61)
!68 = !DILocation(line: 81, column: 18, scope: !61)
!69 = !DILocation(line: 82, column: 5, scope: !61)
!70 = !DILocation(line: 82, scope: !61)
!71 = !DILocation(line: 83, column: 5, scope: !61)
!72 = !DILocation(line: 83, scope: !61)
!73 = !DILocation(line: 84, column: 5, scope: !61)
!74 = distinct !DISubprogram(name: "json_object_get_string", linkageName: "json_object_get_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78}
!76 = !DILocalVariable(name: "idx", scope: !74, file: !1, line: 88, type: !7)
!77 = !DILocalVariable(name: "values", scope: !74, file: !1, line: 90, type: !7)
!78 = !DILocalVariable(name: "val", scope: !74, file: !1, line: 91, type: !7)
!79 = !DILocation(line: 88, column: 5, scope: !74)
!80 = !DILocation(line: 88, scope: !74)
!81 = !DILocation(line: 89, column: 18, scope: !74)
!82 = !DILocation(line: 90, column: 5, scope: !74)
!83 = !DILocation(line: 90, scope: !74)
!84 = !DILocation(line: 91, column: 5, scope: !74)
!85 = !DILocation(line: 91, scope: !74)
!86 = !DILocation(line: 92, column: 38, scope: !74)
!87 = !DILocation(line: 93, column: 5, scope: !74)
!88 = distinct !DISubprogram(name: "json_object_get_int", linkageName: "json_object_get_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92}
!90 = !DILocalVariable(name: "idx", scope: !88, file: !1, line: 97, type: !7)
!91 = !DILocalVariable(name: "values", scope: !88, file: !1, line: 99, type: !7)
!92 = !DILocalVariable(name: "val", scope: !88, file: !1, line: 100, type: !7)
!93 = !DILocation(line: 97, column: 5, scope: !88)
!94 = !DILocation(line: 97, scope: !88)
!95 = !DILocation(line: 98, column: 18, scope: !88)
!96 = !DILocation(line: 99, column: 5, scope: !88)
!97 = !DILocation(line: 99, scope: !88)
!98 = !DILocation(line: 100, column: 5, scope: !88)
!99 = !DILocation(line: 100, scope: !88)
!100 = !DILocation(line: 101, column: 35, scope: !88)
!101 = !DILocation(line: 102, column: 5, scope: !88)
!102 = distinct !DISubprogram(name: "json_object_get_bool", linkageName: "json_object_get_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104, !105, !106}
!104 = !DILocalVariable(name: "idx", scope: !102, file: !1, line: 106, type: !7)
!105 = !DILocalVariable(name: "values", scope: !102, file: !1, line: 108, type: !7)
!106 = !DILocalVariable(name: "val", scope: !102, file: !1, line: 109, type: !7)
!107 = !DILocation(line: 106, column: 5, scope: !102)
!108 = !DILocation(line: 106, scope: !102)
!109 = !DILocation(line: 107, column: 18, scope: !102)
!110 = !DILocation(line: 108, column: 5, scope: !102)
!111 = !DILocation(line: 108, scope: !102)
!112 = !DILocation(line: 109, column: 5, scope: !102)
!113 = !DILocation(line: 109, scope: !102)
!114 = !DILocation(line: 110, column: 36, scope: !102)
!115 = !DILocation(line: 111, column: 5, scope: !102)
!116 = distinct !DISubprogram(name: "json_object_has", linkageName: "json_object_has", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118}
!118 = !DILocalVariable(name: "idx", scope: !116, file: !1, line: 115, type: !7)
!119 = !DILocation(line: 115, column: 5, scope: !116)
!120 = !DILocation(line: 115, scope: !116)
!121 = !DILocation(line: 116, column: 19, scope: !116)
!122 = !DILocation(line: 117, column: 5, scope: !116)
!123 = distinct !DISubprogram(name: "json_object_len", linkageName: "json_object_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125}
!125 = !DILocalVariable(name: "keys", scope: !123, file: !1, line: 121, type: !7)
!126 = !DILocation(line: 121, column: 5, scope: !123)
!127 = !DILocation(line: 121, scope: !123)
!128 = !DILocation(line: 122, column: 5, scope: !123)
!129 = distinct !DISubprogram(name: "json_object_key_at", linkageName: "json_object_key_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131, !132}
!131 = !DILocalVariable(name: "keys", scope: !129, file: !1, line: 127, type: !7)
!132 = !DILocalVariable(name: "n", scope: !129, file: !1, line: 128, type: !7)
!133 = !DILocation(line: 126, column: 20, scope: !129)
!134 = !DILocation(line: 127, column: 5, scope: !129)
!135 = !DILocation(line: 127, scope: !129)
!136 = !DILocation(line: 128, column: 5, scope: !129)
!137 = !DILocation(line: 128, scope: !129)
!138 = !DILocation(line: 129, column: 21, scope: !129)
!139 = !DILocation(line: 130, column: 5, scope: !129)
!140 = distinct !DISubprogram(name: "json_array_new", linkageName: "json_array_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 134, column: 5, scope: !140)
!142 = distinct !DISubprogram(name: "json_array_push", linkageName: "json_array_push", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = distinct !DISubprogram(name: "json_array_len", linkageName: "json_array_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145}
!145 = !DILocalVariable(name: "elements", scope: !143, file: !1, line: 144, type: !7)
!146 = !DILocation(line: 144, column: 5, scope: !143)
!147 = !DILocation(line: 144, scope: !143)
!148 = !DILocation(line: 145, column: 5, scope: !143)
!149 = distinct !DISubprogram(name: "json_array_get_kind", linkageName: "json_array_get_kind", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151, !152}
!151 = !DILocalVariable(name: "elements", scope: !149, file: !1, line: 150, type: !7)
!152 = !DILocalVariable(name: "val", scope: !149, file: !1, line: 151, type: !7)
!153 = !DILocation(line: 149, column: 52, scope: !149)
!154 = !DILocation(line: 150, column: 5, scope: !149)
!155 = !DILocation(line: 150, scope: !149)
!156 = !DILocation(line: 151, column: 5, scope: !149)
!157 = !DILocation(line: 151, scope: !149)
!158 = !DILocation(line: 152, column: 5, scope: !149)
!159 = distinct !DISubprogram(name: "json_array_get_string", linkageName: "json_array_get_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162}
!161 = !DILocalVariable(name: "elements", scope: !159, file: !1, line: 157, type: !7)
!162 = !DILocalVariable(name: "val", scope: !159, file: !1, line: 158, type: !7)
!163 = !DILocation(line: 156, column: 52, scope: !159)
!164 = !DILocation(line: 157, column: 5, scope: !159)
!165 = !DILocation(line: 157, scope: !159)
!166 = !DILocation(line: 158, column: 5, scope: !159)
!167 = !DILocation(line: 158, scope: !159)
!168 = !DILocation(line: 159, column: 38, scope: !159)
!169 = !DILocation(line: 160, column: 5, scope: !159)
!170 = distinct !DISubprogram(name: "json_array_get_int", linkageName: "json_array_get_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172, !173}
!172 = !DILocalVariable(name: "elements", scope: !170, file: !1, line: 165, type: !7)
!173 = !DILocalVariable(name: "val", scope: !170, file: !1, line: 166, type: !7)
!174 = !DILocation(line: 164, column: 52, scope: !170)
!175 = !DILocation(line: 165, column: 5, scope: !170)
!176 = !DILocation(line: 165, scope: !170)
!177 = !DILocation(line: 166, column: 5, scope: !170)
!178 = !DILocation(line: 166, scope: !170)
!179 = !DILocation(line: 167, column: 35, scope: !170)
!180 = !DILocation(line: 168, column: 5, scope: !170)
!181 = distinct !DISubprogram(name: "json_object_get_float", linkageName: "json_object_get_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184, !185}
!183 = !DILocalVariable(name: "idx", scope: !181, file: !1, line: 172, type: !7)
!184 = !DILocalVariable(name: "values", scope: !181, file: !1, line: 174, type: !7)
!185 = !DILocalVariable(name: "val", scope: !181, file: !1, line: 175, type: !7)
!186 = !DILocation(line: 172, column: 5, scope: !181)
!187 = !DILocation(line: 172, scope: !181)
!188 = !DILocation(line: 173, column: 18, scope: !181)
!189 = !DILocation(line: 174, column: 5, scope: !181)
!190 = !DILocation(line: 174, scope: !181)
!191 = !DILocation(line: 175, column: 5, scope: !181)
!192 = !DILocation(line: 175, scope: !181)
!193 = !DILocation(line: 176, column: 37, scope: !181)
!194 = !DILocation(line: 177, column: 5, scope: !181)
!195 = distinct !DISubprogram(name: "json_array_get_bool", linkageName: "json_array_get_bool", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198}
!197 = !DILocalVariable(name: "elements", scope: !195, file: !1, line: 182, type: !7)
!198 = !DILocalVariable(name: "val", scope: !195, file: !1, line: 183, type: !7)
!199 = !DILocation(line: 181, column: 52, scope: !195)
!200 = !DILocation(line: 182, column: 5, scope: !195)
!201 = !DILocation(line: 182, scope: !195)
!202 = !DILocation(line: 183, column: 5, scope: !195)
!203 = !DILocation(line: 183, scope: !195)
!204 = !DILocation(line: 184, column: 36, scope: !195)
!205 = !DILocation(line: 185, column: 5, scope: !195)
!206 = distinct !DISubprogram(name: "json_array_get_float", linkageName: "json_array_get_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !207)
!207 = !{!208, !209}
!208 = !DILocalVariable(name: "elements", scope: !206, file: !1, line: 190, type: !7)
!209 = !DILocalVariable(name: "val", scope: !206, file: !1, line: 191, type: !7)
!210 = !DILocation(line: 189, column: 52, scope: !206)
!211 = !DILocation(line: 190, column: 5, scope: !206)
!212 = !DILocation(line: 190, scope: !206)
!213 = !DILocation(line: 191, column: 5, scope: !206)
!214 = !DILocation(line: 191, scope: !206)
!215 = !DILocation(line: 192, column: 37, scope: !206)
!216 = !DILocation(line: 193, column: 5, scope: !206)
!217 = distinct !DISubprogram(name: "json_object_get_container_id", linkageName: "json_object_get_container_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219, !220, !221}
!219 = !DILocalVariable(name: "idx", scope: !217, file: !1, line: 198, type: !7)
!220 = !DILocalVariable(name: "values", scope: !217, file: !1, line: 200, type: !7)
!221 = !DILocalVariable(name: "val", scope: !217, file: !1, line: 201, type: !7)
!222 = !DILocation(line: 198, column: 5, scope: !217)
!223 = !DILocation(line: 198, scope: !217)
!224 = !DILocation(line: 199, column: 18, scope: !217)
!225 = !DILocation(line: 200, column: 5, scope: !217)
!226 = !DILocation(line: 200, scope: !217)
!227 = !DILocation(line: 201, column: 5, scope: !217)
!228 = !DILocation(line: 201, scope: !217)
!229 = !DILocation(line: 203, column: 42, scope: !217)
!230 = !DILocation(line: 205, column: 5, scope: !217)
!231 = distinct !DISubprogram(name: "json_array_get_container_id", linkageName: "json_array_get_container_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !232)
!232 = !{!233, !234}
!233 = !DILocalVariable(name: "elements", scope: !231, file: !1, line: 210, type: !7)
!234 = !DILocalVariable(name: "val", scope: !231, file: !1, line: 211, type: !7)
!235 = !DILocation(line: 209, column: 52, scope: !231)
!236 = !DILocation(line: 210, column: 5, scope: !231)
!237 = !DILocation(line: 210, scope: !231)
!238 = !DILocation(line: 211, column: 5, scope: !231)
!239 = !DILocation(line: 211, scope: !231)
!240 = !DILocation(line: 213, column: 42, scope: !231)
!241 = !DILocation(line: 215, column: 5, scope: !231)
