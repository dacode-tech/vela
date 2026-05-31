; ModuleID = 'bootstrap/stage2/src/checker/mono.vl'
source_filename = "bootstrap/stage2/src/checker/mono.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"__\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"mutref_\00" }>
@.vstr.4 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"ref_\00" }>
@.vstr.5 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"slice_\00" }>
@.vstr.6 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fn_\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"trait_\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"error\00" }>
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>

declare i64 @str_eq(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @MonoRegistry.__field_get_entry_base_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %entry_base_names = load i64, ptr %f.ptr, align 8
  ret i64 %entry_base_names
}

define i64 @MonoRegistry.__field_set_entry_base_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoRegistry.__field_get_entry_type_args(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %entry_type_args = load i64, ptr %f.ptr, align 8
  ret i64 %entry_type_args
}

define i64 @MonoRegistry.__field_set_entry_type_args(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoRegistry.__field_get_entry_mangled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %entry_mangled = load i64, ptr %f.ptr, align 8
  ret i64 %entry_mangled
}

define i64 @MonoRegistry.__field_set_entry_mangled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoRegistry.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @MonoRegistry.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @mono_registry_new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %call1 = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call1, ptr %field2, align 8, !dbg !5
  %call3 = call i64 @List.new(), !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %call3, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 0, ptr %field5, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @mono_registry_add(i64 %0, i64 %1, i64 %2) !dbg !6 {
entry:
  %reg = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %reg, align 8, !dbg !5
  %base_name = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %base_name, align 8, !dbg !5
  %type_args = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %type_args, align 8, !dbg !5
  %type_args1 = load i64, ptr %type_args, align 8, !dbg !15, !tbaa !16
  %call = call i64 @mono_join_args(i64 %type_args1), !dbg !15
  %joined = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %joined, align 8, !dbg !15
    #dbg_declare(ptr %joined, !8, !DIExpression(), !20)
  %i = alloca i64, align 8, !dbg !21
  store i64 0, ptr %i, align 8, !dbg !21, !tbaa !16
    #dbg_declare(ptr %i, !10, !DIExpression(), !22)
  %reg2 = load i64, ptr %reg, align 8, !dbg !23, !tbaa !16
  %s.ptr = inttoptr i64 %reg2 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !23
  %count = load i64, ptr %field, align 8, !dbg !23
  %n = alloca i64, align 8, !dbg !23
  store i64 %count, ptr %n, align 8, !dbg !23
    #dbg_declare(ptr %n, !11, !DIExpression(), !24)
  br label %while.cond, !dbg !25

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !25, !tbaa !16
  %lt = icmp slt i64 %i3, %count, !dbg !25
  %lt.i64 = zext i1 %lt to i64, !dbg !25
  %cond = trunc i64 %lt.i64 to i1, !dbg !25
  br i1 %cond, label %while.body, label %while.end, !dbg !25

while.body:                                       ; preds = %while.cond
  %reg4 = load i64, ptr %reg, align 8, !dbg !26, !tbaa !16
  %s.ptr5 = inttoptr i64 %reg4 to ptr, !dbg !26
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !26
  %entry_base_names = load i64, ptr %field6, align 8, !dbg !26
  %i7 = load i64, ptr %i, align 8, !dbg !26, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %entry_base_names, i64 %i7), !dbg !26
  %existing_base = alloca i64, align 8, !dbg !26
  store i64 %tget, ptr %existing_base, align 8, !dbg !26
    #dbg_declare(ptr %existing_base, !12, !DIExpression(), !27)
  %reg8 = load i64, ptr %reg, align 8, !dbg !28, !tbaa !16
  %s.ptr9 = inttoptr i64 %reg8 to ptr, !dbg !28
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !28
  %entry_type_args = load i64, ptr %field10, align 8, !dbg !28
  %i11 = load i64, ptr %i, align 8, !dbg !28, !tbaa !16
  %tget12 = call i64 @__typed_list_get_8(i64 %entry_type_args, i64 %i11), !dbg !28
  %existing_args = alloca i64, align 8, !dbg !28
  store i64 %tget12, ptr %existing_args, align 8, !dbg !28
    #dbg_declare(ptr %existing_args, !13, !DIExpression(), !29)
  %base_name13 = load i64, ptr %base_name, align 8, !dbg !28, !tbaa !16
  %call14 = call i64 @str_eq(i64 %tget, i64 %base_name13), !dbg !28
  %cond15 = trunc i64 %call14 to i1, !dbg !28
  br i1 %cond15, label %then, label %else, !dbg !28

while.end:                                        ; preds = %while.cond
  %base_name27 = load i64, ptr %base_name, align 8, !dbg !30, !tbaa !16
  %type_args28 = load i64, ptr %type_args, align 8, !dbg !30, !tbaa !16
  %call29 = call i64 @mono_mangle_name(i64 %base_name27, i64 %type_args28), !dbg !30
  %mangled = alloca i64, align 8, !dbg !30
  store i64 %call29, ptr %mangled, align 8, !dbg !30
    #dbg_declare(ptr %mangled, !14, !DIExpression(), !31)
  %reg30 = load i64, ptr %reg, align 8, !dbg !30, !tbaa !16
  %s.ptr31 = inttoptr i64 %reg30 to ptr, !dbg !30
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !30
  %entry_base_names33 = load i64, ptr %field32, align 8, !dbg !30
  %base_name34 = load i64, ptr %base_name, align 8, !dbg !30, !tbaa !16
  %call35 = call i64 @List.push(i64 %entry_base_names33, i64 %base_name34), !dbg !30
  %reg36 = load i64, ptr %reg, align 8, !dbg !30, !tbaa !16
  %s.ptr37 = inttoptr i64 %reg36 to ptr, !dbg !30
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !30
  %entry_type_args39 = load i64, ptr %field38, align 8, !dbg !30
  %call40 = call i64 @List.push(i64 %entry_type_args39, i64 %call), !dbg !30
  %reg41 = load i64, ptr %reg, align 8, !dbg !30, !tbaa !16
  %s.ptr42 = inttoptr i64 %reg41 to ptr, !dbg !30
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !30
  %entry_mangled44 = load i64, ptr %field43, align 8, !dbg !30
  %call45 = call i64 @List.push(i64 %entry_mangled44, i64 %call29), !dbg !30
  %reg46 = load i64, ptr %reg, align 8, !dbg !32, !tbaa !16
  %s.ptr47 = inttoptr i64 %reg46 to ptr, !dbg !32
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 3, !dbg !32
  %count49 = load i64, ptr %field48, align 8, !dbg !32
  %add50 = add i64 %count49, 1, !dbg !32
  %reg51 = load i64, ptr %reg, align 8, !dbg !32, !tbaa !16
  %s.ptr52 = inttoptr i64 %reg51 to ptr, !dbg !32
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 3, !dbg !32
  store i64 %add50, ptr %field53, align 8, !dbg !32
  ret i64 %call29, !dbg !33

then:                                             ; preds = %while.body
  %call16 = call i64 @str_eq(i64 %tget12, i64 %call), !dbg !28
  %cond17 = trunc i64 %call16 to i1, !dbg !28
  br i1 %cond17, label %then18, label %else19, !dbg !28

else:                                             ; preds = %while.body
  br label %merge, !dbg !34

merge:                                            ; preds = %else, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else ], !dbg !34
  %i26 = load i64, ptr %i, align 8, !dbg !35, !tbaa !16
  %add = add i64 %i26, 1, !dbg !35
  store i64 %add, ptr %i, align 8, !dbg !35, !tbaa !16
  br label %while.cond, !dbg !35

then18:                                           ; preds = %then
  %reg21 = load i64, ptr %reg, align 8, !dbg !34, !tbaa !16
  %s.ptr22 = inttoptr i64 %reg21 to ptr, !dbg !34
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !34
  %entry_mangled = load i64, ptr %field23, align 8, !dbg !34
  %i24 = load i64, ptr %i, align 8, !dbg !34, !tbaa !16
  %tget25 = call i64 @__typed_list_get_8(i64 %entry_mangled, i64 %i24), !dbg !34
  ret i64 %tget25, !dbg !34

else19:                                           ; preds = %then
  br label %merge20, !dbg !34

merge20:                                          ; preds = %else19
  br label %merge, !dbg !34
}

