; ModuleID = 'bootstrap/stage2/src/checker/mono_trait.vl'
source_filename = "bootstrap/stage2/src/checker/mono_trait.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @str_eq(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @MonoTraitResolver.__field_get_impl_type_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %impl_type_names = load i64, ptr %f.ptr, align 8
  ret i64 %impl_type_names
}

define i64 @MonoTraitResolver.__field_set_impl_type_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoTraitResolver.__field_get_impl_trait_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %impl_trait_names = load i64, ptr %f.ptr, align 8
  ret i64 %impl_trait_names
}

define i64 @MonoTraitResolver.__field_set_impl_trait_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoTraitResolver.__field_get_impl_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %impl_count = load i64, ptr %f.ptr, align 8
  ret i64 %impl_count
}

define i64 @MonoTraitResolver.__field_set_impl_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoTraitResolver.__field_get_method_type_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %method_type_names = load i64, ptr %f.ptr, align 8
  ret i64 %method_type_names
}

define i64 @MonoTraitResolver.__field_set_method_type_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoTraitResolver.__field_get_method_trait_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %method_trait_names = load i64, ptr %f.ptr, align 8
  ret i64 %method_trait_names
}

define i64 @MonoTraitResolver.__field_set_method_trait_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoTraitResolver.__field_get_method_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %method_names = load i64, ptr %f.ptr, align 8
  ret i64 %method_names
}

define i64 @MonoTraitResolver.__field_set_method_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MonoTraitResolver.__field_get_method_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %method_count = load i64, ptr %f.ptr, align 8
  ret i64 %method_count
}

define i64 @MonoTraitResolver.__field_set_method_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @mono_trait_resolver_new() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field, align 8, !dbg !5
  %call1 = call i64 @List.new(), !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %call1, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 0, ptr %field3, align 8, !dbg !5
  %call4 = call i64 @List.new(), !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %call4, ptr %field5, align 8, !dbg !5
  %call6 = call i64 @List.new(), !dbg !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %call6, ptr %field7, align 8, !dbg !5
  %call8 = call i64 @List.new(), !dbg !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 %call8, ptr %field9, align 8, !dbg !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field10, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @mono_trait_register_impl(i64 %0, i64 %1, i64 %2) !dbg !6 {
entry:
  %resolver = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %resolver, align 8, !dbg !5
  %type_name = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %type_name, align 8, !dbg !5
  %trait_name = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %trait_name, align 8, !dbg !5
  %i = alloca i64, align 8, !dbg !13
  store i64 0, ptr %i, align 8, !dbg !13, !tbaa !14
    #dbg_declare(ptr %i, !8, !DIExpression(), !18)
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !19, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !19
  %impl_count = load i64, ptr %field, align 8, !dbg !19
  %n = alloca i64, align 8, !dbg !19
  store i64 %impl_count, ptr %n, align 8, !dbg !19
    #dbg_declare(ptr %n, !10, !DIExpression(), !20)
  br label %while.cond, !dbg !21

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !21, !tbaa !14
  %lt = icmp slt i64 %i2, %impl_count, !dbg !21
  %lt.i64 = zext i1 %lt to i64, !dbg !21
  %cond = trunc i64 %lt.i64 to i1, !dbg !21
  br i1 %cond, label %while.body, label %while.end, !dbg !21

while.body:                                       ; preds = %while.cond
  %resolver3 = load i64, ptr %resolver, align 8, !dbg !22, !tbaa !14
  %s.ptr4 = inttoptr i64 %resolver3 to ptr, !dbg !22
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !22
  %impl_type_names = load i64, ptr %field5, align 8, !dbg !22
  %i6 = load i64, ptr %i, align 8, !dbg !22, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %impl_type_names, i64 %i6), !dbg !22
  %existing_type = alloca i64, align 8, !dbg !22
  store i64 %tget, ptr %existing_type, align 8, !dbg !22
    #dbg_declare(ptr %existing_type, !11, !DIExpression(), !23)
  %resolver7 = load i64, ptr %resolver, align 8, !dbg !24, !tbaa !14
  %s.ptr8 = inttoptr i64 %resolver7 to ptr, !dbg !24
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !24
  %impl_trait_names = load i64, ptr %field9, align 8, !dbg !24
  %i10 = load i64, ptr %i, align 8, !dbg !24, !tbaa !14
  %tget11 = call i64 @__typed_list_get_8(i64 %impl_trait_names, i64 %i10), !dbg !24
  %existing_trait = alloca i64, align 8, !dbg !24
  store i64 %tget11, ptr %existing_trait, align 8, !dbg !24
    #dbg_declare(ptr %existing_trait, !12, !DIExpression(), !25)
  %type_name12 = load i64, ptr %type_name, align 8, !dbg !24, !tbaa !14
  %call = call i64 @str_eq(i64 %tget, i64 %type_name12), !dbg !24
  %cond13 = trunc i64 %call to i1, !dbg !24
  br i1 %cond13, label %then, label %else, !dbg !24

