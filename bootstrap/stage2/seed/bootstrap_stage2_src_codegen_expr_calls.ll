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

match.end:                                        ; preds = %match.arm30, %merge26
  %match.val = load i64, ptr %match.res, align 8, !dbg !102
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !102
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !102
  %fget33 = call i64 @CodegenCtx.__field_get_test_mode(ptr %xm.ptr32), !dbg !102
  %cond34 = trunc i64 %fget33 to i1, !dbg !102
  br i1 %cond34, label %then35, label %else36, !dbg !102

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
  br label %match.arm30, !dbg !102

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
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !102
  %e28 = load i64, ptr %e, align 8, !dbg !102
  %call29 = call i64 @codegen_enable_stack(i64 %ctx27, i64 %e28), !dbg !102
  ret i64 %call29, !dbg !102

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !102

merge26:                                          ; preds = %else25
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.arm30:                                      ; preds = %match.next
  br label %match.end, !dbg !102

then35:                                           ; preds = %match.end
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !108
  %e39 = load i64, ptr %e, align 8, !dbg !108
  %call40 = call i64 @try_rewrite_test_assert(i64 %ctx38, i64 %e39), !dbg !108
  %rewritten = alloca i64, align 8, !dbg !108
  store i64 %call40, ptr %rewritten, align 8, !dbg !108
    #dbg_declare(ptr %rewritten, !8, !DIExpression(), !109)
  %ne = icmp ne i64 %call40, -2, !dbg !108
  %ne.i64 = zext i1 %ne to i64, !dbg !108
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !108
  br i1 %cond41, label %then42, label %else43, !dbg !108

else36:                                           ; preds = %match.end
  br label %merge37, !dbg !110

merge37:                                          ; preds = %else36, %merge44
  %ifval = phi i64 [ 0, %merge44 ], [ 0, %else36 ], !dbg !110
  %e45 = load i64, ptr %e, align 8, !dbg !110
  %xm.ptr46 = inttoptr i64 %e45 to ptr, !dbg !110
  %fget47 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr46), !dbg !110
  %match.res48 = alloca i64, align 8, !dbg !110
  store i64 0, ptr %match.res48, align 8, !dbg !110
  %is.null49 = icmp eq i64 %fget47, 0, !dbg !110
  br i1 %is.null49, label %tag.null51, label %tag.gep50, !dbg !110

then42:                                           ; preds = %then35
  ret i64 %call40, !dbg !110

else43:                                           ; preds = %then35
  br label %merge44, !dbg !110

merge44:                                          ; preds = %else43
  br label %merge37, !dbg !110

tag.gep50:                                        ; preds = %merge37
  %subj.ptr53 = inttoptr i64 %fget47 to ptr, !dbg !110
  %tag.ptr54 = getelementptr inbounds nuw %Expr, ptr %subj.ptr53, i32 0, i32 0, !dbg !110
  %tag.i855 = load i8, ptr %tag.ptr54, align 1, !dbg !110
  %tag.ext56 = zext i8 %tag.i855 to i64, !dbg !110
  br label %tag.done52, !dbg !110

tag.null51:                                       ; preds = %merge37
  %tag.mask57 = and i64 %fget47, 255, !dbg !110
  br label %tag.done52, !dbg !110

tag.done52:                                       ; preds = %tag.null51, %tag.gep50
  %tag58 = phi i64 [ %tag.ext56, %tag.gep50 ], [ %tag.mask57, %tag.null51 ], !dbg !110
  %ctor.ptr61 = call ptr @Expr.Field(), !dbg !110
  %ctag.ptr62 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr61, i32 0, i32 0, !dbg !110
  %ctag.i863 = load i8, ptr %ctag.ptr62, align 1, !dbg !110
  %ctag64 = zext i8 %ctag.i863 to i64, !dbg !110
  %match.cmp65 = icmp eq i64 %tag58, %ctag64, !dbg !110
  br i1 %match.cmp65, label %match.arm60, label %match.next66, !dbg !110

match.end59:                                      ; preds = %match.arm783, %match.end83
  %match.val784 = load i64, ptr %match.res48, align 8, !dbg !111
  %callee = alloca i64, align 8, !dbg !112
  %ctx785 = load i64, ptr %ctx, align 8, !dbg !112
  %e786 = load i64, ptr %e, align 8, !dbg !112
  %xm.ptr787 = inttoptr i64 %e786 to ptr, !dbg !112
  %fget788 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr787), !dbg !112
  %call789 = call i64 @codegen_expr(i64 %ctx785, i64 %fget788), !dbg !112
  store i64 %call789, ptr %callee, align 8, !dbg !112
    #dbg_declare(ptr %callee, !86, !DIExpression(), !113)
  %callee790 = load i64, ptr %callee, align 8, !dbg !112
  %eq791 = icmp eq i64 %callee790, 0, !dbg !112
  %eq.i64792 = zext i1 %eq791 to i64, !dbg !112
  %cond793 = trunc i64 %eq.i64792 to i1, !dbg !112
  br i1 %cond793, label %then794, label %else795, !dbg !112

match.arm60:                                      ; preds = %tag.done52
  %subj.ptr267 = inttoptr i64 %fget47 to ptr, !dbg !110
  %pay.ptr68 = getelementptr inbounds nuw %Expr, ptr %subj.ptr267, i32 0, i32 1, !dbg !110
  %payload69 = load i64, ptr %pay.ptr68, align 8, !dbg !110
  %call70 = call i64 @FieldExpr.__field_get_field(i64 %payload69), !dbg !114
  %fe_field = alloca i64, align 8, !dbg !114
  store i64 %call70, ptr %fe_field, align 8, !dbg !114
    #dbg_declare(ptr %fe_field, !9, !DIExpression(), !115)
  %call71 = call i64 @FieldExpr.__field_get_x(i64 %payload69), !dbg !114
  %match.res72 = alloca i64, align 8, !dbg !114
  store i64 0, ptr %match.res72, align 8, !dbg !114
  %is.null73 = icmp eq i64 %call71, 0, !dbg !114
  br i1 %is.null73, label %tag.null75, label %tag.gep74, !dbg !114

match.next66:                                     ; preds = %tag.done52
  br label %match.arm783, !dbg !111

tag.gep74:                                        ; preds = %match.arm60
  %subj.ptr77 = inttoptr i64 %call71 to ptr, !dbg !114
  %tag.ptr78 = getelementptr inbounds nuw %Expr, ptr %subj.ptr77, i32 0, i32 0, !dbg !114
  %tag.i879 = load i8, ptr %tag.ptr78, align 1, !dbg !114
  %tag.ext80 = zext i8 %tag.i879 to i64, !dbg !114
  br label %tag.done76, !dbg !114

tag.null75:                                       ; preds = %match.arm60
  %tag.mask81 = and i64 %call71, 255, !dbg !114
  br label %tag.done76, !dbg !114

tag.done76:                                       ; preds = %tag.null75, %tag.gep74
  %tag82 = phi i64 [ %tag.ext80, %tag.gep74 ], [ %tag.mask81, %tag.null75 ], !dbg !114
  %ctor.ptr85 = call ptr @Expr.Ident(), !dbg !114
  %ctag.ptr86 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr85, i32 0, i32 0, !dbg !114
  %ctag.i887 = load i8, ptr %ctag.ptr86, align 1, !dbg !114
  %ctag88 = zext i8 %ctag.i887 to i64, !dbg !114
  %match.cmp89 = icmp eq i64 %tag82, %ctag88, !dbg !114
  br i1 %match.cmp89, label %match.arm84, label %match.next90, !dbg !114

match.end83:                                      ; No predecessors!
  %match.val782 = load i64, ptr %match.res72, align 8, !dbg !111
  store i64 %match.val782, ptr %match.res48, align 8, !dbg !111
  br label %match.end59, !dbg !111

match.arm84:                                      ; preds = %tag.done76
  %subj.ptr291 = inttoptr i64 %call71 to ptr, !dbg !114
  %pay.ptr92 = getelementptr inbounds nuw %Expr, ptr %subj.ptr291, i32 0, i32 1, !dbg !114
  %payload93 = load i64, ptr %pay.ptr92, align 8, !dbg !114
  %call94 = call i64 @IdentExpr.__field_get_name(i64 %payload93), !dbg !116
  %id_name = alloca i64, align 8, !dbg !116
  store i64 %call94, ptr %id_name, align 8, !dbg !116
    #dbg_declare(ptr %id_name, !10, !DIExpression(), !117)
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !118
  %call96 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx95, i64 %call94, i64 %call70), !dbg !118
  %tag97 = alloca i64, align 8, !dbg !118
  store i64 %call96, ptr %tag97, align 8, !dbg !118
    #dbg_declare(ptr %tag97, !11, !DIExpression(), !119)
  %ne98 = icmp ne i64 %call96, -1, !dbg !118
  %ne.i6499 = zext i1 %ne98 to i64, !dbg !118
  %cond100 = trunc i64 %ne.i6499 to i1, !dbg !118
  br i1 %cond100, label %then101, label %else102, !dbg !118

match.next90:                                     ; preds = %tag.done76
  br label %match.arm671, !dbg !120

then101:                                          ; preds = %match.arm84
  %e104 = load i64, ptr %e, align 8, !dbg !121
  %xm.ptr105 = inttoptr i64 %e104 to ptr, !dbg !121
  %fget106 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr105), !dbg !121
  %args = alloca i64, align 8, !dbg !121
  store i64 %fget106, ptr %args, align 8, !dbg !121
    #dbg_declare(ptr %args, !12, !DIExpression(), !122)
  %call107 = call i64 @List.len(i64 %fget106), !dbg !123
  %arg_count = alloca i64, align 8, !dbg !123
  store i64 %call107, ptr %arg_count, align 8, !dbg !123
    #dbg_declare(ptr %arg_count, !13, !DIExpression(), !124)
  %call108 = call i64 @abi_is_typed(), !dbg !123
  %ne109 = icmp ne i64 %call108, 0, !dbg !123
  %ne.i64110 = zext i1 %ne109 to i64, !dbg !123
  %and.l = trunc i64 %ne.i64110 to i1, !dbg !123
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !123

else102:                                          ; preds = %match.arm84
  br label %merge103, !dbg !125

merge103:                                         ; preds = %else102
  %a.ptr205 = inttoptr i64 %call94 to ptr, !dbg !126
  %a.ptr206 = inttoptr i64 %call70 to ptr, !dbg !126
  %call207 = call ptr @vela_str_concat3(ptr %a.ptr205, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), ptr %a.ptr206), !dbg !126
  %r.nat208 = ptrtoint ptr %call207 to i64, !dbg !126
  %qualified = alloca i64, align 8, !dbg !126
  store i64 %r.nat208, ptr %qualified, align 8, !dbg !126
    #dbg_declare(ptr %qualified, !28, !DIExpression(), !127)
  %ctx209 = load i64, ptr %ctx, align 8, !dbg !128
  %xm.ptr210 = inttoptr i64 %ctx209 to ptr, !dbg !128
  %fget211 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr210), !dbg !128
  %a.ptr212 = inttoptr i64 %r.nat208 to ptr, !dbg !128
  %call213 = call i64 @LLVMGetNamedFunction(i64 %fget211, ptr %a.ptr212), !dbg !128
  %qfn = alloca i64, align 8, !dbg !128
  store i64 %call213, ptr %qfn, align 8, !dbg !128
    #dbg_declare(ptr %qfn, !29, !DIExpression(), !129)
  %ne214 = icmp ne i64 %call213, 0, !dbg !128
  %ne.i64215 = zext i1 %ne214 to i64, !dbg !128
  %cond216 = trunc i64 %ne.i64215 to i1, !dbg !128
  br i1 %cond216, label %then217, label %else218, !dbg !128

and.rhs:                                          ; preds = %then101
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !123
  %call112 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx111, i64 %call94), !dbg !123
  %ne113 = icmp ne i64 %call112, 0, !dbg !123
  %ne.i64114 = zext i1 %ne113 to i64, !dbg !123
  %and.r = trunc i64 %ne.i64114 to i1, !dbg !123
  br label %and.merge, !dbg !123

and.merge:                                        ; preds = %and.rhs, %then101
  %and = phi i64 [ 0, %then101 ], [ %ne.i64114, %and.rhs ], !dbg !123
  %cond115 = trunc i64 %and to i1, !dbg !123
  br i1 %cond115, label %then116, label %else117, !dbg !123

then116:                                          ; preds = %and.merge
  %a.ptr = inttoptr i64 %call94 to ptr, !dbg !130
  %a.ptr119 = inttoptr i64 %call70 to ptr, !dbg !130
  %call120 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr %a.ptr119), !dbg !130
  %r.nat = ptrtoint ptr %call120 to i64, !dbg !130
  %ctor_name = alloca i64, align 8, !dbg !130
  store i64 %r.nat, ptr %ctor_name, align 8, !dbg !130
    #dbg_declare(ptr %ctor_name, !14, !DIExpression(), !131)
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !132
  %call122 = call i64 @get_or_declare_fn(i64 %ctx121, i64 %r.nat, i64 %call107), !dbg !132
  %ctor_fn = alloca i64, align 8, !dbg !132
  store i64 %call122, ptr %ctor_fn, align 8, !dbg !132
    #dbg_declare(ptr %ctor_fn, !15, !DIExpression(), !133)
  %eq = icmp eq i64 %call107, 0, !dbg !132
  %eq.i64 = zext i1 %eq to i64, !dbg !132
  %cond123 = trunc i64 %eq.i64 to i1, !dbg !132
  br i1 %cond123, label %then124, label %else125, !dbg !132

else117:                                          ; preds = %and.merge
  br label %merge118, !dbg !134

merge118:                                         ; preds = %else117
  %eq175 = icmp eq i64 %call107, 0, !dbg !134
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !134
  %cond177 = trunc i64 %eq.i64176 to i1, !dbg !134
  br i1 %cond177, label %then178, label %else179, !dbg !134

then124:                                          ; preds = %then116
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !135
  %xm.ptr128 = inttoptr i64 %ctx127 to ptr, !dbg !135
  %fget129 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr128), !dbg !135
  %call130 = call i64 @LLVMFunctionType(i64 %fget129, i64 0, i64 0, i64 0), !dbg !135
  %ctor_ty = alloca i64, align 8, !dbg !135
  store i64 %call130, ptr %ctor_ty, align 8, !dbg !135
    #dbg_declare(ptr %ctor_ty, !16, !DIExpression(), !136)
  %no_args = alloca i64, align 8, !dbg !137
  %call131 = call i64 @List.new(), !dbg !137
  store i64 %call131, ptr %no_args, align 8, !dbg !137
    #dbg_declare(ptr %no_args, !17, !DIExpression(), !138)
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !139
  %xm.ptr133 = inttoptr i64 %ctx132 to ptr, !dbg !139
  %fget134 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr133), !dbg !139
  %no_args135 = load i64, ptr %no_args, align 8, !dbg !139
  %call136 = call i64 @vela_build_call(i64 %fget134, i64 %call130, i64 %call122, i64 %no_args135, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !139
  %ep = alloca i64, align 8, !dbg !139
  store i64 %call136, ptr %ep, align 8, !dbg !139
    #dbg_declare(ptr %ep, !18, !DIExpression(), !140)
  %ctx137 = load i64, ptr %ctx, align 8, !dbg !141
  %xm.ptr138 = inttoptr i64 %ctx137 to ptr, !dbg !141
  %fget139 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr138), !dbg !141
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !141
  %a.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !141
  %call142 = call i64 @codegen_target_ty_size(ptr %a.ptr141), !dbg !141
  %call143 = call i64 @LLVMBuildPtrToInt(i64 %fget139, i64 %call136, i64 %call142, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !141
  ret i64 %call143, !dbg !141

else125:                                          ; preds = %then116
  br label %merge126, !dbg !141

merge126:                                         ; preds = %else125
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !142
  %idx = call i64 @List.__index(i64 %fget106, i64 0), !dbg !142
  %call145 = call i64 @codegen_expr(i64 %ctx144, i64 %idx), !dbg !142
  %payload146 = alloca i64, align 8, !dbg !142
  store i64 %call145, ptr %payload146, align 8, !dbg !142
    #dbg_declare(ptr %payload146, !19, !DIExpression(), !143)
  %ctor_args = alloca i64, align 8, !dbg !144
  %call147 = call i64 @List.new(), !dbg !144
  store i64 %call147, ptr %ctor_args, align 8, !dbg !144
    #dbg_declare(ptr %ctor_args, !20, !DIExpression(), !145)
  %ctor_args148 = load i64, ptr %ctor_args, align 8, !dbg !144
  %call149 = call i64 @List.push(i64 %ctor_args148, i64 %call145), !dbg !144
  %param_types = alloca i64, align 8, !dbg !146
  %call150 = call i64 @List.new(), !dbg !146
  store i64 %call150, ptr %param_types, align 8, !dbg !146
    #dbg_declare(ptr %param_types, !21, !DIExpression(), !147)
  %param_types151 = load i64, ptr %param_types, align 8, !dbg !146
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !146
  %a.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !146
  %call154 = call i64 @codegen_target_ty_size(ptr %a.ptr153), !dbg !146
  %call155 = call i64 @List.push(i64 %param_types151, i64 %call154), !dbg !146
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !148
  %xm.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !148
  %fget158 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr157), !dbg !148
  %param_types159 = load i64, ptr %param_types, align 8, !dbg !148
  %call160 = call i64 @vela_make_fn_type_typed(i64 %fget158, i64 %param_types159, i64 0), !dbg !148
  %ctor_ty161 = alloca i64, align 8, !dbg !148
  store i64 %call160, ptr %ctor_ty161, align 8, !dbg !148
    #dbg_declare(ptr %ctor_ty161, !22, !DIExpression(), !149)
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !150
  %xm.ptr163 = inttoptr i64 %ctx162 to ptr, !dbg !150
  %fget164 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr163), !dbg !150
  %ctor_args165 = load i64, ptr %ctor_args, align 8, !dbg !150
  %call166 = call i64 @vela_build_call(i64 %fget164, i64 %call160, i64 %call122, i64 %ctor_args165, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !150
  %ep167 = alloca i64, align 8, !dbg !150
  store i64 %call166, ptr %ep167, align 8, !dbg !150
    #dbg_declare(ptr %ep167, !23, !DIExpression(), !151)
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !134
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !134
  %fget170 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr169), !dbg !134
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !134
  %a.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !134
  %call173 = call i64 @codegen_target_ty_size(ptr %a.ptr172), !dbg !134
  %call174 = call i64 @LLVMBuildPtrToInt(i64 %fget170, i64 %call166, i64 %call173, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !134
  ret i64 %call174, !dbg !134

then178:                                          ; preds = %merge118
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !152
  %a.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !152
  %call183 = call i64 @codegen_target_ty_size(ptr %a.ptr182), !dbg !152
  %call184 = call i64 @LLVMConstInt(i64 %call183, i64 %call96, i64 0), !dbg !152
  ret i64 %call184, !dbg !152

else179:                                          ; preds = %merge118
  br label %merge180, !dbg !152

merge180:                                         ; preds = %else179
  %ctx185 = load i64, ptr %ctx, align 8, !dbg !153
  %idx186 = call i64 @List.__index(i64 %fget106, i64 0), !dbg !153
  %call187 = call i64 @codegen_expr(i64 %ctx185, i64 %idx186), !dbg !153
  %payload188 = alloca i64, align 8, !dbg !153
  store i64 %call187, ptr %payload188, align 8, !dbg !153
    #dbg_declare(ptr %payload188, !24, !DIExpression(), !154)
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !155
  %a.ptr190 = inttoptr i64 %ctx189 to ptr, !dbg !155
  %call191 = call i64 @codegen_target_ty_size(ptr %a.ptr190), !dbg !155
  %call192 = call i64 @LLVMConstInt(i64 %call191, i64 %call96, i64 0), !dbg !155
  %tag_val = alloca i64, align 8, !dbg !155
  store i64 %call192, ptr %tag_val, align 8, !dbg !155
    #dbg_declare(ptr %tag_val, !25, !DIExpression(), !156)
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !157
  %a.ptr194 = inttoptr i64 %ctx193 to ptr, !dbg !157
  %call195 = call i64 @codegen_target_ty_size(ptr %a.ptr194), !dbg !157
  %call196 = call i64 @LLVMConstInt(i64 %call195, i64 8, i64 0), !dbg !157
  %eight = alloca i64, align 8, !dbg !157
  store i64 %call196, ptr %eight, align 8, !dbg !157
    #dbg_declare(ptr %eight, !26, !DIExpression(), !158)
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !159
  %xm.ptr198 = inttoptr i64 %ctx197 to ptr, !dbg !159
  %fget199 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr198), !dbg !159
  %call200 = call i64 @LLVMBuildShl(i64 %fget199, i64 %call187, i64 %call196, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !159
  %shifted = alloca i64, align 8, !dbg !159
  store i64 %call200, ptr %shifted, align 8, !dbg !159
    #dbg_declare(ptr %shifted, !27, !DIExpression(), !160)
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !125
  %xm.ptr202 = inttoptr i64 %ctx201 to ptr, !dbg !125
  %fget203 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr202), !dbg !125
  %call204 = call i64 @LLVMBuildOr(i64 %fget203, i64 %call200, i64 %call192, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !125
  ret i64 %call204, !dbg !125

then217:                                          ; preds = %merge103
  %call220 = call i64 @LLVMCountParams(i64 %call213), !dbg !161
  %q_params = alloca i64, align 8, !dbg !161
  store i64 %call220, ptr %q_params, align 8, !dbg !161
    #dbg_declare(ptr %q_params, !30, !DIExpression(), !162)
  %e221 = load i64, ptr %e, align 8, !dbg !163
  %xm.ptr222 = inttoptr i64 %e221 to ptr, !dbg !163
  %fget223 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr222), !dbg !163
  %call224 = call i64 @List.len(i64 %fget223), !dbg !163
  %q_args = alloca i64, align 8, !dbg !163
  store i64 %call224, ptr %q_args, align 8, !dbg !163
    #dbg_declare(ptr %q_args, !31, !DIExpression(), !164)
  %eq225 = icmp eq i64 %call220, 0, !dbg !163
  %eq.i64226 = zext i1 %eq225 to i64, !dbg !163
  %and.l227 = trunc i64 %eq.i64226 to i1, !dbg !163
  br i1 %and.l227, label %and.rhs228, label %and.merge229, !dbg !163

else218:                                          ; preds = %merge103
  br label %merge219, !dbg !165

merge219:                                         ; preds = %else218
  %call414 = call i64 @__expr_str_eq(i64 %call94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !165
  %cond415 = trunc i64 %call414 to i1, !dbg !165
  br i1 %cond415, label %then416, label %else417, !dbg !165

and.rhs228:                                       ; preds = %then217
  %gt = icmp sgt i64 %call224, 0, !dbg !163
  %gt.i64 = zext i1 %gt to i64, !dbg !163
  %and.r230 = trunc i64 %gt.i64 to i1, !dbg !163
  br label %and.merge229, !dbg !163

and.merge229:                                     ; preds = %and.rhs228, %then217
  %and231 = phi i64 [ 0, %then217 ], [ %gt.i64, %and.rhs228 ], !dbg !163
  %cond232 = trunc i64 %and231 to i1, !dbg !163
  br i1 %cond232, label %then233, label %else234, !dbg !163

then233:                                          ; preds = %and.merge229
  %a.ptr236 = inttoptr i64 %call70 to ptr, !dbg !166
  %call237 = call i64 @byte_at(ptr %a.ptr236, i64 0), !dbg !166
  %first_ch = alloca i64, align 8, !dbg !166
  store i64 %call237, ptr %first_ch, align 8, !dbg !166
    #dbg_declare(ptr %first_ch, !32, !DIExpression(), !167)
  %ge = icmp sge i64 %call237, 65, !dbg !166
  %ge.i64 = zext i1 %ge to i64, !dbg !166
  %and.l238 = trunc i64 %ge.i64 to i1, !dbg !166
  br i1 %and.l238, label %and.rhs239, label %and.merge240, !dbg !166

else234:                                          ; preds = %and.merge229
  br label %merge235, !dbg !168

merge235:                                         ; preds = %else234, %merge246
  %ifval332 = phi i64 [ 0, %merge246 ], [ 0, %else234 ], !dbg !168
  %call333 = call i64 @abi_is_typed(), !dbg !168
  %ne334 = icmp ne i64 %call333, 0, !dbg !168
  %ne.i64335 = zext i1 %ne334 to i64, !dbg !168
  %and.l336 = trunc i64 %ne.i64335 to i1, !dbg !168
  br i1 %and.l336, label %and.rhs337, label %and.merge338, !dbg !168

and.rhs239:                                       ; preds = %then233
  %le = icmp sle i64 %call237, 90, !dbg !166
  %le.i64 = zext i1 %le to i64, !dbg !166
  %and.r241 = trunc i64 %le.i64 to i1, !dbg !166
  br label %and.merge240, !dbg !166

and.merge240:                                     ; preds = %and.rhs239, %then233
  %and242 = phi i64 [ 0, %then233 ], [ %le.i64, %and.rhs239 ], !dbg !166
  %cond243 = trunc i64 %and242 to i1, !dbg !166
  br i1 %cond243, label %then244, label %else245, !dbg !166

then244:                                          ; preds = %and.merge240
  %call247 = call i64 @abi_is_typed(), !dbg !166
  %ne248 = icmp ne i64 %call247, 0, !dbg !166
  %ne.i64249 = zext i1 %ne248 to i64, !dbg !166
  %and.l250 = trunc i64 %ne.i64249 to i1, !dbg !166
  br i1 %and.l250, label %and.rhs251, label %and.merge252, !dbg !166

else245:                                          ; preds = %and.merge240
  br label %merge246, !dbg !168

merge246:                                         ; preds = %else245
  br label %merge235, !dbg !168

and.rhs251:                                       ; preds = %then244
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !166
  %call254 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx253, i64 %call94), !dbg !166
  %and.r255 = trunc i64 %call254 to i1, !dbg !166
  br label %and.merge252, !dbg !166

and.merge252:                                     ; preds = %and.rhs251, %then244
  %and256 = phi i64 [ 0, %then244 ], [ %call254, %and.rhs251 ], !dbg !166
  %cond257 = trunc i64 %and256 to i1, !dbg !166
  br i1 %cond257, label %then258, label %else259, !dbg !166

