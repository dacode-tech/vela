; ModuleID = 'bootstrap/stage2/src/codegen/expr_calls.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_calls.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"__vela_asm\00" }>
@.vstr.1 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_volatile_store\00" }>
@.vstr.2 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_volatile_load\00" }>
@.vstr.3 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__vela_enable_stack\00" }>
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.5 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.11 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.13 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.16 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.22 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.25 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.26 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.27 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.28 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.29 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.35 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"unresolved function in call expression\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.41 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.47 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.53 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.54 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.55 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.56 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.57 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.58 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.59 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.60 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i8\00" }>
@.vstr.61 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i1\00" }>
@.vstr.62 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.64 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.66 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.67 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.72 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.73 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.74 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.75 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.76 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.77 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.78 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.79 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.80 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.81 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.82 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.84 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.85 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.86 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.87 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare void @stackless_pre_stack_set(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstRealOfStringAndSize(i64, ptr, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, ptr)

declare i64 @LLVMBuildSub(i64, i64, i64, ptr)

declare i64 @LLVMBuildMul(i64, i64, i64, ptr)

declare i64 @LLVMBuildSDiv(i64, i64, i64, ptr)

declare i64 @LLVMBuildSRem(i64, i64, i64, ptr)

declare i64 @LLVMBuildAnd(i64, i64, i64, ptr)

declare i64 @LLVMBuildOr(i64, i64, i64, ptr)

declare i64 @LLVMBuildXor(i64, i64, i64, ptr)

declare i64 @LLVMBuildShl(i64, i64, i64, ptr)

declare i64 @LLVMBuildAShr(i64, i64, i64, ptr)

declare i64 @LLVMBuildLShr(i64, i64, i64, ptr)

declare i64 @LLVMBuildNeg(i64, i64, ptr)

declare i64 @LLVMBuildNot(i64, i64, ptr)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildCall2(i64, i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildAlloca(i64, i64, ptr)

declare i64 @LLVMBuildMalloc(i64, i64, ptr)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildGEP2(i64, i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildPhi(i64, i64, ptr)

declare void @LLVMAddIncoming(i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare void @vela_phi_add_incoming2(i64, i64, i64, i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare void @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMAddGlobal(i64, i64, ptr)

declare void @LLVMSetInitializer(i64, i64)

declare void @LLVMSetGlobalConstant(i64, i64)

declare i64 @LLVMConstStringInContext(i64, ptr, i64, i64)

declare i64 @LLVMArrayType2(i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, ptr)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

declare i64 @LLVMBuildBitCast(i64, i64, i64, ptr)

declare i64 @LLVMBuildZExt(i64, i64, i64, ptr)

declare i64 @LLVMBuildSExt(i64, i64, i64, ptr)

declare i64 @LLVMBuildTrunc(i64, i64, i64, ptr)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, ptr)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @LLVMBuildGlobalStringPtr(i64, ptr, ptr)

declare i64 @byte_at(ptr, i64)

declare i64 @strlen(ptr)

declare ptr @__vela_page_alloc(i64)

declare ptr @__vela_string_from_ptr_len(ptr, i64)

declare ptr @memset(ptr, i64, i64)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMCountParams(i64)

declare i64 @LLVMCountBasicBlocks(i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMGetParam(i64, i64)

declare void @LLVMSetLinkage(i64, i64)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @abi_is_typed()

declare void @abi_set_fn_ret(ptr)

declare ptr @abi_get_fn_ret()

declare i64 @typed_result_to_i64(i64, i64, ptr, i64, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, ptr, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare ptr @digit_str(i64)

declare i64 @vela_build_inline_asm_void(i64, i64, ptr, ptr, i64)

declare i64 @vela_build_inline_asm_i64(i64, i64, ptr, ptr, i64, i64, i64)

declare ptr @vela_asm_wrap_brace(ptr, ptr)

declare void @LLVMSetVolatile(i64, i64)

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_target_ptr_bits(ptr)

declare i64 @codegen_ffi_call(ptr, ptr, ptr)

define i64 @codegen_call(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %e = alloca ptr, align 8
  store ptr %1, ptr %e, align 8
  %e1 = load i64, ptr %e, align 8
  %xm.ptr = inttoptr i64 %e1 to ptr
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr)
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %is.null = icmp eq i64 %fget, 0
  br i1 %is.null, label %tag.null, label %tag.gep

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0
  %tag.i8 = load i8, ptr %tag.ptr, align 1
  %tag.ext = zext i8 %tag.i8 to i64
  br label %tag.done

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255
  br label %tag.done

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ]
  %ctor.ptr = call ptr @Expr.Ident()
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1
  %ctag = zext i8 %ctag.i8 to i64
  %match.cmp = icmp eq i64 %tag, %ctag
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.arm41, %merge35
  %match.val = load i64, ptr %match.res, align 8, !dbg !102
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !102
  %xm.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !102
  %fget44 = call i64 @CodegenCtx.__field_get_test_mode(ptr %xm.ptr43), !dbg !102
  %cond45 = trunc i64 %fget44 to i1, !dbg !102
  br i1 %cond45, label %then46, label %else47, !dbg !102

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1
  %payload = load i64, ptr %pay.ptr, align 8
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !103
  %fn_name = alloca i64, align 8, !dbg !103
  store i64 %call, ptr %fn_name, align 8, !dbg !103
    #dbg_declare(ptr %fn_name, !6, !DIExpression(), !104)
  %call2 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !103
  %cond = trunc i64 %call2 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

match.next:                                       ; preds = %tag.done
  br label %match.arm41, !dbg !102

then:                                             ; preds = %match.arm
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !105
  %e4 = load i64, ptr %e, align 8, !dbg !105
  %call5 = call i64 @codegen_inline_asm(i64 %ctx3, i64 %e4), !dbg !105
  ret i64 %call5, !dbg !105

else:                                             ; preds = %match.arm
  br label %merge, !dbg !105

merge:                                            ; preds = %else
  %call6 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !105
  %cond7 = trunc i64 %call6 to i1, !dbg !105
  br i1 %cond7, label %then8, label %else9, !dbg !105

then8:                                            ; preds = %merge
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !106
  %e12 = load i64, ptr %e, align 8, !dbg !106
  %call13 = call i64 @codegen_volatile_store(i64 %ctx11, i64 %e12), !dbg !106
  ret i64 %call13, !dbg !106

else9:                                            ; preds = %merge
  br label %merge10, !dbg !106

merge10:                                          ; preds = %else9
  %call14 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !106
  %cond15 = trunc i64 %call14 to i1, !dbg !106
  br i1 %cond15, label %then16, label %else17, !dbg !106

then16:                                           ; preds = %merge10
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !107
  %e20 = load i64, ptr %e, align 8, !dbg !107
  %call21 = call i64 @codegen_volatile_load(i64 %ctx19, i64 %e20), !dbg !107
  ret i64 %call21, !dbg !107

else17:                                           ; preds = %merge10
  br label %merge18, !dbg !107

merge18:                                          ; preds = %else17
  %call22 = call i64 @__expr_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !107
  %cond23 = trunc i64 %call22 to i1, !dbg !107
  br i1 %cond23, label %then24, label %else25, !dbg !107

then24:                                           ; preds = %merge18
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !108
  %e28 = load i64, ptr %e, align 8, !dbg !108
  %call29 = call i64 @codegen_enable_stack(i64 %ctx27, i64 %e28), !dbg !108
  ret i64 %call29, !dbg !108

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !108

merge26:                                          ; preds = %else25
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !108
  %call31 = call i64 @CodegenCtx.is_foreign_fn(i64 %ctx30, i64 %call), !dbg !108
  %cond32 = trunc i64 %call31 to i1, !dbg !108
  br i1 %cond32, label %then33, label %else34, !dbg !108

then33:                                           ; preds = %merge26
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !102
  %e37 = load i64, ptr %e, align 8, !dbg !102
  %a.ptr = inttoptr i64 %ctx36 to ptr, !dbg !102
  %a.ptr38 = inttoptr i64 %call to ptr, !dbg !102
  %a.ptr39 = inttoptr i64 %e37 to ptr, !dbg !102
  %call40 = call i64 @codegen_ffi_call(ptr %a.ptr, ptr %a.ptr38, ptr %a.ptr39), !dbg !102
  ret i64 %call40, !dbg !102

else34:                                           ; preds = %merge26
  br label %merge35, !dbg !102

merge35:                                          ; preds = %else34
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.arm41:                                      ; preds = %match.next
  br label %match.end, !dbg !102

then46:                                           ; preds = %match.end
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !109
  %e50 = load i64, ptr %e, align 8, !dbg !109
  %call51 = call i64 @try_rewrite_test_assert(i64 %ctx49, i64 %e50), !dbg !109
  %rewritten = alloca i64, align 8, !dbg !109
  store i64 %call51, ptr %rewritten, align 8, !dbg !109
    #dbg_declare(ptr %rewritten, !8, !DIExpression(), !110)
  %ne = icmp ne i64 %call51, -2, !dbg !109
  %ne.i64 = zext i1 %ne to i64, !dbg !109
  %cond52 = trunc i64 %ne.i64 to i1, !dbg !109
  br i1 %cond52, label %then53, label %else54, !dbg !109

else47:                                           ; preds = %match.end
  br label %merge48, !dbg !111

merge48:                                          ; preds = %else47, %merge55
  %ifval = phi i64 [ 0, %merge55 ], [ 0, %else47 ], !dbg !111
  %e56 = load i64, ptr %e, align 8, !dbg !111
  %xm.ptr57 = inttoptr i64 %e56 to ptr, !dbg !111
  %fget58 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr57), !dbg !111
  %match.res59 = alloca i64, align 8, !dbg !111
  store i64 0, ptr %match.res59, align 8, !dbg !111
  %is.null60 = icmp eq i64 %fget58, 0, !dbg !111
  br i1 %is.null60, label %tag.null62, label %tag.gep61, !dbg !111

then53:                                           ; preds = %then46
  ret i64 %call51, !dbg !111

else54:                                           ; preds = %then46
  br label %merge55, !dbg !111

merge55:                                          ; preds = %else54
  br label %merge48, !dbg !111

tag.gep61:                                        ; preds = %merge48
  %subj.ptr64 = inttoptr i64 %fget58 to ptr, !dbg !111
  %tag.ptr65 = getelementptr inbounds nuw %Expr, ptr %subj.ptr64, i32 0, i32 0, !dbg !111
  %tag.i866 = load i8, ptr %tag.ptr65, align 1, !dbg !111
  %tag.ext67 = zext i8 %tag.i866 to i64, !dbg !111
  br label %tag.done63, !dbg !111

tag.null62:                                       ; preds = %merge48
  %tag.mask68 = and i64 %fget58, 255, !dbg !111
  br label %tag.done63, !dbg !111

tag.done63:                                       ; preds = %tag.null62, %tag.gep61
  %tag69 = phi i64 [ %tag.ext67, %tag.gep61 ], [ %tag.mask68, %tag.null62 ], !dbg !111
  %ctor.ptr72 = call ptr @Expr.Field(), !dbg !111
  %ctag.ptr73 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr72, i32 0, i32 0, !dbg !111
  %ctag.i874 = load i8, ptr %ctag.ptr73, align 1, !dbg !111
  %ctag75 = zext i8 %ctag.i874 to i64, !dbg !111
  %match.cmp76 = icmp eq i64 %tag69, %ctag75, !dbg !111
  br i1 %match.cmp76, label %match.arm71, label %match.next77, !dbg !111

match.end70:                                      ; preds = %match.arm795, %match.end94
  %match.val796 = load i64, ptr %match.res59, align 8, !dbg !112
  %callee = alloca i64, align 8, !dbg !113
  %ctx797 = load i64, ptr %ctx, align 8, !dbg !113
  %e798 = load i64, ptr %e, align 8, !dbg !113
  %xm.ptr799 = inttoptr i64 %e798 to ptr, !dbg !113
  %fget800 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr799), !dbg !113
  %call801 = call i64 @codegen_expr(i64 %ctx797, i64 %fget800), !dbg !113
  store i64 %call801, ptr %callee, align 8, !dbg !113
    #dbg_declare(ptr %callee, !86, !DIExpression(), !114)
  %callee802 = load i64, ptr %callee, align 8, !dbg !113
  %eq803 = icmp eq i64 %callee802, 0, !dbg !113
  %eq.i64804 = zext i1 %eq803 to i64, !dbg !113
  %cond805 = trunc i64 %eq.i64804 to i1, !dbg !113
  br i1 %cond805, label %then806, label %else807, !dbg !113

match.arm71:                                      ; preds = %tag.done63
  %subj.ptr278 = inttoptr i64 %fget58 to ptr, !dbg !111
  %pay.ptr79 = getelementptr inbounds nuw %Expr, ptr %subj.ptr278, i32 0, i32 1, !dbg !111
  %payload80 = load i64, ptr %pay.ptr79, align 8, !dbg !111
  %call81 = call i64 @FieldExpr.__field_get_field(i64 %payload80), !dbg !115
  %fe_field = alloca i64, align 8, !dbg !115
  store i64 %call81, ptr %fe_field, align 8, !dbg !115
    #dbg_declare(ptr %fe_field, !9, !DIExpression(), !116)
  %call82 = call i64 @FieldExpr.__field_get_x(i64 %payload80), !dbg !115
  %match.res83 = alloca i64, align 8, !dbg !115
  store i64 0, ptr %match.res83, align 8, !dbg !115
  %is.null84 = icmp eq i64 %call82, 0, !dbg !115
  br i1 %is.null84, label %tag.null86, label %tag.gep85, !dbg !115

match.next77:                                     ; preds = %tag.done63
  br label %match.arm795, !dbg !112

tag.gep85:                                        ; preds = %match.arm71
  %subj.ptr88 = inttoptr i64 %call82 to ptr, !dbg !115
  %tag.ptr89 = getelementptr inbounds nuw %Expr, ptr %subj.ptr88, i32 0, i32 0, !dbg !115
  %tag.i890 = load i8, ptr %tag.ptr89, align 1, !dbg !115
  %tag.ext91 = zext i8 %tag.i890 to i64, !dbg !115
  br label %tag.done87, !dbg !115

tag.null86:                                       ; preds = %match.arm71
  %tag.mask92 = and i64 %call82, 255, !dbg !115
  br label %tag.done87, !dbg !115

tag.done87:                                       ; preds = %tag.null86, %tag.gep85
  %tag93 = phi i64 [ %tag.ext91, %tag.gep85 ], [ %tag.mask92, %tag.null86 ], !dbg !115
  %ctor.ptr96 = call ptr @Expr.Ident(), !dbg !115
  %ctag.ptr97 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr96, i32 0, i32 0, !dbg !115
  %ctag.i898 = load i8, ptr %ctag.ptr97, align 1, !dbg !115
  %ctag99 = zext i8 %ctag.i898 to i64, !dbg !115
  %match.cmp100 = icmp eq i64 %tag93, %ctag99, !dbg !115
  br i1 %match.cmp100, label %match.arm95, label %match.next101, !dbg !115

match.end94:                                      ; No predecessors!
  %match.val794 = load i64, ptr %match.res83, align 8, !dbg !112
  store i64 %match.val794, ptr %match.res59, align 8, !dbg !112
  br label %match.end70, !dbg !112

match.arm95:                                      ; preds = %tag.done87
  %subj.ptr2102 = inttoptr i64 %call82 to ptr, !dbg !115
  %pay.ptr103 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2102, i32 0, i32 1, !dbg !115
  %payload104 = load i64, ptr %pay.ptr103, align 8, !dbg !115
  %call105 = call i64 @IdentExpr.__field_get_name(i64 %payload104), !dbg !117
  %id_name = alloca i64, align 8, !dbg !117
  store i64 %call105, ptr %id_name, align 8, !dbg !117
    #dbg_declare(ptr %id_name, !10, !DIExpression(), !118)
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !119
  %call107 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx106, i64 %call105, i64 %call81), !dbg !119
  %tag108 = alloca i64, align 8, !dbg !119
  store i64 %call107, ptr %tag108, align 8, !dbg !119
    #dbg_declare(ptr %tag108, !11, !DIExpression(), !120)
  %ne109 = icmp ne i64 %call107, -1, !dbg !119
  %ne.i64110 = zext i1 %ne109 to i64, !dbg !119
  %cond111 = trunc i64 %ne.i64110 to i1, !dbg !119
  br i1 %cond111, label %then112, label %else113, !dbg !119

match.next101:                                    ; preds = %tag.done87
  br label %match.arm683, !dbg !121

then112:                                          ; preds = %match.arm95
  %e115 = load i64, ptr %e, align 8, !dbg !122
  %xm.ptr116 = inttoptr i64 %e115 to ptr, !dbg !122
  %fget117 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr116), !dbg !122
  %args = alloca i64, align 8, !dbg !122
  store i64 %fget117, ptr %args, align 8, !dbg !122
    #dbg_declare(ptr %args, !12, !DIExpression(), !123)
  %call118 = call i64 @List.len(i64 %fget117), !dbg !124
  %arg_count = alloca i64, align 8, !dbg !124
  store i64 %call118, ptr %arg_count, align 8, !dbg !124
    #dbg_declare(ptr %arg_count, !13, !DIExpression(), !125)
  %call119 = call i64 @abi_is_typed(), !dbg !124
  %ne120 = icmp ne i64 %call119, 0, !dbg !124
  %ne.i64121 = zext i1 %ne120 to i64, !dbg !124
  %and.l = trunc i64 %ne.i64121 to i1, !dbg !124
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !124

else113:                                          ; preds = %match.arm95
  br label %merge114, !dbg !126

merge114:                                         ; preds = %else113
  %a.ptr217 = inttoptr i64 %call105 to ptr, !dbg !127
  %a.ptr218 = inttoptr i64 %call81 to ptr, !dbg !127
  %call219 = call ptr @vela_str_concat3(ptr %a.ptr217, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), ptr %a.ptr218), !dbg !127
  %r.nat220 = ptrtoint ptr %call219 to i64, !dbg !127
  %qualified = alloca i64, align 8, !dbg !127
  store i64 %r.nat220, ptr %qualified, align 8, !dbg !127
    #dbg_declare(ptr %qualified, !28, !DIExpression(), !128)
  %ctx221 = load i64, ptr %ctx, align 8, !dbg !129
  %xm.ptr222 = inttoptr i64 %ctx221 to ptr, !dbg !129
  %fget223 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr222), !dbg !129
  %a.ptr224 = inttoptr i64 %r.nat220 to ptr, !dbg !129
  %call225 = call i64 @LLVMGetNamedFunction(i64 %fget223, ptr %a.ptr224), !dbg !129
  %qfn = alloca i64, align 8, !dbg !129
  store i64 %call225, ptr %qfn, align 8, !dbg !129
    #dbg_declare(ptr %qfn, !29, !DIExpression(), !130)
  %ne226 = icmp ne i64 %call225, 0, !dbg !129
  %ne.i64227 = zext i1 %ne226 to i64, !dbg !129
  %cond228 = trunc i64 %ne.i64227 to i1, !dbg !129
  br i1 %cond228, label %then229, label %else230, !dbg !129

and.rhs:                                          ; preds = %then112
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !124
  %call123 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx122, i64 %call105), !dbg !124
  %ne124 = icmp ne i64 %call123, 0, !dbg !124
  %ne.i64125 = zext i1 %ne124 to i64, !dbg !124
  %and.r = trunc i64 %ne.i64125 to i1, !dbg !124
  br label %and.merge, !dbg !124

and.merge:                                        ; preds = %and.rhs, %then112
  %and = phi i64 [ 0, %then112 ], [ %ne.i64125, %and.rhs ], !dbg !124
  %cond126 = trunc i64 %and to i1, !dbg !124
  br i1 %cond126, label %then127, label %else128, !dbg !124

then127:                                          ; preds = %and.merge
  %a.ptr130 = inttoptr i64 %call105 to ptr, !dbg !131
  %a.ptr131 = inttoptr i64 %call81 to ptr, !dbg !131
  %call132 = call ptr @vela_str_concat3(ptr %a.ptr130, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr %a.ptr131), !dbg !131
  %r.nat = ptrtoint ptr %call132 to i64, !dbg !131
  %ctor_name = alloca i64, align 8, !dbg !131
  store i64 %r.nat, ptr %ctor_name, align 8, !dbg !131
    #dbg_declare(ptr %ctor_name, !14, !DIExpression(), !132)
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !133
  %call134 = call i64 @get_or_declare_fn(i64 %ctx133, i64 %r.nat, i64 %call118), !dbg !133
  %ctor_fn = alloca i64, align 8, !dbg !133
  store i64 %call134, ptr %ctor_fn, align 8, !dbg !133
    #dbg_declare(ptr %ctor_fn, !15, !DIExpression(), !134)
  %eq = icmp eq i64 %call118, 0, !dbg !133
  %eq.i64 = zext i1 %eq to i64, !dbg !133
  %cond135 = trunc i64 %eq.i64 to i1, !dbg !133
  br i1 %cond135, label %then136, label %else137, !dbg !133

else128:                                          ; preds = %and.merge
  br label %merge129, !dbg !135

merge129:                                         ; preds = %else128
  %eq187 = icmp eq i64 %call118, 0, !dbg !135
  %eq.i64188 = zext i1 %eq187 to i64, !dbg !135
  %cond189 = trunc i64 %eq.i64188 to i1, !dbg !135
  br i1 %cond189, label %then190, label %else191, !dbg !135

then136:                                          ; preds = %then127
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !136
  %xm.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !136
  %fget141 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr140), !dbg !136
  %call142 = call i64 @LLVMFunctionType(i64 %fget141, i64 0, i64 0, i64 0), !dbg !136
  %ctor_ty = alloca i64, align 8, !dbg !136
  store i64 %call142, ptr %ctor_ty, align 8, !dbg !136
    #dbg_declare(ptr %ctor_ty, !16, !DIExpression(), !137)
  %no_args = alloca i64, align 8, !dbg !138
  %call143 = call i64 @List.new(), !dbg !138
  store i64 %call143, ptr %no_args, align 8, !dbg !138
    #dbg_declare(ptr %no_args, !17, !DIExpression(), !139)
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !140
  %xm.ptr145 = inttoptr i64 %ctx144 to ptr, !dbg !140
  %fget146 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr145), !dbg !140
  %no_args147 = load i64, ptr %no_args, align 8, !dbg !140
  %call148 = call i64 @vela_build_call(i64 %fget146, i64 %call142, i64 %call134, i64 %no_args147, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !140
  %ep = alloca i64, align 8, !dbg !140
  store i64 %call148, ptr %ep, align 8, !dbg !140
    #dbg_declare(ptr %ep, !18, !DIExpression(), !141)
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !142
  %xm.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !142
  %fget151 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr150), !dbg !142
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !142
  %a.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !142
  %call154 = call i64 @codegen_target_ty_size(ptr %a.ptr153), !dbg !142
  %call155 = call i64 @LLVMBuildPtrToInt(i64 %fget151, i64 %call148, i64 %call154, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !142
  ret i64 %call155, !dbg !142

else137:                                          ; preds = %then127
  br label %merge138, !dbg !142

merge138:                                         ; preds = %else137
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !143
  %idx = call i64 @List.__index(i64 %fget117, i64 0), !dbg !143
  %call157 = call i64 @codegen_expr(i64 %ctx156, i64 %idx), !dbg !143
  %payload158 = alloca i64, align 8, !dbg !143
  store i64 %call157, ptr %payload158, align 8, !dbg !143
    #dbg_declare(ptr %payload158, !19, !DIExpression(), !144)
  %ctor_args = alloca i64, align 8, !dbg !145
  %call159 = call i64 @List.new(), !dbg !145
  store i64 %call159, ptr %ctor_args, align 8, !dbg !145
    #dbg_declare(ptr %ctor_args, !20, !DIExpression(), !146)
  %ctor_args160 = load i64, ptr %ctor_args, align 8, !dbg !145
  %call161 = call i64 @List.push(i64 %ctor_args160, i64 %call157), !dbg !145
  %param_types = alloca i64, align 8, !dbg !147
  %call162 = call i64 @List.new(), !dbg !147
  store i64 %call162, ptr %param_types, align 8, !dbg !147
    #dbg_declare(ptr %param_types, !21, !DIExpression(), !148)
  %param_types163 = load i64, ptr %param_types, align 8, !dbg !147
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !147
  %a.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !147
  %call166 = call i64 @codegen_target_ty_size(ptr %a.ptr165), !dbg !147
  %call167 = call i64 @List.push(i64 %param_types163, i64 %call166), !dbg !147
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !149
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !149
  %fget170 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr169), !dbg !149
  %param_types171 = load i64, ptr %param_types, align 8, !dbg !149
  %call172 = call i64 @vela_make_fn_type_typed(i64 %fget170, i64 %param_types171, i64 0), !dbg !149
  %ctor_ty173 = alloca i64, align 8, !dbg !149
  store i64 %call172, ptr %ctor_ty173, align 8, !dbg !149
    #dbg_declare(ptr %ctor_ty173, !22, !DIExpression(), !150)
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !151
  %xm.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !151
  %fget176 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr175), !dbg !151
  %ctor_args177 = load i64, ptr %ctor_args, align 8, !dbg !151
  %call178 = call i64 @vela_build_call(i64 %fget176, i64 %call172, i64 %call134, i64 %ctor_args177, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !151
  %ep179 = alloca i64, align 8, !dbg !151
  store i64 %call178, ptr %ep179, align 8, !dbg !151
    #dbg_declare(ptr %ep179, !23, !DIExpression(), !152)
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !135
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !135
  %fget182 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr181), !dbg !135
  %ctx183 = load i64, ptr %ctx, align 8, !dbg !135
  %a.ptr184 = inttoptr i64 %ctx183 to ptr, !dbg !135
  %call185 = call i64 @codegen_target_ty_size(ptr %a.ptr184), !dbg !135
  %call186 = call i64 @LLVMBuildPtrToInt(i64 %fget182, i64 %call178, i64 %call185, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !135
  ret i64 %call186, !dbg !135

then190:                                          ; preds = %merge129
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !153
  %a.ptr194 = inttoptr i64 %ctx193 to ptr, !dbg !153
  %call195 = call i64 @codegen_target_ty_size(ptr %a.ptr194), !dbg !153
  %call196 = call i64 @LLVMConstInt(i64 %call195, i64 %call107, i64 0), !dbg !153
  ret i64 %call196, !dbg !153

else191:                                          ; preds = %merge129
  br label %merge192, !dbg !153

merge192:                                         ; preds = %else191
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !154
  %idx198 = call i64 @List.__index(i64 %fget117, i64 0), !dbg !154
  %call199 = call i64 @codegen_expr(i64 %ctx197, i64 %idx198), !dbg !154
  %payload200 = alloca i64, align 8, !dbg !154
  store i64 %call199, ptr %payload200, align 8, !dbg !154
    #dbg_declare(ptr %payload200, !24, !DIExpression(), !155)
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !156
  %a.ptr202 = inttoptr i64 %ctx201 to ptr, !dbg !156
  %call203 = call i64 @codegen_target_ty_size(ptr %a.ptr202), !dbg !156
  %call204 = call i64 @LLVMConstInt(i64 %call203, i64 %call107, i64 0), !dbg !156
  %tag_val = alloca i64, align 8, !dbg !156
  store i64 %call204, ptr %tag_val, align 8, !dbg !156
    #dbg_declare(ptr %tag_val, !25, !DIExpression(), !157)
  %ctx205 = load i64, ptr %ctx, align 8, !dbg !158
  %a.ptr206 = inttoptr i64 %ctx205 to ptr, !dbg !158
  %call207 = call i64 @codegen_target_ty_size(ptr %a.ptr206), !dbg !158
  %call208 = call i64 @LLVMConstInt(i64 %call207, i64 8, i64 0), !dbg !158
  %eight = alloca i64, align 8, !dbg !158
  store i64 %call208, ptr %eight, align 8, !dbg !158
    #dbg_declare(ptr %eight, !26, !DIExpression(), !159)
  %ctx209 = load i64, ptr %ctx, align 8, !dbg !160
  %xm.ptr210 = inttoptr i64 %ctx209 to ptr, !dbg !160
  %fget211 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr210), !dbg !160
  %call212 = call i64 @LLVMBuildShl(i64 %fget211, i64 %call199, i64 %call208, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !160
  %shifted = alloca i64, align 8, !dbg !160
  store i64 %call212, ptr %shifted, align 8, !dbg !160
    #dbg_declare(ptr %shifted, !27, !DIExpression(), !161)
  %ctx213 = load i64, ptr %ctx, align 8, !dbg !126
  %xm.ptr214 = inttoptr i64 %ctx213 to ptr, !dbg !126
  %fget215 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr214), !dbg !126
  %call216 = call i64 @LLVMBuildOr(i64 %fget215, i64 %call212, i64 %call204, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !126
  ret i64 %call216, !dbg !126

then229:                                          ; preds = %merge114
  %call232 = call i64 @LLVMCountParams(i64 %call225), !dbg !162
  %q_params = alloca i64, align 8, !dbg !162
  store i64 %call232, ptr %q_params, align 8, !dbg !162
    #dbg_declare(ptr %q_params, !30, !DIExpression(), !163)
  %e233 = load i64, ptr %e, align 8, !dbg !164
  %xm.ptr234 = inttoptr i64 %e233 to ptr, !dbg !164
  %fget235 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr234), !dbg !164
  %call236 = call i64 @List.len(i64 %fget235), !dbg !164
  %q_args = alloca i64, align 8, !dbg !164
  store i64 %call236, ptr %q_args, align 8, !dbg !164
    #dbg_declare(ptr %q_args, !31, !DIExpression(), !165)
  %eq237 = icmp eq i64 %call232, 0, !dbg !164
  %eq.i64238 = zext i1 %eq237 to i64, !dbg !164
  %and.l239 = trunc i64 %eq.i64238 to i1, !dbg !164
  br i1 %and.l239, label %and.rhs240, label %and.merge241, !dbg !164

