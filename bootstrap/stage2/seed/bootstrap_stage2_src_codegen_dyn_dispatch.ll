; ModuleID = 'bootstrap/stage2/src/codegen/dyn_dispatch.vl'
source_filename = "bootstrap/stage2/src/codegen/dyn_dispatch.vl"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"__vtable_\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"__vtable_\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"dyn.fat\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fat.data\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fat.vtbl\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"dyn.ptr\00" }>
@.vstr.11 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"d.ptr\00" }>
@.vstr.12 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"data\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"v.ptr\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"vtbl\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fn.slot\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fn.ptr\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dyn.call\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"dyn.call\00" }>

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMAddGlobal(i64, i64, i64)

declare i64 @LLVMSetInitializer(i64, i64)

declare i64 @LLVMSetGlobalConstant(i64, i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @vela_const_array_from_list(i64, i64, i64)

declare i64 @vela_get_named_global(i64, i64)

declare i64 @LLVMArrayType2(i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildCall2(i64, i64, i64, i64, i64, i64)

declare i64 @LLVMCountBasicBlocks(i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @abi_is_typed()

declare i64 @codegen_target_ty_size(i64)

define i64 @emit_vtable_globals(i64 %0) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %fget = call i64 @CodegenCtx.__field_get_impl_vtable_types(i64 %ctx1)
  %call = call i64 @List.len(i64 %fget)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %merge
  %i2 = load i64, ptr %i, align 4
  %cmp = icmp slt i64 %i2, %call
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %ctx3 = load i64, ptr %ctx, align 4
  %fget4 = call i64 @CodegenCtx.__field_get_impl_vtable_types(i64 %ctx3)
  %i5 = load i64, ptr %i, align 4
  %idx = call i64 @List.__index(i64 %fget4, i64 %i5)
  %ctx6 = load i64, ptr %ctx, align 4
  %fget7 = call i64 @CodegenCtx.__field_get_impl_vtable_traits(i64 %ctx6)
  %i8 = load i64, ptr %i, align 4
  %idx9 = call i64 @List.__index(i64 %fget7, i64 %i8)
  %ctx10 = load i64, ptr %ctx, align 4
  %call11 = call i64 @emit_vtable_for_impl(i64 %ctx10, i64 %idx, i64 %idx9)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 4
  %i.next = add i64 %i.cur, 1
  store i64 %i.next, ptr %i, align 4
  br label %for.cond

for.end:                                          ; preds = %for.cond
  ret i64 0
}

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_impl_vtable_types(i64)

declare i64 @List.__index(i64, i64)

declare i64 @CodegenCtx.__field_get_impl_vtable_traits(i64)

define internal i64 @emit_vtable_for_impl(i64 %0, i64 %1, i64 %2) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %type_name = alloca i64, align 8
  store i64 %1, ptr %type_name, align 4
  %trait_name = alloca i64, align 8
  store i64 %2, ptr %trait_name, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %trait_name2 = load i64, ptr %trait_name, align 4
  %call = call i64 @CodegenCtx.get_trait_method_names(i64 %ctx1, i64 %trait_name2)
  %call3 = call i64 @List.len(i64 %call)
  %eq = icmp eq i64 %call3, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else
  %fn_ptrs = alloca i64, align 8
  %call4 = call i64 @List.new()
  store i64 %call4, ptr %fn_ptrs, align 4
  %mi = alloca i64, align 8
  store i64 0, ptr %mi, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %mi, align 4
  %cmp = icmp slt i64 %i, %call3
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %mi5 = load i64, ptr %mi, align 4
  %idx = call i64 @List.__index(i64 %call, i64 %mi5)
  %type_name6 = load i64, ptr %type_name, align 4
  %call7 = call i64 @vela_str_concat3(i64 %type_name6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %idx)
  %fn_val = alloca i64, align 8
  %ctx8 = load i64, ptr %ctx, align 4
  %fget = call i64 @CodegenCtx.__field_get_module(i64 %ctx8)
  %call9 = call i64 @LLVMGetNamedFunction(i64 %fget, i64 %call7)
  store i64 %call9, ptr %fn_val, align 4
  %fn_val10 = load i64, ptr %fn_val, align 4
  %eq11 = icmp eq i64 %fn_val10, 0
  %eq.i6412 = zext i1 %eq11 to i64
  %cond13 = trunc i64 %eq.i6412 to i1
  br i1 %cond13, label %then14, label %else15

for.inc:                                          ; preds = %merge16
  %i.cur = load i64, ptr %mi, align 4
  %i.next = add i64 %i.cur, 1
  store i64 %i.next, ptr %mi, align 4
  br label %for.cond

for.end:                                          ; preds = %for.cond
  %ctx42 = load i64, ptr %ctx, align 4
  %fget43 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx42)
  %call44 = call i64 @LLVMArrayType2(i64 %fget43, i64 %call3)
  %type_name45 = load i64, ptr %type_name, align 4
  %trait_name46 = load i64, ptr %trait_name, align 4
  %call47 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %trait_name46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64))
  %call48 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %type_name45, i64 %call47)
  %ctx49 = load i64, ptr %ctx, align 4
  %fget50 = call i64 @CodegenCtx.__field_get_module(i64 %ctx49)
  %call51 = call i64 @LLVMAddGlobal(i64 %fget50, i64 %call44, i64 %call48)
  %call52 = call i64 @LLVMSetGlobalConstant(i64 %call51, i64 1)
  %call53 = call i64 @LLVMSetLinkage(i64 %call51, i64 0)
  %ctx54 = load i64, ptr %ctx, align 4
  %fget55 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx54)
  %fn_ptrs56 = load i64, ptr %fn_ptrs, align 4
  %call57 = call i64 @vela_const_array_from_list(i64 %fget55, i64 %fn_ptrs56, i64 %call3)
  %call58 = call i64 @LLVMSetInitializer(i64 %call51, i64 %call57)
  ret i64 0