while.end:                                        ; preds = %while.cond
  %resolver21 = load i64, ptr %resolver, align 8, !dbg !26, !tbaa !14
  %s.ptr22 = inttoptr i64 %resolver21 to ptr, !dbg !26
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !26
  %impl_type_names24 = load i64, ptr %field23, align 8, !dbg !26
  %type_name25 = load i64, ptr %type_name, align 8, !dbg !26, !tbaa !14
  %call26 = call i64 @List.push(i64 %impl_type_names24, i64 %type_name25), !dbg !26
  %resolver27 = load i64, ptr %resolver, align 8, !dbg !26, !tbaa !14
  %s.ptr28 = inttoptr i64 %resolver27 to ptr, !dbg !26
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !26
  %impl_trait_names30 = load i64, ptr %field29, align 8, !dbg !26
  %trait_name31 = load i64, ptr %trait_name, align 8, !dbg !26, !tbaa !14
  %call32 = call i64 @List.push(i64 %impl_trait_names30, i64 %trait_name31), !dbg !26
  %resolver33 = load i64, ptr %resolver, align 8, !dbg !27, !tbaa !14
  %s.ptr34 = inttoptr i64 %resolver33 to ptr, !dbg !27
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !27
  %impl_count36 = load i64, ptr %field35, align 8, !dbg !27
  %add37 = add i64 %impl_count36, 1, !dbg !27
  %resolver38 = load i64, ptr %resolver, align 8, !dbg !27, !tbaa !14
  %s.ptr39 = inttoptr i64 %resolver38 to ptr, !dbg !27
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !27
  store i64 %add37, ptr %field40, align 8, !dbg !27
  ret i64 0, !dbg !28

then:                                             ; preds = %while.body
  %trait_name14 = load i64, ptr %trait_name, align 8, !dbg !24, !tbaa !14
  %call15 = call i64 @str_eq(i64 %tget11, i64 %trait_name14), !dbg !24
  %cond16 = trunc i64 %call15 to i1, !dbg !24
  br i1 %cond16, label %then17, label %else18, !dbg !24

else:                                             ; preds = %while.body
  br label %merge, !dbg !29

merge:                                            ; preds = %else, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else ], !dbg !29
  %i20 = load i64, ptr %i, align 8, !dbg !26, !tbaa !14
  %add = add i64 %i20, 1, !dbg !26
  store i64 %add, ptr %i, align 8, !dbg !26, !tbaa !14
  br label %while.cond, !dbg !26

then17:                                           ; preds = %then
  ret i64 0, !dbg !29

else18:                                           ; preds = %then
  br label %merge19, !dbg !29

merge19:                                          ; preds = %else18
  br label %merge, !dbg !29
}

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @List.push(i64, i64)