else230:                                          ; preds = %merge114
  br label %merge231, !dbg !166

merge231:                                         ; preds = %else230
  %call426 = call i64 @__expr_str_eq(i64 %call105, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !166
  %cond427 = trunc i64 %call426 to i1, !dbg !166
  br i1 %cond427, label %then428, label %else429, !dbg !166

and.rhs240:                                       ; preds = %then229
  %gt = icmp sgt i64 %call236, 0, !dbg !164
  %gt.i64 = zext i1 %gt to i64, !dbg !164
  %and.r242 = trunc i64 %gt.i64 to i1, !dbg !164
  br label %and.merge241, !dbg !164

and.merge241:                                     ; preds = %and.rhs240, %then229
  %and243 = phi i64 [ 0, %then229 ], [ %gt.i64, %and.rhs240 ], !dbg !164
  %cond244 = trunc i64 %and243 to i1, !dbg !164
  br i1 %cond244, label %then245, label %else246, !dbg !164

then245:                                          ; preds = %and.merge241
  %a.ptr248 = inttoptr i64 %call81 to ptr, !dbg !167
  %call249 = call i64 @byte_at(ptr %a.ptr248, i64 0), !dbg !167
  %first_ch = alloca i64, align 8, !dbg !167
  store i64 %call249, ptr %first_ch, align 8, !dbg !167
    #dbg_declare(ptr %first_ch, !32, !DIExpression(), !168)
  %ge = icmp sge i64 %call249, 65, !dbg !167
  %ge.i64 = zext i1 %ge to i64, !dbg !167
  %and.l250 = trunc i64 %ge.i64 to i1, !dbg !167
  br i1 %and.l250, label %and.rhs251, label %and.merge252, !dbg !167

else246:                                          ; preds = %and.merge241
  br label %merge247, !dbg !169

merge247:                                         ; preds = %else246, %merge258
  %ifval344 = phi i64 [ 0, %merge258 ], [ 0, %else246 ], !dbg !169
  %call345 = call i64 @abi_is_typed(), !dbg !169
  %ne346 = icmp ne i64 %call345, 0, !dbg !169
  %ne.i64347 = zext i1 %ne346 to i64, !dbg !169
  %and.l348 = trunc i64 %ne.i64347 to i1, !dbg !169
  br i1 %and.l348, label %and.rhs349, label %and.merge350, !dbg !169

and.rhs251:                                       ; preds = %then245
  %le = icmp sle i64 %call249, 90, !dbg !167
  %le.i64 = zext i1 %le to i64, !dbg !167
  %and.r253 = trunc i64 %le.i64 to i1, !dbg !167
  br label %and.merge252, !dbg !167

and.merge252:                                     ; preds = %and.rhs251, %then245
  %and254 = phi i64 [ 0, %then245 ], [ %le.i64, %and.rhs251 ], !dbg !167
  %cond255 = trunc i64 %and254 to i1, !dbg !167
  br i1 %cond255, label %then256, label %else257, !dbg !167

then256:                                          ; preds = %and.merge252
  %call259 = call i64 @abi_is_typed(), !dbg !167
  %ne260 = icmp ne i64 %call259, 0, !dbg !167
  %ne.i64261 = zext i1 %ne260 to i64, !dbg !167
  %and.l262 = trunc i64 %ne.i64261 to i1, !dbg !167
  br i1 %and.l262, label %and.rhs263, label %and.merge264, !dbg !167

else257:                                          ; preds = %and.merge252
  br label %merge258, !dbg !169

merge258:                                         ; preds = %else257
  br label %merge247, !dbg !169

and.rhs263:                                       ; preds = %then256
  %ctx265 = load i64, ptr %ctx, align 8, !dbg !167
  %call266 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx265, i64 %call105), !dbg !167
  %and.r267 = trunc i64 %call266 to i1, !dbg !167
  br label %and.merge264, !dbg !167

and.merge264:                                     ; preds = %and.rhs263, %then256
  %and268 = phi i64 [ 0, %then256 ], [ %call266, %and.rhs263 ], !dbg !167
  %cond269 = trunc i64 %and268 to i1, !dbg !167
  br i1 %cond269, label %then270, label %else271, !dbg !167

then270:                                          ; preds = %and.merge264
  %ctx273 = load i64, ptr %ctx, align 8, !dbg !170
  %e274 = load i64, ptr %e, align 8, !dbg !170
  %xm.ptr275 = inttoptr i64 %e274 to ptr, !dbg !170
  %fget276 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr275), !dbg !170
  %idx277 = call i64 @List.__index(i64 %fget276, i64 0), !dbg !170
  %call278 = call i64 @codegen_expr(i64 %ctx273, i64 %idx277), !dbg !170
  %payload279 = alloca i64, align 8, !dbg !170
  store i64 %call278, ptr %payload279, align 8, !dbg !170
    #dbg_declare(ptr %payload279, !33, !DIExpression(), !171)
  %ctor_args280 = alloca i64, align 8, !dbg !172
  %call281 = call i64 @List.new(), !dbg !172
  store i64 %call281, ptr %ctor_args280, align 8, !dbg !172
    #dbg_declare(ptr %ctor_args280, !34, !DIExpression(), !173)
  %ctor_args282 = load i64, ptr %ctor_args280, align 8, !dbg !172
  %call283 = call i64 @List.push(i64 %ctor_args282, i64 %call278), !dbg !172
  %param_types284 = alloca i64, align 8, !dbg !174
  %call285 = call i64 @List.new(), !dbg !174
  store i64 %call285, ptr %param_types284, align 8, !dbg !174
    #dbg_declare(ptr %param_types284, !35, !DIExpression(), !175)
  %param_types286 = load i64, ptr %param_types284, align 8, !dbg !174
  %ctx287 = load i64, ptr %ctx, align 8, !dbg !174
  %a.ptr288 = inttoptr i64 %ctx287 to ptr, !dbg !174
  %call289 = call i64 @codegen_target_ty_size(ptr %a.ptr288), !dbg !174
  %call290 = call i64 @List.push(i64 %param_types286, i64 %call289), !dbg !174
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr292 = inttoptr i64 %ctx291 to ptr, !dbg !176
  %fget293 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr292), !dbg !176
  %param_types294 = load i64, ptr %param_types284, align 8, !dbg !176
  %call295 = call i64 @vela_make_fn_type_typed(i64 %fget293, i64 %param_types294, i64 0), !dbg !176
  %ctor_ty296 = alloca i64, align 8, !dbg !176
  store i64 %call295, ptr %ctor_ty296, align 8, !dbg !176
    #dbg_declare(ptr %ctor_ty296, !36, !DIExpression(), !177)
  %ctx297 = load i64, ptr %ctx, align 8, !dbg !178
  %xm.ptr298 = inttoptr i64 %ctx297 to ptr, !dbg !178
  %fget299 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr298), !dbg !178
  %ctor_args300 = load i64, ptr %ctor_args280, align 8, !dbg !178
  %call301 = call i64 @vela_build_call(i64 %fget299, i64 %call295, i64 %call225, i64 %ctor_args300, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !178
  %ep302 = alloca i64, align 8, !dbg !178
  store i64 %call301, ptr %ep302, align 8, !dbg !178
    #dbg_declare(ptr %ep302, !37, !DIExpression(), !179)
  %ctx303 = load i64, ptr %ctx, align 8, !dbg !180
  %xm.ptr304 = inttoptr i64 %ctx303 to ptr, !dbg !180
  %fget305 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr304), !dbg !180
  %ctx306 = load i64, ptr %ctx, align 8, !dbg !180
  %a.ptr307 = inttoptr i64 %ctx306 to ptr, !dbg !180
  %call308 = call i64 @codegen_target_ty_size(ptr %a.ptr307), !dbg !180
  %call309 = call i64 @LLVMBuildPtrToInt(i64 %fget305, i64 %call301, i64 %call308, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !180
  ret i64 %call309, !dbg !180

else271:                                          ; preds = %and.merge264
  br label %merge272, !dbg !180

merge272:                                         ; preds = %else271
  %ctx310 = load i64, ptr %ctx, align 8, !dbg !181
  %a.ptr311 = inttoptr i64 %ctx310 to ptr, !dbg !181
  %call312 = call i64 @codegen_target_ty_size(ptr %a.ptr311), !dbg !181
  %call313 = call i64 @LLVMFunctionType(i64 %call312, i64 0, i64 0, i64 0), !dbg !181
  %ctor_ty314 = alloca i64, align 8, !dbg !181
  store i64 %call313, ptr %ctor_ty314, align 8, !dbg !181
    #dbg_declare(ptr %ctor_ty314, !38, !DIExpression(), !182)
  %no_args315 = alloca i64, align 8, !dbg !183
  %call316 = call i64 @List.new(), !dbg !183
  store i64 %call316, ptr %no_args315, align 8, !dbg !183
    #dbg_declare(ptr %no_args315, !39, !DIExpression(), !184)
  %ctx317 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr318 = inttoptr i64 %ctx317 to ptr, !dbg !185
  %fget319 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr318), !dbg !185
  %no_args320 = load i64, ptr %no_args315, align 8, !dbg !185
  %call321 = call i64 @vela_build_call(i64 %fget319, i64 %call313, i64 %call225, i64 %no_args320, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !185
  %tag_val322 = alloca i64, align 8, !dbg !185
  store i64 %call321, ptr %tag_val322, align 8, !dbg !185
    #dbg_declare(ptr %tag_val322, !40, !DIExpression(), !186)
  %ctx323 = load i64, ptr %ctx, align 8, !dbg !187
  %e324 = load i64, ptr %e, align 8, !dbg !187
  %xm.ptr325 = inttoptr i64 %e324 to ptr, !dbg !187
  %fget326 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr325), !dbg !187
  %idx327 = call i64 @List.__index(i64 %fget326, i64 0), !dbg !187
  %call328 = call i64 @codegen_expr(i64 %ctx323, i64 %idx327), !dbg !187
  %payload329 = alloca i64, align 8, !dbg !187
  store i64 %call328, ptr %payload329, align 8, !dbg !187
    #dbg_declare(ptr %payload329, !41, !DIExpression(), !188)
  %ctx330 = load i64, ptr %ctx, align 8, !dbg !189
  %a.ptr331 = inttoptr i64 %ctx330 to ptr, !dbg !189
  %call332 = call i64 @codegen_target_ty_size(ptr %a.ptr331), !dbg !189
  %call333 = call i64 @LLVMConstInt(i64 %call332, i64 8, i64 0), !dbg !189
  %eight334 = alloca i64, align 8, !dbg !189
  store i64 %call333, ptr %eight334, align 8, !dbg !189
    #dbg_declare(ptr %eight334, !42, !DIExpression(), !190)
  %ctx335 = load i64, ptr %ctx, align 8, !dbg !191
  %xm.ptr336 = inttoptr i64 %ctx335 to ptr, !dbg !191
  %fget337 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr336), !dbg !191
  %call338 = call i64 @LLVMBuildShl(i64 %fget337, i64 %call328, i64 %call333, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !191
  %shifted339 = alloca i64, align 8, !dbg !191
  store i64 %call338, ptr %shifted339, align 8, !dbg !191
    #dbg_declare(ptr %shifted339, !43, !DIExpression(), !192)
  %ctx340 = load i64, ptr %ctx, align 8, !dbg !169
  %xm.ptr341 = inttoptr i64 %ctx340 to ptr, !dbg !169
  %fget342 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr341), !dbg !169
  %call343 = call i64 @LLVMBuildOr(i64 %fget342, i64 %call338, i64 %call321, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !169
  ret i64 %call343, !dbg !169

and.rhs349:                                       ; preds = %merge247
  %eq351 = icmp eq i64 %call232, 1, !dbg !169
  %eq.i64352 = zext i1 %eq351 to i64, !dbg !169
  %and.r353 = trunc i64 %eq.i64352 to i1, !dbg !169
  br label %and.merge350, !dbg !169

and.merge350:                                     ; preds = %and.rhs349, %merge247
  %and354 = phi i64 [ 0, %merge247 ], [ %eq.i64352, %and.rhs349 ], !dbg !169
  %and.l355 = trunc i64 %and354 to i1, !dbg !169
  br i1 %and.l355, label %and.rhs356, label %and.merge357, !dbg !169

and.rhs356:                                       ; preds = %and.merge350
  %gt358 = icmp sgt i64 %call236, 0, !dbg !169
  %gt.i64359 = zext i1 %gt358 to i64, !dbg !169
  %and.r360 = trunc i64 %gt.i64359 to i1, !dbg !169
  br label %and.merge357, !dbg !169

and.merge357:                                     ; preds = %and.rhs356, %and.merge350
  %and361 = phi i64 [ 0, %and.merge350 ], [ %gt.i64359, %and.rhs356 ], !dbg !169
  %cond362 = trunc i64 %and361 to i1, !dbg !169
  br i1 %cond362, label %then363, label %else364, !dbg !169

then363:                                          ; preds = %and.merge357
  %a.ptr366 = inttoptr i64 %call81 to ptr, !dbg !193
  %call367 = call i64 @byte_at(ptr %a.ptr366, i64 0), !dbg !193
  %first_ch368 = alloca i64, align 8, !dbg !193
  store i64 %call367, ptr %first_ch368, align 8, !dbg !193
    #dbg_declare(ptr %first_ch368, !44, !DIExpression(), !194)
  %ge369 = icmp sge i64 %call367, 65, !dbg !193
  %ge.i64370 = zext i1 %ge369 to i64, !dbg !193
  %and.l371 = trunc i64 %ge.i64370 to i1, !dbg !193
  br i1 %and.l371, label %and.rhs372, label %and.merge373, !dbg !193

else364:                                          ; preds = %and.merge357
  br label %merge365, !dbg !195

merge365:                                         ; preds = %else364, %merge381
  %ifval419 = phi i64 [ 0, %merge381 ], [ 0, %else364 ], !dbg !195
  %ctx420 = load i64, ptr %ctx, align 8, !dbg !166
  %e421 = load i64, ptr %e, align 8, !dbg !166
  %a.ptr422 = inttoptr i64 %ctx420 to ptr, !dbg !166
  %a.ptr423 = inttoptr i64 %r.nat220 to ptr, !dbg !166
  %a.ptr424 = inttoptr i64 %e421 to ptr, !dbg !166
  %call425 = call i64 @codegen_call_with_fn(ptr %a.ptr422, i64 %call225, ptr %a.ptr423, ptr %a.ptr424), !dbg !166
  ret i64 %call425, !dbg !166

and.rhs372:                                       ; preds = %then363
  %le374 = icmp sle i64 %call367, 90, !dbg !193
  %le.i64375 = zext i1 %le374 to i64, !dbg !193
  %and.r376 = trunc i64 %le.i64375 to i1, !dbg !193
  br label %and.merge373, !dbg !193

and.merge373:                                     ; preds = %and.rhs372, %then363
  %and377 = phi i64 [ 0, %then363 ], [ %le.i64375, %and.rhs372 ], !dbg !193
  %cond378 = trunc i64 %and377 to i1, !dbg !193
  br i1 %cond378, label %then379, label %else380, !dbg !193

then379:                                          ; preds = %and.merge373
  %ctx382 = load i64, ptr %ctx, align 8, !dbg !196
  %e383 = load i64, ptr %e, align 8, !dbg !196
  %xm.ptr384 = inttoptr i64 %e383 to ptr, !dbg !196
  %fget385 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr384), !dbg !196
  %idx386 = call i64 @List.__index(i64 %fget385, i64 0), !dbg !196
  %call387 = call i64 @codegen_expr(i64 %ctx382, i64 %idx386), !dbg !196
  %payload388 = alloca i64, align 8, !dbg !196
  store i64 %call387, ptr %payload388, align 8, !dbg !196
    #dbg_declare(ptr %payload388, !45, !DIExpression(), !197)
  %ctor_args389 = alloca i64, align 8, !dbg !198
  %call390 = call i64 @List.new(), !dbg !198
  store i64 %call390, ptr %ctor_args389, align 8, !dbg !198
    #dbg_declare(ptr %ctor_args389, !46, !DIExpression(), !199)
  %ctor_args391 = load i64, ptr %ctor_args389, align 8, !dbg !198
  %call392 = call i64 @List.push(i64 %ctor_args391, i64 %call387), !dbg !198
  %param_types393 = alloca i64, align 8, !dbg !200
  %call394 = call i64 @List.new(), !dbg !200
  store i64 %call394, ptr %param_types393, align 8, !dbg !200
    #dbg_declare(ptr %param_types393, !47, !DIExpression(), !201)
  %param_types395 = load i64, ptr %param_types393, align 8, !dbg !200
  %ctx396 = load i64, ptr %ctx, align 8, !dbg !200
  %a.ptr397 = inttoptr i64 %ctx396 to ptr, !dbg !200
  %call398 = call i64 @codegen_target_ty_size(ptr %a.ptr397), !dbg !200
  %call399 = call i64 @List.push(i64 %param_types395, i64 %call398), !dbg !200
  %ctx400 = load i64, ptr %ctx, align 8, !dbg !202
  %xm.ptr401 = inttoptr i64 %ctx400 to ptr, !dbg !202
  %fget402 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr401), !dbg !202
  %param_types403 = load i64, ptr %param_types393, align 8, !dbg !202
  %call404 = call i64 @vela_make_fn_type_typed(i64 %fget402, i64 %param_types403, i64 0), !dbg !202
  %ctor_ty405 = alloca i64, align 8, !dbg !202
  store i64 %call404, ptr %ctor_ty405, align 8, !dbg !202
    #dbg_declare(ptr %ctor_ty405, !48, !DIExpression(), !203)
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !204
  %xm.ptr407 = inttoptr i64 %ctx406 to ptr, !dbg !204
  %fget408 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr407), !dbg !204
  %ctor_args409 = load i64, ptr %ctor_args389, align 8, !dbg !204
  %call410 = call i64 @vela_build_call(i64 %fget408, i64 %call404, i64 %call225, i64 %ctor_args409, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !204
  %ep411 = alloca i64, align 8, !dbg !204
  store i64 %call410, ptr %ep411, align 8, !dbg !204
    #dbg_declare(ptr %ep411, !49, !DIExpression(), !205)
  %ctx412 = load i64, ptr %ctx, align 8, !dbg !195
  %xm.ptr413 = inttoptr i64 %ctx412 to ptr, !dbg !195
  %fget414 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr413), !dbg !195
  %ctx415 = load i64, ptr %ctx, align 8, !dbg !195
  %a.ptr416 = inttoptr i64 %ctx415 to ptr, !dbg !195
  %call417 = call i64 @codegen_target_ty_size(ptr %a.ptr416), !dbg !195
  %call418 = call i64 @LLVMBuildPtrToInt(i64 %fget414, i64 %call410, i64 %call417, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !195
  ret i64 %call418, !dbg !195

else380:                                          ; preds = %and.merge373
  br label %merge381, !dbg !195

merge381:                                         ; preds = %else380
  br label %merge365, !dbg !195

then428:                                          ; preds = %merge231
  %ctx431 = load i64, ptr %ctx, align 8, !dbg !206
  %e432 = load i64, ptr %e, align 8, !dbg !206
  %xm.ptr433 = inttoptr i64 %e432 to ptr, !dbg !206
  %fget434 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr433), !dbg !206
  %call435 = call i64 @List.len(i64 %fget434), !dbg !206
  %call436 = call i64 @get_or_declare_fn(i64 %ctx431, i64 %call81, i64 %call435), !dbg !206
  %sfn = alloca i64, align 8, !dbg !206
  store i64 %call436, ptr %sfn, align 8, !dbg !206
    #dbg_declare(ptr %sfn, !50, !DIExpression(), !207)
  %ctx437 = load i64, ptr %ctx, align 8, !dbg !208
  %e438 = load i64, ptr %e, align 8, !dbg !208
  %a.ptr439 = inttoptr i64 %ctx437 to ptr, !dbg !208
  %a.ptr440 = inttoptr i64 %call81 to ptr, !dbg !208
  %a.ptr441 = inttoptr i64 %e438 to ptr, !dbg !208
  %call442 = call i64 @codegen_call_with_fn(ptr %a.ptr439, i64 %call436, ptr %a.ptr440, ptr %a.ptr441), !dbg !208
  ret i64 %call442, !dbg !208

else429:                                          ; preds = %merge231
  br label %merge430, !dbg !208

merge430:                                         ; preds = %else429
  %ctx443 = load i64, ptr %ctx, align 8, !dbg !209
  %call444 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx443, i64 %call105), !dbg !209
  %sym_type = alloca i64, align 8, !dbg !209
  store i64 %call444, ptr %sym_type, align 8, !dbg !209
    #dbg_declare(ptr %sym_type, !51, !DIExpression(), !210)
  %call445 = call i64 @__expr_str_eq(i64 %call444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !209
  %not.cmp = icmp eq i64 %call445, 0, !dbg !209
  %not = zext i1 %not.cmp to i64, !dbg !209
  %cond446 = trunc i64 %not to i1, !dbg !209
  br i1 %cond446, label %then447, label %else448, !dbg !209

then447:                                          ; preds = %merge430
  %call450 = call i64 @__expr_str_eq(i64 %call444, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !209
  %cond451 = trunc i64 %call450 to i1, !dbg !209
  br i1 %cond451, label %then452, label %else453, !dbg !209

else448:                                          ; preds = %merge430
  br label %merge449, !dbg !211

merge449:                                         ; preds = %else448
  %a.ptr504 = inttoptr i64 %call105 to ptr, !dbg !212
  %call505 = call i64 @byte_at(ptr %a.ptr504, i64 0), !dbg !212
  %id_first = alloca i64, align 8, !dbg !212
  store i64 %call505, ptr %id_first, align 8, !dbg !212
    #dbg_declare(ptr %id_first, !56, !DIExpression(), !213)
  %lt = icmp slt i64 %call505, 65, !dbg !212
  %lt.i64 = zext i1 %lt to i64, !dbg !212
  %or.l = trunc i64 %lt.i64 to i1, !dbg !212
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !212

then452:                                          ; preds = %then447
  %ctx455 = load i64, ptr %ctx, align 8, !dbg !214
  %e456 = load i64, ptr %e, align 8, !dbg !214
  %xm.ptr457 = inttoptr i64 %e456 to ptr, !dbg !214
  %fget458 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr457), !dbg !214
  %call459 = call i64 @List.len(i64 %fget458), !dbg !214
  %add = add i64 %call459, 1, !dbg !214
  %call460 = call i64 @get_or_declare_fn(i64 %ctx455, i64 %call81, i64 %add), !dbg !214
  %smfn = alloca i64, align 8, !dbg !214
  store i64 %call460, ptr %smfn, align 8, !dbg !214
    #dbg_declare(ptr %smfn, !52, !DIExpression(), !215)
  %ctx461 = load i64, ptr %ctx, align 8, !dbg !216
  %e462 = load i64, ptr %e, align 8, !dbg !216
  %a.ptr463 = inttoptr i64 %ctx461 to ptr, !dbg !216
  %a.ptr464 = inttoptr i64 %call81 to ptr, !dbg !216
  %a.ptr465 = inttoptr i64 %payload104 to ptr, !dbg !216
  %a.ptr466 = inttoptr i64 %e462 to ptr, !dbg !216
  %call467 = call i64 @codegen_method_call(ptr %a.ptr463, i64 %call460, ptr %a.ptr464, ptr %a.ptr465, ptr %a.ptr466), !dbg !216
  ret i64 %call467, !dbg !216

else453:                                          ; preds = %then447
  br label %merge454, !dbg !216

merge454:                                         ; preds = %else453
  %a.ptr468 = inttoptr i64 %call444 to ptr, !dbg !217
  %a.ptr469 = inttoptr i64 %call81 to ptr, !dbg !217
  %call470 = call ptr @vela_str_concat3(ptr %a.ptr468, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), ptr %a.ptr469), !dbg !217
  %r.nat471 = ptrtoint ptr %call470 to i64, !dbg !217
  %method_name = alloca i64, align 8, !dbg !217
  store i64 %r.nat471, ptr %method_name, align 8, !dbg !217
    #dbg_declare(ptr %method_name, !53, !DIExpression(), !218)
  %ctx472 = load i64, ptr %ctx, align 8, !dbg !219
  %xm.ptr473 = inttoptr i64 %ctx472 to ptr, !dbg !219
  %fget474 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr473), !dbg !219
  %a.ptr475 = inttoptr i64 %r.nat471 to ptr, !dbg !219
  %call476 = call i64 @LLVMGetNamedFunction(i64 %fget474, ptr %a.ptr475), !dbg !219
  %mfn = alloca i64, align 8, !dbg !219
  store i64 %call476, ptr %mfn, align 8, !dbg !219
    #dbg_declare(ptr %mfn, !54, !DIExpression(), !220)
  %ne477 = icmp ne i64 %call476, 0, !dbg !219
  %ne.i64478 = zext i1 %ne477 to i64, !dbg !219
  %cond479 = trunc i64 %ne.i64478 to i1, !dbg !219
  br i1 %cond479, label %then480, label %else481, !dbg !219

then480:                                          ; preds = %merge454
  %ctx483 = load i64, ptr %ctx, align 8, !dbg !221
  %e484 = load i64, ptr %e, align 8, !dbg !221
  %a.ptr485 = inttoptr i64 %ctx483 to ptr, !dbg !221
  %a.ptr486 = inttoptr i64 %r.nat471 to ptr, !dbg !221
  %a.ptr487 = inttoptr i64 %payload104 to ptr, !dbg !221
  %a.ptr488 = inttoptr i64 %e484 to ptr, !dbg !221
  %call489 = call i64 @codegen_method_call(ptr %a.ptr485, i64 %call476, ptr %a.ptr486, ptr %a.ptr487, ptr %a.ptr488), !dbg !221
  ret i64 %call489, !dbg !221

else481:                                          ; preds = %merge454
  br label %merge482, !dbg !221

merge482:                                         ; preds = %else481
  %ctx490 = load i64, ptr %ctx, align 8, !dbg !222
  %e491 = load i64, ptr %e, align 8, !dbg !222
  %xm.ptr492 = inttoptr i64 %e491 to ptr, !dbg !222
  %fget493 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr492), !dbg !222
  %call494 = call i64 @List.len(i64 %fget493), !dbg !222
  %add495 = add i64 %call494, 1, !dbg !222
  %call496 = call i64 @auto_declare_fn(i64 %ctx490, i64 %r.nat471, i64 %add495), !dbg !222
  %amfn = alloca i64, align 8, !dbg !222
  store i64 %call496, ptr %amfn, align 8, !dbg !222
    #dbg_declare(ptr %amfn, !55, !DIExpression(), !223)
  %ctx497 = load i64, ptr %ctx, align 8, !dbg !211
  %e498 = load i64, ptr %e, align 8, !dbg !211
  %a.ptr499 = inttoptr i64 %ctx497 to ptr, !dbg !211
  %a.ptr500 = inttoptr i64 %r.nat471 to ptr, !dbg !211
  %a.ptr501 = inttoptr i64 %payload104 to ptr, !dbg !211
  %a.ptr502 = inttoptr i64 %e498 to ptr, !dbg !211
  %call503 = call i64 @codegen_method_call(ptr %a.ptr499, i64 %call496, ptr %a.ptr500, ptr %a.ptr501, ptr %a.ptr502), !dbg !211
  ret i64 %call503, !dbg !211