then258:                                          ; preds = %and.merge252
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !169
  %e262 = load i64, ptr %e, align 8, !dbg !169
  %xm.ptr263 = inttoptr i64 %e262 to ptr, !dbg !169
  %fget264 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr263), !dbg !169
  %idx265 = call i64 @List.__index(i64 %fget264, i64 0), !dbg !169
  %call266 = call i64 @codegen_expr(i64 %ctx261, i64 %idx265), !dbg !169
  %payload267 = alloca i64, align 8, !dbg !169
  store i64 %call266, ptr %payload267, align 8, !dbg !169
    #dbg_declare(ptr %payload267, !33, !DIExpression(), !170)
  %ctor_args268 = alloca i64, align 8, !dbg !171
  %call269 = call i64 @List.new(), !dbg !171
  store i64 %call269, ptr %ctor_args268, align 8, !dbg !171
    #dbg_declare(ptr %ctor_args268, !34, !DIExpression(), !172)
  %ctor_args270 = load i64, ptr %ctor_args268, align 8, !dbg !171
  %call271 = call i64 @List.push(i64 %ctor_args270, i64 %call266), !dbg !171
  %param_types272 = alloca i64, align 8, !dbg !173
  %call273 = call i64 @List.new(), !dbg !173
  store i64 %call273, ptr %param_types272, align 8, !dbg !173
    #dbg_declare(ptr %param_types272, !35, !DIExpression(), !174)
  %param_types274 = load i64, ptr %param_types272, align 8, !dbg !173
  %ctx275 = load i64, ptr %ctx, align 8, !dbg !173
  %a.ptr276 = inttoptr i64 %ctx275 to ptr, !dbg !173
  %call277 = call i64 @codegen_target_ty_size(ptr %a.ptr276), !dbg !173
  %call278 = call i64 @List.push(i64 %param_types274, i64 %call277), !dbg !173
  %ctx279 = load i64, ptr %ctx, align 8, !dbg !175
  %xm.ptr280 = inttoptr i64 %ctx279 to ptr, !dbg !175
  %fget281 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr280), !dbg !175
  %param_types282 = load i64, ptr %param_types272, align 8, !dbg !175
  %call283 = call i64 @vela_make_fn_type_typed(i64 %fget281, i64 %param_types282, i64 0), !dbg !175
  %ctor_ty284 = alloca i64, align 8, !dbg !175
  store i64 %call283, ptr %ctor_ty284, align 8, !dbg !175
    #dbg_declare(ptr %ctor_ty284, !36, !DIExpression(), !176)
  %ctx285 = load i64, ptr %ctx, align 8, !dbg !177
  %xm.ptr286 = inttoptr i64 %ctx285 to ptr, !dbg !177
  %fget287 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr286), !dbg !177
  %ctor_args288 = load i64, ptr %ctor_args268, align 8, !dbg !177
  %call289 = call i64 @vela_build_call(i64 %fget287, i64 %call283, i64 %call213, i64 %ctor_args288, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !177
  %ep290 = alloca i64, align 8, !dbg !177
  store i64 %call289, ptr %ep290, align 8, !dbg !177
    #dbg_declare(ptr %ep290, !37, !DIExpression(), !178)
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !179
  %xm.ptr292 = inttoptr i64 %ctx291 to ptr, !dbg !179
  %fget293 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr292), !dbg !179
  %ctx294 = load i64, ptr %ctx, align 8, !dbg !179
  %a.ptr295 = inttoptr i64 %ctx294 to ptr, !dbg !179
  %call296 = call i64 @codegen_target_ty_size(ptr %a.ptr295), !dbg !179
  %call297 = call i64 @LLVMBuildPtrToInt(i64 %fget293, i64 %call289, i64 %call296, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !179
  ret i64 %call297, !dbg !179

else259:                                          ; preds = %and.merge252
  br label %merge260, !dbg !179

merge260:                                         ; preds = %else259
  %ctx298 = load i64, ptr %ctx, align 8, !dbg !180
  %a.ptr299 = inttoptr i64 %ctx298 to ptr, !dbg !180
  %call300 = call i64 @codegen_target_ty_size(ptr %a.ptr299), !dbg !180
  %call301 = call i64 @LLVMFunctionType(i64 %call300, i64 0, i64 0, i64 0), !dbg !180
  %ctor_ty302 = alloca i64, align 8, !dbg !180
  store i64 %call301, ptr %ctor_ty302, align 8, !dbg !180
    #dbg_declare(ptr %ctor_ty302, !38, !DIExpression(), !181)
  %no_args303 = alloca i64, align 8, !dbg !182
  %call304 = call i64 @List.new(), !dbg !182
  store i64 %call304, ptr %no_args303, align 8, !dbg !182
    #dbg_declare(ptr %no_args303, !39, !DIExpression(), !183)
  %ctx305 = load i64, ptr %ctx, align 8, !dbg !184
  %xm.ptr306 = inttoptr i64 %ctx305 to ptr, !dbg !184
  %fget307 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr306), !dbg !184
  %no_args308 = load i64, ptr %no_args303, align 8, !dbg !184
  %call309 = call i64 @vela_build_call(i64 %fget307, i64 %call301, i64 %call213, i64 %no_args308, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !184
  %tag_val310 = alloca i64, align 8, !dbg !184
  store i64 %call309, ptr %tag_val310, align 8, !dbg !184
    #dbg_declare(ptr %tag_val310, !40, !DIExpression(), !185)
  %ctx311 = load i64, ptr %ctx, align 8, !dbg !186
  %e312 = load i64, ptr %e, align 8, !dbg !186
  %xm.ptr313 = inttoptr i64 %e312 to ptr, !dbg !186
  %fget314 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr313), !dbg !186
  %idx315 = call i64 @List.__index(i64 %fget314, i64 0), !dbg !186
  %call316 = call i64 @codegen_expr(i64 %ctx311, i64 %idx315), !dbg !186
  %payload317 = alloca i64, align 8, !dbg !186
  store i64 %call316, ptr %payload317, align 8, !dbg !186
    #dbg_declare(ptr %payload317, !41, !DIExpression(), !187)
  %ctx318 = load i64, ptr %ctx, align 8, !dbg !188
  %a.ptr319 = inttoptr i64 %ctx318 to ptr, !dbg !188
  %call320 = call i64 @codegen_target_ty_size(ptr %a.ptr319), !dbg !188
  %call321 = call i64 @LLVMConstInt(i64 %call320, i64 8, i64 0), !dbg !188
  %eight322 = alloca i64, align 8, !dbg !188
  store i64 %call321, ptr %eight322, align 8, !dbg !188
    #dbg_declare(ptr %eight322, !42, !DIExpression(), !189)
  %ctx323 = load i64, ptr %ctx, align 8, !dbg !190
  %xm.ptr324 = inttoptr i64 %ctx323 to ptr, !dbg !190
  %fget325 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr324), !dbg !190
  %call326 = call i64 @LLVMBuildShl(i64 %fget325, i64 %call316, i64 %call321, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !190
  %shifted327 = alloca i64, align 8, !dbg !190
  store i64 %call326, ptr %shifted327, align 8, !dbg !190
    #dbg_declare(ptr %shifted327, !43, !DIExpression(), !191)
  %ctx328 = load i64, ptr %ctx, align 8, !dbg !168
  %xm.ptr329 = inttoptr i64 %ctx328 to ptr, !dbg !168
  %fget330 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr329), !dbg !168
  %call331 = call i64 @LLVMBuildOr(i64 %fget330, i64 %call326, i64 %call309, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !168
  ret i64 %call331, !dbg !168

and.rhs337:                                       ; preds = %merge235
  %eq339 = icmp eq i64 %call220, 1, !dbg !168
  %eq.i64340 = zext i1 %eq339 to i64, !dbg !168
  %and.r341 = trunc i64 %eq.i64340 to i1, !dbg !168
  br label %and.merge338, !dbg !168

and.merge338:                                     ; preds = %and.rhs337, %merge235
  %and342 = phi i64 [ 0, %merge235 ], [ %eq.i64340, %and.rhs337 ], !dbg !168
  %and.l343 = trunc i64 %and342 to i1, !dbg !168
  br i1 %and.l343, label %and.rhs344, label %and.merge345, !dbg !168

and.rhs344:                                       ; preds = %and.merge338
  %gt346 = icmp sgt i64 %call224, 0, !dbg !168
  %gt.i64347 = zext i1 %gt346 to i64, !dbg !168
  %and.r348 = trunc i64 %gt.i64347 to i1, !dbg !168
  br label %and.merge345, !dbg !168

and.merge345:                                     ; preds = %and.rhs344, %and.merge338
  %and349 = phi i64 [ 0, %and.merge338 ], [ %gt.i64347, %and.rhs344 ], !dbg !168
  %cond350 = trunc i64 %and349 to i1, !dbg !168
  br i1 %cond350, label %then351, label %else352, !dbg !168

then351:                                          ; preds = %and.merge345
  %a.ptr354 = inttoptr i64 %call70 to ptr, !dbg !192
  %call355 = call i64 @byte_at(ptr %a.ptr354, i64 0), !dbg !192
  %first_ch356 = alloca i64, align 8, !dbg !192
  store i64 %call355, ptr %first_ch356, align 8, !dbg !192
    #dbg_declare(ptr %first_ch356, !44, !DIExpression(), !193)
  %ge357 = icmp sge i64 %call355, 65, !dbg !192
  %ge.i64358 = zext i1 %ge357 to i64, !dbg !192
  %and.l359 = trunc i64 %ge.i64358 to i1, !dbg !192
  br i1 %and.l359, label %and.rhs360, label %and.merge361, !dbg !192

else352:                                          ; preds = %and.merge345
  br label %merge353, !dbg !194

merge353:                                         ; preds = %else352, %merge369
  %ifval407 = phi i64 [ 0, %merge369 ], [ 0, %else352 ], !dbg !194
  %ctx408 = load i64, ptr %ctx, align 8, !dbg !165
  %e409 = load i64, ptr %e, align 8, !dbg !165
  %a.ptr410 = inttoptr i64 %ctx408 to ptr, !dbg !165
  %a.ptr411 = inttoptr i64 %r.nat208 to ptr, !dbg !165
  %a.ptr412 = inttoptr i64 %e409 to ptr, !dbg !165
  %call413 = call i64 @codegen_call_with_fn(ptr %a.ptr410, i64 %call213, ptr %a.ptr411, ptr %a.ptr412), !dbg !165
  ret i64 %call413, !dbg !165

and.rhs360:                                       ; preds = %then351
  %le362 = icmp sle i64 %call355, 90, !dbg !192
  %le.i64363 = zext i1 %le362 to i64, !dbg !192
  %and.r364 = trunc i64 %le.i64363 to i1, !dbg !192
  br label %and.merge361, !dbg !192

and.merge361:                                     ; preds = %and.rhs360, %then351
  %and365 = phi i64 [ 0, %then351 ], [ %le.i64363, %and.rhs360 ], !dbg !192
  %cond366 = trunc i64 %and365 to i1, !dbg !192
  br i1 %cond366, label %then367, label %else368, !dbg !192

then367:                                          ; preds = %and.merge361
  %ctx370 = load i64, ptr %ctx, align 8, !dbg !195
  %e371 = load i64, ptr %e, align 8, !dbg !195
  %xm.ptr372 = inttoptr i64 %e371 to ptr, !dbg !195
  %fget373 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr372), !dbg !195
  %idx374 = call i64 @List.__index(i64 %fget373, i64 0), !dbg !195
  %call375 = call i64 @codegen_expr(i64 %ctx370, i64 %idx374), !dbg !195
  %payload376 = alloca i64, align 8, !dbg !195
  store i64 %call375, ptr %payload376, align 8, !dbg !195
    #dbg_declare(ptr %payload376, !45, !DIExpression(), !196)
  %ctor_args377 = alloca i64, align 8, !dbg !197
  %call378 = call i64 @List.new(), !dbg !197
  store i64 %call378, ptr %ctor_args377, align 8, !dbg !197
    #dbg_declare(ptr %ctor_args377, !46, !DIExpression(), !198)
  %ctor_args379 = load i64, ptr %ctor_args377, align 8, !dbg !197
  %call380 = call i64 @List.push(i64 %ctor_args379, i64 %call375), !dbg !197
  %param_types381 = alloca i64, align 8, !dbg !199
  %call382 = call i64 @List.new(), !dbg !199
  store i64 %call382, ptr %param_types381, align 8, !dbg !199
    #dbg_declare(ptr %param_types381, !47, !DIExpression(), !200)
  %param_types383 = load i64, ptr %param_types381, align 8, !dbg !199
  %ctx384 = load i64, ptr %ctx, align 8, !dbg !199
  %a.ptr385 = inttoptr i64 %ctx384 to ptr, !dbg !199
  %call386 = call i64 @codegen_target_ty_size(ptr %a.ptr385), !dbg !199
  %call387 = call i64 @List.push(i64 %param_types383, i64 %call386), !dbg !199
  %ctx388 = load i64, ptr %ctx, align 8, !dbg !201
  %xm.ptr389 = inttoptr i64 %ctx388 to ptr, !dbg !201
  %fget390 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr389), !dbg !201
  %param_types391 = load i64, ptr %param_types381, align 8, !dbg !201
  %call392 = call i64 @vela_make_fn_type_typed(i64 %fget390, i64 %param_types391, i64 0), !dbg !201
  %ctor_ty393 = alloca i64, align 8, !dbg !201
  store i64 %call392, ptr %ctor_ty393, align 8, !dbg !201
    #dbg_declare(ptr %ctor_ty393, !48, !DIExpression(), !202)
  %ctx394 = load i64, ptr %ctx, align 8, !dbg !203
  %xm.ptr395 = inttoptr i64 %ctx394 to ptr, !dbg !203
  %fget396 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr395), !dbg !203
  %ctor_args397 = load i64, ptr %ctor_args377, align 8, !dbg !203
  %call398 = call i64 @vela_build_call(i64 %fget396, i64 %call392, i64 %call213, i64 %ctor_args397, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !203
  %ep399 = alloca i64, align 8, !dbg !203
  store i64 %call398, ptr %ep399, align 8, !dbg !203
    #dbg_declare(ptr %ep399, !49, !DIExpression(), !204)
  %ctx400 = load i64, ptr %ctx, align 8, !dbg !194
  %xm.ptr401 = inttoptr i64 %ctx400 to ptr, !dbg !194
  %fget402 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr401), !dbg !194
  %ctx403 = load i64, ptr %ctx, align 8, !dbg !194
  %a.ptr404 = inttoptr i64 %ctx403 to ptr, !dbg !194
  %call405 = call i64 @codegen_target_ty_size(ptr %a.ptr404), !dbg !194
  %call406 = call i64 @LLVMBuildPtrToInt(i64 %fget402, i64 %call398, i64 %call405, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !194
  ret i64 %call406, !dbg !194

else368:                                          ; preds = %and.merge361
  br label %merge369, !dbg !194

merge369:                                         ; preds = %else368
  br label %merge353, !dbg !194

then416:                                          ; preds = %merge219
  %ctx419 = load i64, ptr %ctx, align 8, !dbg !205
  %e420 = load i64, ptr %e, align 8, !dbg !205
  %xm.ptr421 = inttoptr i64 %e420 to ptr, !dbg !205
  %fget422 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr421), !dbg !205
  %call423 = call i64 @List.len(i64 %fget422), !dbg !205
  %call424 = call i64 @get_or_declare_fn(i64 %ctx419, i64 %call70, i64 %call423), !dbg !205
  %sfn = alloca i64, align 8, !dbg !205
  store i64 %call424, ptr %sfn, align 8, !dbg !205
    #dbg_declare(ptr %sfn, !50, !DIExpression(), !206)
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !207
  %e426 = load i64, ptr %e, align 8, !dbg !207
  %a.ptr427 = inttoptr i64 %ctx425 to ptr, !dbg !207
  %a.ptr428 = inttoptr i64 %call70 to ptr, !dbg !207
  %a.ptr429 = inttoptr i64 %e426 to ptr, !dbg !207
  %call430 = call i64 @codegen_call_with_fn(ptr %a.ptr427, i64 %call424, ptr %a.ptr428, ptr %a.ptr429), !dbg !207
  ret i64 %call430, !dbg !207

else417:                                          ; preds = %merge219
  br label %merge418, !dbg !207

merge418:                                         ; preds = %else417
  %ctx431 = load i64, ptr %ctx, align 8, !dbg !208
  %call432 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx431, i64 %call94), !dbg !208
  %sym_type = alloca i64, align 8, !dbg !208
  store i64 %call432, ptr %sym_type, align 8, !dbg !208
    #dbg_declare(ptr %sym_type, !51, !DIExpression(), !209)
  %call433 = call i64 @__expr_str_eq(i64 %call432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !208
  %not.cmp = icmp eq i64 %call433, 0, !dbg !208
  %not = zext i1 %not.cmp to i64, !dbg !208
  %cond434 = trunc i64 %not to i1, !dbg !208
  br i1 %cond434, label %then435, label %else436, !dbg !208

then435:                                          ; preds = %merge418
  %call438 = call i64 @__expr_str_eq(i64 %call432, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !208
  %cond439 = trunc i64 %call438 to i1, !dbg !208
  br i1 %cond439, label %then440, label %else441, !dbg !208

else436:                                          ; preds = %merge418
  br label %merge437, !dbg !210

merge437:                                         ; preds = %else436
  %a.ptr492 = inttoptr i64 %call94 to ptr, !dbg !211
  %call493 = call i64 @byte_at(ptr %a.ptr492, i64 0), !dbg !211
  %id_first = alloca i64, align 8, !dbg !211
  store i64 %call493, ptr %id_first, align 8, !dbg !211
    #dbg_declare(ptr %id_first, !56, !DIExpression(), !212)
  %lt = icmp slt i64 %call493, 65, !dbg !211
  %lt.i64 = zext i1 %lt to i64, !dbg !211
  %or.l = trunc i64 %lt.i64 to i1, !dbg !211
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !211

then440:                                          ; preds = %then435
  %ctx443 = load i64, ptr %ctx, align 8, !dbg !213
  %e444 = load i64, ptr %e, align 8, !dbg !213
  %xm.ptr445 = inttoptr i64 %e444 to ptr, !dbg !213
  %fget446 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr445), !dbg !213
  %call447 = call i64 @List.len(i64 %fget446), !dbg !213
  %add = add i64 %call447, 1, !dbg !213
  %call448 = call i64 @get_or_declare_fn(i64 %ctx443, i64 %call70, i64 %add), !dbg !213
  %smfn = alloca i64, align 8, !dbg !213
  store i64 %call448, ptr %smfn, align 8, !dbg !213
    #dbg_declare(ptr %smfn, !52, !DIExpression(), !214)
  %ctx449 = load i64, ptr %ctx, align 8, !dbg !215
  %e450 = load i64, ptr %e, align 8, !dbg !215
  %a.ptr451 = inttoptr i64 %ctx449 to ptr, !dbg !215
  %a.ptr452 = inttoptr i64 %call70 to ptr, !dbg !215
  %a.ptr453 = inttoptr i64 %payload93 to ptr, !dbg !215
  %a.ptr454 = inttoptr i64 %e450 to ptr, !dbg !215
  %call455 = call i64 @codegen_method_call(ptr %a.ptr451, i64 %call448, ptr %a.ptr452, ptr %a.ptr453, ptr %a.ptr454), !dbg !215
  ret i64 %call455, !dbg !215

else441:                                          ; preds = %then435
  br label %merge442, !dbg !215

merge442:                                         ; preds = %else441
  %a.ptr456 = inttoptr i64 %call432 to ptr, !dbg !216
  %a.ptr457 = inttoptr i64 %call70 to ptr, !dbg !216
  %call458 = call ptr @vela_str_concat3(ptr %a.ptr456, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), ptr %a.ptr457), !dbg !216
  %r.nat459 = ptrtoint ptr %call458 to i64, !dbg !216
  %method_name = alloca i64, align 8, !dbg !216
  store i64 %r.nat459, ptr %method_name, align 8, !dbg !216
    #dbg_declare(ptr %method_name, !53, !DIExpression(), !217)
  %ctx460 = load i64, ptr %ctx, align 8, !dbg !218
  %xm.ptr461 = inttoptr i64 %ctx460 to ptr, !dbg !218
  %fget462 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr461), !dbg !218
  %a.ptr463 = inttoptr i64 %r.nat459 to ptr, !dbg !218
  %call464 = call i64 @LLVMGetNamedFunction(i64 %fget462, ptr %a.ptr463), !dbg !218
  %mfn = alloca i64, align 8, !dbg !218
  store i64 %call464, ptr %mfn, align 8, !dbg !218
    #dbg_declare(ptr %mfn, !54, !DIExpression(), !219)
  %ne465 = icmp ne i64 %call464, 0, !dbg !218
  %ne.i64466 = zext i1 %ne465 to i64, !dbg !218
  %cond467 = trunc i64 %ne.i64466 to i1, !dbg !218
  br i1 %cond467, label %then468, label %else469, !dbg !218

then468:                                          ; preds = %merge442
  %ctx471 = load i64, ptr %ctx, align 8, !dbg !220
  %e472 = load i64, ptr %e, align 8, !dbg !220
  %a.ptr473 = inttoptr i64 %ctx471 to ptr, !dbg !220
  %a.ptr474 = inttoptr i64 %r.nat459 to ptr, !dbg !220
  %a.ptr475 = inttoptr i64 %payload93 to ptr, !dbg !220
  %a.ptr476 = inttoptr i64 %e472 to ptr, !dbg !220
  %call477 = call i64 @codegen_method_call(ptr %a.ptr473, i64 %call464, ptr %a.ptr474, ptr %a.ptr475, ptr %a.ptr476), !dbg !220
  ret i64 %call477, !dbg !220

else469:                                          ; preds = %merge442
  br label %merge470, !dbg !220

merge470:                                         ; preds = %else469
  %ctx478 = load i64, ptr %ctx, align 8, !dbg !221
  %e479 = load i64, ptr %e, align 8, !dbg !221
  %xm.ptr480 = inttoptr i64 %e479 to ptr, !dbg !221
  %fget481 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr480), !dbg !221
  %call482 = call i64 @List.len(i64 %fget481), !dbg !221
  %add483 = add i64 %call482, 1, !dbg !221
  %call484 = call i64 @auto_declare_fn(i64 %ctx478, i64 %r.nat459, i64 %add483), !dbg !221
  %amfn = alloca i64, align 8, !dbg !221
  store i64 %call484, ptr %amfn, align 8, !dbg !221
    #dbg_declare(ptr %amfn, !55, !DIExpression(), !222)
  %ctx485 = load i64, ptr %ctx, align 8, !dbg !210
  %e486 = load i64, ptr %e, align 8, !dbg !210
  %a.ptr487 = inttoptr i64 %ctx485 to ptr, !dbg !210
  %a.ptr488 = inttoptr i64 %r.nat459 to ptr, !dbg !210
  %a.ptr489 = inttoptr i64 %payload93 to ptr, !dbg !210
  %a.ptr490 = inttoptr i64 %e486 to ptr, !dbg !210
  %call491 = call i64 @codegen_method_call(ptr %a.ptr487, i64 %call484, ptr %a.ptr488, ptr %a.ptr489, ptr %a.ptr490), !dbg !210
  ret i64 %call491, !dbg !210

or.rhs:                                           ; preds = %merge437
  %gt494 = icmp sgt i64 %call493, 90, !dbg !211
  %gt.i64495 = zext i1 %gt494 to i64, !dbg !211
  br label %or.merge, !dbg !211

or.merge:                                         ; preds = %or.rhs, %merge437
  %or = phi i64 [ 1, %merge437 ], [ %gt.i64495, %or.rhs ], !dbg !211
  %cond496 = trunc i64 %or to i1, !dbg !211
  br i1 %cond496, label %then497, label %else498, !dbg !211

then497:                                          ; preds = %or.merge
  %ctx500 = load i64, ptr %ctx, align 8, !dbg !223
  %e501 = load i64, ptr %e, align 8, !dbg !223
  %xm.ptr502 = inttoptr i64 %e501 to ptr, !dbg !223
  %fget503 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr502), !dbg !223
  %call504 = call i64 @List.len(i64 %fget503), !dbg !223
  %call505 = call i64 @guess_receiver_type(i64 %ctx500, i64 %call70, i64 %call504), !dbg !223
  %guessed = alloca i64, align 8, !dbg !223
  store i64 %call505, ptr %guessed, align 8, !dbg !223
    #dbg_declare(ptr %guessed, !57, !DIExpression(), !224)
  %call506 = call i64 @__expr_str_eq(i64 %call505, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !223
  %not.cmp507 = icmp eq i64 %call506, 0, !dbg !223
  %not508 = zext i1 %not.cmp507 to i64, !dbg !223
  %cond509 = trunc i64 %not508 to i1, !dbg !223
  br i1 %cond509, label %then510, label %else511, !dbg !223

else498:                                          ; preds = %or.merge
  br label %merge499, !dbg !225

merge499:                                         ; preds = %else498, %merge512
  %ifval531 = phi i64 [ 0, %merge512 ], [ 0, %else498 ], !dbg !225
  %e532 = load i64, ptr %e, align 8, !dbg !226
  %xm.ptr533 = inttoptr i64 %e532 to ptr, !dbg !226
  %fget534 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr533), !dbg !226
  %call535 = call i64 @List.len(i64 %fget534), !dbg !226
  %q_args536 = alloca i64, align 8, !dbg !226
  store i64 %call535, ptr %q_args536, align 8, !dbg !226
    #dbg_declare(ptr %q_args536, !60, !DIExpression(), !227)
  %gt537 = icmp sgt i64 %call535, 0, !dbg !226
  %gt.i64538 = zext i1 %gt537 to i64, !dbg !226
  %cond539 = trunc i64 %gt.i64538 to i1, !dbg !226
  br i1 %cond539, label %then540, label %else541, !dbg !226

then510:                                          ; preds = %then497
  %a.ptr513 = inttoptr i64 %call505 to ptr, !dbg !228
  %a.ptr514 = inttoptr i64 %call70 to ptr, !dbg !228
  %call515 = call ptr @vela_str_concat3(ptr %a.ptr513, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr514), !dbg !228
  %r.nat516 = ptrtoint ptr %call515 to i64, !dbg !228
  %g_method = alloca i64, align 8, !dbg !228
  store i64 %r.nat516, ptr %g_method, align 8, !dbg !228
    #dbg_declare(ptr %g_method, !58, !DIExpression(), !229)
  %ctx517 = load i64, ptr %ctx, align 8, !dbg !230
  %e518 = load i64, ptr %e, align 8, !dbg !230
  %xm.ptr519 = inttoptr i64 %e518 to ptr, !dbg !230
  %fget520 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr519), !dbg !230
  %call521 = call i64 @List.len(i64 %fget520), !dbg !230
  %add522 = add i64 %call521, 1, !dbg !230
  %call523 = call i64 @resolve_guessed_method(i64 %ctx517, i64 %call505, i64 %call70, i64 %add522), !dbg !230
  %gmfn = alloca i64, align 8, !dbg !230
  store i64 %call523, ptr %gmfn, align 8, !dbg !230
    #dbg_declare(ptr %gmfn, !59, !DIExpression(), !231)
  %ctx524 = load i64, ptr %ctx, align 8, !dbg !225
  %e525 = load i64, ptr %e, align 8, !dbg !225
  %a.ptr526 = inttoptr i64 %ctx524 to ptr, !dbg !225
  %a.ptr527 = inttoptr i64 %r.nat516 to ptr, !dbg !225
  %a.ptr528 = inttoptr i64 %payload93 to ptr, !dbg !225
  %a.ptr529 = inttoptr i64 %e525 to ptr, !dbg !225
  %call530 = call i64 @codegen_method_call(ptr %a.ptr526, i64 %call523, ptr %a.ptr527, ptr %a.ptr528, ptr %a.ptr529), !dbg !225
  ret i64 %call530, !dbg !225

else511:                                          ; preds = %then497
  br label %merge512, !dbg !225

merge512:                                         ; preds = %else511
  br label %merge499, !dbg !225