then14:                                           ; preds = %for.body
  %ctx17 = load i64, ptr %ctx, align 4
  %call18 = call i64 @codegen_target_ty_size(i64 %ctx17)
  %call19 = call i64 @abi_is_typed()
  %ne = icmp ne i64 %call19, 0
  %ne.i64 = zext i1 %ne to i64
  %cond20 = trunc i64 %ne.i64 to i1
  br i1 %cond20, label %then21, label %else22

else15:                                           ; preds = %for.body
  br label %merge16

merge16:                                          ; preds = %else15, %merge23
  %ifval38 = phi i64 [ %ifval, %merge23 ], [ 0, %else15 ]
  %fn_ptrs39 = load i64, ptr %fn_ptrs, align 4
  %fn_val40 = load i64, ptr %fn_val, align 4
  %call41 = call i64 @List.push(i64 %fn_ptrs39, i64 %fn_val40)
  br label %for.inc

then21:                                           ; preds = %then14
  %params = alloca i64, align 8
  %call24 = call i64 @List.new()
  store i64 %call24, ptr %params, align 4
  %params25 = load i64, ptr %params, align 4
  %ctx26 = load i64, ptr %ctx, align 4
  %fget27 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx26)
  %call28 = call i64 @List.push(i64 %params25, i64 %fget27)
  %params29 = load i64, ptr %params, align 4
  %call30 = call i64 @vela_make_fn_type_typed(i64 %call18, i64 %params29, i64 0)
  %ctx31 = load i64, ptr %ctx, align 4
  %fget32 = call i64 @CodegenCtx.__field_get_module(i64 %ctx31)
  %call33 = call i64 @LLVMAddFunction(i64 %fget32, i64 %call7, i64 %call30)
  store i64 %call33, ptr %fn_val, align 4
  br label %merge23

else22:                                           ; preds = %then14
  %call34 = call i64 @vela_make_fn_type_i64(i64 %call18, i64 %call18, i64 1, i64 0)
  %ctx35 = load i64, ptr %ctx, align 4
  %fget36 = call i64 @CodegenCtx.__field_get_module(i64 %ctx35)
  %call37 = call i64 @LLVMAddFunction(i64 %fget36, i64 %call7, i64 %call34)
  store i64 %call37, ptr %fn_val, align 4
  br label %merge23

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %call33, %then21 ], [ %call37, %else22 ]
  br label %merge16
}