define internal i64 @mono_join_args(i64 %0) !dbg !36 {
entry:
  %type_args = alloca i64, align 8, !dbg !41
  store i64 %0, ptr %type_args, align 8, !dbg !41
  %result = alloca i64, align 8, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !58, !tbaa !16
    #dbg_declare(ptr %result, !38, !DIExpression(), !59)
  %type_args1 = load i64, ptr %type_args, align 8, !dbg !60, !tbaa !16
  %tlen = call i64 @__typed_list_len(i64 %type_args1), !dbg !60
  %n = alloca i64, align 8, !dbg !60
  store i64 %tlen, ptr %n, align 8, !dbg !60
    #dbg_declare(ptr %n, !39, !DIExpression(), !61)
  %i = alloca i64, align 8, !dbg !62
  store i64 0, ptr %i, align 8, !dbg !62, !tbaa !16
    #dbg_declare(ptr %i, !40, !DIExpression(), !63)
  br label %while.cond, !dbg !64

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !64, !tbaa !16
  %lt = icmp slt i64 %i2, %tlen, !dbg !64
  %lt.i64 = zext i1 %lt to i64, !dbg !64
  %cond = trunc i64 %lt.i64 to i1, !dbg !64
  br i1 %cond, label %while.body, label %while.end, !dbg !64

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !64, !tbaa !16
  %gt = icmp sgt i64 %i3, 0, !dbg !64
  %gt.i64 = zext i1 %gt to i64, !dbg !64
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !64
  br i1 %cond4, label %then, label %else, !dbg !64

while.end:                                        ; preds = %while.cond
  %result11 = load i64, ptr %result, align 8, !dbg !65, !tbaa !16
  ret i64 %result11, !dbg !65

then:                                             ; preds = %while.body
  %result5 = load i64, ptr %result, align 8, !dbg !66, !tbaa !16
  %call = call i64 @__vela_string_concat(i64 %result5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !66
  store i64 %call, ptr %result, align 8, !dbg !66, !tbaa !16
  br label %merge, !dbg !66

else:                                             ; preds = %while.body
  br label %merge, !dbg !66

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !66
  %result6 = load i64, ptr %result, align 8, !dbg !67, !tbaa !16
  %type_args7 = load i64, ptr %type_args, align 8, !dbg !67, !tbaa !16
  %i8 = load i64, ptr %i, align 8, !dbg !67, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %type_args7, i64 %i8), !dbg !67
  %call9 = call i64 @__vela_string_concat(i64 %result6, i64 %tget), !dbg !67
  store i64 %call9, ptr %result, align 8, !dbg !67, !tbaa !16
  %i10 = load i64, ptr %i, align 8, !dbg !68, !tbaa !16
  %add = add i64 %i10, 1, !dbg !68
  store i64 %add, ptr %i, align 8, !dbg !68, !tbaa !16
  br label %while.cond, !dbg !68
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @mono_mangle_name(i64 %0, i64 %1) !dbg !69 {
entry:
  %base_name = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %base_name, align 8, !dbg !74
  %type_args = alloca i64, align 8, !dbg !74
  store i64 %1, ptr %type_args, align 8, !dbg !74
  %result = alloca i64, align 8, !dbg !76
  %base_name1 = load i64, ptr %base_name, align 8, !dbg !76, !tbaa !16
  %call = call i64 @__vela_string_concat(i64 %base_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !76
  store i64 %call, ptr %result, align 8, !dbg !76, !tbaa !16
    #dbg_declare(ptr %result, !71, !DIExpression(), !77)
  %type_args2 = load i64, ptr %type_args, align 8, !dbg !78, !tbaa !16
  %tlen = call i64 @__typed_list_len(i64 %type_args2), !dbg !78
  %n = alloca i64, align 8, !dbg !78
  store i64 %tlen, ptr %n, align 8, !dbg !78
    #dbg_declare(ptr %n, !72, !DIExpression(), !79)
  %i = alloca i64, align 8, !dbg !80
  store i64 0, ptr %i, align 8, !dbg !80, !tbaa !16
    #dbg_declare(ptr %i, !73, !DIExpression(), !81)
  br label %while.cond, !dbg !82

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !82, !tbaa !16
  %lt = icmp slt i64 %i3, %tlen, !dbg !82
  %lt.i64 = zext i1 %lt to i64, !dbg !82
  %cond = trunc i64 %lt.i64 to i1, !dbg !82
  br i1 %cond, label %while.body, label %while.end, !dbg !82

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !82, !tbaa !16
  %gt = icmp sgt i64 %i4, 0, !dbg !82
  %gt.i64 = zext i1 %gt to i64, !dbg !82
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !82
  br i1 %cond5, label %then, label %else, !dbg !82

while.end:                                        ; preds = %while.cond
  %result13 = load i64, ptr %result, align 8, !dbg !83, !tbaa !16
  ret i64 %result13, !dbg !83

then:                                             ; preds = %while.body
  %result6 = load i64, ptr %result, align 8, !dbg !84, !tbaa !16
  %call7 = call i64 @__vela_string_concat(i64 %result6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !84
  store i64 %call7, ptr %result, align 8, !dbg !84, !tbaa !16
  br label %merge, !dbg !84

else:                                             ; preds = %while.body
  br label %merge, !dbg !84

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !84
  %result8 = load i64, ptr %result, align 8, !dbg !85, !tbaa !16
  %type_args9 = load i64, ptr %type_args, align 8, !dbg !85, !tbaa !16
  %i10 = load i64, ptr %i, align 8, !dbg !85, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %type_args9, i64 %i10), !dbg !85
  %call11 = call i64 @__vela_string_concat(i64 %result8, i64 %tget), !dbg !85
  store i64 %call11, ptr %result, align 8, !dbg !85, !tbaa !16
  %i12 = load i64, ptr %i, align 8, !dbg !86, !tbaa !16
  %add = add i64 %i12, 1, !dbg !86
  store i64 %add, ptr %i, align 8, !dbg !86, !tbaa !16
  br label %while.cond, !dbg !86
}

declare i64 @List.push(i64, i64)

define i64 @mono_registry_contains(i64 %0, i64 %1, i64 %2) !dbg !87 {
entry:
  %reg = alloca i64, align 8, !dbg !33
  store i64 %0, ptr %reg, align 8, !dbg !33
  %base_name = alloca i64, align 8, !dbg !33
  store i64 %1, ptr %base_name, align 8, !dbg !33
  %type_args = alloca i64, align 8, !dbg !33
  store i64 %2, ptr %type_args, align 8, !dbg !33
  %type_args1 = load i64, ptr %type_args, align 8, !dbg !94, !tbaa !16
  %call = call i64 @mono_join_args(i64 %type_args1), !dbg !94
  %joined = alloca i64, align 8, !dbg !94
  store i64 %call, ptr %joined, align 8, !dbg !94
    #dbg_declare(ptr %joined, !89, !DIExpression(), !95)
  %i = alloca i64, align 8, !dbg !96
  store i64 0, ptr %i, align 8, !dbg !96, !tbaa !16
    #dbg_declare(ptr %i, !90, !DIExpression(), !97)
  %reg2 = load i64, ptr %reg, align 8, !dbg !98, !tbaa !16
  %s.ptr = inttoptr i64 %reg2 to ptr, !dbg !98
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !98
  %count = load i64, ptr %field, align 8, !dbg !98
  %n = alloca i64, align 8, !dbg !98
  store i64 %count, ptr %n, align 8, !dbg !98
    #dbg_declare(ptr %n, !91, !DIExpression(), !99)
  br label %while.cond, !dbg !100

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !100, !tbaa !16
  %lt = icmp slt i64 %i3, %count, !dbg !100
  %lt.i64 = zext i1 %lt to i64, !dbg !100
  %cond = trunc i64 %lt.i64 to i1, !dbg !100
  br i1 %cond, label %while.body, label %while.end, !dbg !100

while.body:                                       ; preds = %while.cond
  %reg4 = load i64, ptr %reg, align 8, !dbg !101, !tbaa !16
  %s.ptr5 = inttoptr i64 %reg4 to ptr, !dbg !101
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !101
  %entry_base_names = load i64, ptr %field6, align 8, !dbg !101
  %i7 = load i64, ptr %i, align 8, !dbg !101, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %entry_base_names, i64 %i7), !dbg !101
  %existing_base = alloca i64, align 8, !dbg !101
  store i64 %tget, ptr %existing_base, align 8, !dbg !101
    #dbg_declare(ptr %existing_base, !92, !DIExpression(), !102)
  %reg8 = load i64, ptr %reg, align 8, !dbg !103, !tbaa !16
  %s.ptr9 = inttoptr i64 %reg8 to ptr, !dbg !103
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !103
  %entry_type_args = load i64, ptr %field10, align 8, !dbg !103
  %i11 = load i64, ptr %i, align 8, !dbg !103, !tbaa !16
  %tget12 = call i64 @__typed_list_get_8(i64 %entry_type_args, i64 %i11), !dbg !103
  %existing_args = alloca i64, align 8, !dbg !103
  store i64 %tget12, ptr %existing_args, align 8, !dbg !103
    #dbg_declare(ptr %existing_args, !93, !DIExpression(), !104)
  %base_name13 = load i64, ptr %base_name, align 8, !dbg !103, !tbaa !16
  %call14 = call i64 @str_eq(i64 %tget, i64 %base_name13), !dbg !103
  %cond15 = trunc i64 %call14 to i1, !dbg !103
  br i1 %cond15, label %then, label %else, !dbg !103

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !105

then:                                             ; preds = %while.body
  %call16 = call i64 @str_eq(i64 %tget12, i64 %call), !dbg !103
  %cond17 = trunc i64 %call16 to i1, !dbg !103
  br i1 %cond17, label %then18, label %else19, !dbg !103

else:                                             ; preds = %while.body
  br label %merge, !dbg !106

merge:                                            ; preds = %else, %merge20
  %ifval = phi i64 [ 0, %merge20 ], [ 0, %else ], !dbg !106
  %i21 = load i64, ptr %i, align 8, !dbg !107, !tbaa !16
  %add = add i64 %i21, 1, !dbg !107
  store i64 %add, ptr %i, align 8, !dbg !107, !tbaa !16
  br label %while.cond, !dbg !107

then18:                                           ; preds = %then
  ret i64 1, !dbg !106

else19:                                           ; preds = %then
  br label %merge20, !dbg !106

merge20:                                          ; preds = %else19
  br label %merge, !dbg !106
}

define i64 @mono_registry_count(i64 %0) !dbg !108 {
entry:
  %reg = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %reg, align 8, !dbg !105
  %reg1 = load i64, ptr %reg, align 8, !dbg !109, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !109
  %count = load i64, ptr %field, align 8, !dbg !109
  ret i64 %count, !dbg !109
}

define i64 @mono_registry_get_mangled(i64 %0, i64 %1) !dbg !110 {
entry:
  %reg = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %reg, align 8, !dbg !109
  %idx = alloca i64, align 8, !dbg !109
  store i64 %1, ptr %idx, align 8, !dbg !109
  %reg1 = load i64, ptr %reg, align 8, !dbg !111, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !111
  %entry_mangled = load i64, ptr %field, align 8, !dbg !111
  %idx2 = load i64, ptr %idx, align 8, !dbg !111, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %entry_mangled, i64 %idx2), !dbg !111
  ret i64 %tget, !dbg !111
}

define i64 @mono_registry_get_base(i64 %0, i64 %1) !dbg !112 {
entry:
  %reg = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %reg, align 8, !dbg !111
  %idx = alloca i64, align 8, !dbg !111
  store i64 %1, ptr %idx, align 8, !dbg !111
  %reg1 = load i64, ptr %reg, align 8, !dbg !113, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !113
  %entry_base_names = load i64, ptr %field, align 8, !dbg !113
  %idx2 = load i64, ptr %idx, align 8, !dbg !113, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %entry_base_names, i64 %idx2), !dbg !113
  ret i64 %tget, !dbg !113
}

