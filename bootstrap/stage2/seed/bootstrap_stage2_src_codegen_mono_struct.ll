; ModuleID = 'bootstrap/stage2/src/codegen/mono_struct.vl'
source_filename = "bootstrap/stage2/src/codegen/mono_struct.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"__\00" }>
@.vstr.3 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @str_eq(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @vela_make_struct_type_i64(i64, i64)

define i64 @MonoStructRegistry.__field_get_base_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %base_names = load i64, ptr %f.ptr, align 8
  ret i64 %base_names
}

define i64 @MonoStructRegistry.__field_set_base_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoStructRegistry.__field_get_type_args_joined(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %type_args_joined = load i64, ptr %f.ptr, align 8
  ret i64 %type_args_joined
}

define i64 @MonoStructRegistry.__field_set_type_args_joined(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoStructRegistry.__field_get_mangled_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %mangled_names = load i64, ptr %f.ptr, align 8
  ret i64 %mangled_names
}

define i64 @MonoStructRegistry.__field_set_mangled_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoStructRegistry.__field_get_field_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %field_counts = load i64, ptr %f.ptr, align 8
  ret i64 %field_counts
}

define i64 @MonoStructRegistry.__field_set_field_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoStructRegistry.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @MonoStructRegistry.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @mono_struct_registry_new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %call1 = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call1, ptr %field2, align 8, !dbg !5
  %call3 = call i64 @List.new(), !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %call3, ptr %field4, align 8, !dbg !5
  %call5 = call i64 @List.new(), !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %call5, ptr %field6, align 8, !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 0, ptr %field7, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define internal i64 @mono_struct_join_args(i64 %0) !dbg !6 {
entry:
  %type_args = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %type_args, align 8, !dbg !5
  %type_args1 = load i64, ptr %type_args, align 8, !dbg !12, !tbaa !13
  %tlen = call i64 @__typed_list_len(i64 %type_args1), !dbg !12
  %len = alloca i64, align 8, !dbg !12
  store i64 %tlen, ptr %len, align 8, !dbg !12
    #dbg_declare(ptr %len, !8, !DIExpression(), !17)
  %eq = icmp eq i64 %tlen, 0, !dbg !12
  %eq.i64 = zext i1 %eq to i64, !dbg !12
  %cond = trunc i64 %eq.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !19
  %type_args2 = load i64, ptr %type_args, align 8, !dbg !19, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %type_args2, i64 0), !dbg !19
  store i64 %tget, ptr %result, align 8, !dbg !19, !tbaa !13
    #dbg_declare(ptr %result, !10, !DIExpression(), !20)
  %i = alloca i64, align 8, !dbg !21
  store i64 1, ptr %i, align 8, !dbg !21, !tbaa !13
    #dbg_declare(ptr %i, !11, !DIExpression(), !22)
  br label %while.cond, !dbg !23

while.cond:                                       ; preds = %while.body, %merge
  %i3 = load i64, ptr %i, align 8, !dbg !23, !tbaa !13
  %lt = icmp slt i64 %i3, %tlen, !dbg !23
  %lt.i64 = zext i1 %lt to i64, !dbg !23
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !23
  br i1 %cond4, label %while.body, label %while.end, !dbg !23