declare i64 @CodegenCtx.get_trait_method_names(i64, i64)

declare i64 @List.new()

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

define i64 @build_dyn_fat_ptr(i64 %0, i64 %1, i64 %2, i64 %3) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %data_ptr = alloca i64, align 8
  store i64 %1, ptr %data_ptr, align 4
  %type_name = alloca i64, align 8
  store i64 %2, ptr %type_name, align 4
  %trait_name = alloca i64, align 8
  store i64 %3, ptr %trait_name, align 4
  %type_name1 = load i64, ptr %type_name, align 4
  %trait_name2 = load i64, ptr %trait_name, align 4
  %call = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %trait_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64))
  %call3 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %type_name1, i64 %call)
  %vtable_global = alloca i64, align 8
  %ctx4 = load i64, ptr %ctx, align 4
  %fget = call i64 @CodegenCtx.__field_get_module(i64 %ctx4)
  %call5 = call i64 @vela_get_named_global(i64 %fget, i64 %call3)
  store i64 %call5, ptr %vtable_global, align 4
  %vtable_global6 = load i64, ptr %vtable_global, align 4
  %eq = icmp eq i64 %vtable_global6, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %ctx7 = load i64, ptr %ctx, align 4
  %type_name8 = load i64, ptr %type_name, align 4
  %trait_name9 = load i64, ptr %trait_name, align 4
  %call10 = call i64 @emit_vtable_for_impl(i64 %ctx7, i64 %type_name8, i64 %trait_name9)
  %ctx11 = load i64, ptr %ctx, align 4
  %fget12 = call i64 @CodegenCtx.__field_get_module(i64 %ctx11)
  %call13 = call i64 @vela_get_named_global(i64 %fget12, i64 %call3)
  store i64 %call13, ptr %vtable_global, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ]
  %ctx14 = load i64, ptr %ctx, align 4
  %call15 = call i64 @vela_fat_ptr_type(i64 %ctx14)
  %ctx16 = load i64, ptr %ctx, align 4
  %fget17 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx16)
  %call18 = call i64 @LLVMBuildAlloca(i64 %fget17, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64))
  %ctx19 = load i64, ptr %ctx, align 4
  %fget20 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx19)
  %call21 = call i64 @vela_build_struct_gep(i64 %fget20, i64 %call15, i64 %call18, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64))
  %ctx22 = load i64, ptr %ctx, align 4
  %fget23 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx22)
  %data_ptr24 = load i64, ptr %data_ptr, align 4
  %call25 = call i64 @LLVMBuildStore(i64 %fget23, i64 %data_ptr24, i64 %call21)
  %ctx26 = load i64, ptr %ctx, align 4
  %fget27 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx26)
  %call28 = call i64 @vela_build_struct_gep(i64 %fget27, i64 %call15, i64 %call18, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64))
  %vtable_global29 = load i64, ptr %vtable_global, align 4
  %ne = icmp ne i64 %vtable_global29, 0
  %ne.i64 = zext i1 %ne to i64
  %cond30 = trunc i64 %ne.i64 to i1
  br i1 %cond30, label %then31, label %else32

then31:                                           ; preds = %merge
  %ctx34 = load i64, ptr %ctx, align 4
  %fget35 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx34)
  %vtable_global36 = load i64, ptr %vtable_global, align 4
  %call37 = call i64 @LLVMBuildStore(i64 %fget35, i64 %vtable_global36, i64 %call28)
  br label %merge33

else32:                                           ; preds = %merge
  br label %merge33

merge33:                                          ; preds = %else32, %then31
  %ifval38 = phi i64 [ %call37, %then31 ], [ 0, %else32 ]
  ret i64 %call18
}