then540:                                          ; preds = %merge499
  %a.ptr543 = inttoptr i64 %call70 to ptr, !dbg !232
  %call544 = call i64 @byte_at(ptr %a.ptr543, i64 0), !dbg !232
  %first_ch545 = alloca i64, align 8, !dbg !232
  store i64 %call544, ptr %first_ch545, align 8, !dbg !232
    #dbg_declare(ptr %first_ch545, !61, !DIExpression(), !233)
  %ge546 = icmp sge i64 %call544, 65, !dbg !232
  %ge.i64547 = zext i1 %ge546 to i64, !dbg !232
  %and.l548 = trunc i64 %ge.i64547 to i1, !dbg !232
  br i1 %and.l548, label %and.rhs549, label %and.merge550, !dbg !232

else541:                                          ; preds = %merge499
  br label %merge542, !dbg !234

merge542:                                         ; preds = %else541, %merge558
  %ifval658 = phi i64 [ 0, %merge558 ], [ 0, %else541 ], !dbg !234
  %ctx659 = load i64, ptr %ctx, align 8, !dbg !235
  %e660 = load i64, ptr %e, align 8, !dbg !235
  %xm.ptr661 = inttoptr i64 %e660 to ptr, !dbg !235
  %fget662 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr661), !dbg !235
  %call663 = call i64 @List.len(i64 %fget662), !dbg !235
  %call664 = call i64 @auto_declare_fn(i64 %ctx659, i64 %r.nat208, i64 %call663), !dbg !235
  %aqfn = alloca i64, align 8, !dbg !235
  store i64 %call664, ptr %aqfn, align 8, !dbg !235
    #dbg_declare(ptr %aqfn, !75, !DIExpression(), !236)
  %ctx665 = load i64, ptr %ctx, align 8, !dbg !120
  %e666 = load i64, ptr %e, align 8, !dbg !120
  %a.ptr667 = inttoptr i64 %ctx665 to ptr, !dbg !120
  %a.ptr668 = inttoptr i64 %r.nat208 to ptr, !dbg !120
  %a.ptr669 = inttoptr i64 %e666 to ptr, !dbg !120
  %call670 = call i64 @codegen_call_with_fn(ptr %a.ptr667, i64 %call664, ptr %a.ptr668, ptr %a.ptr669), !dbg !120
  ret i64 %call670, !dbg !120

and.rhs549:                                       ; preds = %then540
  %le551 = icmp sle i64 %call544, 90, !dbg !232
  %le.i64552 = zext i1 %le551 to i64, !dbg !232
  %and.r553 = trunc i64 %le.i64552 to i1, !dbg !232
  br label %and.merge550, !dbg !232

and.merge550:                                     ; preds = %and.rhs549, %then540
  %and554 = phi i64 [ 0, %then540 ], [ %le.i64552, %and.rhs549 ], !dbg !232
  %cond555 = trunc i64 %and554 to i1, !dbg !232
  br i1 %cond555, label %then556, label %else557, !dbg !232

then556:                                          ; preds = %and.merge550
  %call559 = call i64 @abi_is_typed(), !dbg !232
  %ne560 = icmp ne i64 %call559, 0, !dbg !232
  %ne.i64561 = zext i1 %ne560 to i64, !dbg !232
  %and.l562 = trunc i64 %ne.i64561 to i1, !dbg !232
  br i1 %and.l562, label %and.rhs563, label %and.merge564, !dbg !232

else557:                                          ; preds = %and.merge550
  br label %merge558, !dbg !234

merge558:                                         ; preds = %else557
  br label %merge542, !dbg !234

and.rhs563:                                       ; preds = %then556
  %ctx565 = load i64, ptr %ctx, align 8, !dbg !232
  %call566 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx565, i64 %call94), !dbg !232
  %ne567 = icmp ne i64 %call566, 0, !dbg !232
  %ne.i64568 = zext i1 %ne567 to i64, !dbg !232
  %or.l569 = trunc i64 %ne.i64568 to i1, !dbg !232
  br i1 %or.l569, label %or.merge571, label %or.rhs570, !dbg !232

and.merge564:                                     ; preds = %or.merge571, %then556
  %and576 = phi i64 [ 0, %then556 ], [ %or574, %or.merge571 ], !dbg !232
  %cond577 = trunc i64 %and576 to i1, !dbg !232
  br i1 %cond577, label %then578, label %else579, !dbg !232

or.rhs570:                                        ; preds = %and.rhs563
  %ctx572 = load i64, ptr %ctx, align 8, !dbg !232
  %call573 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx572, i64 %call94), !dbg !232
  br label %or.merge571, !dbg !232

or.merge571:                                      ; preds = %or.rhs570, %and.rhs563
  %or574 = phi i64 [ 1, %and.rhs563 ], [ %call573, %or.rhs570 ], !dbg !232
  %and.r575 = trunc i64 %or574 to i1, !dbg !232
  br label %and.merge564, !dbg !232

then578:                                          ; preds = %and.merge564
  %ctx581 = load i64, ptr %ctx, align 8, !dbg !237
  %call582 = call i64 @get_or_declare_fn(i64 %ctx581, i64 %r.nat208, i64 %call535), !dbg !237
  %ctor_fn583 = alloca i64, align 8, !dbg !237
  store i64 %call582, ptr %ctor_fn583, align 8, !dbg !237
    #dbg_declare(ptr %ctor_fn583, !62, !DIExpression(), !238)
  %ctx584 = load i64, ptr %ctx, align 8, !dbg !239
  %e585 = load i64, ptr %e, align 8, !dbg !239
  %xm.ptr586 = inttoptr i64 %e585 to ptr, !dbg !239
  %fget587 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr586), !dbg !239
  %idx588 = call i64 @List.__index(i64 %fget587, i64 0), !dbg !239
  %call589 = call i64 @codegen_expr(i64 %ctx584, i64 %idx588), !dbg !239
  %payload590 = alloca i64, align 8, !dbg !239
  store i64 %call589, ptr %payload590, align 8, !dbg !239
    #dbg_declare(ptr %payload590, !63, !DIExpression(), !240)
  %ctor_args591 = alloca i64, align 8, !dbg !241
  %call592 = call i64 @List.new(), !dbg !241
  store i64 %call592, ptr %ctor_args591, align 8, !dbg !241
    #dbg_declare(ptr %ctor_args591, !64, !DIExpression(), !242)
  %ctor_args593 = load i64, ptr %ctor_args591, align 8, !dbg !241
  %call594 = call i64 @List.push(i64 %ctor_args593, i64 %call589), !dbg !241
  %param_types595 = alloca i64, align 8, !dbg !243
  %call596 = call i64 @List.new(), !dbg !243
  store i64 %call596, ptr %param_types595, align 8, !dbg !243
    #dbg_declare(ptr %param_types595, !65, !DIExpression(), !244)
  %param_types597 = load i64, ptr %param_types595, align 8, !dbg !243
  %ctx598 = load i64, ptr %ctx, align 8, !dbg !243
  %a.ptr599 = inttoptr i64 %ctx598 to ptr, !dbg !243
  %call600 = call i64 @codegen_target_ty_size(ptr %a.ptr599), !dbg !243
  %call601 = call i64 @List.push(i64 %param_types597, i64 %call600), !dbg !243
  %ctx602 = load i64, ptr %ctx, align 8, !dbg !245
  %xm.ptr603 = inttoptr i64 %ctx602 to ptr, !dbg !245
  %fget604 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr603), !dbg !245
  %param_types605 = load i64, ptr %param_types595, align 8, !dbg !245
  %call606 = call i64 @vela_make_fn_type_typed(i64 %fget604, i64 %param_types605, i64 0), !dbg !245
  %ctor_ty607 = alloca i64, align 8, !dbg !245
  store i64 %call606, ptr %ctor_ty607, align 8, !dbg !245
    #dbg_declare(ptr %ctor_ty607, !66, !DIExpression(), !246)
  %ctx608 = load i64, ptr %ctx, align 8, !dbg !247
  %xm.ptr609 = inttoptr i64 %ctx608 to ptr, !dbg !247
  %fget610 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr609), !dbg !247
  %ctor_args611 = load i64, ptr %ctor_args591, align 8, !dbg !247
  %call612 = call i64 @vela_build_call(i64 %fget610, i64 %call606, i64 %call582, i64 %ctor_args611, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !247
  %ep613 = alloca i64, align 8, !dbg !247
  store i64 %call612, ptr %ep613, align 8, !dbg !247
    #dbg_declare(ptr %ep613, !67, !DIExpression(), !248)
  %ctx614 = load i64, ptr %ctx, align 8, !dbg !249
  %xm.ptr615 = inttoptr i64 %ctx614 to ptr, !dbg !249
  %fget616 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr615), !dbg !249
  %ctx617 = load i64, ptr %ctx, align 8, !dbg !249
  %a.ptr618 = inttoptr i64 %ctx617 to ptr, !dbg !249
  %call619 = call i64 @codegen_target_ty_size(ptr %a.ptr618), !dbg !249
  %call620 = call i64 @LLVMBuildPtrToInt(i64 %fget616, i64 %call612, i64 %call619, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !249
  ret i64 %call620, !dbg !249

else579:                                          ; preds = %and.merge564
  br label %merge580, !dbg !249

merge580:                                         ; preds = %else579
  %ctx621 = load i64, ptr %ctx, align 8, !dbg !250
  %call622 = call i64 @auto_declare_fn(i64 %ctx621, i64 %r.nat208, i64 0), !dbg !250
  %ctor_fn623 = alloca i64, align 8, !dbg !250
  store i64 %call622, ptr %ctor_fn623, align 8, !dbg !250
    #dbg_declare(ptr %ctor_fn623, !68, !DIExpression(), !251)
  %ctx624 = load i64, ptr %ctx, align 8, !dbg !252
  %a.ptr625 = inttoptr i64 %ctx624 to ptr, !dbg !252
  %call626 = call i64 @codegen_target_ty_size(ptr %a.ptr625), !dbg !252
  %call627 = call i64 @LLVMFunctionType(i64 %call626, i64 0, i64 0, i64 0), !dbg !252
  %ctor_ty628 = alloca i64, align 8, !dbg !252
  store i64 %call627, ptr %ctor_ty628, align 8, !dbg !252
    #dbg_declare(ptr %ctor_ty628, !69, !DIExpression(), !253)
  %no_args629 = alloca i64, align 8, !dbg !254
  %call630 = call i64 @List.new(), !dbg !254
  store i64 %call630, ptr %no_args629, align 8, !dbg !254
    #dbg_declare(ptr %no_args629, !70, !DIExpression(), !255)
  %ctx631 = load i64, ptr %ctx, align 8, !dbg !256
  %xm.ptr632 = inttoptr i64 %ctx631 to ptr, !dbg !256
  %fget633 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr632), !dbg !256
  %no_args634 = load i64, ptr %no_args629, align 8, !dbg !256
  %call635 = call i64 @vela_build_call(i64 %fget633, i64 %call627, i64 %call622, i64 %no_args634, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !256
  %tag_val636 = alloca i64, align 8, !dbg !256
  store i64 %call635, ptr %tag_val636, align 8, !dbg !256
    #dbg_declare(ptr %tag_val636, !71, !DIExpression(), !257)
  %ctx637 = load i64, ptr %ctx, align 8, !dbg !258
  %e638 = load i64, ptr %e, align 8, !dbg !258
  %xm.ptr639 = inttoptr i64 %e638 to ptr, !dbg !258
  %fget640 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr639), !dbg !258
  %idx641 = call i64 @List.__index(i64 %fget640, i64 0), !dbg !258
  %call642 = call i64 @codegen_expr(i64 %ctx637, i64 %idx641), !dbg !258
  %payload643 = alloca i64, align 8, !dbg !258
  store i64 %call642, ptr %payload643, align 8, !dbg !258
    #dbg_declare(ptr %payload643, !72, !DIExpression(), !259)
  %ctx644 = load i64, ptr %ctx, align 8, !dbg !260
  %a.ptr645 = inttoptr i64 %ctx644 to ptr, !dbg !260
  %call646 = call i64 @codegen_target_ty_size(ptr %a.ptr645), !dbg !260
  %call647 = call i64 @LLVMConstInt(i64 %call646, i64 8, i64 0), !dbg !260
  %eight648 = alloca i64, align 8, !dbg !260
  store i64 %call647, ptr %eight648, align 8, !dbg !260
    #dbg_declare(ptr %eight648, !73, !DIExpression(), !261)
  %ctx649 = load i64, ptr %ctx, align 8, !dbg !262
  %xm.ptr650 = inttoptr i64 %ctx649 to ptr, !dbg !262
  %fget651 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr650), !dbg !262
  %call652 = call i64 @LLVMBuildShl(i64 %fget651, i64 %call642, i64 %call647, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !262
  %shifted653 = alloca i64, align 8, !dbg !262
  store i64 %call652, ptr %shifted653, align 8, !dbg !262
    #dbg_declare(ptr %shifted653, !74, !DIExpression(), !263)
  %ctx654 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr655 = inttoptr i64 %ctx654 to ptr, !dbg !234
  %fget656 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr655), !dbg !234
  %call657 = call i64 @LLVMBuildOr(i64 %fget656, i64 %call652, i64 %call635, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !234
  ret i64 %call657, !dbg !234

match.arm671:                                     ; preds = %match.next90
  %call672 = call i64 @FieldExpr.__field_get_x(i64 %payload69), !dbg !264
  %chain_recv = alloca i64, align 8, !dbg !264
  store i64 %call672, ptr %chain_recv, align 8, !dbg !264
    #dbg_declare(ptr %chain_recv, !76, !DIExpression(), !265)
  %ctx673 = load i64, ptr %ctx, align 8, !dbg !264
  %call674 = call i64 @expr_is_string(i64 %ctx673, i64 %call672), !dbg !264
  %cond675 = trunc i64 %call674 to i1, !dbg !264
  br i1 %cond675, label %then676, label %else677, !dbg !264

then676:                                          ; preds = %match.arm671
  %ctx679 = load i64, ptr %ctx, align 8, !dbg !266
  %e680 = load i64, ptr %e, align 8, !dbg !266
  %xm.ptr681 = inttoptr i64 %e680 to ptr, !dbg !266
  %fget682 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr681), !dbg !266
  %call683 = call i64 @List.len(i64 %fget682), !dbg !266
  %add684 = add i64 %call683, 1, !dbg !266
  %call685 = call i64 @get_or_declare_fn(i64 %ctx679, i64 %call70, i64 %add684), !dbg !266
  %str_fn = alloca i64, align 8, !dbg !266
  store i64 %call685, ptr %str_fn, align 8, !dbg !266
    #dbg_declare(ptr %str_fn, !77, !DIExpression(), !267)
  %ctx686 = load i64, ptr %ctx, align 8, !dbg !268
  %e687 = load i64, ptr %e, align 8, !dbg !268
  %a.ptr688 = inttoptr i64 %ctx686 to ptr, !dbg !268
  %a.ptr689 = inttoptr i64 %call70 to ptr, !dbg !268
  %a.ptr690 = inttoptr i64 %call672 to ptr, !dbg !268
  %a.ptr691 = inttoptr i64 %e687 to ptr, !dbg !268
  %call692 = call i64 @codegen_method_call_expr(ptr %a.ptr688, i64 %call685, ptr %a.ptr689, ptr %a.ptr690, ptr %a.ptr691), !dbg !268
  ret i64 %call692, !dbg !268

else677:                                          ; preds = %match.arm671
  br label %merge678, !dbg !268

merge678:                                         ; preds = %else677
  %ctx693 = load i64, ptr %ctx, align 8, !dbg !269
  %call694 = call i64 @infer_field_expr_type(i64 %ctx693, i64 %call672), !dbg !269
  %chain_type = alloca i64, align 8, !dbg !269
  store i64 %call694, ptr %chain_type, align 8, !dbg !269
    #dbg_declare(ptr %chain_type, !78, !DIExpression(), !270)
  %call695 = call i64 @__expr_str_eq(i64 %call694, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !269
  %not.cmp696 = icmp eq i64 %call695, 0, !dbg !269
  %not697 = zext i1 %not.cmp696 to i64, !dbg !269
  %cond698 = trunc i64 %not697 to i1, !dbg !269
  br i1 %cond698, label %then699, label %else700, !dbg !269

then699:                                          ; preds = %merge678
  %call702 = call i64 @__expr_str_eq(i64 %call694, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !269
  %cond703 = trunc i64 %call702 to i1, !dbg !269
  br i1 %cond703, label %then704, label %else705, !dbg !269

else700:                                          ; preds = %merge678
  br label %merge701, !dbg !271

merge701:                                         ; preds = %else700
  %ctx739 = load i64, ptr %ctx, align 8, !dbg !272
  %e740 = load i64, ptr %e, align 8, !dbg !272
  %xm.ptr741 = inttoptr i64 %e740 to ptr, !dbg !272
  %fget742 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr741), !dbg !272
  %call743 = call i64 @List.len(i64 %fget742), !dbg !272
  %call744 = call i64 @guess_receiver_type(i64 %ctx739, i64 %call70, i64 %call743), !dbg !272
  %chain_guess = alloca i64, align 8, !dbg !272
  store i64 %call744, ptr %chain_guess, align 8, !dbg !272
    #dbg_declare(ptr %chain_guess, !82, !DIExpression(), !273)
  %call745 = call i64 @__expr_str_eq(i64 %call744, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !272
  %not.cmp746 = icmp eq i64 %call745, 0, !dbg !272
  %not747 = zext i1 %not.cmp746 to i64, !dbg !272
  %cond748 = trunc i64 %not747 to i1, !dbg !272
  br i1 %cond748, label %then749, label %else750, !dbg !272

then704:                                          ; preds = %then699
  %ctx707 = load i64, ptr %ctx, align 8, !dbg !274
  %e708 = load i64, ptr %e, align 8, !dbg !274
  %xm.ptr709 = inttoptr i64 %e708 to ptr, !dbg !274
  %fget710 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr709), !dbg !274
  %call711 = call i64 @List.len(i64 %fget710), !dbg !274
  %add712 = add i64 %call711, 1, !dbg !274
  %call713 = call i64 @get_or_declare_fn(i64 %ctx707, i64 %call70, i64 %add712), !dbg !274
  %cstr_fn = alloca i64, align 8, !dbg !274
  store i64 %call713, ptr %cstr_fn, align 8, !dbg !274
    #dbg_declare(ptr %cstr_fn, !79, !DIExpression(), !275)
  %ctx714 = load i64, ptr %ctx, align 8, !dbg !276
  %e715 = load i64, ptr %e, align 8, !dbg !276
  %a.ptr716 = inttoptr i64 %ctx714 to ptr, !dbg !276
  %a.ptr717 = inttoptr i64 %call70 to ptr, !dbg !276
  %a.ptr718 = inttoptr i64 %call672 to ptr, !dbg !276
  %a.ptr719 = inttoptr i64 %e715 to ptr, !dbg !276
  %call720 = call i64 @codegen_method_call_expr(ptr %a.ptr716, i64 %call713, ptr %a.ptr717, ptr %a.ptr718, ptr %a.ptr719), !dbg !276
  ret i64 %call720, !dbg !276

else705:                                          ; preds = %then699
  br label %merge706, !dbg !276

merge706:                                         ; preds = %else705
  %a.ptr721 = inttoptr i64 %call694 to ptr, !dbg !277
  %a.ptr722 = inttoptr i64 %call70 to ptr, !dbg !277
  %call723 = call ptr @vela_str_concat3(ptr %a.ptr721, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr %a.ptr722), !dbg !277
  %r.nat724 = ptrtoint ptr %call723 to i64, !dbg !277
  %ct_method = alloca i64, align 8, !dbg !277
  store i64 %r.nat724, ptr %ct_method, align 8, !dbg !277
    #dbg_declare(ptr %ct_method, !80, !DIExpression(), !278)
  %ctx725 = load i64, ptr %ctx, align 8, !dbg !279
  %e726 = load i64, ptr %e, align 8, !dbg !279
  %xm.ptr727 = inttoptr i64 %e726 to ptr, !dbg !279
  %fget728 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr727), !dbg !279
  %call729 = call i64 @List.len(i64 %fget728), !dbg !279
  %add730 = add i64 %call729, 1, !dbg !279
  %call731 = call i64 @get_or_declare_fn(i64 %ctx725, i64 %r.nat724, i64 %add730), !dbg !279
  %ct_fn = alloca i64, align 8, !dbg !279
  store i64 %call731, ptr %ct_fn, align 8, !dbg !279
    #dbg_declare(ptr %ct_fn, !81, !DIExpression(), !280)
  %ctx732 = load i64, ptr %ctx, align 8, !dbg !271
  %e733 = load i64, ptr %e, align 8, !dbg !271
  %a.ptr734 = inttoptr i64 %ctx732 to ptr, !dbg !271
  %a.ptr735 = inttoptr i64 %r.nat724 to ptr, !dbg !271
  %a.ptr736 = inttoptr i64 %call672 to ptr, !dbg !271
  %a.ptr737 = inttoptr i64 %e733 to ptr, !dbg !271
  %call738 = call i64 @codegen_method_call_expr(ptr %a.ptr734, i64 %call731, ptr %a.ptr735, ptr %a.ptr736, ptr %a.ptr737), !dbg !271
  ret i64 %call738, !dbg !271

then749:                                          ; preds = %merge701
  %a.ptr752 = inttoptr i64 %call744 to ptr, !dbg !281
  %a.ptr753 = inttoptr i64 %call70 to ptr, !dbg !281
  %call754 = call ptr @vela_str_concat3(ptr %a.ptr752, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr %a.ptr753), !dbg !281
  %r.nat755 = ptrtoint ptr %call754 to i64, !dbg !281
  %chain_method = alloca i64, align 8, !dbg !281
  store i64 %r.nat755, ptr %chain_method, align 8, !dbg !281
    #dbg_declare(ptr %chain_method, !83, !DIExpression(), !282)
  %ctx756 = load i64, ptr %ctx, align 8, !dbg !283
  %e757 = load i64, ptr %e, align 8, !dbg !283
  %xm.ptr758 = inttoptr i64 %e757 to ptr, !dbg !283
  %fget759 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr758), !dbg !283
  %call760 = call i64 @List.len(i64 %fget759), !dbg !283
  %add761 = add i64 %call760, 1, !dbg !283
  %call762 = call i64 @resolve_guessed_method(i64 %ctx756, i64 %call744, i64 %call70, i64 %add761), !dbg !283
  %chain_mfn = alloca i64, align 8, !dbg !283
  store i64 %call762, ptr %chain_mfn, align 8, !dbg !283
    #dbg_declare(ptr %chain_mfn, !84, !DIExpression(), !284)
  %ctx763 = load i64, ptr %ctx, align 8, !dbg !285
  %e764 = load i64, ptr %e, align 8, !dbg !285
  %a.ptr765 = inttoptr i64 %ctx763 to ptr, !dbg !285
  %a.ptr766 = inttoptr i64 %r.nat755 to ptr, !dbg !285
  %a.ptr767 = inttoptr i64 %call672 to ptr, !dbg !285
  %a.ptr768 = inttoptr i64 %e764 to ptr, !dbg !285
  %call769 = call i64 @codegen_method_call_expr(ptr %a.ptr765, i64 %call762, ptr %a.ptr766, ptr %a.ptr767, ptr %a.ptr768), !dbg !285
  ret i64 %call769, !dbg !285

else750:                                          ; preds = %merge701
  br label %merge751, !dbg !285

merge751:                                         ; preds = %else750
  %ctx770 = load i64, ptr %ctx, align 8, !dbg !286
  %e771 = load i64, ptr %e, align 8, !dbg !286
  %xm.ptr772 = inttoptr i64 %e771 to ptr, !dbg !286
  %fget773 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr772), !dbg !286
  %call774 = call i64 @List.len(i64 %fget773), !dbg !286
  %call775 = call i64 @auto_declare_fn(i64 %ctx770, i64 %call70, i64 %call774), !dbg !286
  %chain_fn = alloca i64, align 8, !dbg !286
  store i64 %call775, ptr %chain_fn, align 8, !dbg !286
    #dbg_declare(ptr %chain_fn, !85, !DIExpression(), !287)
  %ctx776 = load i64, ptr %ctx, align 8, !dbg !111
  %e777 = load i64, ptr %e, align 8, !dbg !111
  %a.ptr778 = inttoptr i64 %ctx776 to ptr, !dbg !111
  %a.ptr779 = inttoptr i64 %call70 to ptr, !dbg !111
  %a.ptr780 = inttoptr i64 %e777 to ptr, !dbg !111
  %call781 = call i64 @codegen_call_with_fn(ptr %a.ptr778, i64 %call775, ptr %a.ptr779, ptr %a.ptr780), !dbg !111
  ret i64 %call781, !dbg !111

match.arm783:                                     ; preds = %match.next66
  br label %match.end59, !dbg !111

then794:                                          ; preds = %match.end59
  %e797 = load i64, ptr %e, align 8, !dbg !112
  %xm.ptr798 = inttoptr i64 %e797 to ptr, !dbg !112
  %fget799 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr798), !dbg !112
  %match.res800 = alloca i64, align 8, !dbg !112
  store i64 0, ptr %match.res800, align 8, !dbg !112
  %is.null801 = icmp eq i64 %fget799, 0, !dbg !112
  br i1 %is.null801, label %tag.null803, label %tag.gep802, !dbg !112

else795:                                          ; preds = %match.end59
  br label %merge796, !dbg !288

merge796:                                         ; preds = %else795, %match.end811
  %ifval838 = phi i64 [ %match.val837, %match.end811 ], [ 0, %else795 ], !dbg !288
  %e839 = load i64, ptr %e, align 8, !dbg !289
  %xm.ptr840 = inttoptr i64 %e839 to ptr, !dbg !289
  %fget841 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr840), !dbg !289
  %args842 = alloca i64, align 8, !dbg !289
  store i64 %fget841, ptr %args842, align 8, !dbg !289
    #dbg_declare(ptr %args842, !88, !DIExpression(), !290)
  %call843 = call i64 @List.len(i64 %fget841), !dbg !291
  %arg_count844 = alloca i64, align 8, !dbg !291
  store i64 %call843, ptr %arg_count844, align 8, !dbg !291
    #dbg_declare(ptr %arg_count844, !89, !DIExpression(), !292)
  %arg_vals = alloca i64, align 8, !dbg !293
  %call845 = call i64 @List.new(), !dbg !293
  store i64 %call845, ptr %arg_vals, align 8, !dbg !293
    #dbg_declare(ptr %arg_vals, !90, !DIExpression(), !294)
  %ai = alloca i64, align 8, !dbg !295
  store i64 0, ptr %ai, align 8, !dbg !295
  br label %for.cond, !dbg !295

tag.gep802:                                       ; preds = %then794
  %subj.ptr805 = inttoptr i64 %fget799 to ptr, !dbg !112
  %tag.ptr806 = getelementptr inbounds nuw %Expr, ptr %subj.ptr805, i32 0, i32 0, !dbg !112
  %tag.i8807 = load i8, ptr %tag.ptr806, align 1, !dbg !112
  %tag.ext808 = zext i8 %tag.i8807 to i64, !dbg !112
  br label %tag.done804, !dbg !112

tag.null803:                                      ; preds = %then794
  %tag.mask809 = and i64 %fget799, 255, !dbg !112
  br label %tag.done804, !dbg !112