while.body:                                       ; preds = %while.cond
  %result5 = load i64, ptr %result, align 8, !dbg !24, !tbaa !13
  %call = call i64 @__vela_string_concat(i64 %result5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !24
  store i64 %call, ptr %result, align 8, !dbg !24, !tbaa !13
  %result6 = load i64, ptr %result, align 8, !dbg !25, !tbaa !13
  %type_args7 = load i64, ptr %type_args, align 8, !dbg !25, !tbaa !13
  %i8 = load i64, ptr %i, align 8, !dbg !25, !tbaa !13
  %tget9 = call i64 @__typed_list_get_8(i64 %type_args7, i64 %i8), !dbg !25
  %call10 = call i64 @__vela_string_concat(i64 %result6, i64 %tget9), !dbg !25
  store i64 %call10, ptr %result, align 8, !dbg !25, !tbaa !13
  %i11 = load i64, ptr %i, align 8, !dbg !26, !tbaa !13
  %add = add i64 %i11, 1, !dbg !26
  store i64 %add, ptr %i, align 8, !dbg !26, !tbaa !13
  br label %while.cond, !dbg !26

while.end:                                        ; preds = %while.cond
  %result12 = load i64, ptr %result, align 8, !dbg !27, !tbaa !13
  ret i64 %result12, !dbg !27
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @mono_struct_build_mangled(i64 %0, i64 %1) !dbg !28 {
entry:
  %base_name = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %base_name, align 8, !dbg !27
  %type_args = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %type_args, align 8, !dbg !27
  %type_args1 = load i64, ptr %type_args, align 8, !dbg !33, !tbaa !13
  %tlen = call i64 @__typed_list_len(i64 %type_args1), !dbg !33
  %len = alloca i64, align 8, !dbg !33
  store i64 %tlen, ptr %len, align 8, !dbg !33
    #dbg_declare(ptr %len, !30, !DIExpression(), !34)
  %eq = icmp eq i64 %tlen, 0, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %cond = trunc i64 %eq.i64 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  %base_name2 = load i64, ptr %base_name, align 8, !dbg !35, !tbaa !13
  ret i64 %base_name2, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !35

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !36
  %base_name3 = load i64, ptr %base_name, align 8, !dbg !36, !tbaa !13
  %call = call i64 @__vela_string_concat(i64 %base_name3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !36
  store i64 %call, ptr %result, align 8, !dbg !36, !tbaa !13
    #dbg_declare(ptr %result, !31, !DIExpression(), !37)
  %result4 = load i64, ptr %result, align 8, !dbg !38, !tbaa !13
  %type_args5 = load i64, ptr %type_args, align 8, !dbg !38, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %type_args5, i64 0), !dbg !38
  %call6 = call i64 @__vela_string_concat(i64 %result4, i64 %tget), !dbg !38
  store i64 %call6, ptr %result, align 8, !dbg !38, !tbaa !13
  %i = alloca i64, align 8, !dbg !39
  store i64 1, ptr %i, align 8, !dbg !39, !tbaa !13
    #dbg_declare(ptr %i, !32, !DIExpression(), !40)
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %while.body, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !41, !tbaa !13
  %lt = icmp slt i64 %i7, %tlen, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond8, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %result9 = load i64, ptr %result, align 8, !dbg !42, !tbaa !13
  %call10 = call i64 @__vela_string_concat(i64 %result9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !42
  store i64 %call10, ptr %result, align 8, !dbg !42, !tbaa !13
  %result11 = load i64, ptr %result, align 8, !dbg !43, !tbaa !13
  %type_args12 = load i64, ptr %type_args, align 8, !dbg !43, !tbaa !13
  %i13 = load i64, ptr %i, align 8, !dbg !43, !tbaa !13
  %tget14 = call i64 @__typed_list_get_8(i64 %type_args12, i64 %i13), !dbg !43
  %call15 = call i64 @__vela_string_concat(i64 %result11, i64 %tget14), !dbg !43
  store i64 %call15, ptr %result, align 8, !dbg !43, !tbaa !13
  %i16 = load i64, ptr %i, align 8, !dbg !44, !tbaa !13
  %add = add i64 %i16, 1, !dbg !44
  store i64 %add, ptr %i, align 8, !dbg !44, !tbaa !13
  br label %while.cond, !dbg !44

while.end:                                        ; preds = %while.cond
  %result17 = load i64, ptr %result, align 8, !dbg !45, !tbaa !13
  ret i64 %result17, !dbg !45
}

define i64 @mono_struct_register(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !46 {
entry:
  %reg = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %reg, align 8, !dbg !45
  %base_name = alloca i64, align 8, !dbg !45
  store i64 %1, ptr %base_name, align 8, !dbg !45
  %type_args = alloca i64, align 8, !dbg !45
  store i64 %2, ptr %type_args, align 8, !dbg !45
  %field_count = alloca i64, align 8, !dbg !45
  store i64 %3, ptr %field_count, align 8, !dbg !45
  %type_args1 = load i64, ptr %type_args, align 8, !dbg !53, !tbaa !13
  %tlen = call i64 @__typed_list_len(i64 %type_args1), !dbg !53
  %args_len = alloca i64, align 8, !dbg !53
  store i64 %tlen, ptr %args_len, align 8, !dbg !53
    #dbg_declare(ptr %args_len, !48, !DIExpression(), !54)
  %eq = icmp eq i64 %tlen, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  %base_name2 = load i64, ptr %base_name, align 8, !dbg !55, !tbaa !13
  ret i64 %base_name2, !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %type_args3 = load i64, ptr %type_args, align 8, !dbg !56, !tbaa !13
  %call = call i64 @mono_struct_join_args(i64 %type_args3), !dbg !56
  %joined = alloca i64, align 8, !dbg !56
  store i64 %call, ptr %joined, align 8, !dbg !56
    #dbg_declare(ptr %joined, !49, !DIExpression(), !57)
  %base_name4 = load i64, ptr %base_name, align 8, !dbg !58, !tbaa !13
  %type_args5 = load i64, ptr %type_args, align 8, !dbg !58, !tbaa !13
  %call6 = call i64 @mono_struct_build_mangled(i64 %base_name4, i64 %type_args5), !dbg !58
  %mangled = alloca i64, align 8, !dbg !58
  store i64 %call6, ptr %mangled, align 8, !dbg !58
    #dbg_declare(ptr %mangled, !50, !DIExpression(), !59)
  %reg7 = load i64, ptr %reg, align 8, !dbg !60, !tbaa !13
  %s.ptr = inttoptr i64 %reg7 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !60
  %count = load i64, ptr %field, align 8, !dbg !60
  %cnt = alloca i64, align 8, !dbg !60
  store i64 %count, ptr %cnt, align 8, !dbg !60
    #dbg_declare(ptr %cnt, !51, !DIExpression(), !61)
  %i = alloca i64, align 8, !dbg !62
  store i64 0, ptr %i, align 8, !dbg !62, !tbaa !13
    #dbg_declare(ptr %i, !52, !DIExpression(), !63)
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %merge19, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !64, !tbaa !13
  %lt = icmp slt i64 %i8, %count, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond9, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  %reg10 = load i64, ptr %reg, align 8, !dbg !64, !tbaa !13
  %s.ptr11 = inttoptr i64 %reg10 to ptr, !dbg !64
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !64
  %base_names = load i64, ptr %field12, align 8, !dbg !64
  %i13 = load i64, ptr %i, align 8, !dbg !64, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %base_names, i64 %i13), !dbg !64
  %base_name14 = load i64, ptr %base_name, align 8, !dbg !64, !tbaa !13
  %call15 = call i64 @str_eq(i64 %tget, i64 %base_name14), !dbg !64
  %cond16 = trunc i64 %call15 to i1, !dbg !64
  br i1 %cond16, label %then17, label %else18, !dbg !64

while.end:                                        ; preds = %while.cond
  %reg36 = load i64, ptr %reg, align 8, !dbg !65, !tbaa !13
  %s.ptr37 = inttoptr i64 %reg36 to ptr, !dbg !65
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !65
  %base_names39 = load i64, ptr %field38, align 8, !dbg !65
  %base_name40 = load i64, ptr %base_name, align 8, !dbg !65, !tbaa !13
  %call41 = call i64 @List.push(i64 %base_names39, i64 %base_name40), !dbg !65
  %reg42 = load i64, ptr %reg, align 8, !dbg !65, !tbaa !13
  %s.ptr43 = inttoptr i64 %reg42 to ptr, !dbg !65
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !65
  %type_args_joined45 = load i64, ptr %field44, align 8, !dbg !65
  %call46 = call i64 @List.push(i64 %type_args_joined45, i64 %call), !dbg !65
  %reg47 = load i64, ptr %reg, align 8, !dbg !65, !tbaa !13
  %s.ptr48 = inttoptr i64 %reg47 to ptr, !dbg !65
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !65
  %mangled_names50 = load i64, ptr %field49, align 8, !dbg !65
  %call51 = call i64 @List.push(i64 %mangled_names50, i64 %call6), !dbg !65
  %reg52 = load i64, ptr %reg, align 8, !dbg !65, !tbaa !13
  %s.ptr53 = inttoptr i64 %reg52 to ptr, !dbg !65
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 3, !dbg !65
  %field_counts = load i64, ptr %field54, align 8, !dbg !65
  %field_count55 = load i64, ptr %field_count, align 8, !dbg !65, !tbaa !13
  %call56 = call i64 @List.push(i64 %field_counts, i64 %field_count55), !dbg !65
  %reg57 = load i64, ptr %reg, align 8, !dbg !66, !tbaa !13
  %s.ptr58 = inttoptr i64 %reg57 to ptr, !dbg !66
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 4, !dbg !66
  %count60 = load i64, ptr %field59, align 8, !dbg !66
  %add61 = add i64 %count60, 1, !dbg !66
  %reg62 = load i64, ptr %reg, align 8, !dbg !66, !tbaa !13
  %s.ptr63 = inttoptr i64 %reg62 to ptr, !dbg !66
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 4, !dbg !66
  store i64 %add61, ptr %field64, align 8, !dbg !66
  ret i64 %call6, !dbg !67

then17:                                           ; preds = %while.body
  %reg20 = load i64, ptr %reg, align 8, !dbg !64, !tbaa !13
  %s.ptr21 = inttoptr i64 %reg20 to ptr, !dbg !64
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !64
  %type_args_joined = load i64, ptr %field22, align 8, !dbg !64
  %i23 = load i64, ptr %i, align 8, !dbg !64, !tbaa !13
  %tget24 = call i64 @__typed_list_get_8(i64 %type_args_joined, i64 %i23), !dbg !64
  %call25 = call i64 @str_eq(i64 %tget24, i64 %call), !dbg !64
  %cond26 = trunc i64 %call25 to i1, !dbg !64
  br i1 %cond26, label %then27, label %else28, !dbg !64

else18:                                           ; preds = %while.body
  br label %merge19, !dbg !68

merge19:                                          ; preds = %else18, %merge29
  %ifval = phi i64 [ 0, %merge29 ], [ 0, %else18 ], !dbg !68
  %i35 = load i64, ptr %i, align 8, !dbg !65, !tbaa !13
  %add = add i64 %i35, 1, !dbg !65
  store i64 %add, ptr %i, align 8, !dbg !65, !tbaa !13
  br label %while.cond, !dbg !65

then27:                                           ; preds = %then17
  %reg30 = load i64, ptr %reg, align 8, !dbg !68, !tbaa !13
  %s.ptr31 = inttoptr i64 %reg30 to ptr, !dbg !68
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !68
  %mangled_names = load i64, ptr %field32, align 8, !dbg !68
  %i33 = load i64, ptr %i, align 8, !dbg !68, !tbaa !13
  %tget34 = call i64 @__typed_list_get_8(i64 %mangled_names, i64 %i33), !dbg !68
  ret i64 %tget34, !dbg !68

else28:                                           ; preds = %then17
  br label %merge29, !dbg !68

merge29:                                          ; preds = %else28
  br label %merge19, !dbg !68
}

declare i64 @List.push(i64, i64)

define i64 @mono_struct_get_count(i64 %0) !dbg !69 {
entry:
  %reg = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %reg, align 8, !dbg !67
  %reg1 = load i64, ptr %reg, align 8, !dbg !70, !tbaa !13
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !70
  %count = load i64, ptr %field, align 8, !dbg !70
  ret i64 %count, !dbg !70
}

define i64 @mono_struct_get_base(i64 %0, i64 %1) !dbg !71 {
entry:
  %reg = alloca i64, align 8, !dbg !70
  store i64 %0, ptr %reg, align 8, !dbg !70
  %idx = alloca i64, align 8, !dbg !70
  store i64 %1, ptr %idx, align 8, !dbg !70
  %reg1 = load i64, ptr %reg, align 8, !dbg !72, !tbaa !13
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !72
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !72
  %base_names = load i64, ptr %field, align 8, !dbg !72
  %idx2 = load i64, ptr %idx, align 8, !dbg !72, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %base_names, i64 %idx2), !dbg !72
  ret i64 %tget, !dbg !72
}

define i64 @mono_struct_get_mangled(i64 %0, i64 %1) !dbg !73 {
entry:
  %reg = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %reg, align 8, !dbg !72
  %idx = alloca i64, align 8, !dbg !72
  store i64 %1, ptr %idx, align 8, !dbg !72
  %reg1 = load i64, ptr %reg, align 8, !dbg !74, !tbaa !13
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !74
  %mangled_names = load i64, ptr %field, align 8, !dbg !74
  %idx2 = load i64, ptr %idx, align 8, !dbg !74, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %mangled_names, i64 %idx2), !dbg !74
  ret i64 %tget, !dbg !74
}