define i64 @mono_trait_register_method(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !30 {
entry:
  %resolver = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %resolver, align 8, !dbg !28
  %type_name = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %type_name, align 8, !dbg !28
  %trait_name = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %trait_name, align 8, !dbg !28
  %method_name = alloca i64, align 8, !dbg !28
  store i64 %3, ptr %method_name, align 8, !dbg !28
  %i = alloca i64, align 8, !dbg !37
  store i64 0, ptr %i, align 8, !dbg !37, !tbaa !14
    #dbg_declare(ptr %i, !32, !DIExpression(), !38)
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !39, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !39
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !39
  %method_count = load i64, ptr %field, align 8, !dbg !39
  %n = alloca i64, align 8, !dbg !39
  store i64 %method_count, ptr %n, align 8, !dbg !39
    #dbg_declare(ptr %n, !33, !DIExpression(), !40)
  br label %while.cond, !dbg !41

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !41, !tbaa !14
  %lt = icmp slt i64 %i2, %method_count, !dbg !41
  %lt.i64 = zext i1 %lt to i64, !dbg !41
  %cond = trunc i64 %lt.i64 to i1, !dbg !41
  br i1 %cond, label %while.body, label %while.end, !dbg !41

while.body:                                       ; preds = %while.cond
  %resolver3 = load i64, ptr %resolver, align 8, !dbg !42, !tbaa !14
  %s.ptr4 = inttoptr i64 %resolver3 to ptr, !dbg !42
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !42
  %method_type_names = load i64, ptr %field5, align 8, !dbg !42
  %i6 = load i64, ptr %i, align 8, !dbg !42, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %method_type_names, i64 %i6), !dbg !42
  %existing_type = alloca i64, align 8, !dbg !42
  store i64 %tget, ptr %existing_type, align 8, !dbg !42
    #dbg_declare(ptr %existing_type, !34, !DIExpression(), !43)
  %resolver7 = load i64, ptr %resolver, align 8, !dbg !44, !tbaa !14
  %s.ptr8 = inttoptr i64 %resolver7 to ptr, !dbg !44
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 4, !dbg !44
  %method_trait_names = load i64, ptr %field9, align 8, !dbg !44
  %i10 = load i64, ptr %i, align 8, !dbg !44, !tbaa !14
  %tget11 = call i64 @__typed_list_get_8(i64 %method_trait_names, i64 %i10), !dbg !44
  %existing_trait = alloca i64, align 8, !dbg !44
  store i64 %tget11, ptr %existing_trait, align 8, !dbg !44
    #dbg_declare(ptr %existing_trait, !35, !DIExpression(), !45)
  %resolver12 = load i64, ptr %resolver, align 8, !dbg !46, !tbaa !14
  %s.ptr13 = inttoptr i64 %resolver12 to ptr, !dbg !46
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !46
  %method_names = load i64, ptr %field14, align 8, !dbg !46
  %i15 = load i64, ptr %i, align 8, !dbg !46, !tbaa !14
  %tget16 = call i64 @__typed_list_get_8(i64 %method_names, i64 %i15), !dbg !46
  %existing_method = alloca i64, align 8, !dbg !46
  store i64 %tget16, ptr %existing_method, align 8, !dbg !46
    #dbg_declare(ptr %existing_method, !36, !DIExpression(), !47)
  %type_name17 = load i64, ptr %type_name, align 8, !dbg !46, !tbaa !14
  %call = call i64 @str_eq(i64 %tget, i64 %type_name17), !dbg !46
  %cond18 = trunc i64 %call to i1, !dbg !46
  br i1 %cond18, label %then, label %else, !dbg !46

while.end:                                        ; preds = %while.cond
  %resolver33 = load i64, ptr %resolver, align 8, !dbg !48, !tbaa !14
  %s.ptr34 = inttoptr i64 %resolver33 to ptr, !dbg !48
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 3, !dbg !48
  %method_type_names36 = load i64, ptr %field35, align 8, !dbg !48
  %type_name37 = load i64, ptr %type_name, align 8, !dbg !48, !tbaa !14
  %call38 = call i64 @List.push(i64 %method_type_names36, i64 %type_name37), !dbg !48
  %resolver39 = load i64, ptr %resolver, align 8, !dbg !48, !tbaa !14
  %s.ptr40 = inttoptr i64 %resolver39 to ptr, !dbg !48
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !48
  %method_trait_names42 = load i64, ptr %field41, align 8, !dbg !48
  %trait_name43 = load i64, ptr %trait_name, align 8, !dbg !48, !tbaa !14
  %call44 = call i64 @List.push(i64 %method_trait_names42, i64 %trait_name43), !dbg !48
  %resolver45 = load i64, ptr %resolver, align 8, !dbg !48, !tbaa !14
  %s.ptr46 = inttoptr i64 %resolver45 to ptr, !dbg !48
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 5, !dbg !48
  %method_names48 = load i64, ptr %field47, align 8, !dbg !48
  %method_name49 = load i64, ptr %method_name, align 8, !dbg !48, !tbaa !14
  %call50 = call i64 @List.push(i64 %method_names48, i64 %method_name49), !dbg !48
  %resolver51 = load i64, ptr %resolver, align 8, !dbg !49, !tbaa !14
  %s.ptr52 = inttoptr i64 %resolver51 to ptr, !dbg !49
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 6, !dbg !49
  %method_count54 = load i64, ptr %field53, align 8, !dbg !49
  %add55 = add i64 %method_count54, 1, !dbg !49
  %resolver56 = load i64, ptr %resolver, align 8, !dbg !49, !tbaa !14
  %s.ptr57 = inttoptr i64 %resolver56 to ptr, !dbg !49
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 6, !dbg !49
  store i64 %add55, ptr %field58, align 8, !dbg !49
  ret i64 0, !dbg !50

then:                                             ; preds = %while.body
  %trait_name19 = load i64, ptr %trait_name, align 8, !dbg !46, !tbaa !14
  %call20 = call i64 @str_eq(i64 %tget11, i64 %trait_name19), !dbg !46
  %cond21 = trunc i64 %call20 to i1, !dbg !46
  br i1 %cond21, label %then22, label %else23, !dbg !46

else:                                             ; preds = %while.body
  br label %merge, !dbg !51

merge:                                            ; preds = %else, %merge24
  %ifval31 = phi i64 [ %ifval, %merge24 ], [ 0, %else ], !dbg !51
  %i32 = load i64, ptr %i, align 8, !dbg !48, !tbaa !14
  %add = add i64 %i32, 1, !dbg !48
  store i64 %add, ptr %i, align 8, !dbg !48, !tbaa !14
  br label %while.cond, !dbg !48

then22:                                           ; preds = %then
  %method_name25 = load i64, ptr %method_name, align 8, !dbg !46, !tbaa !14
  %call26 = call i64 @str_eq(i64 %tget16, i64 %method_name25), !dbg !46
  %cond27 = trunc i64 %call26 to i1, !dbg !46
  br i1 %cond27, label %then28, label %else29, !dbg !46

else23:                                           ; preds = %then
  br label %merge24, !dbg !51

merge24:                                          ; preds = %else23, %merge30
  %ifval = phi i64 [ 0, %merge30 ], [ 0, %else23 ], !dbg !51
  br label %merge, !dbg !51

then28:                                           ; preds = %then22
  ret i64 0, !dbg !51

else29:                                           ; preds = %then22
  br label %merge30, !dbg !51

merge30:                                          ; preds = %else29
  br label %merge24, !dbg !51
}