or.rhs:                                           ; preds = %merge449
  %gt506 = icmp sgt i64 %call505, 90, !dbg !212
  %gt.i64507 = zext i1 %gt506 to i64, !dbg !212
  br label %or.merge, !dbg !212

or.merge:                                         ; preds = %or.rhs, %merge449
  %or = phi i64 [ 1, %merge449 ], [ %gt.i64507, %or.rhs ], !dbg !212
  %cond508 = trunc i64 %or to i1, !dbg !212
  br i1 %cond508, label %then509, label %else510, !dbg !212

then509:                                          ; preds = %or.merge
  %ctx512 = load i64, ptr %ctx, align 8, !dbg !224
  %e513 = load i64, ptr %e, align 8, !dbg !224
  %xm.ptr514 = inttoptr i64 %e513 to ptr, !dbg !224
  %fget515 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr514), !dbg !224
  %call516 = call i64 @List.len(i64 %fget515), !dbg !224
  %call517 = call i64 @guess_receiver_type(i64 %ctx512, i64 %call81, i64 %call516), !dbg !224
  %guessed = alloca i64, align 8, !dbg !224
  store i64 %call517, ptr %guessed, align 8, !dbg !224
    #dbg_declare(ptr %guessed, !57, !DIExpression(), !225)
  %call518 = call i64 @__expr_str_eq(i64 %call517, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !224
  %not.cmp519 = icmp eq i64 %call518, 0, !dbg !224
  %not520 = zext i1 %not.cmp519 to i64, !dbg !224
  %cond521 = trunc i64 %not520 to i1, !dbg !224
  br i1 %cond521, label %then522, label %else523, !dbg !224

else510:                                          ; preds = %or.merge
  br label %merge511, !dbg !226

merge511:                                         ; preds = %else510, %merge524
  %ifval543 = phi i64 [ 0, %merge524 ], [ 0, %else510 ], !dbg !226
  %e544 = load i64, ptr %e, align 8, !dbg !227
  %xm.ptr545 = inttoptr i64 %e544 to ptr, !dbg !227
  %fget546 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr545), !dbg !227
  %call547 = call i64 @List.len(i64 %fget546), !dbg !227
  %q_args548 = alloca i64, align 8, !dbg !227
  store i64 %call547, ptr %q_args548, align 8, !dbg !227
    #dbg_declare(ptr %q_args548, !60, !DIExpression(), !228)
  %gt549 = icmp sgt i64 %call547, 0, !dbg !227
  %gt.i64550 = zext i1 %gt549 to i64, !dbg !227
  %cond551 = trunc i64 %gt.i64550 to i1, !dbg !227
  br i1 %cond551, label %then552, label %else553, !dbg !227

then522:                                          ; preds = %then509
  %a.ptr525 = inttoptr i64 %call517 to ptr, !dbg !229
  %a.ptr526 = inttoptr i64 %call81 to ptr, !dbg !229
  %call527 = call ptr @vela_str_concat3(ptr %a.ptr525, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr526), !dbg !229
  %r.nat528 = ptrtoint ptr %call527 to i64, !dbg !229
  %g_method = alloca i64, align 8, !dbg !229
  store i64 %r.nat528, ptr %g_method, align 8, !dbg !229
    #dbg_declare(ptr %g_method, !58, !DIExpression(), !230)
  %ctx529 = load i64, ptr %ctx, align 8, !dbg !231
  %e530 = load i64, ptr %e, align 8, !dbg !231
  %xm.ptr531 = inttoptr i64 %e530 to ptr, !dbg !231
  %fget532 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr531), !dbg !231
  %call533 = call i64 @List.len(i64 %fget532), !dbg !231
  %add534 = add i64 %call533, 1, !dbg !231
  %call535 = call i64 @resolve_guessed_method(i64 %ctx529, i64 %call517, i64 %call81, i64 %add534), !dbg !231
  %gmfn = alloca i64, align 8, !dbg !231
  store i64 %call535, ptr %gmfn, align 8, !dbg !231
    #dbg_declare(ptr %gmfn, !59, !DIExpression(), !232)
  %ctx536 = load i64, ptr %ctx, align 8, !dbg !226
  %e537 = load i64, ptr %e, align 8, !dbg !226
  %a.ptr538 = inttoptr i64 %ctx536 to ptr, !dbg !226
  %a.ptr539 = inttoptr i64 %r.nat528 to ptr, !dbg !226
  %a.ptr540 = inttoptr i64 %payload104 to ptr, !dbg !226
  %a.ptr541 = inttoptr i64 %e537 to ptr, !dbg !226
  %call542 = call i64 @codegen_method_call(ptr %a.ptr538, i64 %call535, ptr %a.ptr539, ptr %a.ptr540, ptr %a.ptr541), !dbg !226
  ret i64 %call542, !dbg !226

else523:                                          ; preds = %then509
  br label %merge524, !dbg !226

merge524:                                         ; preds = %else523
  br label %merge511, !dbg !226

then552:                                          ; preds = %merge511
  %a.ptr555 = inttoptr i64 %call81 to ptr, !dbg !233
  %call556 = call i64 @byte_at(ptr %a.ptr555, i64 0), !dbg !233
  %first_ch557 = alloca i64, align 8, !dbg !233
  store i64 %call556, ptr %first_ch557, align 8, !dbg !233
    #dbg_declare(ptr %first_ch557, !61, !DIExpression(), !234)
  %ge558 = icmp sge i64 %call556, 65, !dbg !233
  %ge.i64559 = zext i1 %ge558 to i64, !dbg !233
  %and.l560 = trunc i64 %ge.i64559 to i1, !dbg !233
  br i1 %and.l560, label %and.rhs561, label %and.merge562, !dbg !233

else553:                                          ; preds = %merge511
  br label %merge554, !dbg !235

merge554:                                         ; preds = %else553, %merge570
  %ifval670 = phi i64 [ 0, %merge570 ], [ 0, %else553 ], !dbg !235
  %ctx671 = load i64, ptr %ctx, align 8, !dbg !236
  %e672 = load i64, ptr %e, align 8, !dbg !236
  %xm.ptr673 = inttoptr i64 %e672 to ptr, !dbg !236
  %fget674 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr673), !dbg !236
  %call675 = call i64 @List.len(i64 %fget674), !dbg !236
  %call676 = call i64 @auto_declare_fn(i64 %ctx671, i64 %r.nat220, i64 %call675), !dbg !236
  %aqfn = alloca i64, align 8, !dbg !236
  store i64 %call676, ptr %aqfn, align 8, !dbg !236
    #dbg_declare(ptr %aqfn, !75, !DIExpression(), !237)
  %ctx677 = load i64, ptr %ctx, align 8, !dbg !121
  %e678 = load i64, ptr %e, align 8, !dbg !121
  %a.ptr679 = inttoptr i64 %ctx677 to ptr, !dbg !121
  %a.ptr680 = inttoptr i64 %r.nat220 to ptr, !dbg !121
  %a.ptr681 = inttoptr i64 %e678 to ptr, !dbg !121
  %call682 = call i64 @codegen_call_with_fn(ptr %a.ptr679, i64 %call676, ptr %a.ptr680, ptr %a.ptr681), !dbg !121
  ret i64 %call682, !dbg !121

and.rhs561:                                       ; preds = %then552
  %le563 = icmp sle i64 %call556, 90, !dbg !233
  %le.i64564 = zext i1 %le563 to i64, !dbg !233
  %and.r565 = trunc i64 %le.i64564 to i1, !dbg !233
  br label %and.merge562, !dbg !233

and.merge562:                                     ; preds = %and.rhs561, %then552
  %and566 = phi i64 [ 0, %then552 ], [ %le.i64564, %and.rhs561 ], !dbg !233
  %cond567 = trunc i64 %and566 to i1, !dbg !233
  br i1 %cond567, label %then568, label %else569, !dbg !233

then568:                                          ; preds = %and.merge562
  %call571 = call i64 @abi_is_typed(), !dbg !233
  %ne572 = icmp ne i64 %call571, 0, !dbg !233
  %ne.i64573 = zext i1 %ne572 to i64, !dbg !233
  %and.l574 = trunc i64 %ne.i64573 to i1, !dbg !233
  br i1 %and.l574, label %and.rhs575, label %and.merge576, !dbg !233

else569:                                          ; preds = %and.merge562
  br label %merge570, !dbg !235

merge570:                                         ; preds = %else569
  br label %merge554, !dbg !235

and.rhs575:                                       ; preds = %then568
  %ctx577 = load i64, ptr %ctx, align 8, !dbg !233
  %call578 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx577, i64 %call105), !dbg !233
  %ne579 = icmp ne i64 %call578, 0, !dbg !233
  %ne.i64580 = zext i1 %ne579 to i64, !dbg !233
  %or.l581 = trunc i64 %ne.i64580 to i1, !dbg !233
  br i1 %or.l581, label %or.merge583, label %or.rhs582, !dbg !233

and.merge576:                                     ; preds = %or.merge583, %then568
  %and588 = phi i64 [ 0, %then568 ], [ %or586, %or.merge583 ], !dbg !233
  %cond589 = trunc i64 %and588 to i1, !dbg !233
  br i1 %cond589, label %then590, label %else591, !dbg !233

or.rhs582:                                        ; preds = %and.rhs575
  %ctx584 = load i64, ptr %ctx, align 8, !dbg !233
  %call585 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx584, i64 %call105), !dbg !233
  br label %or.merge583, !dbg !233

or.merge583:                                      ; preds = %or.rhs582, %and.rhs575
  %or586 = phi i64 [ 1, %and.rhs575 ], [ %call585, %or.rhs582 ], !dbg !233
  %and.r587 = trunc i64 %or586 to i1, !dbg !233
  br label %and.merge576, !dbg !233

then590:                                          ; preds = %and.merge576
  %ctx593 = load i64, ptr %ctx, align 8, !dbg !238
  %call594 = call i64 @get_or_declare_fn(i64 %ctx593, i64 %r.nat220, i64 %call547), !dbg !238
  %ctor_fn595 = alloca i64, align 8, !dbg !238
  store i64 %call594, ptr %ctor_fn595, align 8, !dbg !238
    #dbg_declare(ptr %ctor_fn595, !62, !DIExpression(), !239)
  %ctx596 = load i64, ptr %ctx, align 8, !dbg !240
  %e597 = load i64, ptr %e, align 8, !dbg !240
  %xm.ptr598 = inttoptr i64 %e597 to ptr, !dbg !240
  %fget599 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr598), !dbg !240
  %idx600 = call i64 @List.__index(i64 %fget599, i64 0), !dbg !240
  %call601 = call i64 @codegen_expr(i64 %ctx596, i64 %idx600), !dbg !240
  %payload602 = alloca i64, align 8, !dbg !240
  store i64 %call601, ptr %payload602, align 8, !dbg !240
    #dbg_declare(ptr %payload602, !63, !DIExpression(), !241)
  %ctor_args603 = alloca i64, align 8, !dbg !242
  %call604 = call i64 @List.new(), !dbg !242
  store i64 %call604, ptr %ctor_args603, align 8, !dbg !242
    #dbg_declare(ptr %ctor_args603, !64, !DIExpression(), !243)
  %ctor_args605 = load i64, ptr %ctor_args603, align 8, !dbg !242
  %call606 = call i64 @List.push(i64 %ctor_args605, i64 %call601), !dbg !242
  %param_types607 = alloca i64, align 8, !dbg !244
  %call608 = call i64 @List.new(), !dbg !244
  store i64 %call608, ptr %param_types607, align 8, !dbg !244
    #dbg_declare(ptr %param_types607, !65, !DIExpression(), !245)
  %param_types609 = load i64, ptr %param_types607, align 8, !dbg !244
  %ctx610 = load i64, ptr %ctx, align 8, !dbg !244
  %a.ptr611 = inttoptr i64 %ctx610 to ptr, !dbg !244
  %call612 = call i64 @codegen_target_ty_size(ptr %a.ptr611), !dbg !244
  %call613 = call i64 @List.push(i64 %param_types609, i64 %call612), !dbg !244
  %ctx614 = load i64, ptr %ctx, align 8, !dbg !246
  %xm.ptr615 = inttoptr i64 %ctx614 to ptr, !dbg !246
  %fget616 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr615), !dbg !246
  %param_types617 = load i64, ptr %param_types607, align 8, !dbg !246
  %call618 = call i64 @vela_make_fn_type_typed(i64 %fget616, i64 %param_types617, i64 0), !dbg !246
  %ctor_ty619 = alloca i64, align 8, !dbg !246
  store i64 %call618, ptr %ctor_ty619, align 8, !dbg !246
    #dbg_declare(ptr %ctor_ty619, !66, !DIExpression(), !247)
  %ctx620 = load i64, ptr %ctx, align 8, !dbg !248
  %xm.ptr621 = inttoptr i64 %ctx620 to ptr, !dbg !248
  %fget622 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr621), !dbg !248
  %ctor_args623 = load i64, ptr %ctor_args603, align 8, !dbg !248
  %call624 = call i64 @vela_build_call(i64 %fget622, i64 %call618, i64 %call594, i64 %ctor_args623, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !248
  %ep625 = alloca i64, align 8, !dbg !248
  store i64 %call624, ptr %ep625, align 8, !dbg !248
    #dbg_declare(ptr %ep625, !67, !DIExpression(), !249)
  %ctx626 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr627 = inttoptr i64 %ctx626 to ptr, !dbg !250
  %fget628 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr627), !dbg !250
  %ctx629 = load i64, ptr %ctx, align 8, !dbg !250
  %a.ptr630 = inttoptr i64 %ctx629 to ptr, !dbg !250
  %call631 = call i64 @codegen_target_ty_size(ptr %a.ptr630), !dbg !250
  %call632 = call i64 @LLVMBuildPtrToInt(i64 %fget628, i64 %call624, i64 %call631, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !250
  ret i64 %call632, !dbg !250

else591:                                          ; preds = %and.merge576
  br label %merge592, !dbg !250

merge592:                                         ; preds = %else591
  %ctx633 = load i64, ptr %ctx, align 8, !dbg !251
  %call634 = call i64 @auto_declare_fn(i64 %ctx633, i64 %r.nat220, i64 0), !dbg !251
  %ctor_fn635 = alloca i64, align 8, !dbg !251
  store i64 %call634, ptr %ctor_fn635, align 8, !dbg !251
    #dbg_declare(ptr %ctor_fn635, !68, !DIExpression(), !252)
  %ctx636 = load i64, ptr %ctx, align 8, !dbg !253
  %a.ptr637 = inttoptr i64 %ctx636 to ptr, !dbg !253
  %call638 = call i64 @codegen_target_ty_size(ptr %a.ptr637), !dbg !253
  %call639 = call i64 @LLVMFunctionType(i64 %call638, i64 0, i64 0, i64 0), !dbg !253
  %ctor_ty640 = alloca i64, align 8, !dbg !253
  store i64 %call639, ptr %ctor_ty640, align 8, !dbg !253
    #dbg_declare(ptr %ctor_ty640, !69, !DIExpression(), !254)
  %no_args641 = alloca i64, align 8, !dbg !255
  %call642 = call i64 @List.new(), !dbg !255
  store i64 %call642, ptr %no_args641, align 8, !dbg !255
    #dbg_declare(ptr %no_args641, !70, !DIExpression(), !256)
  %ctx643 = load i64, ptr %ctx, align 8, !dbg !257
  %xm.ptr644 = inttoptr i64 %ctx643 to ptr, !dbg !257
  %fget645 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr644), !dbg !257
  %no_args646 = load i64, ptr %no_args641, align 8, !dbg !257
  %call647 = call i64 @vela_build_call(i64 %fget645, i64 %call639, i64 %call634, i64 %no_args646, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !257
  %tag_val648 = alloca i64, align 8, !dbg !257
  store i64 %call647, ptr %tag_val648, align 8, !dbg !257
    #dbg_declare(ptr %tag_val648, !71, !DIExpression(), !258)
  %ctx649 = load i64, ptr %ctx, align 8, !dbg !259
  %e650 = load i64, ptr %e, align 8, !dbg !259
  %xm.ptr651 = inttoptr i64 %e650 to ptr, !dbg !259
  %fget652 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr651), !dbg !259
  %idx653 = call i64 @List.__index(i64 %fget652, i64 0), !dbg !259
  %call654 = call i64 @codegen_expr(i64 %ctx649, i64 %idx653), !dbg !259
  %payload655 = alloca i64, align 8, !dbg !259
  store i64 %call654, ptr %payload655, align 8, !dbg !259
    #dbg_declare(ptr %payload655, !72, !DIExpression(), !260)
  %ctx656 = load i64, ptr %ctx, align 8, !dbg !261
  %a.ptr657 = inttoptr i64 %ctx656 to ptr, !dbg !261
  %call658 = call i64 @codegen_target_ty_size(ptr %a.ptr657), !dbg !261
  %call659 = call i64 @LLVMConstInt(i64 %call658, i64 8, i64 0), !dbg !261
  %eight660 = alloca i64, align 8, !dbg !261
  store i64 %call659, ptr %eight660, align 8, !dbg !261
    #dbg_declare(ptr %eight660, !73, !DIExpression(), !262)
  %ctx661 = load i64, ptr %ctx, align 8, !dbg !263
  %xm.ptr662 = inttoptr i64 %ctx661 to ptr, !dbg !263
  %fget663 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr662), !dbg !263
  %call664 = call i64 @LLVMBuildShl(i64 %fget663, i64 %call654, i64 %call659, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !263
  %shifted665 = alloca i64, align 8, !dbg !263
  store i64 %call664, ptr %shifted665, align 8, !dbg !263
    #dbg_declare(ptr %shifted665, !74, !DIExpression(), !264)
  %ctx666 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr667 = inttoptr i64 %ctx666 to ptr, !dbg !235
  %fget668 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr667), !dbg !235
  %call669 = call i64 @LLVMBuildOr(i64 %fget668, i64 %call664, i64 %call647, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !235
  ret i64 %call669, !dbg !235

match.arm683:                                     ; preds = %match.next101
  %call684 = call i64 @FieldExpr.__field_get_x(i64 %payload80), !dbg !265
  %chain_recv = alloca i64, align 8, !dbg !265
  store i64 %call684, ptr %chain_recv, align 8, !dbg !265
    #dbg_declare(ptr %chain_recv, !76, !DIExpression(), !266)
  %ctx685 = load i64, ptr %ctx, align 8, !dbg !265
  %call686 = call i64 @expr_is_string(i64 %ctx685, i64 %call684), !dbg !265
  %cond687 = trunc i64 %call686 to i1, !dbg !265
  br i1 %cond687, label %then688, label %else689, !dbg !265

then688:                                          ; preds = %match.arm683
  %ctx691 = load i64, ptr %ctx, align 8, !dbg !267
  %e692 = load i64, ptr %e, align 8, !dbg !267
  %xm.ptr693 = inttoptr i64 %e692 to ptr, !dbg !267
  %fget694 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr693), !dbg !267
  %call695 = call i64 @List.len(i64 %fget694), !dbg !267
  %add696 = add i64 %call695, 1, !dbg !267
  %call697 = call i64 @get_or_declare_fn(i64 %ctx691, i64 %call81, i64 %add696), !dbg !267
  %str_fn = alloca i64, align 8, !dbg !267
  store i64 %call697, ptr %str_fn, align 8, !dbg !267
    #dbg_declare(ptr %str_fn, !77, !DIExpression(), !268)
  %ctx698 = load i64, ptr %ctx, align 8, !dbg !269
  %e699 = load i64, ptr %e, align 8, !dbg !269
  %a.ptr700 = inttoptr i64 %ctx698 to ptr, !dbg !269
  %a.ptr701 = inttoptr i64 %call81 to ptr, !dbg !269
  %a.ptr702 = inttoptr i64 %call684 to ptr, !dbg !269
  %a.ptr703 = inttoptr i64 %e699 to ptr, !dbg !269
  %call704 = call i64 @codegen_method_call_expr(ptr %a.ptr700, i64 %call697, ptr %a.ptr701, ptr %a.ptr702, ptr %a.ptr703), !dbg !269
  ret i64 %call704, !dbg !269

else689:                                          ; preds = %match.arm683
  br label %merge690, !dbg !269

merge690:                                         ; preds = %else689
  %ctx705 = load i64, ptr %ctx, align 8, !dbg !270
  %call706 = call i64 @infer_field_expr_type(i64 %ctx705, i64 %call684), !dbg !270
  %chain_type = alloca i64, align 8, !dbg !270
  store i64 %call706, ptr %chain_type, align 8, !dbg !270
    #dbg_declare(ptr %chain_type, !78, !DIExpression(), !271)
  %call707 = call i64 @__expr_str_eq(i64 %call706, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !270
  %not.cmp708 = icmp eq i64 %call707, 0, !dbg !270
  %not709 = zext i1 %not.cmp708 to i64, !dbg !270
  %cond710 = trunc i64 %not709 to i1, !dbg !270
  br i1 %cond710, label %then711, label %else712, !dbg !270

then711:                                          ; preds = %merge690
  %call714 = call i64 @__expr_str_eq(i64 %call706, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !270
  %cond715 = trunc i64 %call714 to i1, !dbg !270
  br i1 %cond715, label %then716, label %else717, !dbg !270

else712:                                          ; preds = %merge690
  br label %merge713, !dbg !272

merge713:                                         ; preds = %else712
  %ctx751 = load i64, ptr %ctx, align 8, !dbg !273
  %e752 = load i64, ptr %e, align 8, !dbg !273
  %xm.ptr753 = inttoptr i64 %e752 to ptr, !dbg !273
  %fget754 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr753), !dbg !273
  %call755 = call i64 @List.len(i64 %fget754), !dbg !273
  %call756 = call i64 @guess_receiver_type(i64 %ctx751, i64 %call81, i64 %call755), !dbg !273
  %chain_guess = alloca i64, align 8, !dbg !273
  store i64 %call756, ptr %chain_guess, align 8, !dbg !273
    #dbg_declare(ptr %chain_guess, !82, !DIExpression(), !274)
  %call757 = call i64 @__expr_str_eq(i64 %call756, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !273
  %not.cmp758 = icmp eq i64 %call757, 0, !dbg !273
  %not759 = zext i1 %not.cmp758 to i64, !dbg !273
  %cond760 = trunc i64 %not759 to i1, !dbg !273
  br i1 %cond760, label %then761, label %else762, !dbg !273

then716:                                          ; preds = %then711
  %ctx719 = load i64, ptr %ctx, align 8, !dbg !275
  %e720 = load i64, ptr %e, align 8, !dbg !275
  %xm.ptr721 = inttoptr i64 %e720 to ptr, !dbg !275
  %fget722 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr721), !dbg !275
  %call723 = call i64 @List.len(i64 %fget722), !dbg !275
  %add724 = add i64 %call723, 1, !dbg !275
  %call725 = call i64 @get_or_declare_fn(i64 %ctx719, i64 %call81, i64 %add724), !dbg !275
  %cstr_fn = alloca i64, align 8, !dbg !275
  store i64 %call725, ptr %cstr_fn, align 8, !dbg !275
    #dbg_declare(ptr %cstr_fn, !79, !DIExpression(), !276)
  %ctx726 = load i64, ptr %ctx, align 8, !dbg !277
  %e727 = load i64, ptr %e, align 8, !dbg !277
  %a.ptr728 = inttoptr i64 %ctx726 to ptr, !dbg !277
  %a.ptr729 = inttoptr i64 %call81 to ptr, !dbg !277
  %a.ptr730 = inttoptr i64 %call684 to ptr, !dbg !277
  %a.ptr731 = inttoptr i64 %e727 to ptr, !dbg !277
  %call732 = call i64 @codegen_method_call_expr(ptr %a.ptr728, i64 %call725, ptr %a.ptr729, ptr %a.ptr730, ptr %a.ptr731), !dbg !277
  ret i64 %call732, !dbg !277

else717:                                          ; preds = %then711
  br label %merge718, !dbg !277

merge718:                                         ; preds = %else717
  %a.ptr733 = inttoptr i64 %call706 to ptr, !dbg !278
  %a.ptr734 = inttoptr i64 %call81 to ptr, !dbg !278
  %call735 = call ptr @vela_str_concat3(ptr %a.ptr733, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr %a.ptr734), !dbg !278
  %r.nat736 = ptrtoint ptr %call735 to i64, !dbg !278
  %ct_method = alloca i64, align 8, !dbg !278
  store i64 %r.nat736, ptr %ct_method, align 8, !dbg !278
    #dbg_declare(ptr %ct_method, !80, !DIExpression(), !279)
  %ctx737 = load i64, ptr %ctx, align 8, !dbg !280
  %e738 = load i64, ptr %e, align 8, !dbg !280
  %xm.ptr739 = inttoptr i64 %e738 to ptr, !dbg !280
  %fget740 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr739), !dbg !280
  %call741 = call i64 @List.len(i64 %fget740), !dbg !280
  %add742 = add i64 %call741, 1, !dbg !280
  %call743 = call i64 @get_or_declare_fn(i64 %ctx737, i64 %r.nat736, i64 %add742), !dbg !280
  %ct_fn = alloca i64, align 8, !dbg !280
  store i64 %call743, ptr %ct_fn, align 8, !dbg !280
    #dbg_declare(ptr %ct_fn, !81, !DIExpression(), !281)
  %ctx744 = load i64, ptr %ctx, align 8, !dbg !272
  %e745 = load i64, ptr %e, align 8, !dbg !272
  %a.ptr746 = inttoptr i64 %ctx744 to ptr, !dbg !272
  %a.ptr747 = inttoptr i64 %r.nat736 to ptr, !dbg !272
  %a.ptr748 = inttoptr i64 %call684 to ptr, !dbg !272
  %a.ptr749 = inttoptr i64 %e745 to ptr, !dbg !272
  %call750 = call i64 @codegen_method_call_expr(ptr %a.ptr746, i64 %call743, ptr %a.ptr747, ptr %a.ptr748, ptr %a.ptr749), !dbg !272
  ret i64 %call750, !dbg !272

then761:                                          ; preds = %merge713
  %a.ptr764 = inttoptr i64 %call756 to ptr, !dbg !282
  %a.ptr765 = inttoptr i64 %call81 to ptr, !dbg !282
  %call766 = call ptr @vela_str_concat3(ptr %a.ptr764, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr %a.ptr765), !dbg !282
  %r.nat767 = ptrtoint ptr %call766 to i64, !dbg !282
  %chain_method = alloca i64, align 8, !dbg !282
  store i64 %r.nat767, ptr %chain_method, align 8, !dbg !282
    #dbg_declare(ptr %chain_method, !83, !DIExpression(), !283)
  %ctx768 = load i64, ptr %ctx, align 8, !dbg !284
  %e769 = load i64, ptr %e, align 8, !dbg !284
  %xm.ptr770 = inttoptr i64 %e769 to ptr, !dbg !284
  %fget771 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr770), !dbg !284
  %call772 = call i64 @List.len(i64 %fget771), !dbg !284
  %add773 = add i64 %call772, 1, !dbg !284
  %call774 = call i64 @resolve_guessed_method(i64 %ctx768, i64 %call756, i64 %call81, i64 %add773), !dbg !284
  %chain_mfn = alloca i64, align 8, !dbg !284
  store i64 %call774, ptr %chain_mfn, align 8, !dbg !284
    #dbg_declare(ptr %chain_mfn, !84, !DIExpression(), !285)
  %ctx775 = load i64, ptr %ctx, align 8, !dbg !286
  %e776 = load i64, ptr %e, align 8, !dbg !286
  %a.ptr777 = inttoptr i64 %ctx775 to ptr, !dbg !286
  %a.ptr778 = inttoptr i64 %r.nat767 to ptr, !dbg !286
  %a.ptr779 = inttoptr i64 %call684 to ptr, !dbg !286
  %a.ptr780 = inttoptr i64 %e776 to ptr, !dbg !286
  %call781 = call i64 @codegen_method_call_expr(ptr %a.ptr777, i64 %call774, ptr %a.ptr778, ptr %a.ptr779, ptr %a.ptr780), !dbg !286
  ret i64 %call781, !dbg !286