define i64 @mono_struct_get_field_count(i64 %0, i64 %1) !dbg !75 {
entry:
  %reg = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %reg, align 8, !dbg !74
  %idx = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %idx, align 8, !dbg !74
  %reg1 = load i64, ptr %reg, align 8, !dbg !76, !tbaa !13
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !76
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !76
  %field_counts = load i64, ptr %field, align 8, !dbg !76
  %idx2 = load i64, ptr %idx, align 8, !dbg !76, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %field_counts, i64 %idx2), !dbg !76
  ret i64 %tget, !dbg !76
}

define i64 @mono_struct_get_type_args(i64 %0, i64 %1) !dbg !77 {
entry:
  %reg = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %reg, align 8, !dbg !76
  %idx = alloca i64, align 8, !dbg !76
  store i64 %1, ptr %idx, align 8, !dbg !76
  %reg1 = load i64, ptr %reg, align 8, !dbg !78, !tbaa !13
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !78
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !78
  %type_args_joined = load i64, ptr %field, align 8, !dbg !78
  %idx2 = load i64, ptr %idx, align 8, !dbg !78, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %type_args_joined, i64 %idx2), !dbg !78
  ret i64 %tget, !dbg !78
}

define i64 @mono_struct_lookup(i64 %0, i64 %1, i64 %2) !dbg !79 {
entry:
  %reg = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %reg, align 8, !dbg !78
  %base_name = alloca i64, align 8, !dbg !78
  store i64 %1, ptr %base_name, align 8, !dbg !78
  %type_args = alloca i64, align 8, !dbg !78
  store i64 %2, ptr %type_args, align 8, !dbg !78
  %type_args1 = load i64, ptr %type_args, align 8, !dbg !84, !tbaa !13
  %call = call i64 @mono_struct_join_args(i64 %type_args1), !dbg !84
  %joined = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %joined, align 8, !dbg !84
    #dbg_declare(ptr %joined, !81, !DIExpression(), !85)
  %reg2 = load i64, ptr %reg, align 8, !dbg !86, !tbaa !13
  %s.ptr = inttoptr i64 %reg2 to ptr, !dbg !86
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !86
  %count = load i64, ptr %field, align 8, !dbg !86
  %cnt = alloca i64, align 8, !dbg !86
  store i64 %count, ptr %cnt, align 8, !dbg !86
    #dbg_declare(ptr %cnt, !82, !DIExpression(), !87)
  %i = alloca i64, align 8, !dbg !88
  store i64 0, ptr %i, align 8, !dbg !88, !tbaa !13
    #dbg_declare(ptr %i, !83, !DIExpression(), !89)
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !90, !tbaa !13
  %lt = icmp slt i64 %i3, %count, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %reg4 = load i64, ptr %reg, align 8, !dbg !90, !tbaa !13
  %s.ptr5 = inttoptr i64 %reg4 to ptr, !dbg !90
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !90
  %base_names = load i64, ptr %field6, align 8, !dbg !90
  %i7 = load i64, ptr %i, align 8, !dbg !90, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %base_names, i64 %i7), !dbg !90
  %base_name8 = load i64, ptr %base_name, align 8, !dbg !90, !tbaa !13
  %call9 = call i64 @str_eq(i64 %tget, i64 %base_name8), !dbg !90
  %cond10 = trunc i64 %call9 to i1, !dbg !90
  br i1 %cond10, label %then, label %else, !dbg !90

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !91