define i64 @mono_trait_has_impl(i64 %0, i64 %1, i64 %2) !dbg !52 {
entry:
  %resolver = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %resolver, align 8, !dbg !50
  %type_name = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %type_name, align 8, !dbg !50
  %trait_name = alloca i64, align 8, !dbg !50
  store i64 %2, ptr %trait_name, align 8, !dbg !50
  %i = alloca i64, align 8, !dbg !58
  store i64 0, ptr %i, align 8, !dbg !58, !tbaa !14
    #dbg_declare(ptr %i, !54, !DIExpression(), !59)
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !60, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !60
  %impl_count = load i64, ptr %field, align 8, !dbg !60
  %n = alloca i64, align 8, !dbg !60
  store i64 %impl_count, ptr %n, align 8, !dbg !60
    #dbg_declare(ptr %n, !55, !DIExpression(), !61)
  br label %while.cond, !dbg !62

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !62, !tbaa !14
  %lt = icmp slt i64 %i2, %impl_count, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  %resolver3 = load i64, ptr %resolver, align 8, !dbg !63, !tbaa !14
  %s.ptr4 = inttoptr i64 %resolver3 to ptr, !dbg !63
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !63
  %impl_type_names = load i64, ptr %field5, align 8, !dbg !63
  %i6 = load i64, ptr %i, align 8, !dbg !63, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %impl_type_names, i64 %i6), !dbg !63
  %existing_type = alloca i64, align 8, !dbg !63
  store i64 %tget, ptr %existing_type, align 8, !dbg !63
    #dbg_declare(ptr %existing_type, !56, !DIExpression(), !64)
  %resolver7 = load i64, ptr %resolver, align 8, !dbg !65, !tbaa !14
  %s.ptr8 = inttoptr i64 %resolver7 to ptr, !dbg !65
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !65
  %impl_trait_names = load i64, ptr %field9, align 8, !dbg !65
  %i10 = load i64, ptr %i, align 8, !dbg !65, !tbaa !14
  %tget11 = call i64 @__typed_list_get_8(i64 %impl_trait_names, i64 %i10), !dbg !65
  %existing_trait = alloca i64, align 8, !dbg !65
  store i64 %tget11, ptr %existing_trait, align 8, !dbg !65
    #dbg_declare(ptr %existing_trait, !57, !DIExpression(), !66)
  %type_name12 = load i64, ptr %type_name, align 8, !dbg !65, !tbaa !14
  %call = call i64 @str_eq(i64 %tget, i64 %type_name12), !dbg !65
  %cond13 = trunc i64 %call to i1, !dbg !65
  br i1 %cond13, label %then, label %else, !dbg !65

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !67

then:                                             ; preds = %while.body
  %trait_name14 = load i64, ptr %trait_name, align 8, !dbg !65, !tbaa !14
  %call15 = call i64 @str_eq(i64 %tget11, i64 %trait_name14), !dbg !65
  %cond16 = trunc i64 %call15 to i1, !dbg !65
  br i1 %cond16, label %then17, label %else18, !dbg !65

else:                                             ; preds = %while.body
  br label %merge, !dbg !68

merge:                                            ; preds = %else, %merge19
  %ifval = phi i64 [ 0, %merge19 ], [ 0, %else ], !dbg !68
  %i20 = load i64, ptr %i, align 8, !dbg !69, !tbaa !14
  %add = add i64 %i20, 1, !dbg !69
  store i64 %add, ptr %i, align 8, !dbg !69, !tbaa !14
  br label %while.cond, !dbg !69

then17:                                           ; preds = %then
  ret i64 1, !dbg !68

else18:                                           ; preds = %then
  br label %merge19, !dbg !68

merge19:                                          ; preds = %else18
  br label %merge, !dbg !68
}

define i64 @mono_trait_get_impl_count(i64 %0) !dbg !70 {
entry:
  %resolver = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %resolver, align 8, !dbg !67
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !71, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !71
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !71
  %impl_count = load i64, ptr %field, align 8, !dbg !71
  ret i64 %impl_count, !dbg !71
}

define i64 @mono_trait_get_method_count(i64 %0) !dbg !72 {
entry:
  %resolver = alloca i64, align 8, !dbg !71
  store i64 %0, ptr %resolver, align 8, !dbg !71
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !73, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !73
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !73
  %method_count = load i64, ptr %field, align 8, !dbg !73
  ret i64 %method_count, !dbg !73
}