else762:                                          ; preds = %merge713
  br label %merge763, !dbg !286

merge763:                                         ; preds = %else762
  %ctx782 = load i64, ptr %ctx, align 8, !dbg !287
  %e783 = load i64, ptr %e, align 8, !dbg !287
  %xm.ptr784 = inttoptr i64 %e783 to ptr, !dbg !287
  %fget785 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr784), !dbg !287
  %call786 = call i64 @List.len(i64 %fget785), !dbg !287
  %call787 = call i64 @auto_declare_fn(i64 %ctx782, i64 %call81, i64 %call786), !dbg !287
  %chain_fn = alloca i64, align 8, !dbg !287
  store i64 %call787, ptr %chain_fn, align 8, !dbg !287
    #dbg_declare(ptr %chain_fn, !85, !DIExpression(), !288)
  %ctx788 = load i64, ptr %ctx, align 8, !dbg !112
  %e789 = load i64, ptr %e, align 8, !dbg !112
  %a.ptr790 = inttoptr i64 %ctx788 to ptr, !dbg !112
  %a.ptr791 = inttoptr i64 %call81 to ptr, !dbg !112
  %a.ptr792 = inttoptr i64 %e789 to ptr, !dbg !112
  %call793 = call i64 @codegen_call_with_fn(ptr %a.ptr790, i64 %call787, ptr %a.ptr791, ptr %a.ptr792), !dbg !112
  ret i64 %call793, !dbg !112

match.arm795:                                     ; preds = %match.next77
  br label %match.end70, !dbg !112

then806:                                          ; preds = %match.end70
  %e809 = load i64, ptr %e, align 8, !dbg !113
  %xm.ptr810 = inttoptr i64 %e809 to ptr, !dbg !113
  %fget811 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr810), !dbg !113
  %match.res812 = alloca i64, align 8, !dbg !113
  store i64 0, ptr %match.res812, align 8, !dbg !113
  %is.null813 = icmp eq i64 %fget811, 0, !dbg !113
  br i1 %is.null813, label %tag.null815, label %tag.gep814, !dbg !113

else807:                                          ; preds = %match.end70
  br label %merge808, !dbg !289

merge808:                                         ; preds = %else807, %match.end823
  %ifval850 = phi i64 [ %match.val849, %match.end823 ], [ 0, %else807 ], !dbg !289
  %e851 = load i64, ptr %e, align 8, !dbg !290
  %xm.ptr852 = inttoptr i64 %e851 to ptr, !dbg !290
  %fget853 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr852), !dbg !290
  %args854 = alloca i64, align 8, !dbg !290
  store i64 %fget853, ptr %args854, align 8, !dbg !290
    #dbg_declare(ptr %args854, !88, !DIExpression(), !291)
  %call855 = call i64 @List.len(i64 %fget853), !dbg !292
  %arg_count856 = alloca i64, align 8, !dbg !292
  store i64 %call855, ptr %arg_count856, align 8, !dbg !292
    #dbg_declare(ptr %arg_count856, !89, !DIExpression(), !293)
  %arg_vals = alloca i64, align 8, !dbg !294
  %call857 = call i64 @List.new(), !dbg !294
  store i64 %call857, ptr %arg_vals, align 8, !dbg !294
    #dbg_declare(ptr %arg_vals, !90, !DIExpression(), !295)
  %ai = alloca i64, align 8, !dbg !296
  store i64 0, ptr %ai, align 8, !dbg !296
  br label %for.cond, !dbg !296

tag.gep814:                                       ; preds = %then806
  %subj.ptr817 = inttoptr i64 %fget811 to ptr, !dbg !113
  %tag.ptr818 = getelementptr inbounds nuw %Expr, ptr %subj.ptr817, i32 0, i32 0, !dbg !113
  %tag.i8819 = load i8, ptr %tag.ptr818, align 1, !dbg !113
  %tag.ext820 = zext i8 %tag.i8819 to i64, !dbg !113
  br label %tag.done816, !dbg !113

tag.null815:                                      ; preds = %then806
  %tag.mask821 = and i64 %fget811, 255, !dbg !113
  br label %tag.done816, !dbg !113

tag.done816:                                      ; preds = %tag.null815, %tag.gep814
  %tag822 = phi i64 [ %tag.ext820, %tag.gep814 ], [ %tag.mask821, %tag.null815 ], !dbg !113
  %ctor.ptr825 = call ptr @Expr.Ident(), !dbg !113
  %ctag.ptr826 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr825, i32 0, i32 0, !dbg !113
  %ctag.i8827 = load i8, ptr %ctag.ptr826, align 1, !dbg !113
  %ctag828 = zext i8 %ctag.i8827 to i64, !dbg !113
  %match.cmp829 = icmp eq i64 %tag822, %ctag828, !dbg !113
  br i1 %match.cmp829, label %match.arm824, label %match.next830, !dbg !113

match.end823:                                     ; preds = %match.arm824
  %match.val849 = load i64, ptr %match.res812, align 8, !dbg !289
  br label %merge808, !dbg !289

match.arm824:                                     ; preds = %tag.done816
  %subj.ptr2831 = inttoptr i64 %fget811 to ptr, !dbg !113
  %pay.ptr832 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2831, i32 0, i32 1, !dbg !113
  %payload833 = load i64, ptr %pay.ptr832, align 8, !dbg !113
  %call834 = call i64 @IdentExpr.__field_get_name(i64 %payload833), !dbg !297
  %fn_name835 = alloca i64, align 8, !dbg !297
  store i64 %call834, ptr %fn_name835, align 8, !dbg !297
    #dbg_declare(ptr %fn_name835, !87, !DIExpression(), !298)
  %ctx836 = load i64, ptr %ctx, align 8, !dbg !299
  %e837 = load i64, ptr %e, align 8, !dbg !299
  %xm.ptr838 = inttoptr i64 %e837 to ptr, !dbg !299
  %fget839 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr838), !dbg !299
  %call840 = call i64 @List.len(i64 %fget839), !dbg !299
  %call841 = call i64 @auto_declare_fn(i64 %ctx836, i64 %call834, i64 %call840), !dbg !299
  store i64 %call841, ptr %callee, align 8, !dbg !299
  store i64 %call841, ptr %match.res812, align 8, !dbg !299
  br label %match.end823, !dbg !299

match.next830:                                    ; preds = %tag.done816
  br label %match.arm842, !dbg !299

match.arm842:                                     ; preds = %match.next830
  %ctx843 = load i64, ptr %ctx, align 8, !dbg !299
  %call844 = call i64 @CodegenCtx.error(i64 %ctx843, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !299
  %ctx845 = load i64, ptr %ctx, align 8, !dbg !289
  %a.ptr846 = inttoptr i64 %ctx845 to ptr, !dbg !289
  %call847 = call i64 @codegen_target_ty_size(ptr %a.ptr846), !dbg !289
  %call848 = call i64 @LLVMConstInt(i64 %call847, i64 0, i64 0), !dbg !289
  ret i64 %call848, !dbg !289

for.cond:                                         ; preds = %for.inc, %merge808
  %i = load i64, ptr %ai, align 8, !dbg !296
  %cmp = icmp slt i64 %i, %call855, !dbg !296
  br i1 %cmp, label %for.body, label %for.end, !dbg !296

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !300
  %ctx858 = load i64, ptr %ctx, align 8, !dbg !300
  %ai859 = load i64, ptr %ai, align 8, !dbg !300
  %idx860 = call i64 @List.__index(i64 %fget853, i64 %ai859), !dbg !300
  %call861 = call i64 @codegen_expr(i64 %ctx858, i64 %idx860), !dbg !300
  store i64 %call861, ptr %arg_val, align 8, !dbg !300
    #dbg_declare(ptr %arg_val, !91, !DIExpression(), !301)
  %arg_val862 = load i64, ptr %arg_val, align 8, !dbg !300
  %eq863 = icmp eq i64 %arg_val862, 0, !dbg !300
  %eq.i64864 = zext i1 %eq863 to i64, !dbg !300
  %cond865 = trunc i64 %eq.i64864 to i1, !dbg !300
  br i1 %cond865, label %then866, label %else867, !dbg !300

for.inc:                                          ; preds = %merge868
  %i.cur = load i64, ptr %ai, align 8, !dbg !302
  %i.next = add i64 %i.cur, 1, !dbg !302
  store i64 %i.next, ptr %ai, align 8, !dbg !302
  br label %for.cond, !dbg !302

for.end:                                          ; preds = %for.cond
  %call877 = call i64 @abi_is_typed(), !dbg !302
  %ne878 = icmp ne i64 %call877, 0, !dbg !302
  %ne.i64879 = zext i1 %ne878 to i64, !dbg !302
  %cond880 = trunc i64 %ne.i64879 to i1, !dbg !302
  br i1 %cond880, label %then881, label %else882, !dbg !302

then866:                                          ; preds = %for.body
  %ctx869 = load i64, ptr %ctx, align 8, !dbg !302
  %a.ptr870 = inttoptr i64 %ctx869 to ptr, !dbg !302
  %call871 = call i64 @codegen_target_ty_size(ptr %a.ptr870), !dbg !302
  %call872 = call i64 @LLVMConstInt(i64 %call871, i64 0, i64 0), !dbg !302
  store i64 %call872, ptr %arg_val, align 8, !dbg !302
  br label %merge868, !dbg !302

else867:                                          ; preds = %for.body
  br label %merge868, !dbg !302

merge868:                                         ; preds = %else867, %then866
  %ifval873 = phi i64 [ %call872, %then866 ], [ 0, %else867 ], !dbg !302
  %arg_vals874 = load i64, ptr %arg_vals, align 8, !dbg !302
  %arg_val875 = load i64, ptr %arg_val, align 8, !dbg !302
  %call876 = call i64 @List.push(i64 %arg_vals874, i64 %arg_val875), !dbg !302
  br label %for.inc, !dbg !302

then881:                                          ; preds = %for.end
  %callee_name = alloca ptr, align 8, !dbg !303
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %callee_name, align 8, !dbg !303
    #dbg_declare(ptr %callee_name, !92, !DIExpression(), !304)
  %e884 = load i64, ptr %e, align 8, !dbg !303
  %xm.ptr885 = inttoptr i64 %e884 to ptr, !dbg !303
  %fget886 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr885), !dbg !303
  %match.res887 = alloca i64, align 8, !dbg !303
  store i64 0, ptr %match.res887, align 8, !dbg !303
  %is.null888 = icmp eq i64 %fget886, 0, !dbg !303
  br i1 %is.null888, label %tag.null890, label %tag.gep889, !dbg !303

else882:                                          ; preds = %for.end
  br label %merge883, !dbg !305

merge883:                                         ; preds = %else882, %merge1066
  %ifval1082 = phi i64 [ %ifval1081, %merge1066 ], [ 0, %else882 ], !dbg !305
  %ctx1083 = load i64, ptr %ctx, align 8, !dbg !306
  %a.ptr1084 = inttoptr i64 %ctx1083 to ptr, !dbg !306
  %call1085 = call i64 @codegen_target_ty_size(ptr %a.ptr1084), !dbg !306
  %ctx1086 = load i64, ptr %ctx, align 8, !dbg !306
  %a.ptr1087 = inttoptr i64 %ctx1086 to ptr, !dbg !306
  %call1088 = call i64 @codegen_target_ty_size(ptr %a.ptr1087), !dbg !306
  %call1089 = call i64 @vela_make_fn_type_i64(i64 %call1085, i64 %call1088, i64 %call855, i64 0), !dbg !306
  %fn_ty = alloca i64, align 8, !dbg !306
  store i64 %call1089, ptr %fn_ty, align 8, !dbg !306
    #dbg_declare(ptr %fn_ty, !101, !DIExpression(), !307)
  %ctx1090 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr1091 = inttoptr i64 %ctx1090 to ptr, !dbg !308
  %fget1092 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1091), !dbg !308
  %callee1093 = load i64, ptr %callee, align 8, !dbg !308
  %arg_vals1094 = load i64, ptr %arg_vals, align 8, !dbg !308
  %call1095 = call i64 @vela_build_call(i64 %fget1092, i64 %call1089, i64 %callee1093, i64 %arg_vals1094, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !308
  ret i64 %call1095, !dbg !308

tag.gep889:                                       ; preds = %then881
  %subj.ptr892 = inttoptr i64 %fget886 to ptr, !dbg !303
  %tag.ptr893 = getelementptr inbounds nuw %Expr, ptr %subj.ptr892, i32 0, i32 0, !dbg !303
  %tag.i8894 = load i8, ptr %tag.ptr893, align 1, !dbg !303
  %tag.ext895 = zext i8 %tag.i8894 to i64, !dbg !303
  br label %tag.done891, !dbg !303

tag.null890:                                      ; preds = %then881
  %tag.mask896 = and i64 %fget886, 255, !dbg !303
  br label %tag.done891, !dbg !303

tag.done891:                                      ; preds = %tag.null890, %tag.gep889
  %tag897 = phi i64 [ %tag.ext895, %tag.gep889 ], [ %tag.mask896, %tag.null890 ], !dbg !303
  %ctor.ptr900 = call ptr @Expr.Ident(), !dbg !303
  %ctag.ptr901 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr900, i32 0, i32 0, !dbg !303
  %ctag.i8902 = load i8, ptr %ctag.ptr901, align 1, !dbg !303
  %ctag903 = zext i8 %ctag.i8902 to i64, !dbg !303
  %match.cmp904 = icmp eq i64 %tag897, %ctag903, !dbg !303
  br i1 %match.cmp904, label %match.arm899, label %match.next905, !dbg !303

match.end898:                                     ; preds = %match.arm910, %match.arm899
  %match.val911 = load i64, ptr %match.res887, align 8, !dbg !309
  %callee_name912 = load ptr, ptr %callee_name, align 8, !dbg !309
  %v.i64 = ptrtoint ptr %callee_name912 to i64, !dbg !309
  %call913 = call i64 @__expr_str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !309
  %not.cmp914 = icmp eq i64 %call913, 0, !dbg !309
  %not915 = zext i1 %not.cmp914 to i64, !dbg !309
  %cond916 = trunc i64 %not915 to i1, !dbg !309
  br i1 %cond916, label %then917, label %else918, !dbg !309

match.arm899:                                     ; preds = %tag.done891
  %subj.ptr2906 = inttoptr i64 %fget886 to ptr, !dbg !303
  %pay.ptr907 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2906, i32 0, i32 1, !dbg !303
  %payload908 = load i64, ptr %pay.ptr907, align 8, !dbg !303
  %call909 = call i64 @IdentExpr.__field_get_name(i64 %payload908), !dbg !309
  store i64 %call909, ptr %callee_name, align 8, !dbg !309
  store i64 %call909, ptr %match.res887, align 8, !dbg !309
  br label %match.end898, !dbg !309

match.next905:                                    ; preds = %tag.done891
  br label %match.arm910, !dbg !309

match.arm910:                                     ; preds = %match.next905
  br label %match.end898, !dbg !309

then917:                                          ; preds = %match.end898
  %ctx920 = load i64, ptr %ctx, align 8, !dbg !310
  %callee_name921 = load ptr, ptr %callee_name, align 8, !dbg !310
  %v.i64922 = ptrtoint ptr %callee_name921 to i64, !dbg !310
  %call923 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx920, i64 %v.i64922), !dbg !310
  %typed_fn_ty = alloca i64, align 8, !dbg !310
  store i64 %call923, ptr %typed_fn_ty, align 8, !dbg !310
    #dbg_declare(ptr %typed_fn_ty, !93, !DIExpression(), !311)
  %ne924 = icmp ne i64 %call923, 0, !dbg !310
  %ne.i64925 = zext i1 %ne924 to i64, !dbg !310
  %cond926 = trunc i64 %ne.i64925 to i1, !dbg !310
  br i1 %cond926, label %then927, label %else928, !dbg !310

else918:                                          ; preds = %match.end898
  br label %merge919, !dbg !312

merge919:                                         ; preds = %else918, %merge929
  %ifval1059 = phi i64 [ 0, %merge929 ], [ 0, %else918 ], !dbg !312
  %callee1060 = load i64, ptr %callee, align 8, !dbg !312
  %ne1061 = icmp ne i64 %callee1060, 0, !dbg !312
  %ne.i641062 = zext i1 %ne1061 to i64, !dbg !312
  %cond1063 = trunc i64 %ne.i641062 to i1, !dbg !312
  br i1 %cond1063, label %then1064, label %else1065, !dbg !312

then927:                                          ; preds = %then917
  %typed_args = alloca i64, align 8, !dbg !313
  %call930 = call i64 @List.new(), !dbg !313
  store i64 %call930, ptr %typed_args, align 8, !dbg !313
    #dbg_declare(ptr %typed_args, !94, !DIExpression(), !314)
  %ti = alloca i64, align 8, !dbg !315
  store i64 0, ptr %ti, align 8, !dbg !315
  br label %for.cond931, !dbg !315

else928:                                          ; preds = %then917
  br label %merge929, !dbg !312

merge929:                                         ; preds = %else928
  br label %merge919, !dbg !312

for.cond931:                                      ; preds = %for.inc933, %then927
  %i935 = load i64, ptr %ti, align 8, !dbg !315
  %cmp936 = icmp slt i64 %i935, %call855, !dbg !315
  br i1 %cmp936, label %for.body932, label %for.end934, !dbg !315

for.body932:                                      ; preds = %for.cond931
  %ti937 = load i64, ptr %ti, align 8, !dbg !315
  %ge938 = icmp sge i64 %ti937, 10, !dbg !315
  %ge.i64939 = zext i1 %ge938 to i64, !dbg !315
  %cond940 = trunc i64 %ge.i64939 to i1, !dbg !315
  br i1 %cond940, label %then941, label %else942, !dbg !315

for.inc933:                                       ; preds = %merge943
  %i.cur1005 = load i64, ptr %ti, align 8, !dbg !316
  %i.next1006 = add i64 %i.cur1005, 1, !dbg !316
  store i64 %i.next1006, ptr %ti, align 8, !dbg !316
  br label %for.cond931, !dbg !316

for.end934:                                       ; preds = %for.cond931
  %ctx1007 = load i64, ptr %ctx, align 8, !dbg !317
  %callee_name1008 = load ptr, ptr %callee_name, align 8, !dbg !317
  %v.i641009 = ptrtoint ptr %callee_name1008 to i64, !dbg !317
  %call1010 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx1007, i64 %v.i641009), !dbg !317
  %ret_type = alloca i64, align 8, !dbg !317
  store i64 %call1010, ptr %ret_type, align 8, !dbg !317
    #dbg_declare(ptr %ret_type, !97, !DIExpression(), !318)
  %call_name = alloca ptr, align 8, !dbg !319
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !319
    #dbg_declare(ptr %call_name, !98, !DIExpression(), !320)
  %streq1011 = call i64 @str_eq(i64 %call1010, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !319
  %or.l1012 = trunc i64 %streq1011 to i1, !dbg !319
  br i1 %or.l1012, label %or.merge1014, label %or.rhs1013, !dbg !319

then941:                                          ; preds = %for.body932
  %typed_args944 = load i64, ptr %typed_args, align 8, !dbg !315
  %arg_vals945 = load i64, ptr %arg_vals, align 8, !dbg !315
  %ti946 = load i64, ptr %ti, align 8, !dbg !315
  %idx947 = call i64 @List.__index(i64 %arg_vals945, i64 %ti946), !dbg !315
  %call948 = call i64 @List.push(i64 %typed_args944, i64 %idx947), !dbg !315
  br label %merge943, !dbg !315

else942:                                          ; preds = %for.body932
  %callee_name949 = load ptr, ptr %callee_name, align 8, !dbg !321
  %v.i64950 = ptrtoint ptr %callee_name949 to i64, !dbg !321
  %ti951 = load i64, ptr %ti, align 8, !dbg !321
  %call952 = call ptr @digit_str(i64 %ti951), !dbg !321
  %r.nat953 = ptrtoint ptr %call952 to i64, !dbg !321
  %a.ptr954 = inttoptr i64 %v.i64950 to ptr, !dbg !321
  %a.ptr955 = inttoptr i64 %r.nat953 to ptr, !dbg !321
  %call956 = call ptr @vela_str_concat3(ptr %a.ptr954, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr %a.ptr955), !dbg !321
  %r.nat957 = ptrtoint ptr %call956 to i64, !dbg !321
  %pkey = alloca i64, align 8, !dbg !321
  store i64 %r.nat957, ptr %pkey, align 8, !dbg !321
    #dbg_declare(ptr %pkey, !95, !DIExpression(), !322)
  %ctx958 = load i64, ptr %ctx, align 8, !dbg !316
  %call959 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx958, i64 %r.nat957), !dbg !316
  %ptype = alloca i64, align 8, !dbg !316
  store i64 %call959, ptr %ptype, align 8, !dbg !316
    #dbg_declare(ptr %ptype, !96, !DIExpression(), !323)
  %streq = call i64 @str_eq(i64 %call959, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !316
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !316
  %strne = zext i1 %strne.cmp to i64, !dbg !316
  %cond960 = trunc i64 %strne to i1, !dbg !316
  br i1 %cond960, label %then961, label %else962, !dbg !316

merge943:                                         ; preds = %merge963, %then941
  %ifval1004 = phi i64 [ %call948, %then941 ], [ %ifval1003, %merge963 ], !dbg !316
  br label %for.inc933, !dbg !316

then961:                                          ; preds = %else942
  %typed_args964 = load i64, ptr %typed_args, align 8, !dbg !316
  %ctx965 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr966 = inttoptr i64 %ctx965 to ptr, !dbg !316
  %fget967 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr966), !dbg !316
  %arg_vals968 = load i64, ptr %arg_vals, align 8, !dbg !316
  %ti969 = load i64, ptr %ti, align 8, !dbg !316
  %idx970 = call i64 @List.__index(i64 %arg_vals968, i64 %ti969), !dbg !316
  %ctx971 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr972 = inttoptr i64 %ctx971 to ptr, !dbg !316
  %fget973 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr972), !dbg !316
  %ctx974 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr975 = inttoptr i64 %ctx974 to ptr, !dbg !316
  %fget976 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr975), !dbg !316
  %ctx977 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr978 = inttoptr i64 %ctx977 to ptr, !dbg !316
  %fget979 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr978), !dbg !316
  %ctx980 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr981 = inttoptr i64 %ctx980 to ptr, !dbg !316
  %fget982 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr981), !dbg !316
  %ctx983 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr984 = inttoptr i64 %ctx983 to ptr, !dbg !316
  %fget985 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr984), !dbg !316
  %ctx986 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr987 = inttoptr i64 %ctx986 to ptr, !dbg !316
  %fget988 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr987), !dbg !316
  %ctx989 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr990 = inttoptr i64 %ctx989 to ptr, !dbg !316
  %fget991 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr990), !dbg !316
  %ctx992 = load i64, ptr %ctx, align 8, !dbg !316
  %a.ptr993 = inttoptr i64 %ctx992 to ptr, !dbg !316
  %call994 = call i64 @codegen_target_ptr_bits(ptr %a.ptr993), !dbg !316
  %a.ptr995 = inttoptr i64 %call959 to ptr, !dbg !316
  %call996 = call i64 @i64_to_typed_arg(i64 %fget967, i64 %idx970, ptr %a.ptr995, i64 %fget973, i64 %fget976, i64 %fget979, i64 %fget982, i64 %fget985, i64 %fget988, i64 %fget991, i64 %call994), !dbg !316
  %call997 = call i64 @List.push(i64 %typed_args964, i64 %call996), !dbg !316
  br label %merge963, !dbg !316

else962:                                          ; preds = %else942
  %typed_args998 = load i64, ptr %typed_args, align 8, !dbg !316
  %arg_vals999 = load i64, ptr %arg_vals, align 8, !dbg !316
  %ti1000 = load i64, ptr %ti, align 8, !dbg !316
  %idx1001 = call i64 @List.__index(i64 %arg_vals999, i64 %ti1000), !dbg !316
  %call1002 = call i64 @List.push(i64 %typed_args998, i64 %idx1001), !dbg !316
  br label %merge963, !dbg !316

merge963:                                         ; preds = %else962, %then961
  %ifval1003 = phi i64 [ %call997, %then961 ], [ %call1002, %else962 ], !dbg !316
  br label %merge943, !dbg !316

or.rhs1013:                                       ; preds = %for.end934
  %streq1015 = call i64 @str_eq(i64 %call1010, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !319
  br label %or.merge1014, !dbg !319

or.merge1014:                                     ; preds = %or.rhs1013, %for.end934
  %or1016 = phi i64 [ 1, %for.end934 ], [ %streq1015, %or.rhs1013 ], !dbg !319
  %cond1017 = trunc i64 %or1016 to i1, !dbg !319
  br i1 %cond1017, label %then1018, label %else1019, !dbg !319

then1018:                                         ; preds = %or.merge1014
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !324
  br label %merge1020, !dbg !324

else1019:                                         ; preds = %or.merge1014
  br label %merge1020, !dbg !324

merge1020:                                        ; preds = %else1019, %then1018
  %ifval1021 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), %then1018 ], [ 0, %else1019 ], !dbg !324
  %ctx1022 = load i64, ptr %ctx, align 8, !dbg !325
  %xm.ptr1023 = inttoptr i64 %ctx1022 to ptr, !dbg !325
  %fget1024 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1023), !dbg !325
  %callee1025 = load i64, ptr %callee, align 8, !dbg !325
  %typed_args1026 = load i64, ptr %typed_args, align 8, !dbg !325
  %call_name1027 = load ptr, ptr %call_name, align 8, !dbg !325
  %v.i641028 = ptrtoint ptr %call_name1027 to i64, !dbg !325
  %a.ptr1029 = inttoptr i64 %v.i641028 to ptr, !dbg !325
  %call1030 = call i64 @vela_build_call(i64 %fget1024, i64 %call923, i64 %callee1025, i64 %typed_args1026, ptr %a.ptr1029), !dbg !325
  %raw = alloca i64, align 8, !dbg !325
  store i64 %call1030, ptr %raw, align 8, !dbg !325
    #dbg_declare(ptr %raw, !99, !DIExpression(), !326)
  %streq1031 = call i64 @str_eq(i64 %call1010, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !325
  %or.l1032 = trunc i64 %streq1031 to i1, !dbg !325
  br i1 %or.l1032, label %or.merge1034, label %or.rhs1033, !dbg !325

or.rhs1033:                                       ; preds = %merge1020
  %streq1035 = call i64 @str_eq(i64 %call1010, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !325
  br label %or.merge1034, !dbg !325

or.merge1034:                                     ; preds = %or.rhs1033, %merge1020
  %or1036 = phi i64 [ 1, %merge1020 ], [ %streq1035, %or.rhs1033 ], !dbg !325
  %cond1037 = trunc i64 %or1036 to i1, !dbg !325
  br i1 %cond1037, label %then1038, label %else1039, !dbg !325

then1038:                                         ; preds = %or.merge1034
  %ctx1041 = load i64, ptr %ctx, align 8, !dbg !327
  %a.ptr1042 = inttoptr i64 %ctx1041 to ptr, !dbg !327
  %call1043 = call i64 @codegen_target_ty_size(ptr %a.ptr1042), !dbg !327
  %call1044 = call i64 @LLVMConstInt(i64 %call1043, i64 0, i64 0), !dbg !327
  ret i64 %call1044, !dbg !327

else1039:                                         ; preds = %or.merge1034
  br label %merge1040, !dbg !327

merge1040:                                        ; preds = %else1039
  %ctx1045 = load i64, ptr %ctx, align 8, !dbg !312
  %xm.ptr1046 = inttoptr i64 %ctx1045 to ptr, !dbg !312
  %fget1047 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1046), !dbg !312
  %ctx1048 = load i64, ptr %ctx, align 8, !dbg !312
  %a.ptr1049 = inttoptr i64 %ctx1048 to ptr, !dbg !312
  %call1050 = call i64 @codegen_target_ty_size(ptr %a.ptr1049), !dbg !312
  %ctx1051 = load i64, ptr %ctx, align 8, !dbg !312
  %xm.ptr1052 = inttoptr i64 %ctx1051 to ptr, !dbg !312
  %fget1053 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr1052), !dbg !312
  %ctx1054 = load i64, ptr %ctx, align 8, !dbg !312
  %a.ptr1055 = inttoptr i64 %ctx1054 to ptr, !dbg !312
  %call1056 = call i64 @codegen_target_ptr_bits(ptr %a.ptr1055), !dbg !312
  %a.ptr1057 = inttoptr i64 %call1010 to ptr, !dbg !312
  %call1058 = call i64 @typed_result_to_i64(i64 %fget1047, i64 %call1030, ptr %a.ptr1057, i64 %call1050, i64 %fget1053, i64 %call1056), !dbg !312
  ret i64 %call1058, !dbg !312