tag.done804:                                      ; preds = %tag.null803, %tag.gep802
  %tag810 = phi i64 [ %tag.ext808, %tag.gep802 ], [ %tag.mask809, %tag.null803 ], !dbg !112
  %ctor.ptr813 = call ptr @Expr.Ident(), !dbg !112
  %ctag.ptr814 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr813, i32 0, i32 0, !dbg !112
  %ctag.i8815 = load i8, ptr %ctag.ptr814, align 1, !dbg !112
  %ctag816 = zext i8 %ctag.i8815 to i64, !dbg !112
  %match.cmp817 = icmp eq i64 %tag810, %ctag816, !dbg !112
  br i1 %match.cmp817, label %match.arm812, label %match.next818, !dbg !112

match.end811:                                     ; preds = %match.arm812
  %match.val837 = load i64, ptr %match.res800, align 8, !dbg !288
  br label %merge796, !dbg !288

match.arm812:                                     ; preds = %tag.done804
  %subj.ptr2819 = inttoptr i64 %fget799 to ptr, !dbg !112
  %pay.ptr820 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2819, i32 0, i32 1, !dbg !112
  %payload821 = load i64, ptr %pay.ptr820, align 8, !dbg !112
  %call822 = call i64 @IdentExpr.__field_get_name(i64 %payload821), !dbg !296
  %fn_name823 = alloca i64, align 8, !dbg !296
  store i64 %call822, ptr %fn_name823, align 8, !dbg !296
    #dbg_declare(ptr %fn_name823, !87, !DIExpression(), !297)
  %ctx824 = load i64, ptr %ctx, align 8, !dbg !298
  %e825 = load i64, ptr %e, align 8, !dbg !298
  %xm.ptr826 = inttoptr i64 %e825 to ptr, !dbg !298
  %fget827 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr826), !dbg !298
  %call828 = call i64 @List.len(i64 %fget827), !dbg !298
  %call829 = call i64 @auto_declare_fn(i64 %ctx824, i64 %call822, i64 %call828), !dbg !298
  store i64 %call829, ptr %callee, align 8, !dbg !298
  store i64 %call829, ptr %match.res800, align 8, !dbg !298
  br label %match.end811, !dbg !298

match.next818:                                    ; preds = %tag.done804
  br label %match.arm830, !dbg !298

match.arm830:                                     ; preds = %match.next818
  %ctx831 = load i64, ptr %ctx, align 8, !dbg !298
  %call832 = call i64 @CodegenCtx.error(i64 %ctx831, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !298
  %ctx833 = load i64, ptr %ctx, align 8, !dbg !288
  %a.ptr834 = inttoptr i64 %ctx833 to ptr, !dbg !288
  %call835 = call i64 @codegen_target_ty_size(ptr %a.ptr834), !dbg !288
  %call836 = call i64 @LLVMConstInt(i64 %call835, i64 0, i64 0), !dbg !288
  ret i64 %call836, !dbg !288

for.cond:                                         ; preds = %for.inc, %merge796
  %i = load i64, ptr %ai, align 8, !dbg !295
  %cmp = icmp slt i64 %i, %call843, !dbg !295
  br i1 %cmp, label %for.body, label %for.end, !dbg !295

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !299
  %ctx846 = load i64, ptr %ctx, align 8, !dbg !299
  %ai847 = load i64, ptr %ai, align 8, !dbg !299
  %idx848 = call i64 @List.__index(i64 %fget841, i64 %ai847), !dbg !299
  %call849 = call i64 @codegen_expr(i64 %ctx846, i64 %idx848), !dbg !299
  store i64 %call849, ptr %arg_val, align 8, !dbg !299
    #dbg_declare(ptr %arg_val, !91, !DIExpression(), !300)
  %arg_val850 = load i64, ptr %arg_val, align 8, !dbg !299
  %eq851 = icmp eq i64 %arg_val850, 0, !dbg !299
  %eq.i64852 = zext i1 %eq851 to i64, !dbg !299
  %cond853 = trunc i64 %eq.i64852 to i1, !dbg !299
  br i1 %cond853, label %then854, label %else855, !dbg !299

for.inc:                                          ; preds = %merge856
  %i.cur = load i64, ptr %ai, align 8, !dbg !301
  %i.next = add i64 %i.cur, 1, !dbg !301
  store i64 %i.next, ptr %ai, align 8, !dbg !301
  br label %for.cond, !dbg !301

for.end:                                          ; preds = %for.cond
  %call865 = call i64 @abi_is_typed(), !dbg !301
  %ne866 = icmp ne i64 %call865, 0, !dbg !301
  %ne.i64867 = zext i1 %ne866 to i64, !dbg !301
  %cond868 = trunc i64 %ne.i64867 to i1, !dbg !301
  br i1 %cond868, label %then869, label %else870, !dbg !301

then854:                                          ; preds = %for.body
  %ctx857 = load i64, ptr %ctx, align 8, !dbg !301
  %a.ptr858 = inttoptr i64 %ctx857 to ptr, !dbg !301
  %call859 = call i64 @codegen_target_ty_size(ptr %a.ptr858), !dbg !301
  %call860 = call i64 @LLVMConstInt(i64 %call859, i64 0, i64 0), !dbg !301
  store i64 %call860, ptr %arg_val, align 8, !dbg !301
  br label %merge856, !dbg !301

else855:                                          ; preds = %for.body
  br label %merge856, !dbg !301

merge856:                                         ; preds = %else855, %then854
  %ifval861 = phi i64 [ %call860, %then854 ], [ 0, %else855 ], !dbg !301
  %arg_vals862 = load i64, ptr %arg_vals, align 8, !dbg !301
  %arg_val863 = load i64, ptr %arg_val, align 8, !dbg !301
  %call864 = call i64 @List.push(i64 %arg_vals862, i64 %arg_val863), !dbg !301
  br label %for.inc, !dbg !301

then869:                                          ; preds = %for.end
  %callee_name = alloca ptr, align 8, !dbg !302
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %callee_name, align 8, !dbg !302
    #dbg_declare(ptr %callee_name, !92, !DIExpression(), !303)
  %e872 = load i64, ptr %e, align 8, !dbg !302
  %xm.ptr873 = inttoptr i64 %e872 to ptr, !dbg !302
  %fget874 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr873), !dbg !302
  %match.res875 = alloca i64, align 8, !dbg !302
  store i64 0, ptr %match.res875, align 8, !dbg !302
  %is.null876 = icmp eq i64 %fget874, 0, !dbg !302
  br i1 %is.null876, label %tag.null878, label %tag.gep877, !dbg !302

else870:                                          ; preds = %for.end
  br label %merge871, !dbg !304

merge871:                                         ; preds = %else870, %merge1054
  %ifval1070 = phi i64 [ %ifval1069, %merge1054 ], [ 0, %else870 ], !dbg !304
  %ctx1071 = load i64, ptr %ctx, align 8, !dbg !305
  %a.ptr1072 = inttoptr i64 %ctx1071 to ptr, !dbg !305
  %call1073 = call i64 @codegen_target_ty_size(ptr %a.ptr1072), !dbg !305
  %ctx1074 = load i64, ptr %ctx, align 8, !dbg !305
  %a.ptr1075 = inttoptr i64 %ctx1074 to ptr, !dbg !305
  %call1076 = call i64 @codegen_target_ty_size(ptr %a.ptr1075), !dbg !305
  %call1077 = call i64 @vela_make_fn_type_i64(i64 %call1073, i64 %call1076, i64 %call843, i64 0), !dbg !305
  %fn_ty = alloca i64, align 8, !dbg !305
  store i64 %call1077, ptr %fn_ty, align 8, !dbg !305
    #dbg_declare(ptr %fn_ty, !101, !DIExpression(), !306)
  %ctx1078 = load i64, ptr %ctx, align 8, !dbg !307
  %xm.ptr1079 = inttoptr i64 %ctx1078 to ptr, !dbg !307
  %fget1080 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1079), !dbg !307
  %callee1081 = load i64, ptr %callee, align 8, !dbg !307
  %arg_vals1082 = load i64, ptr %arg_vals, align 8, !dbg !307
  %call1083 = call i64 @vela_build_call(i64 %fget1080, i64 %call1077, i64 %callee1081, i64 %arg_vals1082, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !307
  ret i64 %call1083, !dbg !307

tag.gep877:                                       ; preds = %then869
  %subj.ptr880 = inttoptr i64 %fget874 to ptr, !dbg !302
  %tag.ptr881 = getelementptr inbounds nuw %Expr, ptr %subj.ptr880, i32 0, i32 0, !dbg !302
  %tag.i8882 = load i8, ptr %tag.ptr881, align 1, !dbg !302
  %tag.ext883 = zext i8 %tag.i8882 to i64, !dbg !302
  br label %tag.done879, !dbg !302

tag.null878:                                      ; preds = %then869
  %tag.mask884 = and i64 %fget874, 255, !dbg !302
  br label %tag.done879, !dbg !302

tag.done879:                                      ; preds = %tag.null878, %tag.gep877
  %tag885 = phi i64 [ %tag.ext883, %tag.gep877 ], [ %tag.mask884, %tag.null878 ], !dbg !302
  %ctor.ptr888 = call ptr @Expr.Ident(), !dbg !302
  %ctag.ptr889 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr888, i32 0, i32 0, !dbg !302
  %ctag.i8890 = load i8, ptr %ctag.ptr889, align 1, !dbg !302
  %ctag891 = zext i8 %ctag.i8890 to i64, !dbg !302
  %match.cmp892 = icmp eq i64 %tag885, %ctag891, !dbg !302
  br i1 %match.cmp892, label %match.arm887, label %match.next893, !dbg !302

match.end886:                                     ; preds = %match.arm898, %match.arm887
  %match.val899 = load i64, ptr %match.res875, align 8, !dbg !308
  %callee_name900 = load ptr, ptr %callee_name, align 8, !dbg !308
  %v.i64 = ptrtoint ptr %callee_name900 to i64, !dbg !308
  %call901 = call i64 @__expr_str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !308
  %not.cmp902 = icmp eq i64 %call901, 0, !dbg !308
  %not903 = zext i1 %not.cmp902 to i64, !dbg !308
  %cond904 = trunc i64 %not903 to i1, !dbg !308
  br i1 %cond904, label %then905, label %else906, !dbg !308

match.arm887:                                     ; preds = %tag.done879
  %subj.ptr2894 = inttoptr i64 %fget874 to ptr, !dbg !302
  %pay.ptr895 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2894, i32 0, i32 1, !dbg !302
  %payload896 = load i64, ptr %pay.ptr895, align 8, !dbg !302
  %call897 = call i64 @IdentExpr.__field_get_name(i64 %payload896), !dbg !308
  store i64 %call897, ptr %callee_name, align 8, !dbg !308
  store i64 %call897, ptr %match.res875, align 8, !dbg !308
  br label %match.end886, !dbg !308

match.next893:                                    ; preds = %tag.done879
  br label %match.arm898, !dbg !308

match.arm898:                                     ; preds = %match.next893
  br label %match.end886, !dbg !308

then905:                                          ; preds = %match.end886
  %ctx908 = load i64, ptr %ctx, align 8, !dbg !309
  %callee_name909 = load ptr, ptr %callee_name, align 8, !dbg !309
  %v.i64910 = ptrtoint ptr %callee_name909 to i64, !dbg !309
  %call911 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx908, i64 %v.i64910), !dbg !309
  %typed_fn_ty = alloca i64, align 8, !dbg !309
  store i64 %call911, ptr %typed_fn_ty, align 8, !dbg !309
    #dbg_declare(ptr %typed_fn_ty, !93, !DIExpression(), !310)
  %ne912 = icmp ne i64 %call911, 0, !dbg !309
  %ne.i64913 = zext i1 %ne912 to i64, !dbg !309
  %cond914 = trunc i64 %ne.i64913 to i1, !dbg !309
  br i1 %cond914, label %then915, label %else916, !dbg !309

else906:                                          ; preds = %match.end886
  br label %merge907, !dbg !311

merge907:                                         ; preds = %else906, %merge917
  %ifval1047 = phi i64 [ 0, %merge917 ], [ 0, %else906 ], !dbg !311
  %callee1048 = load i64, ptr %callee, align 8, !dbg !311
  %ne1049 = icmp ne i64 %callee1048, 0, !dbg !311
  %ne.i641050 = zext i1 %ne1049 to i64, !dbg !311
  %cond1051 = trunc i64 %ne.i641050 to i1, !dbg !311
  br i1 %cond1051, label %then1052, label %else1053, !dbg !311

then915:                                          ; preds = %then905
  %typed_args = alloca i64, align 8, !dbg !312
  %call918 = call i64 @List.new(), !dbg !312
  store i64 %call918, ptr %typed_args, align 8, !dbg !312
    #dbg_declare(ptr %typed_args, !94, !DIExpression(), !313)
  %ti = alloca i64, align 8, !dbg !314
  store i64 0, ptr %ti, align 8, !dbg !314
  br label %for.cond919, !dbg !314

else916:                                          ; preds = %then905
  br label %merge917, !dbg !311

merge917:                                         ; preds = %else916
  br label %merge907, !dbg !311

for.cond919:                                      ; preds = %for.inc921, %then915
  %i923 = load i64, ptr %ti, align 8, !dbg !314
  %cmp924 = icmp slt i64 %i923, %call843, !dbg !314
  br i1 %cmp924, label %for.body920, label %for.end922, !dbg !314

for.body920:                                      ; preds = %for.cond919
  %ti925 = load i64, ptr %ti, align 8, !dbg !314
  %ge926 = icmp sge i64 %ti925, 10, !dbg !314
  %ge.i64927 = zext i1 %ge926 to i64, !dbg !314
  %cond928 = trunc i64 %ge.i64927 to i1, !dbg !314
  br i1 %cond928, label %then929, label %else930, !dbg !314

for.inc921:                                       ; preds = %merge931
  %i.cur993 = load i64, ptr %ti, align 8, !dbg !315
  %i.next994 = add i64 %i.cur993, 1, !dbg !315
  store i64 %i.next994, ptr %ti, align 8, !dbg !315
  br label %for.cond919, !dbg !315

for.end922:                                       ; preds = %for.cond919
  %ctx995 = load i64, ptr %ctx, align 8, !dbg !316
  %callee_name996 = load ptr, ptr %callee_name, align 8, !dbg !316
  %v.i64997 = ptrtoint ptr %callee_name996 to i64, !dbg !316
  %call998 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx995, i64 %v.i64997), !dbg !316
  %ret_type = alloca i64, align 8, !dbg !316
  store i64 %call998, ptr %ret_type, align 8, !dbg !316
    #dbg_declare(ptr %ret_type, !97, !DIExpression(), !317)
  %call_name = alloca ptr, align 8, !dbg !318
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !318
    #dbg_declare(ptr %call_name, !98, !DIExpression(), !319)
  %streq999 = call i64 @str_eq(i64 %call998, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !318
  %or.l1000 = trunc i64 %streq999 to i1, !dbg !318
  br i1 %or.l1000, label %or.merge1002, label %or.rhs1001, !dbg !318

then929:                                          ; preds = %for.body920
  %typed_args932 = load i64, ptr %typed_args, align 8, !dbg !314
  %arg_vals933 = load i64, ptr %arg_vals, align 8, !dbg !314
  %ti934 = load i64, ptr %ti, align 8, !dbg !314
  %idx935 = call i64 @List.__index(i64 %arg_vals933, i64 %ti934), !dbg !314
  %call936 = call i64 @List.push(i64 %typed_args932, i64 %idx935), !dbg !314
  br label %merge931, !dbg !314

else930:                                          ; preds = %for.body920
  %callee_name937 = load ptr, ptr %callee_name, align 8, !dbg !320
  %v.i64938 = ptrtoint ptr %callee_name937 to i64, !dbg !320
  %ti939 = load i64, ptr %ti, align 8, !dbg !320
  %call940 = call ptr @digit_str(i64 %ti939), !dbg !320
  %r.nat941 = ptrtoint ptr %call940 to i64, !dbg !320
  %a.ptr942 = inttoptr i64 %v.i64938 to ptr, !dbg !320
  %a.ptr943 = inttoptr i64 %r.nat941 to ptr, !dbg !320
  %call944 = call ptr @vela_str_concat3(ptr %a.ptr942, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr %a.ptr943), !dbg !320
  %r.nat945 = ptrtoint ptr %call944 to i64, !dbg !320
  %pkey = alloca i64, align 8, !dbg !320
  store i64 %r.nat945, ptr %pkey, align 8, !dbg !320
    #dbg_declare(ptr %pkey, !95, !DIExpression(), !321)
  %ctx946 = load i64, ptr %ctx, align 8, !dbg !315
  %call947 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx946, i64 %r.nat945), !dbg !315
  %ptype = alloca i64, align 8, !dbg !315
  store i64 %call947, ptr %ptype, align 8, !dbg !315
    #dbg_declare(ptr %ptype, !96, !DIExpression(), !322)
  %streq = call i64 @str_eq(i64 %call947, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !315
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !315
  %strne = zext i1 %strne.cmp to i64, !dbg !315
  %cond948 = trunc i64 %strne to i1, !dbg !315
  br i1 %cond948, label %then949, label %else950, !dbg !315

merge931:                                         ; preds = %merge951, %then929
  %ifval992 = phi i64 [ %call936, %then929 ], [ %ifval991, %merge951 ], !dbg !315
  br label %for.inc921, !dbg !315

then949:                                          ; preds = %else930
  %typed_args952 = load i64, ptr %typed_args, align 8, !dbg !315
  %ctx953 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr954 = inttoptr i64 %ctx953 to ptr, !dbg !315
  %fget955 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr954), !dbg !315
  %arg_vals956 = load i64, ptr %arg_vals, align 8, !dbg !315
  %ti957 = load i64, ptr %ti, align 8, !dbg !315
  %idx958 = call i64 @List.__index(i64 %arg_vals956, i64 %ti957), !dbg !315
  %ctx959 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr960 = inttoptr i64 %ctx959 to ptr, !dbg !315
  %fget961 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr960), !dbg !315
  %ctx962 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr963 = inttoptr i64 %ctx962 to ptr, !dbg !315
  %fget964 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr963), !dbg !315
  %ctx965 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr966 = inttoptr i64 %ctx965 to ptr, !dbg !315
  %fget967 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr966), !dbg !315
  %ctx968 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr969 = inttoptr i64 %ctx968 to ptr, !dbg !315
  %fget970 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr969), !dbg !315
  %ctx971 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr972 = inttoptr i64 %ctx971 to ptr, !dbg !315
  %fget973 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr972), !dbg !315
  %ctx974 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr975 = inttoptr i64 %ctx974 to ptr, !dbg !315
  %fget976 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr975), !dbg !315
  %ctx977 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr978 = inttoptr i64 %ctx977 to ptr, !dbg !315
  %fget979 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr978), !dbg !315
  %ctx980 = load i64, ptr %ctx, align 8, !dbg !315
  %a.ptr981 = inttoptr i64 %ctx980 to ptr, !dbg !315
  %call982 = call i64 @codegen_target_ptr_bits(ptr %a.ptr981), !dbg !315
  %a.ptr983 = inttoptr i64 %call947 to ptr, !dbg !315
  %call984 = call i64 @i64_to_typed_arg(i64 %fget955, i64 %idx958, ptr %a.ptr983, i64 %fget961, i64 %fget964, i64 %fget967, i64 %fget970, i64 %fget973, i64 %fget976, i64 %fget979, i64 %call982), !dbg !315
  %call985 = call i64 @List.push(i64 %typed_args952, i64 %call984), !dbg !315
  br label %merge951, !dbg !315

else950:                                          ; preds = %else930
  %typed_args986 = load i64, ptr %typed_args, align 8, !dbg !315
  %arg_vals987 = load i64, ptr %arg_vals, align 8, !dbg !315
  %ti988 = load i64, ptr %ti, align 8, !dbg !315
  %idx989 = call i64 @List.__index(i64 %arg_vals987, i64 %ti988), !dbg !315
  %call990 = call i64 @List.push(i64 %typed_args986, i64 %idx989), !dbg !315
  br label %merge951, !dbg !315

merge951:                                         ; preds = %else950, %then949
  %ifval991 = phi i64 [ %call985, %then949 ], [ %call990, %else950 ], !dbg !315
  br label %merge931, !dbg !315

or.rhs1001:                                       ; preds = %for.end922
  %streq1003 = call i64 @str_eq(i64 %call998, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !318
  br label %or.merge1002, !dbg !318

or.merge1002:                                     ; preds = %or.rhs1001, %for.end922
  %or1004 = phi i64 [ 1, %for.end922 ], [ %streq1003, %or.rhs1001 ], !dbg !318
  %cond1005 = trunc i64 %or1004 to i1, !dbg !318
  br i1 %cond1005, label %then1006, label %else1007, !dbg !318

then1006:                                         ; preds = %or.merge1002
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !323
  br label %merge1008, !dbg !323

else1007:                                         ; preds = %or.merge1002
  br label %merge1008, !dbg !323

merge1008:                                        ; preds = %else1007, %then1006
  %ifval1009 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), %then1006 ], [ 0, %else1007 ], !dbg !323
  %ctx1010 = load i64, ptr %ctx, align 8, !dbg !324
  %xm.ptr1011 = inttoptr i64 %ctx1010 to ptr, !dbg !324
  %fget1012 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1011), !dbg !324
  %callee1013 = load i64, ptr %callee, align 8, !dbg !324
  %typed_args1014 = load i64, ptr %typed_args, align 8, !dbg !324
  %call_name1015 = load ptr, ptr %call_name, align 8, !dbg !324
  %v.i641016 = ptrtoint ptr %call_name1015 to i64, !dbg !324
  %a.ptr1017 = inttoptr i64 %v.i641016 to ptr, !dbg !324
  %call1018 = call i64 @vela_build_call(i64 %fget1012, i64 %call911, i64 %callee1013, i64 %typed_args1014, ptr %a.ptr1017), !dbg !324
  %raw = alloca i64, align 8, !dbg !324
  store i64 %call1018, ptr %raw, align 8, !dbg !324
    #dbg_declare(ptr %raw, !99, !DIExpression(), !325)
  %streq1019 = call i64 @str_eq(i64 %call998, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !324
  %or.l1020 = trunc i64 %streq1019 to i1, !dbg !324
  br i1 %or.l1020, label %or.merge1022, label %or.rhs1021, !dbg !324

or.rhs1021:                                       ; preds = %merge1008
  %streq1023 = call i64 @str_eq(i64 %call998, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !324
  br label %or.merge1022, !dbg !324

or.merge1022:                                     ; preds = %or.rhs1021, %merge1008
  %or1024 = phi i64 [ 1, %merge1008 ], [ %streq1023, %or.rhs1021 ], !dbg !324
  %cond1025 = trunc i64 %or1024 to i1, !dbg !324
  br i1 %cond1025, label %then1026, label %else1027, !dbg !324

then1026:                                         ; preds = %or.merge1022
  %ctx1029 = load i64, ptr %ctx, align 8, !dbg !326
  %a.ptr1030 = inttoptr i64 %ctx1029 to ptr, !dbg !326
  %call1031 = call i64 @codegen_target_ty_size(ptr %a.ptr1030), !dbg !326
  %call1032 = call i64 @LLVMConstInt(i64 %call1031, i64 0, i64 0), !dbg !326
  ret i64 %call1032, !dbg !326

else1027:                                         ; preds = %or.merge1022
  br label %merge1028, !dbg !326

merge1028:                                        ; preds = %else1027
  %ctx1033 = load i64, ptr %ctx, align 8, !dbg !311
  %xm.ptr1034 = inttoptr i64 %ctx1033 to ptr, !dbg !311
  %fget1035 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1034), !dbg !311
  %ctx1036 = load i64, ptr %ctx, align 8, !dbg !311
  %a.ptr1037 = inttoptr i64 %ctx1036 to ptr, !dbg !311
  %call1038 = call i64 @codegen_target_ty_size(ptr %a.ptr1037), !dbg !311
  %ctx1039 = load i64, ptr %ctx, align 8, !dbg !311
  %xm.ptr1040 = inttoptr i64 %ctx1039 to ptr, !dbg !311
  %fget1041 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr1040), !dbg !311
  %ctx1042 = load i64, ptr %ctx, align 8, !dbg !311
  %a.ptr1043 = inttoptr i64 %ctx1042 to ptr, !dbg !311
  %call1044 = call i64 @codegen_target_ptr_bits(ptr %a.ptr1043), !dbg !311
  %a.ptr1045 = inttoptr i64 %call998 to ptr, !dbg !311
  %call1046 = call i64 @typed_result_to_i64(i64 %fget1035, i64 %call1018, ptr %a.ptr1045, i64 %call1038, i64 %fget1041, i64 %call1044), !dbg !311
  ret i64 %call1046, !dbg !311

then1052:                                         ; preds = %merge907
  %callee1055 = load i64, ptr %callee, align 8, !dbg !327
  %call1056 = call i64 @LLVMGlobalGetValueType(i64 %callee1055), !dbg !327
  %actual_fn_ty = alloca i64, align 8, !dbg !327
  store i64 %call1056, ptr %actual_fn_ty, align 8, !dbg !327
    #dbg_declare(ptr %actual_fn_ty, !100, !DIExpression(), !328)
  %ne1057 = icmp ne i64 %call1056, 0, !dbg !327
  %ne.i641058 = zext i1 %ne1057 to i64, !dbg !327
  %cond1059 = trunc i64 %ne.i641058 to i1, !dbg !327
  br i1 %cond1059, label %then1060, label %else1061, !dbg !327

else1053:                                         ; preds = %merge907
  br label %merge1054, !dbg !304

merge1054:                                        ; preds = %else1053, %merge1062
  %ifval1069 = phi i64 [ 0, %merge1062 ], [ 0, %else1053 ], !dbg !304
  br label %merge871, !dbg !304

then1060:                                         ; preds = %then1052
  %ctx1063 = load i64, ptr %ctx, align 8, !dbg !304
  %callee1064 = load i64, ptr %callee, align 8, !dbg !304
  %arg_vals1065 = load i64, ptr %arg_vals, align 8, !dbg !304
  %a.ptr1066 = inttoptr i64 %ctx1063 to ptr, !dbg !304
  %a.ptr1067 = inttoptr i64 %arg_vals1065 to ptr, !dbg !304
  %call1068 = call i64 @call_with_actual_fn_type(ptr %a.ptr1066, i64 %callee1064, i64 %call1056, ptr %a.ptr1067, i64 %call843), !dbg !304
  ret i64 %call1068, !dbg !304

else1061:                                         ; preds = %then1052
  br label %merge1062, !dbg !304

merge1062:                                        ; preds = %else1061
  br label %merge1054, !dbg !304
}

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @Expr.Ident()

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @codegen_inline_asm(i64, i64)

declare i64 @codegen_volatile_store(i64, i64)

declare i64 @codegen_volatile_load(i64, i64)

declare i64 @codegen_enable_stack(i64, i64)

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