define i64 @mono_registry_get_args(i64 %0, i64 %1) !dbg !75 {
entry:
  %reg = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %reg, align 8, !dbg !113
  %idx = alloca i64, align 8, !dbg !113
  store i64 %1, ptr %idx, align 8, !dbg !113
  %reg1 = load i64, ptr %reg, align 8, !dbg !74, !tbaa !16
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !74
  %entry_type_args = load i64, ptr %field, align 8, !dbg !74
  %idx2 = load i64, ptr %idx, align 8, !dbg !74, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %entry_type_args, i64 %idx2), !dbg !74
  ret i64 %tget, !dbg !74
}

declare i64 @__typed_list_len(i64)

define i64 @mono_type_name(i64 %0) !dbg !114 {
entry:
  %t = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %t, align 8, !dbg !83
  %t1 = load i64, ptr %t, align 8, !dbg !83, !tbaa !16
  %match.res = alloca i64, align 8, !dbg !83
  store i64 0, ptr %match.res, align 8, !dbg !83
  %tag = and i64 %t1, 255, !dbg !83
  %match.cmp = icmp eq i64 %tag, 0, !dbg !83
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !83

match.end:                                        ; preds = %match.next98
  %match.val = load i64, ptr %match.res, align 8, !dbg !124
  ret i64 %match.val, !dbg !124

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !83
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !125
  %name = load i64, ptr %field, align 8, !dbg !125
  ret i64 %name, !dbg !125

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !125
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !125

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !126

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 5, !dbg !126
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !126

match.arm5:                                       ; preds = %match.next4
  %payload8 = ashr i64 %t1, 8, !dbg !126
  %s.ptr9 = inttoptr i64 %payload8 to ptr, !dbg !127
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !127
  %name11 = load i64, ptr %field10, align 8, !dbg !127
  ret i64 %name11, !dbg !127

match.next7:                                      ; preds = %match.next4
  %match.cmp13 = icmp eq i64 %tag, 6, !dbg !127
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !127

match.arm12:                                      ; preds = %match.next7
  %payload15 = ashr i64 %t1, 8, !dbg !127
  %s.ptr16 = inttoptr i64 %payload15 to ptr, !dbg !128
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !128
  %name18 = load i64, ptr %field17, align 8, !dbg !128
  ret i64 %name18, !dbg !128

match.next14:                                     ; preds = %match.next7
  %match.cmp20 = icmp eq i64 %tag, 2, !dbg !128
  br i1 %match.cmp20, label %match.arm19, label %match.next21, !dbg !128

match.arm19:                                      ; preds = %match.next14
  %payload22 = ashr i64 %t1, 8, !dbg !128
  %s.ptr23 = inttoptr i64 %payload22 to ptr, !dbg !129
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !129
  %elem = load i64, ptr %field24, align 8, !dbg !129
  %call = call i64 @mono_type_name(i64 %elem), !dbg !129
  %inner = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %inner, align 8, !dbg !129
    #dbg_declare(ptr %inner, !116, !DIExpression(), !130)
  %s.ptr25 = inttoptr i64 %payload22 to ptr, !dbg !129
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !129
  %mutable = load i64, ptr %field26, align 8, !dbg !129
  %cond = trunc i64 %mutable to i1, !dbg !129
  br i1 %cond, label %then, label %else, !dbg !129

match.next21:                                     ; preds = %match.next14
  %match.cmp30 = icmp eq i64 %tag, 3, !dbg !131
  br i1 %match.cmp30, label %match.arm29, label %match.next31, !dbg !131

then:                                             ; preds = %match.arm19
  %call27 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %call), !dbg !132
  ret i64 %call27, !dbg !132

else:                                             ; preds = %match.arm19
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %call28 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call), !dbg !131
  ret i64 %call28, !dbg !131

match.arm29:                                      ; preds = %match.next21
  %payload32 = ashr i64 %t1, 8, !dbg !131
  %s.ptr33 = inttoptr i64 %payload32 to ptr, !dbg !133
  %field34 = getelementptr inbounds nuw { i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !133
  %elem35 = load i64, ptr %field34, align 8, !dbg !133
  %call36 = call i64 @mono_type_name(i64 %elem35), !dbg !133
  %inner37 = alloca i64, align 8, !dbg !133
  store i64 %call36, ptr %inner37, align 8, !dbg !133
    #dbg_declare(ptr %inner37, !117, !DIExpression(), !134)
  %call38 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call36), !dbg !135
  ret i64 %call38, !dbg !135

match.next31:                                     ; preds = %match.next21
  %match.cmp40 = icmp eq i64 %tag, 4, !dbg !135
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !135

match.arm39:                                      ; preds = %match.next31
  %payload42 = ashr i64 %t1, 8, !dbg !135
  %s.ptr43 = inttoptr i64 %payload42 to ptr, !dbg !136
  %field44 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !136
  %elem45 = load i64, ptr %field44, align 8, !dbg !136
  %call46 = call i64 @mono_type_name(i64 %elem45), !dbg !136
  %inner47 = alloca i64, align 8, !dbg !136
  store i64 %call46, ptr %inner47, align 8, !dbg !136
    #dbg_declare(ptr %inner47, !118, !DIExpression(), !137)
  %result = alloca i64, align 8, !dbg !138
  %s.ptr48 = inttoptr i64 %payload42 to ptr, !dbg !138
  %field49 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !138
  %size = load i64, ptr %field49, align 8, !dbg !138
  %call50 = call i64 @__vela_i64_to_string(i64 %size), !dbg !138
  %call51 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call50), !dbg !138
  store i64 %call51, ptr %result, align 8, !dbg !138, !tbaa !16
    #dbg_declare(ptr %result, !119, !DIExpression(), !139)
  %result52 = load i64, ptr %result, align 8, !dbg !140, !tbaa !16
  %call53 = call i64 @__vela_string_concat(i64 %result52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !140
  store i64 %call53, ptr %result, align 8, !dbg !140, !tbaa !16
  %result54 = load i64, ptr %result, align 8, !dbg !141, !tbaa !16
  %call55 = call i64 @__vela_string_concat(i64 %result54, i64 %call46), !dbg !141
  store i64 %call55, ptr %result, align 8, !dbg !141, !tbaa !16
  %result56 = load i64, ptr %result, align 8, !dbg !142, !tbaa !16
  ret i64 %result56, !dbg !142

match.next41:                                     ; preds = %match.next31
  %match.cmp58 = icmp eq i64 %tag, 9, !dbg !142
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !142

match.arm57:                                      ; preds = %match.next41
  %payload60 = ashr i64 %t1, 8, !dbg !142
  %s.ptr61 = inttoptr i64 %payload60 to ptr, !dbg !143
  %field62 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr61, i32 0, i32 0, !dbg !143
  %name63 = load i64, ptr %field62, align 8, !dbg !143
  ret i64 %name63, !dbg !143

match.next59:                                     ; preds = %match.next41
  %match.cmp65 = icmp eq i64 %tag, 8, !dbg !143
  br i1 %match.cmp65, label %match.arm64, label %match.next66, !dbg !143

match.arm64:                                      ; preds = %match.next59
  %payload67 = ashr i64 %t1, 8, !dbg !143
  %result68 = alloca i64, align 8, !dbg !144
  %s.ptr69 = inttoptr i64 %payload67 to ptr, !dbg !144
  %field70 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr69, i32 0, i32 0, !dbg !144
  %name71 = load i64, ptr %field70, align 8, !dbg !144
  store i64 %name71, ptr %result68, align 8, !dbg !144, !tbaa !16
    #dbg_declare(ptr %result68, !120, !DIExpression(), !145)
  %s.ptr72 = inttoptr i64 %payload67 to ptr, !dbg !146
  %field73 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr72, i32 0, i32 1, !dbg !146
  %args = load i64, ptr %field73, align 8, !dbg !146
  %call74 = call i64 @List.len(i64 %args), !dbg !146
  %n = alloca i64, align 8, !dbg !146
  store i64 %call74, ptr %n, align 8, !dbg !146
    #dbg_declare(ptr %n, !121, !DIExpression(), !147)
  %i = alloca i64, align 8, !dbg !148
  store i64 0, ptr %i, align 8, !dbg !148, !tbaa !16
    #dbg_declare(ptr %i, !122, !DIExpression(), !149)
  br label %while.cond, !dbg !150

match.next66:                                     ; preds = %match.next59
  %match.cmp89 = icmp eq i64 %tag, 7, !dbg !151
  br i1 %match.cmp89, label %match.arm88, label %match.next90, !dbg !151

while.cond:                                       ; preds = %while.body, %match.arm64
  %i75 = load i64, ptr %i, align 8, !dbg !150, !tbaa !16
  %lt = icmp slt i64 %i75, %call74, !dbg !150
  %lt.i64 = zext i1 %lt to i64, !dbg !150
  %cond76 = trunc i64 %lt.i64 to i1, !dbg !150
  br i1 %cond76, label %while.body, label %while.end, !dbg !150

while.body:                                       ; preds = %while.cond
  %result77 = load i64, ptr %result68, align 8, !dbg !152, !tbaa !16
  %call78 = call i64 @__vela_string_concat(i64 %result77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !152
  store i64 %call78, ptr %result68, align 8, !dbg !152, !tbaa !16
  %s.ptr79 = inttoptr i64 %payload67 to ptr, !dbg !153
  %field80 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr79, i32 0, i32 1, !dbg !153
  %args81 = load i64, ptr %field80, align 8, !dbg !153
  %i82 = load i64, ptr %i, align 8, !dbg !153, !tbaa !16
  %idx = call i64 @List.__index(i64 %args81, i64 %i82), !dbg !153
  %call83 = call i64 @mono_type_name(i64 %idx), !dbg !153
  %arg_name = alloca i64, align 8, !dbg !153
  store i64 %call83, ptr %arg_name, align 8, !dbg !153
    #dbg_declare(ptr %arg_name, !123, !DIExpression(), !154)
  %result84 = load i64, ptr %result68, align 8, !dbg !155, !tbaa !16
  %call85 = call i64 @__vela_string_concat(i64 %result84, i64 %call83), !dbg !155
  store i64 %call85, ptr %result68, align 8, !dbg !155, !tbaa !16
  %i86 = load i64, ptr %i, align 8, !dbg !156, !tbaa !16
  %add = add i64 %i86, 1, !dbg !156
  store i64 %add, ptr %i, align 8, !dbg !156, !tbaa !16
  br label %while.cond, !dbg !156

while.end:                                        ; preds = %while.cond
  %result87 = load i64, ptr %result68, align 8, !dbg !151, !tbaa !16
  ret i64 %result87, !dbg !151

match.arm88:                                      ; preds = %match.next66
  %payload91 = ashr i64 %t1, 8, !dbg !151
  %s.ptr92 = inttoptr i64 %payload91 to ptr, !dbg !157
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 0, !dbg !157
  %name94 = load i64, ptr %field93, align 8, !dbg !157
  %call95 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %name94), !dbg !157
  ret i64 %call95, !dbg !157

match.next90:                                     ; preds = %match.next66
  %match.cmp97 = icmp eq i64 %tag, 10, !dbg !157
  br i1 %match.cmp97, label %match.arm96, label %match.next98, !dbg !157

match.arm96:                                      ; preds = %match.next90
  %payload99 = ashr i64 %t1, 8, !dbg !157
  %s.ptr100 = inttoptr i64 %payload99 to ptr, !dbg !158
  %field101 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 0, !dbg !158
  %name102 = load i64, ptr %field101, align 8, !dbg !158
  %call103 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %name102), !dbg !158
  ret i64 %call103, !dbg !158