then:                                             ; preds = %while.body
  %reg11 = load i64, ptr %reg, align 8, !dbg !90, !tbaa !13
  %s.ptr12 = inttoptr i64 %reg11 to ptr, !dbg !90
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !90
  %type_args_joined = load i64, ptr %field13, align 8, !dbg !90
  %i14 = load i64, ptr %i, align 8, !dbg !90, !tbaa !13
  %tget15 = call i64 @__typed_list_get_8(i64 %type_args_joined, i64 %i14), !dbg !90
  %call16 = call i64 @str_eq(i64 %tget15, i64 %call), !dbg !90
  %cond17 = trunc i64 %call16 to i1, !dbg !90
  br i1 %cond17, label %then18, label %else19, !dbg !90

else:                                             ; preds = %while.body
  br label %merge, !dbg !92

merge:                                            ; preds = %else, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else ], !dbg !92
  %i26 = load i64, ptr %i, align 8, !dbg !93, !tbaa !13
  %add = add i64 %i26, 1, !dbg !93
  store i64 %add, ptr %i, align 8, !dbg !93, !tbaa !13
  br label %while.cond, !dbg !93

then18:                                           ; preds = %then
  %reg21 = load i64, ptr %reg, align 8, !dbg !92, !tbaa !13
  %s.ptr22 = inttoptr i64 %reg21 to ptr, !dbg !92
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !92
  %mangled_names = load i64, ptr %field23, align 8, !dbg !92
  %i24 = load i64, ptr %i, align 8, !dbg !92, !tbaa !13
  %tget25 = call i64 @__typed_list_get_8(i64 %mangled_names, i64 %i24), !dbg !92
  ret i64 %tget25, !dbg !92