then1064:                                         ; preds = %merge919
  %callee1067 = load i64, ptr %callee, align 8, !dbg !328
  %call1068 = call i64 @LLVMGlobalGetValueType(i64 %callee1067), !dbg !328
  %actual_fn_ty = alloca i64, align 8, !dbg !328
  store i64 %call1068, ptr %actual_fn_ty, align 8, !dbg !328
    #dbg_declare(ptr %actual_fn_ty, !100, !DIExpression(), !329)
  %ne1069 = icmp ne i64 %call1068, 0, !dbg !328
  %ne.i641070 = zext i1 %ne1069 to i64, !dbg !328
  %cond1071 = trunc i64 %ne.i641070 to i1, !dbg !328
  br i1 %cond1071, label %then1072, label %else1073, !dbg !328

else1065:                                         ; preds = %merge919
  br label %merge1066, !dbg !305

merge1066:                                        ; preds = %else1065, %merge1074
  %ifval1081 = phi i64 [ 0, %merge1074 ], [ 0, %else1065 ], !dbg !305
  br label %merge883, !dbg !305

then1072:                                         ; preds = %then1064
  %ctx1075 = load i64, ptr %ctx, align 8, !dbg !305
  %callee1076 = load i64, ptr %callee, align 8, !dbg !305
  %arg_vals1077 = load i64, ptr %arg_vals, align 8, !dbg !305
  %a.ptr1078 = inttoptr i64 %ctx1075 to ptr, !dbg !305
  %a.ptr1079 = inttoptr i64 %arg_vals1077 to ptr, !dbg !305
  %call1080 = call i64 @call_with_actual_fn_type(ptr %a.ptr1078, i64 %callee1076, i64 %call1068, ptr %a.ptr1079, i64 %call855), !dbg !305
  ret i64 %call1080, !dbg !305

else1073:                                         ; preds = %then1064
  br label %merge1074, !dbg !305

merge1074:                                        ; preds = %else1073
  br label %merge1066, !dbg !305
}

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @Expr.Ident()

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @codegen_inline_asm(i64, i64)

declare i64 @codegen_volatile_store(i64, i64)

declare i64 @codegen_volatile_load(i64, i64)

declare i64 @codegen_enable_stack(i64, i64)

declare i64 @CodegenCtx.is_foreign_fn(i64, i64)

declare i64 @CodegenCtx.__field_get_test_mode(i64)

declare i64 @try_rewrite_test_assert(i64, i64)

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @List.new()

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.enum_type_has_payload(i64, i64)

define i64 @codegen_call_with_fn(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !330 {
entry:
  %ctx = alloca ptr, align 8, !dbg !308
  store ptr %0, ptr %ctx, align 8, !dbg !308
  %fn_val = alloca i64, align 8, !dbg !308
  store i64 %1, ptr %fn_val, align 8, !dbg !308
  %fn_name = alloca ptr, align 8, !dbg !308
  store ptr %2, ptr %fn_name, align 8, !dbg !308
  %e = alloca ptr, align 8, !dbg !308
  store ptr %3, ptr %e, align 8, !dbg !308
  %e1 = load i64, ptr %e, align 8, !dbg !345
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !345
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !345
  %args = alloca i64, align 8, !dbg !345
  store i64 %fget, ptr %args, align 8, !dbg !345
    #dbg_declare(ptr %args, !332, !DIExpression(), !346)
  %call = call i64 @List.len(i64 %fget), !dbg !347
  %arg_count = alloca i64, align 8, !dbg !347
  store i64 %call, ptr %arg_count, align 8, !dbg !347
    #dbg_declare(ptr %arg_count, !333, !DIExpression(), !348)
  %arg_vals = alloca i64, align 8, !dbg !349
  %call2 = call i64 @List.new(), !dbg !349
  store i64 %call2, ptr %arg_vals, align 8, !dbg !349
    #dbg_declare(ptr %arg_vals, !334, !DIExpression(), !350)
  %ai = alloca i64, align 8, !dbg !351
  store i64 0, ptr %ai, align 8, !dbg !351
  br label %for.cond, !dbg !351

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ai, align 8, !dbg !351
  %cmp = icmp slt i64 %i, %call, !dbg !351
  br i1 %cmp, label %for.body, label %for.end, !dbg !351

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !352
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !352
  %ai4 = load i64, ptr %ai, align 8, !dbg !352
  %idx = call i64 @List.__index(i64 %fget, i64 %ai4), !dbg !352
  %call5 = call i64 @codegen_expr(i64 %ctx3, i64 %idx), !dbg !352
  store i64 %call5, ptr %arg_val, align 8, !dbg !352
    #dbg_declare(ptr %arg_val, !335, !DIExpression(), !353)
  %arg_val6 = load i64, ptr %arg_val, align 8, !dbg !352
  %eq = icmp eq i64 %arg_val6, 0, !dbg !352
  %eq.i64 = zext i1 %eq to i64, !dbg !352
  %cond = trunc i64 %eq.i64 to i1, !dbg !352
  br i1 %cond, label %then, label %else, !dbg !352

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ai, align 8, !dbg !354
  %i.next = add i64 %i.cur, 1, !dbg !354
  store i64 %i.next, ptr %ai, align 8, !dbg !354
  br label %for.cond, !dbg !354

for.end:                                          ; preds = %for.cond
  %call13 = call i64 @abi_is_typed(), !dbg !354
  %ne = icmp ne i64 %call13, 0, !dbg !354
  %ne.i64 = zext i1 %ne to i64, !dbg !354
  %and.l = trunc i64 %ne.i64 to i1, !dbg !354
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !354

then:                                             ; preds = %for.body
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !354
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !354
  %call8 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !354
  %call9 = call i64 @LLVMConstInt(i64 %call8, i64 0, i64 0), !dbg !354
  store i64 %call9, ptr %arg_val, align 8, !dbg !354
  br label %merge, !dbg !354

else:                                             ; preds = %for.body
  br label %merge, !dbg !354

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !354
  %arg_vals10 = load i64, ptr %arg_vals, align 8, !dbg !354
  %arg_val11 = load i64, ptr %arg_val, align 8, !dbg !354
  %call12 = call i64 @List.push(i64 %arg_vals10, i64 %arg_val11), !dbg !354
  br label %for.inc, !dbg !354

and.rhs:                                          ; preds = %for.end
  %fn_name14 = load ptr, ptr %fn_name, align 8, !dbg !354
  %v.i64 = ptrtoint ptr %fn_name14 to i64, !dbg !354
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !354
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !354
  %strne = zext i1 %strne.cmp to i64, !dbg !354
  %and.r = trunc i64 %strne to i1, !dbg !354
  br label %and.merge, !dbg !354

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !354
  %cond15 = trunc i64 %and to i1, !dbg !354
  br i1 %cond15, label %then16, label %else17, !dbg !354

then16:                                           ; preds = %and.merge
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !355
  %fn_name20 = load ptr, ptr %fn_name, align 8, !dbg !355
  %v.i6421 = ptrtoint ptr %fn_name20 to i64, !dbg !355
  %call22 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx19, i64 %v.i6421), !dbg !355
  %typed_fn_ty = alloca i64, align 8, !dbg !355
  store i64 %call22, ptr %typed_fn_ty, align 8, !dbg !355
    #dbg_declare(ptr %typed_fn_ty, !336, !DIExpression(), !356)
  %ne23 = icmp ne i64 %call22, 0, !dbg !355
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !355
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !355
  br i1 %cond25, label %then26, label %else27, !dbg !355

else17:                                           ; preds = %and.merge
  br label %merge18, !dbg !357

merge18:                                          ; preds = %else17, %merge160
  %ifval176 = phi i64 [ %ifval175, %merge160 ], [ 0, %else17 ], !dbg !357
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !358
  %a.ptr178 = inttoptr i64 %ctx177 to ptr, !dbg !358
  %call179 = call i64 @codegen_target_ty_size(ptr %a.ptr178), !dbg !358
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !358
  %a.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !358
  %call182 = call i64 @codegen_target_ty_size(ptr %a.ptr181), !dbg !358
  %call183 = call i64 @vela_make_fn_type_i64(i64 %call179, i64 %call182, i64 %call, i64 0), !dbg !358
  %fn_ty = alloca i64, align 8, !dbg !358
  store i64 %call183, ptr %fn_ty, align 8, !dbg !358
    #dbg_declare(ptr %fn_ty, !344, !DIExpression(), !359)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !360
  %xm.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !360
  %fget186 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr185), !dbg !360
  %fn_val187 = load i64, ptr %fn_val, align 8, !dbg !360
  %arg_vals188 = load i64, ptr %arg_vals, align 8, !dbg !360
  %call189 = call i64 @vela_build_call(i64 %fget186, i64 %call183, i64 %fn_val187, i64 %arg_vals188, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !360
  ret i64 %call189, !dbg !360

then26:                                           ; preds = %then16
  %typed_args = alloca i64, align 8, !dbg !361
  %call29 = call i64 @List.new(), !dbg !361
  store i64 %call29, ptr %typed_args, align 8, !dbg !361
    #dbg_declare(ptr %typed_args, !337, !DIExpression(), !362)
  %ti = alloca i64, align 8, !dbg !363
  store i64 0, ptr %ti, align 8, !dbg !363
  br label %for.cond30, !dbg !363

else27:                                           ; preds = %then16
  br label %merge28, !dbg !364

merge28:                                          ; preds = %else27
  %fn_val154 = load i64, ptr %fn_val, align 8, !dbg !364
  %ne155 = icmp ne i64 %fn_val154, 0, !dbg !364
  %ne.i64156 = zext i1 %ne155 to i64, !dbg !364
  %cond157 = trunc i64 %ne.i64156 to i1, !dbg !364
  br i1 %cond157, label %then158, label %else159, !dbg !364

for.cond30:                                       ; preds = %for.inc32, %then26
  %i34 = load i64, ptr %ti, align 8, !dbg !363
  %cmp35 = icmp slt i64 %i34, %call, !dbg !363
  br i1 %cmp35, label %for.body31, label %for.end33, !dbg !363

for.body31:                                       ; preds = %for.cond30
  %ti36 = load i64, ptr %ti, align 8, !dbg !363
  %ge = icmp sge i64 %ti36, 10, !dbg !363
  %ge.i64 = zext i1 %ge to i64, !dbg !363
  %cond37 = trunc i64 %ge.i64 to i1, !dbg !363
  br i1 %cond37, label %then38, label %else39, !dbg !363

for.inc32:                                        ; preds = %merge40
  %i.cur104 = load i64, ptr %ti, align 8, !dbg !365
  %i.next105 = add i64 %i.cur104, 1, !dbg !365
  store i64 %i.next105, ptr %ti, align 8, !dbg !365
  br label %for.cond30, !dbg !365

for.end33:                                        ; preds = %for.cond30
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !366
  %fn_name107 = load ptr, ptr %fn_name, align 8, !dbg !366
  %v.i64108 = ptrtoint ptr %fn_name107 to i64, !dbg !366
  %call109 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx106, i64 %v.i64108), !dbg !366
  %ret_type = alloca i64, align 8, !dbg !366
  store i64 %call109, ptr %ret_type, align 8, !dbg !366
    #dbg_declare(ptr %ret_type, !340, !DIExpression(), !367)
  %call_name = alloca ptr, align 8, !dbg !368
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !368
    #dbg_declare(ptr %call_name, !341, !DIExpression(), !369)
  %streq110 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !368
  %or.l = trunc i64 %streq110 to i1, !dbg !368
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !368

then38:                                           ; preds = %for.body31
  %typed_args41 = load i64, ptr %typed_args, align 8, !dbg !363
  %arg_vals42 = load i64, ptr %arg_vals, align 8, !dbg !363
  %ti43 = load i64, ptr %ti, align 8, !dbg !363
  %idx44 = call i64 @List.__index(i64 %arg_vals42, i64 %ti43), !dbg !363
  %call45 = call i64 @List.push(i64 %typed_args41, i64 %idx44), !dbg !363
  br label %merge40, !dbg !363

else39:                                           ; preds = %for.body31
  %fn_name46 = load ptr, ptr %fn_name, align 8, !dbg !370
  %v.i6447 = ptrtoint ptr %fn_name46 to i64, !dbg !370
  %ti48 = load i64, ptr %ti, align 8, !dbg !370
  %call49 = call ptr @digit_str(i64 %ti48), !dbg !370
  %r.nat = ptrtoint ptr %call49 to i64, !dbg !370
  %a.ptr50 = inttoptr i64 %v.i6447 to ptr, !dbg !370
  %a.ptr51 = inttoptr i64 %r.nat to ptr, !dbg !370
  %call52 = call ptr @vela_str_concat3(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr %a.ptr51), !dbg !370
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !370
  %pkey = alloca i64, align 8, !dbg !370
  store i64 %r.nat53, ptr %pkey, align 8, !dbg !370
    #dbg_declare(ptr %pkey, !338, !DIExpression(), !371)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !365
  %call55 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx54, i64 %r.nat53), !dbg !365
  %ptype = alloca i64, align 8, !dbg !365
  store i64 %call55, ptr %ptype, align 8, !dbg !365
    #dbg_declare(ptr %ptype, !339, !DIExpression(), !372)
  %streq56 = call i64 @str_eq(i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !365
  %strne.cmp57 = icmp eq i64 %streq56, 0, !dbg !365
  %strne58 = zext i1 %strne.cmp57 to i64, !dbg !365
  %cond59 = trunc i64 %strne58 to i1, !dbg !365
  br i1 %cond59, label %then60, label %else61, !dbg !365

merge40:                                          ; preds = %merge62, %then38
  %ifval103 = phi i64 [ %call45, %then38 ], [ %ifval102, %merge62 ], !dbg !365
  br label %for.inc32, !dbg !365

then60:                                           ; preds = %else39
  %typed_args63 = load i64, ptr %typed_args, align 8, !dbg !365
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !365
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !365
  %arg_vals67 = load i64, ptr %arg_vals, align 8, !dbg !365
  %ti68 = load i64, ptr %ti, align 8, !dbg !365
  %idx69 = call i64 @List.__index(i64 %arg_vals67, i64 %ti68), !dbg !365
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !365
  %fget72 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr71), !dbg !365
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !365
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr74), !dbg !365
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !365
  %fget78 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr77), !dbg !365
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !365
  %fget81 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr80), !dbg !365
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !365
  %fget84 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr83), !dbg !365
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !365
  %fget87 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr86), !dbg !365
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !365
  %fget90 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr89), !dbg !365
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !365
  %a.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !365
  %call93 = call i64 @codegen_target_ptr_bits(ptr %a.ptr92), !dbg !365
  %a.ptr94 = inttoptr i64 %call55 to ptr, !dbg !365
  %call95 = call i64 @i64_to_typed_arg(i64 %fget66, i64 %idx69, ptr %a.ptr94, i64 %fget72, i64 %fget75, i64 %fget78, i64 %fget81, i64 %fget84, i64 %fget87, i64 %fget90, i64 %call93), !dbg !365
  %call96 = call i64 @List.push(i64 %typed_args63, i64 %call95), !dbg !365
  br label %merge62, !dbg !365

else61:                                           ; preds = %else39
  %typed_args97 = load i64, ptr %typed_args, align 8, !dbg !365
  %arg_vals98 = load i64, ptr %arg_vals, align 8, !dbg !365
  %ti99 = load i64, ptr %ti, align 8, !dbg !365
  %idx100 = call i64 @List.__index(i64 %arg_vals98, i64 %ti99), !dbg !365
  %call101 = call i64 @List.push(i64 %typed_args97, i64 %idx100), !dbg !365
  br label %merge62, !dbg !365

merge62:                                          ; preds = %else61, %then60
  %ifval102 = phi i64 [ %call96, %then60 ], [ %call101, %else61 ], !dbg !365
  br label %merge40, !dbg !365

or.rhs:                                           ; preds = %for.end33
  %streq111 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !368
  br label %or.merge, !dbg !368

or.merge:                                         ; preds = %or.rhs, %for.end33
  %or = phi i64 [ 1, %for.end33 ], [ %streq111, %or.rhs ], !dbg !368
  %cond112 = trunc i64 %or to i1, !dbg !368
  br i1 %cond112, label %then113, label %else114, !dbg !368

then113:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !373
  br label %merge115, !dbg !373

else114:                                          ; preds = %or.merge
  br label %merge115, !dbg !373

merge115:                                         ; preds = %else114, %then113
  %ifval116 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), %then113 ], [ 0, %else114 ], !dbg !373
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !374
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !374
  %fget119 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr118), !dbg !374
  %fn_val120 = load i64, ptr %fn_val, align 8, !dbg !374
  %typed_args121 = load i64, ptr %typed_args, align 8, !dbg !374
  %call_name122 = load ptr, ptr %call_name, align 8, !dbg !374
  %v.i64123 = ptrtoint ptr %call_name122 to i64, !dbg !374
  %a.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !374
  %call125 = call i64 @vela_build_call(i64 %fget119, i64 %call22, i64 %fn_val120, i64 %typed_args121, ptr %a.ptr124), !dbg !374
  %raw = alloca i64, align 8, !dbg !374
  store i64 %call125, ptr %raw, align 8, !dbg !374
    #dbg_declare(ptr %raw, !342, !DIExpression(), !375)
  %streq126 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !374
  %or.l127 = trunc i64 %streq126 to i1, !dbg !374
  br i1 %or.l127, label %or.merge129, label %or.rhs128, !dbg !374

or.rhs128:                                        ; preds = %merge115
  %streq130 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !374
  br label %or.merge129, !dbg !374

or.merge129:                                      ; preds = %or.rhs128, %merge115
  %or131 = phi i64 [ 1, %merge115 ], [ %streq130, %or.rhs128 ], !dbg !374
  %cond132 = trunc i64 %or131 to i1, !dbg !374
  br i1 %cond132, label %then133, label %else134, !dbg !374

then133:                                          ; preds = %or.merge129
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !376
  %a.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !376
  %call138 = call i64 @codegen_target_ty_size(ptr %a.ptr137), !dbg !376
  %call139 = call i64 @LLVMConstInt(i64 %call138, i64 0, i64 0), !dbg !376
  ret i64 %call139, !dbg !376

else134:                                          ; preds = %or.merge129
  br label %merge135, !dbg !376

merge135:                                         ; preds = %else134
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !364
  %fget142 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr141), !dbg !364
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !364
  %a.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !364
  %call145 = call i64 @codegen_target_ty_size(ptr %a.ptr144), !dbg !364
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !364
  %fget148 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr147), !dbg !364
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !364
  %a.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !364
  %call151 = call i64 @codegen_target_ptr_bits(ptr %a.ptr150), !dbg !364
  %a.ptr152 = inttoptr i64 %call109 to ptr, !dbg !364
  %call153 = call i64 @typed_result_to_i64(i64 %fget142, i64 %call125, ptr %a.ptr152, i64 %call145, i64 %fget148, i64 %call151), !dbg !364
  ret i64 %call153, !dbg !364

then158:                                          ; preds = %merge28
  %fn_val161 = load i64, ptr %fn_val, align 8, !dbg !377
  %call162 = call i64 @LLVMGlobalGetValueType(i64 %fn_val161), !dbg !377
  %actual_fn_ty = alloca i64, align 8, !dbg !377
  store i64 %call162, ptr %actual_fn_ty, align 8, !dbg !377
    #dbg_declare(ptr %actual_fn_ty, !343, !DIExpression(), !378)
  %ne163 = icmp ne i64 %call162, 0, !dbg !377
  %ne.i64164 = zext i1 %ne163 to i64, !dbg !377
  %cond165 = trunc i64 %ne.i64164 to i1, !dbg !377
  br i1 %cond165, label %then166, label %else167, !dbg !377

else159:                                          ; preds = %merge28
  br label %merge160, !dbg !357

merge160:                                         ; preds = %else159, %merge168
  %ifval175 = phi i64 [ 0, %merge168 ], [ 0, %else159 ], !dbg !357
  br label %merge18, !dbg !357

then166:                                          ; preds = %then158
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !357
  %fn_val170 = load i64, ptr %fn_val, align 8, !dbg !357
  %arg_vals171 = load i64, ptr %arg_vals, align 8, !dbg !357
  %a.ptr172 = inttoptr i64 %ctx169 to ptr, !dbg !357
  %a.ptr173 = inttoptr i64 %arg_vals171 to ptr, !dbg !357
  %call174 = call i64 @call_with_actual_fn_type(ptr %a.ptr172, i64 %fn_val170, i64 %call162, ptr %a.ptr173, i64 %call), !dbg !357
  ret i64 %call174, !dbg !357

else167:                                          ; preds = %then158
  br label %merge168, !dbg !357

merge168:                                         ; preds = %else167
  br label %merge160, !dbg !357
}

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

define i64 @codegen_method_call(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !379 {
entry:
  %ctx = alloca ptr, align 8, !dbg !396
  store ptr %0, ptr %ctx, align 8, !dbg !396
  %fn_val = alloca i64, align 8, !dbg !396
  store i64 %1, ptr %fn_val, align 8, !dbg !396
  %fn_name = alloca ptr, align 8, !dbg !396
  store ptr %2, ptr %fn_name, align 8, !dbg !396
  %recv_id = alloca ptr, align 8, !dbg !396
  store ptr %3, ptr %recv_id, align 8, !dbg !396
  %e = alloca ptr, align 8, !dbg !396
  store ptr %4, ptr %e, align 8, !dbg !396
  %arg_vals = alloca i64, align 8, !dbg !404
  %call = call i64 @List.new(), !dbg !404
  store i64 %call, ptr %arg_vals, align 8, !dbg !404
    #dbg_declare(ptr %arg_vals, !381, !DIExpression(), !405)
  %recv_val = alloca i64, align 8, !dbg !406
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !406
  %recv_id2 = load i64, ptr %recv_id, align 8, !dbg !406
  %call3 = call i64 @codegen_ident(i64 %ctx1, i64 %recv_id2), !dbg !406
  store i64 %call3, ptr %recv_val, align 8, !dbg !406
    #dbg_declare(ptr %recv_val, !382, !DIExpression(), !407)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !406
  %eq = icmp eq i64 %recv_val4, 0, !dbg !406
  %eq.i64 = zext i1 %eq to i64, !dbg !406
  %cond = trunc i64 %eq.i64 to i1, !dbg !406
  br i1 %cond, label %then, label %else, !dbg !406

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !408
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !408
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !408
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !408
  store i64 %call7, ptr %recv_val, align 8, !dbg !408
  br label %merge, !dbg !408

else:                                             ; preds = %entry
  br label %merge, !dbg !408

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !408
  %arg_vals8 = load i64, ptr %arg_vals, align 8, !dbg !408
  %recv_val9 = load i64, ptr %recv_val, align 8, !dbg !408
  %call10 = call i64 @List.push(i64 %arg_vals8, i64 %recv_val9), !dbg !408
  %e11 = load i64, ptr %e, align 8, !dbg !409
  %xm.ptr = inttoptr i64 %e11 to ptr, !dbg !409
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !409
  %args = alloca i64, align 8, !dbg !409
  store i64 %fget, ptr %args, align 8, !dbg !409
    #dbg_declare(ptr %args, !383, !DIExpression(), !410)
  %call12 = call i64 @List.len(i64 %fget), !dbg !411
  %arg_count = alloca i64, align 8, !dbg !411
  store i64 %call12, ptr %arg_count, align 8, !dbg !411
    #dbg_declare(ptr %arg_count, !384, !DIExpression(), !412)
  %ai = alloca i64, align 8, !dbg !413
  store i64 0, ptr %ai, align 8, !dbg !413
  br label %for.cond, !dbg !413

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !413
  %cmp = icmp slt i64 %i, %call12, !dbg !413
  br i1 %cmp, label %for.body, label %for.end, !dbg !413

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !414
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !414
  %ai14 = load i64, ptr %ai, align 8, !dbg !414
  %idx = call i64 @List.__index(i64 %fget, i64 %ai14), !dbg !414
  %call15 = call i64 @codegen_expr(i64 %ctx13, i64 %idx), !dbg !414
  store i64 %call15, ptr %arg_val, align 8, !dbg !414
    #dbg_declare(ptr %arg_val, !385, !DIExpression(), !415)
  %arg_val16 = load i64, ptr %arg_val, align 8, !dbg !414
  %eq17 = icmp eq i64 %arg_val16, 0, !dbg !414
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !414
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !414
  br i1 %cond19, label %then20, label %else21, !dbg !414

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %ai, align 8, !dbg !416
  %i.next = add i64 %i.cur, 1, !dbg !416
  store i64 %i.next, ptr %ai, align 8, !dbg !416
  br label %for.cond, !dbg !416

for.end:                                          ; preds = %for.cond
  %add = add i64 %call12, 1, !dbg !417
  %total = alloca i64, align 8, !dbg !417
  store i64 %add, ptr %total, align 8, !dbg !417
    #dbg_declare(ptr %total, !386, !DIExpression(), !418)
  %call31 = call i64 @abi_is_typed(), !dbg !417
  %ne = icmp ne i64 %call31, 0, !dbg !417
  %ne.i64 = zext i1 %ne to i64, !dbg !417
  %and.l = trunc i64 %ne.i64 to i1, !dbg !417
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !417

then20:                                           ; preds = %for.body
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !416
  %a.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !416
  %call25 = call i64 @codegen_target_ty_size(ptr %a.ptr24), !dbg !416
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !416
  store i64 %call26, ptr %arg_val, align 8, !dbg !416
  br label %merge22, !dbg !416

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !416

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !416
  %arg_vals28 = load i64, ptr %arg_vals, align 8, !dbg !416
  %arg_val29 = load i64, ptr %arg_val, align 8, !dbg !416
  %call30 = call i64 @List.push(i64 %arg_vals28, i64 %arg_val29), !dbg !416
  br label %for.inc, !dbg !416

and.rhs:                                          ; preds = %for.end
  %fn_name32 = load ptr, ptr %fn_name, align 8, !dbg !417
  %v.i64 = ptrtoint ptr %fn_name32 to i64, !dbg !417
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !417
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !417
  %strne = zext i1 %strne.cmp to i64, !dbg !417
  %and.r = trunc i64 %strne to i1, !dbg !417
  br label %and.merge, !dbg !417

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !417
  %cond33 = trunc i64 %and to i1, !dbg !417
  br i1 %cond33, label %then34, label %else35, !dbg !417

then34:                                           ; preds = %and.merge
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !419
  %fn_name38 = load ptr, ptr %fn_name, align 8, !dbg !419
  %v.i6439 = ptrtoint ptr %fn_name38 to i64, !dbg !419
  %call40 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx37, i64 %v.i6439), !dbg !419
  %typed_fn_ty = alloca i64, align 8, !dbg !419
  store i64 %call40, ptr %typed_fn_ty, align 8, !dbg !419
    #dbg_declare(ptr %typed_fn_ty, !387, !DIExpression(), !420)
  %ne41 = icmp ne i64 %call40, 0, !dbg !419
  %ne.i6442 = zext i1 %ne41 to i64, !dbg !419
  %cond43 = trunc i64 %ne.i6442 to i1, !dbg !419
  br i1 %cond43, label %then44, label %else45, !dbg !419

else35:                                           ; preds = %and.merge
  br label %merge36, !dbg !421

merge36:                                          ; preds = %else35, %merge178
  %ifval194 = phi i64 [ %ifval193, %merge178 ], [ 0, %else35 ], !dbg !421
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !422
  %a.ptr196 = inttoptr i64 %ctx195 to ptr, !dbg !422
  %call197 = call i64 @codegen_target_ty_size(ptr %a.ptr196), !dbg !422
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !422
  %a.ptr199 = inttoptr i64 %ctx198 to ptr, !dbg !422
  %call200 = call i64 @codegen_target_ty_size(ptr %a.ptr199), !dbg !422
  %call201 = call i64 @vela_make_fn_type_i64(i64 %call197, i64 %call200, i64 %add, i64 0), !dbg !422
  %fn_ty = alloca i64, align 8, !dbg !422
  store i64 %call201, ptr %fn_ty, align 8, !dbg !422
    #dbg_declare(ptr %fn_ty, !395, !DIExpression(), !423)
  %ctx202 = load i64, ptr %ctx, align 8, !dbg !424
  %xm.ptr203 = inttoptr i64 %ctx202 to ptr, !dbg !424
  %fget204 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr203), !dbg !424
  %fn_val205 = load i64, ptr %fn_val, align 8, !dbg !424
  %arg_vals206 = load i64, ptr %arg_vals, align 8, !dbg !424
  %call207 = call i64 @vela_build_call(i64 %fget204, i64 %call201, i64 %fn_val205, i64 %arg_vals206, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !424
  ret i64 %call207, !dbg !424

then44:                                           ; preds = %then34
  %typed_args = alloca i64, align 8, !dbg !425
  %call47 = call i64 @List.new(), !dbg !425
  store i64 %call47, ptr %typed_args, align 8, !dbg !425
    #dbg_declare(ptr %typed_args, !388, !DIExpression(), !426)
  %ti = alloca i64, align 8, !dbg !427
  store i64 0, ptr %ti, align 8, !dbg !427
  br label %for.cond48, !dbg !427

else45:                                           ; preds = %then34
  br label %merge46, !dbg !428

merge46:                                          ; preds = %else45
  %fn_val172 = load i64, ptr %fn_val, align 8, !dbg !428
  %ne173 = icmp ne i64 %fn_val172, 0, !dbg !428
  %ne.i64174 = zext i1 %ne173 to i64, !dbg !428
  %cond175 = trunc i64 %ne.i64174 to i1, !dbg !428
  br i1 %cond175, label %then176, label %else177, !dbg !428

for.cond48:                                       ; preds = %for.inc50, %then44
  %i52 = load i64, ptr %ti, align 8, !dbg !427
  %cmp53 = icmp slt i64 %i52, %add, !dbg !427
  br i1 %cmp53, label %for.body49, label %for.end51, !dbg !427

for.body49:                                       ; preds = %for.cond48
  %ti54 = load i64, ptr %ti, align 8, !dbg !427
  %ge = icmp sge i64 %ti54, 10, !dbg !427
  %ge.i64 = zext i1 %ge to i64, !dbg !427
  %cond55 = trunc i64 %ge.i64 to i1, !dbg !427
  br i1 %cond55, label %then56, label %else57, !dbg !427

for.inc50:                                        ; preds = %merge58
  %i.cur122 = load i64, ptr %ti, align 8, !dbg !429
  %i.next123 = add i64 %i.cur122, 1, !dbg !429
  store i64 %i.next123, ptr %ti, align 8, !dbg !429
  br label %for.cond48, !dbg !429

for.end51:                                        ; preds = %for.cond48
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !430
  %fn_name125 = load ptr, ptr %fn_name, align 8, !dbg !430
  %v.i64126 = ptrtoint ptr %fn_name125 to i64, !dbg !430
  %call127 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx124, i64 %v.i64126), !dbg !430
  %ret_type = alloca i64, align 8, !dbg !430
  store i64 %call127, ptr %ret_type, align 8, !dbg !430
    #dbg_declare(ptr %ret_type, !391, !DIExpression(), !431)
  %call_name = alloca ptr, align 8, !dbg !432
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !432
    #dbg_declare(ptr %call_name, !392, !DIExpression(), !433)
  %streq128 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !432
  %or.l = trunc i64 %streq128 to i1, !dbg !432
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !432