define i64 @mono_trait_resolve_method(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !74 {
entry:
  %resolver = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %resolver, align 8, !dbg !73
  %concrete_type = alloca i64, align 8, !dbg !73
  store i64 %1, ptr %concrete_type, align 8, !dbg !73
  %trait_name = alloca i64, align 8, !dbg !73
  store i64 %2, ptr %trait_name, align 8, !dbg !73
  %method_name = alloca i64, align 8, !dbg !73
  store i64 %3, ptr %method_name, align 8, !dbg !73
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !84, !tbaa !14
  %concrete_type2 = load i64, ptr %concrete_type, align 8, !dbg !84, !tbaa !14
  %trait_name3 = load i64, ptr %trait_name, align 8, !dbg !84, !tbaa !14
  %call = call i64 @mono_trait_has_impl(i64 %resolver1, i64 %concrete_type2, i64 %trait_name3), !dbg !84
  %has = alloca i64, align 8, !dbg !84
  store i64 %call, ptr %has, align 8, !dbg !84
    #dbg_declare(ptr %has, !76, !DIExpression(), !85)
  %eq = icmp eq i64 %call, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !86

else:                                             ; preds = %entry
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !87
  store i64 0, ptr %i, align 8, !dbg !87, !tbaa !14
    #dbg_declare(ptr %i, !77, !DIExpression(), !88)
  %resolver4 = load i64, ptr %resolver, align 8, !dbg !89, !tbaa !14
  %s.ptr = inttoptr i64 %resolver4 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !89
  %method_count = load i64, ptr %field, align 8, !dbg !89
  %n = alloca i64, align 8, !dbg !89
  store i64 %method_count, ptr %n, align 8, !dbg !89
    #dbg_declare(ptr %n, !78, !DIExpression(), !90)
  br label %while.cond, !dbg !91

while.cond:                                       ; preds = %merge26, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !91, !tbaa !14
  %lt = icmp slt i64 %i5, %method_count, !dbg !91
  %lt.i64 = zext i1 %lt to i64, !dbg !91
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !91
  br i1 %cond6, label %while.body, label %while.end, !dbg !91

while.body:                                       ; preds = %while.cond
  %resolver7 = load i64, ptr %resolver, align 8, !dbg !92, !tbaa !14
  %s.ptr8 = inttoptr i64 %resolver7 to ptr, !dbg !92
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !92
  %method_type_names = load i64, ptr %field9, align 8, !dbg !92
  %i10 = load i64, ptr %i, align 8, !dbg !92, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %method_type_names, i64 %i10), !dbg !92
  %mt = alloca i64, align 8, !dbg !92
  store i64 %tget, ptr %mt, align 8, !dbg !92
    #dbg_declare(ptr %mt, !79, !DIExpression(), !93)
  %resolver11 = load i64, ptr %resolver, align 8, !dbg !94, !tbaa !14
  %s.ptr12 = inttoptr i64 %resolver11 to ptr, !dbg !94
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !94
  %method_trait_names = load i64, ptr %field13, align 8, !dbg !94
  %i14 = load i64, ptr %i, align 8, !dbg !94, !tbaa !14
  %tget15 = call i64 @__typed_list_get_8(i64 %method_trait_names, i64 %i14), !dbg !94
  %mtr = alloca i64, align 8, !dbg !94
  store i64 %tget15, ptr %mtr, align 8, !dbg !94
    #dbg_declare(ptr %mtr, !80, !DIExpression(), !95)
  %resolver16 = load i64, ptr %resolver, align 8, !dbg !96, !tbaa !14
  %s.ptr17 = inttoptr i64 %resolver16 to ptr, !dbg !96
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 5, !dbg !96
  %method_names = load i64, ptr %field18, align 8, !dbg !96
  %i19 = load i64, ptr %i, align 8, !dbg !96, !tbaa !14
  %tget20 = call i64 @__typed_list_get_8(i64 %method_names, i64 %i19), !dbg !96
  %mn = alloca i64, align 8, !dbg !96
  store i64 %tget20, ptr %mn, align 8, !dbg !96
    #dbg_declare(ptr %mn, !81, !DIExpression(), !97)
  %concrete_type21 = load i64, ptr %concrete_type, align 8, !dbg !96, !tbaa !14
  %call22 = call i64 @str_eq(i64 %tget, i64 %concrete_type21), !dbg !96
  %cond23 = trunc i64 %call22 to i1, !dbg !96
  br i1 %cond23, label %then24, label %else25, !dbg !96

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !98

then24:                                           ; preds = %while.body
  %trait_name27 = load i64, ptr %trait_name, align 8, !dbg !96, !tbaa !14
  %call28 = call i64 @str_eq(i64 %tget15, i64 %trait_name27), !dbg !96
  %cond29 = trunc i64 %call28 to i1, !dbg !96
  br i1 %cond29, label %then30, label %else31, !dbg !96

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !99

merge26:                                          ; preds = %else25, %merge32
  %ifval43 = phi i64 [ %ifval, %merge32 ], [ 0, %else25 ], !dbg !99
  %i44 = load i64, ptr %i, align 8, !dbg !100, !tbaa !14
  %add = add i64 %i44, 1, !dbg !100
  store i64 %add, ptr %i, align 8, !dbg !100, !tbaa !14
  br label %while.cond, !dbg !100

then30:                                           ; preds = %then24
  %method_name33 = load i64, ptr %method_name, align 8, !dbg !96, !tbaa !14
  %call34 = call i64 @str_eq(i64 %tget20, i64 %method_name33), !dbg !96
  %cond35 = trunc i64 %call34 to i1, !dbg !96
  br i1 %cond35, label %then36, label %else37, !dbg !96

else31:                                           ; preds = %then24
  br label %merge32, !dbg !99

merge32:                                          ; preds = %else31, %merge38
  %ifval = phi i64 [ 0, %merge38 ], [ 0, %else31 ], !dbg !99
  br label %merge26, !dbg !99

then36:                                           ; preds = %then30
  %method_name39 = load i64, ptr %method_name, align 8, !dbg !101, !tbaa !14
  %call40 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %method_name39), !dbg !101
  %dot_method = alloca i64, align 8, !dbg !101
  store i64 %call40, ptr %dot_method, align 8, !dbg !101
    #dbg_declare(ptr %dot_method, !82, !DIExpression(), !102)
  %concrete_type41 = load i64, ptr %concrete_type, align 8, !dbg !103, !tbaa !14
  %call42 = call i64 @__vela_string_concat(i64 %concrete_type41, i64 %call40), !dbg !103
  %symbol = alloca i64, align 8, !dbg !103
  store i64 %call42, ptr %symbol, align 8, !dbg !103
    #dbg_declare(ptr %symbol, !83, !DIExpression(), !104)
  ret i64 %call42, !dbg !99

else37:                                           ; preds = %then30
  br label %merge38, !dbg !99

merge38:                                          ; preds = %else37
  br label %merge32, !dbg !99
}