else19:                                           ; preds = %then
  br label %merge20, !dbg !92

merge20:                                          ; preds = %else19
  br label %merge, !dbg !92
}

define i64 @mono_struct_needs_emit(i64 %0, i64 %1) !dbg !94 {
entry:
  %reg = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %reg, align 8, !dbg !91
  %base_name = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %base_name, align 8, !dbg !91
  %reg1 = load i64, ptr %reg, align 8, !dbg !98, !tbaa !13
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !98
  %count = load i64, ptr %field, align 8, !dbg !98
  %cnt = alloca i64, align 8, !dbg !98
  store i64 %count, ptr %cnt, align 8, !dbg !98
    #dbg_declare(ptr %cnt, !96, !DIExpression(), !99)
  %i = alloca i64, align 8, !dbg !100
  store i64 0, ptr %i, align 8, !dbg !100, !tbaa !13
    #dbg_declare(ptr %i, !97, !DIExpression(), !101)
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !102, !tbaa !13
  %lt = icmp slt i64 %i2, %count, !dbg !102
  %lt.i64 = zext i1 %lt to i64, !dbg !102
  %cond = trunc i64 %lt.i64 to i1, !dbg !102
  br i1 %cond, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !102, !tbaa !13
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !102
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !102
  %base_names = load i64, ptr %field5, align 8, !dbg !102
  %i6 = load i64, ptr %i, align 8, !dbg !102, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %base_names, i64 %i6), !dbg !102
  %base_name7 = load i64, ptr %base_name, align 8, !dbg !102, !tbaa !13
  %call = call i64 @str_eq(i64 %tget, i64 %base_name7), !dbg !102
  %cond8 = trunc i64 %call to i1, !dbg !102
  br i1 %cond8, label %then, label %else, !dbg !102

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !103

then:                                             ; preds = %while.body
  ret i64 1, !dbg !104