define internal i64 @vela_fat_ptr_type(i64 %0) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %fields = alloca i64, align 8
  %call = call i64 @List.new()
  store i64 %call, ptr %fields, align 4
  %fields1 = load i64, ptr %fields, align 4
  %ctx2 = load i64, ptr %ctx, align 4
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx2)
  %call3 = call i64 @List.push(i64 %fields1, i64 %fget)
  %fields4 = load i64, ptr %fields, align 4
  %ctx5 = load i64, ptr %ctx, align 4
  %fget6 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx5)
  %call7 = call i64 @List.push(i64 %fields4, i64 %fget6)
  %ctx8 = load i64, ptr %ctx, align 4
  %fget9 = call i64 @CodegenCtx.__field_get_llvm_ctx(i64 %ctx8)
  %fields10 = load i64, ptr %fields, align 4
  %call11 = call i64 @vela_make_struct_type_typed(i64 %fget9, i64 %fields10, i64 0)
  ret i64 %call11
}

declare i64 @CodegenCtx.__field_get_builder(i64)

define i64 @build_dyn_method_call(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %fat_ptr = alloca i64, align 8
  store i64 %1, ptr %fat_ptr, align 4
  %trait_name = alloca i64, align 8
  store i64 %2, ptr %trait_name, align 4
  %method_name = alloca i64, align 8
  store i64 %3, ptr %method_name, align 4
  %extra_args = alloca i64, align 8
  store i64 %4, ptr %extra_args, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %call = call i64 @codegen_target_ty_size(i64 %ctx1)
  %ctx2 = load i64, ptr %ctx, align 4
  %call3 = call i64 @vela_fat_ptr_type(i64 %ctx2)
  %fp = alloca i64, align 8
  %fat_ptr4 = load i64, ptr %fat_ptr, align 4
  store i64 %fat_ptr4, ptr %fp, align 4
  %fp5 = load i64, ptr %fp, align 4
  %call6 = call i64 @LLVMTypeOf(i64 %fp5)
  %ctx7 = load i64, ptr %ctx, align 4
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx7)
  %ne = icmp ne i64 %call6, %fget
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %ctx8 = load i64, ptr %ctx, align 4
  %fget9 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx8)
  %fp10 = load i64, ptr %fp, align 4
  %ctx11 = load i64, ptr %ctx, align 4
  %fget12 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx11)
  %call13 = call i64 @LLVMBuildIntToPtr(i64 %fget9, i64 %fp10, i64 %fget12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64))
  store i64 %call13, ptr %fp, align 4
  br label %merge

else:                                             ; preds = %entry
  br label %merge

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ]
  %ctx14 = load i64, ptr %ctx, align 4
  %fget15 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx14)
  %fp16 = load i64, ptr %fp, align 4
  %call17 = call i64 @vela_build_struct_gep(i64 %fget15, i64 %call3, i64 %fp16, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64))
  %ctx18 = load i64, ptr %ctx, align 4
  %fget19 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx18)
  %ctx20 = load i64, ptr %ctx, align 4
  %fget21 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx20)
  %call22 = call i64 @LLVMBuildLoad2(i64 %fget19, i64 %fget21, i64 %call17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64))
  %ctx23 = load i64, ptr %ctx, align 4
  %fget24 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx23)
  %fp25 = load i64, ptr %fp, align 4
  %call26 = call i64 @vela_build_struct_gep(i64 %fget24, i64 %call3, i64 %fp25, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64))
  %ctx27 = load i64, ptr %ctx, align 4
  %fget28 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx27)
  %ctx29 = load i64, ptr %ctx, align 4
  %fget30 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx29)
  %call31 = call i64 @LLVMBuildLoad2(i64 %fget28, i64 %fget30, i64 %call26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64))
  %ctx32 = load i64, ptr %ctx, align 4
  %trait_name33 = load i64, ptr %trait_name, align 4
  %method_name34 = load i64, ptr %method_name, align 4
  %call35 = call i64 @find_trait_method_index(i64 %ctx32, i64 %trait_name33, i64 %method_name34)
  %ctx36 = load i64, ptr %ctx, align 4
  %trait_name37 = load i64, ptr %trait_name, align 4
  %call38 = call i64 @CodegenCtx.get_trait_method_names(i64 %ctx36, i64 %trait_name37)
  %vtable_size = alloca i64, align 8
  %call39 = call i64 @List.len(i64 %call38)
  store i64 %call39, ptr %vtable_size, align 4
  %vtable_size40 = load i64, ptr %vtable_size, align 4
  %eq = icmp eq i64 %vtable_size40, 0
  %eq.i64 = zext i1 %eq to i64
  %cond41 = trunc i64 %eq.i64 to i1
  br i1 %cond41, label %then42, label %else43