then56:                                           ; preds = %for.body49
  %typed_args59 = load i64, ptr %typed_args, align 8, !dbg !427
  %arg_vals60 = load i64, ptr %arg_vals, align 8, !dbg !427
  %ti61 = load i64, ptr %ti, align 8, !dbg !427
  %idx62 = call i64 @List.__index(i64 %arg_vals60, i64 %ti61), !dbg !427
  %call63 = call i64 @List.push(i64 %typed_args59, i64 %idx62), !dbg !427
  br label %merge58, !dbg !427

else57:                                           ; preds = %for.body49
  %fn_name64 = load ptr, ptr %fn_name, align 8, !dbg !434
  %v.i6465 = ptrtoint ptr %fn_name64 to i64, !dbg !434
  %ti66 = load i64, ptr %ti, align 8, !dbg !434
  %call67 = call ptr @digit_str(i64 %ti66), !dbg !434
  %r.nat = ptrtoint ptr %call67 to i64, !dbg !434
  %a.ptr68 = inttoptr i64 %v.i6465 to ptr, !dbg !434
  %a.ptr69 = inttoptr i64 %r.nat to ptr, !dbg !434
  %call70 = call ptr @vela_str_concat3(ptr %a.ptr68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), ptr %a.ptr69), !dbg !434
  %r.nat71 = ptrtoint ptr %call70 to i64, !dbg !434
  %pkey = alloca i64, align 8, !dbg !434
  store i64 %r.nat71, ptr %pkey, align 8, !dbg !434
    #dbg_declare(ptr %pkey, !389, !DIExpression(), !435)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !429
  %call73 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx72, i64 %r.nat71), !dbg !429
  %ptype = alloca i64, align 8, !dbg !429
  store i64 %call73, ptr %ptype, align 8, !dbg !429
    #dbg_declare(ptr %ptype, !390, !DIExpression(), !436)
  %streq74 = call i64 @str_eq(i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !429
  %strne.cmp75 = icmp eq i64 %streq74, 0, !dbg !429
  %strne76 = zext i1 %strne.cmp75 to i64, !dbg !429
  %cond77 = trunc i64 %strne76 to i1, !dbg !429
  br i1 %cond77, label %then78, label %else79, !dbg !429

merge58:                                          ; preds = %merge80, %then56
  %ifval121 = phi i64 [ %call63, %then56 ], [ %ifval120, %merge80 ], !dbg !429
  br label %for.inc50, !dbg !429

then78:                                           ; preds = %else57
  %typed_args81 = load i64, ptr %typed_args, align 8, !dbg !429
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !429
  %fget84 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr83), !dbg !429
  %arg_vals85 = load i64, ptr %arg_vals, align 8, !dbg !429
  %ti86 = load i64, ptr %ti, align 8, !dbg !429
  %idx87 = call i64 @List.__index(i64 %arg_vals85, i64 %ti86), !dbg !429
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !429
  %fget90 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr89), !dbg !429
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !429
  %fget93 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr92), !dbg !429
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !429
  %fget96 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr95), !dbg !429
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !429
  %fget99 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr98), !dbg !429
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr101 = inttoptr i64 %ctx100 to ptr, !dbg !429
  %fget102 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr101), !dbg !429
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !429
  %fget105 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr104), !dbg !429
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !429
  %xm.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !429
  %fget108 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr107), !dbg !429
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !429
  %a.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !429
  %call111 = call i64 @codegen_target_ptr_bits(ptr %a.ptr110), !dbg !429
  %a.ptr112 = inttoptr i64 %call73 to ptr, !dbg !429
  %call113 = call i64 @i64_to_typed_arg(i64 %fget84, i64 %idx87, ptr %a.ptr112, i64 %fget90, i64 %fget93, i64 %fget96, i64 %fget99, i64 %fget102, i64 %fget105, i64 %fget108, i64 %call111), !dbg !429
  %call114 = call i64 @List.push(i64 %typed_args81, i64 %call113), !dbg !429
  br label %merge80, !dbg !429

else79:                                           ; preds = %else57
  %typed_args115 = load i64, ptr %typed_args, align 8, !dbg !429
  %arg_vals116 = load i64, ptr %arg_vals, align 8, !dbg !429
  %ti117 = load i64, ptr %ti, align 8, !dbg !429
  %idx118 = call i64 @List.__index(i64 %arg_vals116, i64 %ti117), !dbg !429
  %call119 = call i64 @List.push(i64 %typed_args115, i64 %idx118), !dbg !429
  br label %merge80, !dbg !429

merge80:                                          ; preds = %else79, %then78
  %ifval120 = phi i64 [ %call114, %then78 ], [ %call119, %else79 ], !dbg !429
  br label %merge58, !dbg !429

or.rhs:                                           ; preds = %for.end51
  %streq129 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !432
  br label %or.merge, !dbg !432

or.merge:                                         ; preds = %or.rhs, %for.end51
  %or = phi i64 [ 1, %for.end51 ], [ %streq129, %or.rhs ], !dbg !432
  %cond130 = trunc i64 %or to i1, !dbg !432
  br i1 %cond130, label %then131, label %else132, !dbg !432

then131:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !437
  br label %merge133, !dbg !437

else132:                                          ; preds = %or.merge
  br label %merge133, !dbg !437

merge133:                                         ; preds = %else132, %then131
  %ifval134 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), %then131 ], [ 0, %else132 ], !dbg !437
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !438
  %xm.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !438
  %fget137 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr136), !dbg !438
  %fn_val138 = load i64, ptr %fn_val, align 8, !dbg !438
  %typed_args139 = load i64, ptr %typed_args, align 8, !dbg !438
  %call_name140 = load ptr, ptr %call_name, align 8, !dbg !438
  %v.i64141 = ptrtoint ptr %call_name140 to i64, !dbg !438
  %a.ptr142 = inttoptr i64 %v.i64141 to ptr, !dbg !438
  %call143 = call i64 @vela_build_call(i64 %fget137, i64 %call40, i64 %fn_val138, i64 %typed_args139, ptr %a.ptr142), !dbg !438
  %raw = alloca i64, align 8, !dbg !438
  store i64 %call143, ptr %raw, align 8, !dbg !438
    #dbg_declare(ptr %raw, !393, !DIExpression(), !439)
  %streq144 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !438
  %or.l145 = trunc i64 %streq144 to i1, !dbg !438
  br i1 %or.l145, label %or.merge147, label %or.rhs146, !dbg !438

or.rhs146:                                        ; preds = %merge133
  %streq148 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !438
  br label %or.merge147, !dbg !438

or.merge147:                                      ; preds = %or.rhs146, %merge133
  %or149 = phi i64 [ 1, %merge133 ], [ %streq148, %or.rhs146 ], !dbg !438
  %cond150 = trunc i64 %or149 to i1, !dbg !438
  br i1 %cond150, label %then151, label %else152, !dbg !438

then151:                                          ; preds = %or.merge147
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !440
  %a.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !440
  %call156 = call i64 @codegen_target_ty_size(ptr %a.ptr155), !dbg !440
  %call157 = call i64 @LLVMConstInt(i64 %call156, i64 0, i64 0), !dbg !440
  ret i64 %call157, !dbg !440

else152:                                          ; preds = %or.merge147
  br label %merge153, !dbg !440

merge153:                                         ; preds = %else152
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !428
  %fget160 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr159), !dbg !428
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !428
  %a.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !428
  %call163 = call i64 @codegen_target_ty_size(ptr %a.ptr162), !dbg !428
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !428
  %fget166 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr165), !dbg !428
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !428
  %a.ptr168 = inttoptr i64 %ctx167 to ptr, !dbg !428
  %call169 = call i64 @codegen_target_ptr_bits(ptr %a.ptr168), !dbg !428
  %a.ptr170 = inttoptr i64 %call127 to ptr, !dbg !428
  %call171 = call i64 @typed_result_to_i64(i64 %fget160, i64 %call143, ptr %a.ptr170, i64 %call163, i64 %fget166, i64 %call169), !dbg !428
  ret i64 %call171, !dbg !428

then176:                                          ; preds = %merge46
  %fn_val179 = load i64, ptr %fn_val, align 8, !dbg !441
  %call180 = call i64 @LLVMGlobalGetValueType(i64 %fn_val179), !dbg !441
  %actual_fn_ty = alloca i64, align 8, !dbg !441
  store i64 %call180, ptr %actual_fn_ty, align 8, !dbg !441
    #dbg_declare(ptr %actual_fn_ty, !394, !DIExpression(), !442)
  %ne181 = icmp ne i64 %call180, 0, !dbg !441
  %ne.i64182 = zext i1 %ne181 to i64, !dbg !441
  %cond183 = trunc i64 %ne.i64182 to i1, !dbg !441
  br i1 %cond183, label %then184, label %else185, !dbg !441

else177:                                          ; preds = %merge46
  br label %merge178, !dbg !421

merge178:                                         ; preds = %else177, %merge186
  %ifval193 = phi i64 [ 0, %merge186 ], [ 0, %else177 ], !dbg !421
  br label %merge36, !dbg !421

then184:                                          ; preds = %then176
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !421
  %fn_val188 = load i64, ptr %fn_val, align 8, !dbg !421
  %arg_vals189 = load i64, ptr %arg_vals, align 8, !dbg !421
  %a.ptr190 = inttoptr i64 %ctx187 to ptr, !dbg !421
  %a.ptr191 = inttoptr i64 %arg_vals189 to ptr, !dbg !421
  %call192 = call i64 @call_with_actual_fn_type(ptr %a.ptr190, i64 %fn_val188, i64 %call180, ptr %a.ptr191, i64 %add), !dbg !421
  ret i64 %call192, !dbg !421

else185:                                          ; preds = %then176
  br label %merge186, !dbg !421

merge186:                                         ; preds = %else185
  br label %merge178, !dbg !421
}

declare i64 @auto_declare_fn(i64, i64, i64)

declare i64 @guess_receiver_type(i64, i64, i64)

declare i64 @resolve_guessed_method(i64, i64, i64, i64)

declare i64 @expr_is_string(i64, i64)

define i64 @codegen_method_call_expr(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !443 {
entry:
  %ctx = alloca ptr, align 8, !dbg !424
  store ptr %0, ptr %ctx, align 8, !dbg !424
  %fn_val = alloca i64, align 8, !dbg !424
  store i64 %1, ptr %fn_val, align 8, !dbg !424
  %fn_name = alloca ptr, align 8, !dbg !424
  store ptr %2, ptr %fn_name, align 8, !dbg !424
  %recv_expr = alloca ptr, align 8, !dbg !424
  store ptr %3, ptr %recv_expr, align 8, !dbg !424
  %e = alloca ptr, align 8, !dbg !424
  store ptr %4, ptr %e, align 8, !dbg !424
  %arg_vals = alloca i64, align 8, !dbg !460
  %call = call i64 @List.new(), !dbg !460
  store i64 %call, ptr %arg_vals, align 8, !dbg !460
    #dbg_declare(ptr %arg_vals, !445, !DIExpression(), !461)
  %recv_val = alloca i64, align 8, !dbg !462
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !462
  %recv_expr2 = load ptr, ptr %recv_expr, align 8, !dbg !462
  %v.i64 = ptrtoint ptr %recv_expr2 to i64, !dbg !462
  %call3 = call i64 @codegen_expr(i64 %ctx1, i64 %v.i64), !dbg !462
  store i64 %call3, ptr %recv_val, align 8, !dbg !462
    #dbg_declare(ptr %recv_val, !446, !DIExpression(), !463)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !462
  %eq = icmp eq i64 %recv_val4, 0, !dbg !462
  %eq.i64 = zext i1 %eq to i64, !dbg !462
  %cond = trunc i64 %eq.i64 to i1, !dbg !462
  br i1 %cond, label %then, label %else, !dbg !462

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !464
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !464
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !464
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !464
  store i64 %call7, ptr %recv_val, align 8, !dbg !464
  br label %merge, !dbg !464

else:                                             ; preds = %entry
  br label %merge, !dbg !464

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !464
  %arg_vals8 = load i64, ptr %arg_vals, align 8, !dbg !464
  %recv_val9 = load i64, ptr %recv_val, align 8, !dbg !464
  %call10 = call i64 @List.push(i64 %arg_vals8, i64 %recv_val9), !dbg !464
  %e11 = load i64, ptr %e, align 8, !dbg !465
  %xm.ptr = inttoptr i64 %e11 to ptr, !dbg !465
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !465
  %args = alloca i64, align 8, !dbg !465
  store i64 %fget, ptr %args, align 8, !dbg !465
    #dbg_declare(ptr %args, !447, !DIExpression(), !466)
  %call12 = call i64 @List.len(i64 %fget), !dbg !467
  %arg_count = alloca i64, align 8, !dbg !467
  store i64 %call12, ptr %arg_count, align 8, !dbg !467
    #dbg_declare(ptr %arg_count, !448, !DIExpression(), !468)
  %ai = alloca i64, align 8, !dbg !469
  store i64 0, ptr %ai, align 8, !dbg !469
  br label %for.cond, !dbg !469

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !469
  %cmp = icmp slt i64 %i, %call12, !dbg !469
  br i1 %cmp, label %for.body, label %for.end, !dbg !469

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !470
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !470
  %ai14 = load i64, ptr %ai, align 8, !dbg !470
  %idx = call i64 @List.__index(i64 %fget, i64 %ai14), !dbg !470
  %call15 = call i64 @codegen_expr(i64 %ctx13, i64 %idx), !dbg !470
  store i64 %call15, ptr %arg_val, align 8, !dbg !470
    #dbg_declare(ptr %arg_val, !449, !DIExpression(), !471)
  %arg_val16 = load i64, ptr %arg_val, align 8, !dbg !470
  %eq17 = icmp eq i64 %arg_val16, 0, !dbg !470
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !470
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !470
  br i1 %cond19, label %then20, label %else21, !dbg !470

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %ai, align 8, !dbg !472
  %i.next = add i64 %i.cur, 1, !dbg !472
  store i64 %i.next, ptr %ai, align 8, !dbg !472
  br label %for.cond, !dbg !472

for.end:                                          ; preds = %for.cond
  %add = add i64 %call12, 1, !dbg !473
  %total = alloca i64, align 8, !dbg !473
  store i64 %add, ptr %total, align 8, !dbg !473
    #dbg_declare(ptr %total, !450, !DIExpression(), !474)
  %call31 = call i64 @abi_is_typed(), !dbg !473
  %ne = icmp ne i64 %call31, 0, !dbg !473
  %ne.i64 = zext i1 %ne to i64, !dbg !473
  %and.l = trunc i64 %ne.i64 to i1, !dbg !473
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !473

then20:                                           ; preds = %for.body
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !472
  %a.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !472
  %call25 = call i64 @codegen_target_ty_size(ptr %a.ptr24), !dbg !472
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !472
  store i64 %call26, ptr %arg_val, align 8, !dbg !472
  br label %merge22, !dbg !472

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !472

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !472
  %arg_vals28 = load i64, ptr %arg_vals, align 8, !dbg !472
  %arg_val29 = load i64, ptr %arg_val, align 8, !dbg !472
  %call30 = call i64 @List.push(i64 %arg_vals28, i64 %arg_val29), !dbg !472
  br label %for.inc, !dbg !472

and.rhs:                                          ; preds = %for.end
  %fn_name32 = load ptr, ptr %fn_name, align 8, !dbg !473
  %v.i6433 = ptrtoint ptr %fn_name32 to i64, !dbg !473
  %streq = call i64 @str_eq(i64 %v.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !473
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !473
  %strne = zext i1 %strne.cmp to i64, !dbg !473
  %and.r = trunc i64 %strne to i1, !dbg !473
  br label %and.merge, !dbg !473

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !473
  %cond34 = trunc i64 %and to i1, !dbg !473
  br i1 %cond34, label %then35, label %else36, !dbg !473

then35:                                           ; preds = %and.merge
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !475
  %fn_name39 = load ptr, ptr %fn_name, align 8, !dbg !475
  %v.i6440 = ptrtoint ptr %fn_name39 to i64, !dbg !475
  %call41 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx38, i64 %v.i6440), !dbg !475
  %typed_fn_ty = alloca i64, align 8, !dbg !475
  store i64 %call41, ptr %typed_fn_ty, align 8, !dbg !475
    #dbg_declare(ptr %typed_fn_ty, !451, !DIExpression(), !476)
  %ne42 = icmp ne i64 %call41, 0, !dbg !475
  %ne.i6443 = zext i1 %ne42 to i64, !dbg !475
  %cond44 = trunc i64 %ne.i6443 to i1, !dbg !475
  br i1 %cond44, label %then45, label %else46, !dbg !475

else36:                                           ; preds = %and.merge
  br label %merge37, !dbg !477

merge37:                                          ; preds = %else36, %merge179
  %ifval195 = phi i64 [ %ifval194, %merge179 ], [ 0, %else36 ], !dbg !477
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !478
  %a.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !478
  %call198 = call i64 @codegen_target_ty_size(ptr %a.ptr197), !dbg !478
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !478
  %a.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !478
  %call201 = call i64 @codegen_target_ty_size(ptr %a.ptr200), !dbg !478
  %call202 = call i64 @vela_make_fn_type_i64(i64 %call198, i64 %call201, i64 %add, i64 0), !dbg !478
  %fn_ty = alloca i64, align 8, !dbg !478
  store i64 %call202, ptr %fn_ty, align 8, !dbg !478
    #dbg_declare(ptr %fn_ty, !459, !DIExpression(), !479)
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !480
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !480
  %fget205 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr204), !dbg !480
  %fn_val206 = load i64, ptr %fn_val, align 8, !dbg !480
  %arg_vals207 = load i64, ptr %arg_vals, align 8, !dbg !480
  %call208 = call i64 @vela_build_call(i64 %fget205, i64 %call202, i64 %fn_val206, i64 %arg_vals207, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !480
  ret i64 %call208, !dbg !480

then45:                                           ; preds = %then35
  %typed_args = alloca i64, align 8, !dbg !481
  %call48 = call i64 @List.new(), !dbg !481
  store i64 %call48, ptr %typed_args, align 8, !dbg !481
    #dbg_declare(ptr %typed_args, !452, !DIExpression(), !482)
  %ti = alloca i64, align 8, !dbg !483
  store i64 0, ptr %ti, align 8, !dbg !483
  br label %for.cond49, !dbg !483

else46:                                           ; preds = %then35
  br label %merge47, !dbg !484

merge47:                                          ; preds = %else46
  %fn_val173 = load i64, ptr %fn_val, align 8, !dbg !484
  %ne174 = icmp ne i64 %fn_val173, 0, !dbg !484
  %ne.i64175 = zext i1 %ne174 to i64, !dbg !484
  %cond176 = trunc i64 %ne.i64175 to i1, !dbg !484
  br i1 %cond176, label %then177, label %else178, !dbg !484

for.cond49:                                       ; preds = %for.inc51, %then45
  %i53 = load i64, ptr %ti, align 8, !dbg !483
  %cmp54 = icmp slt i64 %i53, %add, !dbg !483
  br i1 %cmp54, label %for.body50, label %for.end52, !dbg !483

for.body50:                                       ; preds = %for.cond49
  %ti55 = load i64, ptr %ti, align 8, !dbg !483
  %ge = icmp sge i64 %ti55, 10, !dbg !483
  %ge.i64 = zext i1 %ge to i64, !dbg !483
  %cond56 = trunc i64 %ge.i64 to i1, !dbg !483
  br i1 %cond56, label %then57, label %else58, !dbg !483

for.inc51:                                        ; preds = %merge59
  %i.cur123 = load i64, ptr %ti, align 8, !dbg !485
  %i.next124 = add i64 %i.cur123, 1, !dbg !485
  store i64 %i.next124, ptr %ti, align 8, !dbg !485
  br label %for.cond49, !dbg !485

for.end52:                                        ; preds = %for.cond49
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !486
  %fn_name126 = load ptr, ptr %fn_name, align 8, !dbg !486
  %v.i64127 = ptrtoint ptr %fn_name126 to i64, !dbg !486
  %call128 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx125, i64 %v.i64127), !dbg !486
  %ret_type = alloca i64, align 8, !dbg !486
  store i64 %call128, ptr %ret_type, align 8, !dbg !486
    #dbg_declare(ptr %ret_type, !455, !DIExpression(), !487)
  %call_name = alloca ptr, align 8, !dbg !488
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !488
    #dbg_declare(ptr %call_name, !456, !DIExpression(), !489)
  %streq129 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !488
  %or.l = trunc i64 %streq129 to i1, !dbg !488
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !488

then57:                                           ; preds = %for.body50
  %typed_args60 = load i64, ptr %typed_args, align 8, !dbg !483
  %arg_vals61 = load i64, ptr %arg_vals, align 8, !dbg !483
  %ti62 = load i64, ptr %ti, align 8, !dbg !483
  %idx63 = call i64 @List.__index(i64 %arg_vals61, i64 %ti62), !dbg !483
  %call64 = call i64 @List.push(i64 %typed_args60, i64 %idx63), !dbg !483
  br label %merge59, !dbg !483

else58:                                           ; preds = %for.body50
  %fn_name65 = load ptr, ptr %fn_name, align 8, !dbg !490
  %v.i6466 = ptrtoint ptr %fn_name65 to i64, !dbg !490
  %ti67 = load i64, ptr %ti, align 8, !dbg !490
  %call68 = call ptr @digit_str(i64 %ti67), !dbg !490
  %r.nat = ptrtoint ptr %call68 to i64, !dbg !490
  %a.ptr69 = inttoptr i64 %v.i6466 to ptr, !dbg !490
  %a.ptr70 = inttoptr i64 %r.nat to ptr, !dbg !490
  %call71 = call ptr @vela_str_concat3(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), ptr %a.ptr70), !dbg !490
  %r.nat72 = ptrtoint ptr %call71 to i64, !dbg !490
  %pkey = alloca i64, align 8, !dbg !490
  store i64 %r.nat72, ptr %pkey, align 8, !dbg !490
    #dbg_declare(ptr %pkey, !453, !DIExpression(), !491)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !485
  %call74 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx73, i64 %r.nat72), !dbg !485
  %ptype = alloca i64, align 8, !dbg !485
  store i64 %call74, ptr %ptype, align 8, !dbg !485
    #dbg_declare(ptr %ptype, !454, !DIExpression(), !492)
  %streq75 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !485
  %strne.cmp76 = icmp eq i64 %streq75, 0, !dbg !485
  %strne77 = zext i1 %strne.cmp76 to i64, !dbg !485
  %cond78 = trunc i64 %strne77 to i1, !dbg !485
  br i1 %cond78, label %then79, label %else80, !dbg !485

merge59:                                          ; preds = %merge81, %then57
  %ifval122 = phi i64 [ %call64, %then57 ], [ %ifval121, %merge81 ], !dbg !485
  br label %for.inc51, !dbg !485

then79:                                           ; preds = %else58
  %typed_args82 = load i64, ptr %typed_args, align 8, !dbg !485
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !485
  %fget85 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr84), !dbg !485
  %arg_vals86 = load i64, ptr %arg_vals, align 8, !dbg !485
  %ti87 = load i64, ptr %ti, align 8, !dbg !485
  %idx88 = call i64 @List.__index(i64 %arg_vals86, i64 %ti87), !dbg !485
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !485
  %fget91 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr90), !dbg !485
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !485
  %fget94 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr93), !dbg !485
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !485
  %fget97 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr96), !dbg !485
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !485
  %fget100 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr99), !dbg !485
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !485
  %fget103 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr102), !dbg !485
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !485
  %fget106 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr105), !dbg !485
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !485
  %fget109 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr108), !dbg !485
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !485
  %a.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !485
  %call112 = call i64 @codegen_target_ptr_bits(ptr %a.ptr111), !dbg !485
  %a.ptr113 = inttoptr i64 %call74 to ptr, !dbg !485
  %call114 = call i64 @i64_to_typed_arg(i64 %fget85, i64 %idx88, ptr %a.ptr113, i64 %fget91, i64 %fget94, i64 %fget97, i64 %fget100, i64 %fget103, i64 %fget106, i64 %fget109, i64 %call112), !dbg !485
  %call115 = call i64 @List.push(i64 %typed_args82, i64 %call114), !dbg !485
  br label %merge81, !dbg !485