match.next98:                                     ; preds = %match.next90
  %match.cmp105 = icmp eq i64 %tag, 11, !dbg !158
  br i1 %match.cmp105, label %match.arm104, label %match.end, !dbg !158

match.arm104:                                     ; preds = %match.next98
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !124
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @mono_substitute_type(i64 %0, i64 %1, i64 %2) !dbg !42 {
entry:
  %t = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %t, align 8, !dbg !124
  %param_names = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %param_names, align 8, !dbg !124
  %concrete_types = alloca i64, align 8, !dbg !124
  store i64 %2, ptr %concrete_types, align 8, !dbg !124
  %t1 = load i64, ptr %t, align 8, !dbg !124, !tbaa !16
  %match.res = alloca i64, align 8, !dbg !124
  store i64 0, ptr %match.res, align 8, !dbg !124
  %tag = and i64 %t1, 255, !dbg !124
  %match.cmp = icmp eq i64 %tag, 9, !dbg !124
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !124

match.end:                                        ; preds = %match.next214
  %match.val = load i64, ptr %match.res, align 8, !dbg !41
  ret i64 %match.val, !dbg !41

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %t1, 8, !dbg !124
  %param_names2 = load i64, ptr %param_names, align 8, !dbg !159, !tbaa !16
  %tlen = call i64 @__typed_list_len(i64 %param_names2), !dbg !159
  %n = alloca i64, align 8, !dbg !159
  store i64 %tlen, ptr %n, align 8, !dbg !159
    #dbg_declare(ptr %n, !44, !DIExpression(), !160)
  %i = alloca i64, align 8, !dbg !161
  store i64 0, ptr %i, align 8, !dbg !161, !tbaa !16
    #dbg_declare(ptr %i, !45, !DIExpression(), !162)
  br label %while.cond, !dbg !163

match.next:                                       ; preds = %entry
  %match.cmp19 = icmp eq i64 %tag, 2, !dbg !164
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !164

while.cond:                                       ; preds = %merge, %match.arm
  %i3 = load i64, ptr %i, align 8, !dbg !163, !tbaa !16
  %lt = icmp slt i64 %i3, %tlen, !dbg !163
  %lt.i64 = zext i1 %lt to i64, !dbg !163
  %cond = trunc i64 %lt.i64 to i1, !dbg !163
  br i1 %cond, label %while.body, label %while.end, !dbg !163

while.body:                                       ; preds = %while.cond
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !163
  %name = load i64, ptr %field, align 8, !dbg !163
  %param_names4 = load i64, ptr %param_names, align 8, !dbg !163, !tbaa !16
  %i5 = load i64, ptr %i, align 8, !dbg !163, !tbaa !16
  %tget = call i64 @__typed_list_get_8(i64 %param_names4, i64 %i5), !dbg !163
  %call = call i64 @str_eq(i64 %name, i64 %tget), !dbg !163
  %cond6 = trunc i64 %call to i1, !dbg !163
  br i1 %cond6, label %then, label %else, !dbg !163

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !164
  %s.ptr11 = inttoptr i64 %payload to ptr, !dbg !164
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !164
  %name13 = load i64, ptr %field12, align 8, !dbg !164
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !164
  store i64 %name13, ptr %field14, align 8, !dbg !164
  %s.ptr15 = inttoptr i64 %payload to ptr, !dbg !164
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 1, !dbg !164
  %bounds = load i64, ptr %field16, align 8, !dbg !164
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !164
  store i64 %bounds, ptr %field17, align 8, !dbg !164
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !164
  %shl = shl i64 %struct.i64, 8, !dbg !164
  %enum = or i64 %shl, 9, !dbg !164
  ret i64 %enum, !dbg !164

then:                                             ; preds = %while.body
  %concrete_types7 = load i64, ptr %concrete_types, align 8, !dbg !165, !tbaa !16
  %i8 = load i64, ptr %i, align 8, !dbg !165, !tbaa !16
  %tget9 = call i64 @__typed_list_get_8(i64 %concrete_types7, i64 %i8), !dbg !165
  ret i64 %tget9, !dbg !165

else:                                             ; preds = %while.body
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %i10 = load i64, ptr %i, align 8, !dbg !166, !tbaa !16
  %add = add i64 %i10, 1, !dbg !166
  store i64 %add, ptr %i, align 8, !dbg !166, !tbaa !16
  br label %while.cond, !dbg !166

match.arm18:                                      ; preds = %match.next
  %payload21 = ashr i64 %t1, 8, !dbg !164
  %s.ptr22 = inttoptr i64 %payload21 to ptr, !dbg !167
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 1, !dbg !167
  %elem = load i64, ptr %field23, align 8, !dbg !167
  %param_names24 = load i64, ptr %param_names, align 8, !dbg !167, !tbaa !16
  %concrete_types25 = load i64, ptr %concrete_types, align 8, !dbg !167, !tbaa !16
  %call26 = call i64 @mono_substitute_type(i64 %elem, i64 %param_names24, i64 %concrete_types25), !dbg !167
  %new_elem = alloca i64, align 8, !dbg !167
  store i64 %call26, ptr %new_elem, align 8, !dbg !167
    #dbg_declare(ptr %new_elem, !46, !DIExpression(), !168)
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !169
  %s.ptr28 = inttoptr i64 %payload21 to ptr, !dbg !169
  %field29 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !169
  %mutable = load i64, ptr %field29, align 8, !dbg !169
  %field30 = getelementptr inbounds nuw { i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !169
  store i64 %mutable, ptr %field30, align 8, !dbg !169
  %field31 = getelementptr inbounds nuw { i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !169
  store i64 %call26, ptr %field31, align 8, !dbg !169
  %struct.i6432 = ptrtoint ptr %struct27 to i64, !dbg !169
  %shl33 = shl i64 %struct.i6432, 8, !dbg !169
  %enum34 = or i64 %shl33, 2, !dbg !169
  ret i64 %enum34, !dbg !169

match.next20:                                     ; preds = %match.next
  %match.cmp36 = icmp eq i64 %tag, 3, !dbg !169
  br i1 %match.cmp36, label %match.arm35, label %match.next37, !dbg !169

match.arm35:                                      ; preds = %match.next20
  %payload38 = ashr i64 %t1, 8, !dbg !169
  %s.ptr39 = inttoptr i64 %payload38 to ptr, !dbg !170
  %field40 = getelementptr inbounds nuw { i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !170
  %elem41 = load i64, ptr %field40, align 8, !dbg !170
  %param_names42 = load i64, ptr %param_names, align 8, !dbg !170, !tbaa !16
  %concrete_types43 = load i64, ptr %concrete_types, align 8, !dbg !170, !tbaa !16
  %call44 = call i64 @mono_substitute_type(i64 %elem41, i64 %param_names42, i64 %concrete_types43), !dbg !170
  %new_elem45 = alloca i64, align 8, !dbg !170
  store i64 %call44, ptr %new_elem45, align 8, !dbg !170
    #dbg_declare(ptr %new_elem45, !47, !DIExpression(), !171)
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !172
  %field47 = getelementptr inbounds nuw { i64 }, ptr %struct46, i32 0, i32 0, !dbg !172
  store i64 %call44, ptr %field47, align 8, !dbg !172
  %struct.i6448 = ptrtoint ptr %struct46 to i64, !dbg !172
  %shl49 = shl i64 %struct.i6448, 8, !dbg !172
  %enum50 = or i64 %shl49, 3, !dbg !172
  ret i64 %enum50, !dbg !172

match.next37:                                     ; preds = %match.next20
  %match.cmp52 = icmp eq i64 %tag, 4, !dbg !172
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !172

match.arm51:                                      ; preds = %match.next37
  %payload54 = ashr i64 %t1, 8, !dbg !172
  %s.ptr55 = inttoptr i64 %payload54 to ptr, !dbg !173
  %field56 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr55, i32 0, i32 1, !dbg !173
  %elem57 = load i64, ptr %field56, align 8, !dbg !173
  %param_names58 = load i64, ptr %param_names, align 8, !dbg !173, !tbaa !16
  %concrete_types59 = load i64, ptr %concrete_types, align 8, !dbg !173, !tbaa !16
  %call60 = call i64 @mono_substitute_type(i64 %elem57, i64 %param_names58, i64 %concrete_types59), !dbg !173
  %new_elem61 = alloca i64, align 8, !dbg !173
  store i64 %call60, ptr %new_elem61, align 8, !dbg !173
    #dbg_declare(ptr %new_elem61, !48, !DIExpression(), !174)
  %struct62 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !175
  %s.ptr63 = inttoptr i64 %payload54 to ptr, !dbg !175
  %field64 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !175
  %size = load i64, ptr %field64, align 8, !dbg !175
  %field65 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 0, !dbg !175
  store i64 %size, ptr %field65, align 8, !dbg !175
  %field66 = getelementptr inbounds nuw { i64, i64 }, ptr %struct62, i32 0, i32 1, !dbg !175
  store i64 %call60, ptr %field66, align 8, !dbg !175
  %struct.i6467 = ptrtoint ptr %struct62 to i64, !dbg !175
  %shl68 = shl i64 %struct.i6467, 8, !dbg !175
  %enum69 = or i64 %shl68, 4, !dbg !175
  ret i64 %enum69, !dbg !175

match.next53:                                     ; preds = %match.next37
  %match.cmp71 = icmp eq i64 %tag, 8, !dbg !175
  br i1 %match.cmp71, label %match.arm70, label %match.next72, !dbg !175

match.arm70:                                      ; preds = %match.next53
  %payload73 = ashr i64 %t1, 8, !dbg !175
  %new_args = alloca i64, align 8, !dbg !176
  %call74 = call i64 @List.new(), !dbg !176
  store i64 %call74, ptr %new_args, align 8, !dbg !176, !tbaa !16
    #dbg_declare(ptr %new_args, !49, !DIExpression(), !177)
  %s.ptr75 = inttoptr i64 %payload73 to ptr, !dbg !178
  %field76 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr75, i32 0, i32 1, !dbg !178
  %args = load i64, ptr %field76, align 8, !dbg !178
  %call77 = call i64 @List.len(i64 %args), !dbg !178
  %n78 = alloca i64, align 8, !dbg !178
  store i64 %call77, ptr %n78, align 8, !dbg !178
    #dbg_declare(ptr %n78, !50, !DIExpression(), !179)
  %i79 = alloca i64, align 8, !dbg !180
  store i64 0, ptr %i79, align 8, !dbg !180, !tbaa !16
    #dbg_declare(ptr %i79, !51, !DIExpression(), !181)
  br label %while.cond80, !dbg !182

match.next72:                                     ; preds = %match.next53
  %match.cmp109 = icmp eq i64 %tag, 7, !dbg !183
  br i1 %match.cmp109, label %match.arm108, label %match.next110, !dbg !183

while.cond80:                                     ; preds = %while.body81, %match.arm70
  %i83 = load i64, ptr %i79, align 8, !dbg !182, !tbaa !16
  %lt84 = icmp slt i64 %i83, %call77, !dbg !182
  %lt.i6485 = zext i1 %lt84 to i64, !dbg !182
  %cond86 = trunc i64 %lt.i6485 to i1, !dbg !182
  br i1 %cond86, label %while.body81, label %while.end82, !dbg !182

while.body81:                                     ; preds = %while.cond80
  %s.ptr87 = inttoptr i64 %payload73 to ptr, !dbg !184
  %field88 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr87, i32 0, i32 1, !dbg !184
  %args89 = load i64, ptr %field88, align 8, !dbg !184
  %i90 = load i64, ptr %i79, align 8, !dbg !184, !tbaa !16
  %idx = call i64 @List.__index(i64 %args89, i64 %i90), !dbg !184
  %param_names91 = load i64, ptr %param_names, align 8, !dbg !184, !tbaa !16
  %concrete_types92 = load i64, ptr %concrete_types, align 8, !dbg !184, !tbaa !16
  %call93 = call i64 @mono_substitute_type(i64 %idx, i64 %param_names91, i64 %concrete_types92), !dbg !184
  %substituted = alloca i64, align 8, !dbg !184
  store i64 %call93, ptr %substituted, align 8, !dbg !184
    #dbg_declare(ptr %substituted, !52, !DIExpression(), !185)
  %new_args94 = load i64, ptr %new_args, align 8, !dbg !184, !tbaa !16
  %call95 = call i64 @List.push(i64 %new_args94, i64 %call93), !dbg !184
  %i96 = load i64, ptr %i79, align 8, !dbg !186, !tbaa !16
  %add97 = add i64 %i96, 1, !dbg !186
  store i64 %add97, ptr %i79, align 8, !dbg !186, !tbaa !16
  br label %while.cond80, !dbg !186

while.end82:                                      ; preds = %while.cond80
  %struct98 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %s.ptr99 = inttoptr i64 %payload73 to ptr, !dbg !183
  %field100 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr99, i32 0, i32 0, !dbg !183
  %name101 = load i64, ptr %field100, align 8, !dbg !183
  %field102 = getelementptr inbounds nuw { i64, i64 }, ptr %struct98, i32 0, i32 0, !dbg !183
  store i64 %name101, ptr %field102, align 8, !dbg !183
  %new_args103 = load i64, ptr %new_args, align 8, !dbg !183, !tbaa !16
  %field104 = getelementptr inbounds nuw { i64, i64 }, ptr %struct98, i32 0, i32 1, !dbg !183
  store i64 %new_args103, ptr %field104, align 8, !dbg !183
  %struct.i64105 = ptrtoint ptr %struct98 to i64, !dbg !183
  %shl106 = shl i64 %struct.i64105, 8, !dbg !183
  %enum107 = or i64 %shl106, 8, !dbg !183
  ret i64 %enum107, !dbg !183

match.arm108:                                     ; preds = %match.next72
  %payload111 = ashr i64 %t1, 8, !dbg !183
  %new_params = alloca i64, align 8, !dbg !187
  %call112 = call i64 @List.new(), !dbg !187
  store i64 %call112, ptr %new_params, align 8, !dbg !187, !tbaa !16
    #dbg_declare(ptr %new_params, !53, !DIExpression(), !188)
  %s.ptr113 = inttoptr i64 %payload111 to ptr, !dbg !189
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 1, !dbg !189
  %params = load i64, ptr %field114, align 8, !dbg !189
  %call115 = call i64 @List.len(i64 %params), !dbg !189
  %np = alloca i64, align 8, !dbg !189
  store i64 %call115, ptr %np, align 8, !dbg !189
    #dbg_declare(ptr %np, !54, !DIExpression(), !190)
  %i116 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %i116, align 8, !dbg !191, !tbaa !16
    #dbg_declare(ptr %i116, !55, !DIExpression(), !192)
  br label %while.cond117, !dbg !193

match.next110:                                    ; preds = %match.next72
  %match.cmp160 = icmp eq i64 %tag, 0, !dbg !194
  br i1 %match.cmp160, label %match.arm159, label %match.next161, !dbg !194

while.cond117:                                    ; preds = %while.body118, %match.arm108
  %i120 = load i64, ptr %i116, align 8, !dbg !193, !tbaa !16
  %lt121 = icmp slt i64 %i120, %call115, !dbg !193
  %lt.i64122 = zext i1 %lt121 to i64, !dbg !193
  %cond123 = trunc i64 %lt.i64122 to i1, !dbg !193
  br i1 %cond123, label %while.body118, label %while.end119, !dbg !193

while.body118:                                    ; preds = %while.cond117
  %s.ptr124 = inttoptr i64 %payload111 to ptr, !dbg !195
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 1, !dbg !195
  %params126 = load i64, ptr %field125, align 8, !dbg !195
  %i127 = load i64, ptr %i116, align 8, !dbg !195, !tbaa !16
  %idx128 = call i64 @List.__index(i64 %params126, i64 %i127), !dbg !195
  %param_names129 = load i64, ptr %param_names, align 8, !dbg !195, !tbaa !16
  %concrete_types130 = load i64, ptr %concrete_types, align 8, !dbg !195, !tbaa !16
  %call131 = call i64 @mono_substitute_type(i64 %idx128, i64 %param_names129, i64 %concrete_types130), !dbg !195
  %substituted132 = alloca i64, align 8, !dbg !195
  store i64 %call131, ptr %substituted132, align 8, !dbg !195
    #dbg_declare(ptr %substituted132, !56, !DIExpression(), !196)
  %new_params133 = load i64, ptr %new_params, align 8, !dbg !195, !tbaa !16
  %call134 = call i64 @List.push(i64 %new_params133, i64 %call131), !dbg !195
  %i135 = load i64, ptr %i116, align 8, !dbg !197, !tbaa !16
  %add136 = add i64 %i135, 1, !dbg !197
  store i64 %add136, ptr %i116, align 8, !dbg !197, !tbaa !16
  br label %while.cond117, !dbg !197

while.end119:                                     ; preds = %while.cond117
  %s.ptr137 = inttoptr i64 %payload111 to ptr, !dbg !198
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 2, !dbg !198
  %ret = load i64, ptr %field138, align 8, !dbg !198
  %param_names139 = load i64, ptr %param_names, align 8, !dbg !198, !tbaa !16
  %concrete_types140 = load i64, ptr %concrete_types, align 8, !dbg !198, !tbaa !16
  %call141 = call i64 @mono_substitute_type(i64 %ret, i64 %param_names139, i64 %concrete_types140), !dbg !198
  %new_ret = alloca i64, align 8, !dbg !198
  store i64 %call141, ptr %new_ret, align 8, !dbg !198
    #dbg_declare(ptr %new_ret, !57, !DIExpression(), !199)
  %struct142 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !194
  %s.ptr143 = inttoptr i64 %payload111 to ptr, !dbg !194
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 0, !dbg !194
  %name145 = load i64, ptr %field144, align 8, !dbg !194
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 0, !dbg !194
  store i64 %name145, ptr %field146, align 8, !dbg !194
  %new_params147 = load i64, ptr %new_params, align 8, !dbg !194, !tbaa !16
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 1, !dbg !194
  store i64 %new_params147, ptr %field148, align 8, !dbg !194
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 2, !dbg !194
  store i64 %call141, ptr %field149, align 8, !dbg !194
  %s.ptr150 = inttoptr i64 %payload111 to ptr, !dbg !194
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 3, !dbg !194
  %type_params = load i64, ptr %field151, align 8, !dbg !194
  %field152 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 3, !dbg !194
  store i64 %type_params, ptr %field152, align 8, !dbg !194
  %s.ptr153 = inttoptr i64 %payload111 to ptr, !dbg !194
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 4, !dbg !194
  %effects = load i64, ptr %field154, align 8, !dbg !194
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct142, i32 0, i32 4, !dbg !194
  store i64 %effects, ptr %field155, align 8, !dbg !194
  %struct.i64156 = ptrtoint ptr %struct142 to i64, !dbg !194
  %shl157 = shl i64 %struct.i64156, 8, !dbg !194
  %enum158 = or i64 %shl157, 7, !dbg !194
  ret i64 %enum158, !dbg !194

match.arm159:                                     ; preds = %match.next110
  %payload162 = ashr i64 %t1, 8, !dbg !194
  %struct163 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !200
  %s.ptr164 = inttoptr i64 %payload162 to ptr, !dbg !200
  %field165 = getelementptr inbounds nuw { i64 }, ptr %s.ptr164, i32 0, i32 0, !dbg !200
  %name166 = load i64, ptr %field165, align 8, !dbg !200
  %field167 = getelementptr inbounds nuw { i64 }, ptr %struct163, i32 0, i32 0, !dbg !200
  store i64 %name166, ptr %field167, align 8, !dbg !200
  %struct.i64168 = ptrtoint ptr %struct163 to i64, !dbg !200
  %shl169 = shl i64 %struct.i64168, 8, !dbg !200
  %enum170 = or i64 %shl169, 0, !dbg !200
  ret i64 %enum170, !dbg !200

match.next161:                                    ; preds = %match.next110
  %match.cmp172 = icmp eq i64 %tag, 1, !dbg !200
  br i1 %match.cmp172, label %match.arm171, label %match.next173, !dbg !200

match.arm171:                                     ; preds = %match.next161
  ret i64 1, !dbg !201

match.next173:                                    ; preds = %match.next161
  %match.cmp175 = icmp eq i64 %tag, 5, !dbg !201
  br i1 %match.cmp175, label %match.arm174, label %match.next176, !dbg !201

match.arm174:                                     ; preds = %match.next173
  %payload177 = ashr i64 %t1, 8, !dbg !201
  %struct178 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !202
  %s.ptr179 = inttoptr i64 %payload177 to ptr, !dbg !202
  %field180 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 0, !dbg !202
  %name181 = load i64, ptr %field180, align 8, !dbg !202
  %field182 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct178, i32 0, i32 0, !dbg !202
  store i64 %name181, ptr %field182, align 8, !dbg !202
  %s.ptr183 = inttoptr i64 %payload177 to ptr, !dbg !202
  %field184 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 1, !dbg !202
  %fields = load i64, ptr %field184, align 8, !dbg !202
  %field185 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct178, i32 0, i32 1, !dbg !202
  store i64 %fields, ptr %field185, align 8, !dbg !202
  %s.ptr186 = inttoptr i64 %payload177 to ptr, !dbg !202
  %field187 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 2, !dbg !202
  %type_params188 = load i64, ptr %field187, align 8, !dbg !202
  %field189 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct178, i32 0, i32 2, !dbg !202
  store i64 %type_params188, ptr %field189, align 8, !dbg !202
  %struct.i64190 = ptrtoint ptr %struct178 to i64, !dbg !202
  %shl191 = shl i64 %struct.i64190, 8, !dbg !202
  %enum192 = or i64 %shl191, 5, !dbg !202
  ret i64 %enum192, !dbg !202

match.next176:                                    ; preds = %match.next173
  %match.cmp194 = icmp eq i64 %tag, 6, !dbg !202
  br i1 %match.cmp194, label %match.arm193, label %match.next195, !dbg !202

match.arm193:                                     ; preds = %match.next176
  %payload196 = ashr i64 %t1, 8, !dbg !202
  %struct197 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !203
  %s.ptr198 = inttoptr i64 %payload196 to ptr, !dbg !203
  %field199 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 0, !dbg !203
  %name200 = load i64, ptr %field199, align 8, !dbg !203
  %field201 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct197, i32 0, i32 0, !dbg !203
  store i64 %name200, ptr %field201, align 8, !dbg !203
  %s.ptr202 = inttoptr i64 %payload196 to ptr, !dbg !203
  %field203 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr202, i32 0, i32 1, !dbg !203
  %variants = load i64, ptr %field203, align 8, !dbg !203
  %field204 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct197, i32 0, i32 1, !dbg !203
  store i64 %variants, ptr %field204, align 8, !dbg !203
  %s.ptr205 = inttoptr i64 %payload196 to ptr, !dbg !203
  %field206 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 2, !dbg !203
  %type_params207 = load i64, ptr %field206, align 8, !dbg !203
  %field208 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct197, i32 0, i32 2, !dbg !203
  store i64 %type_params207, ptr %field208, align 8, !dbg !203
  %struct.i64209 = ptrtoint ptr %struct197 to i64, !dbg !203
  %shl210 = shl i64 %struct.i64209, 8, !dbg !203
  %enum211 = or i64 %shl210, 6, !dbg !203
  ret i64 %enum211, !dbg !203

match.next195:                                    ; preds = %match.next176
  %match.cmp213 = icmp eq i64 %tag, 10, !dbg !203
  br i1 %match.cmp213, label %match.arm212, label %match.next214, !dbg !203

match.arm212:                                     ; preds = %match.next195
  %payload215 = ashr i64 %t1, 8, !dbg !203
  %struct216 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !204
  %s.ptr217 = inttoptr i64 %payload215 to ptr, !dbg !204
  %field218 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr217, i32 0, i32 0, !dbg !204
  %name219 = load i64, ptr %field218, align 8, !dbg !204
  %field220 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct216, i32 0, i32 0, !dbg !204
  store i64 %name219, ptr %field220, align 8, !dbg !204
  %s.ptr221 = inttoptr i64 %payload215 to ptr, !dbg !204
  %field222 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr221, i32 0, i32 1, !dbg !204
  %methods = load i64, ptr %field222, align 8, !dbg !204
  %field223 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct216, i32 0, i32 1, !dbg !204
  store i64 %methods, ptr %field223, align 8, !dbg !204
  %s.ptr224 = inttoptr i64 %payload215 to ptr, !dbg !204
  %field225 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr224, i32 0, i32 2, !dbg !204
  %type_params226 = load i64, ptr %field225, align 8, !dbg !204
  %field227 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct216, i32 0, i32 2, !dbg !204
  store i64 %type_params226, ptr %field227, align 8, !dbg !204
  %struct.i64228 = ptrtoint ptr %struct216 to i64, !dbg !204
  %shl229 = shl i64 %struct.i64228, 8, !dbg !204
  %enum230 = or i64 %shl229, 10, !dbg !204
  ret i64 %enum230, !dbg !204

match.next214:                                    ; preds = %match.next195
  %match.cmp232 = icmp eq i64 %tag, 11, !dbg !204
  br i1 %match.cmp232, label %match.arm231, label %match.end, !dbg !204

match.arm231:                                     ; preds = %match.next214
  ret i64 11, !dbg !41
}

define i64 @mono_mk_type_param(i64 %0) !dbg !205 {
entry:
  %name = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %name, align 8, !dbg !65
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !206
  %name1 = load i64, ptr %name, align 8, !dbg !206, !tbaa !16
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !206
  store i64 %name1, ptr %field, align 8, !dbg !206
  %call = call i64 @List.new(), !dbg !206
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !206
  store i64 %call, ptr %field2, align 8, !dbg !206
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !206
  %shl = shl i64 %struct.i64, 8, !dbg !206
  %enum = or i64 %shl, 9, !dbg !206
  ret i64 %enum, !dbg !206
}

define i64 @mono_mk_ref(i64 %0) !dbg !207 {
entry:
  %elem = alloca i64, align 8, !dbg !206
  store i64 %0, ptr %elem, align 8, !dbg !206
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !208
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !208
  store i64 0, ptr %field, align 8, !dbg !208
  %elem1 = load i64, ptr %elem, align 8, !dbg !208, !tbaa !16
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !208
  store i64 %elem1, ptr %field2, align 8, !dbg !208
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !208
  %shl = shl i64 %struct.i64, 8, !dbg !208
  %enum = or i64 %shl, 2, !dbg !208
  ret i64 %enum, !dbg !208
}

define i64 @mono_mk_generic_inst(i64 %0, i64 %1) !dbg !209 {
entry:
  %name = alloca i64, align 8, !dbg !208
  store i64 %0, ptr %name, align 8, !dbg !208
  %args = alloca i64, align 8, !dbg !208
  store i64 %1, ptr %args, align 8, !dbg !208
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !210
  %name1 = load i64, ptr %name, align 8, !dbg !210, !tbaa !16
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !210
  store i64 %name1, ptr %field, align 8, !dbg !210
  %args2 = load i64, ptr %args, align 8, !dbg !210, !tbaa !16
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !210
  store i64 %args2, ptr %field3, align 8, !dbg !210
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !210
  %shl = shl i64 %struct.i64, 8, !dbg !210
  %enum = or i64 %shl, 8, !dbg !210
  ret i64 %enum, !dbg !210
}

define i64 @mono_mk_struct(i64 %0) !dbg !211 {
entry:
  %name = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %name, align 8, !dbg !210
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !212
  %name1 = load i64, ptr %name, align 8, !dbg !212, !tbaa !16
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !212
  store i64 %name1, ptr %field, align 8, !dbg !212
  %call = call i64 @List.new(), !dbg !212
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !212
  store i64 %call, ptr %field2, align 8, !dbg !212
  %call3 = call i64 @List.new(), !dbg !212
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !212
  store i64 %call3, ptr %field4, align 8, !dbg !212
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !212
  %shl = shl i64 %struct.i64, 8, !dbg !212
  %enum = or i64 %shl, 5, !dbg !212
  ret i64 %enum, !dbg !212
}

define i64 @mono_mk_enum(i64 %0) !dbg !213 {
entry:
  %name = alloca i64, align 8, !dbg !212
  store i64 %0, ptr %name, align 8, !dbg !212
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !214
  %name1 = load i64, ptr %name, align 8, !dbg !214, !tbaa !16
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !214
  store i64 %name1, ptr %field, align 8, !dbg !214
  %call = call i64 @List.new(), !dbg !214
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !214
  store i64 %call, ptr %field2, align 8, !dbg !214
  %call3 = call i64 @List.new(), !dbg !214
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !214
  store i64 %call3, ptr %field4, align 8, !dbg !214
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !214
  %shl = shl i64 %struct.i64, 8, !dbg !214
  %enum = or i64 %shl, 6, !dbg !214
  ret i64 %enum, !dbg !214
}

define i64 @mono_mk_slice(i64 %0) !dbg !215 {
entry:
  %elem = alloca i64, align 8, !dbg !214
  store i64 %0, ptr %elem, align 8, !dbg !214
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64 }, ptr null, i32 1) to i32)), !dbg !216
  %elem1 = load i64, ptr %elem, align 8, !dbg !216, !tbaa !16
  %field = getelementptr inbounds nuw { i64 }, ptr %struct, i32 0, i32 0, !dbg !216
  store i64 %elem1, ptr %field, align 8, !dbg !216
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !216
  %shl = shl i64 %struct.i64, 8, !dbg !216
  %enum = or i64 %shl, 3, !dbg !216
  ret i64 %enum, !dbg !216
}