then42:                                           ; preds = %merge
  store i64 16, ptr %vtable_size, align 4
  br label %merge44

else43:                                           ; preds = %merge
  br label %merge44

merge44:                                          ; preds = %else43, %then42
  %ifval45 = phi i64 [ 16, %then42 ], [ 0, %else43 ]
  %ctx46 = load i64, ptr %ctx, align 4
  %fget47 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx46)
  %vtable_size48 = load i64, ptr %vtable_size, align 4
  %call49 = call i64 @LLVMArrayType2(i64 %fget47, i64 %vtable_size48)
  %ctx50 = load i64, ptr %ctx, align 4
  %fget51 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx50)
  %call52 = call i64 @vela_build_struct_gep(i64 %fget51, i64 %call49, i64 %call31, i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64))
  %ctx53 = load i64, ptr %ctx, align 4
  %fget54 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx53)
  %ctx55 = load i64, ptr %ctx, align 4
  %fget56 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx55)
  %call57 = call i64 @LLVMBuildLoad2(i64 %fget54, i64 %fget56, i64 %call52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64))
  %call_args = alloca i64, align 8
  %call58 = call i64 @List.new()
  store i64 %call58, ptr %call_args, align 4
  %call_args59 = load i64, ptr %call_args, align 4
  %call60 = call i64 @List.push(i64 %call_args59, i64 %call22)
  %extra_args61 = load i64, ptr %extra_args, align 4
  %call62 = call i64 @List.len(i64 %extra_args61)
  %ai = alloca i64, align 8
  store i64 0, ptr %ai, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %merge44
  %i = load i64, ptr %ai, align 4
  %cmp = icmp slt i64 %i, %call62
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %call_args63 = load i64, ptr %call_args, align 4
  %extra_args64 = load i64, ptr %extra_args, align 4
  %ai65 = load i64, ptr %ai, align 4
  %idx = call i64 @List.__index(i64 %extra_args64, i64 %ai65)
  %call66 = call i64 @List.push(i64 %call_args63, i64 %idx)
  br label %for.inc

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %ai, align 4
  %i.next = add i64 %i.cur, 1
  store i64 %i.next, ptr %ai, align 4
  br label %for.cond

for.end:                                          ; preds = %for.cond
  %call67 = call i64 @abi_is_typed()
  %ne68 = icmp ne i64 %call67, 0
  %ne.i6469 = zext i1 %ne68 to i64
  %cond70 = trunc i64 %ne.i6469 to i1
  br i1 %cond70, label %then71, label %else72

then71:                                           ; preds = %for.end
  %param_types = alloca i64, align 8
  %call74 = call i64 @List.new()
  store i64 %call74, ptr %param_types, align 4
  %param_types75 = load i64, ptr %param_types, align 4
  %ctx76 = load i64, ptr %ctx, align 4
  %fget77 = call i64 @CodegenCtx.__field_get_ty_ptr(i64 %ctx76)
  %call78 = call i64 @List.push(i64 %param_types75, i64 %fget77)
  %ai79 = alloca i64, align 8
  store i64 0, ptr %ai79, align 4
  br label %for.cond80

else72:                                           ; preds = %for.end
  br label %merge73

merge73:                                          ; preds = %else72
  %add = add i64 1, %call62
  %call96 = call i64 @vela_make_fn_type_i64(i64 %call, i64 %call, i64 %add, i64 0)
  %ctx97 = load i64, ptr %ctx, align 4
  %fget98 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx97)
  %call_args99 = load i64, ptr %call_args, align 4
  %call100 = call i64 @vela_build_call(i64 %fget98, i64 %call96, i64 %call57, i64 %call_args99, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64))
  ret i64 %call100

for.cond80:                                       ; preds = %for.inc82, %then71
  %i84 = load i64, ptr %ai79, align 4
  %cmp85 = icmp slt i64 %i84, %call62
  br i1 %cmp85, label %for.body81, label %for.end83