define i64 @mono_trait_resolve_all(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !105 {
entry:
  %resolver = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %resolver, align 8, !dbg !98
  %param_name = alloca i64, align 8, !dbg !98
  store i64 %1, ptr %param_name, align 8, !dbg !98
  %concrete_type = alloca i64, align 8, !dbg !98
  store i64 %2, ptr %concrete_type, align 8, !dbg !98
  %trait_name = alloca i64, align 8, !dbg !98
  store i64 %3, ptr %trait_name, align 8, !dbg !98
  %methods = alloca i64, align 8, !dbg !98
  store i64 %4, ptr %methods, align 8, !dbg !98
  %results = alloca i64, align 8, !dbg !112
  %call = call i64 @List.new(), !dbg !112
  store i64 %call, ptr %results, align 8, !dbg !112, !tbaa !14
    #dbg_declare(ptr %results, !107, !DIExpression(), !113)
  %methods1 = load i64, ptr %methods, align 8, !dbg !114, !tbaa !14
  %tlen = call i64 @__typed_list_len(i64 %methods1), !dbg !114
  %n = alloca i64, align 8, !dbg !114
  store i64 %tlen, ptr %n, align 8, !dbg !114
    #dbg_declare(ptr %n, !108, !DIExpression(), !115)
  %i = alloca i64, align 8, !dbg !116
  store i64 0, ptr %i, align 8, !dbg !116, !tbaa !14
    #dbg_declare(ptr %i, !109, !DIExpression(), !117)
  br label %while.cond, !dbg !118

while.cond:                                       ; preds = %while.body, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !118, !tbaa !14
  %lt = icmp slt i64 %i2, %tlen, !dbg !118
  %lt.i64 = zext i1 %lt to i64, !dbg !118
  %cond = trunc i64 %lt.i64 to i1, !dbg !118
  br i1 %cond, label %while.body, label %while.end, !dbg !118

while.body:                                       ; preds = %while.cond
  %methods3 = load i64, ptr %methods, align 8, !dbg !119, !tbaa !14
  %i4 = load i64, ptr %i, align 8, !dbg !119, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %methods3, i64 %i4), !dbg !119
  %method_name = alloca i64, align 8, !dbg !119
  store i64 %tget, ptr %method_name, align 8, !dbg !119
    #dbg_declare(ptr %method_name, !110, !DIExpression(), !120)
  %resolver5 = load i64, ptr %resolver, align 8, !dbg !121, !tbaa !14
  %concrete_type6 = load i64, ptr %concrete_type, align 8, !dbg !121, !tbaa !14
  %trait_name7 = load i64, ptr %trait_name, align 8, !dbg !121, !tbaa !14
  %call8 = call i64 @mono_trait_resolve_method(i64 %resolver5, i64 %concrete_type6, i64 %trait_name7, i64 %tget), !dbg !121
  %resolved = alloca i64, align 8, !dbg !121
  store i64 %call8, ptr %resolved, align 8, !dbg !121
    #dbg_declare(ptr %resolved, !111, !DIExpression(), !122)
  %results9 = load i64, ptr %results, align 8, !dbg !121, !tbaa !14
  %call10 = call i64 @List.push(i64 %results9, i64 %call8), !dbg !121
  %i11 = load i64, ptr %i, align 8, !dbg !123, !tbaa !14
  %add = add i64 %i11, 1, !dbg !123
  store i64 %add, ptr %i, align 8, !dbg !123, !tbaa !14
  br label %while.cond, !dbg !123

while.end:                                        ; preds = %while.cond
  %results12 = load i64, ptr %results, align 8, !dbg !124, !tbaa !14
  ret i64 %results12, !dbg !124
}

declare i64 @__typed_list_len(i64)

define i64 @mono_trait_get_impl_type(i64 %0, i64 %1) !dbg !125 {
entry:
  %resolver = alloca i64, align 8, !dbg !124
  store i64 %0, ptr %resolver, align 8, !dbg !124
  %idx = alloca i64, align 8, !dbg !124
  store i64 %1, ptr %idx, align 8, !dbg !124
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !126, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !126
  %impl_type_names = load i64, ptr %field, align 8, !dbg !126
  %idx2 = load i64, ptr %idx, align 8, !dbg !126, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %impl_type_names, i64 %idx2), !dbg !126
  ret i64 %tget, !dbg !126
}

define i64 @mono_trait_get_impl_trait(i64 %0, i64 %1) !dbg !127 {
entry:
  %resolver = alloca i64, align 8, !dbg !126
  store i64 %0, ptr %resolver, align 8, !dbg !126
  %idx = alloca i64, align 8, !dbg !126
  store i64 %1, ptr %idx, align 8, !dbg !126
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !128, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !128
  %impl_trait_names = load i64, ptr %field, align 8, !dbg !128
  %idx2 = load i64, ptr %idx, align 8, !dbg !128, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %impl_trait_names, i64 %idx2), !dbg !128
  ret i64 %tget, !dbg !128
}

define i64 @mono_trait_get_method_at(i64 %0, i64 %1) !dbg !129 {
entry:
  %resolver = alloca i64, align 8, !dbg !128
  store i64 %0, ptr %resolver, align 8, !dbg !128
  %idx = alloca i64, align 8, !dbg !128
  store i64 %1, ptr %idx, align 8, !dbg !128
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !130, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !130
  %method_names = load i64, ptr %field, align 8, !dbg !130
  %idx2 = load i64, ptr %idx, align 8, !dbg !130, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %method_names, i64 %idx2), !dbg !130
  ret i64 %tget, !dbg !130
}