else:                                             ; preds = %while.body
  br label %merge, !dbg !104

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !105, !tbaa !13
  %add = add i64 %i9, 1, !dbg !105
  store i64 %add, ptr %i, align 8, !dbg !105, !tbaa !13
  br label %while.cond, !dbg !105
}

define i64 @mono_struct_emit_type(i64 %0, i64 %1) !dbg !106 {
entry:
  %llvm_ctx = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %llvm_ctx, align 8, !dbg !103
  %field_count = alloca i64, align 8, !dbg !103
  store i64 %1, ptr %field_count, align 8, !dbg !103
  %llvm_ctx1 = load i64, ptr %llvm_ctx, align 8, !dbg !103, !tbaa !13
  %eq = icmp eq i64 %llvm_ctx1, 0, !dbg !103
  %eq.i64 = zext i1 %eq to i64, !dbg !103
  %cond = trunc i64 %eq.i64 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

then:                                             ; preds = %entry
  ret i64 0, !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %field_count2 = load i64, ptr %field_count, align 8, !dbg !109, !tbaa !13
  %le = icmp sle i64 %field_count2, 0, !dbg !109
  %le.i64 = zext i1 %le to i64, !dbg !109
  %cond3 = trunc i64 %le.i64 to i1, !dbg !109
  br i1 %cond3, label %then4, label %else5, !dbg !109

then4:                                            ; preds = %merge
  ret i64 0, !dbg !110

else5:                                            ; preds = %merge
  br label %merge6, !dbg !110

merge6:                                           ; preds = %else5
  %llvm_ctx7 = load i64, ptr %llvm_ctx, align 8, !dbg !111, !tbaa !13
  %field_count8 = load i64, ptr %field_count, align 8, !dbg !111, !tbaa !13
  %call = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx7, i64 %field_count8), !dbg !111
  %struct_ty = alloca i64, align 8, !dbg !111
  store i64 %call, ptr %struct_ty, align 8, !dbg !111
    #dbg_declare(ptr %struct_ty, !108, !DIExpression(), !112)
  ret i64 %call, !dbg !113
}