define i64 @codegen_call_with_fn(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !329 {
entry:
  %ctx = alloca ptr, align 8, !dbg !307
  store ptr %0, ptr %ctx, align 8, !dbg !307
  %fn_val = alloca i64, align 8, !dbg !307
  store i64 %1, ptr %fn_val, align 8, !dbg !307
  %fn_name = alloca ptr, align 8, !dbg !307
  store ptr %2, ptr %fn_name, align 8, !dbg !307
  %e = alloca ptr, align 8, !dbg !307
  store ptr %3, ptr %e, align 8, !dbg !307
  %e1 = load i64, ptr %e, align 8, !dbg !344
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !344
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !344
  %args = alloca i64, align 8, !dbg !344
  store i64 %fget, ptr %args, align 8, !dbg !344
    #dbg_declare(ptr %args, !331, !DIExpression(), !345)
  %call = call i64 @List.len(i64 %fget), !dbg !346
  %arg_count = alloca i64, align 8, !dbg !346
  store i64 %call, ptr %arg_count, align 8, !dbg !346
    #dbg_declare(ptr %arg_count, !332, !DIExpression(), !347)
  %arg_vals = alloca i64, align 8, !dbg !348
  %call2 = call i64 @List.new(), !dbg !348
  store i64 %call2, ptr %arg_vals, align 8, !dbg !348
    #dbg_declare(ptr %arg_vals, !333, !DIExpression(), !349)
  %ai = alloca i64, align 8, !dbg !350
  store i64 0, ptr %ai, align 8, !dbg !350
  br label %for.cond, !dbg !350

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ai, align 8, !dbg !350
  %cmp = icmp slt i64 %i, %call, !dbg !350
  br i1 %cmp, label %for.body, label %for.end, !dbg !350

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !351
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !351
  %ai4 = load i64, ptr %ai, align 8, !dbg !351
  %idx = call i64 @List.__index(i64 %fget, i64 %ai4), !dbg !351
  %call5 = call i64 @codegen_expr(i64 %ctx3, i64 %idx), !dbg !351
  store i64 %call5, ptr %arg_val, align 8, !dbg !351
    #dbg_declare(ptr %arg_val, !334, !DIExpression(), !352)
  %arg_val6 = load i64, ptr %arg_val, align 8, !dbg !351
  %eq = icmp eq i64 %arg_val6, 0, !dbg !351
  %eq.i64 = zext i1 %eq to i64, !dbg !351
  %cond = trunc i64 %eq.i64 to i1, !dbg !351
  br i1 %cond, label %then, label %else, !dbg !351

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ai, align 8, !dbg !353
  %i.next = add i64 %i.cur, 1, !dbg !353
  store i64 %i.next, ptr %ai, align 8, !dbg !353
  br label %for.cond, !dbg !353

for.end:                                          ; preds = %for.cond
  %call13 = call i64 @abi_is_typed(), !dbg !353
  %ne = icmp ne i64 %call13, 0, !dbg !353
  %ne.i64 = zext i1 %ne to i64, !dbg !353
  %and.l = trunc i64 %ne.i64 to i1, !dbg !353
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !353

then:                                             ; preds = %for.body
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !353
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !353
  %call8 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !353
  %call9 = call i64 @LLVMConstInt(i64 %call8, i64 0, i64 0), !dbg !353
  store i64 %call9, ptr %arg_val, align 8, !dbg !353
  br label %merge, !dbg !353

else:                                             ; preds = %for.body
  br label %merge, !dbg !353

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !353
  %arg_vals10 = load i64, ptr %arg_vals, align 8, !dbg !353
  %arg_val11 = load i64, ptr %arg_val, align 8, !dbg !353
  %call12 = call i64 @List.push(i64 %arg_vals10, i64 %arg_val11), !dbg !353
  br label %for.inc, !dbg !353

and.rhs:                                          ; preds = %for.end
  %fn_name14 = load ptr, ptr %fn_name, align 8, !dbg !353
  %v.i64 = ptrtoint ptr %fn_name14 to i64, !dbg !353
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !353
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !353
  %strne = zext i1 %strne.cmp to i64, !dbg !353
  %and.r = trunc i64 %strne to i1, !dbg !353
  br label %and.merge, !dbg !353

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !353
  %cond15 = trunc i64 %and to i1, !dbg !353
  br i1 %cond15, label %then16, label %else17, !dbg !353

then16:                                           ; preds = %and.merge
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !354
  %fn_name20 = load ptr, ptr %fn_name, align 8, !dbg !354
  %v.i6421 = ptrtoint ptr %fn_name20 to i64, !dbg !354
  %call22 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx19, i64 %v.i6421), !dbg !354
  %typed_fn_ty = alloca i64, align 8, !dbg !354
  store i64 %call22, ptr %typed_fn_ty, align 8, !dbg !354
    #dbg_declare(ptr %typed_fn_ty, !335, !DIExpression(), !355)
  %ne23 = icmp ne i64 %call22, 0, !dbg !354
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !354
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !354
  br i1 %cond25, label %then26, label %else27, !dbg !354

else17:                                           ; preds = %and.merge
  br label %merge18, !dbg !356

merge18:                                          ; preds = %else17, %merge160
  %ifval176 = phi i64 [ %ifval175, %merge160 ], [ 0, %else17 ], !dbg !356
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !357
  %a.ptr178 = inttoptr i64 %ctx177 to ptr, !dbg !357
  %call179 = call i64 @codegen_target_ty_size(ptr %a.ptr178), !dbg !357
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !357
  %a.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !357
  %call182 = call i64 @codegen_target_ty_size(ptr %a.ptr181), !dbg !357
  %call183 = call i64 @vela_make_fn_type_i64(i64 %call179, i64 %call182, i64 %call, i64 0), !dbg !357
  %fn_ty = alloca i64, align 8, !dbg !357
  store i64 %call183, ptr %fn_ty, align 8, !dbg !357
    #dbg_declare(ptr %fn_ty, !343, !DIExpression(), !358)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !359
  %xm.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !359
  %fget186 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr185), !dbg !359
  %fn_val187 = load i64, ptr %fn_val, align 8, !dbg !359
  %arg_vals188 = load i64, ptr %arg_vals, align 8, !dbg !359
  %call189 = call i64 @vela_build_call(i64 %fget186, i64 %call183, i64 %fn_val187, i64 %arg_vals188, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !359
  ret i64 %call189, !dbg !359

then26:                                           ; preds = %then16
  %typed_args = alloca i64, align 8, !dbg !360
  %call29 = call i64 @List.new(), !dbg !360
  store i64 %call29, ptr %typed_args, align 8, !dbg !360
    #dbg_declare(ptr %typed_args, !336, !DIExpression(), !361)
  %ti = alloca i64, align 8, !dbg !362
  store i64 0, ptr %ti, align 8, !dbg !362
  br label %for.cond30, !dbg !362

else27:                                           ; preds = %then16
  br label %merge28, !dbg !363

merge28:                                          ; preds = %else27
  %fn_val154 = load i64, ptr %fn_val, align 8, !dbg !363
  %ne155 = icmp ne i64 %fn_val154, 0, !dbg !363
  %ne.i64156 = zext i1 %ne155 to i64, !dbg !363
  %cond157 = trunc i64 %ne.i64156 to i1, !dbg !363
  br i1 %cond157, label %then158, label %else159, !dbg !363

for.cond30:                                       ; preds = %for.inc32, %then26
  %i34 = load i64, ptr %ti, align 8, !dbg !362
  %cmp35 = icmp slt i64 %i34, %call, !dbg !362
  br i1 %cmp35, label %for.body31, label %for.end33, !dbg !362

for.body31:                                       ; preds = %for.cond30
  %ti36 = load i64, ptr %ti, align 8, !dbg !362
  %ge = icmp sge i64 %ti36, 10, !dbg !362
  %ge.i64 = zext i1 %ge to i64, !dbg !362
  %cond37 = trunc i64 %ge.i64 to i1, !dbg !362
  br i1 %cond37, label %then38, label %else39, !dbg !362

for.inc32:                                        ; preds = %merge40
  %i.cur104 = load i64, ptr %ti, align 8, !dbg !364
  %i.next105 = add i64 %i.cur104, 1, !dbg !364
  store i64 %i.next105, ptr %ti, align 8, !dbg !364
  br label %for.cond30, !dbg !364

for.end33:                                        ; preds = %for.cond30
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !365
  %fn_name107 = load ptr, ptr %fn_name, align 8, !dbg !365
  %v.i64108 = ptrtoint ptr %fn_name107 to i64, !dbg !365
  %call109 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx106, i64 %v.i64108), !dbg !365
  %ret_type = alloca i64, align 8, !dbg !365
  store i64 %call109, ptr %ret_type, align 8, !dbg !365
    #dbg_declare(ptr %ret_type, !339, !DIExpression(), !366)
  %call_name = alloca ptr, align 8, !dbg !367
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !367
    #dbg_declare(ptr %call_name, !340, !DIExpression(), !368)
  %streq110 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !367
  %or.l = trunc i64 %streq110 to i1, !dbg !367
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !367

then38:                                           ; preds = %for.body31
  %typed_args41 = load i64, ptr %typed_args, align 8, !dbg !362
  %arg_vals42 = load i64, ptr %arg_vals, align 8, !dbg !362
  %ti43 = load i64, ptr %ti, align 8, !dbg !362
  %idx44 = call i64 @List.__index(i64 %arg_vals42, i64 %ti43), !dbg !362
  %call45 = call i64 @List.push(i64 %typed_args41, i64 %idx44), !dbg !362
  br label %merge40, !dbg !362

else39:                                           ; preds = %for.body31
  %fn_name46 = load ptr, ptr %fn_name, align 8, !dbg !369
  %v.i6447 = ptrtoint ptr %fn_name46 to i64, !dbg !369
  %ti48 = load i64, ptr %ti, align 8, !dbg !369
  %call49 = call ptr @digit_str(i64 %ti48), !dbg !369
  %r.nat = ptrtoint ptr %call49 to i64, !dbg !369
  %a.ptr50 = inttoptr i64 %v.i6447 to ptr, !dbg !369
  %a.ptr51 = inttoptr i64 %r.nat to ptr, !dbg !369
  %call52 = call ptr @vela_str_concat3(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr %a.ptr51), !dbg !369
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !369
  %pkey = alloca i64, align 8, !dbg !369
  store i64 %r.nat53, ptr %pkey, align 8, !dbg !369
    #dbg_declare(ptr %pkey, !337, !DIExpression(), !370)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !364
  %call55 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx54, i64 %r.nat53), !dbg !364
  %ptype = alloca i64, align 8, !dbg !364
  store i64 %call55, ptr %ptype, align 8, !dbg !364
    #dbg_declare(ptr %ptype, !338, !DIExpression(), !371)
  %streq56 = call i64 @str_eq(i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !364
  %strne.cmp57 = icmp eq i64 %streq56, 0, !dbg !364
  %strne58 = zext i1 %strne.cmp57 to i64, !dbg !364
  %cond59 = trunc i64 %strne58 to i1, !dbg !364
  br i1 %cond59, label %then60, label %else61, !dbg !364

merge40:                                          ; preds = %merge62, %then38
  %ifval103 = phi i64 [ %call45, %then38 ], [ %ifval102, %merge62 ], !dbg !364
  br label %for.inc32, !dbg !364

then60:                                           ; preds = %else39
  %typed_args63 = load i64, ptr %typed_args, align 8, !dbg !364
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !364
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !364
  %arg_vals67 = load i64, ptr %arg_vals, align 8, !dbg !364
  %ti68 = load i64, ptr %ti, align 8, !dbg !364
  %idx69 = call i64 @List.__index(i64 %arg_vals67, i64 %ti68), !dbg !364
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !364
  %fget72 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr71), !dbg !364
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !364
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr74), !dbg !364
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !364
  %fget78 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr77), !dbg !364
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !364
  %fget81 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr80), !dbg !364
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !364
  %fget84 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr83), !dbg !364
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !364
  %fget87 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr86), !dbg !364
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !364
  %fget90 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr89), !dbg !364
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !364
  %a.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !364
  %call93 = call i64 @codegen_target_ptr_bits(ptr %a.ptr92), !dbg !364
  %a.ptr94 = inttoptr i64 %call55 to ptr, !dbg !364
  %call95 = call i64 @i64_to_typed_arg(i64 %fget66, i64 %idx69, ptr %a.ptr94, i64 %fget72, i64 %fget75, i64 %fget78, i64 %fget81, i64 %fget84, i64 %fget87, i64 %fget90, i64 %call93), !dbg !364
  %call96 = call i64 @List.push(i64 %typed_args63, i64 %call95), !dbg !364
  br label %merge62, !dbg !364

else61:                                           ; preds = %else39
  %typed_args97 = load i64, ptr %typed_args, align 8, !dbg !364
  %arg_vals98 = load i64, ptr %arg_vals, align 8, !dbg !364
  %ti99 = load i64, ptr %ti, align 8, !dbg !364
  %idx100 = call i64 @List.__index(i64 %arg_vals98, i64 %ti99), !dbg !364
  %call101 = call i64 @List.push(i64 %typed_args97, i64 %idx100), !dbg !364
  br label %merge62, !dbg !364

merge62:                                          ; preds = %else61, %then60
  %ifval102 = phi i64 [ %call96, %then60 ], [ %call101, %else61 ], !dbg !364
  br label %merge40, !dbg !364

or.rhs:                                           ; preds = %for.end33
  %streq111 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !367
  br label %or.merge, !dbg !367

or.merge:                                         ; preds = %or.rhs, %for.end33
  %or = phi i64 [ 1, %for.end33 ], [ %streq111, %or.rhs ], !dbg !367
  %cond112 = trunc i64 %or to i1, !dbg !367
  br i1 %cond112, label %then113, label %else114, !dbg !367

then113:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !372
  br label %merge115, !dbg !372

else114:                                          ; preds = %or.merge
  br label %merge115, !dbg !372

merge115:                                         ; preds = %else114, %then113
  %ifval116 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), %then113 ], [ 0, %else114 ], !dbg !372
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !373
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !373
  %fget119 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr118), !dbg !373
  %fn_val120 = load i64, ptr %fn_val, align 8, !dbg !373
  %typed_args121 = load i64, ptr %typed_args, align 8, !dbg !373
  %call_name122 = load ptr, ptr %call_name, align 8, !dbg !373
  %v.i64123 = ptrtoint ptr %call_name122 to i64, !dbg !373
  %a.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !373
  %call125 = call i64 @vela_build_call(i64 %fget119, i64 %call22, i64 %fn_val120, i64 %typed_args121, ptr %a.ptr124), !dbg !373
  %raw = alloca i64, align 8, !dbg !373
  store i64 %call125, ptr %raw, align 8, !dbg !373
    #dbg_declare(ptr %raw, !341, !DIExpression(), !374)
  %streq126 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !373
  %or.l127 = trunc i64 %streq126 to i1, !dbg !373
  br i1 %or.l127, label %or.merge129, label %or.rhs128, !dbg !373

or.rhs128:                                        ; preds = %merge115
  %streq130 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !373
  br label %or.merge129, !dbg !373

or.merge129:                                      ; preds = %or.rhs128, %merge115
  %or131 = phi i64 [ 1, %merge115 ], [ %streq130, %or.rhs128 ], !dbg !373
  %cond132 = trunc i64 %or131 to i1, !dbg !373
  br i1 %cond132, label %then133, label %else134, !dbg !373

then133:                                          ; preds = %or.merge129
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !375
  %a.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !375
  %call138 = call i64 @codegen_target_ty_size(ptr %a.ptr137), !dbg !375
  %call139 = call i64 @LLVMConstInt(i64 %call138, i64 0, i64 0), !dbg !375
  ret i64 %call139, !dbg !375

else134:                                          ; preds = %or.merge129
  br label %merge135, !dbg !375

merge135:                                         ; preds = %else134
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !363
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !363
  %fget142 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr141), !dbg !363
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !363
  %a.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !363
  %call145 = call i64 @codegen_target_ty_size(ptr %a.ptr144), !dbg !363
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !363
  %xm.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !363
  %fget148 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr147), !dbg !363
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !363
  %a.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !363
  %call151 = call i64 @codegen_target_ptr_bits(ptr %a.ptr150), !dbg !363
  %a.ptr152 = inttoptr i64 %call109 to ptr, !dbg !363
  %call153 = call i64 @typed_result_to_i64(i64 %fget142, i64 %call125, ptr %a.ptr152, i64 %call145, i64 %fget148, i64 %call151), !dbg !363
  ret i64 %call153, !dbg !363

then158:                                          ; preds = %merge28
  %fn_val161 = load i64, ptr %fn_val, align 8, !dbg !376
  %call162 = call i64 @LLVMGlobalGetValueType(i64 %fn_val161), !dbg !376
  %actual_fn_ty = alloca i64, align 8, !dbg !376
  store i64 %call162, ptr %actual_fn_ty, align 8, !dbg !376
    #dbg_declare(ptr %actual_fn_ty, !342, !DIExpression(), !377)
  %ne163 = icmp ne i64 %call162, 0, !dbg !376
  %ne.i64164 = zext i1 %ne163 to i64, !dbg !376
  %cond165 = trunc i64 %ne.i64164 to i1, !dbg !376
  br i1 %cond165, label %then166, label %else167, !dbg !376

else159:                                          ; preds = %merge28
  br label %merge160, !dbg !356

merge160:                                         ; preds = %else159, %merge168
  %ifval175 = phi i64 [ 0, %merge168 ], [ 0, %else159 ], !dbg !356
  br label %merge18, !dbg !356

then166:                                          ; preds = %then158
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !356
  %fn_val170 = load i64, ptr %fn_val, align 8, !dbg !356
  %arg_vals171 = load i64, ptr %arg_vals, align 8, !dbg !356
  %a.ptr172 = inttoptr i64 %ctx169 to ptr, !dbg !356
  %a.ptr173 = inttoptr i64 %arg_vals171 to ptr, !dbg !356
  %call174 = call i64 @call_with_actual_fn_type(ptr %a.ptr172, i64 %fn_val170, i64 %call162, ptr %a.ptr173, i64 %call), !dbg !356
  ret i64 %call174, !dbg !356

else167:                                          ; preds = %then158
  br label %merge168, !dbg !356

merge168:                                         ; preds = %else167
  br label %merge160, !dbg !356
}

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

define i64 @codegen_method_call(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !378 {
entry:
  %ctx = alloca ptr, align 8, !dbg !395
  store ptr %0, ptr %ctx, align 8, !dbg !395
  %fn_val = alloca i64, align 8, !dbg !395
  store i64 %1, ptr %fn_val, align 8, !dbg !395
  %fn_name = alloca ptr, align 8, !dbg !395
  store ptr %2, ptr %fn_name, align 8, !dbg !395
  %recv_id = alloca ptr, align 8, !dbg !395
  store ptr %3, ptr %recv_id, align 8, !dbg !395
  %e = alloca ptr, align 8, !dbg !395
  store ptr %4, ptr %e, align 8, !dbg !395
  %arg_vals = alloca i64, align 8, !dbg !403
  %call = call i64 @List.new(), !dbg !403
  store i64 %call, ptr %arg_vals, align 8, !dbg !403
    #dbg_declare(ptr %arg_vals, !380, !DIExpression(), !404)
  %recv_val = alloca i64, align 8, !dbg !405
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !405
  %recv_id2 = load i64, ptr %recv_id, align 8, !dbg !405
  %call3 = call i64 @codegen_ident(i64 %ctx1, i64 %recv_id2), !dbg !405
  store i64 %call3, ptr %recv_val, align 8, !dbg !405
    #dbg_declare(ptr %recv_val, !381, !DIExpression(), !406)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !405
  %eq = icmp eq i64 %recv_val4, 0, !dbg !405
  %eq.i64 = zext i1 %eq to i64, !dbg !405
  %cond = trunc i64 %eq.i64 to i1, !dbg !405
  br i1 %cond, label %then, label %else, !dbg !405

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !407
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !407
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !407
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !407
  store i64 %call7, ptr %recv_val, align 8, !dbg !407
  br label %merge, !dbg !407

else:                                             ; preds = %entry
  br label %merge, !dbg !407

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !407
  %arg_vals8 = load i64, ptr %arg_vals, align 8, !dbg !407
  %recv_val9 = load i64, ptr %recv_val, align 8, !dbg !407
  %call10 = call i64 @List.push(i64 %arg_vals8, i64 %recv_val9), !dbg !407
  %e11 = load i64, ptr %e, align 8, !dbg !408
  %xm.ptr = inttoptr i64 %e11 to ptr, !dbg !408
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !408
  %args = alloca i64, align 8, !dbg !408
  store i64 %fget, ptr %args, align 8, !dbg !408
    #dbg_declare(ptr %args, !382, !DIExpression(), !409)
  %call12 = call i64 @List.len(i64 %fget), !dbg !410
  %arg_count = alloca i64, align 8, !dbg !410
  store i64 %call12, ptr %arg_count, align 8, !dbg !410
    #dbg_declare(ptr %arg_count, !383, !DIExpression(), !411)
  %ai = alloca i64, align 8, !dbg !412
  store i64 0, ptr %ai, align 8, !dbg !412
  br label %for.cond, !dbg !412

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !412
  %cmp = icmp slt i64 %i, %call12, !dbg !412
  br i1 %cmp, label %for.body, label %for.end, !dbg !412

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !413
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !413
  %ai14 = load i64, ptr %ai, align 8, !dbg !413
  %idx = call i64 @List.__index(i64 %fget, i64 %ai14), !dbg !413
  %call15 = call i64 @codegen_expr(i64 %ctx13, i64 %idx), !dbg !413
  store i64 %call15, ptr %arg_val, align 8, !dbg !413
    #dbg_declare(ptr %arg_val, !384, !DIExpression(), !414)
  %arg_val16 = load i64, ptr %arg_val, align 8, !dbg !413
  %eq17 = icmp eq i64 %arg_val16, 0, !dbg !413
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !413
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !413
  br i1 %cond19, label %then20, label %else21, !dbg !413

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %ai, align 8, !dbg !415
  %i.next = add i64 %i.cur, 1, !dbg !415
  store i64 %i.next, ptr %ai, align 8, !dbg !415
  br label %for.cond, !dbg !415

for.end:                                          ; preds = %for.cond
  %add = add i64 %call12, 1, !dbg !416
  %total = alloca i64, align 8, !dbg !416
  store i64 %add, ptr %total, align 8, !dbg !416
    #dbg_declare(ptr %total, !385, !DIExpression(), !417)
  %call31 = call i64 @abi_is_typed(), !dbg !416
  %ne = icmp ne i64 %call31, 0, !dbg !416
  %ne.i64 = zext i1 %ne to i64, !dbg !416
  %and.l = trunc i64 %ne.i64 to i1, !dbg !416
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !416

then20:                                           ; preds = %for.body
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !415
  %a.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !415
  %call25 = call i64 @codegen_target_ty_size(ptr %a.ptr24), !dbg !415
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !415
  store i64 %call26, ptr %arg_val, align 8, !dbg !415
  br label %merge22, !dbg !415

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !415

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !415
  %arg_vals28 = load i64, ptr %arg_vals, align 8, !dbg !415
  %arg_val29 = load i64, ptr %arg_val, align 8, !dbg !415
  %call30 = call i64 @List.push(i64 %arg_vals28, i64 %arg_val29), !dbg !415
  br label %for.inc, !dbg !415

and.rhs:                                          ; preds = %for.end
  %fn_name32 = load ptr, ptr %fn_name, align 8, !dbg !416
  %v.i64 = ptrtoint ptr %fn_name32 to i64, !dbg !416
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !416
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !416
  %strne = zext i1 %strne.cmp to i64, !dbg !416
  %and.r = trunc i64 %strne to i1, !dbg !416
  br label %and.merge, !dbg !416

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !416
  %cond33 = trunc i64 %and to i1, !dbg !416
  br i1 %cond33, label %then34, label %else35, !dbg !416

then34:                                           ; preds = %and.merge
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !418
  %fn_name38 = load ptr, ptr %fn_name, align 8, !dbg !418
  %v.i6439 = ptrtoint ptr %fn_name38 to i64, !dbg !418
  %call40 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx37, i64 %v.i6439), !dbg !418
  %typed_fn_ty = alloca i64, align 8, !dbg !418
  store i64 %call40, ptr %typed_fn_ty, align 8, !dbg !418
    #dbg_declare(ptr %typed_fn_ty, !386, !DIExpression(), !419)
  %ne41 = icmp ne i64 %call40, 0, !dbg !418
  %ne.i6442 = zext i1 %ne41 to i64, !dbg !418
  %cond43 = trunc i64 %ne.i6442 to i1, !dbg !418
  br i1 %cond43, label %then44, label %else45, !dbg !418

else35:                                           ; preds = %and.merge
  br label %merge36, !dbg !420

merge36:                                          ; preds = %else35, %merge178
  %ifval194 = phi i64 [ %ifval193, %merge178 ], [ 0, %else35 ], !dbg !420
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !421
  %a.ptr196 = inttoptr i64 %ctx195 to ptr, !dbg !421
  %call197 = call i64 @codegen_target_ty_size(ptr %a.ptr196), !dbg !421
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !421
  %a.ptr199 = inttoptr i64 %ctx198 to ptr, !dbg !421
  %call200 = call i64 @codegen_target_ty_size(ptr %a.ptr199), !dbg !421
  %call201 = call i64 @vela_make_fn_type_i64(i64 %call197, i64 %call200, i64 %add, i64 0), !dbg !421
  %fn_ty = alloca i64, align 8, !dbg !421
  store i64 %call201, ptr %fn_ty, align 8, !dbg !421
    #dbg_declare(ptr %fn_ty, !394, !DIExpression(), !422)
  %ctx202 = load i64, ptr %ctx, align 8, !dbg !423
  %xm.ptr203 = inttoptr i64 %ctx202 to ptr, !dbg !423
  %fget204 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr203), !dbg !423
  %fn_val205 = load i64, ptr %fn_val, align 8, !dbg !423
  %arg_vals206 = load i64, ptr %arg_vals, align 8, !dbg !423
  %call207 = call i64 @vela_build_call(i64 %fget204, i64 %call201, i64 %fn_val205, i64 %arg_vals206, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !423
  ret i64 %call207, !dbg !423

then44:                                           ; preds = %then34
  %typed_args = alloca i64, align 8, !dbg !424
  %call47 = call i64 @List.new(), !dbg !424
  store i64 %call47, ptr %typed_args, align 8, !dbg !424
    #dbg_declare(ptr %typed_args, !387, !DIExpression(), !425)
  %ti = alloca i64, align 8, !dbg !426
  store i64 0, ptr %ti, align 8, !dbg !426
  br label %for.cond48, !dbg !426

else45:                                           ; preds = %then34
  br label %merge46, !dbg !427

merge46:                                          ; preds = %else45
  %fn_val172 = load i64, ptr %fn_val, align 8, !dbg !427
  %ne173 = icmp ne i64 %fn_val172, 0, !dbg !427
  %ne.i64174 = zext i1 %ne173 to i64, !dbg !427
  %cond175 = trunc i64 %ne.i64174 to i1, !dbg !427
  br i1 %cond175, label %then176, label %else177, !dbg !427

for.cond48:                                       ; preds = %for.inc50, %then44
  %i52 = load i64, ptr %ti, align 8, !dbg !426
  %cmp53 = icmp slt i64 %i52, %add, !dbg !426
  br i1 %cmp53, label %for.body49, label %for.end51, !dbg !426

for.body49:                                       ; preds = %for.cond48
  %ti54 = load i64, ptr %ti, align 8, !dbg !426
  %ge = icmp sge i64 %ti54, 10, !dbg !426
  %ge.i64 = zext i1 %ge to i64, !dbg !426
  %cond55 = trunc i64 %ge.i64 to i1, !dbg !426
  br i1 %cond55, label %then56, label %else57, !dbg !426

for.inc50:                                        ; preds = %merge58
  %i.cur122 = load i64, ptr %ti, align 8, !dbg !428
  %i.next123 = add i64 %i.cur122, 1, !dbg !428
  store i64 %i.next123, ptr %ti, align 8, !dbg !428
  br label %for.cond48, !dbg !428

for.end51:                                        ; preds = %for.cond48
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !429
  %fn_name125 = load ptr, ptr %fn_name, align 8, !dbg !429
  %v.i64126 = ptrtoint ptr %fn_name125 to i64, !dbg !429
  %call127 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx124, i64 %v.i64126), !dbg !429
  %ret_type = alloca i64, align 8, !dbg !429
  store i64 %call127, ptr %ret_type, align 8, !dbg !429
    #dbg_declare(ptr %ret_type, !390, !DIExpression(), !430)
  %call_name = alloca ptr, align 8, !dbg !431
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !431
    #dbg_declare(ptr %call_name, !391, !DIExpression(), !432)
  %streq128 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !431
  %or.l = trunc i64 %streq128 to i1, !dbg !431
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !431