define i64 @mono_trait_get_method_type_at(i64 %0, i64 %1) !dbg !131 {
entry:
  %resolver = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %resolver, align 8, !dbg !130
  %idx = alloca i64, align 8, !dbg !130
  store i64 %1, ptr %idx, align 8, !dbg !130
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !132, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !132
  %method_type_names = load i64, ptr %field, align 8, !dbg !132
  %idx2 = load i64, ptr %idx, align 8, !dbg !132, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %method_type_names, i64 %idx2), !dbg !132
  ret i64 %tget, !dbg !132
}

define i64 @mono_trait_get_method_trait_at(i64 %0, i64 %1) !dbg !133 {
entry:
  %resolver = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %resolver, align 8, !dbg !132
  %idx = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %idx, align 8, !dbg !132
  %resolver1 = load i64, ptr %resolver, align 8, !dbg !134, !tbaa !14
  %s.ptr = inttoptr i64 %resolver1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !134
  %method_trait_names = load i64, ptr %field, align 8, !dbg !134
  %idx2 = load i64, ptr %idx, align 8, !dbg !134, !tbaa !14
  %tget = call i64 @__typed_list_get_8(i64 %method_trait_names, i64 %idx2), !dbg !134
  ret i64 %tget, !dbg !134
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/checker/mono_trait.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mono_trait_resolver_new", linkageName: "mono_trait_resolver_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 26, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "mono_trait_register_impl", linkageName: "mono_trait_register_impl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11, !12}
!8 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 40, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "n", scope: !6, file: !1, line: 41, type: !9)
!11 = !DILocalVariable(name: "existing_type", scope: !6, file: !1, line: 43, type: !9)
!12 = !DILocalVariable(name: "existing_trait", scope: !6, file: !1, line: 44, type: !9)
!13 = !DILocation(line: 40, column: 5, scope: !6)
!14 = !{!15, !15, i64 0}
!15 = !{!"vela_i64", !16, i64 0}
!16 = !{!"omnipotent_char", !17, i64 0}
!17 = !{!"Vela TBAA"}
!18 = !DILocation(line: 40, scope: !6)
!19 = !DILocation(line: 41, column: 5, scope: !6)
!20 = !DILocation(line: 41, scope: !6)
!21 = !DILocation(line: 42, column: 5, scope: !6)
!22 = !DILocation(line: 43, column: 9, scope: !6)
!23 = !DILocation(line: 43, scope: !6)
!24 = !DILocation(line: 44, column: 9, scope: !6)
!25 = !DILocation(line: 44, scope: !6)
!26 = !DILocation(line: 50, column: 11, scope: !6)
!27 = !DILocation(line: 54, column: 25, scope: !6)
!28 = !DILocation(line: 55, column: 5, scope: !6)
!29 = !DILocation(line: 47, column: 17, scope: !6)
!30 = distinct !DISubprogram(name: "mono_trait_register_method", linkageName: "mono_trait_register_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32, !33, !34, !35, !36}
!32 = !DILocalVariable(name: "i", scope: !30, file: !1, line: 61, type: !9)
!33 = !DILocalVariable(name: "n", scope: !30, file: !1, line: 62, type: !9)
!34 = !DILocalVariable(name: "existing_type", scope: !30, file: !1, line: 64, type: !9)
!35 = !DILocalVariable(name: "existing_trait", scope: !30, file: !1, line: 65, type: !9)
!36 = !DILocalVariable(name: "existing_method", scope: !30, file: !1, line: 66, type: !9)
!37 = !DILocation(line: 61, column: 5, scope: !30)
!38 = !DILocation(line: 61, scope: !30)
!39 = !DILocation(line: 62, column: 5, scope: !30)
!40 = !DILocation(line: 62, scope: !30)
!41 = !DILocation(line: 63, column: 5, scope: !30)
!42 = !DILocation(line: 64, column: 9, scope: !30)
!43 = !DILocation(line: 64, scope: !30)
!44 = !DILocation(line: 65, column: 9, scope: !30)
!45 = !DILocation(line: 65, scope: !30)
!46 = !DILocation(line: 66, column: 9, scope: !30)
!47 = !DILocation(line: 66, scope: !30)
!48 = !DILocation(line: 74, column: 11, scope: !30)
!49 = !DILocation(line: 79, column: 27, scope: !30)
!50 = !DILocation(line: 80, column: 5, scope: !30)
!51 = !DILocation(line: 70, column: 21, scope: !30)
!52 = distinct !DISubprogram(name: "mono_trait_has_impl", linkageName: "mono_trait_has_impl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55, !56, !57}
!54 = !DILocalVariable(name: "i", scope: !52, file: !1, line: 85, type: !9)
!55 = !DILocalVariable(name: "n", scope: !52, file: !1, line: 86, type: !9)
!56 = !DILocalVariable(name: "existing_type", scope: !52, file: !1, line: 88, type: !9)
!57 = !DILocalVariable(name: "existing_trait", scope: !52, file: !1, line: 89, type: !9)
!58 = !DILocation(line: 85, column: 5, scope: !52)
!59 = !DILocation(line: 85, scope: !52)
!60 = !DILocation(line: 86, column: 5, scope: !52)
!61 = !DILocation(line: 86, scope: !52)
!62 = !DILocation(line: 87, column: 5, scope: !52)
!63 = !DILocation(line: 88, column: 9, scope: !52)
!64 = !DILocation(line: 88, scope: !52)
!65 = !DILocation(line: 89, column: 9, scope: !52)
!66 = !DILocation(line: 89, scope: !52)
!67 = !DILocation(line: 97, column: 5, scope: !52)
!68 = !DILocation(line: 92, column: 17, scope: !52)
!69 = !DILocation(line: 95, column: 11, scope: !52)
!70 = distinct !DISubprogram(name: "mono_trait_get_impl_count", linkageName: "mono_trait_get_impl_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 102, column: 5, scope: !70)
!72 = distinct !DISubprogram(name: "mono_trait_get_method_count", linkageName: "mono_trait_get_method_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!73 = !DILocation(line: 107, column: 5, scope: !72)
!74 = distinct !DISubprogram(name: "mono_trait_resolve_method", linkageName: "mono_trait_resolve_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79, !80, !81, !82, !83}
!76 = !DILocalVariable(name: "has", scope: !74, file: !1, line: 115, type: !9)
!77 = !DILocalVariable(name: "i", scope: !74, file: !1, line: 120, type: !9)
!78 = !DILocalVariable(name: "n", scope: !74, file: !1, line: 121, type: !9)
!79 = !DILocalVariable(name: "mt", scope: !74, file: !1, line: 123, type: !9)
!80 = !DILocalVariable(name: "mtr", scope: !74, file: !1, line: 124, type: !9)
!81 = !DILocalVariable(name: "mn", scope: !74, file: !1, line: 125, type: !9)
!82 = !DILocalVariable(name: "dot_method", scope: !74, file: !1, line: 130, type: !9)
!83 = !DILocalVariable(name: "symbol", scope: !74, file: !1, line: 131, type: !9)
!84 = !DILocation(line: 115, column: 5, scope: !74)
!85 = !DILocation(line: 115, scope: !74)
!86 = !DILocation(line: 117, column: 9, scope: !74)
!87 = !DILocation(line: 120, column: 5, scope: !74)
!88 = !DILocation(line: 120, scope: !74)
!89 = !DILocation(line: 121, column: 5, scope: !74)
!90 = !DILocation(line: 121, scope: !74)
!91 = !DILocation(line: 122, column: 5, scope: !74)
!92 = !DILocation(line: 123, column: 9, scope: !74)
!93 = !DILocation(line: 123, scope: !74)
!94 = !DILocation(line: 124, column: 9, scope: !74)
!95 = !DILocation(line: 124, scope: !74)
!96 = !DILocation(line: 125, column: 9, scope: !74)
!97 = !DILocation(line: 125, scope: !74)
!98 = !DILocation(line: 138, column: 5, scope: !74)
!99 = !DILocation(line: 132, column: 21, scope: !74)
!100 = !DILocation(line: 136, column: 11, scope: !74)
!101 = !DILocation(line: 130, column: 21, scope: !74)
!102 = !DILocation(line: 130, scope: !74)
!103 = !DILocation(line: 131, column: 21, scope: !74)
!104 = !DILocation(line: 131, scope: !74)
!105 = distinct !DISubprogram(name: "mono_trait_resolve_all", linkageName: "mono_trait_resolve_all", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107, !108, !109, !110, !111}
!107 = !DILocalVariable(name: "results", scope: !105, file: !1, line: 144, type: !9)
!108 = !DILocalVariable(name: "n", scope: !105, file: !1, line: 145, type: !9)
!109 = !DILocalVariable(name: "i", scope: !105, file: !1, line: 146, type: !9)
!110 = !DILocalVariable(name: "method_name", scope: !105, file: !1, line: 148, type: !9)
!111 = !DILocalVariable(name: "resolved", scope: !105, file: !1, line: 149, type: !9)
!112 = !DILocation(line: 144, column: 5, scope: !105)
!113 = !DILocation(line: 144, scope: !105)
!114 = !DILocation(line: 145, column: 5, scope: !105)
!115 = !DILocation(line: 145, scope: !105)
!116 = !DILocation(line: 146, column: 5, scope: !105)
!117 = !DILocation(line: 146, scope: !105)
!118 = !DILocation(line: 147, column: 5, scope: !105)
!119 = !DILocation(line: 148, column: 9, scope: !105)
!120 = !DILocation(line: 148, scope: !105)
!121 = !DILocation(line: 149, column: 9, scope: !105)
!122 = !DILocation(line: 149, scope: !105)
!123 = !DILocation(line: 151, column: 11, scope: !105)
!124 = !DILocation(line: 153, column: 5, scope: !105)
!125 = distinct !DISubprogram(name: "mono_trait_get_impl_type", linkageName: "mono_trait_get_impl_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 158, column: 5, scope: !125)
!127 = distinct !DISubprogram(name: "mono_trait_get_impl_trait", linkageName: "mono_trait_get_impl_trait", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!128 = !DILocation(line: 163, column: 5, scope: !127)
!129 = distinct !DISubprogram(name: "mono_trait_get_method_at", linkageName: "mono_trait_get_method_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 168, column: 5, scope: !129)
!131 = distinct !DISubprogram(name: "mono_trait_get_method_type_at", linkageName: "mono_trait_get_method_type_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!132 = !DILocation(line: 173, column: 5, scope: !131)
!133 = distinct !DISubprogram(name: "mono_trait_get_method_trait_at", linkageName: "mono_trait_get_method_trait_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 178, column: 5, scope: !133)