for.body81:                                       ; preds = %for.cond80
  %param_types86 = load i64, ptr %param_types, align 4
  %call87 = call i64 @List.push(i64 %param_types86, i64 %call)
  br label %for.inc82

for.inc82:                                        ; preds = %for.body81
  %i.cur88 = load i64, ptr %ai79, align 4
  %i.next89 = add i64 %i.cur88, 1
  store i64 %i.next89, ptr %ai79, align 4
  br label %for.cond80

for.end83:                                        ; preds = %for.cond80
  %param_types90 = load i64, ptr %param_types, align 4
  %call91 = call i64 @vela_make_fn_type_typed(i64 %call, i64 %param_types90, i64 0)
  %ctx92 = load i64, ptr %ctx, align 4
  %fget93 = call i64 @CodegenCtx.__field_get_builder(i64 %ctx92)
  %call_args94 = load i64, ptr %call_args, align 4
  %call95 = call i64 @vela_build_call(i64 %fget93, i64 %call91, i64 %call57, i64 %call_args94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64))
  ret i64 %call95
}

define internal i64 @find_trait_method_index(i64 %0, i64 %1, i64 %2) {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 4
  %trait_name = alloca i64, align 8
  store i64 %1, ptr %trait_name, align 4
  %method_name = alloca i64, align 8
  store i64 %2, ptr %method_name, align 4
  %idx = alloca i64, align 8
  store i64 0, ptr %idx, align 4
  %ctx1 = load i64, ptr %ctx, align 4
  %fget = call i64 @CodegenCtx.__field_get_trait_type_names(i64 %ctx1)
  %call = call i64 @List.len(i64 %fget)
  %i = alloca i64, align 8
  store i64 0, ptr %i, align 4
  br label %for.cond

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 4
  %cmp = icmp slt i64 %i2, %call
  br i1 %cmp, label %for.body, label %for.end

for.body:                                         ; preds = %for.cond
  %ctx3 = load i64, ptr %ctx, align 4
  %fget4 = call i64 @CodegenCtx.__field_get_trait_type_names(i64 %ctx3)
  %i5 = load i64, ptr %i, align 4
  %idx6 = call i64 @List.__index(i64 %fget4, i64 %i5)
  %trait_name7 = load i64, ptr %trait_name, align 4
  %streq = call i64 @str_eq(i64 %idx6, i64 %trait_name7)
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 4
  %i.next = add i64 %i.cur, 1
  store i64 %i.next, ptr %i, align 4
  br label %for.cond

for.end:                                          ; preds = %for.cond
  ret i64 0

then:                                             ; preds = %for.body
  %ctx8 = load i64, ptr %ctx, align 4
  %fget9 = call i64 @CodegenCtx.__field_get_trait_method_names(i64 %ctx8)
  %i10 = load i64, ptr %i, align 4
  %idx11 = call i64 @List.__index(i64 %fget9, i64 %i10)
  %method_name12 = load i64, ptr %method_name, align 4
  %streq13 = call i64 @str_eq(i64 %idx11, i64 %method_name12)
  %cond14 = trunc i64 %streq13 to i1
  br i1 %cond14, label %then15, label %else16

else:                                             ; preds = %for.body
  br label %merge

merge:                                            ; preds = %else, %merge17
  %ifval = phi i64 [ %add, %merge17 ], [ 0, %else ]
  br label %for.inc

then15:                                           ; preds = %then
  %idx18 = load i64, ptr %idx, align 4
  ret i64 %idx18

else16:                                           ; preds = %then
  br label %merge17

merge17:                                          ; preds = %else16
  %idx19 = load i64, ptr %idx, align 4
  %add = add i64 %idx19, 1
  store i64 %add, ptr %idx, align 4
  br label %merge
}

declare i64 @CodegenCtx.__field_get_trait_type_names(i64)

declare i64 @str_eq(i64, i64)

declare i64 @CodegenCtx.__field_get_trait_method_names(i64)

declare i64 @vela_make_struct_type_typed(i64, i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)