else80:                                           ; preds = %else58
  %typed_args116 = load i64, ptr %typed_args, align 8, !dbg !485
  %arg_vals117 = load i64, ptr %arg_vals, align 8, !dbg !485
  %ti118 = load i64, ptr %ti, align 8, !dbg !485
  %idx119 = call i64 @List.__index(i64 %arg_vals117, i64 %ti118), !dbg !485
  %call120 = call i64 @List.push(i64 %typed_args116, i64 %idx119), !dbg !485
  br label %merge81, !dbg !485

merge81:                                          ; preds = %else80, %then79
  %ifval121 = phi i64 [ %call115, %then79 ], [ %call120, %else80 ], !dbg !485
  br label %merge59, !dbg !485

or.rhs:                                           ; preds = %for.end52
  %streq130 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !488
  br label %or.merge, !dbg !488

or.merge:                                         ; preds = %or.rhs, %for.end52
  %or = phi i64 [ 1, %for.end52 ], [ %streq130, %or.rhs ], !dbg !488
  %cond131 = trunc i64 %or to i1, !dbg !488
  br i1 %cond131, label %then132, label %else133, !dbg !488

then132:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !493
  br label %merge134, !dbg !493

else133:                                          ; preds = %or.merge
  br label %merge134, !dbg !493

merge134:                                         ; preds = %else133, %then132
  %ifval135 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), %then132 ], [ 0, %else133 ], !dbg !493
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !494
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !494
  %fget138 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr137), !dbg !494
  %fn_val139 = load i64, ptr %fn_val, align 8, !dbg !494
  %typed_args140 = load i64, ptr %typed_args, align 8, !dbg !494
  %call_name141 = load ptr, ptr %call_name, align 8, !dbg !494
  %v.i64142 = ptrtoint ptr %call_name141 to i64, !dbg !494
  %a.ptr143 = inttoptr i64 %v.i64142 to ptr, !dbg !494
  %call144 = call i64 @vela_build_call(i64 %fget138, i64 %call41, i64 %fn_val139, i64 %typed_args140, ptr %a.ptr143), !dbg !494
  %raw = alloca i64, align 8, !dbg !494
  store i64 %call144, ptr %raw, align 8, !dbg !494
    #dbg_declare(ptr %raw, !457, !DIExpression(), !495)
  %streq145 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !494
  %or.l146 = trunc i64 %streq145 to i1, !dbg !494
  br i1 %or.l146, label %or.merge148, label %or.rhs147, !dbg !494

or.rhs147:                                        ; preds = %merge134
  %streq149 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !494
  br label %or.merge148, !dbg !494

or.merge148:                                      ; preds = %or.rhs147, %merge134
  %or150 = phi i64 [ 1, %merge134 ], [ %streq149, %or.rhs147 ], !dbg !494
  %cond151 = trunc i64 %or150 to i1, !dbg !494
  br i1 %cond151, label %then152, label %else153, !dbg !494

then152:                                          ; preds = %or.merge148
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !496
  %a.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !496
  %call157 = call i64 @codegen_target_ty_size(ptr %a.ptr156), !dbg !496
  %call158 = call i64 @LLVMConstInt(i64 %call157, i64 0, i64 0), !dbg !496
  ret i64 %call158, !dbg !496

else153:                                          ; preds = %or.merge148
  br label %merge154, !dbg !496

merge154:                                         ; preds = %else153
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !484
  %fget161 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr160), !dbg !484
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !484
  %a.ptr163 = inttoptr i64 %ctx162 to ptr, !dbg !484
  %call164 = call i64 @codegen_target_ty_size(ptr %a.ptr163), !dbg !484
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !484
  %fget167 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr166), !dbg !484
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !484
  %a.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !484
  %call170 = call i64 @codegen_target_ptr_bits(ptr %a.ptr169), !dbg !484
  %a.ptr171 = inttoptr i64 %call128 to ptr, !dbg !484
  %call172 = call i64 @typed_result_to_i64(i64 %fget161, i64 %call144, ptr %a.ptr171, i64 %call164, i64 %fget167, i64 %call170), !dbg !484
  ret i64 %call172, !dbg !484

then177:                                          ; preds = %merge47
  %fn_val180 = load i64, ptr %fn_val, align 8, !dbg !497
  %call181 = call i64 @LLVMGlobalGetValueType(i64 %fn_val180), !dbg !497
  %actual_fn_ty = alloca i64, align 8, !dbg !497
  store i64 %call181, ptr %actual_fn_ty, align 8, !dbg !497
    #dbg_declare(ptr %actual_fn_ty, !458, !DIExpression(), !498)
  %ne182 = icmp ne i64 %call181, 0, !dbg !497
  %ne.i64183 = zext i1 %ne182 to i64, !dbg !497
  %cond184 = trunc i64 %ne.i64183 to i1, !dbg !497
  br i1 %cond184, label %then185, label %else186, !dbg !497

else178:                                          ; preds = %merge47
  br label %merge179, !dbg !477

merge179:                                         ; preds = %else178, %merge187
  %ifval194 = phi i64 [ 0, %merge187 ], [ 0, %else178 ], !dbg !477
  br label %merge37, !dbg !477

then185:                                          ; preds = %then177
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !477
  %fn_val189 = load i64, ptr %fn_val, align 8, !dbg !477
  %arg_vals190 = load i64, ptr %arg_vals, align 8, !dbg !477
  %a.ptr191 = inttoptr i64 %ctx188 to ptr, !dbg !477
  %a.ptr192 = inttoptr i64 %arg_vals190 to ptr, !dbg !477
  %call193 = call i64 @call_with_actual_fn_type(ptr %a.ptr191, i64 %fn_val189, i64 %call181, ptr %a.ptr192, i64 %add), !dbg !477
  ret i64 %call193, !dbg !477

else186:                                          ; preds = %then177
  br label %merge187, !dbg !477

merge187:                                         ; preds = %else186
  br label %merge179, !dbg !477
}

declare i64 @infer_field_expr_type(i64, i64)

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @CodegenCtx.lookup_fn_type(i64, i64)

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.__field_get_ty_i16(i64)

declare i64 @CodegenCtx.__field_get_ty_i32(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @CodegenCtx.__field_get_ty_f64(i64)

define i64 @call_with_actual_fn_type(ptr %0, i64 %1, i64 %2, ptr %3, i64 %4) !dbg !397 {
entry:
  %ctx = alloca ptr, align 8, !dbg !360
  store ptr %0, ptr %ctx, align 8, !dbg !360
  %fn_val = alloca i64, align 8, !dbg !360
  store i64 %1, ptr %fn_val, align 8, !dbg !360
  %actual_fn_ty = alloca i64, align 8, !dbg !360
  store i64 %2, ptr %actual_fn_ty, align 8, !dbg !360
  %arg_vals = alloca ptr, align 8, !dbg !360
  store ptr %3, ptr %arg_vals, align 8, !dbg !360
  %total = alloca i64, align 8, !dbg !360
  store i64 %4, ptr %total, align 8, !dbg !360
  %typed_args = alloca i64, align 8, !dbg !499
  %call = call i64 @List.new(), !dbg !499
  store i64 %call, ptr %typed_args, align 8, !dbg !499
    #dbg_declare(ptr %typed_args, !399, !DIExpression(), !500)
  %total1 = load i64, ptr %total, align 8, !dbg !501
  %ti = alloca i64, align 8, !dbg !501
  store i64 0, ptr %ti, align 8, !dbg !501
  br label %for.cond, !dbg !501

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ti, align 8, !dbg !501
  %cmp = icmp slt i64 %i, %total1, !dbg !501
  br i1 %cmp, label %for.body, label %for.end, !dbg !501

for.body:                                         ; preds = %for.cond
  %actual_fn_ty2 = load i64, ptr %actual_fn_ty, align 8, !dbg !502
  %ti3 = load i64, ptr %ti, align 8, !dbg !502
  %call4 = call i64 @vela_fn_type_get_param_type(i64 %actual_fn_ty2, i64 %ti3), !dbg !502
  %param_ty = alloca i64, align 8, !dbg !502
  store i64 %call4, ptr %param_ty, align 8, !dbg !502
    #dbg_declare(ptr %param_ty, !400, !DIExpression(), !503)
  %eq = icmp eq i64 %call4, 0, !dbg !502
  %eq.i64 = zext i1 %eq to i64, !dbg !502
  %cond = trunc i64 %eq.i64 to i1, !dbg !502
  br i1 %cond, label %then, label %else, !dbg !502

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ti, align 8, !dbg !502
  %i.next = add i64 %i.cur, 1, !dbg !502
  store i64 %i.next, ptr %ti, align 8, !dbg !502
  br label %for.cond, !dbg !502

for.end:                                          ; preds = %for.cond
  %actual_fn_ty122 = load i64, ptr %actual_fn_ty, align 8, !dbg !504
  %call123 = call i64 @LLVMGetReturnType(i64 %actual_fn_ty122), !dbg !504
  %actual_ret_ty = alloca i64, align 8, !dbg !504
  store i64 %call123, ptr %actual_ret_ty, align 8, !dbg !504
    #dbg_declare(ptr %actual_ret_ty, !401, !DIExpression(), !505)
  %call_name = alloca ptr, align 8, !dbg !506
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !506
    #dbg_declare(ptr %call_name, !402, !DIExpression(), !507)
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !506
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !506
  %fget126 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr125), !dbg !506
  %eq127 = icmp eq i64 %call123, %fget126, !dbg !506
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !506
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !506
  br i1 %cond129, label %then130, label %else131, !dbg !506

then:                                             ; preds = %for.body
  %typed_args5 = load i64, ptr %typed_args, align 8, !dbg !502
  %arg_vals6 = load i64, ptr %arg_vals, align 8, !dbg !502
  %ti7 = load i64, ptr %ti, align 8, !dbg !502
  %idx = call i64 @List.__index(i64 %arg_vals6, i64 %ti7), !dbg !502
  %call8 = call i64 @List.push(i64 %typed_args5, i64 %idx), !dbg !502
  br label %merge, !dbg !502

else:                                             ; preds = %for.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr = inttoptr i64 %ctx9 to ptr, !dbg !502
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !502
  %eq10 = icmp eq i64 %call4, %fget, !dbg !502
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !502
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !502
  br i1 %cond12, label %then13, label %else14, !dbg !502

merge:                                            ; preds = %merge15, %then
  %ifval121 = phi i64 [ %call8, %then ], [ %ifval120, %merge15 ], !dbg !502
  br label %for.inc, !dbg !502

then13:                                           ; preds = %else
  %typed_args16 = load i64, ptr %typed_args, align 8, !dbg !502
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !502
  %fget19 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr18), !dbg !502
  %arg_vals20 = load i64, ptr %arg_vals, align 8, !dbg !502
  %ti21 = load i64, ptr %ti, align 8, !dbg !502
  %idx22 = call i64 @List.__index(i64 %arg_vals20, i64 %ti21), !dbg !502
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !502
  %fget25 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr24), !dbg !502
  %call26 = call i64 @LLVMBuildIntToPtr(i64 %fget19, i64 %idx22, i64 %fget25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !502
  %call27 = call i64 @List.push(i64 %typed_args16, i64 %call26), !dbg !502
  br label %merge15, !dbg !502

else14:                                           ; preds = %else
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !502
  %fget30 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr29), !dbg !502
  %eq31 = icmp eq i64 %call4, %fget30, !dbg !502
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !502
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !502
  br i1 %cond33, label %then34, label %else35, !dbg !502

merge15:                                          ; preds = %merge36, %then13
  %ifval120 = phi i64 [ %call27, %then13 ], [ %ifval119, %merge36 ], !dbg !502
  br label %merge, !dbg !502

then34:                                           ; preds = %else14
  %typed_args37 = load i64, ptr %typed_args, align 8, !dbg !502
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !502
  %fget40 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr39), !dbg !502
  %arg_vals41 = load i64, ptr %arg_vals, align 8, !dbg !502
  %ti42 = load i64, ptr %ti, align 8, !dbg !502
  %idx43 = call i64 @List.__index(i64 %arg_vals41, i64 %ti42), !dbg !502
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !502
  %fget46 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr45), !dbg !502
  %call47 = call i64 @LLVMBuildTrunc(i64 %fget40, i64 %idx43, i64 %fget46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !502
  %call48 = call i64 @List.push(i64 %typed_args37, i64 %call47), !dbg !502
  br label %merge36, !dbg !502

else35:                                           ; preds = %else14
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !502
  %fget51 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr50), !dbg !502
  %eq52 = icmp eq i64 %call4, %fget51, !dbg !502
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !502
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !502
  br i1 %cond54, label %then55, label %else56, !dbg !502

merge36:                                          ; preds = %merge57, %then34
  %ifval119 = phi i64 [ %call48, %then34 ], [ %ifval118, %merge57 ], !dbg !502
  br label %merge15, !dbg !502

then55:                                           ; preds = %else35
  %typed_args58 = load i64, ptr %typed_args, align 8, !dbg !502
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !502
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !502
  %arg_vals62 = load i64, ptr %arg_vals, align 8, !dbg !502
  %ti63 = load i64, ptr %ti, align 8, !dbg !502
  %idx64 = call i64 @List.__index(i64 %arg_vals62, i64 %ti63), !dbg !502
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !502
  %fget67 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr66), !dbg !502
  %call68 = call i64 @LLVMBuildTrunc(i64 %fget61, i64 %idx64, i64 %fget67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !502
  %call69 = call i64 @List.push(i64 %typed_args58, i64 %call68), !dbg !502
  br label %merge57, !dbg !502

else56:                                           ; preds = %else35
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !502
  %fget72 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr71), !dbg !502
  %eq73 = icmp eq i64 %call4, %fget72, !dbg !502
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !502
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !502
  br i1 %cond75, label %then76, label %else77, !dbg !502

merge57:                                          ; preds = %merge78, %then55
  %ifval118 = phi i64 [ %call69, %then55 ], [ %ifval117, %merge78 ], !dbg !502
  br label %merge36, !dbg !502

then76:                                           ; preds = %else56
  %typed_args79 = load i64, ptr %typed_args, align 8, !dbg !502
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !502
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !502
  %arg_vals83 = load i64, ptr %arg_vals, align 8, !dbg !502
  %ti84 = load i64, ptr %ti, align 8, !dbg !502
  %idx85 = call i64 @List.__index(i64 %arg_vals83, i64 %ti84), !dbg !502
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !502
  %fget88 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr87), !dbg !502
  %call89 = call i64 @LLVMBuildTrunc(i64 %fget82, i64 %idx85, i64 %fget88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !502
  %call90 = call i64 @List.push(i64 %typed_args79, i64 %call89), !dbg !502
  br label %merge78, !dbg !502

else77:                                           ; preds = %else56
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !502
  %fget93 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr92), !dbg !502
  %eq94 = icmp eq i64 %call4, %fget93, !dbg !502
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !502
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !502
  br i1 %cond96, label %then97, label %else98, !dbg !502

merge78:                                          ; preds = %merge99, %then76
  %ifval117 = phi i64 [ %call90, %then76 ], [ %ifval, %merge99 ], !dbg !502
  br label %merge57, !dbg !502

then97:                                           ; preds = %else77
  %typed_args100 = load i64, ptr %typed_args, align 8, !dbg !502
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !502
  %fget103 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr102), !dbg !502
  %arg_vals104 = load i64, ptr %arg_vals, align 8, !dbg !502
  %ti105 = load i64, ptr %ti, align 8, !dbg !502
  %idx106 = call i64 @List.__index(i64 %arg_vals104, i64 %ti105), !dbg !502
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !502
  %fget109 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr108), !dbg !502
  %call110 = call i64 @LLVMBuildTrunc(i64 %fget103, i64 %idx106, i64 %fget109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !502
  %call111 = call i64 @List.push(i64 %typed_args100, i64 %call110), !dbg !502
  br label %merge99, !dbg !502

else98:                                           ; preds = %else77
  %typed_args112 = load i64, ptr %typed_args, align 8, !dbg !502
  %arg_vals113 = load i64, ptr %arg_vals, align 8, !dbg !502
  %ti114 = load i64, ptr %ti, align 8, !dbg !502
  %idx115 = call i64 @List.__index(i64 %arg_vals113, i64 %ti114), !dbg !502
  %call116 = call i64 @List.push(i64 %typed_args112, i64 %idx115), !dbg !502
  br label %merge99, !dbg !502

merge99:                                          ; preds = %else98, %then97
  %ifval = phi i64 [ %call111, %then97 ], [ %call116, %else98 ], !dbg !502
  br label %merge78, !dbg !502

then130:                                          ; preds = %for.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !508
  br label %merge132, !dbg !508

else131:                                          ; preds = %for.end
  br label %merge132, !dbg !508

merge132:                                         ; preds = %else131, %then130
  %ifval133 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), %then130 ], [ 0, %else131 ], !dbg !508
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !509
  %xm.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !509
  %fget136 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr135), !dbg !509
  %actual_fn_ty137 = load i64, ptr %actual_fn_ty, align 8, !dbg !509
  %fn_val138 = load i64, ptr %fn_val, align 8, !dbg !509
  %typed_args139 = load i64, ptr %typed_args, align 8, !dbg !509
  %call_name140 = load ptr, ptr %call_name, align 8, !dbg !509
  %v.i64 = ptrtoint ptr %call_name140 to i64, !dbg !509
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !509
  %call141 = call i64 @vela_build_call(i64 %fget136, i64 %actual_fn_ty137, i64 %fn_val138, i64 %typed_args139, ptr %a.ptr), !dbg !509
  %raw = alloca i64, align 8, !dbg !509
  store i64 %call141, ptr %raw, align 8, !dbg !509
    #dbg_declare(ptr %raw, !403, !DIExpression(), !510)
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !509
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !509
  %fget144 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr143), !dbg !509
  %eq145 = icmp eq i64 %call123, %fget144, !dbg !509
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !509
  %cond147 = trunc i64 %eq.i64146 to i1, !dbg !509
  br i1 %cond147, label %then148, label %else149, !dbg !509

then148:                                          ; preds = %merge132
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !511
  %a.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !511
  %call153 = call i64 @codegen_target_ty_size(ptr %a.ptr152), !dbg !511
  %call154 = call i64 @LLVMConstInt(i64 %call153, i64 0, i64 0), !dbg !511
  ret i64 %call154, !dbg !511

else149:                                          ; preds = %merge132
  br label %merge150, !dbg !511

merge150:                                         ; preds = %else149
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !511
  %xm.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !511
  %fget157 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr156), !dbg !511
  %eq158 = icmp eq i64 %call123, %fget157, !dbg !511
  %eq.i64159 = zext i1 %eq158 to i64, !dbg !511
  %cond160 = trunc i64 %eq.i64159 to i1, !dbg !511
  br i1 %cond160, label %then161, label %else162, !dbg !511

then161:                                          ; preds = %merge150
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !512
  %fget166 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr165), !dbg !512
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !512
  %a.ptr168 = inttoptr i64 %ctx167 to ptr, !dbg !512
  %call169 = call i64 @codegen_target_ty_size(ptr %a.ptr168), !dbg !512
  %call170 = call i64 @LLVMBuildPtrToInt(i64 %fget166, i64 %call141, i64 %call169, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !512
  ret i64 %call170, !dbg !512

else162:                                          ; preds = %merge150
  br label %merge163, !dbg !512

merge163:                                         ; preds = %else162
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !512
  %fget173 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr172), !dbg !512
  %eq174 = icmp eq i64 %call123, %fget173, !dbg !512
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !512
  %cond176 = trunc i64 %eq.i64175 to i1, !dbg !512
  br i1 %cond176, label %then177, label %else178, !dbg !512

then177:                                          ; preds = %merge163
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !513
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !513
  %fget182 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr181), !dbg !513
  %ctx183 = load i64, ptr %ctx, align 8, !dbg !513
  %a.ptr184 = inttoptr i64 %ctx183 to ptr, !dbg !513
  %call185 = call i64 @codegen_target_ty_size(ptr %a.ptr184), !dbg !513
  %call186 = call i64 @LLVMBuildZExt(i64 %fget182, i64 %call141, i64 %call185, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !513
  ret i64 %call186, !dbg !513

else178:                                          ; preds = %merge163
  br label %merge179, !dbg !513

merge179:                                         ; preds = %else178
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !513
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !513
  %fget189 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr188), !dbg !513
  %eq190 = icmp eq i64 %call123, %fget189, !dbg !513
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !513
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !513
  br i1 %cond192, label %then193, label %else194, !dbg !513

then193:                                          ; preds = %merge179
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !514
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !514
  %fget198 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr197), !dbg !514
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !514
  %a.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !514
  %call201 = call i64 @codegen_target_ty_size(ptr %a.ptr200), !dbg !514
  %call202 = call i64 @LLVMBuildBitCast(i64 %fget198, i64 %call141, i64 %call201, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !514
  ret i64 %call202, !dbg !514

else194:                                          ; preds = %merge179
  br label %merge195, !dbg !514

merge195:                                         ; preds = %else194
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !514
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !514
  %fget205 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr204), !dbg !514
  %eq206 = icmp eq i64 %call123, %fget205, !dbg !514
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !514
  %or.l = trunc i64 %eq.i64207 to i1, !dbg !514
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !514

or.rhs:                                           ; preds = %merge195
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !514
  %xm.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !514
  %fget210 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr209), !dbg !514
  %eq211 = icmp eq i64 %call123, %fget210, !dbg !514
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !514
  br label %or.merge, !dbg !514

or.merge:                                         ; preds = %or.rhs, %merge195
  %or = phi i64 [ 1, %merge195 ], [ %eq.i64212, %or.rhs ], !dbg !514
  %or.l213 = trunc i64 %or to i1, !dbg !514
  br i1 %or.l213, label %or.merge215, label %or.rhs214, !dbg !514

or.rhs214:                                        ; preds = %or.merge
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !514
  %xm.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !514
  %fget218 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr217), !dbg !514
  %eq219 = icmp eq i64 %call123, %fget218, !dbg !514
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !514
  br label %or.merge215, !dbg !514

or.merge215:                                      ; preds = %or.rhs214, %or.merge
  %or221 = phi i64 [ 1, %or.merge ], [ %eq.i64220, %or.rhs214 ], !dbg !514
  %cond222 = trunc i64 %or221 to i1, !dbg !514
  br i1 %cond222, label %then223, label %else224, !dbg !514

then223:                                          ; preds = %or.merge215
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !515
  %xm.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !515
  %fget228 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr227), !dbg !515
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !515
  %a.ptr230 = inttoptr i64 %ctx229 to ptr, !dbg !515
  %call231 = call i64 @codegen_target_ty_size(ptr %a.ptr230), !dbg !515
  %call232 = call i64 @LLVMBuildZExt(i64 %fget228, i64 %call141, i64 %call231, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !515
  ret i64 %call232, !dbg !515

else224:                                          ; preds = %or.merge215
  br label %merge225, !dbg !515

merge225:                                         ; preds = %else224
  ret i64 %call141, !dbg !396
}

declare i64 @CodegenCtx.__field_get_ty_void(i64)