define i64 @mono_struct_emit_all_types(i64 %0, i64 %1) !dbg !114 {
entry:
  %reg = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %reg, align 8, !dbg !113
  %llvm_ctx = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %llvm_ctx, align 8, !dbg !113
  %reg1 = load i64, ptr %reg, align 8, !dbg !121, !tbaa !13
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !121
  %count = load i64, ptr %field, align 8, !dbg !121
  %cnt = alloca i64, align 8, !dbg !121
  store i64 %count, ptr %cnt, align 8, !dbg !121
    #dbg_declare(ptr %cnt, !116, !DIExpression(), !122)
  %emitted = alloca i64, align 8, !dbg !123
  store i64 0, ptr %emitted, align 8, !dbg !123, !tbaa !13
    #dbg_declare(ptr %emitted, !117, !DIExpression(), !124)
  %i = alloca i64, align 8, !dbg !125
  store i64 0, ptr %i, align 8, !dbg !125, !tbaa !13
    #dbg_declare(ptr %i, !118, !DIExpression(), !126)
  br label %while.cond, !dbg !127

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !127, !tbaa !13
  %lt = icmp slt i64 %i2, %count, !dbg !127
  %lt.i64 = zext i1 %lt to i64, !dbg !127
  %cond = trunc i64 %lt.i64 to i1, !dbg !127
  br i1 %cond, label %while.body, label %while.end, !dbg !127

while.body:                                       ; preds = %while.cond
  %reg3 = load i64, ptr %reg, align 8, !dbg !128, !tbaa !13
  %s.ptr4 = inttoptr i64 %reg3 to ptr, !dbg !128
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !128
  %field_counts = load i64, ptr %field5, align 8, !dbg !128
  %i6 = load i64, ptr %i, align 8, !dbg !128, !tbaa !13
  %tget = call i64 @__typed_list_get_8(i64 %field_counts, i64 %i6), !dbg !128
  %fc = alloca i64, align 8, !dbg !128
  store i64 %tget, ptr %fc, align 8, !dbg !128
    #dbg_declare(ptr %fc, !119, !DIExpression(), !129)
  %llvm_ctx7 = load i64, ptr %llvm_ctx, align 8, !dbg !130, !tbaa !13
  %call = call i64 @mono_struct_emit_type(i64 %llvm_ctx7, i64 %tget), !dbg !130
  %result = alloca i64, align 8, !dbg !130
  store i64 %call, ptr %result, align 8, !dbg !130
    #dbg_declare(ptr %result, !120, !DIExpression(), !131)
  %ne = icmp ne i64 %call, 0, !dbg !130
  %ne.i64 = zext i1 %ne to i64, !dbg !130
  %cond8 = trunc i64 %ne.i64 to i1, !dbg !130
  br i1 %cond8, label %then, label %else, !dbg !130

while.end:                                        ; preds = %while.cond
  %emitted12 = load i64, ptr %emitted, align 8, !dbg !132, !tbaa !13
  ret i64 %emitted12, !dbg !132

then:                                             ; preds = %while.body
  %emitted9 = load i64, ptr %emitted, align 8, !dbg !133, !tbaa !13
  %add = add i64 %emitted9, 1, !dbg !133
  store i64 %add, ptr %emitted, align 8, !dbg !133, !tbaa !13
  br label %merge, !dbg !133

else:                                             ; preds = %while.body
  br label %merge, !dbg !133

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %add, %then ], [ 0, %else ], !dbg !133
  %i10 = load i64, ptr %i, align 8, !dbg !134, !tbaa !13
  %add11 = add i64 %i10, 1, !dbg !134
  store i64 %add11, ptr %i, align 8, !dbg !134, !tbaa !13
  br label %while.cond, !dbg !134
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/mono_struct.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mono_struct_registry_new", linkageName: "mono_struct_registry_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 29, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "mono_struct_join_args", linkageName: "mono_struct_join_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "len", scope: !6, file: !1, line: 40, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "result", scope: !6, file: !1, line: 44, type: !9)
!11 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 45, type: !9)
!12 = !DILocation(line: 40, column: 5, scope: !6)
!13 = !{!14, !14, i64 0}
!14 = !{!"vela_i64", !15, i64 0}
!15 = !{!"omnipotent_char", !16, i64 0}
!16 = !{!"Vela TBAA"}
!17 = !DILocation(line: 40, scope: !6)
!18 = !DILocation(line: 42, column: 9, scope: !6)
!19 = !DILocation(line: 44, column: 5, scope: !6)
!20 = !DILocation(line: 44, scope: !6)
!21 = !DILocation(line: 45, column: 5, scope: !6)
!22 = !DILocation(line: 45, scope: !6)
!23 = !DILocation(line: 46, column: 5, scope: !6)
!24 = !DILocation(line: 47, column: 16, scope: !6)
!25 = !DILocation(line: 48, column: 16, scope: !6)
!26 = !DILocation(line: 49, column: 11, scope: !6)
!27 = !DILocation(line: 51, column: 5, scope: !6)
!28 = distinct !DISubprogram(name: "mono_struct_build_mangled", linkageName: "mono_struct_build_mangled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32}
!30 = !DILocalVariable(name: "len", scope: !28, file: !1, line: 56, type: !9)
!31 = !DILocalVariable(name: "result", scope: !28, file: !1, line: 60, type: !9)
!32 = !DILocalVariable(name: "i", scope: !28, file: !1, line: 62, type: !9)
!33 = !DILocation(line: 56, column: 5, scope: !28)
!34 = !DILocation(line: 56, scope: !28)
!35 = !DILocation(line: 58, column: 9, scope: !28)
!36 = !DILocation(line: 60, column: 5, scope: !28)
!37 = !DILocation(line: 60, scope: !28)
!38 = !DILocation(line: 61, column: 12, scope: !28)
!39 = !DILocation(line: 62, column: 5, scope: !28)
!40 = !DILocation(line: 62, scope: !28)
!41 = !DILocation(line: 63, column: 5, scope: !28)
!42 = !DILocation(line: 64, column: 16, scope: !28)
!43 = !DILocation(line: 65, column: 16, scope: !28)
!44 = !DILocation(line: 66, column: 11, scope: !28)
!45 = !DILocation(line: 68, column: 5, scope: !28)
!46 = distinct !DISubprogram(name: "mono_struct_register", linkageName: "mono_struct_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48, !49, !50, !51, !52}
!48 = !DILocalVariable(name: "args_len", scope: !46, file: !1, line: 76, type: !9)
!49 = !DILocalVariable(name: "joined", scope: !46, file: !1, line: 80, type: !9)
!50 = !DILocalVariable(name: "mangled", scope: !46, file: !1, line: 81, type: !9)
!51 = !DILocalVariable(name: "cnt", scope: !46, file: !1, line: 84, type: !9)
!52 = !DILocalVariable(name: "i", scope: !46, file: !1, line: 85, type: !9)
!53 = !DILocation(line: 76, column: 5, scope: !46)
!54 = !DILocation(line: 76, scope: !46)
!55 = !DILocation(line: 78, column: 9, scope: !46)
!56 = !DILocation(line: 80, column: 5, scope: !46)
!57 = !DILocation(line: 80, scope: !46)
!58 = !DILocation(line: 81, column: 5, scope: !46)
!59 = !DILocation(line: 81, scope: !46)
!60 = !DILocation(line: 84, column: 5, scope: !46)
!61 = !DILocation(line: 84, scope: !46)
!62 = !DILocation(line: 85, column: 5, scope: !46)
!63 = !DILocation(line: 85, scope: !46)
!64 = !DILocation(line: 86, column: 5, scope: !46)
!65 = !DILocation(line: 92, column: 11, scope: !46)
!66 = !DILocation(line: 100, column: 15, scope: !46)
!67 = !DILocation(line: 101, column: 5, scope: !46)
!68 = !DILocation(line: 89, column: 17, scope: !46)
!69 = distinct !DISubprogram(name: "mono_struct_get_count", linkageName: "mono_struct_get_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 106, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "mono_struct_get_base", linkageName: "mono_struct_get_base", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 111, column: 5, scope: !71)
!73 = distinct !DISubprogram(name: "mono_struct_get_mangled", linkageName: "mono_struct_get_mangled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 116, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "mono_struct_get_field_count", linkageName: "mono_struct_get_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 121, column: 5, scope: !75)
!77 = distinct !DISubprogram(name: "mono_struct_get_type_args", linkageName: "mono_struct_get_type_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 126, column: 5, scope: !77)
!79 = distinct !DISubprogram(name: "mono_struct_lookup", linkageName: "mono_struct_lookup", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83}
!81 = !DILocalVariable(name: "joined", scope: !79, file: !1, line: 132, type: !9)
!82 = !DILocalVariable(name: "cnt", scope: !79, file: !1, line: 133, type: !9)
!83 = !DILocalVariable(name: "i", scope: !79, file: !1, line: 134, type: !9)
!84 = !DILocation(line: 132, column: 5, scope: !79)
!85 = !DILocation(line: 132, scope: !79)
!86 = !DILocation(line: 133, column: 5, scope: !79)
!87 = !DILocation(line: 133, scope: !79)
!88 = !DILocation(line: 134, column: 5, scope: !79)
!89 = !DILocation(line: 134, scope: !79)
!90 = !DILocation(line: 135, column: 5, scope: !79)
!91 = !DILocation(line: 143, column: 5, scope: !79)
!92 = !DILocation(line: 138, column: 17, scope: !79)
!93 = !DILocation(line: 141, column: 11, scope: !79)
!94 = distinct !DISubprogram(name: "mono_struct_needs_emit", linkageName: "mono_struct_needs_emit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97}
!96 = !DILocalVariable(name: "cnt", scope: !94, file: !1, line: 148, type: !9)
!97 = !DILocalVariable(name: "i", scope: !94, file: !1, line: 149, type: !9)
!98 = !DILocation(line: 148, column: 5, scope: !94)
!99 = !DILocation(line: 148, scope: !94)
!100 = !DILocation(line: 149, column: 5, scope: !94)
!101 = !DILocation(line: 149, scope: !94)
!102 = !DILocation(line: 150, column: 5, scope: !94)
!103 = !DILocation(line: 156, column: 5, scope: !94)
!104 = !DILocation(line: 152, column: 13, scope: !94)
!105 = !DILocation(line: 154, column: 11, scope: !94)
!106 = distinct !DISubprogram(name: "mono_struct_emit_type", linkageName: "mono_struct_emit_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108}
!108 = !DILocalVariable(name: "struct_ty", scope: !106, file: !1, line: 168, type: !9)
!109 = !DILocation(line: 163, column: 9, scope: !106)
!110 = !DILocation(line: 166, column: 9, scope: !106)
!111 = !DILocation(line: 168, column: 5, scope: !106)
!112 = !DILocation(line: 168, scope: !106)
!113 = !DILocation(line: 169, column: 5, scope: !106)
!114 = distinct !DISubprogram(name: "mono_struct_emit_all_types", linkageName: "mono_struct_emit_all_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117, !118, !119, !120}
!116 = !DILocalVariable(name: "cnt", scope: !114, file: !1, line: 175, type: !9)
!117 = !DILocalVariable(name: "emitted", scope: !114, file: !1, line: 176, type: !9)
!118 = !DILocalVariable(name: "i", scope: !114, file: !1, line: 177, type: !9)
!119 = !DILocalVariable(name: "fc", scope: !114, file: !1, line: 179, type: !9)
!120 = !DILocalVariable(name: "result", scope: !114, file: !1, line: 180, type: !9)
!121 = !DILocation(line: 175, column: 5, scope: !114)
!122 = !DILocation(line: 175, scope: !114)
!123 = !DILocation(line: 176, column: 5, scope: !114)
!124 = !DILocation(line: 176, scope: !114)
!125 = !DILocation(line: 177, column: 5, scope: !114)
!126 = !DILocation(line: 177, scope: !114)
!127 = !DILocation(line: 178, column: 5, scope: !114)
!128 = !DILocation(line: 179, column: 9, scope: !114)
!129 = !DILocation(line: 179, scope: !114)
!130 = !DILocation(line: 180, column: 9, scope: !114)
!131 = !DILocation(line: 180, scope: !114)
!132 = !DILocation(line: 186, column: 5, scope: !114)
!133 = !DILocation(line: 182, column: 21, scope: !114)
!134 = !DILocation(line: 184, column: 11, scope: !114)