define i64 @mono_mk_array(i64 %0, i64 %1) !dbg !217 {
entry:
  %size = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %size, align 8, !dbg !216
  %elem = alloca i64, align 8, !dbg !216
  store i64 %1, ptr %elem, align 8, !dbg !216
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !218
  %size1 = load i64, ptr %size, align 8, !dbg !218, !tbaa !16
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !218
  store i64 %size1, ptr %field, align 8, !dbg !218
  %elem2 = load i64, ptr %elem, align 8, !dbg !218, !tbaa !16
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !218
  store i64 %elem2, ptr %field3, align 8, !dbg !218
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !218
  %shl = shl i64 %struct.i64, 8, !dbg !218
  %enum = or i64 %shl, 4, !dbg !218
  ret i64 %enum, !dbg !218
}

define i64 @mono_mk_mut_ref(i64 %0) !dbg !219 {
entry:
  %elem = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %elem, align 8, !dbg !218
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !220
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !220
  store i64 1, ptr %field, align 8, !dbg !220
  %elem1 = load i64, ptr %elem, align 8, !dbg !220, !tbaa !16
  %field2 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !220
  store i64 %elem1, ptr %field2, align 8, !dbg !220
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !220
  %shl = shl i64 %struct.i64, 8, !dbg !220
  %enum = or i64 %shl, 2, !dbg !220
  ret i64 %enum, !dbg !220
}