declare i64 @codegen_ident(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_calls.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_call", linkageName: "codegen_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101}
!6 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 125, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "rewritten", scope: !2, file: !1, line: 153, type: !7)
!9 = !DILocalVariable(name: "fe_field", scope: !2, file: !1, line: 160, type: !7)
!10 = !DILocalVariable(name: "id_name", scope: !2, file: !1, line: 163, type: !7)
!11 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 164, type: !7)
!12 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 167, type: !7)
!13 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 168, type: !7)
!14 = !DILocalVariable(name: "ctor_name", scope: !2, file: !1, line: 172, type: !7)
!15 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 173, type: !7)
!16 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 175, type: !7)
!17 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 176, type: !7)
!18 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 177, type: !7)
!19 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 180, type: !7)
!20 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 181, type: !7)
!21 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 183, type: !7)
!22 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 185, type: !7)
!23 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 186, type: !7)
!24 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 194, type: !7)
!25 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 195, type: !7)
!26 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 196, type: !7)
!27 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 197, type: !7)
!28 = !DILocalVariable(name: "qualified", scope: !2, file: !1, line: 202, type: !7)
!29 = !DILocalVariable(name: "qfn", scope: !2, file: !1, line: 203, type: !7)
!30 = !DILocalVariable(name: "q_params", scope: !2, file: !1, line: 210, type: !7)
!31 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 211, type: !7)
!32 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 213, type: !7)
!33 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 224, type: !7)
!34 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 225, type: !7)
!35 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 227, type: !7)
!36 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 229, type: !7)
!37 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 230, type: !7)
!38 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 234, type: !7)
!39 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 235, type: !7)
!40 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 236, type: !7)
!41 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 237, type: !7)
!42 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 238, type: !7)
!43 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 239, type: !7)
!44 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 245, type: !7)
!45 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 247, type: !7)
!46 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 248, type: !7)
!47 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 250, type: !7)
!48 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 252, type: !7)
!49 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 253, type: !7)
!50 = !DILocalVariable(name: "sfn", scope: !2, file: !1, line: 262, type: !7)
!51 = !DILocalVariable(name: "sym_type", scope: !2, file: !1, line: 267, type: !7)
!52 = !DILocalVariable(name: "smfn", scope: !2, file: !1, line: 271, type: !7)
!53 = !DILocalVariable(name: "method_name", scope: !2, file: !1, line: 274, type: !7)
!54 = !DILocalVariable(name: "mfn", scope: !2, file: !1, line: 275, type: !7)
!55 = !DILocalVariable(name: "amfn", scope: !2, file: !1, line: 280, type: !7)
!56 = !DILocalVariable(name: "id_first", scope: !2, file: !1, line: 287, type: !7)
!57 = !DILocalVariable(name: "guessed", scope: !2, file: !1, line: 289, type: !7)
!58 = !DILocalVariable(name: "g_method", scope: !2, file: !1, line: 291, type: !7)
!59 = !DILocalVariable(name: "gmfn", scope: !2, file: !1, line: 292, type: !7)
!60 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 300, type: !7)
!61 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 302, type: !7)
!62 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 309, type: !7)
!63 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 310, type: !7)
!64 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 311, type: !7)
!65 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 313, type: !7)
!66 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 315, type: !7)
!67 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 316, type: !7)
!68 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 319, type: !7)
!69 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 320, type: !7)
!70 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 321, type: !7)
!71 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 322, type: !7)
!72 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 323, type: !7)
!73 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 324, type: !7)
!74 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 325, type: !7)
!75 = !DILocalVariable(name: "aqfn", scope: !2, file: !1, line: 331, type: !7)
!76 = !DILocalVariable(name: "chain_recv", scope: !2, file: !1, line: 337, type: !7)
!77 = !DILocalVariable(name: "str_fn", scope: !2, file: !1, line: 340, type: !7)
!78 = !DILocalVariable(name: "chain_type", scope: !2, file: !1, line: 344, type: !7)
!79 = !DILocalVariable(name: "cstr_fn", scope: !2, file: !1, line: 347, type: !7)
!80 = !DILocalVariable(name: "ct_method", scope: !2, file: !1, line: 350, type: !7)
!81 = !DILocalVariable(name: "ct_fn", scope: !2, file: !1, line: 351, type: !7)
!82 = !DILocalVariable(name: "chain_guess", scope: !2, file: !1, line: 355, type: !7)
!83 = !DILocalVariable(name: "chain_method", scope: !2, file: !1, line: 357, type: !7)
!84 = !DILocalVariable(name: "chain_mfn", scope: !2, file: !1, line: 358, type: !7)
!85 = !DILocalVariable(name: "chain_fn", scope: !2, file: !1, line: 362, type: !7)
!86 = !DILocalVariable(name: "callee", scope: !2, file: !1, line: 371, type: !7)
!87 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 376, type: !7)
!88 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 387, type: !7)
!89 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 388, type: !7)
!90 = !DILocalVariable(name: "arg_vals", scope: !2, file: !1, line: 389, type: !7)
!91 = !DILocalVariable(name: "arg_val", scope: !2, file: !1, line: 391, type: !7)
!92 = !DILocalVariable(name: "callee_name", scope: !2, file: !1, line: 398, type: !7)
!93 = !DILocalVariable(name: "typed_fn_ty", scope: !2, file: !1, line: 406, type: !7)
!94 = !DILocalVariable(name: "typed_args", scope: !2, file: !1, line: 409, type: !7)
!95 = !DILocalVariable(name: "pkey", scope: !2, file: !1, line: 415, type: !7)
!96 = !DILocalVariable(name: "ptype", scope: !2, file: !1, line: 416, type: !7)
!97 = !DILocalVariable(name: "ret_type", scope: !2, file: !1, line: 424, type: !7)
!98 = !DILocalVariable(name: "call_name", scope: !2, file: !1, line: 425, type: !7)
!99 = !DILocalVariable(name: "raw", scope: !2, file: !1, line: 429, type: !7)
!100 = !DILocalVariable(name: "actual_fn_ty", scope: !2, file: !1, line: 438, type: !7)
!101 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 446, type: !7)
!102 = !DILocation(line: 144, column: 17, scope: !2)
!103 = !DILocation(line: 125, column: 13, scope: !2)
!104 = !DILocation(line: 125, scope: !2)
!105 = !DILocation(line: 127, column: 17, scope: !2)
!106 = !DILocation(line: 131, column: 17, scope: !2)
!107 = !DILocation(line: 134, column: 17, scope: !2)
!108 = !DILocation(line: 138, column: 17, scope: !2)
!109 = !DILocation(line: 153, column: 9, scope: !2)
!110 = !DILocation(line: 153, scope: !2)
!111 = !DILocation(line: 154, column: 35, scope: !2)
!112 = !DILocation(line: 363, column: 21, scope: !2)
!113 = !DILocation(line: 371, column: 5, scope: !2)
!114 = !DILocation(line: 371, scope: !2)
!115 = !DILocation(line: 160, column: 13, scope: !2)
!116 = !DILocation(line: 160, scope: !2)
!117 = !DILocation(line: 163, column: 21, scope: !2)
!118 = !DILocation(line: 163, scope: !2)
!119 = !DILocation(line: 164, column: 21, scope: !2)
!120 = !DILocation(line: 164, scope: !2)
!121 = !DILocation(line: 332, column: 21, scope: !2)
!122 = !DILocation(line: 167, column: 25, scope: !2)
!123 = !DILocation(line: 167, scope: !2)
!124 = !DILocation(line: 168, column: 25, scope: !2)
!125 = !DILocation(line: 168, scope: !2)
!126 = !DILocation(line: 198, column: 25, scope: !2)
!127 = !DILocation(line: 202, column: 21, scope: !2)
!128 = !DILocation(line: 202, scope: !2)
!129 = !DILocation(line: 203, column: 21, scope: !2)
!130 = !DILocation(line: 203, scope: !2)
!131 = !DILocation(line: 172, column: 29, scope: !2)
!132 = !DILocation(line: 172, scope: !2)
!133 = !DILocation(line: 173, column: 29, scope: !2)
!134 = !DILocation(line: 173, scope: !2)
!135 = !DILocation(line: 187, column: 29, scope: !2)
!136 = !DILocation(line: 175, column: 33, scope: !2)
!137 = !DILocation(line: 175, scope: !2)
!138 = !DILocation(line: 176, column: 33, scope: !2)
!139 = !DILocation(line: 176, scope: !2)
!140 = !DILocation(line: 177, column: 33, scope: !2)
!141 = !DILocation(line: 177, scope: !2)
!142 = !DILocation(line: 178, column: 33, scope: !2)
!143 = !DILocation(line: 180, column: 29, scope: !2)
!144 = !DILocation(line: 180, scope: !2)
!145 = !DILocation(line: 181, column: 29, scope: !2)
!146 = !DILocation(line: 181, scope: !2)
!147 = !DILocation(line: 183, column: 29, scope: !2)
!148 = !DILocation(line: 183, scope: !2)
!149 = !DILocation(line: 185, column: 29, scope: !2)
!150 = !DILocation(line: 185, scope: !2)
!151 = !DILocation(line: 186, column: 29, scope: !2)
!152 = !DILocation(line: 186, scope: !2)
!153 = !DILocation(line: 191, column: 29, scope: !2)
!154 = !DILocation(line: 194, column: 25, scope: !2)
!155 = !DILocation(line: 194, scope: !2)
!156 = !DILocation(line: 195, column: 25, scope: !2)
!157 = !DILocation(line: 195, scope: !2)
!158 = !DILocation(line: 196, column: 25, scope: !2)
!159 = !DILocation(line: 196, scope: !2)
!160 = !DILocation(line: 197, column: 25, scope: !2)
!161 = !DILocation(line: 197, scope: !2)
!162 = !DILocation(line: 210, column: 25, scope: !2)
!163 = !DILocation(line: 210, scope: !2)
!164 = !DILocation(line: 211, column: 25, scope: !2)
!165 = !DILocation(line: 211, scope: !2)
!166 = !DILocation(line: 257, column: 25, scope: !2)
!167 = !DILocation(line: 213, column: 29, scope: !2)
!168 = !DILocation(line: 213, scope: !2)
!169 = !DILocation(line: 240, column: 33, scope: !2)
!170 = !DILocation(line: 224, column: 37, scope: !2)
!171 = !DILocation(line: 224, scope: !2)
!172 = !DILocation(line: 225, column: 37, scope: !2)
!173 = !DILocation(line: 225, scope: !2)
!174 = !DILocation(line: 227, column: 37, scope: !2)
!175 = !DILocation(line: 227, scope: !2)
!176 = !DILocation(line: 229, column: 37, scope: !2)
!177 = !DILocation(line: 229, scope: !2)
!178 = !DILocation(line: 230, column: 37, scope: !2)
!179 = !DILocation(line: 230, scope: !2)
!180 = !DILocation(line: 231, column: 37, scope: !2)
!181 = !DILocation(line: 234, column: 33, scope: !2)
!182 = !DILocation(line: 234, scope: !2)
!183 = !DILocation(line: 235, column: 33, scope: !2)
!184 = !DILocation(line: 235, scope: !2)
!185 = !DILocation(line: 236, column: 33, scope: !2)
!186 = !DILocation(line: 236, scope: !2)
!187 = !DILocation(line: 237, column: 33, scope: !2)
!188 = !DILocation(line: 237, scope: !2)
!189 = !DILocation(line: 238, column: 33, scope: !2)
!190 = !DILocation(line: 238, scope: !2)
!191 = !DILocation(line: 239, column: 33, scope: !2)
!192 = !DILocation(line: 239, scope: !2)
!193 = !DILocation(line: 245, column: 29, scope: !2)
!194 = !DILocation(line: 245, scope: !2)
!195 = !DILocation(line: 254, column: 33, scope: !2)
!196 = !DILocation(line: 247, column: 33, scope: !2)
!197 = !DILocation(line: 247, scope: !2)
!198 = !DILocation(line: 248, column: 33, scope: !2)
!199 = !DILocation(line: 248, scope: !2)
!200 = !DILocation(line: 250, column: 33, scope: !2)
!201 = !DILocation(line: 250, scope: !2)
!202 = !DILocation(line: 252, column: 33, scope: !2)
!203 = !DILocation(line: 252, scope: !2)
!204 = !DILocation(line: 253, column: 33, scope: !2)
!205 = !DILocation(line: 253, scope: !2)
!206 = !DILocation(line: 262, column: 25, scope: !2)
!207 = !DILocation(line: 262, scope: !2)
!208 = !DILocation(line: 263, column: 25, scope: !2)
!209 = !DILocation(line: 267, column: 21, scope: !2)
!210 = !DILocation(line: 267, scope: !2)
!211 = !DILocation(line: 281, column: 25, scope: !2)
!212 = !DILocation(line: 287, column: 21, scope: !2)
!213 = !DILocation(line: 287, scope: !2)
!214 = !DILocation(line: 271, column: 29, scope: !2)
!215 = !DILocation(line: 271, scope: !2)
!216 = !DILocation(line: 272, column: 29, scope: !2)
!217 = !DILocation(line: 274, column: 25, scope: !2)
!218 = !DILocation(line: 274, scope: !2)
!219 = !DILocation(line: 275, column: 25, scope: !2)
!220 = !DILocation(line: 275, scope: !2)
!221 = !DILocation(line: 277, column: 29, scope: !2)
!222 = !DILocation(line: 280, column: 25, scope: !2)
!223 = !DILocation(line: 280, scope: !2)
!224 = !DILocation(line: 289, column: 25, scope: !2)
!225 = !DILocation(line: 289, scope: !2)
!226 = !DILocation(line: 293, column: 29, scope: !2)
!227 = !DILocation(line: 300, column: 21, scope: !2)
!228 = !DILocation(line: 300, scope: !2)
!229 = !DILocation(line: 291, column: 29, scope: !2)
!230 = !DILocation(line: 291, scope: !2)
!231 = !DILocation(line: 292, column: 29, scope: !2)
!232 = !DILocation(line: 292, scope: !2)
!233 = !DILocation(line: 302, column: 25, scope: !2)
!234 = !DILocation(line: 302, scope: !2)
!235 = !DILocation(line: 326, column: 29, scope: !2)
!236 = !DILocation(line: 331, column: 21, scope: !2)
!237 = !DILocation(line: 331, scope: !2)
!238 = !DILocation(line: 309, column: 33, scope: !2)
!239 = !DILocation(line: 309, scope: !2)
!240 = !DILocation(line: 310, column: 33, scope: !2)
!241 = !DILocation(line: 310, scope: !2)
!242 = !DILocation(line: 311, column: 33, scope: !2)
!243 = !DILocation(line: 311, scope: !2)
!244 = !DILocation(line: 313, column: 33, scope: !2)
!245 = !DILocation(line: 313, scope: !2)
!246 = !DILocation(line: 315, column: 33, scope: !2)
!247 = !DILocation(line: 315, scope: !2)
!248 = !DILocation(line: 316, column: 33, scope: !2)
!249 = !DILocation(line: 316, scope: !2)
!250 = !DILocation(line: 317, column: 33, scope: !2)
!251 = !DILocation(line: 319, column: 29, scope: !2)
!252 = !DILocation(line: 319, scope: !2)
!253 = !DILocation(line: 320, column: 29, scope: !2)
!254 = !DILocation(line: 320, scope: !2)
!255 = !DILocation(line: 321, column: 29, scope: !2)
!256 = !DILocation(line: 321, scope: !2)
!257 = !DILocation(line: 322, column: 29, scope: !2)
!258 = !DILocation(line: 322, scope: !2)
!259 = !DILocation(line: 323, column: 29, scope: !2)
!260 = !DILocation(line: 323, scope: !2)
!261 = !DILocation(line: 324, column: 29, scope: !2)
!262 = !DILocation(line: 324, scope: !2)
!263 = !DILocation(line: 325, column: 29, scope: !2)
!264 = !DILocation(line: 325, scope: !2)
!265 = !DILocation(line: 337, column: 21, scope: !2)
!266 = !DILocation(line: 337, scope: !2)
!267 = !DILocation(line: 340, column: 25, scope: !2)
!268 = !DILocation(line: 340, scope: !2)
!269 = !DILocation(line: 341, column: 25, scope: !2)
!270 = !DILocation(line: 344, column: 21, scope: !2)
!271 = !DILocation(line: 344, scope: !2)
!272 = !DILocation(line: 352, column: 25, scope: !2)
!273 = !DILocation(line: 355, column: 21, scope: !2)
!274 = !DILocation(line: 355, scope: !2)
!275 = !DILocation(line: 347, column: 29, scope: !2)
!276 = !DILocation(line: 347, scope: !2)
!277 = !DILocation(line: 348, column: 29, scope: !2)
!278 = !DILocation(line: 350, column: 25, scope: !2)
!279 = !DILocation(line: 350, scope: !2)
!280 = !DILocation(line: 351, column: 25, scope: !2)
!281 = !DILocation(line: 351, scope: !2)
!282 = !DILocation(line: 357, column: 25, scope: !2)
!283 = !DILocation(line: 357, scope: !2)
!284 = !DILocation(line: 358, column: 25, scope: !2)
!285 = !DILocation(line: 358, scope: !2)
!286 = !DILocation(line: 359, column: 25, scope: !2)
!287 = !DILocation(line: 362, column: 21, scope: !2)
!288 = !DILocation(line: 362, scope: !2)
!289 = !DILocation(line: 381, column: 17, scope: !2)
!290 = !DILocation(line: 387, column: 5, scope: !2)
!291 = !DILocation(line: 387, scope: !2)
!292 = !DILocation(line: 388, column: 5, scope: !2)
!293 = !DILocation(line: 388, scope: !2)
!294 = !DILocation(line: 389, column: 5, scope: !2)
!295 = !DILocation(line: 389, scope: !2)
!296 = !DILocation(line: 390, column: 5, scope: !2)
!297 = !DILocation(line: 376, column: 17, scope: !2)
!298 = !DILocation(line: 376, scope: !2)
!299 = !DILocation(line: 377, column: 24, scope: !2)
!300 = !DILocation(line: 391, column: 9, scope: !2)
!301 = !DILocation(line: 391, scope: !2)
!302 = !DILocation(line: 392, column: 35, scope: !2)
!303 = !DILocation(line: 398, column: 9, scope: !2)
!304 = !DILocation(line: 398, scope: !2)
!305 = !DILocation(line: 440, column: 17, scope: !2)
!306 = !DILocation(line: 446, column: 5, scope: !2)
!307 = !DILocation(line: 446, scope: !2)
!308 = !DILocation(line: 449, column: 5, scope: !2)
!309 = !DILocation(line: 401, column: 29, scope: !2)
!310 = !DILocation(line: 406, column: 13, scope: !2)
!311 = !DILocation(line: 406, scope: !2)
!312 = !DILocation(line: 433, column: 17, scope: !2)
!313 = !DILocation(line: 409, column: 17, scope: !2)
!314 = !DILocation(line: 409, scope: !2)
!315 = !DILocation(line: 410, column: 17, scope: !2)
!316 = !DILocation(line: 416, column: 25, scope: !2)
!317 = !DILocation(line: 424, column: 17, scope: !2)
!318 = !DILocation(line: 424, scope: !2)
!319 = !DILocation(line: 425, column: 17, scope: !2)
!320 = !DILocation(line: 425, scope: !2)
!321 = !DILocation(line: 415, column: 25, scope: !2)
!322 = !DILocation(line: 415, scope: !2)
!323 = !DILocation(line: 416, scope: !2)
!324 = !DILocation(line: 427, column: 31, scope: !2)
!325 = !DILocation(line: 429, column: 17, scope: !2)
!326 = !DILocation(line: 429, scope: !2)
!327 = !DILocation(line: 431, column: 21, scope: !2)
!328 = !DILocation(line: 438, column: 13, scope: !2)
!329 = !DILocation(line: 438, scope: !2)
!330 = distinct !DISubprogram(name: "codegen_call_with_fn", linkageName: "codegen_call_with_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !331)
!331 = !{!332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344}
!332 = !DILocalVariable(name: "args", scope: !330, file: !1, line: 454, type: !7)
!333 = !DILocalVariable(name: "arg_count", scope: !330, file: !1, line: 455, type: !7)
!334 = !DILocalVariable(name: "arg_vals", scope: !330, file: !1, line: 456, type: !7)
!335 = !DILocalVariable(name: "arg_val", scope: !330, file: !1, line: 458, type: !7)
!336 = !DILocalVariable(name: "typed_fn_ty", scope: !330, file: !1, line: 464, type: !7)
!337 = !DILocalVariable(name: "typed_args", scope: !330, file: !1, line: 466, type: !7)
!338 = !DILocalVariable(name: "pkey", scope: !330, file: !1, line: 472, type: !7)
!339 = !DILocalVariable(name: "ptype", scope: !330, file: !1, line: 473, type: !7)
!340 = !DILocalVariable(name: "ret_type", scope: !330, file: !1, line: 481, type: !7)
!341 = !DILocalVariable(name: "call_name", scope: !330, file: !1, line: 482, type: !7)
!342 = !DILocalVariable(name: "raw", scope: !330, file: !1, line: 486, type: !7)
!343 = !DILocalVariable(name: "actual_fn_ty", scope: !330, file: !1, line: 494, type: !7)
!344 = !DILocalVariable(name: "fn_ty", scope: !330, file: !1, line: 500, type: !7)
!345 = !DILocation(line: 454, column: 5, scope: !330)
!346 = !DILocation(line: 454, scope: !330)
!347 = !DILocation(line: 455, column: 5, scope: !330)
!348 = !DILocation(line: 455, scope: !330)
!349 = !DILocation(line: 456, column: 5, scope: !330)
!350 = !DILocation(line: 456, scope: !330)
!351 = !DILocation(line: 457, column: 5, scope: !330)
!352 = !DILocation(line: 458, column: 9, scope: !330)
!353 = !DILocation(line: 458, scope: !330)
!354 = !DILocation(line: 459, column: 35, scope: !330)
!355 = !DILocation(line: 464, column: 9, scope: !330)
!356 = !DILocation(line: 464, scope: !330)
!357 = !DILocation(line: 496, column: 17, scope: !330)
!358 = !DILocation(line: 500, column: 5, scope: !330)
!359 = !DILocation(line: 500, scope: !330)
!360 = !DILocation(line: 501, column: 5, scope: !330)
!361 = !DILocation(line: 466, column: 13, scope: !330)
!362 = !DILocation(line: 466, scope: !330)
!363 = !DILocation(line: 467, column: 13, scope: !330)
!364 = !DILocation(line: 490, column: 13, scope: !330)
!365 = !DILocation(line: 473, column: 21, scope: !330)
!366 = !DILocation(line: 481, column: 13, scope: !330)
!367 = !DILocation(line: 481, scope: !330)
!368 = !DILocation(line: 482, column: 13, scope: !330)
!369 = !DILocation(line: 482, scope: !330)
!370 = !DILocation(line: 472, column: 21, scope: !330)
!371 = !DILocation(line: 472, scope: !330)
!372 = !DILocation(line: 473, scope: !330)
!373 = !DILocation(line: 484, column: 27, scope: !330)
!374 = !DILocation(line: 486, column: 13, scope: !330)
!375 = !DILocation(line: 486, scope: !330)
!376 = !DILocation(line: 488, column: 17, scope: !330)
!377 = !DILocation(line: 494, column: 13, scope: !330)
!378 = !DILocation(line: 494, scope: !330)
!379 = distinct !DISubprogram(name: "codegen_method_call", linkageName: "codegen_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !380)
!380 = !{!381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395}
!381 = !DILocalVariable(name: "arg_vals", scope: !379, file: !1, line: 553, type: !7)
!382 = !DILocalVariable(name: "recv_val", scope: !379, file: !1, line: 555, type: !7)
!383 = !DILocalVariable(name: "args", scope: !379, file: !1, line: 559, type: !7)
!384 = !DILocalVariable(name: "arg_count", scope: !379, file: !1, line: 560, type: !7)
!385 = !DILocalVariable(name: "arg_val", scope: !379, file: !1, line: 562, type: !7)
!386 = !DILocalVariable(name: "total", scope: !379, file: !1, line: 566, type: !7)
!387 = !DILocalVariable(name: "typed_fn_ty", scope: !379, file: !1, line: 569, type: !7)
!388 = !DILocalVariable(name: "typed_args", scope: !379, file: !1, line: 571, type: !7)
!389 = !DILocalVariable(name: "pkey", scope: !379, file: !1, line: 576, type: !7)
!390 = !DILocalVariable(name: "ptype", scope: !379, file: !1, line: 577, type: !7)
!391 = !DILocalVariable(name: "ret_type", scope: !379, file: !1, line: 585, type: !7)
!392 = !DILocalVariable(name: "call_name", scope: !379, file: !1, line: 586, type: !7)
!393 = !DILocalVariable(name: "raw", scope: !379, file: !1, line: 590, type: !7)
!394 = !DILocalVariable(name: "actual_fn_ty", scope: !379, file: !1, line: 598, type: !7)
!395 = !DILocalVariable(name: "fn_ty", scope: !379, file: !1, line: 604, type: !7)
!396 = !DILocation(line: 548, column: 5, scope: !397)
!397 = distinct !DISubprogram(name: "call_with_actual_fn_type", linkageName: "call_with_actual_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !398)
!398 = !{!399, !400, !401, !402, !403}
!399 = !DILocalVariable(name: "typed_args", scope: !397, file: !1, line: 506, type: !7)
!400 = !DILocalVariable(name: "param_ty", scope: !397, file: !1, line: 508, type: !7)
!401 = !DILocalVariable(name: "actual_ret_ty", scope: !397, file: !1, line: 526, type: !7)
!402 = !DILocalVariable(name: "call_name", scope: !397, file: !1, line: 527, type: !7)
!403 = !DILocalVariable(name: "raw", scope: !397, file: !1, line: 531, type: !7)
!404 = !DILocation(line: 553, column: 5, scope: !379)
!405 = !DILocation(line: 553, scope: !379)
!406 = !DILocation(line: 555, column: 5, scope: !379)
!407 = !DILocation(line: 555, scope: !379)
!408 = !DILocation(line: 556, column: 33, scope: !379)
!409 = !DILocation(line: 559, column: 5, scope: !379)
!410 = !DILocation(line: 559, scope: !379)
!411 = !DILocation(line: 560, column: 5, scope: !379)
!412 = !DILocation(line: 560, scope: !379)
!413 = !DILocation(line: 561, column: 5, scope: !379)
!414 = !DILocation(line: 562, column: 9, scope: !379)
!415 = !DILocation(line: 562, scope: !379)
!416 = !DILocation(line: 563, column: 35, scope: !379)
!417 = !DILocation(line: 566, column: 5, scope: !379)
!418 = !DILocation(line: 566, scope: !379)
!419 = !DILocation(line: 569, column: 9, scope: !379)
!420 = !DILocation(line: 569, scope: !379)
!421 = !DILocation(line: 600, column: 17, scope: !379)
!422 = !DILocation(line: 604, column: 5, scope: !379)
!423 = !DILocation(line: 604, scope: !379)
!424 = !DILocation(line: 605, column: 5, scope: !379)
!425 = !DILocation(line: 571, column: 13, scope: !379)
!426 = !DILocation(line: 571, scope: !379)
!427 = !DILocation(line: 572, column: 13, scope: !379)
!428 = !DILocation(line: 594, column: 13, scope: !379)
!429 = !DILocation(line: 577, column: 21, scope: !379)
!430 = !DILocation(line: 585, column: 13, scope: !379)
!431 = !DILocation(line: 585, scope: !379)
!432 = !DILocation(line: 586, column: 13, scope: !379)
!433 = !DILocation(line: 586, scope: !379)
!434 = !DILocation(line: 576, column: 21, scope: !379)
!435 = !DILocation(line: 576, scope: !379)
!436 = !DILocation(line: 577, scope: !379)
!437 = !DILocation(line: 588, column: 27, scope: !379)
!438 = !DILocation(line: 590, column: 13, scope: !379)
!439 = !DILocation(line: 590, scope: !379)
!440 = !DILocation(line: 592, column: 17, scope: !379)
!441 = !DILocation(line: 598, column: 13, scope: !379)
!442 = !DILocation(line: 598, scope: !379)
!443 = distinct !DISubprogram(name: "codegen_method_call_expr", linkageName: "codegen_method_call_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !444)
!444 = !{!445, !446, !447, !448, !449, !450, !451, !452, !453, !454, !455, !456, !457, !458, !459}
!445 = !DILocalVariable(name: "arg_vals", scope: !443, file: !1, line: 610, type: !7)
!446 = !DILocalVariable(name: "recv_val", scope: !443, file: !1, line: 611, type: !7)
!447 = !DILocalVariable(name: "args", scope: !443, file: !1, line: 614, type: !7)
!448 = !DILocalVariable(name: "arg_count", scope: !443, file: !1, line: 615, type: !7)
!449 = !DILocalVariable(name: "arg_val", scope: !443, file: !1, line: 617, type: !7)
!450 = !DILocalVariable(name: "total", scope: !443, file: !1, line: 621, type: !7)
!451 = !DILocalVariable(name: "typed_fn_ty", scope: !443, file: !1, line: 624, type: !7)
!452 = !DILocalVariable(name: "typed_args", scope: !443, file: !1, line: 626, type: !7)
!453 = !DILocalVariable(name: "pkey", scope: !443, file: !1, line: 631, type: !7)
!454 = !DILocalVariable(name: "ptype", scope: !443, file: !1, line: 632, type: !7)
!455 = !DILocalVariable(name: "ret_type", scope: !443, file: !1, line: 640, type: !7)
!456 = !DILocalVariable(name: "call_name", scope: !443, file: !1, line: 641, type: !7)
!457 = !DILocalVariable(name: "raw", scope: !443, file: !1, line: 645, type: !7)
!458 = !DILocalVariable(name: "actual_fn_ty", scope: !443, file: !1, line: 653, type: !7)
!459 = !DILocalVariable(name: "fn_ty", scope: !443, file: !1, line: 659, type: !7)
!460 = !DILocation(line: 610, column: 5, scope: !443)
!461 = !DILocation(line: 610, scope: !443)
!462 = !DILocation(line: 611, column: 5, scope: !443)
!463 = !DILocation(line: 611, scope: !443)
!464 = !DILocation(line: 612, column: 33, scope: !443)
!465 = !DILocation(line: 614, column: 5, scope: !443)
!466 = !DILocation(line: 614, scope: !443)
!467 = !DILocation(line: 615, column: 5, scope: !443)
!468 = !DILocation(line: 615, scope: !443)
!469 = !DILocation(line: 616, column: 5, scope: !443)
!470 = !DILocation(line: 617, column: 9, scope: !443)
!471 = !DILocation(line: 617, scope: !443)
!472 = !DILocation(line: 618, column: 35, scope: !443)
!473 = !DILocation(line: 621, column: 5, scope: !443)
!474 = !DILocation(line: 621, scope: !443)
!475 = !DILocation(line: 624, column: 9, scope: !443)
!476 = !DILocation(line: 624, scope: !443)
!477 = !DILocation(line: 655, column: 17, scope: !443)
!478 = !DILocation(line: 659, column: 5, scope: !443)
!479 = !DILocation(line: 659, scope: !443)
!480 = !DILocation(line: 660, column: 5, scope: !443)
!481 = !DILocation(line: 626, column: 13, scope: !443)
!482 = !DILocation(line: 626, scope: !443)
!483 = !DILocation(line: 627, column: 13, scope: !443)
!484 = !DILocation(line: 649, column: 13, scope: !443)
!485 = !DILocation(line: 632, column: 21, scope: !443)
!486 = !DILocation(line: 640, column: 13, scope: !443)
!487 = !DILocation(line: 640, scope: !443)
!488 = !DILocation(line: 641, column: 13, scope: !443)
!489 = !DILocation(line: 641, scope: !443)
!490 = !DILocation(line: 631, column: 21, scope: !443)
!491 = !DILocation(line: 631, scope: !443)
!492 = !DILocation(line: 632, scope: !443)
!493 = !DILocation(line: 643, column: 27, scope: !443)
!494 = !DILocation(line: 645, column: 13, scope: !443)
!495 = !DILocation(line: 645, scope: !443)
!496 = !DILocation(line: 647, column: 17, scope: !443)
!497 = !DILocation(line: 653, column: 13, scope: !443)
!498 = !DILocation(line: 653, scope: !443)
!499 = !DILocation(line: 506, column: 5, scope: !397)
!500 = !DILocation(line: 506, scope: !397)
!501 = !DILocation(line: 507, column: 5, scope: !397)
!502 = !DILocation(line: 508, column: 9, scope: !397)
!503 = !DILocation(line: 508, scope: !397)
!504 = !DILocation(line: 526, column: 5, scope: !397)
!505 = !DILocation(line: 526, scope: !397)
!506 = !DILocation(line: 527, column: 5, scope: !397)
!507 = !DILocation(line: 527, scope: !397)
!508 = !DILocation(line: 529, column: 19, scope: !397)
!509 = !DILocation(line: 531, column: 5, scope: !397)
!510 = !DILocation(line: 531, scope: !397)
!511 = !DILocation(line: 533, column: 9, scope: !397)
!512 = !DILocation(line: 536, column: 9, scope: !397)
!513 = !DILocation(line: 539, column: 9, scope: !397)
!514 = !DILocation(line: 542, column: 9, scope: !397)
!515 = !DILocation(line: 546, column: 9, scope: !397)