then56:                                           ; preds = %for.body49
  %typed_args59 = load i64, ptr %typed_args, align 8, !dbg !426
  %arg_vals60 = load i64, ptr %arg_vals, align 8, !dbg !426
  %ti61 = load i64, ptr %ti, align 8, !dbg !426
  %idx62 = call i64 @List.__index(i64 %arg_vals60, i64 %ti61), !dbg !426
  %call63 = call i64 @List.push(i64 %typed_args59, i64 %idx62), !dbg !426
  br label %merge58, !dbg !426

else57:                                           ; preds = %for.body49
  %fn_name64 = load ptr, ptr %fn_name, align 8, !dbg !433
  %v.i6465 = ptrtoint ptr %fn_name64 to i64, !dbg !433
  %ti66 = load i64, ptr %ti, align 8, !dbg !433
  %call67 = call ptr @digit_str(i64 %ti66), !dbg !433
  %r.nat = ptrtoint ptr %call67 to i64, !dbg !433
  %a.ptr68 = inttoptr i64 %v.i6465 to ptr, !dbg !433
  %a.ptr69 = inttoptr i64 %r.nat to ptr, !dbg !433
  %call70 = call ptr @vela_str_concat3(ptr %a.ptr68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), ptr %a.ptr69), !dbg !433
  %r.nat71 = ptrtoint ptr %call70 to i64, !dbg !433
  %pkey = alloca i64, align 8, !dbg !433
  store i64 %r.nat71, ptr %pkey, align 8, !dbg !433
    #dbg_declare(ptr %pkey, !388, !DIExpression(), !434)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !428
  %call73 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx72, i64 %r.nat71), !dbg !428
  %ptype = alloca i64, align 8, !dbg !428
  store i64 %call73, ptr %ptype, align 8, !dbg !428
    #dbg_declare(ptr %ptype, !389, !DIExpression(), !435)
  %streq74 = call i64 @str_eq(i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !428
  %strne.cmp75 = icmp eq i64 %streq74, 0, !dbg !428
  %strne76 = zext i1 %strne.cmp75 to i64, !dbg !428
  %cond77 = trunc i64 %strne76 to i1, !dbg !428
  br i1 %cond77, label %then78, label %else79, !dbg !428

merge58:                                          ; preds = %merge80, %then56
  %ifval121 = phi i64 [ %call63, %then56 ], [ %ifval120, %merge80 ], !dbg !428
  br label %for.inc50, !dbg !428

then78:                                           ; preds = %else57
  %typed_args81 = load i64, ptr %typed_args, align 8, !dbg !428
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !428
  %fget84 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr83), !dbg !428
  %arg_vals85 = load i64, ptr %arg_vals, align 8, !dbg !428
  %ti86 = load i64, ptr %ti, align 8, !dbg !428
  %idx87 = call i64 @List.__index(i64 %arg_vals85, i64 %ti86), !dbg !428
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !428
  %fget90 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr89), !dbg !428
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !428
  %fget93 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr92), !dbg !428
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !428
  %fget96 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr95), !dbg !428
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !428
  %fget99 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr98), !dbg !428
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr101 = inttoptr i64 %ctx100 to ptr, !dbg !428
  %fget102 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr101), !dbg !428
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !428
  %fget105 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr104), !dbg !428
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !428
  %fget108 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr107), !dbg !428
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !428
  %a.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !428
  %call111 = call i64 @codegen_target_ptr_bits(ptr %a.ptr110), !dbg !428
  %a.ptr112 = inttoptr i64 %call73 to ptr, !dbg !428
  %call113 = call i64 @i64_to_typed_arg(i64 %fget84, i64 %idx87, ptr %a.ptr112, i64 %fget90, i64 %fget93, i64 %fget96, i64 %fget99, i64 %fget102, i64 %fget105, i64 %fget108, i64 %call111), !dbg !428
  %call114 = call i64 @List.push(i64 %typed_args81, i64 %call113), !dbg !428
  br label %merge80, !dbg !428

else79:                                           ; preds = %else57
  %typed_args115 = load i64, ptr %typed_args, align 8, !dbg !428
  %arg_vals116 = load i64, ptr %arg_vals, align 8, !dbg !428
  %ti117 = load i64, ptr %ti, align 8, !dbg !428
  %idx118 = call i64 @List.__index(i64 %arg_vals116, i64 %ti117), !dbg !428
  %call119 = call i64 @List.push(i64 %typed_args115, i64 %idx118), !dbg !428
  br label %merge80, !dbg !428

merge80:                                          ; preds = %else79, %then78
  %ifval120 = phi i64 [ %call114, %then78 ], [ %call119, %else79 ], !dbg !428
  br label %merge58, !dbg !428

or.rhs:                                           ; preds = %for.end51
  %streq129 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !431
  br label %or.merge, !dbg !431

or.merge:                                         ; preds = %or.rhs, %for.end51
  %or = phi i64 [ 1, %for.end51 ], [ %streq129, %or.rhs ], !dbg !431
  %cond130 = trunc i64 %or to i1, !dbg !431
  br i1 %cond130, label %then131, label %else132, !dbg !431

then131:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !436
  br label %merge133, !dbg !436

else132:                                          ; preds = %or.merge
  br label %merge133, !dbg !436

merge133:                                         ; preds = %else132, %then131
  %ifval134 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), %then131 ], [ 0, %else132 ], !dbg !436
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !437
  %xm.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !437
  %fget137 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr136), !dbg !437
  %fn_val138 = load i64, ptr %fn_val, align 8, !dbg !437
  %typed_args139 = load i64, ptr %typed_args, align 8, !dbg !437
  %call_name140 = load ptr, ptr %call_name, align 8, !dbg !437
  %v.i64141 = ptrtoint ptr %call_name140 to i64, !dbg !437
  %a.ptr142 = inttoptr i64 %v.i64141 to ptr, !dbg !437
  %call143 = call i64 @vela_build_call(i64 %fget137, i64 %call40, i64 %fn_val138, i64 %typed_args139, ptr %a.ptr142), !dbg !437
  %raw = alloca i64, align 8, !dbg !437
  store i64 %call143, ptr %raw, align 8, !dbg !437
    #dbg_declare(ptr %raw, !392, !DIExpression(), !438)
  %streq144 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !437
  %or.l145 = trunc i64 %streq144 to i1, !dbg !437
  br i1 %or.l145, label %or.merge147, label %or.rhs146, !dbg !437

or.rhs146:                                        ; preds = %merge133
  %streq148 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !437
  br label %or.merge147, !dbg !437

or.merge147:                                      ; preds = %or.rhs146, %merge133
  %or149 = phi i64 [ 1, %merge133 ], [ %streq148, %or.rhs146 ], !dbg !437
  %cond150 = trunc i64 %or149 to i1, !dbg !437
  br i1 %cond150, label %then151, label %else152, !dbg !437

then151:                                          ; preds = %or.merge147
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !439
  %a.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !439
  %call156 = call i64 @codegen_target_ty_size(ptr %a.ptr155), !dbg !439
  %call157 = call i64 @LLVMConstInt(i64 %call156, i64 0, i64 0), !dbg !439
  ret i64 %call157, !dbg !439

else152:                                          ; preds = %or.merge147
  br label %merge153, !dbg !439

merge153:                                         ; preds = %else152
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !427
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !427
  %fget160 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr159), !dbg !427
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !427
  %a.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !427
  %call163 = call i64 @codegen_target_ty_size(ptr %a.ptr162), !dbg !427
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !427
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !427
  %fget166 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr165), !dbg !427
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !427
  %a.ptr168 = inttoptr i64 %ctx167 to ptr, !dbg !427
  %call169 = call i64 @codegen_target_ptr_bits(ptr %a.ptr168), !dbg !427
  %a.ptr170 = inttoptr i64 %call127 to ptr, !dbg !427
  %call171 = call i64 @typed_result_to_i64(i64 %fget160, i64 %call143, ptr %a.ptr170, i64 %call163, i64 %fget166, i64 %call169), !dbg !427
  ret i64 %call171, !dbg !427

then176:                                          ; preds = %merge46
  %fn_val179 = load i64, ptr %fn_val, align 8, !dbg !440
  %call180 = call i64 @LLVMGlobalGetValueType(i64 %fn_val179), !dbg !440
  %actual_fn_ty = alloca i64, align 8, !dbg !440
  store i64 %call180, ptr %actual_fn_ty, align 8, !dbg !440
    #dbg_declare(ptr %actual_fn_ty, !393, !DIExpression(), !441)
  %ne181 = icmp ne i64 %call180, 0, !dbg !440
  %ne.i64182 = zext i1 %ne181 to i64, !dbg !440
  %cond183 = trunc i64 %ne.i64182 to i1, !dbg !440
  br i1 %cond183, label %then184, label %else185, !dbg !440

else177:                                          ; preds = %merge46
  br label %merge178, !dbg !420

merge178:                                         ; preds = %else177, %merge186
  %ifval193 = phi i64 [ 0, %merge186 ], [ 0, %else177 ], !dbg !420
  br label %merge36, !dbg !420

then184:                                          ; preds = %then176
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !420
  %fn_val188 = load i64, ptr %fn_val, align 8, !dbg !420
  %arg_vals189 = load i64, ptr %arg_vals, align 8, !dbg !420
  %a.ptr190 = inttoptr i64 %ctx187 to ptr, !dbg !420
  %a.ptr191 = inttoptr i64 %arg_vals189 to ptr, !dbg !420
  %call192 = call i64 @call_with_actual_fn_type(ptr %a.ptr190, i64 %fn_val188, i64 %call180, ptr %a.ptr191, i64 %add), !dbg !420
  ret i64 %call192, !dbg !420

else185:                                          ; preds = %then176
  br label %merge186, !dbg !420

merge186:                                         ; preds = %else185
  br label %merge178, !dbg !420
}

declare i64 @auto_declare_fn(i64, i64, i64)

declare i64 @guess_receiver_type(i64, i64, i64)

declare i64 @resolve_guessed_method(i64, i64, i64, i64)

declare i64 @expr_is_string(i64, i64)

define i64 @codegen_method_call_expr(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !442 {
entry:
  %ctx = alloca ptr, align 8, !dbg !423
  store ptr %0, ptr %ctx, align 8, !dbg !423
  %fn_val = alloca i64, align 8, !dbg !423
  store i64 %1, ptr %fn_val, align 8, !dbg !423
  %fn_name = alloca ptr, align 8, !dbg !423
  store ptr %2, ptr %fn_name, align 8, !dbg !423
  %recv_expr = alloca ptr, align 8, !dbg !423
  store ptr %3, ptr %recv_expr, align 8, !dbg !423
  %e = alloca ptr, align 8, !dbg !423
  store ptr %4, ptr %e, align 8, !dbg !423
  %arg_vals = alloca i64, align 8, !dbg !459
  %call = call i64 @List.new(), !dbg !459
  store i64 %call, ptr %arg_vals, align 8, !dbg !459
    #dbg_declare(ptr %arg_vals, !444, !DIExpression(), !460)
  %recv_val = alloca i64, align 8, !dbg !461
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !461
  %recv_expr2 = load ptr, ptr %recv_expr, align 8, !dbg !461
  %v.i64 = ptrtoint ptr %recv_expr2 to i64, !dbg !461
  %call3 = call i64 @codegen_expr(i64 %ctx1, i64 %v.i64), !dbg !461
  store i64 %call3, ptr %recv_val, align 8, !dbg !461
    #dbg_declare(ptr %recv_val, !445, !DIExpression(), !462)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !461
  %eq = icmp eq i64 %recv_val4, 0, !dbg !461
  %eq.i64 = zext i1 %eq to i64, !dbg !461
  %cond = trunc i64 %eq.i64 to i1, !dbg !461
  br i1 %cond, label %then, label %else, !dbg !461

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !463
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !463
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !463
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !463
  store i64 %call7, ptr %recv_val, align 8, !dbg !463
  br label %merge, !dbg !463

else:                                             ; preds = %entry
  br label %merge, !dbg !463

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !463
  %arg_vals8 = load i64, ptr %arg_vals, align 8, !dbg !463
  %recv_val9 = load i64, ptr %recv_val, align 8, !dbg !463
  %call10 = call i64 @List.push(i64 %arg_vals8, i64 %recv_val9), !dbg !463
  %e11 = load i64, ptr %e, align 8, !dbg !464
  %xm.ptr = inttoptr i64 %e11 to ptr, !dbg !464
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !464
  %args = alloca i64, align 8, !dbg !464
  store i64 %fget, ptr %args, align 8, !dbg !464
    #dbg_declare(ptr %args, !446, !DIExpression(), !465)
  %call12 = call i64 @List.len(i64 %fget), !dbg !466
  %arg_count = alloca i64, align 8, !dbg !466
  store i64 %call12, ptr %arg_count, align 8, !dbg !466
    #dbg_declare(ptr %arg_count, !447, !DIExpression(), !467)
  %ai = alloca i64, align 8, !dbg !468
  store i64 0, ptr %ai, align 8, !dbg !468
  br label %for.cond, !dbg !468

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !468
  %cmp = icmp slt i64 %i, %call12, !dbg !468
  br i1 %cmp, label %for.body, label %for.end, !dbg !468

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !469
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !469
  %ai14 = load i64, ptr %ai, align 8, !dbg !469
  %idx = call i64 @List.__index(i64 %fget, i64 %ai14), !dbg !469
  %call15 = call i64 @codegen_expr(i64 %ctx13, i64 %idx), !dbg !469
  store i64 %call15, ptr %arg_val, align 8, !dbg !469
    #dbg_declare(ptr %arg_val, !448, !DIExpression(), !470)
  %arg_val16 = load i64, ptr %arg_val, align 8, !dbg !469
  %eq17 = icmp eq i64 %arg_val16, 0, !dbg !469
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !469
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !469
  br i1 %cond19, label %then20, label %else21, !dbg !469

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %ai, align 8, !dbg !471
  %i.next = add i64 %i.cur, 1, !dbg !471
  store i64 %i.next, ptr %ai, align 8, !dbg !471
  br label %for.cond, !dbg !471

for.end:                                          ; preds = %for.cond
  %add = add i64 %call12, 1, !dbg !472
  %total = alloca i64, align 8, !dbg !472
  store i64 %add, ptr %total, align 8, !dbg !472
    #dbg_declare(ptr %total, !449, !DIExpression(), !473)
  %call31 = call i64 @abi_is_typed(), !dbg !472
  %ne = icmp ne i64 %call31, 0, !dbg !472
  %ne.i64 = zext i1 %ne to i64, !dbg !472
  %and.l = trunc i64 %ne.i64 to i1, !dbg !472
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !472

then20:                                           ; preds = %for.body
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !471
  %a.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !471
  %call25 = call i64 @codegen_target_ty_size(ptr %a.ptr24), !dbg !471
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !471
  store i64 %call26, ptr %arg_val, align 8, !dbg !471
  br label %merge22, !dbg !471

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !471

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !471
  %arg_vals28 = load i64, ptr %arg_vals, align 8, !dbg !471
  %arg_val29 = load i64, ptr %arg_val, align 8, !dbg !471
  %call30 = call i64 @List.push(i64 %arg_vals28, i64 %arg_val29), !dbg !471
  br label %for.inc, !dbg !471

and.rhs:                                          ; preds = %for.end
  %fn_name32 = load ptr, ptr %fn_name, align 8, !dbg !472
  %v.i6433 = ptrtoint ptr %fn_name32 to i64, !dbg !472
  %streq = call i64 @str_eq(i64 %v.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !472
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !472
  %strne = zext i1 %strne.cmp to i64, !dbg !472
  %and.r = trunc i64 %strne to i1, !dbg !472
  br label %and.merge, !dbg !472

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !472
  %cond34 = trunc i64 %and to i1, !dbg !472
  br i1 %cond34, label %then35, label %else36, !dbg !472

then35:                                           ; preds = %and.merge
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !474
  %fn_name39 = load ptr, ptr %fn_name, align 8, !dbg !474
  %v.i6440 = ptrtoint ptr %fn_name39 to i64, !dbg !474
  %call41 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx38, i64 %v.i6440), !dbg !474
  %typed_fn_ty = alloca i64, align 8, !dbg !474
  store i64 %call41, ptr %typed_fn_ty, align 8, !dbg !474
    #dbg_declare(ptr %typed_fn_ty, !450, !DIExpression(), !475)
  %ne42 = icmp ne i64 %call41, 0, !dbg !474
  %ne.i6443 = zext i1 %ne42 to i64, !dbg !474
  %cond44 = trunc i64 %ne.i6443 to i1, !dbg !474
  br i1 %cond44, label %then45, label %else46, !dbg !474

else36:                                           ; preds = %and.merge
  br label %merge37, !dbg !476

merge37:                                          ; preds = %else36, %merge179
  %ifval195 = phi i64 [ %ifval194, %merge179 ], [ 0, %else36 ], !dbg !476
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !477
  %a.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !477
  %call198 = call i64 @codegen_target_ty_size(ptr %a.ptr197), !dbg !477
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !477
  %a.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !477
  %call201 = call i64 @codegen_target_ty_size(ptr %a.ptr200), !dbg !477
  %call202 = call i64 @vela_make_fn_type_i64(i64 %call198, i64 %call201, i64 %add, i64 0), !dbg !477
  %fn_ty = alloca i64, align 8, !dbg !477
  store i64 %call202, ptr %fn_ty, align 8, !dbg !477
    #dbg_declare(ptr %fn_ty, !458, !DIExpression(), !478)
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !479
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !479
  %fget205 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr204), !dbg !479
  %fn_val206 = load i64, ptr %fn_val, align 8, !dbg !479
  %arg_vals207 = load i64, ptr %arg_vals, align 8, !dbg !479
  %call208 = call i64 @vela_build_call(i64 %fget205, i64 %call202, i64 %fn_val206, i64 %arg_vals207, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !479
  ret i64 %call208, !dbg !479

then45:                                           ; preds = %then35
  %typed_args = alloca i64, align 8, !dbg !480
  %call48 = call i64 @List.new(), !dbg !480
  store i64 %call48, ptr %typed_args, align 8, !dbg !480
    #dbg_declare(ptr %typed_args, !451, !DIExpression(), !481)
  %ti = alloca i64, align 8, !dbg !482
  store i64 0, ptr %ti, align 8, !dbg !482
  br label %for.cond49, !dbg !482

else46:                                           ; preds = %then35
  br label %merge47, !dbg !483

merge47:                                          ; preds = %else46
  %fn_val173 = load i64, ptr %fn_val, align 8, !dbg !483
  %ne174 = icmp ne i64 %fn_val173, 0, !dbg !483
  %ne.i64175 = zext i1 %ne174 to i64, !dbg !483
  %cond176 = trunc i64 %ne.i64175 to i1, !dbg !483
  br i1 %cond176, label %then177, label %else178, !dbg !483

for.cond49:                                       ; preds = %for.inc51, %then45
  %i53 = load i64, ptr %ti, align 8, !dbg !482
  %cmp54 = icmp slt i64 %i53, %add, !dbg !482
  br i1 %cmp54, label %for.body50, label %for.end52, !dbg !482

for.body50:                                       ; preds = %for.cond49
  %ti55 = load i64, ptr %ti, align 8, !dbg !482
  %ge = icmp sge i64 %ti55, 10, !dbg !482
  %ge.i64 = zext i1 %ge to i64, !dbg !482
  %cond56 = trunc i64 %ge.i64 to i1, !dbg !482
  br i1 %cond56, label %then57, label %else58, !dbg !482

for.inc51:                                        ; preds = %merge59
  %i.cur123 = load i64, ptr %ti, align 8, !dbg !484
  %i.next124 = add i64 %i.cur123, 1, !dbg !484
  store i64 %i.next124, ptr %ti, align 8, !dbg !484
  br label %for.cond49, !dbg !484

for.end52:                                        ; preds = %for.cond49
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !485
  %fn_name126 = load ptr, ptr %fn_name, align 8, !dbg !485
  %v.i64127 = ptrtoint ptr %fn_name126 to i64, !dbg !485
  %call128 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx125, i64 %v.i64127), !dbg !485
  %ret_type = alloca i64, align 8, !dbg !485
  store i64 %call128, ptr %ret_type, align 8, !dbg !485
    #dbg_declare(ptr %ret_type, !454, !DIExpression(), !486)
  %call_name = alloca ptr, align 8, !dbg !487
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !487
    #dbg_declare(ptr %call_name, !455, !DIExpression(), !488)
  %streq129 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !487
  %or.l = trunc i64 %streq129 to i1, !dbg !487
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !487

then57:                                           ; preds = %for.body50
  %typed_args60 = load i64, ptr %typed_args, align 8, !dbg !482
  %arg_vals61 = load i64, ptr %arg_vals, align 8, !dbg !482
  %ti62 = load i64, ptr %ti, align 8, !dbg !482
  %idx63 = call i64 @List.__index(i64 %arg_vals61, i64 %ti62), !dbg !482
  %call64 = call i64 @List.push(i64 %typed_args60, i64 %idx63), !dbg !482
  br label %merge59, !dbg !482

else58:                                           ; preds = %for.body50
  %fn_name65 = load ptr, ptr %fn_name, align 8, !dbg !489
  %v.i6466 = ptrtoint ptr %fn_name65 to i64, !dbg !489
  %ti67 = load i64, ptr %ti, align 8, !dbg !489
  %call68 = call ptr @digit_str(i64 %ti67), !dbg !489
  %r.nat = ptrtoint ptr %call68 to i64, !dbg !489
  %a.ptr69 = inttoptr i64 %v.i6466 to ptr, !dbg !489
  %a.ptr70 = inttoptr i64 %r.nat to ptr, !dbg !489
  %call71 = call ptr @vela_str_concat3(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), ptr %a.ptr70), !dbg !489
  %r.nat72 = ptrtoint ptr %call71 to i64, !dbg !489
  %pkey = alloca i64, align 8, !dbg !489
  store i64 %r.nat72, ptr %pkey, align 8, !dbg !489
    #dbg_declare(ptr %pkey, !452, !DIExpression(), !490)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !484
  %call74 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx73, i64 %r.nat72), !dbg !484
  %ptype = alloca i64, align 8, !dbg !484
  store i64 %call74, ptr %ptype, align 8, !dbg !484
    #dbg_declare(ptr %ptype, !453, !DIExpression(), !491)
  %streq75 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !484
  %strne.cmp76 = icmp eq i64 %streq75, 0, !dbg !484
  %strne77 = zext i1 %strne.cmp76 to i64, !dbg !484
  %cond78 = trunc i64 %strne77 to i1, !dbg !484
  br i1 %cond78, label %then79, label %else80, !dbg !484

merge59:                                          ; preds = %merge81, %then57
  %ifval122 = phi i64 [ %call64, %then57 ], [ %ifval121, %merge81 ], !dbg !484
  br label %for.inc51, !dbg !484

then79:                                           ; preds = %else58
  %typed_args82 = load i64, ptr %typed_args, align 8, !dbg !484
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !484
  %fget85 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr84), !dbg !484
  %arg_vals86 = load i64, ptr %arg_vals, align 8, !dbg !484
  %ti87 = load i64, ptr %ti, align 8, !dbg !484
  %idx88 = call i64 @List.__index(i64 %arg_vals86, i64 %ti87), !dbg !484
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !484
  %fget91 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr90), !dbg !484
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !484
  %fget94 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr93), !dbg !484
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !484
  %fget97 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr96), !dbg !484
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !484
  %fget100 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr99), !dbg !484
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !484
  %fget103 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr102), !dbg !484
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !484
  %fget106 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr105), !dbg !484
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !484
  %fget109 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr108), !dbg !484
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !484
  %a.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !484
  %call112 = call i64 @codegen_target_ptr_bits(ptr %a.ptr111), !dbg !484
  %a.ptr113 = inttoptr i64 %call74 to ptr, !dbg !484
  %call114 = call i64 @i64_to_typed_arg(i64 %fget85, i64 %idx88, ptr %a.ptr113, i64 %fget91, i64 %fget94, i64 %fget97, i64 %fget100, i64 %fget103, i64 %fget106, i64 %fget109, i64 %call112), !dbg !484
  %call115 = call i64 @List.push(i64 %typed_args82, i64 %call114), !dbg !484
  br label %merge81, !dbg !484

else80:                                           ; preds = %else58
  %typed_args116 = load i64, ptr %typed_args, align 8, !dbg !484
  %arg_vals117 = load i64, ptr %arg_vals, align 8, !dbg !484
  %ti118 = load i64, ptr %ti, align 8, !dbg !484
  %idx119 = call i64 @List.__index(i64 %arg_vals117, i64 %ti118), !dbg !484
  %call120 = call i64 @List.push(i64 %typed_args116, i64 %idx119), !dbg !484
  br label %merge81, !dbg !484

merge81:                                          ; preds = %else80, %then79
  %ifval121 = phi i64 [ %call115, %then79 ], [ %call120, %else80 ], !dbg !484
  br label %merge59, !dbg !484

or.rhs:                                           ; preds = %for.end52
  %streq130 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !487
  br label %or.merge, !dbg !487

or.merge:                                         ; preds = %or.rhs, %for.end52
  %or = phi i64 [ 1, %for.end52 ], [ %streq130, %or.rhs ], !dbg !487
  %cond131 = trunc i64 %or to i1, !dbg !487
  br i1 %cond131, label %then132, label %else133, !dbg !487

then132:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !492
  br label %merge134, !dbg !492

else133:                                          ; preds = %or.merge
  br label %merge134, !dbg !492

