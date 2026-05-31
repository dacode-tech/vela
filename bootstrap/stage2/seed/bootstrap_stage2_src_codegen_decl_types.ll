; ModuleID = 'bootstrap/stage2/src/codegen/decl_types.vl'
source_filename = "bootstrap/stage2/src/codegen/decl_types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.2 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.3 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.5 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.15 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.18 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.21 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.25 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_set_\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.29 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.nat\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum.\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.38 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.mem\00" }>
@.vstr.40 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.ptr\00" }>
@.vstr.41 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.ptr\00" }>
@.vstr.42 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.43 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.mem\00" }>
@.vstr.44 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.ptr\00" }>
@.vstr.45 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.46 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @byte_at(i64, i64)

declare i64 @strlen(i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMSetValueName2(i64, i64, i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMBuildRetVoid(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMStructTypeInContext(i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMCountBasicBlocks(i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMAddGlobal(i64, i64, i64)

declare i64 @LLVMGetNamedGlobal(i64, i64)

declare i64 @LLVMSetInitializer(i64, i64)

declare i64 @LLVMSetGlobalConstant(i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildMalloc(i64, i64, i64)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_make_struct_type_typed(i64, i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildSExt(i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @extract_list_elem_type_from_te(i64)

declare i64 @set_struct_field_list_elem_type(i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_make_named_struct_typed(i64, i64, i64, i64)

declare i64 @endian_swap_on_load(i64, i64, i64, i64)

declare i64 @endian_swap_on_store(i64, i64, i64, i64)

declare i64 @emit_json_serialize(i64, i64)

declare i64 @resolve_type_expr_to_llvm(i64, i64)

declare i64 @typed_param_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @i64_to_typed_ret(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @typed_result_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @abi_is_typed()

declare i64 @abi_set_fn_ret(i64)

declare i64 @abi_get_fn_ret()

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @vela_di_create_function(i64, i64, i64, i64, i64)

declare i64 @vela_di_set_subprogram(i64, i64)

declare i64 @codegen_target_ty_size(i64)

define internal i64 @resolve_field_llvm_type(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %type_name = alloca i64, align 8
  store i64 %1, ptr %type_name, align 8
  %type_name1 = load i64, ptr %type_name, align 8, !tbaa !8
  %streq = call i64 @str_eq(i64 %type_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !8
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !12
  %ty_ptr = load i64, ptr %field, align 8, !dbg !12
  ret i64 %ty_ptr, !dbg !12

else:                                             ; preds = %entry
  br label %merge, !dbg !12

merge:                                            ; preds = %else
  %type_name3 = load i64, ptr %type_name, align 8, !dbg !12, !tbaa !8
  %streq4 = call i64 @str_eq(i64 %type_name3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !12
  %or.l = trunc i64 %streq4 to i1, !dbg !12
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !12

or.rhs:                                           ; preds = %merge
  %type_name5 = load i64, ptr %type_name, align 8, !dbg !12, !tbaa !8
  %streq6 = call i64 @str_eq(i64 %type_name5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !12
  br label %or.merge, !dbg !12

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %streq6, %or.rhs ], !dbg !12
  %cond7 = trunc i64 %or to i1, !dbg !12
  br i1 %cond7, label %then8, label %else9, !dbg !12

then8:                                            ; preds = %or.merge
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !13, !tbaa !8
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !13
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 13, !dbg !13
  %ty_ptr14 = load i64, ptr %field13, align 8, !dbg !13
  ret i64 %ty_ptr14, !dbg !13

else9:                                            ; preds = %or.merge
  br label %merge10, !dbg !13

merge10:                                          ; preds = %else9
  %type_name15 = load i64, ptr %type_name, align 8, !dbg !13, !tbaa !8
  %streq16 = call i64 @str_eq(i64 %type_name15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !13
  %or.l17 = trunc i64 %streq16 to i1, !dbg !13
  br i1 %or.l17, label %or.merge19, label %or.rhs18, !dbg !13

or.rhs18:                                         ; preds = %merge10
  %type_name20 = load i64, ptr %type_name, align 8, !dbg !13, !tbaa !8
  %streq21 = call i64 @str_eq(i64 %type_name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !13
  br label %or.merge19, !dbg !13

or.merge19:                                       ; preds = %or.rhs18, %merge10
  %or22 = phi i64 [ 1, %merge10 ], [ %streq21, %or.rhs18 ], !dbg !13
  %cond23 = trunc i64 %or22 to i1, !dbg !13
  br i1 %cond23, label %then24, label %else25, !dbg !13

then24:                                           ; preds = %or.merge19
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !14, !tbaa !8
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !14
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 13, !dbg !14
  %ty_ptr30 = load i64, ptr %field29, align 8, !dbg !14
  ret i64 %ty_ptr30, !dbg !14

else25:                                           ; preds = %or.merge19
  br label %merge26, !dbg !14

merge26:                                          ; preds = %else25
  %type_name31 = load i64, ptr %type_name, align 8, !dbg !14, !tbaa !8
  %call = call i64 @strlen(i64 %type_name31), !dbg !14
  %gt = icmp sgt i64 %call, 0, !dbg !14
  %gt.i64 = zext i1 %gt to i64, !dbg !14
  %cond32 = trunc i64 %gt.i64 to i1, !dbg !14
  br i1 %cond32, label %then33, label %else34, !dbg !14

then33:                                           ; preds = %merge26
  %type_name36 = load i64, ptr %type_name, align 8, !dbg !14, !tbaa !8
  %call37 = call i64 @byte_at(i64 %type_name36, i64 0), !dbg !14
  %eq = icmp eq i64 %call37, 38, !dbg !14
  %eq.i64 = zext i1 %eq to i64, !dbg !14
  %cond38 = trunc i64 %eq.i64 to i1, !dbg !14
  br i1 %cond38, label %then39, label %else40, !dbg !14

else34:                                           ; preds = %merge26
  br label %merge35, !dbg !15

merge35:                                          ; preds = %else34, %merge41
  %ifval = phi i64 [ 0, %merge41 ], [ 0, %else34 ], !dbg !15
  %type_name46 = load i64, ptr %type_name, align 8, !dbg !15, !tbaa !8
  %call47 = call i64 @strlen(i64 %type_name46), !dbg !15
  %gt48 = icmp sgt i64 %call47, 0, !dbg !15
  %gt.i6449 = zext i1 %gt48 to i64, !dbg !15
  %cond50 = trunc i64 %gt.i6449 to i1, !dbg !15
  br i1 %cond50, label %then51, label %else52, !dbg !15

then39:                                           ; preds = %then33
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !15, !tbaa !8
  %s.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !15
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 13, !dbg !15
  %ty_ptr45 = load i64, ptr %field44, align 8, !dbg !15
  ret i64 %ty_ptr45, !dbg !15

else40:                                           ; preds = %then33
  br label %merge41, !dbg !15

merge41:                                          ; preds = %else40
  br label %merge35, !dbg !15

then51:                                           ; preds = %merge35
  %type_name54 = load i64, ptr %type_name, align 8, !dbg !16, !tbaa !8
  %call55 = call i64 @byte_at(i64 %type_name54, i64 0), !dbg !16
  %first = alloca i64, align 8, !dbg !16
  store i64 %call55, ptr %first, align 8, !dbg !16
    #dbg_declare(ptr %first, !6, !DIExpression(), !17)
  %ge = icmp sge i64 %call55, 65, !dbg !16
  %ge.i64 = zext i1 %ge to i64, !dbg !16
  %and.l = trunc i64 %ge.i64 to i1, !dbg !16
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !16

else52:                                           ; preds = %merge35
  br label %merge53, !dbg !18

merge53:                                          ; preds = %else52, %merge59
  %ifval64 = phi i64 [ 0, %merge59 ], [ 0, %else52 ], !dbg !18
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !19, !tbaa !8
  %call66 = call i64 @codegen_target_ty_size(i64 %ctx65), !dbg !19
  ret i64 %call66, !dbg !19

and.rhs:                                          ; preds = %then51
  %le = icmp sle i64 %call55, 90, !dbg !16
  %le.i64 = zext i1 %le to i64, !dbg !16
  %and.r = trunc i64 %le.i64 to i1, !dbg !16
  br label %and.merge, !dbg !16

and.merge:                                        ; preds = %and.rhs, %then51
  %and = phi i64 [ 0, %then51 ], [ %le.i64, %and.rhs ], !dbg !16
  %cond56 = trunc i64 %and to i1, !dbg !16
  br i1 %cond56, label %then57, label %else58, !dbg !16

then57:                                           ; preds = %and.merge
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !18, !tbaa !8
  %s.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !18
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 13, !dbg !18
  %ty_ptr63 = load i64, ptr %field62, align 8, !dbg !18
  ret i64 %ty_ptr63, !dbg !18

else58:                                           ; preds = %and.merge
  br label %merge59, !dbg !18

merge59:                                          ; preds = %else58
  br label %merge53, !dbg !18
}

declare i64 @str_eq(i64, i64)

define internal i64 @is_signed_field_type(i64 %0) !dbg !20 {
entry:
  %type_name = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %type_name, align 8, !dbg !19
  %type_name1 = load i64, ptr %type_name, align 8, !dbg !19, !tbaa !8
  %streq = call i64 @str_eq(i64 %type_name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !19
  %cond = trunc i64 %streq to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i64 1, !dbg !21

else:                                             ; preds = %entry
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %type_name2 = load i64, ptr %type_name, align 8, !dbg !21, !tbaa !8
  %streq3 = call i64 @str_eq(i64 %type_name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !21
  %cond4 = trunc i64 %streq3 to i1, !dbg !21
  br i1 %cond4, label %then5, label %else6, !dbg !21

then5:                                            ; preds = %merge
  ret i64 1, !dbg !22

else6:                                            ; preds = %merge
  br label %merge7, !dbg !22

merge7:                                           ; preds = %else6
  %type_name8 = load i64, ptr %type_name, align 8, !dbg !22, !tbaa !8
  %streq9 = call i64 @str_eq(i64 %type_name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !22
  %cond10 = trunc i64 %streq9 to i1, !dbg !22
  br i1 %cond10, label %then11, label %else12, !dbg !22

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !23

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !23

merge13:                                          ; preds = %else12
  %type_name14 = load i64, ptr %type_name, align 8, !dbg !23, !tbaa !8
  %streq15 = call i64 @str_eq(i64 %type_name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !23
  %cond16 = trunc i64 %streq15 to i1, !dbg !23
  br i1 %cond16, label %then17, label %else18, !dbg !23

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !24

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !24

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !25
}

define internal i64 @is_field_ptr_type(i64 %0, i64 %1) !dbg !26 {
entry:
  %ctx = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %ctx, align 8, !dbg !25
  %llvm_ty = alloca i64, align 8, !dbg !25
  store i64 %1, ptr %llvm_ty, align 8, !dbg !25
  %llvm_ty1 = load i64, ptr %llvm_ty, align 8, !dbg !27, !tbaa !8
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !8
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !27
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !27
  %ty_ptr = load i64, ptr %field, align 8, !dbg !27
  %eq = icmp eq i64 %llvm_ty1, %ty_ptr, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  ret i64 %eq.i64, !dbg !27
}

define i64 @codegen_struct_decl(i64 %0, i64 %1) !dbg !28 {
entry:
  %ctx = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %ctx, align 8, !dbg !27
  %d = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %d, align 8, !dbg !27
  %d1 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !47
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !47
  %fields = load i64, ptr %field, align 8, !dbg !47
  %call = call i64 @List.len(i64 %fields), !dbg !47
  %field_count = alloca i64, align 8, !dbg !47
  store i64 %call, ptr %field_count, align 8, !dbg !47
    #dbg_declare(ptr %field_count, !30, !DIExpression(), !48)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !8
  %d3 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr4 = inttoptr i64 %d3 to ptr, !dbg !47
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !47
  %name = load i64, ptr %field5, align 8, !dbg !47
  %call6 = call i64 @CodegenCtx.register_struct_count(i64 %ctx2, i64 %name, i64 %call), !dbg !47
  %d7 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr8 = inttoptr i64 %d7 to ptr, !dbg !47
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 8, !dbg !47
  %endianness = load i64, ptr %field9, align 8, !dbg !47
  %ne = icmp ne i64 %endianness, 0, !dbg !47
  %ne.i64 = zext i1 %ne to i64, !dbg !47
  %cond = trunc i64 %ne.i64 to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !8
  %d11 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr12 = inttoptr i64 %d11 to ptr, !dbg !47
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !47
  %name14 = load i64, ptr %field13, align 8, !dbg !47
  %d15 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr16 = inttoptr i64 %d15 to ptr, !dbg !47
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 8, !dbg !47
  %endianness18 = load i64, ptr %field17, align 8, !dbg !47
  %call19 = call i64 @CodegenCtx.register_struct_endianness(i64 %ctx10, i64 %name14, i64 %endianness18), !dbg !47
  br label %merge, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call19, %then ], [ 0, %else ], !dbg !47
  %d20 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr21 = inttoptr i64 %d20 to ptr, !dbg !47
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 9, !dbg !47
  %alignment = load i64, ptr %field22, align 8, !dbg !47
  %ne23 = icmp ne i64 %alignment, 0, !dbg !47
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !47
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !47
  br i1 %cond25, label %then26, label %else27, !dbg !47

then26:                                           ; preds = %merge
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !8
  %d30 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr31 = inttoptr i64 %d30 to ptr, !dbg !47
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !47
  %name33 = load i64, ptr %field32, align 8, !dbg !47
  %d34 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr35 = inttoptr i64 %d34 to ptr, !dbg !47
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 9, !dbg !47
  %alignment37 = load i64, ptr %field36, align 8, !dbg !47
  %call38 = call i64 @CodegenCtx.register_struct_alignment(i64 %ctx29, i64 %name33, i64 %alignment37), !dbg !47
  br label %merge28, !dbg !47

else27:                                           ; preds = %merge
  br label %merge28, !dbg !47

merge28:                                          ; preds = %else27, %then26
  %ifval39 = phi i64 [ %call38, %then26 ], [ 0, %else27 ], !dbg !47
  %d40 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr41 = inttoptr i64 %d40 to ptr, !dbg !47
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 10, !dbg !47
  %size_assert = load i64, ptr %field42, align 8, !dbg !47
  %ne43 = icmp ne i64 %size_assert, 0, !dbg !47
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !47
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !47
  br i1 %cond45, label %then46, label %else47, !dbg !47

then46:                                           ; preds = %merge28
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !8
  %d50 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr51 = inttoptr i64 %d50 to ptr, !dbg !47
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !47
  %name53 = load i64, ptr %field52, align 8, !dbg !47
  %d54 = load i64, ptr %d, align 8, !dbg !47, !tbaa !8
  %s.ptr55 = inttoptr i64 %d54 to ptr, !dbg !47
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 10, !dbg !47
  %size_assert57 = load i64, ptr %field56, align 8, !dbg !47
  %call58 = call i64 @CodegenCtx.register_struct_size_assert(i64 %ctx49, i64 %name53, i64 %size_assert57), !dbg !47
  br label %merge48, !dbg !47

else47:                                           ; preds = %merge28
  br label %merge48, !dbg !47

merge48:                                          ; preds = %else47, %then46
  %ifval59 = phi i64 [ %call58, %then46 ], [ 0, %else47 ], !dbg !47
  %fi = alloca i64, align 8, !dbg !49
  store i64 0, ptr %fi, align 8, !dbg !49
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %merge48
  %i = load i64, ptr %fi, align 8, !dbg !49
  %cmp = icmp slt i64 %i, %call, !dbg !49
  br i1 %cmp, label %for.body, label %for.end, !dbg !49

for.body:                                         ; preds = %for.cond
  %d60 = load i64, ptr %d, align 8, !dbg !50, !tbaa !8
  %s.ptr61 = inttoptr i64 %d60 to ptr, !dbg !50
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 4, !dbg !50
  %fields63 = load i64, ptr %field62, align 8, !dbg !50
  %fi64 = load i64, ptr %fi, align 8, !dbg !50, !tbaa !8
  %idx = call i64 @List.__index(i64 %fields63, i64 %fi64), !dbg !50
  %call65 = call i64 @FieldDecl.__field_get_name(i64 %idx), !dbg !50
  %fname = alloca i64, align 8, !dbg !50
  store i64 %call65, ptr %fname, align 8, !dbg !50
    #dbg_declare(ptr %fname, !31, !DIExpression(), !51)
  %d66 = load i64, ptr %d, align 8, !dbg !52, !tbaa !8
  %s.ptr67 = inttoptr i64 %d66 to ptr, !dbg !52
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 4, !dbg !52
  %fields69 = load i64, ptr %field68, align 8, !dbg !52
  %fi70 = load i64, ptr %fi, align 8, !dbg !52, !tbaa !8
  %idx71 = call i64 @List.__index(i64 %fields69, i64 %fi70), !dbg !52
  %call72 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx71), !dbg !52
  %fte = alloca i64, align 8, !dbg !52
  store i64 %call72, ptr %fte, align 8, !dbg !52
    #dbg_declare(ptr %fte, !32, !DIExpression(), !53)
  %call73 = call i64 @resolve_param_type_name(i64 %call72), !dbg !54
  %ftype_name = alloca i64, align 8, !dbg !54
  store i64 %call73, ptr %ftype_name, align 8, !dbg !54
    #dbg_declare(ptr %ftype_name, !33, !DIExpression(), !55)
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !54, !tbaa !8
  %d75 = load i64, ptr %d, align 8, !dbg !54, !tbaa !8
  %s.ptr76 = inttoptr i64 %d75 to ptr, !dbg !54
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 2, !dbg !54
  %name78 = load i64, ptr %field77, align 8, !dbg !54
  %fi79 = load i64, ptr %fi, align 8, !dbg !54, !tbaa !8
  %call80 = call i64 @CodegenCtx.register_struct_field(i64 %ctx74, i64 %name78, i64 %call65, i64 %fi79, i64 %call73), !dbg !54
  %call81 = call i64 @extract_list_elem_type_from_te(i64 %call72), !dbg !56
  %fld_elem_t = alloca i64, align 8, !dbg !56
  store i64 %call81, ptr %fld_elem_t, align 8, !dbg !56
    #dbg_declare(ptr %fld_elem_t, !34, !DIExpression(), !57)
  %streq = call i64 @str_eq(i64 %call81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !56
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !56
  %strne = zext i1 %strne.cmp to i64, !dbg !56
  %cond82 = trunc i64 %strne to i1, !dbg !56
  br i1 %cond82, label %then83, label %else84, !dbg !56

for.inc:                                          ; preds = %merge85
  %i.cur = load i64, ptr %fi, align 8, !dbg !56
  %i.next = add i64 %i.cur, 1, !dbg !56
  store i64 %i.next, ptr %fi, align 8, !dbg !56
  br label %for.cond, !dbg !56

for.end:                                          ; preds = %for.cond
  %gt = icmp sgt i64 %call, 0, !dbg !56
  %gt.i64 = zext i1 %gt to i64, !dbg !56
  %cond93 = trunc i64 %gt.i64 to i1, !dbg !56
  br i1 %cond93, label %then94, label %else95, !dbg !56

then83:                                           ; preds = %for.body
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !56, !tbaa !8
  %d87 = load i64, ptr %d, align 8, !dbg !56, !tbaa !8
  %s.ptr88 = inttoptr i64 %d87 to ptr, !dbg !56
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !56
  %name90 = load i64, ptr %field89, align 8, !dbg !56
  %call91 = call i64 @set_struct_field_list_elem_type(i64 %ctx86, i64 %name90, i64 %call65, i64 %call81), !dbg !56
  br label %merge85, !dbg !56

else84:                                           ; preds = %for.body
  br label %merge85, !dbg !56

merge85:                                          ; preds = %else84, %then83
  %ifval92 = phi i64 [ %call91, %then83 ], [ 0, %else84 ], !dbg !56
  br label %for.inc, !dbg !56

then94:                                           ; preds = %for.end
  %struct_ty = alloca i64, align 8, !dbg !58
  store i64 0, ptr %struct_ty, align 8, !dbg !58, !tbaa !8
    #dbg_declare(ptr %struct_ty, !35, !DIExpression(), !59)
  %call97 = call i64 @abi_is_typed(), !dbg !58
  %ne98 = icmp ne i64 %call97, 0, !dbg !58
  %ne.i6499 = zext i1 %ne98 to i64, !dbg !58
  %cond100 = trunc i64 %ne.i6499 to i1, !dbg !58
  br i1 %cond100, label %then101, label %else102, !dbg !58

else95:                                           ; preds = %for.end
  br label %merge96, !dbg !60

merge96:                                          ; preds = %else95, %merge103
  %ifval232 = phi i64 [ %ifval231, %merge103 ], [ 0, %else95 ], !dbg !60
  %d233 = load i64, ptr %d, align 8, !dbg !61, !tbaa !8
  %s.ptr234 = inttoptr i64 %d233 to ptr, !dbg !61
  %field235 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr234, i32 0, i32 5, !dbg !61
  %methods = load i64, ptr %field235, align 8, !dbg !61
  %call236 = call i64 @List.len(i64 %methods), !dbg !61
  %method_count = alloca i64, align 8, !dbg !61
  store i64 %call236, ptr %method_count, align 8, !dbg !61
    #dbg_declare(ptr %method_count, !45, !DIExpression(), !62)
  %gt237 = icmp sgt i64 %call236, 0, !dbg !61
  %gt.i64238 = zext i1 %gt237 to i64, !dbg !61
  %cond239 = trunc i64 %gt.i64238 to i1, !dbg !61
  br i1 %cond239, label %then240, label %else241, !dbg !61

then101:                                          ; preds = %then94
  %field_types = alloca i64, align 8, !dbg !63
  %call104 = call i64 @List.new(), !dbg !63
  store i64 %call104, ptr %field_types, align 8, !dbg !63, !tbaa !8
    #dbg_declare(ptr %field_types, !36, !DIExpression(), !64)
  %fi105 = alloca i64, align 8, !dbg !65
  store i64 0, ptr %fi105, align 8, !dbg !65
  br label %for.cond106, !dbg !65

else102:                                          ; preds = %then94
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !66, !tbaa !8
  %s.ptr194 = inttoptr i64 %ctx193 to ptr, !dbg !66
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 0, !dbg !66
  %llvm_ctx196 = load i64, ptr %field195, align 8, !dbg !66
  %call197 = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx196, i64 %call), !dbg !66
  store i64 %call197, ptr %struct_ty, align 8, !dbg !66, !tbaa !8
  %fi198 = alloca i64, align 8, !dbg !67
  store i64 0, ptr %fi198, align 8, !dbg !67
  br label %for.cond199, !dbg !67

merge103:                                         ; preds = %for.end202, %for.end152
  %ifval231 = phi i64 [ 0, %for.end152 ], [ 0, %for.end202 ], !dbg !60
  br label %merge96, !dbg !60

for.cond106:                                      ; preds = %for.inc108, %then101
  %i110 = load i64, ptr %fi105, align 8, !dbg !65
  %cmp111 = icmp slt i64 %i110, %call, !dbg !65
  br i1 %cmp111, label %for.body107, label %for.end109, !dbg !65

for.body107:                                      ; preds = %for.cond106
  %d112 = load i64, ptr %d, align 8, !dbg !68, !tbaa !8
  %s.ptr113 = inttoptr i64 %d112 to ptr, !dbg !68
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 4, !dbg !68
  %fields115 = load i64, ptr %field114, align 8, !dbg !68
  %fi116 = load i64, ptr %fi105, align 8, !dbg !68, !tbaa !8
  %idx117 = call i64 @List.__index(i64 %fields115, i64 %fi116), !dbg !68
  %call118 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx117), !dbg !68
  %fte119 = alloca i64, align 8, !dbg !68
  store i64 %call118, ptr %fte119, align 8, !dbg !68
    #dbg_declare(ptr %fte119, !37, !DIExpression(), !69)
  %call120 = call i64 @resolve_param_type_name(i64 %call118), !dbg !70
  %ftype_name121 = alloca i64, align 8, !dbg !70
  store i64 %call120, ptr %ftype_name121, align 8, !dbg !70
    #dbg_declare(ptr %ftype_name121, !38, !DIExpression(), !71)
  %field_types122 = load i64, ptr %field_types, align 8, !dbg !70, !tbaa !8
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !70, !tbaa !8
  %call124 = call i64 @resolve_field_llvm_type(i64 %ctx123, i64 %call120), !dbg !70
  %call125 = call i64 @List.push(i64 %field_types122, i64 %call124), !dbg !70
  br label %for.inc108, !dbg !70

for.inc108:                                       ; preds = %for.body107
  %i.cur126 = load i64, ptr %fi105, align 8, !dbg !70
  %i.next127 = add i64 %i.cur126, 1, !dbg !70
  store i64 %i.next127, ptr %fi105, align 8, !dbg !70
  br label %for.cond106, !dbg !70

for.end109:                                       ; preds = %for.cond106
  %d128 = load i64, ptr %d, align 8, !dbg !72, !tbaa !8
  %s.ptr129 = inttoptr i64 %d128 to ptr, !dbg !72
  %field130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr129, i32 0, i32 7, !dbg !72
  %packed = load i64, ptr %field130, align 8, !dbg !72
  %cond131 = trunc i64 %packed to i1, !dbg !72
  br i1 %cond131, label %then132, label %else133, !dbg !72

then132:                                          ; preds = %for.end109
  br label %merge134, !dbg !72

else133:                                          ; preds = %for.end109
  br label %merge134, !dbg !72

merge134:                                         ; preds = %else133, %then132
  %ifval135 = phi i64 [ 1, %then132 ], [ 0, %else133 ], !dbg !72
  %packed_flag = alloca i64, align 8, !dbg !72
  store i64 %ifval135, ptr %packed_flag, align 8, !dbg !72
    #dbg_declare(ptr %packed_flag, !39, !DIExpression(), !73)
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !74, !tbaa !8
  %s.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !74
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 0, !dbg !74
  %llvm_ctx = load i64, ptr %field138, align 8, !dbg !74
  %field_types139 = load i64, ptr %field_types, align 8, !dbg !74, !tbaa !8
  %call140 = call i64 @vela_make_struct_type_typed(i64 %llvm_ctx, i64 %field_types139, i64 %ifval135), !dbg !74
  store i64 %call140, ptr %struct_ty, align 8, !dbg !74, !tbaa !8
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !74, !tbaa !8
  %d142 = load i64, ptr %d, align 8, !dbg !74, !tbaa !8
  %s.ptr143 = inttoptr i64 %d142 to ptr, !dbg !74
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 2, !dbg !74
  %name145 = load i64, ptr %field144, align 8, !dbg !74
  %struct_ty146 = load i64, ptr %struct_ty, align 8, !dbg !74, !tbaa !8
  %call147 = call i64 @CodegenCtx.register_struct_llvm_type(i64 %ctx141, i64 %name145, i64 %struct_ty146), !dbg !74
  %fi148 = alloca i64, align 8, !dbg !75
  store i64 0, ptr %fi148, align 8, !dbg !75
  br label %for.cond149, !dbg !75

for.cond149:                                      ; preds = %for.inc151, %merge134
  %i153 = load i64, ptr %fi148, align 8, !dbg !75
  %cmp154 = icmp slt i64 %i153, %call, !dbg !75
  br i1 %cmp154, label %for.body150, label %for.end152, !dbg !75

for.body150:                                      ; preds = %for.cond149
  %d155 = load i64, ptr %d, align 8, !dbg !76, !tbaa !8
  %s.ptr156 = inttoptr i64 %d155 to ptr, !dbg !76
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 4, !dbg !76
  %fields158 = load i64, ptr %field157, align 8, !dbg !76
  %fi159 = load i64, ptr %fi148, align 8, !dbg !76, !tbaa !8
  %idx160 = call i64 @List.__index(i64 %fields158, i64 %fi159), !dbg !76
  %call161 = call i64 @FieldDecl.__field_get_name(i64 %idx160), !dbg !76
  %fname162 = alloca i64, align 8, !dbg !76
  store i64 %call161, ptr %fname162, align 8, !dbg !76
    #dbg_declare(ptr %fname162, !40, !DIExpression(), !77)
  %d163 = load i64, ptr %d, align 8, !dbg !78, !tbaa !8
  %s.ptr164 = inttoptr i64 %d163 to ptr, !dbg !78
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 4, !dbg !78
  %fields166 = load i64, ptr %field165, align 8, !dbg !78
  %fi167 = load i64, ptr %fi148, align 8, !dbg !78, !tbaa !8
  %idx168 = call i64 @List.__index(i64 %fields166, i64 %fi167), !dbg !78
  %call169 = call i64 @FieldDecl.__field_get_type_expr(i64 %idx168), !dbg !78
  %fte170 = alloca i64, align 8, !dbg !78
  store i64 %call169, ptr %fte170, align 8, !dbg !78
    #dbg_declare(ptr %fte170, !41, !DIExpression(), !79)
  %call171 = call i64 @resolve_param_type_name(i64 %call169), !dbg !80
  %ftype_name172 = alloca i64, align 8, !dbg !80
  store i64 %call171, ptr %ftype_name172, align 8, !dbg !80
    #dbg_declare(ptr %ftype_name172, !42, !DIExpression(), !81)
  %ctx173 = load i64, ptr %ctx, align 8, !dbg !82, !tbaa !8
  %call174 = call i64 @resolve_field_llvm_type(i64 %ctx173, i64 %call171), !dbg !82
  %field_llvm_ty = alloca i64, align 8, !dbg !82
  store i64 %call174, ptr %field_llvm_ty, align 8, !dbg !82
    #dbg_declare(ptr %field_llvm_ty, !43, !DIExpression(), !83)
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !82, !tbaa !8
  %d176 = load i64, ptr %d, align 8, !dbg !82, !tbaa !8
  %s.ptr177 = inttoptr i64 %d176 to ptr, !dbg !82
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 2, !dbg !82
  %name179 = load i64, ptr %field178, align 8, !dbg !82
  %fi180 = load i64, ptr %fi148, align 8, !dbg !82, !tbaa !8
  %struct_ty181 = load i64, ptr %struct_ty, align 8, !dbg !82, !tbaa !8
  %call182 = call i64 @emit_field_getter_typed(i64 %ctx175, i64 %name179, i64 %call161, i64 %fi180, i64 %struct_ty181, i64 %call174, i64 %call171), !dbg !82
  %ctx183 = load i64, ptr %ctx, align 8, !dbg !82, !tbaa !8
  %d184 = load i64, ptr %d, align 8, !dbg !82, !tbaa !8
  %s.ptr185 = inttoptr i64 %d184 to ptr, !dbg !82
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 2, !dbg !82
  %name187 = load i64, ptr %field186, align 8, !dbg !82
  %fi188 = load i64, ptr %fi148, align 8, !dbg !82, !tbaa !8
  %struct_ty189 = load i64, ptr %struct_ty, align 8, !dbg !82, !tbaa !8
  %call190 = call i64 @emit_field_setter_typed(i64 %ctx183, i64 %name187, i64 %call161, i64 %fi188, i64 %struct_ty189, i64 %call174, i64 %call171), !dbg !82
  br label %for.inc151, !dbg !82

for.inc151:                                       ; preds = %for.body150
  %i.cur191 = load i64, ptr %fi148, align 8, !dbg !82
  %i.next192 = add i64 %i.cur191, 1, !dbg !82
  store i64 %i.next192, ptr %fi148, align 8, !dbg !82
  br label %for.cond149, !dbg !82

for.end152:                                       ; preds = %for.cond149
  br label %merge103, !dbg !82

for.cond199:                                      ; preds = %for.inc201, %else102
  %i203 = load i64, ptr %fi198, align 8, !dbg !67
  %cmp204 = icmp slt i64 %i203, %call, !dbg !67
  br i1 %cmp204, label %for.body200, label %for.end202, !dbg !67

for.body200:                                      ; preds = %for.cond199
  %d205 = load i64, ptr %d, align 8, !dbg !60, !tbaa !8
  %s.ptr206 = inttoptr i64 %d205 to ptr, !dbg !60
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 4, !dbg !60
  %fields208 = load i64, ptr %field207, align 8, !dbg !60
  %fi209 = load i64, ptr %fi198, align 8, !dbg !60, !tbaa !8
  %idx210 = call i64 @List.__index(i64 %fields208, i64 %fi209), !dbg !60
  %call211 = call i64 @FieldDecl.__field_get_name(i64 %idx210), !dbg !60
  %fname212 = alloca i64, align 8, !dbg !60
  store i64 %call211, ptr %fname212, align 8, !dbg !60
    #dbg_declare(ptr %fname212, !44, !DIExpression(), !84)
  %ctx213 = load i64, ptr %ctx, align 8, !dbg !60, !tbaa !8
  %d214 = load i64, ptr %d, align 8, !dbg !60, !tbaa !8
  %s.ptr215 = inttoptr i64 %d214 to ptr, !dbg !60
  %field216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr215, i32 0, i32 2, !dbg !60
  %name217 = load i64, ptr %field216, align 8, !dbg !60
  %fi218 = load i64, ptr %fi198, align 8, !dbg !60, !tbaa !8
  %struct_ty219 = load i64, ptr %struct_ty, align 8, !dbg !60, !tbaa !8
  %call220 = call i64 @emit_field_getter(i64 %ctx213, i64 %name217, i64 %call211, i64 %fi218, i64 %struct_ty219), !dbg !60
  %ctx221 = load i64, ptr %ctx, align 8, !dbg !60, !tbaa !8
  %d222 = load i64, ptr %d, align 8, !dbg !60, !tbaa !8
  %s.ptr223 = inttoptr i64 %d222 to ptr, !dbg !60
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr223, i32 0, i32 2, !dbg !60
  %name225 = load i64, ptr %field224, align 8, !dbg !60
  %fi226 = load i64, ptr %fi198, align 8, !dbg !60, !tbaa !8
  %struct_ty227 = load i64, ptr %struct_ty, align 8, !dbg !60, !tbaa !8
  %call228 = call i64 @emit_field_setter(i64 %ctx221, i64 %name225, i64 %call211, i64 %fi226, i64 %struct_ty227), !dbg !60
  br label %for.inc201, !dbg !60

for.inc201:                                       ; preds = %for.body200
  %i.cur229 = load i64, ptr %fi198, align 8, !dbg !60
  %i.next230 = add i64 %i.cur229, 1, !dbg !60
  store i64 %i.next230, ptr %fi198, align 8, !dbg !60
  br label %for.cond199, !dbg !60

for.end202:                                       ; preds = %for.cond199
  br label %merge103, !dbg !60

then240:                                          ; preds = %merge96
  %d243 = load i64, ptr %d, align 8, !dbg !85, !tbaa !8
  %s.ptr244 = inttoptr i64 %d243 to ptr, !dbg !85
  %field245 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr244, i32 0, i32 2, !dbg !85
  %name246 = load i64, ptr %field245, align 8, !dbg !85
  %ctx247 = load i64, ptr %ctx, align 8, !dbg !85, !tbaa !8
  %s.ptr248 = inttoptr i64 %ctx247 to ptr, !dbg !85
  %field249 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr248, i32 0, i32 44, !dbg !85
  store i64 %name246, ptr %field249, align 8, !dbg !85
  %mi = alloca i64, align 8, !dbg !86
  store i64 0, ptr %mi, align 8, !dbg !86
  br label %for.cond250, !dbg !86

else241:                                          ; preds = %merge96
  br label %merge242, !dbg !87

merge242:                                         ; preds = %else241, %for.end253
  %ifval269 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), %for.end253 ], [ 0, %else241 ], !dbg !87
  %ctx270 = load i64, ptr %ctx, align 8, !dbg !87, !tbaa !8
  %d271 = load i64, ptr %d, align 8, !dbg !87, !tbaa !8
  %call272 = call i64 @emit_json_serialize(i64 %ctx270, i64 %d271), !dbg !87
  ret i64 %call272, !dbg !87

for.cond250:                                      ; preds = %for.inc252, %then240
  %i254 = load i64, ptr %mi, align 8, !dbg !86
  %cmp255 = icmp slt i64 %i254, %call236, !dbg !86
  br i1 %cmp255, label %for.body251, label %for.end253, !dbg !86

for.body251:                                      ; preds = %for.cond250
  %d256 = load i64, ptr %d, align 8, !dbg !88, !tbaa !8
  %s.ptr257 = inttoptr i64 %d256 to ptr, !dbg !88
  %field258 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr257, i32 0, i32 5, !dbg !88
  %methods259 = load i64, ptr %field258, align 8, !dbg !88
  %mi260 = load i64, ptr %mi, align 8, !dbg !88, !tbaa !8
  %idx261 = call i64 @List.__index(i64 %methods259, i64 %mi260), !dbg !88
  %method = alloca i64, align 8, !dbg !88
  store i64 %idx261, ptr %method, align 8, !dbg !88
    #dbg_declare(ptr %method, !46, !DIExpression(), !89)
  %ctx262 = load i64, ptr %ctx, align 8, !dbg !88, !tbaa !8
  %call263 = call i64 @codegen_fn_decl(i64 %ctx262, i64 %idx261), !dbg !88
  br label %for.inc252, !dbg !88

for.inc252:                                       ; preds = %for.body251
  %i.cur264 = load i64, ptr %mi, align 8, !dbg !88
  %i.next265 = add i64 %i.cur264, 1, !dbg !88
  store i64 %i.next265, ptr %mi, align 8, !dbg !88
  br label %for.cond250, !dbg !88

for.end253:                                       ; preds = %for.cond250
  %ctx266 = load i64, ptr %ctx, align 8, !dbg !87, !tbaa !8
  %s.ptr267 = inttoptr i64 %ctx266 to ptr, !dbg !87
  %field268 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr267, i32 0, i32 44, !dbg !87
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field268, align 8, !dbg !87
  br label %merge242, !dbg !87
}

declare i64 @List.len(i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

declare i64 @CodegenCtx.register_struct_endianness(i64, i64, i64)

declare i64 @CodegenCtx.register_struct_alignment(i64, i64, i64)

declare i64 @CodegenCtx.register_struct_size_assert(i64, i64, i64)

declare i64 @FieldDecl.__field_get_name(i64)

declare i64 @List.__index(i64, i64)

declare i64 @FieldDecl.__field_get_type_expr(i64)

declare i64 @resolve_param_type_name(i64)

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.register_struct_llvm_type(i64, i64, i64)

define i64 @emit_field_getter_typed(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !90 {
entry:
  %ctx = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %ctx, align 8, !dbg !111
  %sname = alloca i64, align 8, !dbg !111
  store i64 %1, ptr %sname, align 8, !dbg !111
  %fname = alloca i64, align 8, !dbg !111
  store i64 %2, ptr %fname, align 8, !dbg !111
  %idx = alloca i64, align 8, !dbg !111
  store i64 %3, ptr %idx, align 8, !dbg !111
  %sty = alloca i64, align 8, !dbg !111
  store i64 %4, ptr %sty, align 8, !dbg !111
  %field_ty = alloca i64, align 8, !dbg !111
  store i64 %5, ptr %field_ty, align 8, !dbg !111
  %field_type_name = alloca i64, align 8, !dbg !111
  store i64 %6, ptr %field_type_name, align 8, !dbg !111
  %sname1 = load i64, ptr %sname, align 8, !dbg !124, !tbaa !8
  %fname2 = load i64, ptr %fname, align 8, !dbg !124, !tbaa !8
  %call = call i64 @vela_str_concat3(i64 %sname1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %fname2), !dbg !124
  %getter_name = alloca i64, align 8, !dbg !124
  store i64 %call, ptr %getter_name, align 8, !dbg !124
    #dbg_declare(ptr %getter_name, !92, !DIExpression(), !125)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !126, !tbaa !8
  %s.ptr = inttoptr i64 %ctx3 to ptr, !dbg !126
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !126
  %module = load i64, ptr %field, align 8, !dbg !126
  %call4 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call), !dbg !126
  %existing = alloca i64, align 8, !dbg !126
  store i64 %call4, ptr %existing, align 8, !dbg !126
    #dbg_declare(ptr %existing, !93, !DIExpression(), !127)
  %ne = icmp ne i64 %call4, 0, !dbg !126
  %ne.i64 = zext i1 %ne to i64, !dbg !126
  %cond = trunc i64 %ne.i64 to i1, !dbg !126
  br i1 %cond, label %then, label %else, !dbg !126

then:                                             ; preds = %entry
  %call5 = call i64 @LLVMCountBasicBlocks(i64 %call4), !dbg !126
  %ne6 = icmp ne i64 %call5, 0, !dbg !126
  %ne.i647 = zext i1 %ne6 to i64, !dbg !126
  %cond8 = trunc i64 %ne.i647 to i1, !dbg !126
  br i1 %cond8, label %then9, label %else10, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !8
  %call73 = call i64 @codegen_target_ty_size(i64 %ctx72), !dbg !129
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !129, !tbaa !8
  %s.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !129
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 13, !dbg !129
  %ty_ptr77 = load i64, ptr %field76, align 8, !dbg !129
  %call78 = call i64 @vela_make_fn_type_i64(i64 %call73, i64 %ty_ptr77, i64 1, i64 0), !dbg !129
  %fn_ty = alloca i64, align 8, !dbg !129
  store i64 %call78, ptr %fn_ty, align 8, !dbg !129
    #dbg_declare(ptr %fn_ty, !102, !DIExpression(), !130)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !131, !tbaa !8
  %s.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !131
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 1, !dbg !131
  %module82 = load i64, ptr %field81, align 8, !dbg !131
  %call83 = call i64 @LLVMAddFunction(i64 %module82, i64 %call, i64 %call78), !dbg !131
  %fn_val = alloca i64, align 8, !dbg !131
  store i64 %call83, ptr %fn_val, align 8, !dbg !131
    #dbg_declare(ptr %fn_val, !103, !DIExpression(), !132)
  %call84 = call i64 @LLVMSetLinkage(i64 %call83, i64 10), !dbg !131
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !133, !tbaa !8
  %s.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !133
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 0, !dbg !133
  %llvm_ctx88 = load i64, ptr %field87, align 8, !dbg !133
  %call89 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx88, i64 %call83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !133
  %bb90 = alloca i64, align 8, !dbg !133
  store i64 %call89, ptr %bb90, align 8, !dbg !133
    #dbg_declare(ptr %bb90, !104, !DIExpression(), !134)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !8
  %s.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !135
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 2, !dbg !135
  %builder94 = load i64, ptr %field93, align 8, !dbg !135
  %call95 = call i64 @LLVMGetInsertBlock(i64 %builder94), !dbg !135
  %prev_bb96 = alloca i64, align 8, !dbg !135
  store i64 %call95, ptr %prev_bb96, align 8, !dbg !135
    #dbg_declare(ptr %prev_bb96, !105, !DIExpression(), !136)
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !135, !tbaa !8
  %s.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !135
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 2, !dbg !135
  %builder100 = load i64, ptr %field99, align 8, !dbg !135
  %call101 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder100, i64 %call89), !dbg !135
  %call102 = call i64 @LLVMGetParam(i64 %call83, i64 0), !dbg !137
  %self_val = alloca i64, align 8, !dbg !137
  store i64 %call102, ptr %self_val, align 8, !dbg !137
    #dbg_declare(ptr %self_val, !106, !DIExpression(), !138)
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !139, !tbaa !8
  %s.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !139
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 2, !dbg !139
  %builder106 = load i64, ptr %field105, align 8, !dbg !139
  %sty107 = load i64, ptr %sty, align 8, !dbg !139, !tbaa !8
  %idx108 = load i64, ptr %idx, align 8, !dbg !139, !tbaa !8
  %call109 = call i64 @vela_build_struct_gep(i64 %builder106, i64 %sty107, i64 %call102, i64 %idx108, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !139
  %gep110 = alloca i64, align 8, !dbg !139
  store i64 %call109, ptr %gep110, align 8, !dbg !139
    #dbg_declare(ptr %gep110, !107, !DIExpression(), !140)
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !141, !tbaa !8
  %s.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !141
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr112, i32 0, i32 2, !dbg !141
  %builder114 = load i64, ptr %field113, align 8, !dbg !141
  %field_ty115 = load i64, ptr %field_ty, align 8, !dbg !141, !tbaa !8
  %fname116 = load i64, ptr %fname, align 8, !dbg !141, !tbaa !8
  %call117 = call i64 @LLVMBuildLoad2(i64 %builder114, i64 %field_ty115, i64 %call109, i64 %fname116), !dbg !141
  %raw118 = alloca i64, align 8, !dbg !141
  store i64 %call117, ptr %raw118, align 8, !dbg !141
    #dbg_declare(ptr %raw118, !108, !DIExpression(), !142)
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !143, !tbaa !8
  %sname120 = load i64, ptr %sname, align 8, !dbg !143, !tbaa !8
  %field_ty121 = load i64, ptr %field_ty, align 8, !dbg !143, !tbaa !8
  %call122 = call i64 @endian_swap_on_load(i64 %ctx119, i64 %call117, i64 %sname120, i64 %field_ty121), !dbg !143
  %swapped123 = alloca i64, align 8, !dbg !143
  store i64 %call122, ptr %swapped123, align 8, !dbg !143
    #dbg_declare(ptr %swapped123, !109, !DIExpression(), !144)
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !145, !tbaa !8
  %field_ty125 = load i64, ptr %field_ty, align 8, !dbg !145, !tbaa !8
  %field_type_name126 = load i64, ptr %field_type_name, align 8, !dbg !145, !tbaa !8
  %call127 = call i64 @field_load_to_native(i64 %ctx124, i64 %call122, i64 %field_ty125, i64 %field_type_name126), !dbg !145
  %result128 = alloca i64, align 8, !dbg !145
  store i64 %call127, ptr %result128, align 8, !dbg !145
    #dbg_declare(ptr %result128, !110, !DIExpression(), !146)
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !145, !tbaa !8
  %s.ptr130 = inttoptr i64 %ctx129 to ptr, !dbg !145
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 2, !dbg !145
  %builder132 = load i64, ptr %field131, align 8, !dbg !145
  %call133 = call i64 @LLVMBuildRet(i64 %builder132, i64 %call127), !dbg !145
  %ne134 = icmp ne i64 %call95, 0, !dbg !145
  %ne.i64135 = zext i1 %ne134 to i64, !dbg !145
  %cond136 = trunc i64 %ne.i64135 to i1, !dbg !145
  br i1 %cond136, label %then137, label %else138, !dbg !145

then9:                                            ; preds = %then
  ret i64 0, !dbg !147

else10:                                           ; preds = %then
  br label %merge11, !dbg !147

merge11:                                          ; preds = %else10
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !148, !tbaa !8
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !148
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !148
  %llvm_ctx = load i64, ptr %field14, align 8, !dbg !148
  %call15 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !148
  %bb = alloca i64, align 8, !dbg !148
  store i64 %call15, ptr %bb, align 8, !dbg !148
    #dbg_declare(ptr %bb, !94, !DIExpression(), !149)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !8
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !150
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !150
  %builder = load i64, ptr %field18, align 8, !dbg !150
  %call19 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !150
  %prev_bb = alloca i64, align 8, !dbg !150
  store i64 %call19, ptr %prev_bb, align 8, !dbg !150
    #dbg_declare(ptr %prev_bb, !95, !DIExpression(), !151)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !150, !tbaa !8
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !150
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !150
  %builder23 = load i64, ptr %field22, align 8, !dbg !150
  %call24 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder23, i64 %call15), !dbg !150
  %call25 = call i64 @LLVMGetParam(i64 %call4, i64 0), !dbg !152
  %self_raw = alloca i64, align 8, !dbg !152
  store i64 %call25, ptr %self_raw, align 8, !dbg !152
    #dbg_declare(ptr %self_raw, !96, !DIExpression(), !153)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !154, !tbaa !8
  %s.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !154
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !154
  %builder29 = load i64, ptr %field28, align 8, !dbg !154
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !154, !tbaa !8
  %s.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !154
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 13, !dbg !154
  %ty_ptr = load i64, ptr %field32, align 8, !dbg !154
  %call33 = call i64 @LLVMBuildIntToPtr(i64 %builder29, i64 %call25, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !154
  %self_ptr = alloca i64, align 8, !dbg !154
  store i64 %call33, ptr %self_ptr, align 8, !dbg !154
    #dbg_declare(ptr %self_ptr, !97, !DIExpression(), !155)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !156, !tbaa !8
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !156
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !156
  %builder37 = load i64, ptr %field36, align 8, !dbg !156
  %sty38 = load i64, ptr %sty, align 8, !dbg !156, !tbaa !8
  %idx39 = load i64, ptr %idx, align 8, !dbg !156, !tbaa !8
  %call40 = call i64 @vela_build_struct_gep(i64 %builder37, i64 %sty38, i64 %call33, i64 %idx39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !156
  %gep = alloca i64, align 8, !dbg !156
  store i64 %call40, ptr %gep, align 8, !dbg !156
    #dbg_declare(ptr %gep, !98, !DIExpression(), !157)
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !158, !tbaa !8
  %s.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !158
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !158
  %builder44 = load i64, ptr %field43, align 8, !dbg !158
  %field_ty45 = load i64, ptr %field_ty, align 8, !dbg !158, !tbaa !8
  %fname46 = load i64, ptr %fname, align 8, !dbg !158, !tbaa !8
  %call47 = call i64 @LLVMBuildLoad2(i64 %builder44, i64 %field_ty45, i64 %call40, i64 %fname46), !dbg !158
  %raw = alloca i64, align 8, !dbg !158
  store i64 %call47, ptr %raw, align 8, !dbg !158
    #dbg_declare(ptr %raw, !99, !DIExpression(), !159)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !8
  %sname49 = load i64, ptr %sname, align 8, !dbg !160, !tbaa !8
  %field_ty50 = load i64, ptr %field_ty, align 8, !dbg !160, !tbaa !8
  %call51 = call i64 @endian_swap_on_load(i64 %ctx48, i64 %call47, i64 %sname49, i64 %field_ty50), !dbg !160
  %swapped = alloca i64, align 8, !dbg !160
  store i64 %call51, ptr %swapped, align 8, !dbg !160
    #dbg_declare(ptr %swapped, !100, !DIExpression(), !161)
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !162, !tbaa !8
  %field_ty53 = load i64, ptr %field_ty, align 8, !dbg !162, !tbaa !8
  %field_type_name54 = load i64, ptr %field_type_name, align 8, !dbg !162, !tbaa !8
  %call55 = call i64 @field_load_to_native(i64 %ctx52, i64 %call51, i64 %field_ty53, i64 %field_type_name54), !dbg !162
  %result = alloca i64, align 8, !dbg !162
  store i64 %call55, ptr %result, align 8, !dbg !162
    #dbg_declare(ptr %result, !101, !DIExpression(), !163)
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !162, !tbaa !8
  %s.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !162
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 2, !dbg !162
  %builder59 = load i64, ptr %field58, align 8, !dbg !162
  %call60 = call i64 @LLVMBuildRet(i64 %builder59, i64 %call55), !dbg !162
  %ne61 = icmp ne i64 %call19, 0, !dbg !162
  %ne.i6462 = zext i1 %ne61 to i64, !dbg !162
  %cond63 = trunc i64 %ne.i6462 to i1, !dbg !162
  br i1 %cond63, label %then64, label %else65, !dbg !162

then64:                                           ; preds = %merge11
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !162, !tbaa !8
  %s.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !162
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 2, !dbg !162
  %builder70 = load i64, ptr %field69, align 8, !dbg !162
  %call71 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder70, i64 %call19), !dbg !162
  br label %merge66, !dbg !162

else65:                                           ; preds = %merge11
  br label %merge66, !dbg !162

merge66:                                          ; preds = %else65, %then64
  %ifval = phi i64 [ %call71, %then64 ], [ 0, %else65 ], !dbg !162
  ret i64 0, !dbg !128

then137:                                          ; preds = %merge
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !145, !tbaa !8
  %s.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !145
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 2, !dbg !145
  %builder143 = load i64, ptr %field142, align 8, !dbg !145
  %call144 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder143, i64 %call95), !dbg !145
  br label %merge139, !dbg !145

else138:                                          ; preds = %merge
  br label %merge139, !dbg !145

merge139:                                         ; preds = %else138, %then137
  %ifval145 = phi i64 [ %call144, %then137 ], [ 0, %else138 ], !dbg !145
  ret i64 %ifval145, !dbg !145
}

define i64 @emit_field_setter_typed(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6) !dbg !164 {
entry:
  %ctx = alloca i64, align 8, !dbg !188
  store i64 %0, ptr %ctx, align 8, !dbg !188
  %sname = alloca i64, align 8, !dbg !188
  store i64 %1, ptr %sname, align 8, !dbg !188
  %fname = alloca i64, align 8, !dbg !188
  store i64 %2, ptr %fname, align 8, !dbg !188
  %idx = alloca i64, align 8, !dbg !188
  store i64 %3, ptr %idx, align 8, !dbg !188
  %sty = alloca i64, align 8, !dbg !188
  store i64 %4, ptr %sty, align 8, !dbg !188
  %field_ty = alloca i64, align 8, !dbg !188
  store i64 %5, ptr %field_ty, align 8, !dbg !188
  %field_type_name = alloca i64, align 8, !dbg !188
  store i64 %6, ptr %field_type_name, align 8, !dbg !188
  %sname1 = load i64, ptr %sname, align 8, !dbg !202, !tbaa !8
  %fname2 = load i64, ptr %fname, align 8, !dbg !202, !tbaa !8
  %call = call i64 @vela_str_concat3(i64 %sname1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %fname2), !dbg !202
  %setter_name = alloca i64, align 8, !dbg !202
  store i64 %call, ptr %setter_name, align 8, !dbg !202
    #dbg_declare(ptr %setter_name, !166, !DIExpression(), !203)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !204, !tbaa !8
  %s.ptr = inttoptr i64 %ctx3 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !204
  %module = load i64, ptr %field, align 8, !dbg !204
  %call4 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call), !dbg !204
  %existing = alloca i64, align 8, !dbg !204
  store i64 %call4, ptr %existing, align 8, !dbg !204
    #dbg_declare(ptr %existing, !167, !DIExpression(), !205)
  %ne = icmp ne i64 %call4, 0, !dbg !204
  %ne.i64 = zext i1 %ne to i64, !dbg !204
  %cond = trunc i64 %ne.i64 to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  %call5 = call i64 @LLVMCountBasicBlocks(i64 %call4), !dbg !204
  %ne6 = icmp ne i64 %call5, 0, !dbg !204
  %ne.i647 = zext i1 %ne6 to i64, !dbg !204
  %cond8 = trunc i64 %ne.i647 to i1, !dbg !204
  br i1 %cond8, label %then9, label %else10, !dbg !204

else:                                             ; preds = %entry
  br label %merge, !dbg !206

merge:                                            ; preds = %else
  %param_types = alloca i64, align 8, !dbg !207
  %call74 = call i64 @List.new(), !dbg !207
  store i64 %call74, ptr %param_types, align 8, !dbg !207, !tbaa !8
    #dbg_declare(ptr %param_types, !177, !DIExpression(), !208)
  %param_types75 = load i64, ptr %param_types, align 8, !dbg !207, !tbaa !8
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !207, !tbaa !8
  %s.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !207
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 13, !dbg !207
  %ty_ptr79 = load i64, ptr %field78, align 8, !dbg !207
  %call80 = call i64 @List.push(i64 %param_types75, i64 %ty_ptr79), !dbg !207
  %param_types81 = load i64, ptr %param_types, align 8, !dbg !207, !tbaa !8
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !207, !tbaa !8
  %call83 = call i64 @codegen_target_ty_size(i64 %ctx82), !dbg !207
  %call84 = call i64 @List.push(i64 %param_types81, i64 %call83), !dbg !207
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !209, !tbaa !8
  %call86 = call i64 @codegen_target_ty_size(i64 %ctx85), !dbg !209
  %param_types87 = load i64, ptr %param_types, align 8, !dbg !209, !tbaa !8
  %call88 = call i64 @vela_make_fn_type_typed(i64 %call86, i64 %param_types87, i64 0), !dbg !209
  %fn_ty = alloca i64, align 8, !dbg !209
  store i64 %call88, ptr %fn_ty, align 8, !dbg !209
    #dbg_declare(ptr %fn_ty, !178, !DIExpression(), !210)
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !8
  %s.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !211
  %field91 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 1, !dbg !211
  %module92 = load i64, ptr %field91, align 8, !dbg !211
  %call93 = call i64 @LLVMAddFunction(i64 %module92, i64 %call, i64 %call88), !dbg !211
  %fn_val = alloca i64, align 8, !dbg !211
  store i64 %call93, ptr %fn_val, align 8, !dbg !211
    #dbg_declare(ptr %fn_val, !179, !DIExpression(), !212)
  %call94 = call i64 @LLVMSetLinkage(i64 %call93, i64 10), !dbg !211
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !8
  %s.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !213
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 0, !dbg !213
  %llvm_ctx98 = load i64, ptr %field97, align 8, !dbg !213
  %call99 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx98, i64 %call93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !213
  %bb100 = alloca i64, align 8, !dbg !213
  store i64 %call99, ptr %bb100, align 8, !dbg !213
    #dbg_declare(ptr %bb100, !180, !DIExpression(), !214)
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !8
  %s.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !215
  %field103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr102, i32 0, i32 2, !dbg !215
  %builder104 = load i64, ptr %field103, align 8, !dbg !215
  %call105 = call i64 @LLVMGetInsertBlock(i64 %builder104), !dbg !215
  %prev_bb106 = alloca i64, align 8, !dbg !215
  store i64 %call105, ptr %prev_bb106, align 8, !dbg !215
    #dbg_declare(ptr %prev_bb106, !181, !DIExpression(), !216)
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !8
  %s.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !215
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !215
  %builder110 = load i64, ptr %field109, align 8, !dbg !215
  %call111 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder110, i64 %call99), !dbg !215
  %call112 = call i64 @LLVMGetParam(i64 %call93, i64 0), !dbg !217
  %self_val = alloca i64, align 8, !dbg !217
  store i64 %call112, ptr %self_val, align 8, !dbg !217
    #dbg_declare(ptr %self_val, !182, !DIExpression(), !218)
  %call113 = call i64 @LLVMGetParam(i64 %call93, i64 1), !dbg !219
  %new_val114 = alloca i64, align 8, !dbg !219
  store i64 %call113, ptr %new_val114, align 8, !dbg !219
    #dbg_declare(ptr %new_val114, !183, !DIExpression(), !220)
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !221, !tbaa !8
  %s.ptr116 = inttoptr i64 %ctx115 to ptr, !dbg !221
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 2, !dbg !221
  %builder118 = load i64, ptr %field117, align 8, !dbg !221
  %sty119 = load i64, ptr %sty, align 8, !dbg !221, !tbaa !8
  %idx120 = load i64, ptr %idx, align 8, !dbg !221, !tbaa !8
  %call121 = call i64 @vela_build_struct_gep(i64 %builder118, i64 %sty119, i64 %call112, i64 %idx120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !221
  %gep122 = alloca i64, align 8, !dbg !221
  store i64 %call121, ptr %gep122, align 8, !dbg !221
    #dbg_declare(ptr %gep122, !184, !DIExpression(), !222)
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !8
  %field_ty124 = load i64, ptr %field_ty, align 8, !dbg !223, !tbaa !8
  %field_type_name125 = load i64, ptr %field_type_name, align 8, !dbg !223, !tbaa !8
  %call126 = call i64 @native_to_field_store(i64 %ctx123, i64 %call113, i64 %field_ty124, i64 %field_type_name125), !dbg !223
  %store_val127 = alloca i64, align 8, !dbg !223
  store i64 %call126, ptr %store_val127, align 8, !dbg !223
    #dbg_declare(ptr %store_val127, !185, !DIExpression(), !224)
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !225, !tbaa !8
  %sname129 = load i64, ptr %sname, align 8, !dbg !225, !tbaa !8
  %field_ty130 = load i64, ptr %field_ty, align 8, !dbg !225, !tbaa !8
  %call131 = call i64 @endian_swap_on_store(i64 %ctx128, i64 %call126, i64 %sname129, i64 %field_ty130), !dbg !225
  %store_swapped132 = alloca i64, align 8, !dbg !225
  store i64 %call131, ptr %store_swapped132, align 8, !dbg !225
    #dbg_declare(ptr %store_swapped132, !186, !DIExpression(), !226)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !225, !tbaa !8
  %s.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !225
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 2, !dbg !225
  %builder136 = load i64, ptr %field135, align 8, !dbg !225
  %call137 = call i64 @LLVMBuildStore(i64 %builder136, i64 %call131, i64 %call121), !dbg !225
  %ctx138 = load i64, ptr %ctx, align 8, !dbg !227, !tbaa !8
  %call139 = call i64 @codegen_target_ty_size(i64 %ctx138), !dbg !227
  %call140 = call i64 @LLVMConstInt(i64 %call139, i64 0, i64 0), !dbg !227
  %zero141 = alloca i64, align 8, !dbg !227
  store i64 %call140, ptr %zero141, align 8, !dbg !227
    #dbg_declare(ptr %zero141, !187, !DIExpression(), !228)
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !227, !tbaa !8
  %s.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !227
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 2, !dbg !227
  %builder145 = load i64, ptr %field144, align 8, !dbg !227
  %call146 = call i64 @LLVMBuildRet(i64 %builder145, i64 %call140), !dbg !227
  %ne147 = icmp ne i64 %call105, 0, !dbg !227
  %ne.i64148 = zext i1 %ne147 to i64, !dbg !227
  %cond149 = trunc i64 %ne.i64148 to i1, !dbg !227
  br i1 %cond149, label %then150, label %else151, !dbg !227

then9:                                            ; preds = %then
  ret i64 0, !dbg !229

else10:                                           ; preds = %then
  br label %merge11, !dbg !229

merge11:                                          ; preds = %else10
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !8
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !230
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !230
  %llvm_ctx = load i64, ptr %field14, align 8, !dbg !230
  %call15 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !230
  %bb = alloca i64, align 8, !dbg !230
  store i64 %call15, ptr %bb, align 8, !dbg !230
    #dbg_declare(ptr %bb, !168, !DIExpression(), !231)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !8
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !232
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !232
  %builder = load i64, ptr %field18, align 8, !dbg !232
  %call19 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !232
  %prev_bb = alloca i64, align 8, !dbg !232
  store i64 %call19, ptr %prev_bb, align 8, !dbg !232
    #dbg_declare(ptr %prev_bb, !169, !DIExpression(), !233)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !8
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !232
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !232
  %builder23 = load i64, ptr %field22, align 8, !dbg !232
  %call24 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder23, i64 %call15), !dbg !232
  %call25 = call i64 @LLVMGetParam(i64 %call4, i64 0), !dbg !234
  %self_raw = alloca i64, align 8, !dbg !234
  store i64 %call25, ptr %self_raw, align 8, !dbg !234
    #dbg_declare(ptr %self_raw, !170, !DIExpression(), !235)
  %call26 = call i64 @LLVMGetParam(i64 %call4, i64 1), !dbg !236
  %new_val = alloca i64, align 8, !dbg !236
  store i64 %call26, ptr %new_val, align 8, !dbg !236
    #dbg_declare(ptr %new_val, !171, !DIExpression(), !237)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !8
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !238
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !238
  %builder30 = load i64, ptr %field29, align 8, !dbg !238
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !8
  %s.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !238
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 13, !dbg !238
  %ty_ptr = load i64, ptr %field33, align 8, !dbg !238
  %call34 = call i64 @LLVMBuildIntToPtr(i64 %builder30, i64 %call25, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !238
  %self_ptr = alloca i64, align 8, !dbg !238
  store i64 %call34, ptr %self_ptr, align 8, !dbg !238
    #dbg_declare(ptr %self_ptr, !172, !DIExpression(), !239)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !240, !tbaa !8
  %s.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !240
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !240
  %builder38 = load i64, ptr %field37, align 8, !dbg !240
  %sty39 = load i64, ptr %sty, align 8, !dbg !240, !tbaa !8
  %idx40 = load i64, ptr %idx, align 8, !dbg !240, !tbaa !8
  %call41 = call i64 @vela_build_struct_gep(i64 %builder38, i64 %sty39, i64 %call34, i64 %idx40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !240
  %gep = alloca i64, align 8, !dbg !240
  store i64 %call41, ptr %gep, align 8, !dbg !240
    #dbg_declare(ptr %gep, !173, !DIExpression(), !241)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !242, !tbaa !8
  %field_ty43 = load i64, ptr %field_ty, align 8, !dbg !242, !tbaa !8
  %field_type_name44 = load i64, ptr %field_type_name, align 8, !dbg !242, !tbaa !8
  %call45 = call i64 @native_to_field_store(i64 %ctx42, i64 %call26, i64 %field_ty43, i64 %field_type_name44), !dbg !242
  %store_val = alloca i64, align 8, !dbg !242
  store i64 %call45, ptr %store_val, align 8, !dbg !242
    #dbg_declare(ptr %store_val, !174, !DIExpression(), !243)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !244, !tbaa !8
  %sname47 = load i64, ptr %sname, align 8, !dbg !244, !tbaa !8
  %field_ty48 = load i64, ptr %field_ty, align 8, !dbg !244, !tbaa !8
  %call49 = call i64 @endian_swap_on_store(i64 %ctx46, i64 %call45, i64 %sname47, i64 %field_ty48), !dbg !244
  %store_swapped = alloca i64, align 8, !dbg !244
  store i64 %call49, ptr %store_swapped, align 8, !dbg !244
    #dbg_declare(ptr %store_swapped, !175, !DIExpression(), !245)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !244, !tbaa !8
  %s.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !244
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !244
  %builder53 = load i64, ptr %field52, align 8, !dbg !244
  %call54 = call i64 @LLVMBuildStore(i64 %builder53, i64 %call49, i64 %call41), !dbg !244
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !246, !tbaa !8
  %call56 = call i64 @codegen_target_ty_size(i64 %ctx55), !dbg !246
  %call57 = call i64 @LLVMConstInt(i64 %call56, i64 0, i64 0), !dbg !246
  %zero = alloca i64, align 8, !dbg !246
  store i64 %call57, ptr %zero, align 8, !dbg !246
    #dbg_declare(ptr %zero, !176, !DIExpression(), !247)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !246, !tbaa !8
  %s.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !246
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !246
  %builder61 = load i64, ptr %field60, align 8, !dbg !246
  %call62 = call i64 @LLVMBuildRet(i64 %builder61, i64 %call57), !dbg !246
  %ne63 = icmp ne i64 %call19, 0, !dbg !246
  %ne.i6464 = zext i1 %ne63 to i64, !dbg !246
  %cond65 = trunc i64 %ne.i6464 to i1, !dbg !246
  br i1 %cond65, label %then66, label %else67, !dbg !246

then66:                                           ; preds = %merge11
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !246, !tbaa !8
  %s.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !246
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !246
  %builder72 = load i64, ptr %field71, align 8, !dbg !246
  %call73 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder72, i64 %call19), !dbg !246
  br label %merge68, !dbg !246

else67:                                           ; preds = %merge11
  br label %merge68, !dbg !246

merge68:                                          ; preds = %else67, %then66
  %ifval = phi i64 [ %call73, %then66 ], [ 0, %else67 ], !dbg !246
  ret i64 0, !dbg !206

then150:                                          ; preds = %merge
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !227, !tbaa !8
  %s.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !227
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 2, !dbg !227
  %builder156 = load i64, ptr %field155, align 8, !dbg !227
  %call157 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder156, i64 %call105), !dbg !227
  br label %merge152, !dbg !227

else151:                                          ; preds = %merge
  br label %merge152, !dbg !227

merge152:                                         ; preds = %else151, %then150
  %ifval158 = phi i64 [ %call157, %then150 ], [ 0, %else151 ], !dbg !227
  ret i64 %ifval158, !dbg !227
}

define i64 @emit_field_getter(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !112 {
entry:
  %ctx = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %ctx, align 8, !dbg !87
  %sname = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %sname, align 8, !dbg !87
  %fname = alloca i64, align 8, !dbg !87
  store i64 %2, ptr %fname, align 8, !dbg !87
  %idx = alloca i64, align 8, !dbg !87
  store i64 %3, ptr %idx, align 8, !dbg !87
  %sty = alloca i64, align 8, !dbg !87
  store i64 %4, ptr %sty, align 8, !dbg !87
  %sname1 = load i64, ptr %sname, align 8, !dbg !248, !tbaa !8
  %fname2 = load i64, ptr %fname, align 8, !dbg !248, !tbaa !8
  %call = call i64 @vela_str_concat3(i64 %sname1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %fname2), !dbg !248
  %getter_name = alloca i64, align 8, !dbg !248
  store i64 %call, ptr %getter_name, align 8, !dbg !248
    #dbg_declare(ptr %getter_name, !114, !DIExpression(), !249)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !248, !tbaa !8
  %s.ptr = inttoptr i64 %ctx3 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !248
  %module = load i64, ptr %field, align 8, !dbg !248
  %call4 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call), !dbg !248
  %ne = icmp ne i64 %call4, 0, !dbg !248
  %ne.i64 = zext i1 %ne to i64, !dbg !248
  %cond = trunc i64 %ne.i64 to i1, !dbg !248
  br i1 %cond, label %then, label %else, !dbg !248

then:                                             ; preds = %entry
  ret i64 0, !dbg !250

else:                                             ; preds = %entry
  br label %merge, !dbg !250

merge:                                            ; preds = %else
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !251, !tbaa !8
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !251
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !251, !tbaa !8
  %call8 = call i64 @codegen_target_ty_size(i64 %ctx7), !dbg !251
  %call9 = call i64 @vela_make_fn_type_i64(i64 %call6, i64 %call8, i64 1, i64 0), !dbg !251
  %fn_ty = alloca i64, align 8, !dbg !251
  store i64 %call9, ptr %fn_ty, align 8, !dbg !251
    #dbg_declare(ptr %fn_ty, !115, !DIExpression(), !252)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !253, !tbaa !8
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !253
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !253
  %module13 = load i64, ptr %field12, align 8, !dbg !253
  %call14 = call i64 @LLVMAddFunction(i64 %module13, i64 %call, i64 %call9), !dbg !253
  %fn_val = alloca i64, align 8, !dbg !253
  store i64 %call14, ptr %fn_val, align 8, !dbg !253
    #dbg_declare(ptr %fn_val, !116, !DIExpression(), !254)
  %call15 = call i64 @LLVMSetLinkage(i64 %call14, i64 10), !dbg !253
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !8
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !255
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !255
  %llvm_ctx = load i64, ptr %field18, align 8, !dbg !255
  %call19 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !255
  %bb = alloca i64, align 8, !dbg !255
  store i64 %call19, ptr %bb, align 8, !dbg !255
    #dbg_declare(ptr %bb, !117, !DIExpression(), !256)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !257, !tbaa !8
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !257
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !257
  %builder = load i64, ptr %field22, align 8, !dbg !257
  %call23 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !257
  %prev_bb = alloca i64, align 8, !dbg !257
  store i64 %call23, ptr %prev_bb, align 8, !dbg !257
    #dbg_declare(ptr %prev_bb, !118, !DIExpression(), !258)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !257, !tbaa !8
  %s.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !257
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !257
  %builder27 = load i64, ptr %field26, align 8, !dbg !257
  %call28 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder27, i64 %call19), !dbg !257
  %call29 = call i64 @LLVMGetParam(i64 %call14, i64 0), !dbg !259
  %self_val = alloca i64, align 8, !dbg !259
  store i64 %call29, ptr %self_val, align 8, !dbg !259
    #dbg_declare(ptr %self_val, !119, !DIExpression(), !260)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !261, !tbaa !8
  %s.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !261
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !261
  %builder33 = load i64, ptr %field32, align 8, !dbg !261
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !261, !tbaa !8
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !261
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 13, !dbg !261
  %ty_ptr = load i64, ptr %field36, align 8, !dbg !261
  %call37 = call i64 @LLVMBuildIntToPtr(i64 %builder33, i64 %call29, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !261
  %ptr = alloca i64, align 8, !dbg !261
  store i64 %call37, ptr %ptr, align 8, !dbg !261
    #dbg_declare(ptr %ptr, !120, !DIExpression(), !262)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !263, !tbaa !8
  %s.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !263
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !263
  %builder41 = load i64, ptr %field40, align 8, !dbg !263
  %sty42 = load i64, ptr %sty, align 8, !dbg !263, !tbaa !8
  %idx43 = load i64, ptr %idx, align 8, !dbg !263, !tbaa !8
  %call44 = call i64 @vela_build_struct_gep(i64 %builder41, i64 %sty42, i64 %call37, i64 %idx43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !263
  %gep = alloca i64, align 8, !dbg !263
  store i64 %call44, ptr %gep, align 8, !dbg !263
    #dbg_declare(ptr %gep, !121, !DIExpression(), !264)
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !8
  %s.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !265
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !265
  %builder48 = load i64, ptr %field47, align 8, !dbg !265
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !8
  %call50 = call i64 @codegen_target_ty_size(i64 %ctx49), !dbg !265
  %fname51 = load i64, ptr %fname, align 8, !dbg !265, !tbaa !8
  %call52 = call i64 @LLVMBuildLoad2(i64 %builder48, i64 %call50, i64 %call44, i64 %fname51), !dbg !265
  %raw = alloca i64, align 8, !dbg !265
  store i64 %call52, ptr %raw, align 8, !dbg !265
    #dbg_declare(ptr %raw, !122, !DIExpression(), !266)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !111, !tbaa !8
  %sname54 = load i64, ptr %sname, align 8, !dbg !111, !tbaa !8
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !111, !tbaa !8
  %call56 = call i64 @codegen_target_ty_size(i64 %ctx55), !dbg !111
  %call57 = call i64 @endian_swap_on_load(i64 %ctx53, i64 %call52, i64 %sname54, i64 %call56), !dbg !111
  %val = alloca i64, align 8, !dbg !111
  store i64 %call57, ptr %val, align 8, !dbg !111
    #dbg_declare(ptr %val, !123, !DIExpression(), !267)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !111, !tbaa !8
  %s.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !111
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 2, !dbg !111
  %builder61 = load i64, ptr %field60, align 8, !dbg !111
  %call62 = call i64 @LLVMBuildRet(i64 %builder61, i64 %call57), !dbg !111
  %ne63 = icmp ne i64 %call23, 0, !dbg !111
  %ne.i6464 = zext i1 %ne63 to i64, !dbg !111
  %cond65 = trunc i64 %ne.i6464 to i1, !dbg !111
  br i1 %cond65, label %then66, label %else67, !dbg !111

then66:                                           ; preds = %merge
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !111, !tbaa !8
  %s.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !111
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !111
  %builder72 = load i64, ptr %field71, align 8, !dbg !111
  %call73 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder72, i64 %call23), !dbg !111
  br label %merge68, !dbg !111

else67:                                           ; preds = %merge
  br label %merge68, !dbg !111

merge68:                                          ; preds = %else67, %then66
  %ifval = phi i64 [ %call73, %then66 ], [ 0, %else67 ], !dbg !111
  ret i64 %ifval, !dbg !111
}

define i64 @emit_field_setter(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !189 {
entry:
  %ctx = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %ctx, align 8, !dbg !145
  %sname = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %sname, align 8, !dbg !145
  %fname = alloca i64, align 8, !dbg !145
  store i64 %2, ptr %fname, align 8, !dbg !145
  %idx = alloca i64, align 8, !dbg !145
  store i64 %3, ptr %idx, align 8, !dbg !145
  %sty = alloca i64, align 8, !dbg !145
  store i64 %4, ptr %sty, align 8, !dbg !145
  %sname1 = load i64, ptr %sname, align 8, !dbg !268, !tbaa !8
  %fname2 = load i64, ptr %fname, align 8, !dbg !268, !tbaa !8
  %call = call i64 @vela_str_concat3(i64 %sname1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %fname2), !dbg !268
  %setter_name = alloca i64, align 8, !dbg !268
  store i64 %call, ptr %setter_name, align 8, !dbg !268
    #dbg_declare(ptr %setter_name, !191, !DIExpression(), !269)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !268, !tbaa !8
  %s.ptr = inttoptr i64 %ctx3 to ptr, !dbg !268
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !268
  %module = load i64, ptr %field, align 8, !dbg !268
  %call4 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call), !dbg !268
  %ne = icmp ne i64 %call4, 0, !dbg !268
  %ne.i64 = zext i1 %ne to i64, !dbg !268
  %cond = trunc i64 %ne.i64 to i1, !dbg !268
  br i1 %cond, label %then, label %else, !dbg !268

then:                                             ; preds = %entry
  ret i64 0, !dbg !270

else:                                             ; preds = %entry
  br label %merge, !dbg !270

merge:                                            ; preds = %else
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !271, !tbaa !8
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !271
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !271, !tbaa !8
  %call8 = call i64 @codegen_target_ty_size(i64 %ctx7), !dbg !271
  %call9 = call i64 @vela_make_fn_type_i64(i64 %call6, i64 %call8, i64 2, i64 0), !dbg !271
  %fn_ty = alloca i64, align 8, !dbg !271
  store i64 %call9, ptr %fn_ty, align 8, !dbg !271
    #dbg_declare(ptr %fn_ty, !192, !DIExpression(), !272)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !273, !tbaa !8
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !273
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !273
  %module13 = load i64, ptr %field12, align 8, !dbg !273
  %call14 = call i64 @LLVMAddFunction(i64 %module13, i64 %call, i64 %call9), !dbg !273
  %fn_val = alloca i64, align 8, !dbg !273
  store i64 %call14, ptr %fn_val, align 8, !dbg !273
    #dbg_declare(ptr %fn_val, !193, !DIExpression(), !274)
  %call15 = call i64 @LLVMSetLinkage(i64 %call14, i64 10), !dbg !273
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !275, !tbaa !8
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !275
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 0, !dbg !275
  %llvm_ctx = load i64, ptr %field18, align 8, !dbg !275
  %call19 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !275
  %bb = alloca i64, align 8, !dbg !275
  store i64 %call19, ptr %bb, align 8, !dbg !275
    #dbg_declare(ptr %bb, !194, !DIExpression(), !276)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !277, !tbaa !8
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !277
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !277
  %builder = load i64, ptr %field22, align 8, !dbg !277
  %call23 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !277
  %prev_bb = alloca i64, align 8, !dbg !277
  store i64 %call23, ptr %prev_bb, align 8, !dbg !277
    #dbg_declare(ptr %prev_bb, !195, !DIExpression(), !278)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !277, !tbaa !8
  %s.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !277
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !277
  %builder27 = load i64, ptr %field26, align 8, !dbg !277
  %call28 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder27, i64 %call19), !dbg !277
  %call29 = call i64 @LLVMGetParam(i64 %call14, i64 0), !dbg !279
  %self_val = alloca i64, align 8, !dbg !279
  store i64 %call29, ptr %self_val, align 8, !dbg !279
    #dbg_declare(ptr %self_val, !196, !DIExpression(), !280)
  %call30 = call i64 @LLVMGetParam(i64 %call14, i64 1), !dbg !281
  %new_val = alloca i64, align 8, !dbg !281
  store i64 %call30, ptr %new_val, align 8, !dbg !281
    #dbg_declare(ptr %new_val, !197, !DIExpression(), !282)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !8
  %s.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !283
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !283
  %builder34 = load i64, ptr %field33, align 8, !dbg !283
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !8
  %s.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !283
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 13, !dbg !283
  %ty_ptr = load i64, ptr %field37, align 8, !dbg !283
  %call38 = call i64 @LLVMBuildIntToPtr(i64 %builder34, i64 %call29, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !283
  %ptr = alloca i64, align 8, !dbg !283
  store i64 %call38, ptr %ptr, align 8, !dbg !283
    #dbg_declare(ptr %ptr, !198, !DIExpression(), !284)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !8
  %s.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !285
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 2, !dbg !285
  %builder42 = load i64, ptr %field41, align 8, !dbg !285
  %sty43 = load i64, ptr %sty, align 8, !dbg !285, !tbaa !8
  %idx44 = load i64, ptr %idx, align 8, !dbg !285, !tbaa !8
  %call45 = call i64 @vela_build_struct_gep(i64 %builder42, i64 %sty43, i64 %call38, i64 %idx44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !285
  %gep = alloca i64, align 8, !dbg !285
  store i64 %call45, ptr %gep, align 8, !dbg !285
    #dbg_declare(ptr %gep, !199, !DIExpression(), !286)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !8
  %sname47 = load i64, ptr %sname, align 8, !dbg !287, !tbaa !8
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !8
  %call49 = call i64 @codegen_target_ty_size(i64 %ctx48), !dbg !287
  %call50 = call i64 @endian_swap_on_store(i64 %ctx46, i64 %call30, i64 %sname47, i64 %call49), !dbg !287
  %swapped = alloca i64, align 8, !dbg !287
  store i64 %call50, ptr %swapped, align 8, !dbg !287
    #dbg_declare(ptr %swapped, !200, !DIExpression(), !288)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !287, !tbaa !8
  %s.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !287
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !287
  %builder54 = load i64, ptr %field53, align 8, !dbg !287
  %call55 = call i64 @LLVMBuildStore(i64 %builder54, i64 %call50, i64 %call45), !dbg !287
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !188, !tbaa !8
  %call57 = call i64 @codegen_target_ty_size(i64 %ctx56), !dbg !188
  %call58 = call i64 @LLVMConstInt(i64 %call57, i64 0, i64 0), !dbg !188
  %zero = alloca i64, align 8, !dbg !188
  store i64 %call58, ptr %zero, align 8, !dbg !188
    #dbg_declare(ptr %zero, !201, !DIExpression(), !289)
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !188, !tbaa !8
  %s.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !188
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 2, !dbg !188
  %builder62 = load i64, ptr %field61, align 8, !dbg !188
  %call63 = call i64 @LLVMBuildRet(i64 %builder62, i64 %call58), !dbg !188
  %ne64 = icmp ne i64 %call23, 0, !dbg !188
  %ne.i6465 = zext i1 %ne64 to i64, !dbg !188
  %cond66 = trunc i64 %ne.i6465 to i1, !dbg !188
  br i1 %cond66, label %then67, label %else68, !dbg !188

then67:                                           ; preds = %merge
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !188, !tbaa !8
  %s.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !188
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !188
  %builder73 = load i64, ptr %field72, align 8, !dbg !188
  %call74 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder73, i64 %call23), !dbg !188
  br label %merge69, !dbg !188

else68:                                           ; preds = %merge
  br label %merge69, !dbg !188

merge69:                                          ; preds = %else68, %then67
  %ifval = phi i64 [ %call74, %then67 ], [ 0, %else68 ], !dbg !188
  ret i64 %ifval, !dbg !188
}

declare i64 @codegen_fn_decl(i64, i64)

define internal i64 @field_load_to_native(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !290 {
entry:
  %ctx = alloca i64, align 8, !dbg !227
  store i64 %0, ptr %ctx, align 8, !dbg !227
  %val = alloca i64, align 8, !dbg !227
  store i64 %1, ptr %val, align 8, !dbg !227
  %field_ty = alloca i64, align 8, !dbg !227
  store i64 %2, ptr %field_ty, align 8, !dbg !227
  %type_name = alloca i64, align 8, !dbg !227
  store i64 %3, ptr %type_name, align 8, !dbg !227
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !293, !tbaa !8
  %call = call i64 @codegen_target_ty_size(i64 %ctx1), !dbg !293
  %native_ty = alloca i64, align 8, !dbg !293
  store i64 %call, ptr %native_ty, align 8, !dbg !293
    #dbg_declare(ptr %native_ty, !292, !DIExpression(), !294)
  %field_ty2 = load i64, ptr %field_ty, align 8, !dbg !293, !tbaa !8
  %eq = icmp eq i64 %field_ty2, %call, !dbg !293
  %eq.i64 = zext i1 %eq to i64, !dbg !293
  %cond = trunc i64 %eq.i64 to i1, !dbg !293
  br i1 %cond, label %then, label %else, !dbg !293

then:                                             ; preds = %entry
  %val3 = load i64, ptr %val, align 8, !dbg !295, !tbaa !8
  ret i64 %val3, !dbg !295

else:                                             ; preds = %entry
  br label %merge, !dbg !295

merge:                                            ; preds = %else
  %field_ty4 = load i64, ptr %field_ty, align 8, !dbg !295, !tbaa !8
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !295, !tbaa !8
  %s.ptr = inttoptr i64 %ctx5 to ptr, !dbg !295
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !295
  %ty_ptr = load i64, ptr %field, align 8, !dbg !295
  %eq6 = icmp eq i64 %field_ty4, %ty_ptr, !dbg !295
  %eq.i647 = zext i1 %eq6 to i64, !dbg !295
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !295
  br i1 %cond8, label %then9, label %else10, !dbg !295

then9:                                            ; preds = %merge
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !296, !tbaa !8
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !296
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !296
  %builder = load i64, ptr %field14, align 8, !dbg !296
  %val15 = load i64, ptr %val, align 8, !dbg !296, !tbaa !8
  %call16 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %val15, i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !296
  ret i64 %call16, !dbg !296

else10:                                           ; preds = %merge
  br label %merge11, !dbg !296

merge11:                                          ; preds = %else10
  %val17 = load i64, ptr %val, align 8, !dbg !297, !tbaa !8
  ret i64 %val17, !dbg !297
}

define internal i64 @native_to_field_store(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !298 {
entry:
  %ctx = alloca i64, align 8, !dbg !297
  store i64 %0, ptr %ctx, align 8, !dbg !297
  %val = alloca i64, align 8, !dbg !297
  store i64 %1, ptr %val, align 8, !dbg !297
  %field_ty = alloca i64, align 8, !dbg !297
  store i64 %2, ptr %field_ty, align 8, !dbg !297
  %type_name = alloca i64, align 8, !dbg !297
  store i64 %3, ptr %type_name, align 8, !dbg !297
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !301, !tbaa !8
  %call = call i64 @codegen_target_ty_size(i64 %ctx1), !dbg !301
  %native_ty = alloca i64, align 8, !dbg !301
  store i64 %call, ptr %native_ty, align 8, !dbg !301
    #dbg_declare(ptr %native_ty, !300, !DIExpression(), !302)
  %field_ty2 = load i64, ptr %field_ty, align 8, !dbg !301, !tbaa !8
  %eq = icmp eq i64 %field_ty2, %call, !dbg !301
  %eq.i64 = zext i1 %eq to i64, !dbg !301
  %cond = trunc i64 %eq.i64 to i1, !dbg !301
  br i1 %cond, label %then, label %else, !dbg !301

then:                                             ; preds = %entry
  %val3 = load i64, ptr %val, align 8, !dbg !303, !tbaa !8
  ret i64 %val3, !dbg !303

else:                                             ; preds = %entry
  br label %merge, !dbg !303

merge:                                            ; preds = %else
  %field_ty4 = load i64, ptr %field_ty, align 8, !dbg !303, !tbaa !8
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !303, !tbaa !8
  %s.ptr = inttoptr i64 %ctx5 to ptr, !dbg !303
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !303
  %ty_ptr = load i64, ptr %field, align 8, !dbg !303
  %eq6 = icmp eq i64 %field_ty4, %ty_ptr, !dbg !303
  %eq.i647 = zext i1 %eq6 to i64, !dbg !303
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !303
  br i1 %cond8, label %then9, label %else10, !dbg !303

then9:                                            ; preds = %merge
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !304, !tbaa !8
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !304
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !304
  %builder = load i64, ptr %field14, align 8, !dbg !304
  %val15 = load i64, ptr %val, align 8, !dbg !304, !tbaa !8
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !304, !tbaa !8
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !304
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 13, !dbg !304
  %ty_ptr19 = load i64, ptr %field18, align 8, !dbg !304
  %call20 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %val15, i64 %ty_ptr19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !304
  ret i64 %call20, !dbg !304

else10:                                           ; preds = %merge
  br label %merge11, !dbg !304

merge11:                                          ; preds = %else10
  %val21 = load i64, ptr %val, align 8, !dbg !305, !tbaa !8
  ret i64 %val21, !dbg !305
}

define i64 @pre_register_enum(i64 %0, i64 %1) !dbg !306 {
entry:
  %ctx = alloca i64, align 8, !dbg !305
  store i64 %0, ptr %ctx, align 8, !dbg !305
  %d = alloca i64, align 8, !dbg !305
  store i64 %1, ptr %d, align 8, !dbg !305
  %d1 = load i64, ptr %d, align 8, !dbg !313, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !313
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !313
  %variants = load i64, ptr %field, align 8, !dbg !313
  %variants2 = alloca i64, align 8, !dbg !313
  store i64 %variants, ptr %variants2, align 8, !dbg !313
    #dbg_declare(ptr %variants2, !308, !DIExpression(), !314)
  %call = call i64 @List.len(i64 %variants), !dbg !315
  %n = alloca i64, align 8, !dbg !315
  store i64 %call, ptr %n, align 8, !dbg !315
    #dbg_declare(ptr %n, !309, !DIExpression(), !316)
  %i = alloca i64, align 8, !dbg !317
  store i64 0, ptr %i, align 8, !dbg !317
  br label %for.cond, !dbg !317

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !317
  %cmp = icmp slt i64 %i3, %call, !dbg !317
  br i1 %cmp, label %for.body, label %for.end, !dbg !317

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !318, !tbaa !8
  %idx = call i64 @List.__index(i64 %variants, i64 %i4), !dbg !318
  %call5 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !318
  %vname = alloca i64, align 8, !dbg !318
  store i64 %call5, ptr %vname, align 8, !dbg !318
    #dbg_declare(ptr %vname, !310, !DIExpression(), !319)
  %i6 = load i64, ptr %i, align 8, !dbg !320, !tbaa !8
  %idx7 = call i64 @List.__index(i64 %variants, i64 %i6), !dbg !320
  %call8 = call i64 @VariantDecl.__field_get_types(i64 %idx7), !dbg !320
  %vtypes = alloca i64, align 8, !dbg !320
  store i64 %call8, ptr %vtypes, align 8, !dbg !320
    #dbg_declare(ptr %vtypes, !311, !DIExpression(), !321)
  %payload_type = alloca i64, align 8, !dbg !322
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %payload_type, align 8, !dbg !322, !tbaa !8
    #dbg_declare(ptr %payload_type, !312, !DIExpression(), !323)
  %call9 = call i64 @List.len(i64 %call8), !dbg !322
  %gt = icmp sgt i64 %call9, 0, !dbg !322
  %gt.i64 = zext i1 %gt to i64, !dbg !322
  %cond = trunc i64 %gt.i64 to i1, !dbg !322
  br i1 %cond, label %then, label %else, !dbg !322

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !324
  %i.next = add i64 %i.cur, 1, !dbg !324
  store i64 %i.next, ptr %i, align 8, !dbg !324
  br label %for.cond, !dbg !324

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !324

then:                                             ; preds = %for.body
  %idx10 = call i64 @List.__index(i64 %call8, i64 0), !dbg !324
  %call11 = call i64 @resolve_param_type_name(i64 %idx10), !dbg !324
  store i64 %call11, ptr %payload_type, align 8, !dbg !324, !tbaa !8
  br label %merge, !dbg !324

else:                                             ; preds = %for.body
  br label %merge, !dbg !324

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call11, %then ], [ 0, %else ], !dbg !324
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !8
  %d13 = load i64, ptr %d, align 8, !dbg !324, !tbaa !8
  %s.ptr14 = inttoptr i64 %d13 to ptr, !dbg !324
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !324
  %name = load i64, ptr %field15, align 8, !dbg !324
  %i16 = load i64, ptr %i, align 8, !dbg !324, !tbaa !8
  %payload_type17 = load i64, ptr %payload_type, align 8, !dbg !324, !tbaa !8
  %call18 = call i64 @CodegenCtx.register_enum_tag(i64 %ctx12, i64 %name, i64 %call5, i64 %i16, i64 %payload_type17), !dbg !324
  br label %for.inc, !dbg !324
}

declare i64 @VariantDecl.__field_get_name(i64)

declare i64 @VariantDecl.__field_get_types(i64)

declare i64 @CodegenCtx.register_enum_tag(i64, i64, i64, i64, i64)

define i64 @codegen_enum_decl(i64 %0, i64 %1) !dbg !325 {
entry:
  %ctx = alloca i64, align 8, !dbg !324
  store i64 %0, ptr %ctx, align 8, !dbg !324
  %d = alloca i64, align 8, !dbg !324
  store i64 %1, ptr %d, align 8, !dbg !324
  %d1 = load i64, ptr %d, align 8, !dbg !369, !tbaa !8
  %s.ptr = inttoptr i64 %d1 to ptr, !dbg !369
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !369
  %variants = load i64, ptr %field, align 8, !dbg !369
  %variants2 = alloca i64, align 8, !dbg !369
  store i64 %variants, ptr %variants2, align 8, !dbg !369
    #dbg_declare(ptr %variants2, !327, !DIExpression(), !370)
  %call = call i64 @List.len(i64 %variants), !dbg !371
  %n = alloca i64, align 8, !dbg !371
  store i64 %call, ptr %n, align 8, !dbg !371
    #dbg_declare(ptr %n, !328, !DIExpression(), !372)
  %i = alloca i64, align 8, !dbg !373
  store i64 0, ptr %i, align 8, !dbg !373
  br label %for.cond, !dbg !373

for.cond:                                         ; preds = %for.inc, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !373
  %cmp = icmp slt i64 %i3, %call, !dbg !373
  br i1 %cmp, label %for.body, label %for.end, !dbg !373

for.body:                                         ; preds = %for.cond
  %i4 = load i64, ptr %i, align 8, !dbg !374, !tbaa !8
  %idx = call i64 @List.__index(i64 %variants, i64 %i4), !dbg !374
  %call5 = call i64 @VariantDecl.__field_get_name(i64 %idx), !dbg !374
  %vname = alloca i64, align 8, !dbg !374
  store i64 %call5, ptr %vname, align 8, !dbg !374
    #dbg_declare(ptr %vname, !329, !DIExpression(), !375)
  %i6 = load i64, ptr %i, align 8, !dbg !376, !tbaa !8
  %idx7 = call i64 @List.__index(i64 %variants, i64 %i6), !dbg !376
  %call8 = call i64 @VariantDecl.__field_get_types(i64 %idx7), !dbg !376
  %vtypes = alloca i64, align 8, !dbg !376
  store i64 %call8, ptr %vtypes, align 8, !dbg !376
    #dbg_declare(ptr %vtypes, !330, !DIExpression(), !377)
  %payload_type = alloca i64, align 8, !dbg !378
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %payload_type, align 8, !dbg !378, !tbaa !8
    #dbg_declare(ptr %payload_type, !331, !DIExpression(), !379)
  %call9 = call i64 @List.len(i64 %call8), !dbg !378
  %gt = icmp sgt i64 %call9, 0, !dbg !378
  %gt.i64 = zext i1 %gt to i64, !dbg !378
  %cond = trunc i64 %gt.i64 to i1, !dbg !378
  br i1 %cond, label %then, label %else, !dbg !378

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !380
  %i.next = add i64 %i.cur, 1, !dbg !380
  store i64 %i.next, ptr %i, align 8, !dbg !380
  br label %for.cond, !dbg !380

for.end:                                          ; preds = %for.cond
  %has_any_payload = alloca i64, align 8, !dbg !381
  store i64 0, ptr %has_any_payload, align 8, !dbg !381, !tbaa !8
    #dbg_declare(ptr %has_any_payload, !332, !DIExpression(), !382)
  %i19 = alloca i64, align 8, !dbg !383
  store i64 0, ptr %i19, align 8, !dbg !383
  br label %for.cond20, !dbg !383

then:                                             ; preds = %for.body
  %idx10 = call i64 @List.__index(i64 %call8, i64 0), !dbg !380
  %call11 = call i64 @resolve_param_type_name(i64 %idx10), !dbg !380
  store i64 %call11, ptr %payload_type, align 8, !dbg !380, !tbaa !8
  br label %merge, !dbg !380

else:                                             ; preds = %for.body
  br label %merge, !dbg !380

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call11, %then ], [ 0, %else ], !dbg !380
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !380, !tbaa !8
  %d13 = load i64, ptr %d, align 8, !dbg !380, !tbaa !8
  %s.ptr14 = inttoptr i64 %d13 to ptr, !dbg !380
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !380
  %name = load i64, ptr %field15, align 8, !dbg !380
  %i16 = load i64, ptr %i, align 8, !dbg !380, !tbaa !8
  %payload_type17 = load i64, ptr %payload_type, align 8, !dbg !380, !tbaa !8
  %call18 = call i64 @CodegenCtx.register_enum_tag(i64 %ctx12, i64 %name, i64 %call5, i64 %i16, i64 %payload_type17), !dbg !380
  br label %for.inc, !dbg !380

for.cond20:                                       ; preds = %for.inc22, %for.end
  %i24 = load i64, ptr %i19, align 8, !dbg !383
  %cmp25 = icmp slt i64 %i24, %call, !dbg !383
  br i1 %cmp25, label %for.body21, label %for.end23, !dbg !383

for.body21:                                       ; preds = %for.cond20
  %i26 = load i64, ptr %i19, align 8, !dbg !384, !tbaa !8
  %idx27 = call i64 @List.__index(i64 %variants, i64 %i26), !dbg !384
  %call28 = call i64 @VariantDecl.__field_get_types(i64 %idx27), !dbg !384
  %vtypes29 = alloca i64, align 8, !dbg !384
  store i64 %call28, ptr %vtypes29, align 8, !dbg !384
    #dbg_declare(ptr %vtypes29, !333, !DIExpression(), !385)
  %call30 = call i64 @List.len(i64 %call28), !dbg !384
  %gt31 = icmp sgt i64 %call30, 0, !dbg !384
  %gt.i6432 = zext i1 %gt31 to i64, !dbg !384
  %cond33 = trunc i64 %gt.i6432 to i1, !dbg !384
  br i1 %cond33, label %then34, label %else35, !dbg !384

for.inc22:                                        ; preds = %merge36
  %i.cur38 = load i64, ptr %i19, align 8, !dbg !386
  %i.next39 = add i64 %i.cur38, 1, !dbg !386
  store i64 %i.next39, ptr %i19, align 8, !dbg !386
  br label %for.cond20, !dbg !386

for.end23:                                        ; preds = %for.cond20
  %call40 = call i64 @abi_is_typed(), !dbg !386
  %ne = icmp ne i64 %call40, 0, !dbg !386
  %ne.i64 = zext i1 %ne to i64, !dbg !386
  %and.l = trunc i64 %ne.i64 to i1, !dbg !386
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !386

then34:                                           ; preds = %for.body21
  store i64 1, ptr %has_any_payload, align 8, !dbg !386, !tbaa !8
  br label %merge36, !dbg !386

else35:                                           ; preds = %for.body21
  br label %merge36, !dbg !386

merge36:                                          ; preds = %else35, %then34
  %ifval37 = phi i64 [ 1, %then34 ], [ 0, %else35 ], !dbg !386
  br label %for.inc22, !dbg !386

and.rhs:                                          ; preds = %for.end23
  %has_any_payload41 = load i64, ptr %has_any_payload, align 8, !dbg !386, !tbaa !8
  %and.r = trunc i64 %has_any_payload41 to i1, !dbg !386
  br label %and.merge, !dbg !386

and.merge:                                        ; preds = %and.rhs, %for.end23
  %and = phi i64 [ 0, %for.end23 ], [ %has_any_payload41, %and.rhs ], !dbg !386
  %cond42 = trunc i64 %and to i1, !dbg !386
  br i1 %cond42, label %then43, label %else44, !dbg !386

then43:                                           ; preds = %and.merge
  %d46 = load i64, ptr %d, align 8, !dbg !387, !tbaa !8
  %s.ptr47 = inttoptr i64 %d46 to ptr, !dbg !387
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 2, !dbg !387
  %name49 = load i64, ptr %field48, align 8, !dbg !387
  %call50 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 %name49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !387
  %enum_name = alloca i64, align 8, !dbg !387
  store i64 %call50, ptr %enum_name, align 8, !dbg !387
    #dbg_declare(ptr %enum_name, !334, !DIExpression(), !388)
  %elem_types = alloca i64, align 8, !dbg !389
  %call51 = call i64 @List.new(), !dbg !389
  store i64 %call51, ptr %elem_types, align 8, !dbg !389, !tbaa !8
    #dbg_declare(ptr %elem_types, !335, !DIExpression(), !390)
  %elem_types52 = load i64, ptr %elem_types, align 8, !dbg !389, !tbaa !8
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !389, !tbaa !8
  %s.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !389
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 7, !dbg !389
  %ty_i8 = load i64, ptr %field55, align 8, !dbg !389
  %call56 = call i64 @List.push(i64 %elem_types52, i64 %ty_i8), !dbg !389
  %elem_types57 = load i64, ptr %elem_types, align 8, !dbg !389, !tbaa !8
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !389, !tbaa !8
  %call59 = call i64 @codegen_target_ty_size(i64 %ctx58), !dbg !389
  %call60 = call i64 @List.push(i64 %elem_types57, i64 %call59), !dbg !389
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !391, !tbaa !8
  %s.ptr62 = inttoptr i64 %ctx61 to ptr, !dbg !391
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !391
  %llvm_ctx = load i64, ptr %field63, align 8, !dbg !391
  %elem_types64 = load i64, ptr %elem_types, align 8, !dbg !391, !tbaa !8
  %call65 = call i64 @vela_make_named_struct_typed(i64 %llvm_ctx, i64 %call50, i64 %elem_types64, i64 0), !dbg !391
  %enum_ty = alloca i64, align 8, !dbg !391
  store i64 %call65, ptr %enum_ty, align 8, !dbg !391
    #dbg_declare(ptr %enum_ty, !336, !DIExpression(), !392)
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !391, !tbaa !8
  %d67 = load i64, ptr %d, align 8, !dbg !391, !tbaa !8
  %s.ptr68 = inttoptr i64 %d67 to ptr, !dbg !391
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 2, !dbg !391
  %name70 = load i64, ptr %field69, align 8, !dbg !391
  %call71 = call i64 @CodegenCtx.register_enum_llvm_type(i64 %ctx66, i64 %name70, i64 %call65), !dbg !391
  %i72 = alloca i64, align 8, !dbg !393
  store i64 0, ptr %i72, align 8, !dbg !393
  br label %for.cond73, !dbg !393

else44:                                           ; preds = %and.merge
  br label %merge45, !dbg !394

merge45:                                          ; preds = %else44
  %i290 = alloca i64, align 8, !dbg !395
  store i64 0, ptr %i290, align 8, !dbg !395
  br label %for.cond291, !dbg !395

for.cond73:                                       ; preds = %for.inc75, %then43
  %i77 = load i64, ptr %i72, align 8, !dbg !393
  %cmp78 = icmp slt i64 %i77, %call, !dbg !393
  br i1 %cmp78, label %for.body74, label %for.end76, !dbg !393

for.body74:                                       ; preds = %for.cond73
  %i79 = load i64, ptr %i72, align 8, !dbg !396, !tbaa !8
  %idx80 = call i64 @List.__index(i64 %variants, i64 %i79), !dbg !396
  %call81 = call i64 @VariantDecl.__field_get_name(i64 %idx80), !dbg !396
  %vname82 = alloca i64, align 8, !dbg !396
  store i64 %call81, ptr %vname82, align 8, !dbg !396
    #dbg_declare(ptr %vname82, !337, !DIExpression(), !397)
  %i83 = load i64, ptr %i72, align 8, !dbg !398, !tbaa !8
  %idx84 = call i64 @List.__index(i64 %variants, i64 %i83), !dbg !398
  %call85 = call i64 @VariantDecl.__field_get_types(i64 %idx84), !dbg !398
  %vtypes86 = alloca i64, align 8, !dbg !398
  store i64 %call85, ptr %vtypes86, align 8, !dbg !398
    #dbg_declare(ptr %vtypes86, !338, !DIExpression(), !399)
  %d87 = load i64, ptr %d, align 8, !dbg !400, !tbaa !8
  %s.ptr88 = inttoptr i64 %d87 to ptr, !dbg !400
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !400
  %name90 = load i64, ptr %field89, align 8, !dbg !400
  %call91 = call i64 @vela_str_concat3(i64 %name90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %call81), !dbg !400
  %ctor_name = alloca i64, align 8, !dbg !400
  store i64 %call91, ptr %ctor_name, align 8, !dbg !400
    #dbg_declare(ptr %ctor_name, !339, !DIExpression(), !401)
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !402, !tbaa !8
  %s.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !402
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 1, !dbg !402
  %module = load i64, ptr %field94, align 8, !dbg !402
  %call95 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %call91), !dbg !402
  %existing = alloca i64, align 8, !dbg !402
  store i64 %call95, ptr %existing, align 8, !dbg !402
    #dbg_declare(ptr %existing, !340, !DIExpression(), !403)
  %ne96 = icmp ne i64 %call95, 0, !dbg !402
  %ne.i6497 = zext i1 %ne96 to i64, !dbg !402
  %cond98 = trunc i64 %ne.i6497 to i1, !dbg !402
  br i1 %cond98, label %then99, label %else100, !dbg !402

for.inc75:                                        ; preds = %merge117
  %i.cur288 = load i64, ptr %i72, align 8, !dbg !404
  %i.next289 = add i64 %i.cur288, 1, !dbg !404
  store i64 %i.next289, ptr %i72, align 8, !dbg !404
  br label %for.cond73, !dbg !404

for.end76:                                        ; preds = %for.cond73
  ret i64 0, !dbg !394

then99:                                           ; preds = %for.body74
  %call102 = call i64 @LLVMCountBasicBlocks(i64 %call95), !dbg !405
  %has_body = alloca i64, align 8, !dbg !405
  store i64 %call102, ptr %has_body, align 8, !dbg !405
    #dbg_declare(ptr %has_body, !341, !DIExpression(), !406)
  %gt103 = icmp sgt i64 %call102, 0, !dbg !405
  %gt.i64104 = zext i1 %gt103 to i64, !dbg !405
  %cond105 = trunc i64 %gt.i64104 to i1, !dbg !405
  br i1 %cond105, label %then106, label %else107, !dbg !405

else100:                                          ; preds = %for.body74
  br label %merge101, !dbg !407

merge101:                                         ; preds = %else100, %merge108
  %ifval110 = phi i64 [ %ifval109, %merge108 ], [ 0, %else100 ], !dbg !407
  %call111 = call i64 @List.len(i64 %call85), !dbg !407
  %gt112 = icmp sgt i64 %call111, 0, !dbg !407
  %gt.i64113 = zext i1 %gt112 to i64, !dbg !407
  %cond114 = trunc i64 %gt.i64113 to i1, !dbg !407
  br i1 %cond114, label %then115, label %else116, !dbg !407

then106:                                          ; preds = %then99
  br label %merge108, !dbg !407

else107:                                          ; preds = %then99
  br label %merge108, !dbg !407

merge108:                                         ; preds = %else107, %then106
  %ifval109 = phi i64 [ 0, %then106 ], [ 0, %else107 ], !dbg !407
  br label %merge101, !dbg !407

then115:                                          ; preds = %merge101
  %param_types = alloca i64, align 8, !dbg !408
  %call118 = call i64 @List.new(), !dbg !408
  store i64 %call118, ptr %param_types, align 8, !dbg !408, !tbaa !8
    #dbg_declare(ptr %param_types, !342, !DIExpression(), !409)
  %param_types119 = load i64, ptr %param_types, align 8, !dbg !408, !tbaa !8
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !408, !tbaa !8
  %call121 = call i64 @codegen_target_ty_size(i64 %ctx120), !dbg !408
  %call122 = call i64 @List.push(i64 %param_types119, i64 %call121), !dbg !408
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !410, !tbaa !8
  %s.ptr124 = inttoptr i64 %ctx123 to ptr, !dbg !410
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 13, !dbg !410
  %ty_ptr = load i64, ptr %field125, align 8, !dbg !410
  %param_types126 = load i64, ptr %param_types, align 8, !dbg !410, !tbaa !8
  %call127 = call i64 @vela_make_fn_type_typed(i64 %ty_ptr, i64 %param_types126, i64 0), !dbg !410
  %fn_ty = alloca i64, align 8, !dbg !410
  store i64 %call127, ptr %fn_ty, align 8, !dbg !410
    #dbg_declare(ptr %fn_ty, !343, !DIExpression(), !411)
  %fn_val = alloca i64, align 8, !dbg !412
  store i64 %call95, ptr %fn_val, align 8, !dbg !412, !tbaa !8
    #dbg_declare(ptr %fn_val, !344, !DIExpression(), !413)
  %fn_val128 = load i64, ptr %fn_val, align 8, !dbg !412, !tbaa !8
  %eq = icmp eq i64 %fn_val128, 0, !dbg !412
  %eq.i64 = zext i1 %eq to i64, !dbg !412
  %cond129 = trunc i64 %eq.i64 to i1, !dbg !412
  br i1 %cond129, label %then130, label %else131, !dbg !412

else116:                                          ; preds = %merge101
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !414, !tbaa !8
  %s.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !414
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 13, !dbg !414
  %ty_ptr209 = load i64, ptr %field208, align 8, !dbg !414
  %call210 = call i64 @LLVMFunctionType(i64 %ty_ptr209, i64 0, i64 0, i64 0), !dbg !414
  %fn_ty211 = alloca i64, align 8, !dbg !414
  store i64 %call210, ptr %fn_ty211, align 8, !dbg !414
    #dbg_declare(ptr %fn_ty211, !352, !DIExpression(), !415)
  %fn_val212 = alloca i64, align 8, !dbg !416
  store i64 %call95, ptr %fn_val212, align 8, !dbg !416, !tbaa !8
    #dbg_declare(ptr %fn_val212, !353, !DIExpression(), !417)
  %fn_val213 = load i64, ptr %fn_val212, align 8, !dbg !416, !tbaa !8
  %eq214 = icmp eq i64 %fn_val213, 0, !dbg !416
  %eq.i64215 = zext i1 %eq214 to i64, !dbg !416
  %cond216 = trunc i64 %eq.i64215 to i1, !dbg !416
  br i1 %cond216, label %then217, label %else218, !dbg !416

merge117:                                         ; preds = %merge280, %merge199
  %ifval287 = phi i64 [ %ifval205, %merge199 ], [ %ifval286, %merge280 ], !dbg !404
  br label %for.inc75, !dbg !404

then130:                                          ; preds = %then115
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !418, !tbaa !8
  %s.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !418
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 1, !dbg !418
  %module136 = load i64, ptr %field135, align 8, !dbg !418
  %call137 = call i64 @LLVMAddFunction(i64 %module136, i64 %call91, i64 %call127), !dbg !418
  store i64 %call137, ptr %fn_val, align 8, !dbg !418, !tbaa !8
  br label %merge132, !dbg !418

else131:                                          ; preds = %then115
  br label %merge132, !dbg !418

merge132:                                         ; preds = %else131, %then130
  %ifval138 = phi i64 [ %call137, %then130 ], [ 0, %else131 ], !dbg !418
  %fn_val139 = load i64, ptr %fn_val, align 8, !dbg !418, !tbaa !8
  %call140 = call i64 @LLVMSetLinkage(i64 %fn_val139, i64 10), !dbg !418
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !419, !tbaa !8
  %s.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !419
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 0, !dbg !419
  %llvm_ctx144 = load i64, ptr %field143, align 8, !dbg !419
  %fn_val145 = load i64, ptr %fn_val, align 8, !dbg !419, !tbaa !8
  %call146 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx144, i64 %fn_val145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !419
  %bb = alloca i64, align 8, !dbg !419
  store i64 %call146, ptr %bb, align 8, !dbg !419
    #dbg_declare(ptr %bb, !345, !DIExpression(), !420)
  %ctx147 = load i64, ptr %ctx, align 8, !dbg !421, !tbaa !8
  %s.ptr148 = inttoptr i64 %ctx147 to ptr, !dbg !421
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 2, !dbg !421
  %builder = load i64, ptr %field149, align 8, !dbg !421
  %call150 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !421
  %prev_bb = alloca i64, align 8, !dbg !421
  store i64 %call150, ptr %prev_bb, align 8, !dbg !421
    #dbg_declare(ptr %prev_bb, !346, !DIExpression(), !422)
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !421, !tbaa !8
  %s.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !421
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 2, !dbg !421
  %builder154 = load i64, ptr %field153, align 8, !dbg !421
  %call155 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder154, i64 %call146), !dbg !421
  %fn_val156 = load i64, ptr %fn_val, align 8, !dbg !423, !tbaa !8
  %call157 = call i64 @LLVMGetParam(i64 %fn_val156, i64 0), !dbg !423
  %payload_param = alloca i64, align 8, !dbg !423
  store i64 %call157, ptr %payload_param, align 8, !dbg !423
    #dbg_declare(ptr %payload_param, !347, !DIExpression(), !424)
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !8
  %s.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !425
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 2, !dbg !425
  %builder161 = load i64, ptr %field160, align 8, !dbg !425
  %call162 = call i64 @LLVMBuildMalloc(i64 %builder161, i64 %call65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !425
  %mem = alloca i64, align 8, !dbg !425
  store i64 %call162, ptr %mem, align 8, !dbg !425
    #dbg_declare(ptr %mem, !348, !DIExpression(), !426)
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !427, !tbaa !8
  %s.ptr164 = inttoptr i64 %ctx163 to ptr, !dbg !427
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr164, i32 0, i32 2, !dbg !427
  %builder166 = load i64, ptr %field165, align 8, !dbg !427
  %call167 = call i64 @vela_build_struct_gep(i64 %builder166, i64 %call65, i64 %call162, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !427
  %tag_gep = alloca i64, align 8, !dbg !427
  store i64 %call167, ptr %tag_gep, align 8, !dbg !427
    #dbg_declare(ptr %tag_gep, !349, !DIExpression(), !428)
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !429, !tbaa !8
  %s.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !429
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 7, !dbg !429
  %ty_i8171 = load i64, ptr %field170, align 8, !dbg !429
  %i172 = load i64, ptr %i72, align 8, !dbg !429, !tbaa !8
  %call173 = call i64 @LLVMConstInt(i64 %ty_i8171, i64 %i172, i64 0), !dbg !429
  %tag_val = alloca i64, align 8, !dbg !429
  store i64 %call173, ptr %tag_val, align 8, !dbg !429
    #dbg_declare(ptr %tag_val, !350, !DIExpression(), !430)
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !429, !tbaa !8
  %s.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !429
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 2, !dbg !429
  %builder177 = load i64, ptr %field176, align 8, !dbg !429
  %call178 = call i64 @LLVMBuildStore(i64 %builder177, i64 %call173, i64 %call167), !dbg !429
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !431, !tbaa !8
  %s.ptr180 = inttoptr i64 %ctx179 to ptr, !dbg !431
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 2, !dbg !431
  %builder182 = load i64, ptr %field181, align 8, !dbg !431
  %call183 = call i64 @vela_build_struct_gep(i64 %builder182, i64 %call65, i64 %call162, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !431
  %pay_gep = alloca i64, align 8, !dbg !431
  store i64 %call183, ptr %pay_gep, align 8, !dbg !431
    #dbg_declare(ptr %pay_gep, !351, !DIExpression(), !432)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !431, !tbaa !8
  %s.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !431
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 2, !dbg !431
  %builder187 = load i64, ptr %field186, align 8, !dbg !431
  %call188 = call i64 @LLVMBuildStore(i64 %builder187, i64 %call157, i64 %call183), !dbg !431
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !431, !tbaa !8
  %s.ptr190 = inttoptr i64 %ctx189 to ptr, !dbg !431
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 2, !dbg !431
  %builder192 = load i64, ptr %field191, align 8, !dbg !431
  %call193 = call i64 @LLVMBuildRet(i64 %builder192, i64 %call162), !dbg !431
  %ne194 = icmp ne i64 %call150, 0, !dbg !431
  %ne.i64195 = zext i1 %ne194 to i64, !dbg !431
  %cond196 = trunc i64 %ne.i64195 to i1, !dbg !431
  br i1 %cond196, label %then197, label %else198, !dbg !431

then197:                                          ; preds = %merge132
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !431, !tbaa !8
  %s.ptr201 = inttoptr i64 %ctx200 to ptr, !dbg !431
  %field202 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr201, i32 0, i32 2, !dbg !431
  %builder203 = load i64, ptr %field202, align 8, !dbg !431
  %call204 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder203, i64 %call150), !dbg !431
  br label %merge199, !dbg !431

else198:                                          ; preds = %merge132
  br label %merge199, !dbg !431

merge199:                                         ; preds = %else198, %then197
  %ifval205 = phi i64 [ %call204, %then197 ], [ 0, %else198 ], !dbg !431
  br label %merge117, !dbg !431

then217:                                          ; preds = %else116
  %ctx220 = load i64, ptr %ctx, align 8, !dbg !433, !tbaa !8
  %s.ptr221 = inttoptr i64 %ctx220 to ptr, !dbg !433
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr221, i32 0, i32 1, !dbg !433
  %module223 = load i64, ptr %field222, align 8, !dbg !433
  %call224 = call i64 @LLVMAddFunction(i64 %module223, i64 %call91, i64 %call210), !dbg !433
  store i64 %call224, ptr %fn_val212, align 8, !dbg !433, !tbaa !8
  br label %merge219, !dbg !433

else218:                                          ; preds = %else116
  br label %merge219, !dbg !433

merge219:                                         ; preds = %else218, %then217
  %ifval225 = phi i64 [ %call224, %then217 ], [ 0, %else218 ], !dbg !433
  %fn_val226 = load i64, ptr %fn_val212, align 8, !dbg !433, !tbaa !8
  %call227 = call i64 @LLVMSetLinkage(i64 %fn_val226, i64 10), !dbg !433
  %ctx228 = load i64, ptr %ctx, align 8, !dbg !434, !tbaa !8
  %s.ptr229 = inttoptr i64 %ctx228 to ptr, !dbg !434
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr229, i32 0, i32 0, !dbg !434
  %llvm_ctx231 = load i64, ptr %field230, align 8, !dbg !434
  %fn_val232 = load i64, ptr %fn_val212, align 8, !dbg !434, !tbaa !8
  %call233 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx231, i64 %fn_val232, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !434
  %bb234 = alloca i64, align 8, !dbg !434
  store i64 %call233, ptr %bb234, align 8, !dbg !434
    #dbg_declare(ptr %bb234, !354, !DIExpression(), !435)
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !436, !tbaa !8
  %s.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !436
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 2, !dbg !436
  %builder238 = load i64, ptr %field237, align 8, !dbg !436
  %call239 = call i64 @LLVMGetInsertBlock(i64 %builder238), !dbg !436
  %prev_bb240 = alloca i64, align 8, !dbg !436
  store i64 %call239, ptr %prev_bb240, align 8, !dbg !436
    #dbg_declare(ptr %prev_bb240, !355, !DIExpression(), !437)
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !436, !tbaa !8
  %s.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !436
  %field243 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr242, i32 0, i32 2, !dbg !436
  %builder244 = load i64, ptr %field243, align 8, !dbg !436
  %call245 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder244, i64 %call233), !dbg !436
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !438, !tbaa !8
  %s.ptr247 = inttoptr i64 %ctx246 to ptr, !dbg !438
  %field248 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr247, i32 0, i32 2, !dbg !438
  %builder249 = load i64, ptr %field248, align 8, !dbg !438
  %call250 = call i64 @LLVMBuildMalloc(i64 %builder249, i64 %call65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !438
  %mem251 = alloca i64, align 8, !dbg !438
  store i64 %call250, ptr %mem251, align 8, !dbg !438
    #dbg_declare(ptr %mem251, !356, !DIExpression(), !439)
  %ctx252 = load i64, ptr %ctx, align 8, !dbg !440, !tbaa !8
  %s.ptr253 = inttoptr i64 %ctx252 to ptr, !dbg !440
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 2, !dbg !440
  %builder255 = load i64, ptr %field254, align 8, !dbg !440
  %call256 = call i64 @vela_build_struct_gep(i64 %builder255, i64 %call65, i64 %call250, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !440
  %tag_gep257 = alloca i64, align 8, !dbg !440
  store i64 %call256, ptr %tag_gep257, align 8, !dbg !440
    #dbg_declare(ptr %tag_gep257, !357, !DIExpression(), !441)
  %ctx258 = load i64, ptr %ctx, align 8, !dbg !404, !tbaa !8
  %s.ptr259 = inttoptr i64 %ctx258 to ptr, !dbg !404
  %field260 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr259, i32 0, i32 7, !dbg !404
  %ty_i8261 = load i64, ptr %field260, align 8, !dbg !404
  %i262 = load i64, ptr %i72, align 8, !dbg !404, !tbaa !8
  %call263 = call i64 @LLVMConstInt(i64 %ty_i8261, i64 %i262, i64 0), !dbg !404
  %tag_val264 = alloca i64, align 8, !dbg !404
  store i64 %call263, ptr %tag_val264, align 8, !dbg !404
    #dbg_declare(ptr %tag_val264, !358, !DIExpression(), !442)
  %ctx265 = load i64, ptr %ctx, align 8, !dbg !404, !tbaa !8
  %s.ptr266 = inttoptr i64 %ctx265 to ptr, !dbg !404
  %field267 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr266, i32 0, i32 2, !dbg !404
  %builder268 = load i64, ptr %field267, align 8, !dbg !404
  %call269 = call i64 @LLVMBuildStore(i64 %builder268, i64 %call263, i64 %call256), !dbg !404
  %ctx270 = load i64, ptr %ctx, align 8, !dbg !404, !tbaa !8
  %s.ptr271 = inttoptr i64 %ctx270 to ptr, !dbg !404
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr271, i32 0, i32 2, !dbg !404
  %builder273 = load i64, ptr %field272, align 8, !dbg !404
  %call274 = call i64 @LLVMBuildRet(i64 %builder273, i64 %call250), !dbg !404
  %ne275 = icmp ne i64 %call239, 0, !dbg !404
  %ne.i64276 = zext i1 %ne275 to i64, !dbg !404
  %cond277 = trunc i64 %ne.i64276 to i1, !dbg !404
  br i1 %cond277, label %then278, label %else279, !dbg !404

then278:                                          ; preds = %merge219
  %ctx281 = load i64, ptr %ctx, align 8, !dbg !404, !tbaa !8
  %s.ptr282 = inttoptr i64 %ctx281 to ptr, !dbg !404
  %field283 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr282, i32 0, i32 2, !dbg !404
  %builder284 = load i64, ptr %field283, align 8, !dbg !404
  %call285 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder284, i64 %call239), !dbg !404
  br label %merge280, !dbg !404

else279:                                          ; preds = %merge219
  br label %merge280, !dbg !404

merge280:                                         ; preds = %else279, %then278
  %ifval286 = phi i64 [ %call285, %then278 ], [ 0, %else279 ], !dbg !404
  br label %merge117, !dbg !404

for.cond291:                                      ; preds = %for.inc293, %merge45
  %i295 = load i64, ptr %i290, align 8, !dbg !395
  %cmp296 = icmp slt i64 %i295, %call, !dbg !395
  br i1 %cmp296, label %for.body292, label %for.end294, !dbg !395

for.body292:                                      ; preds = %for.cond291
  %i297 = load i64, ptr %i290, align 8, !dbg !443, !tbaa !8
  %idx298 = call i64 @List.__index(i64 %variants, i64 %i297), !dbg !443
  %call299 = call i64 @VariantDecl.__field_get_name(i64 %idx298), !dbg !443
  %vname300 = alloca i64, align 8, !dbg !443
  store i64 %call299, ptr %vname300, align 8, !dbg !443
    #dbg_declare(ptr %vname300, !359, !DIExpression(), !444)
  %d301 = load i64, ptr %d, align 8, !dbg !445, !tbaa !8
  %s.ptr302 = inttoptr i64 %d301 to ptr, !dbg !445
  %field303 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr302, i32 0, i32 2, !dbg !445
  %name304 = load i64, ptr %field303, align 8, !dbg !445
  %call305 = call i64 @vela_str_concat3(i64 %name304, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 %call299), !dbg !445
  %ctor_name306 = alloca i64, align 8, !dbg !445
  store i64 %call305, ptr %ctor_name306, align 8, !dbg !445
    #dbg_declare(ptr %ctor_name306, !360, !DIExpression(), !446)
  %ctx307 = load i64, ptr %ctx, align 8, !dbg !447, !tbaa !8
  %s.ptr308 = inttoptr i64 %ctx307 to ptr, !dbg !447
  %field309 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr308, i32 0, i32 1, !dbg !447
  %module310 = load i64, ptr %field309, align 8, !dbg !447
  %call311 = call i64 @LLVMGetNamedFunction(i64 %module310, i64 %call305), !dbg !447
  %existing312 = alloca i64, align 8, !dbg !447
  store i64 %call311, ptr %existing312, align 8, !dbg !447
    #dbg_declare(ptr %existing312, !361, !DIExpression(), !448)
  %ne313 = icmp ne i64 %call311, 0, !dbg !447
  %ne.i64314 = zext i1 %ne313 to i64, !dbg !447
  %cond315 = trunc i64 %ne.i64314 to i1, !dbg !447
  br i1 %cond315, label %then316, label %else317, !dbg !447

for.inc293:                                       ; preds = %merge318
  %i.cur382 = load i64, ptr %i290, align 8, !dbg !449
  %i.next383 = add i64 %i.cur382, 1, !dbg !449
  store i64 %i.next383, ptr %i290, align 8, !dbg !449
  br label %for.cond291, !dbg !449

for.end294:                                       ; preds = %for.cond291
  ret i64 0, !dbg !449

then316:                                          ; preds = %for.body292
  %call319 = call i64 @LLVMCountBasicBlocks(i64 %call311), !dbg !450
  %has_body320 = alloca i64, align 8, !dbg !450
  store i64 %call319, ptr %has_body320, align 8, !dbg !450
    #dbg_declare(ptr %has_body320, !362, !DIExpression(), !451)
  %gt321 = icmp sgt i64 %call319, 0, !dbg !450
  %gt.i64322 = zext i1 %gt321 to i64, !dbg !450
  %cond323 = trunc i64 %gt.i64322 to i1, !dbg !450
  br i1 %cond323, label %then324, label %else325, !dbg !450

else317:                                          ; preds = %for.body292
  br label %merge318, !dbg !452

merge318:                                         ; preds = %else317, %merge326
  %ifval349 = phi i64 [ 0, %merge326 ], [ 0, %else317 ], !dbg !452
  %ctx350 = load i64, ptr %ctx, align 8, !dbg !453, !tbaa !8
  %call351 = call i64 @codegen_target_ty_size(i64 %ctx350), !dbg !453
  %call352 = call i64 @LLVMFunctionType(i64 %call351, i64 0, i64 0, i64 0), !dbg !453
  %fn_ty353 = alloca i64, align 8, !dbg !453
  store i64 %call352, ptr %fn_ty353, align 8, !dbg !453
    #dbg_declare(ptr %fn_ty353, !365, !DIExpression(), !454)
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !455, !tbaa !8
  %s.ptr355 = inttoptr i64 %ctx354 to ptr, !dbg !455
  %field356 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr355, i32 0, i32 1, !dbg !455
  %module357 = load i64, ptr %field356, align 8, !dbg !455
  %call358 = call i64 @LLVMAddFunction(i64 %module357, i64 %call305, i64 %call352), !dbg !455
  %fn_val359 = alloca i64, align 8, !dbg !455
  store i64 %call358, ptr %fn_val359, align 8, !dbg !455
    #dbg_declare(ptr %fn_val359, !366, !DIExpression(), !456)
  %call360 = call i64 @LLVMSetLinkage(i64 %call358, i64 10), !dbg !455
  %ctx361 = load i64, ptr %ctx, align 8, !dbg !457, !tbaa !8
  %s.ptr362 = inttoptr i64 %ctx361 to ptr, !dbg !457
  %field363 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr362, i32 0, i32 0, !dbg !457
  %llvm_ctx364 = load i64, ptr %field363, align 8, !dbg !457
  %call365 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx364, i64 %call358, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !457
  %bb366 = alloca i64, align 8, !dbg !457
  store i64 %call365, ptr %bb366, align 8, !dbg !457
    #dbg_declare(ptr %bb366, !367, !DIExpression(), !458)
  %ctx367 = load i64, ptr %ctx, align 8, !dbg !457, !tbaa !8
  %s.ptr368 = inttoptr i64 %ctx367 to ptr, !dbg !457
  %field369 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr368, i32 0, i32 2, !dbg !457
  %builder370 = load i64, ptr %field369, align 8, !dbg !457
  %call371 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder370, i64 %call365), !dbg !457
  %ctx372 = load i64, ptr %ctx, align 8, !dbg !449, !tbaa !8
  %call373 = call i64 @codegen_target_ty_size(i64 %ctx372), !dbg !449
  %i374 = load i64, ptr %i290, align 8, !dbg !449, !tbaa !8
  %call375 = call i64 @LLVMConstInt(i64 %call373, i64 %i374, i64 0), !dbg !449
  %tag376 = alloca i64, align 8, !dbg !449
  store i64 %call375, ptr %tag376, align 8, !dbg !449
    #dbg_declare(ptr %tag376, !368, !DIExpression(), !459)
  %ctx377 = load i64, ptr %ctx, align 8, !dbg !449, !tbaa !8
  %s.ptr378 = inttoptr i64 %ctx377 to ptr, !dbg !449
  %field379 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr378, i32 0, i32 2, !dbg !449
  %builder380 = load i64, ptr %field379, align 8, !dbg !449
  %call381 = call i64 @LLVMBuildRet(i64 %builder380, i64 %call375), !dbg !449
  br label %for.inc293, !dbg !449

then324:                                          ; preds = %then316
  br label %merge326, !dbg !460

else325:                                          ; preds = %then316
  br label %merge326, !dbg !460

merge326:                                         ; preds = %else325, %then324
  %ifval327 = phi i64 [ 0, %then324 ], [ 0, %else325 ], !dbg !460
  %call328 = call i64 @LLVMSetLinkage(i64 %call311, i64 10), !dbg !460
  %ctx329 = load i64, ptr %ctx, align 8, !dbg !461, !tbaa !8
  %s.ptr330 = inttoptr i64 %ctx329 to ptr, !dbg !461
  %field331 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr330, i32 0, i32 0, !dbg !461
  %llvm_ctx332 = load i64, ptr %field331, align 8, !dbg !461
  %call333 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx332, i64 %call311, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !461
  %bb334 = alloca i64, align 8, !dbg !461
  store i64 %call333, ptr %bb334, align 8, !dbg !461
    #dbg_declare(ptr %bb334, !363, !DIExpression(), !462)
  %ctx335 = load i64, ptr %ctx, align 8, !dbg !461, !tbaa !8
  %s.ptr336 = inttoptr i64 %ctx335 to ptr, !dbg !461
  %field337 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr336, i32 0, i32 2, !dbg !461
  %builder338 = load i64, ptr %field337, align 8, !dbg !461
  %call339 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder338, i64 %call333), !dbg !461
  %ctx340 = load i64, ptr %ctx, align 8, !dbg !463, !tbaa !8
  %call341 = call i64 @codegen_target_ty_size(i64 %ctx340), !dbg !463
  %i342 = load i64, ptr %i290, align 8, !dbg !463, !tbaa !8
  %call343 = call i64 @LLVMConstInt(i64 %call341, i64 %i342, i64 0), !dbg !463
  %tag = alloca i64, align 8, !dbg !463
  store i64 %call343, ptr %tag, align 8, !dbg !463
    #dbg_declare(ptr %tag, !364, !DIExpression(), !464)
  %ctx344 = load i64, ptr %ctx, align 8, !dbg !463, !tbaa !8
  %s.ptr345 = inttoptr i64 %ctx344 to ptr, !dbg !463
  %field346 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr345, i32 0, i32 2, !dbg !463
  %builder347 = load i64, ptr %field346, align 8, !dbg !463
  %call348 = call i64 @LLVMBuildRet(i64 %builder347, i64 %call343), !dbg !463
  br label %merge318, !dbg !452
}

declare i64 @CodegenCtx.register_enum_llvm_type(i64, i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/decl_types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "resolve_field_llvm_type", linkageName: "resolve_field_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6}
!6 = !DILocalVariable(name: "first", scope: !2, file: !1, line: 118, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !{!9, !9, i64 0}
!9 = !{!"vela_i64", !10, i64 0}
!10 = !{!"omnipotent_char", !11, i64 0}
!11 = !{!"Vela TBAA"}
!12 = !DILocation(line: 109, column: 32, scope: !2)
!13 = !DILocation(line: 110, column: 57, scope: !2)
!14 = !DILocation(line: 111, column: 52, scope: !2)
!15 = !DILocation(line: 114, column: 42, scope: !2)
!16 = !DILocation(line: 118, column: 9, scope: !2)
!17 = !DILocation(line: 118, scope: !2)
!18 = !DILocation(line: 119, column: 42, scope: !2)
!19 = !DILocation(line: 122, column: 5, scope: !2)
!20 = distinct !DISubprogram(name: "is_signed_field_type", linkageName: "is_signed_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 127, column: 28, scope: !20)
!22 = !DILocation(line: 128, column: 29, scope: !20)
!23 = !DILocation(line: 129, column: 29, scope: !20)
!24 = !DILocation(line: 130, column: 29, scope: !20)
!25 = !DILocation(line: 131, column: 5, scope: !20)
!26 = distinct !DISubprogram(name: "is_field_ptr_type", linkageName: "is_field_ptr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!27 = !DILocation(line: 136, column: 5, scope: !26)
!28 = distinct !DISubprogram(name: "codegen_struct_decl", linkageName: "codegen_struct_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46}
!30 = !DILocalVariable(name: "field_count", scope: !28, file: !1, line: 145, type: !7)
!31 = !DILocalVariable(name: "fname", scope: !28, file: !1, line: 160, type: !7)
!32 = !DILocalVariable(name: "fte", scope: !28, file: !1, line: 161, type: !7)
!33 = !DILocalVariable(name: "ftype_name", scope: !28, file: !1, line: 162, type: !7)
!34 = !DILocalVariable(name: "fld_elem_t", scope: !28, file: !1, line: 165, type: !7)
!35 = !DILocalVariable(name: "struct_ty", scope: !28, file: !1, line: 173, type: !7)
!36 = !DILocalVariable(name: "field_types", scope: !28, file: !1, line: 177, type: !7)
!37 = !DILocalVariable(name: "fte", scope: !28, file: !1, line: 179, type: !7)
!38 = !DILocalVariable(name: "ftype_name", scope: !28, file: !1, line: 180, type: !7)
!39 = !DILocalVariable(name: "packed_flag", scope: !28, file: !1, line: 183, type: !7)
!40 = !DILocalVariable(name: "fname", scope: !28, file: !1, line: 188, type: !7)
!41 = !DILocalVariable(name: "fte", scope: !28, file: !1, line: 189, type: !7)
!42 = !DILocalVariable(name: "ftype_name", scope: !28, file: !1, line: 190, type: !7)
!43 = !DILocalVariable(name: "field_llvm_ty", scope: !28, file: !1, line: 191, type: !7)
!44 = !DILocalVariable(name: "fname", scope: !28, file: !1, line: 198, type: !7)
!45 = !DILocalVariable(name: "method_count", scope: !28, file: !1, line: 206, type: !7)
!46 = !DILocalVariable(name: "method", scope: !28, file: !1, line: 210, type: !7)
!47 = !DILocation(line: 145, column: 5, scope: !28)
!48 = !DILocation(line: 145, scope: !28)
!49 = !DILocation(line: 159, column: 5, scope: !28)
!50 = !DILocation(line: 160, column: 9, scope: !28)
!51 = !DILocation(line: 160, scope: !28)
!52 = !DILocation(line: 161, column: 9, scope: !28)
!53 = !DILocation(line: 161, scope: !28)
!54 = !DILocation(line: 162, column: 9, scope: !28)
!55 = !DILocation(line: 162, scope: !28)
!56 = !DILocation(line: 165, column: 9, scope: !28)
!57 = !DILocation(line: 165, scope: !28)
!58 = !DILocation(line: 173, column: 9, scope: !28)
!59 = !DILocation(line: 173, scope: !28)
!60 = !DILocation(line: 198, column: 17, scope: !28)
!61 = !DILocation(line: 206, column: 5, scope: !28)
!62 = !DILocation(line: 206, scope: !28)
!63 = !DILocation(line: 177, column: 13, scope: !28)
!64 = !DILocation(line: 177, scope: !28)
!65 = !DILocation(line: 178, column: 13, scope: !28)
!66 = !DILocation(line: 196, column: 23, scope: !28)
!67 = !DILocation(line: 197, column: 13, scope: !28)
!68 = !DILocation(line: 179, column: 17, scope: !28)
!69 = !DILocation(line: 179, scope: !28)
!70 = !DILocation(line: 180, column: 17, scope: !28)
!71 = !DILocation(line: 180, scope: !28)
!72 = !DILocation(line: 183, column: 13, scope: !28)
!73 = !DILocation(line: 183, scope: !28)
!74 = !DILocation(line: 184, column: 23, scope: !28)
!75 = !DILocation(line: 187, column: 13, scope: !28)
!76 = !DILocation(line: 188, column: 17, scope: !28)
!77 = !DILocation(line: 188, scope: !28)
!78 = !DILocation(line: 189, column: 17, scope: !28)
!79 = !DILocation(line: 189, scope: !28)
!80 = !DILocation(line: 190, column: 17, scope: !28)
!81 = !DILocation(line: 190, scope: !28)
!82 = !DILocation(line: 191, column: 17, scope: !28)
!83 = !DILocation(line: 191, scope: !28)
!84 = !DILocation(line: 198, scope: !28)
!85 = !DILocation(line: 208, column: 31, scope: !28)
!86 = !DILocation(line: 209, column: 9, scope: !28)
!87 = !DILocation(line: 213, column: 31, scope: !28)
!88 = !DILocation(line: 210, column: 13, scope: !28)
!89 = !DILocation(line: 210, scope: !28)
!90 = distinct !DISubprogram(name: "emit_field_getter_typed", linkageName: "emit_field_getter_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !91)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110}
!92 = !DILocalVariable(name: "getter_name", scope: !90, file: !1, line: 242, type: !7)
!93 = !DILocalVariable(name: "existing", scope: !90, file: !1, line: 243, type: !7)
!94 = !DILocalVariable(name: "bb", scope: !90, file: !1, line: 246, type: !7)
!95 = !DILocalVariable(name: "prev_bb", scope: !90, file: !1, line: 247, type: !7)
!96 = !DILocalVariable(name: "self_raw", scope: !90, file: !1, line: 249, type: !7)
!97 = !DILocalVariable(name: "self_ptr", scope: !90, file: !1, line: 250, type: !7)
!98 = !DILocalVariable(name: "gep", scope: !90, file: !1, line: 251, type: !7)
!99 = !DILocalVariable(name: "raw", scope: !90, file: !1, line: 252, type: !7)
!100 = !DILocalVariable(name: "swapped", scope: !90, file: !1, line: 253, type: !7)
!101 = !DILocalVariable(name: "result", scope: !90, file: !1, line: 254, type: !7)
!102 = !DILocalVariable(name: "fn_ty", scope: !90, file: !1, line: 259, type: !7)
!103 = !DILocalVariable(name: "fn_val", scope: !90, file: !1, line: 260, type: !7)
!104 = !DILocalVariable(name: "bb", scope: !90, file: !1, line: 262, type: !7)
!105 = !DILocalVariable(name: "prev_bb", scope: !90, file: !1, line: 263, type: !7)
!106 = !DILocalVariable(name: "self_val", scope: !90, file: !1, line: 265, type: !7)
!107 = !DILocalVariable(name: "gep", scope: !90, file: !1, line: 266, type: !7)
!108 = !DILocalVariable(name: "raw", scope: !90, file: !1, line: 267, type: !7)
!109 = !DILocalVariable(name: "swapped", scope: !90, file: !1, line: 268, type: !7)
!110 = !DILocalVariable(name: "result", scope: !90, file: !1, line: 269, type: !7)
!111 = !DILocation(line: 234, column: 5, scope: !112)
!112 = distinct !DISubprogram(name: "emit_field_getter", linkageName: "emit_field_getter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114, !115, !116, !117, !118, !119, !120, !121, !122, !123}
!114 = !DILocalVariable(name: "getter_name", scope: !112, file: !1, line: 222, type: !7)
!115 = !DILocalVariable(name: "fn_ty", scope: !112, file: !1, line: 224, type: !7)
!116 = !DILocalVariable(name: "fn_val", scope: !112, file: !1, line: 225, type: !7)
!117 = !DILocalVariable(name: "bb", scope: !112, file: !1, line: 227, type: !7)
!118 = !DILocalVariable(name: "prev_bb", scope: !112, file: !1, line: 228, type: !7)
!119 = !DILocalVariable(name: "self_val", scope: !112, file: !1, line: 230, type: !7)
!120 = !DILocalVariable(name: "ptr", scope: !112, file: !1, line: 231, type: !7)
!121 = !DILocalVariable(name: "gep", scope: !112, file: !1, line: 232, type: !7)
!122 = !DILocalVariable(name: "raw", scope: !112, file: !1, line: 233, type: !7)
!123 = !DILocalVariable(name: "val", scope: !112, file: !1, line: 234, type: !7)
!124 = !DILocation(line: 242, column: 5, scope: !90)
!125 = !DILocation(line: 242, scope: !90)
!126 = !DILocation(line: 243, column: 5, scope: !90)
!127 = !DILocation(line: 243, scope: !90)
!128 = !DILocation(line: 257, column: 9, scope: !90)
!129 = !DILocation(line: 259, column: 5, scope: !90)
!130 = !DILocation(line: 259, scope: !90)
!131 = !DILocation(line: 260, column: 5, scope: !90)
!132 = !DILocation(line: 260, scope: !90)
!133 = !DILocation(line: 262, column: 5, scope: !90)
!134 = !DILocation(line: 262, scope: !90)
!135 = !DILocation(line: 263, column: 5, scope: !90)
!136 = !DILocation(line: 263, scope: !90)
!137 = !DILocation(line: 265, column: 5, scope: !90)
!138 = !DILocation(line: 265, scope: !90)
!139 = !DILocation(line: 266, column: 5, scope: !90)
!140 = !DILocation(line: 266, scope: !90)
!141 = !DILocation(line: 267, column: 5, scope: !90)
!142 = !DILocation(line: 267, scope: !90)
!143 = !DILocation(line: 268, column: 5, scope: !90)
!144 = !DILocation(line: 268, scope: !90)
!145 = !DILocation(line: 269, column: 5, scope: !90)
!146 = !DILocation(line: 269, scope: !90)
!147 = !DILocation(line: 245, column: 50, scope: !90)
!148 = !DILocation(line: 246, column: 9, scope: !90)
!149 = !DILocation(line: 246, scope: !90)
!150 = !DILocation(line: 247, column: 9, scope: !90)
!151 = !DILocation(line: 247, scope: !90)
!152 = !DILocation(line: 249, column: 9, scope: !90)
!153 = !DILocation(line: 249, scope: !90)
!154 = !DILocation(line: 250, column: 9, scope: !90)
!155 = !DILocation(line: 250, scope: !90)
!156 = !DILocation(line: 251, column: 9, scope: !90)
!157 = !DILocation(line: 251, scope: !90)
!158 = !DILocation(line: 252, column: 9, scope: !90)
!159 = !DILocation(line: 252, scope: !90)
!160 = !DILocation(line: 253, column: 9, scope: !90)
!161 = !DILocation(line: 253, scope: !90)
!162 = !DILocation(line: 254, column: 9, scope: !90)
!163 = !DILocation(line: 254, scope: !90)
!164 = distinct !DISubprogram(name: "emit_field_setter_typed", linkageName: "emit_field_setter_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187}
!166 = !DILocalVariable(name: "setter_name", scope: !164, file: !1, line: 298, type: !7)
!167 = !DILocalVariable(name: "existing", scope: !164, file: !1, line: 299, type: !7)
!168 = !DILocalVariable(name: "bb", scope: !164, file: !1, line: 302, type: !7)
!169 = !DILocalVariable(name: "prev_bb", scope: !164, file: !1, line: 303, type: !7)
!170 = !DILocalVariable(name: "self_raw", scope: !164, file: !1, line: 305, type: !7)
!171 = !DILocalVariable(name: "new_val", scope: !164, file: !1, line: 306, type: !7)
!172 = !DILocalVariable(name: "self_ptr", scope: !164, file: !1, line: 307, type: !7)
!173 = !DILocalVariable(name: "gep", scope: !164, file: !1, line: 308, type: !7)
!174 = !DILocalVariable(name: "store_val", scope: !164, file: !1, line: 309, type: !7)
!175 = !DILocalVariable(name: "store_swapped", scope: !164, file: !1, line: 310, type: !7)
!176 = !DILocalVariable(name: "zero", scope: !164, file: !1, line: 312, type: !7)
!177 = !DILocalVariable(name: "param_types", scope: !164, file: !1, line: 317, type: !7)
!178 = !DILocalVariable(name: "fn_ty", scope: !164, file: !1, line: 320, type: !7)
!179 = !DILocalVariable(name: "fn_val", scope: !164, file: !1, line: 321, type: !7)
!180 = !DILocalVariable(name: "bb", scope: !164, file: !1, line: 323, type: !7)
!181 = !DILocalVariable(name: "prev_bb", scope: !164, file: !1, line: 324, type: !7)
!182 = !DILocalVariable(name: "self_val", scope: !164, file: !1, line: 326, type: !7)
!183 = !DILocalVariable(name: "new_val", scope: !164, file: !1, line: 327, type: !7)
!184 = !DILocalVariable(name: "gep", scope: !164, file: !1, line: 328, type: !7)
!185 = !DILocalVariable(name: "store_val", scope: !164, file: !1, line: 329, type: !7)
!186 = !DILocalVariable(name: "store_swapped", scope: !164, file: !1, line: 330, type: !7)
!187 = !DILocalVariable(name: "zero", scope: !164, file: !1, line: 332, type: !7)
!188 = !DILocation(line: 290, column: 5, scope: !189)
!189 = distinct !DISubprogram(name: "emit_field_setter", linkageName: "emit_field_setter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201}
!191 = !DILocalVariable(name: "setter_name", scope: !189, file: !1, line: 276, type: !7)
!192 = !DILocalVariable(name: "fn_ty", scope: !189, file: !1, line: 278, type: !7)
!193 = !DILocalVariable(name: "fn_val", scope: !189, file: !1, line: 279, type: !7)
!194 = !DILocalVariable(name: "bb", scope: !189, file: !1, line: 281, type: !7)
!195 = !DILocalVariable(name: "prev_bb", scope: !189, file: !1, line: 282, type: !7)
!196 = !DILocalVariable(name: "self_val", scope: !189, file: !1, line: 284, type: !7)
!197 = !DILocalVariable(name: "new_val", scope: !189, file: !1, line: 285, type: !7)
!198 = !DILocalVariable(name: "ptr", scope: !189, file: !1, line: 286, type: !7)
!199 = !DILocalVariable(name: "gep", scope: !189, file: !1, line: 287, type: !7)
!200 = !DILocalVariable(name: "swapped", scope: !189, file: !1, line: 288, type: !7)
!201 = !DILocalVariable(name: "zero", scope: !189, file: !1, line: 290, type: !7)
!202 = !DILocation(line: 298, column: 5, scope: !164)
!203 = !DILocation(line: 298, scope: !164)
!204 = !DILocation(line: 299, column: 5, scope: !164)
!205 = !DILocation(line: 299, scope: !164)
!206 = !DILocation(line: 315, column: 9, scope: !164)
!207 = !DILocation(line: 317, column: 5, scope: !164)
!208 = !DILocation(line: 317, scope: !164)
!209 = !DILocation(line: 320, column: 5, scope: !164)
!210 = !DILocation(line: 320, scope: !164)
!211 = !DILocation(line: 321, column: 5, scope: !164)
!212 = !DILocation(line: 321, scope: !164)
!213 = !DILocation(line: 323, column: 5, scope: !164)
!214 = !DILocation(line: 323, scope: !164)
!215 = !DILocation(line: 324, column: 5, scope: !164)
!216 = !DILocation(line: 324, scope: !164)
!217 = !DILocation(line: 326, column: 5, scope: !164)
!218 = !DILocation(line: 326, scope: !164)
!219 = !DILocation(line: 327, column: 5, scope: !164)
!220 = !DILocation(line: 327, scope: !164)
!221 = !DILocation(line: 328, column: 5, scope: !164)
!222 = !DILocation(line: 328, scope: !164)
!223 = !DILocation(line: 329, column: 5, scope: !164)
!224 = !DILocation(line: 329, scope: !164)
!225 = !DILocation(line: 330, column: 5, scope: !164)
!226 = !DILocation(line: 330, scope: !164)
!227 = !DILocation(line: 332, column: 5, scope: !164)
!228 = !DILocation(line: 332, scope: !164)
!229 = !DILocation(line: 301, column: 50, scope: !164)
!230 = !DILocation(line: 302, column: 9, scope: !164)
!231 = !DILocation(line: 302, scope: !164)
!232 = !DILocation(line: 303, column: 9, scope: !164)
!233 = !DILocation(line: 303, scope: !164)
!234 = !DILocation(line: 305, column: 9, scope: !164)
!235 = !DILocation(line: 305, scope: !164)
!236 = !DILocation(line: 306, column: 9, scope: !164)
!237 = !DILocation(line: 306, scope: !164)
!238 = !DILocation(line: 307, column: 9, scope: !164)
!239 = !DILocation(line: 307, scope: !164)
!240 = !DILocation(line: 308, column: 9, scope: !164)
!241 = !DILocation(line: 308, scope: !164)
!242 = !DILocation(line: 309, column: 9, scope: !164)
!243 = !DILocation(line: 309, scope: !164)
!244 = !DILocation(line: 310, column: 9, scope: !164)
!245 = !DILocation(line: 310, scope: !164)
!246 = !DILocation(line: 312, column: 9, scope: !164)
!247 = !DILocation(line: 312, scope: !164)
!248 = !DILocation(line: 222, column: 5, scope: !112)
!249 = !DILocation(line: 222, scope: !112)
!250 = !DILocation(line: 223, column: 61, scope: !112)
!251 = !DILocation(line: 224, column: 5, scope: !112)
!252 = !DILocation(line: 224, scope: !112)
!253 = !DILocation(line: 225, column: 5, scope: !112)
!254 = !DILocation(line: 225, scope: !112)
!255 = !DILocation(line: 227, column: 5, scope: !112)
!256 = !DILocation(line: 227, scope: !112)
!257 = !DILocation(line: 228, column: 5, scope: !112)
!258 = !DILocation(line: 228, scope: !112)
!259 = !DILocation(line: 230, column: 5, scope: !112)
!260 = !DILocation(line: 230, scope: !112)
!261 = !DILocation(line: 231, column: 5, scope: !112)
!262 = !DILocation(line: 231, scope: !112)
!263 = !DILocation(line: 232, column: 5, scope: !112)
!264 = !DILocation(line: 232, scope: !112)
!265 = !DILocation(line: 233, column: 5, scope: !112)
!266 = !DILocation(line: 233, scope: !112)
!267 = !DILocation(line: 234, scope: !112)
!268 = !DILocation(line: 276, column: 5, scope: !189)
!269 = !DILocation(line: 276, scope: !189)
!270 = !DILocation(line: 277, column: 61, scope: !189)
!271 = !DILocation(line: 278, column: 5, scope: !189)
!272 = !DILocation(line: 278, scope: !189)
!273 = !DILocation(line: 279, column: 5, scope: !189)
!274 = !DILocation(line: 279, scope: !189)
!275 = !DILocation(line: 281, column: 5, scope: !189)
!276 = !DILocation(line: 281, scope: !189)
!277 = !DILocation(line: 282, column: 5, scope: !189)
!278 = !DILocation(line: 282, scope: !189)
!279 = !DILocation(line: 284, column: 5, scope: !189)
!280 = !DILocation(line: 284, scope: !189)
!281 = !DILocation(line: 285, column: 5, scope: !189)
!282 = !DILocation(line: 285, scope: !189)
!283 = !DILocation(line: 286, column: 5, scope: !189)
!284 = !DILocation(line: 286, scope: !189)
!285 = !DILocation(line: 287, column: 5, scope: !189)
!286 = !DILocation(line: 287, scope: !189)
!287 = !DILocation(line: 288, column: 5, scope: !189)
!288 = !DILocation(line: 288, scope: !189)
!289 = !DILocation(line: 290, scope: !189)
!290 = distinct !DISubprogram(name: "field_load_to_native", linkageName: "field_load_to_native", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !291)
!291 = !{!292}
!292 = !DILocalVariable(name: "native_ty", scope: !290, file: !1, line: 340, type: !7)
!293 = !DILocation(line: 340, column: 5, scope: !290)
!294 = !DILocation(line: 340, scope: !290)
!295 = !DILocation(line: 342, column: 32, scope: !290)
!296 = !DILocation(line: 345, column: 9, scope: !290)
!297 = !DILocation(line: 348, column: 5, scope: !290)
!298 = distinct !DISubprogram(name: "native_to_field_store", linkageName: "native_to_field_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !299)
!299 = !{!300}
!300 = !DILocalVariable(name: "native_ty", scope: !298, file: !1, line: 354, type: !7)
!301 = !DILocation(line: 354, column: 5, scope: !298)
!302 = !DILocation(line: 354, scope: !298)
!303 = !DILocation(line: 356, column: 32, scope: !298)
!304 = !DILocation(line: 359, column: 9, scope: !298)
!305 = !DILocation(line: 362, column: 5, scope: !298)
!306 = distinct !DISubprogram(name: "pre_register_enum", linkageName: "pre_register_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !307)
!307 = !{!308, !309, !310, !311, !312}
!308 = !DILocalVariable(name: "variants", scope: !306, file: !1, line: 372, type: !7)
!309 = !DILocalVariable(name: "n", scope: !306, file: !1, line: 373, type: !7)
!310 = !DILocalVariable(name: "vname", scope: !306, file: !1, line: 375, type: !7)
!311 = !DILocalVariable(name: "vtypes", scope: !306, file: !1, line: 376, type: !7)
!312 = !DILocalVariable(name: "payload_type", scope: !306, file: !1, line: 377, type: !7)
!313 = !DILocation(line: 372, column: 5, scope: !306)
!314 = !DILocation(line: 372, scope: !306)
!315 = !DILocation(line: 373, column: 5, scope: !306)
!316 = !DILocation(line: 373, scope: !306)
!317 = !DILocation(line: 374, column: 5, scope: !306)
!318 = !DILocation(line: 375, column: 9, scope: !306)
!319 = !DILocation(line: 375, scope: !306)
!320 = !DILocation(line: 376, column: 9, scope: !306)
!321 = !DILocation(line: 376, scope: !306)
!322 = !DILocation(line: 377, column: 9, scope: !306)
!323 = !DILocation(line: 377, scope: !306)
!324 = !DILocation(line: 379, column: 26, scope: !306)
!325 = distinct !DISubprogram(name: "codegen_enum_decl", linkageName: "codegen_enum_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !367, !368}
!327 = !DILocalVariable(name: "variants", scope: !325, file: !1, line: 387, type: !7)
!328 = !DILocalVariable(name: "n", scope: !325, file: !1, line: 388, type: !7)
!329 = !DILocalVariable(name: "vname", scope: !325, file: !1, line: 390, type: !7)
!330 = !DILocalVariable(name: "vtypes", scope: !325, file: !1, line: 391, type: !7)
!331 = !DILocalVariable(name: "payload_type", scope: !325, file: !1, line: 392, type: !7)
!332 = !DILocalVariable(name: "has_any_payload", scope: !325, file: !1, line: 400, type: !7)
!333 = !DILocalVariable(name: "vtypes", scope: !325, file: !1, line: 402, type: !7)
!334 = !DILocalVariable(name: "enum_name", scope: !325, file: !1, line: 411, type: !7)
!335 = !DILocalVariable(name: "elem_types", scope: !325, file: !1, line: 412, type: !7)
!336 = !DILocalVariable(name: "enum_ty", scope: !325, file: !1, line: 415, type: !7)
!337 = !DILocalVariable(name: "vname", scope: !325, file: !1, line: 420, type: !7)
!338 = !DILocalVariable(name: "vtypes", scope: !325, file: !1, line: 421, type: !7)
!339 = !DILocalVariable(name: "ctor_name", scope: !325, file: !1, line: 422, type: !7)
!340 = !DILocalVariable(name: "existing", scope: !325, file: !1, line: 423, type: !7)
!341 = !DILocalVariable(name: "has_body", scope: !325, file: !1, line: 425, type: !7)
!342 = !DILocalVariable(name: "param_types", scope: !325, file: !1, line: 431, type: !7)
!343 = !DILocalVariable(name: "fn_ty", scope: !325, file: !1, line: 433, type: !7)
!344 = !DILocalVariable(name: "fn_val", scope: !325, file: !1, line: 434, type: !7)
!345 = !DILocalVariable(name: "bb", scope: !325, file: !1, line: 439, type: !7)
!346 = !DILocalVariable(name: "prev_bb", scope: !325, file: !1, line: 440, type: !7)
!347 = !DILocalVariable(name: "payload_param", scope: !325, file: !1, line: 442, type: !7)
!348 = !DILocalVariable(name: "mem", scope: !325, file: !1, line: 443, type: !7)
!349 = !DILocalVariable(name: "tag_gep", scope: !325, file: !1, line: 444, type: !7)
!350 = !DILocalVariable(name: "tag_val", scope: !325, file: !1, line: 445, type: !7)
!351 = !DILocalVariable(name: "pay_gep", scope: !325, file: !1, line: 447, type: !7)
!352 = !DILocalVariable(name: "fn_ty", scope: !325, file: !1, line: 453, type: !7)
!353 = !DILocalVariable(name: "fn_val", scope: !325, file: !1, line: 454, type: !7)
!354 = !DILocalVariable(name: "bb", scope: !325, file: !1, line: 459, type: !7)
!355 = !DILocalVariable(name: "prev_bb", scope: !325, file: !1, line: 460, type: !7)
!356 = !DILocalVariable(name: "mem", scope: !325, file: !1, line: 462, type: !7)
!357 = !DILocalVariable(name: "tag_gep", scope: !325, file: !1, line: 463, type: !7)
!358 = !DILocalVariable(name: "tag_val", scope: !325, file: !1, line: 464, type: !7)
!359 = !DILocalVariable(name: "vname", scope: !325, file: !1, line: 480, type: !7)
!360 = !DILocalVariable(name: "ctor_name", scope: !325, file: !1, line: 481, type: !7)
!361 = !DILocalVariable(name: "existing", scope: !325, file: !1, line: 482, type: !7)
!362 = !DILocalVariable(name: "has_body", scope: !325, file: !1, line: 484, type: !7)
!363 = !DILocalVariable(name: "bb", scope: !325, file: !1, line: 487, type: !7)
!364 = !DILocalVariable(name: "tag", scope: !325, file: !1, line: 489, type: !7)
!365 = !DILocalVariable(name: "fn_ty", scope: !325, file: !1, line: 493, type: !7)
!366 = !DILocalVariable(name: "fn_val", scope: !325, file: !1, line: 494, type: !7)
!367 = !DILocalVariable(name: "bb", scope: !325, file: !1, line: 496, type: !7)
!368 = !DILocalVariable(name: "tag", scope: !325, file: !1, line: 498, type: !7)
!369 = !DILocation(line: 387, column: 5, scope: !325)
!370 = !DILocation(line: 387, scope: !325)
!371 = !DILocation(line: 388, column: 5, scope: !325)
!372 = !DILocation(line: 388, scope: !325)
!373 = !DILocation(line: 389, column: 5, scope: !325)
!374 = !DILocation(line: 390, column: 9, scope: !325)
!375 = !DILocation(line: 390, scope: !325)
!376 = !DILocation(line: 391, column: 9, scope: !325)
!377 = !DILocation(line: 391, scope: !325)
!378 = !DILocation(line: 392, column: 9, scope: !325)
!379 = !DILocation(line: 392, scope: !325)
!380 = !DILocation(line: 394, column: 26, scope: !325)
!381 = !DILocation(line: 400, column: 5, scope: !325)
!382 = !DILocation(line: 400, scope: !325)
!383 = !DILocation(line: 401, column: 5, scope: !325)
!384 = !DILocation(line: 402, column: 9, scope: !325)
!385 = !DILocation(line: 402, scope: !325)
!386 = !DILocation(line: 404, column: 29, scope: !325)
!387 = !DILocation(line: 411, column: 9, scope: !325)
!388 = !DILocation(line: 411, scope: !325)
!389 = !DILocation(line: 412, column: 9, scope: !325)
!390 = !DILocation(line: 412, scope: !325)
!391 = !DILocation(line: 415, column: 9, scope: !325)
!392 = !DILocation(line: 415, scope: !325)
!393 = !DILocation(line: 419, column: 9, scope: !325)
!394 = !DILocation(line: 470, column: 9, scope: !325)
!395 = !DILocation(line: 479, column: 5, scope: !325)
!396 = !DILocation(line: 420, column: 13, scope: !325)
!397 = !DILocation(line: 420, scope: !325)
!398 = !DILocation(line: 421, column: 13, scope: !325)
!399 = !DILocation(line: 421, scope: !325)
!400 = !DILocation(line: 422, column: 13, scope: !325)
!401 = !DILocation(line: 422, scope: !325)
!402 = !DILocation(line: 423, column: 13, scope: !325)
!403 = !DILocation(line: 423, scope: !325)
!404 = !DILocation(line: 464, column: 17, scope: !325)
!405 = !DILocation(line: 425, column: 17, scope: !325)
!406 = !DILocation(line: 425, scope: !325)
!407 = !DILocation(line: 426, column: 35, scope: !325)
!408 = !DILocation(line: 431, column: 17, scope: !325)
!409 = !DILocation(line: 431, scope: !325)
!410 = !DILocation(line: 433, column: 17, scope: !325)
!411 = !DILocation(line: 433, scope: !325)
!412 = !DILocation(line: 434, column: 17, scope: !325)
!413 = !DILocation(line: 434, scope: !325)
!414 = !DILocation(line: 453, column: 17, scope: !325)
!415 = !DILocation(line: 453, scope: !325)
!416 = !DILocation(line: 454, column: 17, scope: !325)
!417 = !DILocation(line: 454, scope: !325)
!418 = !DILocation(line: 436, column: 28, scope: !325)
!419 = !DILocation(line: 439, column: 17, scope: !325)
!420 = !DILocation(line: 439, scope: !325)
!421 = !DILocation(line: 440, column: 17, scope: !325)
!422 = !DILocation(line: 440, scope: !325)
!423 = !DILocation(line: 442, column: 17, scope: !325)
!424 = !DILocation(line: 442, scope: !325)
!425 = !DILocation(line: 443, column: 17, scope: !325)
!426 = !DILocation(line: 443, scope: !325)
!427 = !DILocation(line: 444, column: 17, scope: !325)
!428 = !DILocation(line: 444, scope: !325)
!429 = !DILocation(line: 445, column: 17, scope: !325)
!430 = !DILocation(line: 445, scope: !325)
!431 = !DILocation(line: 447, column: 17, scope: !325)
!432 = !DILocation(line: 447, scope: !325)
!433 = !DILocation(line: 456, column: 28, scope: !325)
!434 = !DILocation(line: 459, column: 17, scope: !325)
!435 = !DILocation(line: 459, scope: !325)
!436 = !DILocation(line: 460, column: 17, scope: !325)
!437 = !DILocation(line: 460, scope: !325)
!438 = !DILocation(line: 462, column: 17, scope: !325)
!439 = !DILocation(line: 462, scope: !325)
!440 = !DILocation(line: 463, column: 17, scope: !325)
!441 = !DILocation(line: 463, scope: !325)
!442 = !DILocation(line: 464, scope: !325)
!443 = !DILocation(line: 480, column: 9, scope: !325)
!444 = !DILocation(line: 480, scope: !325)
!445 = !DILocation(line: 481, column: 9, scope: !325)
!446 = !DILocation(line: 481, scope: !325)
!447 = !DILocation(line: 482, column: 9, scope: !325)
!448 = !DILocation(line: 482, scope: !325)
!449 = !DILocation(line: 498, column: 9, scope: !325)
!450 = !DILocation(line: 484, column: 13, scope: !325)
!451 = !DILocation(line: 484, scope: !325)
!452 = !DILocation(line: 491, column: 13, scope: !325)
!453 = !DILocation(line: 493, column: 9, scope: !325)
!454 = !DILocation(line: 493, scope: !325)
!455 = !DILocation(line: 494, column: 9, scope: !325)
!456 = !DILocation(line: 494, scope: !325)
!457 = !DILocation(line: 496, column: 9, scope: !325)
!458 = !DILocation(line: 496, scope: !325)
!459 = !DILocation(line: 498, scope: !325)
!460 = !DILocation(line: 485, column: 31, scope: !325)
!461 = !DILocation(line: 487, column: 13, scope: !325)
!462 = !DILocation(line: 487, scope: !325)
!463 = !DILocation(line: 489, column: 13, scope: !325)
!464 = !DILocation(line: 489, scope: !325)