define i64 @mono_mk_func(i64 %0, i64 %1, i64 %2) !dbg !221 {
entry:
  %name = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %name, align 8, !dbg !220
  %params = alloca i64, align 8, !dbg !220
  store i64 %1, ptr %params, align 8, !dbg !220
  %ret = alloca i64, align 8, !dbg !220
  store i64 %2, ptr %ret, align 8, !dbg !220
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %name1 = load i64, ptr %name, align 8, !dbg !222, !tbaa !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !222
  store i64 %name1, ptr %field, align 8, !dbg !222
  %params2 = load i64, ptr %params, align 8, !dbg !222, !tbaa !16
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !222
  store i64 %params2, ptr %field3, align 8, !dbg !222
  %ret4 = load i64, ptr %ret, align 8, !dbg !222, !tbaa !16
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !222
  store i64 %ret4, ptr %field5, align 8, !dbg !222
  %call = call i64 @List.new(), !dbg !222
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !222
  store i64 %call, ptr %field6, align 8, !dbg !222
  %call7 = call i64 @List.new(), !dbg !222
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !222
  store i64 %call7, ptr %field8, align 8, !dbg !222
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !222
  %shl = shl i64 %struct.i64, 8, !dbg !222
  %enum = or i64 %shl, 7, !dbg !222
  ret i64 %enum, !dbg !222
}