merge134:                                         ; preds = %else133, %then132
  %ifval135 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), %then132 ], [ 0, %else133 ], !dbg !492
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !493
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !493
  %fget138 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr137), !dbg !493
  %fn_val139 = load i64, ptr %fn_val, align 8, !dbg !493
  %typed_args140 = load i64, ptr %typed_args, align 8, !dbg !493
  %call_name141 = load ptr, ptr %call_name, align 8, !dbg !493
  %v.i64142 = ptrtoint ptr %call_name141 to i64, !dbg !493
  %a.ptr143 = inttoptr i64 %v.i64142 to ptr, !dbg !493
  %call144 = call i64 @vela_build_call(i64 %fget138, i64 %call41, i64 %fn_val139, i64 %typed_args140, ptr %a.ptr143), !dbg !493
  %raw = alloca i64, align 8, !dbg !493
  store i64 %call144, ptr %raw, align 8, !dbg !493
    #dbg_declare(ptr %raw, !456, !DIExpression(), !494)
  %streq145 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !493
  %or.l146 = trunc i64 %streq145 to i1, !dbg !493
  br i1 %or.l146, label %or.merge148, label %or.rhs147, !dbg !493

or.rhs147:                                        ; preds = %merge134
  %streq149 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !493
  br label %or.merge148, !dbg !493

or.merge148:                                      ; preds = %or.rhs147, %merge134
  %or150 = phi i64 [ 1, %merge134 ], [ %streq149, %or.rhs147 ], !dbg !493
  %cond151 = trunc i64 %or150 to i1, !dbg !493
  br i1 %cond151, label %then152, label %else153, !dbg !493

then152:                                          ; preds = %or.merge148
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !495
  %a.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !495
  %call157 = call i64 @codegen_target_ty_size(ptr %a.ptr156), !dbg !495
  %call158 = call i64 @LLVMConstInt(i64 %call157, i64 0, i64 0), !dbg !495
  ret i64 %call158, !dbg !495

else153:                                          ; preds = %or.merge148
  br label %merge154, !dbg !495

merge154:                                         ; preds = %else153
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !483
  %xm.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !483
  %fget161 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr160), !dbg !483
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !483
  %a.ptr163 = inttoptr i64 %ctx162 to ptr, !dbg !483
  %call164 = call i64 @codegen_target_ty_size(ptr %a.ptr163), !dbg !483
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !483
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !483
  %fget167 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr166), !dbg !483
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !483
  %a.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !483
  %call170 = call i64 @codegen_target_ptr_bits(ptr %a.ptr169), !dbg !483
  %a.ptr171 = inttoptr i64 %call128 to ptr, !dbg !483
  %call172 = call i64 @typed_result_to_i64(i64 %fget161, i64 %call144, ptr %a.ptr171, i64 %call164, i64 %fget167, i64 %call170), !dbg !483
  ret i64 %call172, !dbg !483

then177:                                          ; preds = %merge47
  %fn_val180 = load i64, ptr %fn_val, align 8, !dbg !496
  %call181 = call i64 @LLVMGlobalGetValueType(i64 %fn_val180), !dbg !496
  %actual_fn_ty = alloca i64, align 8, !dbg !496
  store i64 %call181, ptr %actual_fn_ty, align 8, !dbg !496
    #dbg_declare(ptr %actual_fn_ty, !457, !DIExpression(), !497)
  %ne182 = icmp ne i64 %call181, 0, !dbg !496
  %ne.i64183 = zext i1 %ne182 to i64, !dbg !496
  %cond184 = trunc i64 %ne.i64183 to i1, !dbg !496
  br i1 %cond184, label %then185, label %else186, !dbg !496

else178:                                          ; preds = %merge47
  br label %merge179, !dbg !476

merge179:                                         ; preds = %else178, %merge187
  %ifval194 = phi i64 [ 0, %merge187 ], [ 0, %else178 ], !dbg !476
  br label %merge37, !dbg !476

then185:                                          ; preds = %then177
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !476
  %fn_val189 = load i64, ptr %fn_val, align 8, !dbg !476
  %arg_vals190 = load i64, ptr %arg_vals, align 8, !dbg !476
  %a.ptr191 = inttoptr i64 %ctx188 to ptr, !dbg !476
  %a.ptr192 = inttoptr i64 %arg_vals190 to ptr, !dbg !476
  %call193 = call i64 @call_with_actual_fn_type(ptr %a.ptr191, i64 %fn_val189, i64 %call181, ptr %a.ptr192, i64 %add), !dbg !476
  ret i64 %call193, !dbg !476

else186:                                          ; preds = %then177
  br label %merge187, !dbg !476

merge187:                                         ; preds = %else186
  br label %merge179, !dbg !476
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

define i64 @call_with_actual_fn_type(ptr %0, i64 %1, i64 %2, ptr %3, i64 %4) !dbg !396 {
entry:
  %ctx = alloca ptr, align 8, !dbg !359
  store ptr %0, ptr %ctx, align 8, !dbg !359
  %fn_val = alloca i64, align 8, !dbg !359
  store i64 %1, ptr %fn_val, align 8, !dbg !359
  %actual_fn_ty = alloca i64, align 8, !dbg !359
  store i64 %2, ptr %actual_fn_ty, align 8, !dbg !359
  %arg_vals = alloca ptr, align 8, !dbg !359
  store ptr %3, ptr %arg_vals, align 8, !dbg !359
  %total = alloca i64, align 8, !dbg !359
  store i64 %4, ptr %total, align 8, !dbg !359
  %typed_args = alloca i64, align 8, !dbg !498
  %call = call i64 @List.new(), !dbg !498
  store i64 %call, ptr %typed_args, align 8, !dbg !498
    #dbg_declare(ptr %typed_args, !398, !DIExpression(), !499)
  %total1 = load i64, ptr %total, align 8, !dbg !500
  %ti = alloca i64, align 8, !dbg !500
  store i64 0, ptr %ti, align 8, !dbg !500
  br label %for.cond, !dbg !500

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ti, align 8, !dbg !500
  %cmp = icmp slt i64 %i, %total1, !dbg !500
  br i1 %cmp, label %for.body, label %for.end, !dbg !500

for.body:                                         ; preds = %for.cond
  %actual_fn_ty2 = load i64, ptr %actual_fn_ty, align 8, !dbg !501
  %ti3 = load i64, ptr %ti, align 8, !dbg !501
  %call4 = call i64 @vela_fn_type_get_param_type(i64 %actual_fn_ty2, i64 %ti3), !dbg !501
  %param_ty = alloca i64, align 8, !dbg !501
  store i64 %call4, ptr %param_ty, align 8, !dbg !501
    #dbg_declare(ptr %param_ty, !399, !DIExpression(), !502)
  %eq = icmp eq i64 %call4, 0, !dbg !501
  %eq.i64 = zext i1 %eq to i64, !dbg !501
  %cond = trunc i64 %eq.i64 to i1, !dbg !501
  br i1 %cond, label %then, label %else, !dbg !501

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ti, align 8, !dbg !501
  %i.next = add i64 %i.cur, 1, !dbg !501
  store i64 %i.next, ptr %ti, align 8, !dbg !501
  br label %for.cond, !dbg !501

for.end:                                          ; preds = %for.cond
  %actual_fn_ty122 = load i64, ptr %actual_fn_ty, align 8, !dbg !503
  %call123 = call i64 @LLVMGetReturnType(i64 %actual_fn_ty122), !dbg !503
  %actual_ret_ty = alloca i64, align 8, !dbg !503
  store i64 %call123, ptr %actual_ret_ty, align 8, !dbg !503
    #dbg_declare(ptr %actual_ret_ty, !400, !DIExpression(), !504)
  %call_name = alloca ptr, align 8, !dbg !505
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !505
    #dbg_declare(ptr %call_name, !401, !DIExpression(), !506)
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !505
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !505
  %fget126 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr125), !dbg !505
  %eq127 = icmp eq i64 %call123, %fget126, !dbg !505
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !505
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !505
  br i1 %cond129, label %then130, label %else131, !dbg !505

then:                                             ; preds = %for.body
  %typed_args5 = load i64, ptr %typed_args, align 8, !dbg !501
  %arg_vals6 = load i64, ptr %arg_vals, align 8, !dbg !501
  %ti7 = load i64, ptr %ti, align 8, !dbg !501
  %idx = call i64 @List.__index(i64 %arg_vals6, i64 %ti7), !dbg !501
  %call8 = call i64 @List.push(i64 %typed_args5, i64 %idx), !dbg !501
  br label %merge, !dbg !501

else:                                             ; preds = %for.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr = inttoptr i64 %ctx9 to ptr, !dbg !501
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !501
  %eq10 = icmp eq i64 %call4, %fget, !dbg !501
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !501
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !501
  br i1 %cond12, label %then13, label %else14, !dbg !501

merge:                                            ; preds = %merge15, %then
  %ifval121 = phi i64 [ %call8, %then ], [ %ifval120, %merge15 ], !dbg !501
  br label %for.inc, !dbg !501

then13:                                           ; preds = %else
  %typed_args16 = load i64, ptr %typed_args, align 8, !dbg !501
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !501
  %fget19 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr18), !dbg !501
  %arg_vals20 = load i64, ptr %arg_vals, align 8, !dbg !501
  %ti21 = load i64, ptr %ti, align 8, !dbg !501
  %idx22 = call i64 @List.__index(i64 %arg_vals20, i64 %ti21), !dbg !501
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !501
  %fget25 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr24), !dbg !501
  %call26 = call i64 @LLVMBuildIntToPtr(i64 %fget19, i64 %idx22, i64 %fget25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !501
  %call27 = call i64 @List.push(i64 %typed_args16, i64 %call26), !dbg !501
  br label %merge15, !dbg !501

else14:                                           ; preds = %else
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !501
  %fget30 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr29), !dbg !501
  %eq31 = icmp eq i64 %call4, %fget30, !dbg !501
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !501
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !501
  br i1 %cond33, label %then34, label %else35, !dbg !501

merge15:                                          ; preds = %merge36, %then13
  %ifval120 = phi i64 [ %call27, %then13 ], [ %ifval119, %merge36 ], !dbg !501
  br label %merge, !dbg !501

then34:                                           ; preds = %else14
  %typed_args37 = load i64, ptr %typed_args, align 8, !dbg !501
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !501
  %fget40 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr39), !dbg !501
  %arg_vals41 = load i64, ptr %arg_vals, align 8, !dbg !501
  %ti42 = load i64, ptr %ti, align 8, !dbg !501
  %idx43 = call i64 @List.__index(i64 %arg_vals41, i64 %ti42), !dbg !501
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !501
  %fget46 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr45), !dbg !501
  %call47 = call i64 @LLVMBuildTrunc(i64 %fget40, i64 %idx43, i64 %fget46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !501
  %call48 = call i64 @List.push(i64 %typed_args37, i64 %call47), !dbg !501
  br label %merge36, !dbg !501

else35:                                           ; preds = %else14
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !501
  %fget51 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr50), !dbg !501
  %eq52 = icmp eq i64 %call4, %fget51, !dbg !501
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !501
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !501
  br i1 %cond54, label %then55, label %else56, !dbg !501

merge36:                                          ; preds = %merge57, %then34
  %ifval119 = phi i64 [ %call48, %then34 ], [ %ifval118, %merge57 ], !dbg !501
  br label %merge15, !dbg !501

then55:                                           ; preds = %else35
  %typed_args58 = load i64, ptr %typed_args, align 8, !dbg !501
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !501
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !501
  %arg_vals62 = load i64, ptr %arg_vals, align 8, !dbg !501
  %ti63 = load i64, ptr %ti, align 8, !dbg !501
  %idx64 = call i64 @List.__index(i64 %arg_vals62, i64 %ti63), !dbg !501
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !501
  %fget67 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr66), !dbg !501
  %call68 = call i64 @LLVMBuildTrunc(i64 %fget61, i64 %idx64, i64 %fget67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !501
  %call69 = call i64 @List.push(i64 %typed_args58, i64 %call68), !dbg !501
  br label %merge57, !dbg !501

else56:                                           ; preds = %else35
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !501
  %fget72 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr71), !dbg !501
  %eq73 = icmp eq i64 %call4, %fget72, !dbg !501
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !501
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !501
  br i1 %cond75, label %then76, label %else77, !dbg !501

merge57:                                          ; preds = %merge78, %then55
  %ifval118 = phi i64 [ %call69, %then55 ], [ %ifval117, %merge78 ], !dbg !501
  br label %merge36, !dbg !501

then76:                                           ; preds = %else56
  %typed_args79 = load i64, ptr %typed_args, align 8, !dbg !501
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !501
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !501
  %arg_vals83 = load i64, ptr %arg_vals, align 8, !dbg !501
  %ti84 = load i64, ptr %ti, align 8, !dbg !501
  %idx85 = call i64 @List.__index(i64 %arg_vals83, i64 %ti84), !dbg !501
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !501
  %fget88 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr87), !dbg !501
  %call89 = call i64 @LLVMBuildTrunc(i64 %fget82, i64 %idx85, i64 %fget88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !501
  %call90 = call i64 @List.push(i64 %typed_args79, i64 %call89), !dbg !501
  br label %merge78, !dbg !501

else77:                                           ; preds = %else56
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !501
  %fget93 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr92), !dbg !501
  %eq94 = icmp eq i64 %call4, %fget93, !dbg !501
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !501
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !501
  br i1 %cond96, label %then97, label %else98, !dbg !501

merge78:                                          ; preds = %merge99, %then76
  %ifval117 = phi i64 [ %call90, %then76 ], [ %ifval, %merge99 ], !dbg !501
  br label %merge57, !dbg !501

then97:                                           ; preds = %else77
  %typed_args100 = load i64, ptr %typed_args, align 8, !dbg !501
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !501
  %fget103 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr102), !dbg !501
  %arg_vals104 = load i64, ptr %arg_vals, align 8, !dbg !501
  %ti105 = load i64, ptr %ti, align 8, !dbg !501
  %idx106 = call i64 @List.__index(i64 %arg_vals104, i64 %ti105), !dbg !501
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !501
  %fget109 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr108), !dbg !501
  %call110 = call i64 @LLVMBuildTrunc(i64 %fget103, i64 %idx106, i64 %fget109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !501
  %call111 = call i64 @List.push(i64 %typed_args100, i64 %call110), !dbg !501
  br label %merge99, !dbg !501

else98:                                           ; preds = %else77
  %typed_args112 = load i64, ptr %typed_args, align 8, !dbg !501
  %arg_vals113 = load i64, ptr %arg_vals, align 8, !dbg !501
  %ti114 = load i64, ptr %ti, align 8, !dbg !501
  %idx115 = call i64 @List.__index(i64 %arg_vals113, i64 %ti114), !dbg !501
  %call116 = call i64 @List.push(i64 %typed_args112, i64 %idx115), !dbg !501
  br label %merge99, !dbg !501

merge99:                                          ; preds = %else98, %then97
  %ifval = phi i64 [ %call111, %then97 ], [ %call116, %else98 ], !dbg !501
  br label %merge78, !dbg !501

then130:                                          ; preds = %for.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !507
  br label %merge132, !dbg !507

else131:                                          ; preds = %for.end
  br label %merge132, !dbg !507

merge132:                                         ; preds = %else131, %then130
  %ifval133 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), %then130 ], [ 0, %else131 ], !dbg !507
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !508
  %xm.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !508
  %fget136 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr135), !dbg !508
  %actual_fn_ty137 = load i64, ptr %actual_fn_ty, align 8, !dbg !508
  %fn_val138 = load i64, ptr %fn_val, align 8, !dbg !508
  %typed_args139 = load i64, ptr %typed_args, align 8, !dbg !508
  %call_name140 = load ptr, ptr %call_name, align 8, !dbg !508
  %v.i64 = ptrtoint ptr %call_name140 to i64, !dbg !508
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !508
  %call141 = call i64 @vela_build_call(i64 %fget136, i64 %actual_fn_ty137, i64 %fn_val138, i64 %typed_args139, ptr %a.ptr), !dbg !508
  %raw = alloca i64, align 8, !dbg !508
  store i64 %call141, ptr %raw, align 8, !dbg !508
    #dbg_declare(ptr %raw, !402, !DIExpression(), !509)
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !508
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !508
  %fget144 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr143), !dbg !508
  %eq145 = icmp eq i64 %call123, %fget144, !dbg !508
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !508
  %cond147 = trunc i64 %eq.i64146 to i1, !dbg !508
  br i1 %cond147, label %then148, label %else149, !dbg !508

then148:                                          ; preds = %merge132
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !510
  %a.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !510
  %call153 = call i64 @codegen_target_ty_size(ptr %a.ptr152), !dbg !510
  %call154 = call i64 @LLVMConstInt(i64 %call153, i64 0, i64 0), !dbg !510
  ret i64 %call154, !dbg !510

else149:                                          ; preds = %merge132
  br label %merge150, !dbg !510

merge150:                                         ; preds = %else149
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !510
  %xm.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !510
  %fget157 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr156), !dbg !510
  %eq158 = icmp eq i64 %call123, %fget157, !dbg !510
  %eq.i64159 = zext i1 %eq158 to i64, !dbg !510
  %cond160 = trunc i64 %eq.i64159 to i1, !dbg !510
  br i1 %cond160, label %then161, label %else162, !dbg !510

then161:                                          ; preds = %merge150
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !511
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !511
  %fget166 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr165), !dbg !511
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !511
  %a.ptr168 = inttoptr i64 %ctx167 to ptr, !dbg !511
  %call169 = call i64 @codegen_target_ty_size(ptr %a.ptr168), !dbg !511
  %call170 = call i64 @LLVMBuildPtrToInt(i64 %fget166, i64 %call141, i64 %call169, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !511
  ret i64 %call170, !dbg !511

else162:                                          ; preds = %merge150
  br label %merge163, !dbg !511

merge163:                                         ; preds = %else162
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !511
  %xm.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !511
  %fget173 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr172), !dbg !511
  %eq174 = icmp eq i64 %call123, %fget173, !dbg !511
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !511
  %cond176 = trunc i64 %eq.i64175 to i1, !dbg !511
  br i1 %cond176, label %then177, label %else178, !dbg !511

then177:                                          ; preds = %merge163
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !512
  %fget182 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr181), !dbg !512
  %ctx183 = load i64, ptr %ctx, align 8, !dbg !512
  %a.ptr184 = inttoptr i64 %ctx183 to ptr, !dbg !512
  %call185 = call i64 @codegen_target_ty_size(ptr %a.ptr184), !dbg !512
  %call186 = call i64 @LLVMBuildZExt(i64 %fget182, i64 %call141, i64 %call185, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !512
  ret i64 %call186, !dbg !512

else178:                                          ; preds = %merge163
  br label %merge179, !dbg !512

merge179:                                         ; preds = %else178
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !512
  %fget189 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr188), !dbg !512
  %eq190 = icmp eq i64 %call123, %fget189, !dbg !512
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !512
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !512
  br i1 %cond192, label %then193, label %else194, !dbg !512

then193:                                          ; preds = %merge179
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !513
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !513
  %fget198 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr197), !dbg !513
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !513
  %a.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !513
  %call201 = call i64 @codegen_target_ty_size(ptr %a.ptr200), !dbg !513
  %call202 = call i64 @LLVMBuildBitCast(i64 %fget198, i64 %call141, i64 %call201, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !513
  ret i64 %call202, !dbg !513

else194:                                          ; preds = %merge179
  br label %merge195, !dbg !513

merge195:                                         ; preds = %else194
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !513
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !513
  %fget205 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr204), !dbg !513
  %eq206 = icmp eq i64 %call123, %fget205, !dbg !513
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !513
  %or.l = trunc i64 %eq.i64207 to i1, !dbg !513
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !513

or.rhs:                                           ; preds = %merge195
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !513
  %xm.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !513
  %fget210 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr209), !dbg !513
  %eq211 = icmp eq i64 %call123, %fget210, !dbg !513
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !513
  br label %or.merge, !dbg !513

or.merge:                                         ; preds = %or.rhs, %merge195
  %or = phi i64 [ 1, %merge195 ], [ %eq.i64212, %or.rhs ], !dbg !513
  %or.l213 = trunc i64 %or to i1, !dbg !513
  br i1 %or.l213, label %or.merge215, label %or.rhs214, !dbg !513

or.rhs214:                                        ; preds = %or.merge
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !513
  %xm.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !513
  %fget218 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr217), !dbg !513
  %eq219 = icmp eq i64 %call123, %fget218, !dbg !513
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !513
  br label %or.merge215, !dbg !513

or.merge215:                                      ; preds = %or.rhs214, %or.merge
  %or221 = phi i64 [ 1, %or.merge ], [ %eq.i64220, %or.rhs214 ], !dbg !513
  %cond222 = trunc i64 %or221 to i1, !dbg !513
  br i1 %cond222, label %then223, label %else224, !dbg !513