define i64 @mono_mk_trait(i64 %0) !dbg !223 {
entry:
  %name = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %name, align 8, !dbg !222
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !224
  %name1 = load i64, ptr %name, align 8, !dbg !224, !tbaa !16
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !224
  store i64 %name1, ptr %field, align 8, !dbg !224
  %call = call i64 @List.new(), !dbg !224
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !224
  store i64 %call, ptr %field2, align 8, !dbg !224
  %call3 = call i64 @List.new(), !dbg !224
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !224
  store i64 %call3, ptr %field4, align 8, !dbg !224
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !224
  %shl = shl i64 %struct.i64, 8, !dbg !224
  %enum = or i64 %shl, 10, !dbg !224
  ret i64 %enum, !dbg !224
}

define i64 @mono_mk_error() !dbg !225 {
entry:
  ret i64 11, !dbg !226
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/mono.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mono_registry_new", linkageName: "mono_registry_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 23, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "mono_registry_add", linkageName: "mono_registry_add", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12, !13, !14}
!8 = !DILocalVariable(name: "joined", scope: !6, file: !1, line: 34, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 36, type: !9)
!11 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 37, type: !9)
!12 = !DILocalVariable(name: "existing_base", scope: !6, file: !1, line: 39, type: !9)
!13 = !DILocalVariable(name: "existing_args", scope: !6, file: !1, line: 40, type: !9)
!14 = !DILocalVariable(name: "mangled", scope: !6, file: !1, line: 49, type: !9)
!15 = !DILocation(line: 34, column: 5, scope: !6)
!16 = !{!17, !17, i64 0}
!17 = !{!"vela_i64", !18, i64 0}
!18 = !{!"omnipotent_char", !19, i64 0}
!19 = !{!"Vela TBAA"}
!20 = !DILocation(line: 34, scope: !6)
!21 = !DILocation(line: 36, column: 5, scope: !6)
!22 = !DILocation(line: 36, scope: !6)
!23 = !DILocation(line: 37, column: 5, scope: !6)
!24 = !DILocation(line: 37, scope: !6)
!25 = !DILocation(line: 38, column: 5, scope: !6)
!26 = !DILocation(line: 39, column: 9, scope: !6)
!27 = !DILocation(line: 39, scope: !6)
!28 = !DILocation(line: 40, column: 9, scope: !6)
!29 = !DILocation(line: 40, scope: !6)
!30 = !DILocation(line: 49, column: 5, scope: !6)
!31 = !DILocation(line: 49, scope: !6)
!32 = !DILocation(line: 53, column: 15, scope: !6)
!33 = !DILocation(line: 54, column: 5, scope: !6)
!34 = !DILocation(line: 43, column: 17, scope: !6)
!35 = !DILocation(line: 46, column: 11, scope: !6)
!36 = distinct !DISubprogram(name: "mono_join_args", linkageName: "mono_join_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40}
!38 = !DILocalVariable(name: "result", scope: !36, file: !1, line: 265, type: !9)
!39 = !DILocalVariable(name: "n", scope: !36, file: !1, line: 266, type: !9)
!40 = !DILocalVariable(name: "i", scope: !36, file: !1, line: 267, type: !9)
!41 = !DILocation(line: 258, column: 13, scope: !42)
!42 = distinct !DISubprogram(name: "mono_substitute_type", linkageName: "mono_substitute_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !43)
!43 = !{!44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57}
!44 = !DILocalVariable(name: "n", scope: !42, file: !1, line: 178, type: !9)
!45 = !DILocalVariable(name: "i", scope: !42, file: !1, line: 179, type: !9)
!46 = !DILocalVariable(name: "new_elem", scope: !42, file: !1, line: 190, type: !9)
!47 = !DILocalVariable(name: "new_elem", scope: !42, file: !1, line: 194, type: !9)
!48 = !DILocalVariable(name: "new_elem", scope: !42, file: !1, line: 198, type: !9)
!49 = !DILocalVariable(name: "new_args", scope: !42, file: !1, line: 202, type: !9)
!50 = !DILocalVariable(name: "n", scope: !42, file: !1, line: 203, type: !9)
!51 = !DILocalVariable(name: "i", scope: !42, file: !1, line: 204, type: !9)
!52 = !DILocalVariable(name: "substituted", scope: !42, file: !1, line: 206, type: !9)
!53 = !DILocalVariable(name: "new_params", scope: !42, file: !1, line: 213, type: !9)
!54 = !DILocalVariable(name: "np", scope: !42, file: !1, line: 214, type: !9)
!55 = !DILocalVariable(name: "i", scope: !42, file: !1, line: 215, type: !9)
!56 = !DILocalVariable(name: "substituted", scope: !42, file: !1, line: 217, type: !9)
!57 = !DILocalVariable(name: "new_ret", scope: !42, file: !1, line: 221, type: !9)
!58 = !DILocation(line: 265, column: 5, scope: !36)
!59 = !DILocation(line: 265, scope: !36)
!60 = !DILocation(line: 266, column: 5, scope: !36)
!61 = !DILocation(line: 266, scope: !36)
!62 = !DILocation(line: 267, column: 5, scope: !36)
!63 = !DILocation(line: 267, scope: !36)
!64 = !DILocation(line: 268, column: 5, scope: !36)
!65 = !DILocation(line: 275, column: 5, scope: !36)
!66 = !DILocation(line: 270, column: 20, scope: !36)
!67 = !DILocation(line: 272, column: 16, scope: !36)
!68 = !DILocation(line: 273, column: 11, scope: !36)
!69 = distinct !DISubprogram(name: "mono_mangle_name", linkageName: "mono_mangle_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73}
!71 = !DILocalVariable(name: "result", scope: !69, file: !1, line: 99, type: !9)
!72 = !DILocalVariable(name: "n", scope: !69, file: !1, line: 100, type: !9)
!73 = !DILocalVariable(name: "i", scope: !69, file: !1, line: 101, type: !9)
!74 = !DILocation(line: 92, column: 5, scope: !75)
!75 = distinct !DISubprogram(name: "mono_registry_get_args", linkageName: "mono_registry_get_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!76 = !DILocation(line: 99, column: 5, scope: !69)
!77 = !DILocation(line: 99, scope: !69)
!78 = !DILocation(line: 100, column: 5, scope: !69)
!79 = !DILocation(line: 100, scope: !69)
!80 = !DILocation(line: 101, column: 5, scope: !69)
!81 = !DILocation(line: 101, scope: !69)
!82 = !DILocation(line: 102, column: 5, scope: !69)
!83 = !DILocation(line: 109, column: 5, scope: !69)
!84 = !DILocation(line: 104, column: 20, scope: !69)
!85 = !DILocation(line: 106, column: 16, scope: !69)
!86 = !DILocation(line: 107, column: 11, scope: !69)
!87 = distinct !DISubprogram(name: "mono_registry_contains", linkageName: "mono_registry_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90, !91, !92, !93}
!89 = !DILocalVariable(name: "joined", scope: !87, file: !1, line: 59, type: !9)
!90 = !DILocalVariable(name: "i", scope: !87, file: !1, line: 60, type: !9)
!91 = !DILocalVariable(name: "n", scope: !87, file: !1, line: 61, type: !9)
!92 = !DILocalVariable(name: "existing_base", scope: !87, file: !1, line: 63, type: !9)
!93 = !DILocalVariable(name: "existing_args", scope: !87, file: !1, line: 64, type: !9)
!94 = !DILocation(line: 59, column: 5, scope: !87)
!95 = !DILocation(line: 59, scope: !87)
!96 = !DILocation(line: 60, column: 5, scope: !87)
!97 = !DILocation(line: 60, scope: !87)
!98 = !DILocation(line: 61, column: 5, scope: !87)
!99 = !DILocation(line: 61, scope: !87)
!100 = !DILocation(line: 62, column: 5, scope: !87)
!101 = !DILocation(line: 63, column: 9, scope: !87)
!102 = !DILocation(line: 63, scope: !87)
!103 = !DILocation(line: 64, column: 9, scope: !87)
!104 = !DILocation(line: 64, scope: !87)
!105 = !DILocation(line: 72, column: 5, scope: !87)
!106 = !DILocation(line: 67, column: 17, scope: !87)
!107 = !DILocation(line: 70, column: 11, scope: !87)
!108 = distinct !DISubprogram(name: "mono_registry_count", linkageName: "mono_registry_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 77, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "mono_registry_get_mangled", linkageName: "mono_registry_get_mangled", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 82, column: 5, scope: !110)
!112 = distinct !DISubprogram(name: "mono_registry_get_base", linkageName: "mono_registry_get_base", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 87, column: 5, scope: !112)
!114 = distinct !DISubprogram(name: "mono_type_name", linkageName: "mono_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117, !118, !119, !120, !121, !122, !123}
!116 = !DILocalVariable(name: "inner", scope: !114, file: !1, line: 128, type: !9)
!117 = !DILocalVariable(name: "inner", scope: !114, file: !1, line: 135, type: !9)
!118 = !DILocalVariable(name: "inner", scope: !114, file: !1, line: 139, type: !9)
!119 = !DILocalVariable(name: "result", scope: !114, file: !1, line: 140, type: !9)
!120 = !DILocalVariable(name: "result", scope: !114, file: !1, line: 149, type: !9)
!121 = !DILocalVariable(name: "n", scope: !114, file: !1, line: 150, type: !9)
!122 = !DILocalVariable(name: "i", scope: !114, file: !1, line: 151, type: !9)
!123 = !DILocalVariable(name: "arg_name", scope: !114, file: !1, line: 154, type: !9)
!124 = !DILocation(line: 167, column: 13, scope: !114)
!125 = !DILocation(line: 116, column: 13, scope: !114)
!126 = !DILocation(line: 119, column: 13, scope: !114)
!127 = !DILocation(line: 122, column: 13, scope: !114)
!128 = !DILocation(line: 125, column: 13, scope: !114)
!129 = !DILocation(line: 128, column: 13, scope: !114)
!130 = !DILocation(line: 128, scope: !114)
!131 = !DILocation(line: 132, column: 13, scope: !114)
!132 = !DILocation(line: 130, column: 17, scope: !114)
!133 = !DILocation(line: 135, column: 13, scope: !114)
!134 = !DILocation(line: 135, scope: !114)
!135 = !DILocation(line: 136, column: 13, scope: !114)
!136 = !DILocation(line: 139, column: 13, scope: !114)
!137 = !DILocation(line: 139, scope: !114)
!138 = !DILocation(line: 140, column: 13, scope: !114)
!139 = !DILocation(line: 140, scope: !114)
!140 = !DILocation(line: 141, column: 20, scope: !114)
!141 = !DILocation(line: 142, column: 20, scope: !114)
!142 = !DILocation(line: 143, column: 13, scope: !114)
!143 = !DILocation(line: 146, column: 13, scope: !114)
!144 = !DILocation(line: 149, column: 13, scope: !114)
!145 = !DILocation(line: 149, scope: !114)
!146 = !DILocation(line: 150, column: 13, scope: !114)
!147 = !DILocation(line: 150, scope: !114)
!148 = !DILocation(line: 151, column: 13, scope: !114)
!149 = !DILocation(line: 151, scope: !114)
!150 = !DILocation(line: 152, column: 13, scope: !114)
!151 = !DILocation(line: 158, column: 13, scope: !114)
!152 = !DILocation(line: 153, column: 24, scope: !114)
!153 = !DILocation(line: 154, column: 17, scope: !114)
!154 = !DILocation(line: 154, scope: !114)
!155 = !DILocation(line: 155, column: 24, scope: !114)
!156 = !DILocation(line: 156, column: 19, scope: !114)
!157 = !DILocation(line: 161, column: 13, scope: !114)
!158 = !DILocation(line: 164, column: 13, scope: !114)
!159 = !DILocation(line: 178, column: 13, scope: !42)
!160 = !DILocation(line: 178, scope: !42)
!161 = !DILocation(line: 179, column: 13, scope: !42)
!162 = !DILocation(line: 179, scope: !42)
!163 = !DILocation(line: 180, column: 13, scope: !42)
!164 = !DILocation(line: 187, column: 13, scope: !42)
!165 = !DILocation(line: 182, column: 21, scope: !42)
!166 = !DILocation(line: 184, column: 19, scope: !42)
!167 = !DILocation(line: 190, column: 13, scope: !42)
!168 = !DILocation(line: 190, scope: !42)
!169 = !DILocation(line: 191, column: 13, scope: !42)
!170 = !DILocation(line: 194, column: 13, scope: !42)
!171 = !DILocation(line: 194, scope: !42)
!172 = !DILocation(line: 195, column: 13, scope: !42)
!173 = !DILocation(line: 198, column: 13, scope: !42)
!174 = !DILocation(line: 198, scope: !42)
!175 = !DILocation(line: 199, column: 13, scope: !42)
!176 = !DILocation(line: 202, column: 13, scope: !42)
!177 = !DILocation(line: 202, scope: !42)
!178 = !DILocation(line: 203, column: 13, scope: !42)
!179 = !DILocation(line: 203, scope: !42)
!180 = !DILocation(line: 204, column: 13, scope: !42)
!181 = !DILocation(line: 204, scope: !42)
!182 = !DILocation(line: 205, column: 13, scope: !42)
!183 = !DILocation(line: 210, column: 13, scope: !42)
!184 = !DILocation(line: 206, column: 17, scope: !42)
!185 = !DILocation(line: 206, scope: !42)
!186 = !DILocation(line: 208, column: 19, scope: !42)
!187 = !DILocation(line: 213, column: 13, scope: !42)
!188 = !DILocation(line: 213, scope: !42)
!189 = !DILocation(line: 214, column: 13, scope: !42)
!190 = !DILocation(line: 214, scope: !42)
!191 = !DILocation(line: 215, column: 13, scope: !42)
!192 = !DILocation(line: 215, scope: !42)
!193 = !DILocation(line: 216, column: 13, scope: !42)
!194 = !DILocation(line: 222, column: 13, scope: !42)
!195 = !DILocation(line: 217, column: 17, scope: !42)
!196 = !DILocation(line: 217, scope: !42)
!197 = !DILocation(line: 219, column: 19, scope: !42)
!198 = !DILocation(line: 221, column: 13, scope: !42)
!199 = !DILocation(line: 221, scope: !42)
!200 = !DILocation(line: 231, column: 13, scope: !42)
!201 = !DILocation(line: 234, column: 13, scope: !42)
!202 = !DILocation(line: 237, column: 13, scope: !42)
!203 = !DILocation(line: 244, column: 13, scope: !42)
!204 = !DILocation(line: 251, column: 13, scope: !42)
!205 = distinct !DISubprogram(name: "mono_mk_type_param", linkageName: "mono_mk_type_param", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!206 = !DILocation(line: 280, column: 5, scope: !205)
!207 = distinct !DISubprogram(name: "mono_mk_ref", linkageName: "mono_mk_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!208 = !DILocation(line: 285, column: 5, scope: !207)
!209 = distinct !DISubprogram(name: "mono_mk_generic_inst", linkageName: "mono_mk_generic_inst", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!210 = !DILocation(line: 290, column: 5, scope: !209)
!211 = distinct !DISubprogram(name: "mono_mk_struct", linkageName: "mono_mk_struct", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!212 = !DILocation(line: 295, column: 5, scope: !211)
!213 = distinct !DISubprogram(name: "mono_mk_enum", linkageName: "mono_mk_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!214 = !DILocation(line: 300, column: 5, scope: !213)
!215 = distinct !DISubprogram(name: "mono_mk_slice", linkageName: "mono_mk_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = !DILocation(line: 305, column: 5, scope: !215)
!217 = distinct !DISubprogram(name: "mono_mk_array", linkageName: "mono_mk_array", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = !DILocation(line: 310, column: 5, scope: !217)
!219 = distinct !DISubprogram(name: "mono_mk_mut_ref", linkageName: "mono_mk_mut_ref", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!220 = !DILocation(line: 315, column: 5, scope: !219)
!221 = distinct !DISubprogram(name: "mono_mk_func", linkageName: "mono_mk_func", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 320, column: 5, scope: !221)
!223 = distinct !DISubprogram(name: "mono_mk_trait", linkageName: "mono_mk_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!224 = !DILocation(line: 325, column: 5, scope: !223)
!225 = distinct !DISubprogram(name: "mono_mk_error", linkageName: "mono_mk_error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!226 = !DILocation(line: 330, column: 5, scope: !225)