then223:                                          ; preds = %or.merge215
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !514
  %xm.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !514
  %fget228 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr227), !dbg !514
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !514
  %a.ptr230 = inttoptr i64 %ctx229 to ptr, !dbg !514
  %call231 = call i64 @codegen_target_ty_size(ptr %a.ptr230), !dbg !514
  %call232 = call i64 @LLVMBuildZExt(i64 %fget228, i64 %call141, i64 %call231, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !514
  ret i64 %call232, !dbg !514

else224:                                          ; preds = %or.merge215
  br label %merge225, !dbg !514

merge225:                                         ; preds = %else224
  ret i64 %call141, !dbg !395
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
!6 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 122, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "rewritten", scope: !2, file: !1, line: 144, type: !7)
!9 = !DILocalVariable(name: "fe_field", scope: !2, file: !1, line: 151, type: !7)
!10 = !DILocalVariable(name: "id_name", scope: !2, file: !1, line: 154, type: !7)
!11 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 155, type: !7)
!12 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 158, type: !7)
!13 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 159, type: !7)
!14 = !DILocalVariable(name: "ctor_name", scope: !2, file: !1, line: 163, type: !7)
!15 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 164, type: !7)
!16 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 166, type: !7)
!17 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 167, type: !7)
!18 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 168, type: !7)
!19 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 171, type: !7)
!20 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 172, type: !7)
!21 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 174, type: !7)
!22 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 176, type: !7)
!23 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 177, type: !7)
!24 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 185, type: !7)
!25 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 186, type: !7)
!26 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 187, type: !7)
!27 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 188, type: !7)
!28 = !DILocalVariable(name: "qualified", scope: !2, file: !1, line: 193, type: !7)
!29 = !DILocalVariable(name: "qfn", scope: !2, file: !1, line: 194, type: !7)
!30 = !DILocalVariable(name: "q_params", scope: !2, file: !1, line: 201, type: !7)
!31 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 202, type: !7)
!32 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 204, type: !7)
!33 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 215, type: !7)
!34 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 216, type: !7)
!35 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 218, type: !7)
!36 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 220, type: !7)
!37 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 221, type: !7)
!38 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 225, type: !7)
!39 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 226, type: !7)
!40 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 227, type: !7)
!41 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 228, type: !7)
!42 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 229, type: !7)
!43 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 230, type: !7)
!44 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 236, type: !7)
!45 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 238, type: !7)
!46 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 239, type: !7)
!47 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 241, type: !7)
!48 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 243, type: !7)
!49 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 244, type: !7)
!50 = !DILocalVariable(name: "sfn", scope: !2, file: !1, line: 253, type: !7)
!51 = !DILocalVariable(name: "sym_type", scope: !2, file: !1, line: 258, type: !7)
!52 = !DILocalVariable(name: "smfn", scope: !2, file: !1, line: 262, type: !7)
!53 = !DILocalVariable(name: "method_name", scope: !2, file: !1, line: 265, type: !7)
!54 = !DILocalVariable(name: "mfn", scope: !2, file: !1, line: 266, type: !7)
!55 = !DILocalVariable(name: "amfn", scope: !2, file: !1, line: 271, type: !7)
!56 = !DILocalVariable(name: "id_first", scope: !2, file: !1, line: 278, type: !7)
!57 = !DILocalVariable(name: "guessed", scope: !2, file: !1, line: 280, type: !7)
!58 = !DILocalVariable(name: "g_method", scope: !2, file: !1, line: 282, type: !7)
!59 = !DILocalVariable(name: "gmfn", scope: !2, file: !1, line: 283, type: !7)
!60 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 291, type: !7)
!61 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 293, type: !7)
!62 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 300, type: !7)
!63 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 301, type: !7)
!64 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 302, type: !7)
!65 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 304, type: !7)
!66 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 306, type: !7)
!67 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 307, type: !7)
!68 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 310, type: !7)
!69 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 311, type: !7)
!70 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 312, type: !7)
!71 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 313, type: !7)
!72 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 314, type: !7)
!73 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 315, type: !7)
!74 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 316, type: !7)
!75 = !DILocalVariable(name: "aqfn", scope: !2, file: !1, line: 322, type: !7)
!76 = !DILocalVariable(name: "chain_recv", scope: !2, file: !1, line: 328, type: !7)
!77 = !DILocalVariable(name: "str_fn", scope: !2, file: !1, line: 331, type: !7)
!78 = !DILocalVariable(name: "chain_type", scope: !2, file: !1, line: 335, type: !7)
!79 = !DILocalVariable(name: "cstr_fn", scope: !2, file: !1, line: 338, type: !7)
!80 = !DILocalVariable(name: "ct_method", scope: !2, file: !1, line: 341, type: !7)
!81 = !DILocalVariable(name: "ct_fn", scope: !2, file: !1, line: 342, type: !7)
!82 = !DILocalVariable(name: "chain_guess", scope: !2, file: !1, line: 346, type: !7)
!83 = !DILocalVariable(name: "chain_method", scope: !2, file: !1, line: 348, type: !7)
!84 = !DILocalVariable(name: "chain_mfn", scope: !2, file: !1, line: 349, type: !7)
!85 = !DILocalVariable(name: "chain_fn", scope: !2, file: !1, line: 353, type: !7)
!86 = !DILocalVariable(name: "callee", scope: !2, file: !1, line: 362, type: !7)
!87 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 367, type: !7)
!88 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 378, type: !7)
!89 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 379, type: !7)
!90 = !DILocalVariable(name: "arg_vals", scope: !2, file: !1, line: 380, type: !7)
!91 = !DILocalVariable(name: "arg_val", scope: !2, file: !1, line: 382, type: !7)
!92 = !DILocalVariable(name: "callee_name", scope: !2, file: !1, line: 389, type: !7)
!93 = !DILocalVariable(name: "typed_fn_ty", scope: !2, file: !1, line: 397, type: !7)
!94 = !DILocalVariable(name: "typed_args", scope: !2, file: !1, line: 400, type: !7)
!95 = !DILocalVariable(name: "pkey", scope: !2, file: !1, line: 406, type: !7)
!96 = !DILocalVariable(name: "ptype", scope: !2, file: !1, line: 407, type: !7)
!97 = !DILocalVariable(name: "ret_type", scope: !2, file: !1, line: 415, type: !7)
!98 = !DILocalVariable(name: "call_name", scope: !2, file: !1, line: 416, type: !7)
!99 = !DILocalVariable(name: "raw", scope: !2, file: !1, line: 420, type: !7)
!100 = !DILocalVariable(name: "actual_fn_ty", scope: !2, file: !1, line: 429, type: !7)
!101 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 437, type: !7)
!102 = !DILocation(line: 135, column: 17, scope: !2)
!103 = !DILocation(line: 122, column: 13, scope: !2)
!104 = !DILocation(line: 122, scope: !2)
!105 = !DILocation(line: 124, column: 17, scope: !2)
!106 = !DILocation(line: 128, column: 17, scope: !2)
!107 = !DILocation(line: 131, column: 17, scope: !2)
!108 = !DILocation(line: 144, column: 9, scope: !2)
!109 = !DILocation(line: 144, scope: !2)
!110 = !DILocation(line: 145, column: 35, scope: !2)
!111 = !DILocation(line: 354, column: 21, scope: !2)
!112 = !DILocation(line: 362, column: 5, scope: !2)
!113 = !DILocation(line: 362, scope: !2)
!114 = !DILocation(line: 151, column: 13, scope: !2)
!115 = !DILocation(line: 151, scope: !2)
!116 = !DILocation(line: 154, column: 21, scope: !2)
!117 = !DILocation(line: 154, scope: !2)
!118 = !DILocation(line: 155, column: 21, scope: !2)
!119 = !DILocation(line: 155, scope: !2)
!120 = !DILocation(line: 323, column: 21, scope: !2)
!121 = !DILocation(line: 158, column: 25, scope: !2)
!122 = !DILocation(line: 158, scope: !2)
!123 = !DILocation(line: 159, column: 25, scope: !2)
!124 = !DILocation(line: 159, scope: !2)
!125 = !DILocation(line: 189, column: 25, scope: !2)
!126 = !DILocation(line: 193, column: 21, scope: !2)
!127 = !DILocation(line: 193, scope: !2)
!128 = !DILocation(line: 194, column: 21, scope: !2)
!129 = !DILocation(line: 194, scope: !2)
!130 = !DILocation(line: 163, column: 29, scope: !2)
!131 = !DILocation(line: 163, scope: !2)
!132 = !DILocation(line: 164, column: 29, scope: !2)
!133 = !DILocation(line: 164, scope: !2)
!134 = !DILocation(line: 178, column: 29, scope: !2)
!135 = !DILocation(line: 166, column: 33, scope: !2)
!136 = !DILocation(line: 166, scope: !2)
!137 = !DILocation(line: 167, column: 33, scope: !2)
!138 = !DILocation(line: 167, scope: !2)
!139 = !DILocation(line: 168, column: 33, scope: !2)
!140 = !DILocation(line: 168, scope: !2)
!141 = !DILocation(line: 169, column: 33, scope: !2)
!142 = !DILocation(line: 171, column: 29, scope: !2)
!143 = !DILocation(line: 171, scope: !2)
!144 = !DILocation(line: 172, column: 29, scope: !2)
!145 = !DILocation(line: 172, scope: !2)
!146 = !DILocation(line: 174, column: 29, scope: !2)
!147 = !DILocation(line: 174, scope: !2)
!148 = !DILocation(line: 176, column: 29, scope: !2)
!149 = !DILocation(line: 176, scope: !2)
!150 = !DILocation(line: 177, column: 29, scope: !2)
!151 = !DILocation(line: 177, scope: !2)
!152 = !DILocation(line: 182, column: 29, scope: !2)
!153 = !DILocation(line: 185, column: 25, scope: !2)
!154 = !DILocation(line: 185, scope: !2)
!155 = !DILocation(line: 186, column: 25, scope: !2)
!156 = !DILocation(line: 186, scope: !2)
!157 = !DILocation(line: 187, column: 25, scope: !2)
!158 = !DILocation(line: 187, scope: !2)
!159 = !DILocation(line: 188, column: 25, scope: !2)
!160 = !DILocation(line: 188, scope: !2)
!161 = !DILocation(line: 201, column: 25, scope: !2)
!162 = !DILocation(line: 201, scope: !2)
!163 = !DILocation(line: 202, column: 25, scope: !2)
!164 = !DILocation(line: 202, scope: !2)
!165 = !DILocation(line: 248, column: 25, scope: !2)
!166 = !DILocation(line: 204, column: 29, scope: !2)
!167 = !DILocation(line: 204, scope: !2)
!168 = !DILocation(line: 231, column: 33, scope: !2)
!169 = !DILocation(line: 215, column: 37, scope: !2)
!170 = !DILocation(line: 215, scope: !2)
!171 = !DILocation(line: 216, column: 37, scope: !2)
!172 = !DILocation(line: 216, scope: !2)
!173 = !DILocation(line: 218, column: 37, scope: !2)
!174 = !DILocation(line: 218, scope: !2)
!175 = !DILocation(line: 220, column: 37, scope: !2)
!176 = !DILocation(line: 220, scope: !2)
!177 = !DILocation(line: 221, column: 37, scope: !2)
!178 = !DILocation(line: 221, scope: !2)
!179 = !DILocation(line: 222, column: 37, scope: !2)
!180 = !DILocation(line: 225, column: 33, scope: !2)
!181 = !DILocation(line: 225, scope: !2)
!182 = !DILocation(line: 226, column: 33, scope: !2)
!183 = !DILocation(line: 226, scope: !2)
!184 = !DILocation(line: 227, column: 33, scope: !2)
!185 = !DILocation(line: 227, scope: !2)
!186 = !DILocation(line: 228, column: 33, scope: !2)
!187 = !DILocation(line: 228, scope: !2)
!188 = !DILocation(line: 229, column: 33, scope: !2)
!189 = !DILocation(line: 229, scope: !2)
!190 = !DILocation(line: 230, column: 33, scope: !2)
!191 = !DILocation(line: 230, scope: !2)
!192 = !DILocation(line: 236, column: 29, scope: !2)
!193 = !DILocation(line: 236, scope: !2)
!194 = !DILocation(line: 245, column: 33, scope: !2)
!195 = !DILocation(line: 238, column: 33, scope: !2)
!196 = !DILocation(line: 238, scope: !2)
!197 = !DILocation(line: 239, column: 33, scope: !2)
!198 = !DILocation(line: 239, scope: !2)
!199 = !DILocation(line: 241, column: 33, scope: !2)
!200 = !DILocation(line: 241, scope: !2)
!201 = !DILocation(line: 243, column: 33, scope: !2)
!202 = !DILocation(line: 243, scope: !2)
!203 = !DILocation(line: 244, column: 33, scope: !2)
!204 = !DILocation(line: 244, scope: !2)
!205 = !DILocation(line: 253, column: 25, scope: !2)
!206 = !DILocation(line: 253, scope: !2)
!207 = !DILocation(line: 254, column: 25, scope: !2)
!208 = !DILocation(line: 258, column: 21, scope: !2)
!209 = !DILocation(line: 258, scope: !2)
!210 = !DILocation(line: 272, column: 25, scope: !2)
!211 = !DILocation(line: 278, column: 21, scope: !2)
!212 = !DILocation(line: 278, scope: !2)
!213 = !DILocation(line: 262, column: 29, scope: !2)
!214 = !DILocation(line: 262, scope: !2)
!215 = !DILocation(line: 263, column: 29, scope: !2)
!216 = !DILocation(line: 265, column: 25, scope: !2)
!217 = !DILocation(line: 265, scope: !2)
!218 = !DILocation(line: 266, column: 25, scope: !2)
!219 = !DILocation(line: 266, scope: !2)
!220 = !DILocation(line: 268, column: 29, scope: !2)
!221 = !DILocation(line: 271, column: 25, scope: !2)
!222 = !DILocation(line: 271, scope: !2)
!223 = !DILocation(line: 280, column: 25, scope: !2)
!224 = !DILocation(line: 280, scope: !2)
!225 = !DILocation(line: 284, column: 29, scope: !2)
!226 = !DILocation(line: 291, column: 21, scope: !2)
!227 = !DILocation(line: 291, scope: !2)
!228 = !DILocation(line: 282, column: 29, scope: !2)
!229 = !DILocation(line: 282, scope: !2)
!230 = !DILocation(line: 283, column: 29, scope: !2)
!231 = !DILocation(line: 283, scope: !2)
!232 = !DILocation(line: 293, column: 25, scope: !2)
!233 = !DILocation(line: 293, scope: !2)
!234 = !DILocation(line: 317, column: 29, scope: !2)
!235 = !DILocation(line: 322, column: 21, scope: !2)
!236 = !DILocation(line: 322, scope: !2)
!237 = !DILocation(line: 300, column: 33, scope: !2)
!238 = !DILocation(line: 300, scope: !2)
!239 = !DILocation(line: 301, column: 33, scope: !2)
!240 = !DILocation(line: 301, scope: !2)
!241 = !DILocation(line: 302, column: 33, scope: !2)
!242 = !DILocation(line: 302, scope: !2)
!243 = !DILocation(line: 304, column: 33, scope: !2)
!244 = !DILocation(line: 304, scope: !2)
!245 = !DILocation(line: 306, column: 33, scope: !2)
!246 = !DILocation(line: 306, scope: !2)
!247 = !DILocation(line: 307, column: 33, scope: !2)
!248 = !DILocation(line: 307, scope: !2)
!249 = !DILocation(line: 308, column: 33, scope: !2)
!250 = !DILocation(line: 310, column: 29, scope: !2)
!251 = !DILocation(line: 310, scope: !2)
!252 = !DILocation(line: 311, column: 29, scope: !2)
!253 = !DILocation(line: 311, scope: !2)
!254 = !DILocation(line: 312, column: 29, scope: !2)
!255 = !DILocation(line: 312, scope: !2)
!256 = !DILocation(line: 313, column: 29, scope: !2)
!257 = !DILocation(line: 313, scope: !2)
!258 = !DILocation(line: 314, column: 29, scope: !2)
!259 = !DILocation(line: 314, scope: !2)
!260 = !DILocation(line: 315, column: 29, scope: !2)
!261 = !DILocation(line: 315, scope: !2)
!262 = !DILocation(line: 316, column: 29, scope: !2)
!263 = !DILocation(line: 316, scope: !2)
!264 = !DILocation(line: 328, column: 21, scope: !2)
!265 = !DILocation(line: 328, scope: !2)
!266 = !DILocation(line: 331, column: 25, scope: !2)
!267 = !DILocation(line: 331, scope: !2)
!268 = !DILocation(line: 332, column: 25, scope: !2)
!269 = !DILocation(line: 335, column: 21, scope: !2)
!270 = !DILocation(line: 335, scope: !2)
!271 = !DILocation(line: 343, column: 25, scope: !2)
!272 = !DILocation(line: 346, column: 21, scope: !2)
!273 = !DILocation(line: 346, scope: !2)
!274 = !DILocation(line: 338, column: 29, scope: !2)
!275 = !DILocation(line: 338, scope: !2)
!276 = !DILocation(line: 339, column: 29, scope: !2)
!277 = !DILocation(line: 341, column: 25, scope: !2)
!278 = !DILocation(line: 341, scope: !2)
!279 = !DILocation(line: 342, column: 25, scope: !2)
!280 = !DILocation(line: 342, scope: !2)
!281 = !DILocation(line: 348, column: 25, scope: !2)
!282 = !DILocation(line: 348, scope: !2)
!283 = !DILocation(line: 349, column: 25, scope: !2)
!284 = !DILocation(line: 349, scope: !2)
!285 = !DILocation(line: 350, column: 25, scope: !2)
!286 = !DILocation(line: 353, column: 21, scope: !2)
!287 = !DILocation(line: 353, scope: !2)
!288 = !DILocation(line: 372, column: 17, scope: !2)
!289 = !DILocation(line: 378, column: 5, scope: !2)
!290 = !DILocation(line: 378, scope: !2)
!291 = !DILocation(line: 379, column: 5, scope: !2)
!292 = !DILocation(line: 379, scope: !2)
!293 = !DILocation(line: 380, column: 5, scope: !2)
!294 = !DILocation(line: 380, scope: !2)
!295 = !DILocation(line: 381, column: 5, scope: !2)
!296 = !DILocation(line: 367, column: 17, scope: !2)
!297 = !DILocation(line: 367, scope: !2)
!298 = !DILocation(line: 368, column: 24, scope: !2)
!299 = !DILocation(line: 382, column: 9, scope: !2)
!300 = !DILocation(line: 382, scope: !2)
!301 = !DILocation(line: 383, column: 35, scope: !2)
!302 = !DILocation(line: 389, column: 9, scope: !2)
!303 = !DILocation(line: 389, scope: !2)
!304 = !DILocation(line: 431, column: 17, scope: !2)
!305 = !DILocation(line: 437, column: 5, scope: !2)
!306 = !DILocation(line: 437, scope: !2)
!307 = !DILocation(line: 440, column: 5, scope: !2)
!308 = !DILocation(line: 392, column: 29, scope: !2)
!309 = !DILocation(line: 397, column: 13, scope: !2)
!310 = !DILocation(line: 397, scope: !2)
!311 = !DILocation(line: 424, column: 17, scope: !2)
!312 = !DILocation(line: 400, column: 17, scope: !2)
!313 = !DILocation(line: 400, scope: !2)
!314 = !DILocation(line: 401, column: 17, scope: !2)
!315 = !DILocation(line: 407, column: 25, scope: !2)
!316 = !DILocation(line: 415, column: 17, scope: !2)
!317 = !DILocation(line: 415, scope: !2)
!318 = !DILocation(line: 416, column: 17, scope: !2)
!319 = !DILocation(line: 416, scope: !2)
!320 = !DILocation(line: 406, column: 25, scope: !2)
!321 = !DILocation(line: 406, scope: !2)
!322 = !DILocation(line: 407, scope: !2)
!323 = !DILocation(line: 418, column: 31, scope: !2)
!324 = !DILocation(line: 420, column: 17, scope: !2)
!325 = !DILocation(line: 420, scope: !2)
!326 = !DILocation(line: 422, column: 21, scope: !2)
!327 = !DILocation(line: 429, column: 13, scope: !2)
!328 = !DILocation(line: 429, scope: !2)
!329 = distinct !DISubprogram(name: "codegen_call_with_fn", linkageName: "codegen_call_with_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !330)
!330 = !{!331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343}
!331 = !DILocalVariable(name: "args", scope: !329, file: !1, line: 445, type: !7)
!332 = !DILocalVariable(name: "arg_count", scope: !329, file: !1, line: 446, type: !7)
!333 = !DILocalVariable(name: "arg_vals", scope: !329, file: !1, line: 447, type: !7)
!334 = !DILocalVariable(name: "arg_val", scope: !329, file: !1, line: 449, type: !7)
!335 = !DILocalVariable(name: "typed_fn_ty", scope: !329, file: !1, line: 455, type: !7)
!336 = !DILocalVariable(name: "typed_args", scope: !329, file: !1, line: 457, type: !7)
!337 = !DILocalVariable(name: "pkey", scope: !329, file: !1, line: 463, type: !7)
!338 = !DILocalVariable(name: "ptype", scope: !329, file: !1, line: 464, type: !7)
!339 = !DILocalVariable(name: "ret_type", scope: !329, file: !1, line: 472, type: !7)
!340 = !DILocalVariable(name: "call_name", scope: !329, file: !1, line: 473, type: !7)
!341 = !DILocalVariable(name: "raw", scope: !329, file: !1, line: 477, type: !7)
!342 = !DILocalVariable(name: "actual_fn_ty", scope: !329, file: !1, line: 485, type: !7)
!343 = !DILocalVariable(name: "fn_ty", scope: !329, file: !1, line: 491, type: !7)
!344 = !DILocation(line: 445, column: 5, scope: !329)
!345 = !DILocation(line: 445, scope: !329)
!346 = !DILocation(line: 446, column: 5, scope: !329)
!347 = !DILocation(line: 446, scope: !329)
!348 = !DILocation(line: 447, column: 5, scope: !329)
!349 = !DILocation(line: 447, scope: !329)
!350 = !DILocation(line: 448, column: 5, scope: !329)
!351 = !DILocation(line: 449, column: 9, scope: !329)
!352 = !DILocation(line: 449, scope: !329)
!353 = !DILocation(line: 450, column: 35, scope: !329)
!354 = !DILocation(line: 455, column: 9, scope: !329)
!355 = !DILocation(line: 455, scope: !329)
!356 = !DILocation(line: 487, column: 17, scope: !329)
!357 = !DILocation(line: 491, column: 5, scope: !329)
!358 = !DILocation(line: 491, scope: !329)
!359 = !DILocation(line: 492, column: 5, scope: !329)
!360 = !DILocation(line: 457, column: 13, scope: !329)
!361 = !DILocation(line: 457, scope: !329)
!362 = !DILocation(line: 458, column: 13, scope: !329)
!363 = !DILocation(line: 481, column: 13, scope: !329)
!364 = !DILocation(line: 464, column: 21, scope: !329)
!365 = !DILocation(line: 472, column: 13, scope: !329)
!366 = !DILocation(line: 472, scope: !329)
!367 = !DILocation(line: 473, column: 13, scope: !329)
!368 = !DILocation(line: 473, scope: !329)
!369 = !DILocation(line: 463, column: 21, scope: !329)
!370 = !DILocation(line: 463, scope: !329)
!371 = !DILocation(line: 464, scope: !329)
!372 = !DILocation(line: 475, column: 27, scope: !329)
!373 = !DILocation(line: 477, column: 13, scope: !329)
!374 = !DILocation(line: 477, scope: !329)
!375 = !DILocation(line: 479, column: 17, scope: !329)
!376 = !DILocation(line: 485, column: 13, scope: !329)
!377 = !DILocation(line: 485, scope: !329)
!378 = distinct !DISubprogram(name: "codegen_method_call", linkageName: "codegen_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !379)
!379 = !{!380, !381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394}
!380 = !DILocalVariable(name: "arg_vals", scope: !378, file: !1, line: 544, type: !7)
!381 = !DILocalVariable(name: "recv_val", scope: !378, file: !1, line: 546, type: !7)
!382 = !DILocalVariable(name: "args", scope: !378, file: !1, line: 550, type: !7)
!383 = !DILocalVariable(name: "arg_count", scope: !378, file: !1, line: 551, type: !7)
!384 = !DILocalVariable(name: "arg_val", scope: !378, file: !1, line: 553, type: !7)
!385 = !DILocalVariable(name: "total", scope: !378, file: !1, line: 557, type: !7)
!386 = !DILocalVariable(name: "typed_fn_ty", scope: !378, file: !1, line: 560, type: !7)
!387 = !DILocalVariable(name: "typed_args", scope: !378, file: !1, line: 562, type: !7)
!388 = !DILocalVariable(name: "pkey", scope: !378, file: !1, line: 567, type: !7)
!389 = !DILocalVariable(name: "ptype", scope: !378, file: !1, line: 568, type: !7)
!390 = !DILocalVariable(name: "ret_type", scope: !378, file: !1, line: 576, type: !7)
!391 = !DILocalVariable(name: "call_name", scope: !378, file: !1, line: 577, type: !7)
!392 = !DILocalVariable(name: "raw", scope: !378, file: !1, line: 581, type: !7)
!393 = !DILocalVariable(name: "actual_fn_ty", scope: !378, file: !1, line: 589, type: !7)
!394 = !DILocalVariable(name: "fn_ty", scope: !378, file: !1, line: 595, type: !7)
!395 = !DILocation(line: 539, column: 5, scope: !396)
!396 = distinct !DISubprogram(name: "call_with_actual_fn_type", linkageName: "call_with_actual_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !397)
!397 = !{!398, !399, !400, !401, !402}
!398 = !DILocalVariable(name: "typed_args", scope: !396, file: !1, line: 497, type: !7)
!399 = !DILocalVariable(name: "param_ty", scope: !396, file: !1, line: 499, type: !7)
!400 = !DILocalVariable(name: "actual_ret_ty", scope: !396, file: !1, line: 517, type: !7)
!401 = !DILocalVariable(name: "call_name", scope: !396, file: !1, line: 518, type: !7)
!402 = !DILocalVariable(name: "raw", scope: !396, file: !1, line: 522, type: !7)
!403 = !DILocation(line: 544, column: 5, scope: !378)
!404 = !DILocation(line: 544, scope: !378)
!405 = !DILocation(line: 546, column: 5, scope: !378)
!406 = !DILocation(line: 546, scope: !378)
!407 = !DILocation(line: 547, column: 33, scope: !378)
!408 = !DILocation(line: 550, column: 5, scope: !378)
!409 = !DILocation(line: 550, scope: !378)
!410 = !DILocation(line: 551, column: 5, scope: !378)
!411 = !DILocation(line: 551, scope: !378)
!412 = !DILocation(line: 552, column: 5, scope: !378)
!413 = !DILocation(line: 553, column: 9, scope: !378)
!414 = !DILocation(line: 553, scope: !378)
!415 = !DILocation(line: 554, column: 35, scope: !378)
!416 = !DILocation(line: 557, column: 5, scope: !378)
!417 = !DILocation(line: 557, scope: !378)
!418 = !DILocation(line: 560, column: 9, scope: !378)
!419 = !DILocation(line: 560, scope: !378)
!420 = !DILocation(line: 591, column: 17, scope: !378)
!421 = !DILocation(line: 595, column: 5, scope: !378)
!422 = !DILocation(line: 595, scope: !378)
!423 = !DILocation(line: 596, column: 5, scope: !378)
!424 = !DILocation(line: 562, column: 13, scope: !378)
!425 = !DILocation(line: 562, scope: !378)
!426 = !DILocation(line: 563, column: 13, scope: !378)
!427 = !DILocation(line: 585, column: 13, scope: !378)
!428 = !DILocation(line: 568, column: 21, scope: !378)
!429 = !DILocation(line: 576, column: 13, scope: !378)
!430 = !DILocation(line: 576, scope: !378)
!431 = !DILocation(line: 577, column: 13, scope: !378)
!432 = !DILocation(line: 577, scope: !378)
!433 = !DILocation(line: 567, column: 21, scope: !378)
!434 = !DILocation(line: 567, scope: !378)
!435 = !DILocation(line: 568, scope: !378)
!436 = !DILocation(line: 579, column: 27, scope: !378)
!437 = !DILocation(line: 581, column: 13, scope: !378)
!438 = !DILocation(line: 581, scope: !378)
!439 = !DILocation(line: 583, column: 17, scope: !378)
!440 = !DILocation(line: 589, column: 13, scope: !378)
!441 = !DILocation(line: 589, scope: !378)
!442 = distinct !DISubprogram(name: "codegen_method_call_expr", linkageName: "codegen_method_call_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !443)
!443 = !{!444, !445, !446, !447, !448, !449, !450, !451, !452, !453, !454, !455, !456, !457, !458}
!444 = !DILocalVariable(name: "arg_vals", scope: !442, file: !1, line: 601, type: !7)
!445 = !DILocalVariable(name: "recv_val", scope: !442, file: !1, line: 602, type: !7)
!446 = !DILocalVariable(name: "args", scope: !442, file: !1, line: 605, type: !7)
!447 = !DILocalVariable(name: "arg_count", scope: !442, file: !1, line: 606, type: !7)
!448 = !DILocalVariable(name: "arg_val", scope: !442, file: !1, line: 608, type: !7)
!449 = !DILocalVariable(name: "total", scope: !442, file: !1, line: 612, type: !7)
!450 = !DILocalVariable(name: "typed_fn_ty", scope: !442, file: !1, line: 615, type: !7)
!451 = !DILocalVariable(name: "typed_args", scope: !442, file: !1, line: 617, type: !7)
!452 = !DILocalVariable(name: "pkey", scope: !442, file: !1, line: 622, type: !7)
!453 = !DILocalVariable(name: "ptype", scope: !442, file: !1, line: 623, type: !7)
!454 = !DILocalVariable(name: "ret_type", scope: !442, file: !1, line: 631, type: !7)
!455 = !DILocalVariable(name: "call_name", scope: !442, file: !1, line: 632, type: !7)
!456 = !DILocalVariable(name: "raw", scope: !442, file: !1, line: 636, type: !7)
!457 = !DILocalVariable(name: "actual_fn_ty", scope: !442, file: !1, line: 644, type: !7)
!458 = !DILocalVariable(name: "fn_ty", scope: !442, file: !1, line: 650, type: !7)
!459 = !DILocation(line: 601, column: 5, scope: !442)
!460 = !DILocation(line: 601, scope: !442)
!461 = !DILocation(line: 602, column: 5, scope: !442)
!462 = !DILocation(line: 602, scope: !442)
!463 = !DILocation(line: 603, column: 33, scope: !442)
!464 = !DILocation(line: 605, column: 5, scope: !442)
!465 = !DILocation(line: 605, scope: !442)
!466 = !DILocation(line: 606, column: 5, scope: !442)
!467 = !DILocation(line: 606, scope: !442)
!468 = !DILocation(line: 607, column: 5, scope: !442)
!469 = !DILocation(line: 608, column: 9, scope: !442)
!470 = !DILocation(line: 608, scope: !442)
!471 = !DILocation(line: 609, column: 35, scope: !442)
!472 = !DILocation(line: 612, column: 5, scope: !442)
!473 = !DILocation(line: 612, scope: !442)
!474 = !DILocation(line: 615, column: 9, scope: !442)
!475 = !DILocation(line: 615, scope: !442)
!476 = !DILocation(line: 646, column: 17, scope: !442)
!477 = !DILocation(line: 650, column: 5, scope: !442)
!478 = !DILocation(line: 650, scope: !442)
!479 = !DILocation(line: 651, column: 5, scope: !442)
!480 = !DILocation(line: 617, column: 13, scope: !442)
!481 = !DILocation(line: 617, scope: !442)
!482 = !DILocation(line: 618, column: 13, scope: !442)
!483 = !DILocation(line: 640, column: 13, scope: !442)
!484 = !DILocation(line: 623, column: 21, scope: !442)
!485 = !DILocation(line: 631, column: 13, scope: !442)
!486 = !DILocation(line: 631, scope: !442)
!487 = !DILocation(line: 632, column: 13, scope: !442)
!488 = !DILocation(line: 632, scope: !442)
!489 = !DILocation(line: 622, column: 21, scope: !442)
!490 = !DILocation(line: 622, scope: !442)
!491 = !DILocation(line: 623, scope: !442)
!492 = !DILocation(line: 634, column: 27, scope: !442)
!493 = !DILocation(line: 636, column: 13, scope: !442)
!494 = !DILocation(line: 636, scope: !442)
!495 = !DILocation(line: 638, column: 17, scope: !442)
!496 = !DILocation(line: 644, column: 13, scope: !442)
!497 = !DILocation(line: 644, scope: !442)
!498 = !DILocation(line: 497, column: 5, scope: !396)
!499 = !DILocation(line: 497, scope: !396)
!500 = !DILocation(line: 498, column: 5, scope: !396)
!501 = !DILocation(line: 499, column: 9, scope: !396)
!502 = !DILocation(line: 499, scope: !396)
!503 = !DILocation(line: 517, column: 5, scope: !396)
!504 = !DILocation(line: 517, scope: !396)
!505 = !DILocation(line: 518, column: 5, scope: !396)
!506 = !DILocation(line: 518, scope: !396)
!507 = !DILocation(line: 520, column: 19, scope: !396)
!508 = !DILocation(line: 522, column: 5, scope: !396)
!509 = !DILocation(line: 522, scope: !396)
!510 = !DILocation(line: 524, column: 9, scope: !396)
!511 = !DILocation(line: 527, column: 9, scope: !396)
!512 = !DILocation(line: 530, column: 9, scope: !396)
!513 = !DILocation(line: 533, column: 9, scope: !396)
!514 = !DILocation(line: 537, column: 9, scope: !396)
