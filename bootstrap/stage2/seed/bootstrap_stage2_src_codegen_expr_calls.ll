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

declare i64 @codegen_isolated_call(ptr, ptr, ptr)

declare i64 @codegen_capabilities_trap_call(ptr, ptr, ptr)

declare i1 @is_capabilities_trap_foreign_fn(ptr)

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

match.end:                                        ; preds = %match.arm65, %merge58
  %match.val = load i64, ptr %match.res, align 8, !dbg !102
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !102
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !102
  %fget68 = call i64 @CodegenCtx.__field_get_test_mode(ptr %xm.ptr67), !dbg !102
  %cond69 = trunc i64 %fget68 to i1, !dbg !102
  br i1 %cond69, label %then70, label %else71, !dbg !102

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
  br label %match.arm65, !dbg !102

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
  %a.ptr = inttoptr i64 %call to ptr, !dbg !108
  %call30 = call i1 @is_capabilities_trap_foreign_fn(ptr %a.ptr), !dbg !108
  %p.nat = zext i1 %call30 to i64, !dbg !108
  %cond31 = trunc i64 %p.nat to i1, !dbg !108
  br i1 %cond31, label %then32, label %else33, !dbg !108

then32:                                           ; preds = %merge26
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !109
  %e36 = load i64, ptr %e, align 8, !dbg !109
  %a.ptr37 = inttoptr i64 %ctx35 to ptr, !dbg !109
  %a.ptr38 = inttoptr i64 %call to ptr, !dbg !109
  %a.ptr39 = inttoptr i64 %e36 to ptr, !dbg !109
  %call40 = call i64 @codegen_capabilities_trap_call(ptr %a.ptr37, ptr %a.ptr38, ptr %a.ptr39), !dbg !109
  ret i64 %call40, !dbg !109

else33:                                           ; preds = %merge26
  br label %merge34, !dbg !109

merge34:                                          ; preds = %else33
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !109
  %call42 = call i64 @CodegenCtx.is_isolated_foreign_fn(i64 %ctx41, i64 %call), !dbg !109
  %cond43 = trunc i64 %call42 to i1, !dbg !109
  br i1 %cond43, label %then44, label %else45, !dbg !109

then44:                                           ; preds = %merge34
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !110
  %e48 = load i64, ptr %e, align 8, !dbg !110
  %a.ptr49 = inttoptr i64 %ctx47 to ptr, !dbg !110
  %a.ptr50 = inttoptr i64 %call to ptr, !dbg !110
  %a.ptr51 = inttoptr i64 %e48 to ptr, !dbg !110
  %call52 = call i64 @codegen_isolated_call(ptr %a.ptr49, ptr %a.ptr50, ptr %a.ptr51), !dbg !110
  ret i64 %call52, !dbg !110

else45:                                           ; preds = %merge34
  br label %merge46, !dbg !110

merge46:                                          ; preds = %else45
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !110
  %call54 = call i64 @CodegenCtx.is_foreign_fn(i64 %ctx53, i64 %call), !dbg !110
  %cond55 = trunc i64 %call54 to i1, !dbg !110
  br i1 %cond55, label %then56, label %else57, !dbg !110

then56:                                           ; preds = %merge46
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !102
  %e60 = load i64, ptr %e, align 8, !dbg !102
  %a.ptr61 = inttoptr i64 %ctx59 to ptr, !dbg !102
  %a.ptr62 = inttoptr i64 %call to ptr, !dbg !102
  %a.ptr63 = inttoptr i64 %e60 to ptr, !dbg !102
  %call64 = call i64 @codegen_ffi_call(ptr %a.ptr61, ptr %a.ptr62, ptr %a.ptr63), !dbg !102
  ret i64 %call64, !dbg !102

else57:                                           ; preds = %merge46
  br label %merge58, !dbg !102

merge58:                                          ; preds = %else57
  store i64 0, ptr %match.res, align 8, !dbg !102
  br label %match.end, !dbg !102

match.arm65:                                      ; preds = %match.next
  br label %match.end, !dbg !102

then70:                                           ; preds = %match.end
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !111
  %e74 = load i64, ptr %e, align 8, !dbg !111
  %call75 = call i64 @try_rewrite_test_assert(i64 %ctx73, i64 %e74), !dbg !111
  %rewritten = alloca i64, align 8, !dbg !111
  store i64 %call75, ptr %rewritten, align 8, !dbg !111
    #dbg_declare(ptr %rewritten, !8, !DIExpression(), !112)
  %ne = icmp ne i64 %call75, -2, !dbg !111
  %ne.i64 = zext i1 %ne to i64, !dbg !111
  %cond76 = trunc i64 %ne.i64 to i1, !dbg !111
  br i1 %cond76, label %then77, label %else78, !dbg !111

else71:                                           ; preds = %match.end
  br label %merge72, !dbg !113

merge72:                                          ; preds = %else71, %merge79
  %ifval = phi i64 [ 0, %merge79 ], [ 0, %else71 ], !dbg !113
  %e80 = load i64, ptr %e, align 8, !dbg !113
  %xm.ptr81 = inttoptr i64 %e80 to ptr, !dbg !113
  %fget82 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr81), !dbg !113
  %match.res83 = alloca i64, align 8, !dbg !113
  store i64 0, ptr %match.res83, align 8, !dbg !113
  %is.null84 = icmp eq i64 %fget82, 0, !dbg !113
  br i1 %is.null84, label %tag.null86, label %tag.gep85, !dbg !113

then77:                                           ; preds = %then70
  ret i64 %call75, !dbg !113

else78:                                           ; preds = %then70
  br label %merge79, !dbg !113

merge79:                                          ; preds = %else78
  br label %merge72, !dbg !113

tag.gep85:                                        ; preds = %merge72
  %subj.ptr88 = inttoptr i64 %fget82 to ptr, !dbg !113
  %tag.ptr89 = getelementptr inbounds nuw %Expr, ptr %subj.ptr88, i32 0, i32 0, !dbg !113
  %tag.i890 = load i8, ptr %tag.ptr89, align 1, !dbg !113
  %tag.ext91 = zext i8 %tag.i890 to i64, !dbg !113
  br label %tag.done87, !dbg !113

tag.null86:                                       ; preds = %merge72
  %tag.mask92 = and i64 %fget82, 255, !dbg !113
  br label %tag.done87, !dbg !113

tag.done87:                                       ; preds = %tag.null86, %tag.gep85
  %tag93 = phi i64 [ %tag.ext91, %tag.gep85 ], [ %tag.mask92, %tag.null86 ], !dbg !113
  %ctor.ptr96 = call ptr @Expr.Field(), !dbg !113
  %ctag.ptr97 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr96, i32 0, i32 0, !dbg !113
  %ctag.i898 = load i8, ptr %ctag.ptr97, align 1, !dbg !113
  %ctag99 = zext i8 %ctag.i898 to i64, !dbg !113
  %match.cmp100 = icmp eq i64 %tag93, %ctag99, !dbg !113
  br i1 %match.cmp100, label %match.arm95, label %match.next101, !dbg !113

match.end94:                                      ; preds = %match.arm819, %match.end118
  %match.val820 = load i64, ptr %match.res83, align 8, !dbg !114
  %callee = alloca i64, align 8, !dbg !115
  %ctx821 = load i64, ptr %ctx, align 8, !dbg !115
  %e822 = load i64, ptr %e, align 8, !dbg !115
  %xm.ptr823 = inttoptr i64 %e822 to ptr, !dbg !115
  %fget824 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr823), !dbg !115
  %call825 = call i64 @codegen_expr(i64 %ctx821, i64 %fget824), !dbg !115
  store i64 %call825, ptr %callee, align 8, !dbg !115
    #dbg_declare(ptr %callee, !86, !DIExpression(), !116)
  %callee826 = load i64, ptr %callee, align 8, !dbg !115
  %eq827 = icmp eq i64 %callee826, 0, !dbg !115
  %eq.i64828 = zext i1 %eq827 to i64, !dbg !115
  %cond829 = trunc i64 %eq.i64828 to i1, !dbg !115
  br i1 %cond829, label %then830, label %else831, !dbg !115

match.arm95:                                      ; preds = %tag.done87
  %subj.ptr2102 = inttoptr i64 %fget82 to ptr, !dbg !113
  %pay.ptr103 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2102, i32 0, i32 1, !dbg !113
  %payload104 = load i64, ptr %pay.ptr103, align 8, !dbg !113
  %call105 = call i64 @FieldExpr.__field_get_field(i64 %payload104), !dbg !117
  %fe_field = alloca i64, align 8, !dbg !117
  store i64 %call105, ptr %fe_field, align 8, !dbg !117
    #dbg_declare(ptr %fe_field, !9, !DIExpression(), !118)
  %call106 = call i64 @FieldExpr.__field_get_x(i64 %payload104), !dbg !117
  %match.res107 = alloca i64, align 8, !dbg !117
  store i64 0, ptr %match.res107, align 8, !dbg !117
  %is.null108 = icmp eq i64 %call106, 0, !dbg !117
  br i1 %is.null108, label %tag.null110, label %tag.gep109, !dbg !117

match.next101:                                    ; preds = %tag.done87
  br label %match.arm819, !dbg !114

tag.gep109:                                       ; preds = %match.arm95
  %subj.ptr112 = inttoptr i64 %call106 to ptr, !dbg !117
  %tag.ptr113 = getelementptr inbounds nuw %Expr, ptr %subj.ptr112, i32 0, i32 0, !dbg !117
  %tag.i8114 = load i8, ptr %tag.ptr113, align 1, !dbg !117
  %tag.ext115 = zext i8 %tag.i8114 to i64, !dbg !117
  br label %tag.done111, !dbg !117

tag.null110:                                      ; preds = %match.arm95
  %tag.mask116 = and i64 %call106, 255, !dbg !117
  br label %tag.done111, !dbg !117

tag.done111:                                      ; preds = %tag.null110, %tag.gep109
  %tag117 = phi i64 [ %tag.ext115, %tag.gep109 ], [ %tag.mask116, %tag.null110 ], !dbg !117
  %ctor.ptr120 = call ptr @Expr.Ident(), !dbg !117
  %ctag.ptr121 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr120, i32 0, i32 0, !dbg !117
  %ctag.i8122 = load i8, ptr %ctag.ptr121, align 1, !dbg !117
  %ctag123 = zext i8 %ctag.i8122 to i64, !dbg !117
  %match.cmp124 = icmp eq i64 %tag117, %ctag123, !dbg !117
  br i1 %match.cmp124, label %match.arm119, label %match.next125, !dbg !117

match.end118:                                     ; No predecessors!
  %match.val818 = load i64, ptr %match.res107, align 8, !dbg !114
  store i64 %match.val818, ptr %match.res83, align 8, !dbg !114
  br label %match.end94, !dbg !114

match.arm119:                                     ; preds = %tag.done111
  %subj.ptr2126 = inttoptr i64 %call106 to ptr, !dbg !117
  %pay.ptr127 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2126, i32 0, i32 1, !dbg !117
  %payload128 = load i64, ptr %pay.ptr127, align 8, !dbg !117
  %call129 = call i64 @IdentExpr.__field_get_name(i64 %payload128), !dbg !119
  %id_name = alloca i64, align 8, !dbg !119
  store i64 %call129, ptr %id_name, align 8, !dbg !119
    #dbg_declare(ptr %id_name, !10, !DIExpression(), !120)
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !121
  %call131 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx130, i64 %call129, i64 %call105), !dbg !121
  %tag132 = alloca i64, align 8, !dbg !121
  store i64 %call131, ptr %tag132, align 8, !dbg !121
    #dbg_declare(ptr %tag132, !11, !DIExpression(), !122)
  %ne133 = icmp ne i64 %call131, -1, !dbg !121
  %ne.i64134 = zext i1 %ne133 to i64, !dbg !121
  %cond135 = trunc i64 %ne.i64134 to i1, !dbg !121
  br i1 %cond135, label %then136, label %else137, !dbg !121

match.next125:                                    ; preds = %tag.done111
  br label %match.arm707, !dbg !123

then136:                                          ; preds = %match.arm119
  %e139 = load i64, ptr %e, align 8, !dbg !124
  %xm.ptr140 = inttoptr i64 %e139 to ptr, !dbg !124
  %fget141 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr140), !dbg !124
  %args = alloca i64, align 8, !dbg !124
  store i64 %fget141, ptr %args, align 8, !dbg !124
    #dbg_declare(ptr %args, !12, !DIExpression(), !125)
  %call142 = call i64 @List.len(i64 %fget141), !dbg !126
  %arg_count = alloca i64, align 8, !dbg !126
  store i64 %call142, ptr %arg_count, align 8, !dbg !126
    #dbg_declare(ptr %arg_count, !13, !DIExpression(), !127)
  %call143 = call i64 @abi_is_typed(), !dbg !126
  %ne144 = icmp ne i64 %call143, 0, !dbg !126
  %ne.i64145 = zext i1 %ne144 to i64, !dbg !126
  %and.l = trunc i64 %ne.i64145 to i1, !dbg !126
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !126

else137:                                          ; preds = %match.arm119
  br label %merge138, !dbg !128

merge138:                                         ; preds = %else137
  %a.ptr241 = inttoptr i64 %call129 to ptr, !dbg !129
  %a.ptr242 = inttoptr i64 %call105 to ptr, !dbg !129
  %call243 = call ptr @vela_str_concat3(ptr %a.ptr241, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), ptr %a.ptr242), !dbg !129
  %r.nat244 = ptrtoint ptr %call243 to i64, !dbg !129
  %qualified = alloca i64, align 8, !dbg !129
  store i64 %r.nat244, ptr %qualified, align 8, !dbg !129
    #dbg_declare(ptr %qualified, !28, !DIExpression(), !130)
  %ctx245 = load i64, ptr %ctx, align 8, !dbg !131
  %xm.ptr246 = inttoptr i64 %ctx245 to ptr, !dbg !131
  %fget247 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr246), !dbg !131
  %a.ptr248 = inttoptr i64 %r.nat244 to ptr, !dbg !131
  %call249 = call i64 @LLVMGetNamedFunction(i64 %fget247, ptr %a.ptr248), !dbg !131
  %qfn = alloca i64, align 8, !dbg !131
  store i64 %call249, ptr %qfn, align 8, !dbg !131
    #dbg_declare(ptr %qfn, !29, !DIExpression(), !132)
  %ne250 = icmp ne i64 %call249, 0, !dbg !131
  %ne.i64251 = zext i1 %ne250 to i64, !dbg !131
  %cond252 = trunc i64 %ne.i64251 to i1, !dbg !131
  br i1 %cond252, label %then253, label %else254, !dbg !131

and.rhs:                                          ; preds = %then136
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !126
  %call147 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx146, i64 %call129), !dbg !126
  %ne148 = icmp ne i64 %call147, 0, !dbg !126
  %ne.i64149 = zext i1 %ne148 to i64, !dbg !126
  %and.r = trunc i64 %ne.i64149 to i1, !dbg !126
  br label %and.merge, !dbg !126

and.merge:                                        ; preds = %and.rhs, %then136
  %and = phi i64 [ 0, %then136 ], [ %ne.i64149, %and.rhs ], !dbg !126
  %cond150 = trunc i64 %and to i1, !dbg !126
  br i1 %cond150, label %then151, label %else152, !dbg !126

then151:                                          ; preds = %and.merge
  %a.ptr154 = inttoptr i64 %call129 to ptr, !dbg !133
  %a.ptr155 = inttoptr i64 %call105 to ptr, !dbg !133
  %call156 = call ptr @vela_str_concat3(ptr %a.ptr154, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr %a.ptr155), !dbg !133
  %r.nat = ptrtoint ptr %call156 to i64, !dbg !133
  %ctor_name = alloca i64, align 8, !dbg !133
  store i64 %r.nat, ptr %ctor_name, align 8, !dbg !133
    #dbg_declare(ptr %ctor_name, !14, !DIExpression(), !134)
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !135
  %call158 = call i64 @get_or_declare_fn(i64 %ctx157, i64 %r.nat, i64 %call142), !dbg !135
  %ctor_fn = alloca i64, align 8, !dbg !135
  store i64 %call158, ptr %ctor_fn, align 8, !dbg !135
    #dbg_declare(ptr %ctor_fn, !15, !DIExpression(), !136)
  %eq = icmp eq i64 %call142, 0, !dbg !135
  %eq.i64 = zext i1 %eq to i64, !dbg !135
  %cond159 = trunc i64 %eq.i64 to i1, !dbg !135
  br i1 %cond159, label %then160, label %else161, !dbg !135

else152:                                          ; preds = %and.merge
  br label %merge153, !dbg !137

merge153:                                         ; preds = %else152
  %eq211 = icmp eq i64 %call142, 0, !dbg !137
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !137
  %cond213 = trunc i64 %eq.i64212 to i1, !dbg !137
  br i1 %cond213, label %then214, label %else215, !dbg !137

then160:                                          ; preds = %then151
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr164 = inttoptr i64 %ctx163 to ptr, !dbg !138
  %fget165 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr164), !dbg !138
  %call166 = call i64 @LLVMFunctionType(i64 %fget165, i64 0, i64 0, i64 0), !dbg !138
  %ctor_ty = alloca i64, align 8, !dbg !138
  store i64 %call166, ptr %ctor_ty, align 8, !dbg !138
    #dbg_declare(ptr %ctor_ty, !16, !DIExpression(), !139)
  %no_args = alloca i64, align 8, !dbg !140
  %call167 = call i64 @List.new(), !dbg !140
  store i64 %call167, ptr %no_args, align 8, !dbg !140
    #dbg_declare(ptr %no_args, !17, !DIExpression(), !141)
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !142
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !142
  %fget170 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr169), !dbg !142
  %no_args171 = load i64, ptr %no_args, align 8, !dbg !142
  %call172 = call i64 @vela_build_call(i64 %fget170, i64 %call166, i64 %call158, i64 %no_args171, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !142
  %ep = alloca i64, align 8, !dbg !142
  store i64 %call172, ptr %ep, align 8, !dbg !142
    #dbg_declare(ptr %ep, !18, !DIExpression(), !143)
  %ctx173 = load i64, ptr %ctx, align 8, !dbg !144
  %xm.ptr174 = inttoptr i64 %ctx173 to ptr, !dbg !144
  %fget175 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr174), !dbg !144
  %ctx176 = load i64, ptr %ctx, align 8, !dbg !144
  %a.ptr177 = inttoptr i64 %ctx176 to ptr, !dbg !144
  %call178 = call i64 @codegen_target_ty_size(ptr %a.ptr177), !dbg !144
  %call179 = call i64 @LLVMBuildPtrToInt(i64 %fget175, i64 %call172, i64 %call178, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !144
  ret i64 %call179, !dbg !144

else161:                                          ; preds = %then151
  br label %merge162, !dbg !144

merge162:                                         ; preds = %else161
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !145
  %idx = call i64 @List.__index(i64 %fget141, i64 0), !dbg !145
  %call181 = call i64 @codegen_expr(i64 %ctx180, i64 %idx), !dbg !145
  %payload182 = alloca i64, align 8, !dbg !145
  store i64 %call181, ptr %payload182, align 8, !dbg !145
    #dbg_declare(ptr %payload182, !19, !DIExpression(), !146)
  %ctor_args = alloca i64, align 8, !dbg !147
  %call183 = call i64 @List.new(), !dbg !147
  store i64 %call183, ptr %ctor_args, align 8, !dbg !147
    #dbg_declare(ptr %ctor_args, !20, !DIExpression(), !148)
  %ctor_args184 = load i64, ptr %ctor_args, align 8, !dbg !147
  %call185 = call i64 @List.push(i64 %ctor_args184, i64 %call181), !dbg !147
  %param_types = alloca i64, align 8, !dbg !149
  %call186 = call i64 @List.new(), !dbg !149
  store i64 %call186, ptr %param_types, align 8, !dbg !149
    #dbg_declare(ptr %param_types, !21, !DIExpression(), !150)
  %param_types187 = load i64, ptr %param_types, align 8, !dbg !149
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !149
  %a.ptr189 = inttoptr i64 %ctx188 to ptr, !dbg !149
  %call190 = call i64 @codegen_target_ty_size(ptr %a.ptr189), !dbg !149
  %call191 = call i64 @List.push(i64 %param_types187, i64 %call190), !dbg !149
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !151
  %xm.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !151
  %fget194 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr193), !dbg !151
  %param_types195 = load i64, ptr %param_types, align 8, !dbg !151
  %call196 = call i64 @vela_make_fn_type_typed(i64 %fget194, i64 %param_types195, i64 0), !dbg !151
  %ctor_ty197 = alloca i64, align 8, !dbg !151
  store i64 %call196, ptr %ctor_ty197, align 8, !dbg !151
    #dbg_declare(ptr %ctor_ty197, !22, !DIExpression(), !152)
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !153
  %xm.ptr199 = inttoptr i64 %ctx198 to ptr, !dbg !153
  %fget200 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr199), !dbg !153
  %ctor_args201 = load i64, ptr %ctor_args, align 8, !dbg !153
  %call202 = call i64 @vela_build_call(i64 %fget200, i64 %call196, i64 %call158, i64 %ctor_args201, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !153
  %ep203 = alloca i64, align 8, !dbg !153
  store i64 %call202, ptr %ep203, align 8, !dbg !153
    #dbg_declare(ptr %ep203, !23, !DIExpression(), !154)
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !137
  %xm.ptr205 = inttoptr i64 %ctx204 to ptr, !dbg !137
  %fget206 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr205), !dbg !137
  %ctx207 = load i64, ptr %ctx, align 8, !dbg !137
  %a.ptr208 = inttoptr i64 %ctx207 to ptr, !dbg !137
  %call209 = call i64 @codegen_target_ty_size(ptr %a.ptr208), !dbg !137
  %call210 = call i64 @LLVMBuildPtrToInt(i64 %fget206, i64 %call202, i64 %call209, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !137
  ret i64 %call210, !dbg !137

then214:                                          ; preds = %merge153
  %ctx217 = load i64, ptr %ctx, align 8, !dbg !155
  %a.ptr218 = inttoptr i64 %ctx217 to ptr, !dbg !155
  %call219 = call i64 @codegen_target_ty_size(ptr %a.ptr218), !dbg !155
  %call220 = call i64 @LLVMConstInt(i64 %call219, i64 %call131, i64 0), !dbg !155
  ret i64 %call220, !dbg !155

else215:                                          ; preds = %merge153
  br label %merge216, !dbg !155

merge216:                                         ; preds = %else215
  %ctx221 = load i64, ptr %ctx, align 8, !dbg !156
  %idx222 = call i64 @List.__index(i64 %fget141, i64 0), !dbg !156
  %call223 = call i64 @codegen_expr(i64 %ctx221, i64 %idx222), !dbg !156
  %payload224 = alloca i64, align 8, !dbg !156
  store i64 %call223, ptr %payload224, align 8, !dbg !156
    #dbg_declare(ptr %payload224, !24, !DIExpression(), !157)
  %ctx225 = load i64, ptr %ctx, align 8, !dbg !158
  %a.ptr226 = inttoptr i64 %ctx225 to ptr, !dbg !158
  %call227 = call i64 @codegen_target_ty_size(ptr %a.ptr226), !dbg !158
  %call228 = call i64 @LLVMConstInt(i64 %call227, i64 %call131, i64 0), !dbg !158
  %tag_val = alloca i64, align 8, !dbg !158
  store i64 %call228, ptr %tag_val, align 8, !dbg !158
    #dbg_declare(ptr %tag_val, !25, !DIExpression(), !159)
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !160
  %a.ptr230 = inttoptr i64 %ctx229 to ptr, !dbg !160
  %call231 = call i64 @codegen_target_ty_size(ptr %a.ptr230), !dbg !160
  %call232 = call i64 @LLVMConstInt(i64 %call231, i64 8, i64 0), !dbg !160
  %eight = alloca i64, align 8, !dbg !160
  store i64 %call232, ptr %eight, align 8, !dbg !160
    #dbg_declare(ptr %eight, !26, !DIExpression(), !161)
  %ctx233 = load i64, ptr %ctx, align 8, !dbg !162
  %xm.ptr234 = inttoptr i64 %ctx233 to ptr, !dbg !162
  %fget235 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr234), !dbg !162
  %call236 = call i64 @LLVMBuildShl(i64 %fget235, i64 %call223, i64 %call232, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !162
  %shifted = alloca i64, align 8, !dbg !162
  store i64 %call236, ptr %shifted, align 8, !dbg !162
    #dbg_declare(ptr %shifted, !27, !DIExpression(), !163)
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !128
  %xm.ptr238 = inttoptr i64 %ctx237 to ptr, !dbg !128
  %fget239 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr238), !dbg !128
  %call240 = call i64 @LLVMBuildOr(i64 %fget239, i64 %call236, i64 %call228, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !128
  ret i64 %call240, !dbg !128

then253:                                          ; preds = %merge138
  %call256 = call i64 @LLVMCountParams(i64 %call249), !dbg !164
  %q_params = alloca i64, align 8, !dbg !164
  store i64 %call256, ptr %q_params, align 8, !dbg !164
    #dbg_declare(ptr %q_params, !30, !DIExpression(), !165)
  %e257 = load i64, ptr %e, align 8, !dbg !166
  %xm.ptr258 = inttoptr i64 %e257 to ptr, !dbg !166
  %fget259 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr258), !dbg !166
  %call260 = call i64 @List.len(i64 %fget259), !dbg !166
  %q_args = alloca i64, align 8, !dbg !166
  store i64 %call260, ptr %q_args, align 8, !dbg !166
    #dbg_declare(ptr %q_args, !31, !DIExpression(), !167)
  %eq261 = icmp eq i64 %call256, 0, !dbg !166
  %eq.i64262 = zext i1 %eq261 to i64, !dbg !166
  %and.l263 = trunc i64 %eq.i64262 to i1, !dbg !166
  br i1 %and.l263, label %and.rhs264, label %and.merge265, !dbg !166

else254:                                          ; preds = %merge138
  br label %merge255, !dbg !168

merge255:                                         ; preds = %else254
  %call450 = call i64 @__expr_str_eq(i64 %call129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !168
  %cond451 = trunc i64 %call450 to i1, !dbg !168
  br i1 %cond451, label %then452, label %else453, !dbg !168

and.rhs264:                                       ; preds = %then253
  %gt = icmp sgt i64 %call260, 0, !dbg !166
  %gt.i64 = zext i1 %gt to i64, !dbg !166
  %and.r266 = trunc i64 %gt.i64 to i1, !dbg !166
  br label %and.merge265, !dbg !166

and.merge265:                                     ; preds = %and.rhs264, %then253
  %and267 = phi i64 [ 0, %then253 ], [ %gt.i64, %and.rhs264 ], !dbg !166
  %cond268 = trunc i64 %and267 to i1, !dbg !166
  br i1 %cond268, label %then269, label %else270, !dbg !166

then269:                                          ; preds = %and.merge265
  %a.ptr272 = inttoptr i64 %call105 to ptr, !dbg !169
  %call273 = call i64 @byte_at(ptr %a.ptr272, i64 0), !dbg !169
  %first_ch = alloca i64, align 8, !dbg !169
  store i64 %call273, ptr %first_ch, align 8, !dbg !169
    #dbg_declare(ptr %first_ch, !32, !DIExpression(), !170)
  %ge = icmp sge i64 %call273, 65, !dbg !169
  %ge.i64 = zext i1 %ge to i64, !dbg !169
  %and.l274 = trunc i64 %ge.i64 to i1, !dbg !169
  br i1 %and.l274, label %and.rhs275, label %and.merge276, !dbg !169

else270:                                          ; preds = %and.merge265
  br label %merge271, !dbg !171

merge271:                                         ; preds = %else270, %merge282
  %ifval368 = phi i64 [ 0, %merge282 ], [ 0, %else270 ], !dbg !171
  %call369 = call i64 @abi_is_typed(), !dbg !171
  %ne370 = icmp ne i64 %call369, 0, !dbg !171
  %ne.i64371 = zext i1 %ne370 to i64, !dbg !171
  %and.l372 = trunc i64 %ne.i64371 to i1, !dbg !171
  br i1 %and.l372, label %and.rhs373, label %and.merge374, !dbg !171

and.rhs275:                                       ; preds = %then269
  %le = icmp sle i64 %call273, 90, !dbg !169
  %le.i64 = zext i1 %le to i64, !dbg !169
  %and.r277 = trunc i64 %le.i64 to i1, !dbg !169
  br label %and.merge276, !dbg !169

and.merge276:                                     ; preds = %and.rhs275, %then269
  %and278 = phi i64 [ 0, %then269 ], [ %le.i64, %and.rhs275 ], !dbg !169
  %cond279 = trunc i64 %and278 to i1, !dbg !169
  br i1 %cond279, label %then280, label %else281, !dbg !169

then280:                                          ; preds = %and.merge276
  %call283 = call i64 @abi_is_typed(), !dbg !169
  %ne284 = icmp ne i64 %call283, 0, !dbg !169
  %ne.i64285 = zext i1 %ne284 to i64, !dbg !169
  %and.l286 = trunc i64 %ne.i64285 to i1, !dbg !169
  br i1 %and.l286, label %and.rhs287, label %and.merge288, !dbg !169

else281:                                          ; preds = %and.merge276
  br label %merge282, !dbg !171

merge282:                                         ; preds = %else281
  br label %merge271, !dbg !171

and.rhs287:                                       ; preds = %then280
  %ctx289 = load i64, ptr %ctx, align 8, !dbg !169
  %call290 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx289, i64 %call129), !dbg !169
  %and.r291 = trunc i64 %call290 to i1, !dbg !169
  br label %and.merge288, !dbg !169

and.merge288:                                     ; preds = %and.rhs287, %then280
  %and292 = phi i64 [ 0, %then280 ], [ %call290, %and.rhs287 ], !dbg !169
  %cond293 = trunc i64 %and292 to i1, !dbg !169
  br i1 %cond293, label %then294, label %else295, !dbg !169

then294:                                          ; preds = %and.merge288
  %ctx297 = load i64, ptr %ctx, align 8, !dbg !172
  %e298 = load i64, ptr %e, align 8, !dbg !172
  %xm.ptr299 = inttoptr i64 %e298 to ptr, !dbg !172
  %fget300 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr299), !dbg !172
  %idx301 = call i64 @List.__index(i64 %fget300, i64 0), !dbg !172
  %call302 = call i64 @codegen_expr(i64 %ctx297, i64 %idx301), !dbg !172
  %payload303 = alloca i64, align 8, !dbg !172
  store i64 %call302, ptr %payload303, align 8, !dbg !172
    #dbg_declare(ptr %payload303, !33, !DIExpression(), !173)
  %ctor_args304 = alloca i64, align 8, !dbg !174
  %call305 = call i64 @List.new(), !dbg !174
  store i64 %call305, ptr %ctor_args304, align 8, !dbg !174
    #dbg_declare(ptr %ctor_args304, !34, !DIExpression(), !175)
  %ctor_args306 = load i64, ptr %ctor_args304, align 8, !dbg !174
  %call307 = call i64 @List.push(i64 %ctor_args306, i64 %call302), !dbg !174
  %param_types308 = alloca i64, align 8, !dbg !176
  %call309 = call i64 @List.new(), !dbg !176
  store i64 %call309, ptr %param_types308, align 8, !dbg !176
    #dbg_declare(ptr %param_types308, !35, !DIExpression(), !177)
  %param_types310 = load i64, ptr %param_types308, align 8, !dbg !176
  %ctx311 = load i64, ptr %ctx, align 8, !dbg !176
  %a.ptr312 = inttoptr i64 %ctx311 to ptr, !dbg !176
  %call313 = call i64 @codegen_target_ty_size(ptr %a.ptr312), !dbg !176
  %call314 = call i64 @List.push(i64 %param_types310, i64 %call313), !dbg !176
  %ctx315 = load i64, ptr %ctx, align 8, !dbg !178
  %xm.ptr316 = inttoptr i64 %ctx315 to ptr, !dbg !178
  %fget317 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr316), !dbg !178
  %param_types318 = load i64, ptr %param_types308, align 8, !dbg !178
  %call319 = call i64 @vela_make_fn_type_typed(i64 %fget317, i64 %param_types318, i64 0), !dbg !178
  %ctor_ty320 = alloca i64, align 8, !dbg !178
  store i64 %call319, ptr %ctor_ty320, align 8, !dbg !178
    #dbg_declare(ptr %ctor_ty320, !36, !DIExpression(), !179)
  %ctx321 = load i64, ptr %ctx, align 8, !dbg !180
  %xm.ptr322 = inttoptr i64 %ctx321 to ptr, !dbg !180
  %fget323 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr322), !dbg !180
  %ctor_args324 = load i64, ptr %ctor_args304, align 8, !dbg !180
  %call325 = call i64 @vela_build_call(i64 %fget323, i64 %call319, i64 %call249, i64 %ctor_args324, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !180
  %ep326 = alloca i64, align 8, !dbg !180
  store i64 %call325, ptr %ep326, align 8, !dbg !180
    #dbg_declare(ptr %ep326, !37, !DIExpression(), !181)
  %ctx327 = load i64, ptr %ctx, align 8, !dbg !182
  %xm.ptr328 = inttoptr i64 %ctx327 to ptr, !dbg !182
  %fget329 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr328), !dbg !182
  %ctx330 = load i64, ptr %ctx, align 8, !dbg !182
  %a.ptr331 = inttoptr i64 %ctx330 to ptr, !dbg !182
  %call332 = call i64 @codegen_target_ty_size(ptr %a.ptr331), !dbg !182
  %call333 = call i64 @LLVMBuildPtrToInt(i64 %fget329, i64 %call325, i64 %call332, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !182
  ret i64 %call333, !dbg !182

else295:                                          ; preds = %and.merge288
  br label %merge296, !dbg !182

merge296:                                         ; preds = %else295
  %ctx334 = load i64, ptr %ctx, align 8, !dbg !183
  %a.ptr335 = inttoptr i64 %ctx334 to ptr, !dbg !183
  %call336 = call i64 @codegen_target_ty_size(ptr %a.ptr335), !dbg !183
  %call337 = call i64 @LLVMFunctionType(i64 %call336, i64 0, i64 0, i64 0), !dbg !183
  %ctor_ty338 = alloca i64, align 8, !dbg !183
  store i64 %call337, ptr %ctor_ty338, align 8, !dbg !183
    #dbg_declare(ptr %ctor_ty338, !38, !DIExpression(), !184)
  %no_args339 = alloca i64, align 8, !dbg !185
  %call340 = call i64 @List.new(), !dbg !185
  store i64 %call340, ptr %no_args339, align 8, !dbg !185
    #dbg_declare(ptr %no_args339, !39, !DIExpression(), !186)
  %ctx341 = load i64, ptr %ctx, align 8, !dbg !187
  %xm.ptr342 = inttoptr i64 %ctx341 to ptr, !dbg !187
  %fget343 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr342), !dbg !187
  %no_args344 = load i64, ptr %no_args339, align 8, !dbg !187
  %call345 = call i64 @vela_build_call(i64 %fget343, i64 %call337, i64 %call249, i64 %no_args344, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !187
  %tag_val346 = alloca i64, align 8, !dbg !187
  store i64 %call345, ptr %tag_val346, align 8, !dbg !187
    #dbg_declare(ptr %tag_val346, !40, !DIExpression(), !188)
  %ctx347 = load i64, ptr %ctx, align 8, !dbg !189
  %e348 = load i64, ptr %e, align 8, !dbg !189
  %xm.ptr349 = inttoptr i64 %e348 to ptr, !dbg !189
  %fget350 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr349), !dbg !189
  %idx351 = call i64 @List.__index(i64 %fget350, i64 0), !dbg !189
  %call352 = call i64 @codegen_expr(i64 %ctx347, i64 %idx351), !dbg !189
  %payload353 = alloca i64, align 8, !dbg !189
  store i64 %call352, ptr %payload353, align 8, !dbg !189
    #dbg_declare(ptr %payload353, !41, !DIExpression(), !190)
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !191
  %a.ptr355 = inttoptr i64 %ctx354 to ptr, !dbg !191
  %call356 = call i64 @codegen_target_ty_size(ptr %a.ptr355), !dbg !191
  %call357 = call i64 @LLVMConstInt(i64 %call356, i64 8, i64 0), !dbg !191
  %eight358 = alloca i64, align 8, !dbg !191
  store i64 %call357, ptr %eight358, align 8, !dbg !191
    #dbg_declare(ptr %eight358, !42, !DIExpression(), !192)
  %ctx359 = load i64, ptr %ctx, align 8, !dbg !193
  %xm.ptr360 = inttoptr i64 %ctx359 to ptr, !dbg !193
  %fget361 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr360), !dbg !193
  %call362 = call i64 @LLVMBuildShl(i64 %fget361, i64 %call352, i64 %call357, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %shifted363 = alloca i64, align 8, !dbg !193
  store i64 %call362, ptr %shifted363, align 8, !dbg !193
    #dbg_declare(ptr %shifted363, !43, !DIExpression(), !194)
  %ctx364 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr365 = inttoptr i64 %ctx364 to ptr, !dbg !171
  %fget366 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr365), !dbg !171
  %call367 = call i64 @LLVMBuildOr(i64 %fget366, i64 %call362, i64 %call345, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !171
  ret i64 %call367, !dbg !171

and.rhs373:                                       ; preds = %merge271
  %eq375 = icmp eq i64 %call256, 1, !dbg !171
  %eq.i64376 = zext i1 %eq375 to i64, !dbg !171
  %and.r377 = trunc i64 %eq.i64376 to i1, !dbg !171
  br label %and.merge374, !dbg !171

and.merge374:                                     ; preds = %and.rhs373, %merge271
  %and378 = phi i64 [ 0, %merge271 ], [ %eq.i64376, %and.rhs373 ], !dbg !171
  %and.l379 = trunc i64 %and378 to i1, !dbg !171
  br i1 %and.l379, label %and.rhs380, label %and.merge381, !dbg !171

and.rhs380:                                       ; preds = %and.merge374
  %gt382 = icmp sgt i64 %call260, 0, !dbg !171
  %gt.i64383 = zext i1 %gt382 to i64, !dbg !171
  %and.r384 = trunc i64 %gt.i64383 to i1, !dbg !171
  br label %and.merge381, !dbg !171

and.merge381:                                     ; preds = %and.rhs380, %and.merge374
  %and385 = phi i64 [ 0, %and.merge374 ], [ %gt.i64383, %and.rhs380 ], !dbg !171
  %cond386 = trunc i64 %and385 to i1, !dbg !171
  br i1 %cond386, label %then387, label %else388, !dbg !171

then387:                                          ; preds = %and.merge381
  %a.ptr390 = inttoptr i64 %call105 to ptr, !dbg !195
  %call391 = call i64 @byte_at(ptr %a.ptr390, i64 0), !dbg !195
  %first_ch392 = alloca i64, align 8, !dbg !195
  store i64 %call391, ptr %first_ch392, align 8, !dbg !195
    #dbg_declare(ptr %first_ch392, !44, !DIExpression(), !196)
  %ge393 = icmp sge i64 %call391, 65, !dbg !195
  %ge.i64394 = zext i1 %ge393 to i64, !dbg !195
  %and.l395 = trunc i64 %ge.i64394 to i1, !dbg !195
  br i1 %and.l395, label %and.rhs396, label %and.merge397, !dbg !195

else388:                                          ; preds = %and.merge381
  br label %merge389, !dbg !197

merge389:                                         ; preds = %else388, %merge405
  %ifval443 = phi i64 [ 0, %merge405 ], [ 0, %else388 ], !dbg !197
  %ctx444 = load i64, ptr %ctx, align 8, !dbg !168
  %e445 = load i64, ptr %e, align 8, !dbg !168
  %a.ptr446 = inttoptr i64 %ctx444 to ptr, !dbg !168
  %a.ptr447 = inttoptr i64 %r.nat244 to ptr, !dbg !168
  %a.ptr448 = inttoptr i64 %e445 to ptr, !dbg !168
  %call449 = call i64 @codegen_call_with_fn(ptr %a.ptr446, i64 %call249, ptr %a.ptr447, ptr %a.ptr448), !dbg !168
  ret i64 %call449, !dbg !168

and.rhs396:                                       ; preds = %then387
  %le398 = icmp sle i64 %call391, 90, !dbg !195
  %le.i64399 = zext i1 %le398 to i64, !dbg !195
  %and.r400 = trunc i64 %le.i64399 to i1, !dbg !195
  br label %and.merge397, !dbg !195

and.merge397:                                     ; preds = %and.rhs396, %then387
  %and401 = phi i64 [ 0, %then387 ], [ %le.i64399, %and.rhs396 ], !dbg !195
  %cond402 = trunc i64 %and401 to i1, !dbg !195
  br i1 %cond402, label %then403, label %else404, !dbg !195

then403:                                          ; preds = %and.merge397
  %ctx406 = load i64, ptr %ctx, align 8, !dbg !198
  %e407 = load i64, ptr %e, align 8, !dbg !198
  %xm.ptr408 = inttoptr i64 %e407 to ptr, !dbg !198
  %fget409 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr408), !dbg !198
  %idx410 = call i64 @List.__index(i64 %fget409, i64 0), !dbg !198
  %call411 = call i64 @codegen_expr(i64 %ctx406, i64 %idx410), !dbg !198
  %payload412 = alloca i64, align 8, !dbg !198
  store i64 %call411, ptr %payload412, align 8, !dbg !198
    #dbg_declare(ptr %payload412, !45, !DIExpression(), !199)
  %ctor_args413 = alloca i64, align 8, !dbg !200
  %call414 = call i64 @List.new(), !dbg !200
  store i64 %call414, ptr %ctor_args413, align 8, !dbg !200
    #dbg_declare(ptr %ctor_args413, !46, !DIExpression(), !201)
  %ctor_args415 = load i64, ptr %ctor_args413, align 8, !dbg !200
  %call416 = call i64 @List.push(i64 %ctor_args415, i64 %call411), !dbg !200
  %param_types417 = alloca i64, align 8, !dbg !202
  %call418 = call i64 @List.new(), !dbg !202
  store i64 %call418, ptr %param_types417, align 8, !dbg !202
    #dbg_declare(ptr %param_types417, !47, !DIExpression(), !203)
  %param_types419 = load i64, ptr %param_types417, align 8, !dbg !202
  %ctx420 = load i64, ptr %ctx, align 8, !dbg !202
  %a.ptr421 = inttoptr i64 %ctx420 to ptr, !dbg !202
  %call422 = call i64 @codegen_target_ty_size(ptr %a.ptr421), !dbg !202
  %call423 = call i64 @List.push(i64 %param_types419, i64 %call422), !dbg !202
  %ctx424 = load i64, ptr %ctx, align 8, !dbg !204
  %xm.ptr425 = inttoptr i64 %ctx424 to ptr, !dbg !204
  %fget426 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr425), !dbg !204
  %param_types427 = load i64, ptr %param_types417, align 8, !dbg !204
  %call428 = call i64 @vela_make_fn_type_typed(i64 %fget426, i64 %param_types427, i64 0), !dbg !204
  %ctor_ty429 = alloca i64, align 8, !dbg !204
  store i64 %call428, ptr %ctor_ty429, align 8, !dbg !204
    #dbg_declare(ptr %ctor_ty429, !48, !DIExpression(), !205)
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !206
  %xm.ptr431 = inttoptr i64 %ctx430 to ptr, !dbg !206
  %fget432 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr431), !dbg !206
  %ctor_args433 = load i64, ptr %ctor_args413, align 8, !dbg !206
  %call434 = call i64 @vela_build_call(i64 %fget432, i64 %call428, i64 %call249, i64 %ctor_args433, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !206
  %ep435 = alloca i64, align 8, !dbg !206
  store i64 %call434, ptr %ep435, align 8, !dbg !206
    #dbg_declare(ptr %ep435, !49, !DIExpression(), !207)
  %ctx436 = load i64, ptr %ctx, align 8, !dbg !197
  %xm.ptr437 = inttoptr i64 %ctx436 to ptr, !dbg !197
  %fget438 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr437), !dbg !197
  %ctx439 = load i64, ptr %ctx, align 8, !dbg !197
  %a.ptr440 = inttoptr i64 %ctx439 to ptr, !dbg !197
  %call441 = call i64 @codegen_target_ty_size(ptr %a.ptr440), !dbg !197
  %call442 = call i64 @LLVMBuildPtrToInt(i64 %fget438, i64 %call434, i64 %call441, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !197
  ret i64 %call442, !dbg !197

else404:                                          ; preds = %and.merge397
  br label %merge405, !dbg !197

merge405:                                         ; preds = %else404
  br label %merge389, !dbg !197

then452:                                          ; preds = %merge255
  %ctx455 = load i64, ptr %ctx, align 8, !dbg !208
  %e456 = load i64, ptr %e, align 8, !dbg !208
  %xm.ptr457 = inttoptr i64 %e456 to ptr, !dbg !208
  %fget458 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr457), !dbg !208
  %call459 = call i64 @List.len(i64 %fget458), !dbg !208
  %call460 = call i64 @get_or_declare_fn(i64 %ctx455, i64 %call105, i64 %call459), !dbg !208
  %sfn = alloca i64, align 8, !dbg !208
  store i64 %call460, ptr %sfn, align 8, !dbg !208
    #dbg_declare(ptr %sfn, !50, !DIExpression(), !209)
  %ctx461 = load i64, ptr %ctx, align 8, !dbg !210
  %e462 = load i64, ptr %e, align 8, !dbg !210
  %a.ptr463 = inttoptr i64 %ctx461 to ptr, !dbg !210
  %a.ptr464 = inttoptr i64 %call105 to ptr, !dbg !210
  %a.ptr465 = inttoptr i64 %e462 to ptr, !dbg !210
  %call466 = call i64 @codegen_call_with_fn(ptr %a.ptr463, i64 %call460, ptr %a.ptr464, ptr %a.ptr465), !dbg !210
  ret i64 %call466, !dbg !210

else453:                                          ; preds = %merge255
  br label %merge454, !dbg !210

merge454:                                         ; preds = %else453
  %ctx467 = load i64, ptr %ctx, align 8, !dbg !211
  %call468 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx467, i64 %call129), !dbg !211
  %sym_type = alloca i64, align 8, !dbg !211
  store i64 %call468, ptr %sym_type, align 8, !dbg !211
    #dbg_declare(ptr %sym_type, !51, !DIExpression(), !212)
  %call469 = call i64 @__expr_str_eq(i64 %call468, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !211
  %not.cmp = icmp eq i64 %call469, 0, !dbg !211
  %not = zext i1 %not.cmp to i64, !dbg !211
  %cond470 = trunc i64 %not to i1, !dbg !211
  br i1 %cond470, label %then471, label %else472, !dbg !211

then471:                                          ; preds = %merge454
  %call474 = call i64 @__expr_str_eq(i64 %call468, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !211
  %cond475 = trunc i64 %call474 to i1, !dbg !211
  br i1 %cond475, label %then476, label %else477, !dbg !211

else472:                                          ; preds = %merge454
  br label %merge473, !dbg !213

merge473:                                         ; preds = %else472
  %a.ptr528 = inttoptr i64 %call129 to ptr, !dbg !214
  %call529 = call i64 @byte_at(ptr %a.ptr528, i64 0), !dbg !214
  %id_first = alloca i64, align 8, !dbg !214
  store i64 %call529, ptr %id_first, align 8, !dbg !214
    #dbg_declare(ptr %id_first, !56, !DIExpression(), !215)
  %lt = icmp slt i64 %call529, 65, !dbg !214
  %lt.i64 = zext i1 %lt to i64, !dbg !214
  %or.l = trunc i64 %lt.i64 to i1, !dbg !214
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !214

then476:                                          ; preds = %then471
  %ctx479 = load i64, ptr %ctx, align 8, !dbg !216
  %e480 = load i64, ptr %e, align 8, !dbg !216
  %xm.ptr481 = inttoptr i64 %e480 to ptr, !dbg !216
  %fget482 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr481), !dbg !216
  %call483 = call i64 @List.len(i64 %fget482), !dbg !216
  %add = add i64 %call483, 1, !dbg !216
  %call484 = call i64 @get_or_declare_fn(i64 %ctx479, i64 %call105, i64 %add), !dbg !216
  %smfn = alloca i64, align 8, !dbg !216
  store i64 %call484, ptr %smfn, align 8, !dbg !216
    #dbg_declare(ptr %smfn, !52, !DIExpression(), !217)
  %ctx485 = load i64, ptr %ctx, align 8, !dbg !218
  %e486 = load i64, ptr %e, align 8, !dbg !218
  %a.ptr487 = inttoptr i64 %ctx485 to ptr, !dbg !218
  %a.ptr488 = inttoptr i64 %call105 to ptr, !dbg !218
  %a.ptr489 = inttoptr i64 %payload128 to ptr, !dbg !218
  %a.ptr490 = inttoptr i64 %e486 to ptr, !dbg !218
  %call491 = call i64 @codegen_method_call(ptr %a.ptr487, i64 %call484, ptr %a.ptr488, ptr %a.ptr489, ptr %a.ptr490), !dbg !218
  ret i64 %call491, !dbg !218

else477:                                          ; preds = %then471
  br label %merge478, !dbg !218

merge478:                                         ; preds = %else477
  %a.ptr492 = inttoptr i64 %call468 to ptr, !dbg !219
  %a.ptr493 = inttoptr i64 %call105 to ptr, !dbg !219
  %call494 = call ptr @vela_str_concat3(ptr %a.ptr492, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), ptr %a.ptr493), !dbg !219
  %r.nat495 = ptrtoint ptr %call494 to i64, !dbg !219
  %method_name = alloca i64, align 8, !dbg !219
  store i64 %r.nat495, ptr %method_name, align 8, !dbg !219
    #dbg_declare(ptr %method_name, !53, !DIExpression(), !220)
  %ctx496 = load i64, ptr %ctx, align 8, !dbg !221
  %xm.ptr497 = inttoptr i64 %ctx496 to ptr, !dbg !221
  %fget498 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr497), !dbg !221
  %a.ptr499 = inttoptr i64 %r.nat495 to ptr, !dbg !221
  %call500 = call i64 @LLVMGetNamedFunction(i64 %fget498, ptr %a.ptr499), !dbg !221
  %mfn = alloca i64, align 8, !dbg !221
  store i64 %call500, ptr %mfn, align 8, !dbg !221
    #dbg_declare(ptr %mfn, !54, !DIExpression(), !222)
  %ne501 = icmp ne i64 %call500, 0, !dbg !221
  %ne.i64502 = zext i1 %ne501 to i64, !dbg !221
  %cond503 = trunc i64 %ne.i64502 to i1, !dbg !221
  br i1 %cond503, label %then504, label %else505, !dbg !221

then504:                                          ; preds = %merge478
  %ctx507 = load i64, ptr %ctx, align 8, !dbg !223
  %e508 = load i64, ptr %e, align 8, !dbg !223
  %a.ptr509 = inttoptr i64 %ctx507 to ptr, !dbg !223
  %a.ptr510 = inttoptr i64 %r.nat495 to ptr, !dbg !223
  %a.ptr511 = inttoptr i64 %payload128 to ptr, !dbg !223
  %a.ptr512 = inttoptr i64 %e508 to ptr, !dbg !223
  %call513 = call i64 @codegen_method_call(ptr %a.ptr509, i64 %call500, ptr %a.ptr510, ptr %a.ptr511, ptr %a.ptr512), !dbg !223
  ret i64 %call513, !dbg !223

else505:                                          ; preds = %merge478
  br label %merge506, !dbg !223

merge506:                                         ; preds = %else505
  %ctx514 = load i64, ptr %ctx, align 8, !dbg !224
  %e515 = load i64, ptr %e, align 8, !dbg !224
  %xm.ptr516 = inttoptr i64 %e515 to ptr, !dbg !224
  %fget517 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr516), !dbg !224
  %call518 = call i64 @List.len(i64 %fget517), !dbg !224
  %add519 = add i64 %call518, 1, !dbg !224
  %call520 = call i64 @auto_declare_fn(i64 %ctx514, i64 %r.nat495, i64 %add519), !dbg !224
  %amfn = alloca i64, align 8, !dbg !224
  store i64 %call520, ptr %amfn, align 8, !dbg !224
    #dbg_declare(ptr %amfn, !55, !DIExpression(), !225)
  %ctx521 = load i64, ptr %ctx, align 8, !dbg !213
  %e522 = load i64, ptr %e, align 8, !dbg !213
  %a.ptr523 = inttoptr i64 %ctx521 to ptr, !dbg !213
  %a.ptr524 = inttoptr i64 %r.nat495 to ptr, !dbg !213
  %a.ptr525 = inttoptr i64 %payload128 to ptr, !dbg !213
  %a.ptr526 = inttoptr i64 %e522 to ptr, !dbg !213
  %call527 = call i64 @codegen_method_call(ptr %a.ptr523, i64 %call520, ptr %a.ptr524, ptr %a.ptr525, ptr %a.ptr526), !dbg !213
  ret i64 %call527, !dbg !213

or.rhs:                                           ; preds = %merge473
  %gt530 = icmp sgt i64 %call529, 90, !dbg !214
  %gt.i64531 = zext i1 %gt530 to i64, !dbg !214
  br label %or.merge, !dbg !214

or.merge:                                         ; preds = %or.rhs, %merge473
  %or = phi i64 [ 1, %merge473 ], [ %gt.i64531, %or.rhs ], !dbg !214
  %cond532 = trunc i64 %or to i1, !dbg !214
  br i1 %cond532, label %then533, label %else534, !dbg !214

then533:                                          ; preds = %or.merge
  %ctx536 = load i64, ptr %ctx, align 8, !dbg !226
  %e537 = load i64, ptr %e, align 8, !dbg !226
  %xm.ptr538 = inttoptr i64 %e537 to ptr, !dbg !226
  %fget539 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr538), !dbg !226
  %call540 = call i64 @List.len(i64 %fget539), !dbg !226
  %call541 = call i64 @guess_receiver_type(i64 %ctx536, i64 %call105, i64 %call540), !dbg !226
  %guessed = alloca i64, align 8, !dbg !226
  store i64 %call541, ptr %guessed, align 8, !dbg !226
    #dbg_declare(ptr %guessed, !57, !DIExpression(), !227)
  %call542 = call i64 @__expr_str_eq(i64 %call541, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !226
  %not.cmp543 = icmp eq i64 %call542, 0, !dbg !226
  %not544 = zext i1 %not.cmp543 to i64, !dbg !226
  %cond545 = trunc i64 %not544 to i1, !dbg !226
  br i1 %cond545, label %then546, label %else547, !dbg !226

else534:                                          ; preds = %or.merge
  br label %merge535, !dbg !228

merge535:                                         ; preds = %else534, %merge548
  %ifval567 = phi i64 [ 0, %merge548 ], [ 0, %else534 ], !dbg !228
  %e568 = load i64, ptr %e, align 8, !dbg !229
  %xm.ptr569 = inttoptr i64 %e568 to ptr, !dbg !229
  %fget570 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr569), !dbg !229
  %call571 = call i64 @List.len(i64 %fget570), !dbg !229
  %q_args572 = alloca i64, align 8, !dbg !229
  store i64 %call571, ptr %q_args572, align 8, !dbg !229
    #dbg_declare(ptr %q_args572, !60, !DIExpression(), !230)
  %gt573 = icmp sgt i64 %call571, 0, !dbg !229
  %gt.i64574 = zext i1 %gt573 to i64, !dbg !229
  %cond575 = trunc i64 %gt.i64574 to i1, !dbg !229
  br i1 %cond575, label %then576, label %else577, !dbg !229

then546:                                          ; preds = %then533
  %a.ptr549 = inttoptr i64 %call541 to ptr, !dbg !231
  %a.ptr550 = inttoptr i64 %call105 to ptr, !dbg !231
  %call551 = call ptr @vela_str_concat3(ptr %a.ptr549, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr550), !dbg !231
  %r.nat552 = ptrtoint ptr %call551 to i64, !dbg !231
  %g_method = alloca i64, align 8, !dbg !231
  store i64 %r.nat552, ptr %g_method, align 8, !dbg !231
    #dbg_declare(ptr %g_method, !58, !DIExpression(), !232)
  %ctx553 = load i64, ptr %ctx, align 8, !dbg !233
  %e554 = load i64, ptr %e, align 8, !dbg !233
  %xm.ptr555 = inttoptr i64 %e554 to ptr, !dbg !233
  %fget556 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr555), !dbg !233
  %call557 = call i64 @List.len(i64 %fget556), !dbg !233
  %add558 = add i64 %call557, 1, !dbg !233
  %call559 = call i64 @resolve_guessed_method(i64 %ctx553, i64 %call541, i64 %call105, i64 %add558), !dbg !233
  %gmfn = alloca i64, align 8, !dbg !233
  store i64 %call559, ptr %gmfn, align 8, !dbg !233
    #dbg_declare(ptr %gmfn, !59, !DIExpression(), !234)
  %ctx560 = load i64, ptr %ctx, align 8, !dbg !228
  %e561 = load i64, ptr %e, align 8, !dbg !228
  %a.ptr562 = inttoptr i64 %ctx560 to ptr, !dbg !228
  %a.ptr563 = inttoptr i64 %r.nat552 to ptr, !dbg !228
  %a.ptr564 = inttoptr i64 %payload128 to ptr, !dbg !228
  %a.ptr565 = inttoptr i64 %e561 to ptr, !dbg !228
  %call566 = call i64 @codegen_method_call(ptr %a.ptr562, i64 %call559, ptr %a.ptr563, ptr %a.ptr564, ptr %a.ptr565), !dbg !228
  ret i64 %call566, !dbg !228

else547:                                          ; preds = %then533
  br label %merge548, !dbg !228

merge548:                                         ; preds = %else547
  br label %merge535, !dbg !228

then576:                                          ; preds = %merge535
  %a.ptr579 = inttoptr i64 %call105 to ptr, !dbg !235
  %call580 = call i64 @byte_at(ptr %a.ptr579, i64 0), !dbg !235
  %first_ch581 = alloca i64, align 8, !dbg !235
  store i64 %call580, ptr %first_ch581, align 8, !dbg !235
    #dbg_declare(ptr %first_ch581, !61, !DIExpression(), !236)
  %ge582 = icmp sge i64 %call580, 65, !dbg !235
  %ge.i64583 = zext i1 %ge582 to i64, !dbg !235
  %and.l584 = trunc i64 %ge.i64583 to i1, !dbg !235
  br i1 %and.l584, label %and.rhs585, label %and.merge586, !dbg !235

else577:                                          ; preds = %merge535
  br label %merge578, !dbg !237

merge578:                                         ; preds = %else577, %merge594
  %ifval694 = phi i64 [ 0, %merge594 ], [ 0, %else577 ], !dbg !237
  %ctx695 = load i64, ptr %ctx, align 8, !dbg !238
  %e696 = load i64, ptr %e, align 8, !dbg !238
  %xm.ptr697 = inttoptr i64 %e696 to ptr, !dbg !238
  %fget698 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr697), !dbg !238
  %call699 = call i64 @List.len(i64 %fget698), !dbg !238
  %call700 = call i64 @auto_declare_fn(i64 %ctx695, i64 %r.nat244, i64 %call699), !dbg !238
  %aqfn = alloca i64, align 8, !dbg !238
  store i64 %call700, ptr %aqfn, align 8, !dbg !238
    #dbg_declare(ptr %aqfn, !75, !DIExpression(), !239)
  %ctx701 = load i64, ptr %ctx, align 8, !dbg !123
  %e702 = load i64, ptr %e, align 8, !dbg !123
  %a.ptr703 = inttoptr i64 %ctx701 to ptr, !dbg !123
  %a.ptr704 = inttoptr i64 %r.nat244 to ptr, !dbg !123
  %a.ptr705 = inttoptr i64 %e702 to ptr, !dbg !123
  %call706 = call i64 @codegen_call_with_fn(ptr %a.ptr703, i64 %call700, ptr %a.ptr704, ptr %a.ptr705), !dbg !123
  ret i64 %call706, !dbg !123

and.rhs585:                                       ; preds = %then576
  %le587 = icmp sle i64 %call580, 90, !dbg !235
  %le.i64588 = zext i1 %le587 to i64, !dbg !235
  %and.r589 = trunc i64 %le.i64588 to i1, !dbg !235
  br label %and.merge586, !dbg !235

and.merge586:                                     ; preds = %and.rhs585, %then576
  %and590 = phi i64 [ 0, %then576 ], [ %le.i64588, %and.rhs585 ], !dbg !235
  %cond591 = trunc i64 %and590 to i1, !dbg !235
  br i1 %cond591, label %then592, label %else593, !dbg !235

then592:                                          ; preds = %and.merge586
  %call595 = call i64 @abi_is_typed(), !dbg !235
  %ne596 = icmp ne i64 %call595, 0, !dbg !235
  %ne.i64597 = zext i1 %ne596 to i64, !dbg !235
  %and.l598 = trunc i64 %ne.i64597 to i1, !dbg !235
  br i1 %and.l598, label %and.rhs599, label %and.merge600, !dbg !235

else593:                                          ; preds = %and.merge586
  br label %merge594, !dbg !237

merge594:                                         ; preds = %else593
  br label %merge578, !dbg !237

and.rhs599:                                       ; preds = %then592
  %ctx601 = load i64, ptr %ctx, align 8, !dbg !235
  %call602 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx601, i64 %call129), !dbg !235
  %ne603 = icmp ne i64 %call602, 0, !dbg !235
  %ne.i64604 = zext i1 %ne603 to i64, !dbg !235
  %or.l605 = trunc i64 %ne.i64604 to i1, !dbg !235
  br i1 %or.l605, label %or.merge607, label %or.rhs606, !dbg !235

and.merge600:                                     ; preds = %or.merge607, %then592
  %and612 = phi i64 [ 0, %then592 ], [ %or610, %or.merge607 ], !dbg !235
  %cond613 = trunc i64 %and612 to i1, !dbg !235
  br i1 %cond613, label %then614, label %else615, !dbg !235

or.rhs606:                                        ; preds = %and.rhs599
  %ctx608 = load i64, ptr %ctx, align 8, !dbg !235
  %call609 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx608, i64 %call129), !dbg !235
  br label %or.merge607, !dbg !235

or.merge607:                                      ; preds = %or.rhs606, %and.rhs599
  %or610 = phi i64 [ 1, %and.rhs599 ], [ %call609, %or.rhs606 ], !dbg !235
  %and.r611 = trunc i64 %or610 to i1, !dbg !235
  br label %and.merge600, !dbg !235

then614:                                          ; preds = %and.merge600
  %ctx617 = load i64, ptr %ctx, align 8, !dbg !240
  %call618 = call i64 @get_or_declare_fn(i64 %ctx617, i64 %r.nat244, i64 %call571), !dbg !240
  %ctor_fn619 = alloca i64, align 8, !dbg !240
  store i64 %call618, ptr %ctor_fn619, align 8, !dbg !240
    #dbg_declare(ptr %ctor_fn619, !62, !DIExpression(), !241)
  %ctx620 = load i64, ptr %ctx, align 8, !dbg !242
  %e621 = load i64, ptr %e, align 8, !dbg !242
  %xm.ptr622 = inttoptr i64 %e621 to ptr, !dbg !242
  %fget623 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr622), !dbg !242
  %idx624 = call i64 @List.__index(i64 %fget623, i64 0), !dbg !242
  %call625 = call i64 @codegen_expr(i64 %ctx620, i64 %idx624), !dbg !242
  %payload626 = alloca i64, align 8, !dbg !242
  store i64 %call625, ptr %payload626, align 8, !dbg !242
    #dbg_declare(ptr %payload626, !63, !DIExpression(), !243)
  %ctor_args627 = alloca i64, align 8, !dbg !244
  %call628 = call i64 @List.new(), !dbg !244
  store i64 %call628, ptr %ctor_args627, align 8, !dbg !244
    #dbg_declare(ptr %ctor_args627, !64, !DIExpression(), !245)
  %ctor_args629 = load i64, ptr %ctor_args627, align 8, !dbg !244
  %call630 = call i64 @List.push(i64 %ctor_args629, i64 %call625), !dbg !244
  %param_types631 = alloca i64, align 8, !dbg !246
  %call632 = call i64 @List.new(), !dbg !246
  store i64 %call632, ptr %param_types631, align 8, !dbg !246
    #dbg_declare(ptr %param_types631, !65, !DIExpression(), !247)
  %param_types633 = load i64, ptr %param_types631, align 8, !dbg !246
  %ctx634 = load i64, ptr %ctx, align 8, !dbg !246
  %a.ptr635 = inttoptr i64 %ctx634 to ptr, !dbg !246
  %call636 = call i64 @codegen_target_ty_size(ptr %a.ptr635), !dbg !246
  %call637 = call i64 @List.push(i64 %param_types633, i64 %call636), !dbg !246
  %ctx638 = load i64, ptr %ctx, align 8, !dbg !248
  %xm.ptr639 = inttoptr i64 %ctx638 to ptr, !dbg !248
  %fget640 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr639), !dbg !248
  %param_types641 = load i64, ptr %param_types631, align 8, !dbg !248
  %call642 = call i64 @vela_make_fn_type_typed(i64 %fget640, i64 %param_types641, i64 0), !dbg !248
  %ctor_ty643 = alloca i64, align 8, !dbg !248
  store i64 %call642, ptr %ctor_ty643, align 8, !dbg !248
    #dbg_declare(ptr %ctor_ty643, !66, !DIExpression(), !249)
  %ctx644 = load i64, ptr %ctx, align 8, !dbg !250
  %xm.ptr645 = inttoptr i64 %ctx644 to ptr, !dbg !250
  %fget646 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr645), !dbg !250
  %ctor_args647 = load i64, ptr %ctor_args627, align 8, !dbg !250
  %call648 = call i64 @vela_build_call(i64 %fget646, i64 %call642, i64 %call618, i64 %ctor_args647, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !250
  %ep649 = alloca i64, align 8, !dbg !250
  store i64 %call648, ptr %ep649, align 8, !dbg !250
    #dbg_declare(ptr %ep649, !67, !DIExpression(), !251)
  %ctx650 = load i64, ptr %ctx, align 8, !dbg !252
  %xm.ptr651 = inttoptr i64 %ctx650 to ptr, !dbg !252
  %fget652 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr651), !dbg !252
  %ctx653 = load i64, ptr %ctx, align 8, !dbg !252
  %a.ptr654 = inttoptr i64 %ctx653 to ptr, !dbg !252
  %call655 = call i64 @codegen_target_ty_size(ptr %a.ptr654), !dbg !252
  %call656 = call i64 @LLVMBuildPtrToInt(i64 %fget652, i64 %call648, i64 %call655, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !252
  ret i64 %call656, !dbg !252

else615:                                          ; preds = %and.merge600
  br label %merge616, !dbg !252

merge616:                                         ; preds = %else615
  %ctx657 = load i64, ptr %ctx, align 8, !dbg !253
  %call658 = call i64 @auto_declare_fn(i64 %ctx657, i64 %r.nat244, i64 0), !dbg !253
  %ctor_fn659 = alloca i64, align 8, !dbg !253
  store i64 %call658, ptr %ctor_fn659, align 8, !dbg !253
    #dbg_declare(ptr %ctor_fn659, !68, !DIExpression(), !254)
  %ctx660 = load i64, ptr %ctx, align 8, !dbg !255
  %a.ptr661 = inttoptr i64 %ctx660 to ptr, !dbg !255
  %call662 = call i64 @codegen_target_ty_size(ptr %a.ptr661), !dbg !255
  %call663 = call i64 @LLVMFunctionType(i64 %call662, i64 0, i64 0, i64 0), !dbg !255
  %ctor_ty664 = alloca i64, align 8, !dbg !255
  store i64 %call663, ptr %ctor_ty664, align 8, !dbg !255
    #dbg_declare(ptr %ctor_ty664, !69, !DIExpression(), !256)
  %no_args665 = alloca i64, align 8, !dbg !257
  %call666 = call i64 @List.new(), !dbg !257
  store i64 %call666, ptr %no_args665, align 8, !dbg !257
    #dbg_declare(ptr %no_args665, !70, !DIExpression(), !258)
  %ctx667 = load i64, ptr %ctx, align 8, !dbg !259
  %xm.ptr668 = inttoptr i64 %ctx667 to ptr, !dbg !259
  %fget669 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr668), !dbg !259
  %no_args670 = load i64, ptr %no_args665, align 8, !dbg !259
  %call671 = call i64 @vela_build_call(i64 %fget669, i64 %call663, i64 %call658, i64 %no_args670, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !259
  %tag_val672 = alloca i64, align 8, !dbg !259
  store i64 %call671, ptr %tag_val672, align 8, !dbg !259
    #dbg_declare(ptr %tag_val672, !71, !DIExpression(), !260)
  %ctx673 = load i64, ptr %ctx, align 8, !dbg !261
  %e674 = load i64, ptr %e, align 8, !dbg !261
  %xm.ptr675 = inttoptr i64 %e674 to ptr, !dbg !261
  %fget676 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr675), !dbg !261
  %idx677 = call i64 @List.__index(i64 %fget676, i64 0), !dbg !261
  %call678 = call i64 @codegen_expr(i64 %ctx673, i64 %idx677), !dbg !261
  %payload679 = alloca i64, align 8, !dbg !261
  store i64 %call678, ptr %payload679, align 8, !dbg !261
    #dbg_declare(ptr %payload679, !72, !DIExpression(), !262)
  %ctx680 = load i64, ptr %ctx, align 8, !dbg !263
  %a.ptr681 = inttoptr i64 %ctx680 to ptr, !dbg !263
  %call682 = call i64 @codegen_target_ty_size(ptr %a.ptr681), !dbg !263
  %call683 = call i64 @LLVMConstInt(i64 %call682, i64 8, i64 0), !dbg !263
  %eight684 = alloca i64, align 8, !dbg !263
  store i64 %call683, ptr %eight684, align 8, !dbg !263
    #dbg_declare(ptr %eight684, !73, !DIExpression(), !264)
  %ctx685 = load i64, ptr %ctx, align 8, !dbg !265
  %xm.ptr686 = inttoptr i64 %ctx685 to ptr, !dbg !265
  %fget687 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr686), !dbg !265
  %call688 = call i64 @LLVMBuildShl(i64 %fget687, i64 %call678, i64 %call683, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !265
  %shifted689 = alloca i64, align 8, !dbg !265
  store i64 %call688, ptr %shifted689, align 8, !dbg !265
    #dbg_declare(ptr %shifted689, !74, !DIExpression(), !266)
  %ctx690 = load i64, ptr %ctx, align 8, !dbg !237
  %xm.ptr691 = inttoptr i64 %ctx690 to ptr, !dbg !237
  %fget692 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr691), !dbg !237
  %call693 = call i64 @LLVMBuildOr(i64 %fget692, i64 %call688, i64 %call671, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !237
  ret i64 %call693, !dbg !237

match.arm707:                                     ; preds = %match.next125
  %call708 = call i64 @FieldExpr.__field_get_x(i64 %payload104), !dbg !267
  %chain_recv = alloca i64, align 8, !dbg !267
  store i64 %call708, ptr %chain_recv, align 8, !dbg !267
    #dbg_declare(ptr %chain_recv, !76, !DIExpression(), !268)
  %ctx709 = load i64, ptr %ctx, align 8, !dbg !267
  %call710 = call i64 @expr_is_string(i64 %ctx709, i64 %call708), !dbg !267
  %cond711 = trunc i64 %call710 to i1, !dbg !267
  br i1 %cond711, label %then712, label %else713, !dbg !267

then712:                                          ; preds = %match.arm707
  %ctx715 = load i64, ptr %ctx, align 8, !dbg !269
  %e716 = load i64, ptr %e, align 8, !dbg !269
  %xm.ptr717 = inttoptr i64 %e716 to ptr, !dbg !269
  %fget718 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr717), !dbg !269
  %call719 = call i64 @List.len(i64 %fget718), !dbg !269
  %add720 = add i64 %call719, 1, !dbg !269
  %call721 = call i64 @get_or_declare_fn(i64 %ctx715, i64 %call105, i64 %add720), !dbg !269
  %str_fn = alloca i64, align 8, !dbg !269
  store i64 %call721, ptr %str_fn, align 8, !dbg !269
    #dbg_declare(ptr %str_fn, !77, !DIExpression(), !270)
  %ctx722 = load i64, ptr %ctx, align 8, !dbg !271
  %e723 = load i64, ptr %e, align 8, !dbg !271
  %a.ptr724 = inttoptr i64 %ctx722 to ptr, !dbg !271
  %a.ptr725 = inttoptr i64 %call105 to ptr, !dbg !271
  %a.ptr726 = inttoptr i64 %call708 to ptr, !dbg !271
  %a.ptr727 = inttoptr i64 %e723 to ptr, !dbg !271
  %call728 = call i64 @codegen_method_call_expr(ptr %a.ptr724, i64 %call721, ptr %a.ptr725, ptr %a.ptr726, ptr %a.ptr727), !dbg !271
  ret i64 %call728, !dbg !271

else713:                                          ; preds = %match.arm707
  br label %merge714, !dbg !271

merge714:                                         ; preds = %else713
  %ctx729 = load i64, ptr %ctx, align 8, !dbg !272
  %call730 = call i64 @infer_field_expr_type(i64 %ctx729, i64 %call708), !dbg !272
  %chain_type = alloca i64, align 8, !dbg !272
  store i64 %call730, ptr %chain_type, align 8, !dbg !272
    #dbg_declare(ptr %chain_type, !78, !DIExpression(), !273)
  %call731 = call i64 @__expr_str_eq(i64 %call730, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !272
  %not.cmp732 = icmp eq i64 %call731, 0, !dbg !272
  %not733 = zext i1 %not.cmp732 to i64, !dbg !272
  %cond734 = trunc i64 %not733 to i1, !dbg !272
  br i1 %cond734, label %then735, label %else736, !dbg !272

then735:                                          ; preds = %merge714
  %call738 = call i64 @__expr_str_eq(i64 %call730, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !272
  %cond739 = trunc i64 %call738 to i1, !dbg !272
  br i1 %cond739, label %then740, label %else741, !dbg !272

else736:                                          ; preds = %merge714
  br label %merge737, !dbg !274

merge737:                                         ; preds = %else736
  %ctx775 = load i64, ptr %ctx, align 8, !dbg !275
  %e776 = load i64, ptr %e, align 8, !dbg !275
  %xm.ptr777 = inttoptr i64 %e776 to ptr, !dbg !275
  %fget778 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr777), !dbg !275
  %call779 = call i64 @List.len(i64 %fget778), !dbg !275
  %call780 = call i64 @guess_receiver_type(i64 %ctx775, i64 %call105, i64 %call779), !dbg !275
  %chain_guess = alloca i64, align 8, !dbg !275
  store i64 %call780, ptr %chain_guess, align 8, !dbg !275
    #dbg_declare(ptr %chain_guess, !82, !DIExpression(), !276)
  %call781 = call i64 @__expr_str_eq(i64 %call780, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !275
  %not.cmp782 = icmp eq i64 %call781, 0, !dbg !275
  %not783 = zext i1 %not.cmp782 to i64, !dbg !275
  %cond784 = trunc i64 %not783 to i1, !dbg !275
  br i1 %cond784, label %then785, label %else786, !dbg !275

then740:                                          ; preds = %then735
  %ctx743 = load i64, ptr %ctx, align 8, !dbg !277
  %e744 = load i64, ptr %e, align 8, !dbg !277
  %xm.ptr745 = inttoptr i64 %e744 to ptr, !dbg !277
  %fget746 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr745), !dbg !277
  %call747 = call i64 @List.len(i64 %fget746), !dbg !277
  %add748 = add i64 %call747, 1, !dbg !277
  %call749 = call i64 @get_or_declare_fn(i64 %ctx743, i64 %call105, i64 %add748), !dbg !277
  %cstr_fn = alloca i64, align 8, !dbg !277
  store i64 %call749, ptr %cstr_fn, align 8, !dbg !277
    #dbg_declare(ptr %cstr_fn, !79, !DIExpression(), !278)
  %ctx750 = load i64, ptr %ctx, align 8, !dbg !279
  %e751 = load i64, ptr %e, align 8, !dbg !279
  %a.ptr752 = inttoptr i64 %ctx750 to ptr, !dbg !279
  %a.ptr753 = inttoptr i64 %call105 to ptr, !dbg !279
  %a.ptr754 = inttoptr i64 %call708 to ptr, !dbg !279
  %a.ptr755 = inttoptr i64 %e751 to ptr, !dbg !279
  %call756 = call i64 @codegen_method_call_expr(ptr %a.ptr752, i64 %call749, ptr %a.ptr753, ptr %a.ptr754, ptr %a.ptr755), !dbg !279
  ret i64 %call756, !dbg !279

else741:                                          ; preds = %then735
  br label %merge742, !dbg !279

merge742:                                         ; preds = %else741
  %a.ptr757 = inttoptr i64 %call730 to ptr, !dbg !280
  %a.ptr758 = inttoptr i64 %call105 to ptr, !dbg !280
  %call759 = call ptr @vela_str_concat3(ptr %a.ptr757, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr %a.ptr758), !dbg !280
  %r.nat760 = ptrtoint ptr %call759 to i64, !dbg !280
  %ct_method = alloca i64, align 8, !dbg !280
  store i64 %r.nat760, ptr %ct_method, align 8, !dbg !280
    #dbg_declare(ptr %ct_method, !80, !DIExpression(), !281)
  %ctx761 = load i64, ptr %ctx, align 8, !dbg !282
  %e762 = load i64, ptr %e, align 8, !dbg !282
  %xm.ptr763 = inttoptr i64 %e762 to ptr, !dbg !282
  %fget764 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr763), !dbg !282
  %call765 = call i64 @List.len(i64 %fget764), !dbg !282
  %add766 = add i64 %call765, 1, !dbg !282
  %call767 = call i64 @get_or_declare_fn(i64 %ctx761, i64 %r.nat760, i64 %add766), !dbg !282
  %ct_fn = alloca i64, align 8, !dbg !282
  store i64 %call767, ptr %ct_fn, align 8, !dbg !282
    #dbg_declare(ptr %ct_fn, !81, !DIExpression(), !283)
  %ctx768 = load i64, ptr %ctx, align 8, !dbg !274
  %e769 = load i64, ptr %e, align 8, !dbg !274
  %a.ptr770 = inttoptr i64 %ctx768 to ptr, !dbg !274
  %a.ptr771 = inttoptr i64 %r.nat760 to ptr, !dbg !274
  %a.ptr772 = inttoptr i64 %call708 to ptr, !dbg !274
  %a.ptr773 = inttoptr i64 %e769 to ptr, !dbg !274
  %call774 = call i64 @codegen_method_call_expr(ptr %a.ptr770, i64 %call767, ptr %a.ptr771, ptr %a.ptr772, ptr %a.ptr773), !dbg !274
  ret i64 %call774, !dbg !274

then785:                                          ; preds = %merge737
  %a.ptr788 = inttoptr i64 %call780 to ptr, !dbg !284
  %a.ptr789 = inttoptr i64 %call105 to ptr, !dbg !284
  %call790 = call ptr @vela_str_concat3(ptr %a.ptr788, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr %a.ptr789), !dbg !284
  %r.nat791 = ptrtoint ptr %call790 to i64, !dbg !284
  %chain_method = alloca i64, align 8, !dbg !284
  store i64 %r.nat791, ptr %chain_method, align 8, !dbg !284
    #dbg_declare(ptr %chain_method, !83, !DIExpression(), !285)
  %ctx792 = load i64, ptr %ctx, align 8, !dbg !286
  %e793 = load i64, ptr %e, align 8, !dbg !286
  %xm.ptr794 = inttoptr i64 %e793 to ptr, !dbg !286
  %fget795 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr794), !dbg !286
  %call796 = call i64 @List.len(i64 %fget795), !dbg !286
  %add797 = add i64 %call796, 1, !dbg !286
  %call798 = call i64 @resolve_guessed_method(i64 %ctx792, i64 %call780, i64 %call105, i64 %add797), !dbg !286
  %chain_mfn = alloca i64, align 8, !dbg !286
  store i64 %call798, ptr %chain_mfn, align 8, !dbg !286
    #dbg_declare(ptr %chain_mfn, !84, !DIExpression(), !287)
  %ctx799 = load i64, ptr %ctx, align 8, !dbg !288
  %e800 = load i64, ptr %e, align 8, !dbg !288
  %a.ptr801 = inttoptr i64 %ctx799 to ptr, !dbg !288
  %a.ptr802 = inttoptr i64 %r.nat791 to ptr, !dbg !288
  %a.ptr803 = inttoptr i64 %call708 to ptr, !dbg !288
  %a.ptr804 = inttoptr i64 %e800 to ptr, !dbg !288
  %call805 = call i64 @codegen_method_call_expr(ptr %a.ptr801, i64 %call798, ptr %a.ptr802, ptr %a.ptr803, ptr %a.ptr804), !dbg !288
  ret i64 %call805, !dbg !288

else786:                                          ; preds = %merge737
  br label %merge787, !dbg !288

merge787:                                         ; preds = %else786
  %ctx806 = load i64, ptr %ctx, align 8, !dbg !289
  %e807 = load i64, ptr %e, align 8, !dbg !289
  %xm.ptr808 = inttoptr i64 %e807 to ptr, !dbg !289
  %fget809 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr808), !dbg !289
  %call810 = call i64 @List.len(i64 %fget809), !dbg !289
  %call811 = call i64 @auto_declare_fn(i64 %ctx806, i64 %call105, i64 %call810), !dbg !289
  %chain_fn = alloca i64, align 8, !dbg !289
  store i64 %call811, ptr %chain_fn, align 8, !dbg !289
    #dbg_declare(ptr %chain_fn, !85, !DIExpression(), !290)
  %ctx812 = load i64, ptr %ctx, align 8, !dbg !114
  %e813 = load i64, ptr %e, align 8, !dbg !114
  %a.ptr814 = inttoptr i64 %ctx812 to ptr, !dbg !114
  %a.ptr815 = inttoptr i64 %call105 to ptr, !dbg !114
  %a.ptr816 = inttoptr i64 %e813 to ptr, !dbg !114
  %call817 = call i64 @codegen_call_with_fn(ptr %a.ptr814, i64 %call811, ptr %a.ptr815, ptr %a.ptr816), !dbg !114
  ret i64 %call817, !dbg !114

match.arm819:                                     ; preds = %match.next101
  br label %match.end94, !dbg !114

then830:                                          ; preds = %match.end94
  %e833 = load i64, ptr %e, align 8, !dbg !115
  %xm.ptr834 = inttoptr i64 %e833 to ptr, !dbg !115
  %fget835 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr834), !dbg !115
  %match.res836 = alloca i64, align 8, !dbg !115
  store i64 0, ptr %match.res836, align 8, !dbg !115
  %is.null837 = icmp eq i64 %fget835, 0, !dbg !115
  br i1 %is.null837, label %tag.null839, label %tag.gep838, !dbg !115

else831:                                          ; preds = %match.end94
  br label %merge832, !dbg !291

merge832:                                         ; preds = %else831, %match.end847
  %ifval874 = phi i64 [ %match.val873, %match.end847 ], [ 0, %else831 ], !dbg !291
  %e875 = load i64, ptr %e, align 8, !dbg !292
  %xm.ptr876 = inttoptr i64 %e875 to ptr, !dbg !292
  %fget877 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr876), !dbg !292
  %args878 = alloca i64, align 8, !dbg !292
  store i64 %fget877, ptr %args878, align 8, !dbg !292
    #dbg_declare(ptr %args878, !88, !DIExpression(), !293)
  %call879 = call i64 @List.len(i64 %fget877), !dbg !294
  %arg_count880 = alloca i64, align 8, !dbg !294
  store i64 %call879, ptr %arg_count880, align 8, !dbg !294
    #dbg_declare(ptr %arg_count880, !89, !DIExpression(), !295)
  %arg_vals = alloca i64, align 8, !dbg !296
  %call881 = call i64 @List.new(), !dbg !296
  store i64 %call881, ptr %arg_vals, align 8, !dbg !296
    #dbg_declare(ptr %arg_vals, !90, !DIExpression(), !297)
  %ai = alloca i64, align 8, !dbg !298
  store i64 0, ptr %ai, align 8, !dbg !298
  br label %for.cond, !dbg !298

tag.gep838:                                       ; preds = %then830
  %subj.ptr841 = inttoptr i64 %fget835 to ptr, !dbg !115
  %tag.ptr842 = getelementptr inbounds nuw %Expr, ptr %subj.ptr841, i32 0, i32 0, !dbg !115
  %tag.i8843 = load i8, ptr %tag.ptr842, align 1, !dbg !115
  %tag.ext844 = zext i8 %tag.i8843 to i64, !dbg !115
  br label %tag.done840, !dbg !115

tag.null839:                                      ; preds = %then830
  %tag.mask845 = and i64 %fget835, 255, !dbg !115
  br label %tag.done840, !dbg !115

tag.done840:                                      ; preds = %tag.null839, %tag.gep838
  %tag846 = phi i64 [ %tag.ext844, %tag.gep838 ], [ %tag.mask845, %tag.null839 ], !dbg !115
  %ctor.ptr849 = call ptr @Expr.Ident(), !dbg !115
  %ctag.ptr850 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr849, i32 0, i32 0, !dbg !115
  %ctag.i8851 = load i8, ptr %ctag.ptr850, align 1, !dbg !115
  %ctag852 = zext i8 %ctag.i8851 to i64, !dbg !115
  %match.cmp853 = icmp eq i64 %tag846, %ctag852, !dbg !115
  br i1 %match.cmp853, label %match.arm848, label %match.next854, !dbg !115

match.end847:                                     ; preds = %match.arm848
  %match.val873 = load i64, ptr %match.res836, align 8, !dbg !291
  br label %merge832, !dbg !291

match.arm848:                                     ; preds = %tag.done840
  %subj.ptr2855 = inttoptr i64 %fget835 to ptr, !dbg !115
  %pay.ptr856 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2855, i32 0, i32 1, !dbg !115
  %payload857 = load i64, ptr %pay.ptr856, align 8, !dbg !115
  %call858 = call i64 @IdentExpr.__field_get_name(i64 %payload857), !dbg !299
  %fn_name859 = alloca i64, align 8, !dbg !299
  store i64 %call858, ptr %fn_name859, align 8, !dbg !299
    #dbg_declare(ptr %fn_name859, !87, !DIExpression(), !300)
  %ctx860 = load i64, ptr %ctx, align 8, !dbg !301
  %e861 = load i64, ptr %e, align 8, !dbg !301
  %xm.ptr862 = inttoptr i64 %e861 to ptr, !dbg !301
  %fget863 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr862), !dbg !301
  %call864 = call i64 @List.len(i64 %fget863), !dbg !301
  %call865 = call i64 @auto_declare_fn(i64 %ctx860, i64 %call858, i64 %call864), !dbg !301
  store i64 %call865, ptr %callee, align 8, !dbg !301
  store i64 %call865, ptr %match.res836, align 8, !dbg !301
  br label %match.end847, !dbg !301

match.next854:                                    ; preds = %tag.done840
  br label %match.arm866, !dbg !301

match.arm866:                                     ; preds = %match.next854
  %ctx867 = load i64, ptr %ctx, align 8, !dbg !301
  %call868 = call i64 @CodegenCtx.error(i64 %ctx867, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !301
  %ctx869 = load i64, ptr %ctx, align 8, !dbg !291
  %a.ptr870 = inttoptr i64 %ctx869 to ptr, !dbg !291
  %call871 = call i64 @codegen_target_ty_size(ptr %a.ptr870), !dbg !291
  %call872 = call i64 @LLVMConstInt(i64 %call871, i64 0, i64 0), !dbg !291
  ret i64 %call872, !dbg !291

for.cond:                                         ; preds = %for.inc, %merge832
  %i = load i64, ptr %ai, align 8, !dbg !298
  %cmp = icmp slt i64 %i, %call879, !dbg !298
  br i1 %cmp, label %for.body, label %for.end, !dbg !298

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !302
  %ctx882 = load i64, ptr %ctx, align 8, !dbg !302
  %ai883 = load i64, ptr %ai, align 8, !dbg !302
  %idx884 = call i64 @List.__index(i64 %fget877, i64 %ai883), !dbg !302
  %call885 = call i64 @codegen_expr(i64 %ctx882, i64 %idx884), !dbg !302
  store i64 %call885, ptr %arg_val, align 8, !dbg !302
    #dbg_declare(ptr %arg_val, !91, !DIExpression(), !303)
  %arg_val886 = load i64, ptr %arg_val, align 8, !dbg !302
  %eq887 = icmp eq i64 %arg_val886, 0, !dbg !302
  %eq.i64888 = zext i1 %eq887 to i64, !dbg !302
  %cond889 = trunc i64 %eq.i64888 to i1, !dbg !302
  br i1 %cond889, label %then890, label %else891, !dbg !302

for.inc:                                          ; preds = %merge892
  %i.cur = load i64, ptr %ai, align 8, !dbg !304
  %i.next = add i64 %i.cur, 1, !dbg !304
  store i64 %i.next, ptr %ai, align 8, !dbg !304
  br label %for.cond, !dbg !304

for.end:                                          ; preds = %for.cond
  %call901 = call i64 @abi_is_typed(), !dbg !304
  %ne902 = icmp ne i64 %call901, 0, !dbg !304
  %ne.i64903 = zext i1 %ne902 to i64, !dbg !304
  %cond904 = trunc i64 %ne.i64903 to i1, !dbg !304
  br i1 %cond904, label %then905, label %else906, !dbg !304

then890:                                          ; preds = %for.body
  %ctx893 = load i64, ptr %ctx, align 8, !dbg !304
  %a.ptr894 = inttoptr i64 %ctx893 to ptr, !dbg !304
  %call895 = call i64 @codegen_target_ty_size(ptr %a.ptr894), !dbg !304
  %call896 = call i64 @LLVMConstInt(i64 %call895, i64 0, i64 0), !dbg !304
  store i64 %call896, ptr %arg_val, align 8, !dbg !304
  br label %merge892, !dbg !304

else891:                                          ; preds = %for.body
  br label %merge892, !dbg !304

merge892:                                         ; preds = %else891, %then890
  %ifval897 = phi i64 [ %call896, %then890 ], [ 0, %else891 ], !dbg !304
  %arg_vals898 = load i64, ptr %arg_vals, align 8, !dbg !304
  %arg_val899 = load i64, ptr %arg_val, align 8, !dbg !304
  %call900 = call i64 @List.push(i64 %arg_vals898, i64 %arg_val899), !dbg !304
  br label %for.inc, !dbg !304

then905:                                          ; preds = %for.end
  %callee_name = alloca ptr, align 8, !dbg !305
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %callee_name, align 8, !dbg !305
    #dbg_declare(ptr %callee_name, !92, !DIExpression(), !306)
  %e908 = load i64, ptr %e, align 8, !dbg !305
  %xm.ptr909 = inttoptr i64 %e908 to ptr, !dbg !305
  %fget910 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr909), !dbg !305
  %match.res911 = alloca i64, align 8, !dbg !305
  store i64 0, ptr %match.res911, align 8, !dbg !305
  %is.null912 = icmp eq i64 %fget910, 0, !dbg !305
  br i1 %is.null912, label %tag.null914, label %tag.gep913, !dbg !305

else906:                                          ; preds = %for.end
  br label %merge907, !dbg !307

merge907:                                         ; preds = %else906, %merge1090
  %ifval1106 = phi i64 [ %ifval1105, %merge1090 ], [ 0, %else906 ], !dbg !307
  %ctx1107 = load i64, ptr %ctx, align 8, !dbg !308
  %a.ptr1108 = inttoptr i64 %ctx1107 to ptr, !dbg !308
  %call1109 = call i64 @codegen_target_ty_size(ptr %a.ptr1108), !dbg !308
  %ctx1110 = load i64, ptr %ctx, align 8, !dbg !308
  %a.ptr1111 = inttoptr i64 %ctx1110 to ptr, !dbg !308
  %call1112 = call i64 @codegen_target_ty_size(ptr %a.ptr1111), !dbg !308
  %call1113 = call i64 @vela_make_fn_type_i64(i64 %call1109, i64 %call1112, i64 %call879, i64 0), !dbg !308
  %fn_ty = alloca i64, align 8, !dbg !308
  store i64 %call1113, ptr %fn_ty, align 8, !dbg !308
    #dbg_declare(ptr %fn_ty, !101, !DIExpression(), !309)
  %ctx1114 = load i64, ptr %ctx, align 8, !dbg !310
  %xm.ptr1115 = inttoptr i64 %ctx1114 to ptr, !dbg !310
  %fget1116 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1115), !dbg !310
  %callee1117 = load i64, ptr %callee, align 8, !dbg !310
  %arg_vals1118 = load i64, ptr %arg_vals, align 8, !dbg !310
  %call1119 = call i64 @vela_build_call(i64 %fget1116, i64 %call1113, i64 %callee1117, i64 %arg_vals1118, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !310
  ret i64 %call1119, !dbg !310

tag.gep913:                                       ; preds = %then905
  %subj.ptr916 = inttoptr i64 %fget910 to ptr, !dbg !305
  %tag.ptr917 = getelementptr inbounds nuw %Expr, ptr %subj.ptr916, i32 0, i32 0, !dbg !305
  %tag.i8918 = load i8, ptr %tag.ptr917, align 1, !dbg !305
  %tag.ext919 = zext i8 %tag.i8918 to i64, !dbg !305
  br label %tag.done915, !dbg !305

tag.null914:                                      ; preds = %then905
  %tag.mask920 = and i64 %fget910, 255, !dbg !305
  br label %tag.done915, !dbg !305

tag.done915:                                      ; preds = %tag.null914, %tag.gep913
  %tag921 = phi i64 [ %tag.ext919, %tag.gep913 ], [ %tag.mask920, %tag.null914 ], !dbg !305
  %ctor.ptr924 = call ptr @Expr.Ident(), !dbg !305
  %ctag.ptr925 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr924, i32 0, i32 0, !dbg !305
  %ctag.i8926 = load i8, ptr %ctag.ptr925, align 1, !dbg !305
  %ctag927 = zext i8 %ctag.i8926 to i64, !dbg !305
  %match.cmp928 = icmp eq i64 %tag921, %ctag927, !dbg !305
  br i1 %match.cmp928, label %match.arm923, label %match.next929, !dbg !305

match.end922:                                     ; preds = %match.arm934, %match.arm923
  %match.val935 = load i64, ptr %match.res911, align 8, !dbg !311
  %callee_name936 = load ptr, ptr %callee_name, align 8, !dbg !311
  %v.i64 = ptrtoint ptr %callee_name936 to i64, !dbg !311
  %call937 = call i64 @__expr_str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !311
  %not.cmp938 = icmp eq i64 %call937, 0, !dbg !311
  %not939 = zext i1 %not.cmp938 to i64, !dbg !311
  %cond940 = trunc i64 %not939 to i1, !dbg !311
  br i1 %cond940, label %then941, label %else942, !dbg !311

match.arm923:                                     ; preds = %tag.done915
  %subj.ptr2930 = inttoptr i64 %fget910 to ptr, !dbg !305
  %pay.ptr931 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2930, i32 0, i32 1, !dbg !305
  %payload932 = load i64, ptr %pay.ptr931, align 8, !dbg !305
  %call933 = call i64 @IdentExpr.__field_get_name(i64 %payload932), !dbg !311
  store i64 %call933, ptr %callee_name, align 8, !dbg !311
  store i64 %call933, ptr %match.res911, align 8, !dbg !311
  br label %match.end922, !dbg !311

match.next929:                                    ; preds = %tag.done915
  br label %match.arm934, !dbg !311

match.arm934:                                     ; preds = %match.next929
  br label %match.end922, !dbg !311

then941:                                          ; preds = %match.end922
  %ctx944 = load i64, ptr %ctx, align 8, !dbg !312
  %callee_name945 = load ptr, ptr %callee_name, align 8, !dbg !312
  %v.i64946 = ptrtoint ptr %callee_name945 to i64, !dbg !312
  %call947 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx944, i64 %v.i64946), !dbg !312
  %typed_fn_ty = alloca i64, align 8, !dbg !312
  store i64 %call947, ptr %typed_fn_ty, align 8, !dbg !312
    #dbg_declare(ptr %typed_fn_ty, !93, !DIExpression(), !313)
  %ne948 = icmp ne i64 %call947, 0, !dbg !312
  %ne.i64949 = zext i1 %ne948 to i64, !dbg !312
  %cond950 = trunc i64 %ne.i64949 to i1, !dbg !312
  br i1 %cond950, label %then951, label %else952, !dbg !312

else942:                                          ; preds = %match.end922
  br label %merge943, !dbg !314

merge943:                                         ; preds = %else942, %merge953
  %ifval1083 = phi i64 [ 0, %merge953 ], [ 0, %else942 ], !dbg !314
  %callee1084 = load i64, ptr %callee, align 8, !dbg !314
  %ne1085 = icmp ne i64 %callee1084, 0, !dbg !314
  %ne.i641086 = zext i1 %ne1085 to i64, !dbg !314
  %cond1087 = trunc i64 %ne.i641086 to i1, !dbg !314
  br i1 %cond1087, label %then1088, label %else1089, !dbg !314

then951:                                          ; preds = %then941
  %typed_args = alloca i64, align 8, !dbg !315
  %call954 = call i64 @List.new(), !dbg !315
  store i64 %call954, ptr %typed_args, align 8, !dbg !315
    #dbg_declare(ptr %typed_args, !94, !DIExpression(), !316)
  %ti = alloca i64, align 8, !dbg !317
  store i64 0, ptr %ti, align 8, !dbg !317
  br label %for.cond955, !dbg !317

else952:                                          ; preds = %then941
  br label %merge953, !dbg !314

merge953:                                         ; preds = %else952
  br label %merge943, !dbg !314

for.cond955:                                      ; preds = %for.inc957, %then951
  %i959 = load i64, ptr %ti, align 8, !dbg !317
  %cmp960 = icmp slt i64 %i959, %call879, !dbg !317
  br i1 %cmp960, label %for.body956, label %for.end958, !dbg !317

for.body956:                                      ; preds = %for.cond955
  %ti961 = load i64, ptr %ti, align 8, !dbg !317
  %ge962 = icmp sge i64 %ti961, 10, !dbg !317
  %ge.i64963 = zext i1 %ge962 to i64, !dbg !317
  %cond964 = trunc i64 %ge.i64963 to i1, !dbg !317
  br i1 %cond964, label %then965, label %else966, !dbg !317

for.inc957:                                       ; preds = %merge967
  %i.cur1029 = load i64, ptr %ti, align 8, !dbg !318
  %i.next1030 = add i64 %i.cur1029, 1, !dbg !318
  store i64 %i.next1030, ptr %ti, align 8, !dbg !318
  br label %for.cond955, !dbg !318

for.end958:                                       ; preds = %for.cond955
  %ctx1031 = load i64, ptr %ctx, align 8, !dbg !319
  %callee_name1032 = load ptr, ptr %callee_name, align 8, !dbg !319
  %v.i641033 = ptrtoint ptr %callee_name1032 to i64, !dbg !319
  %call1034 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx1031, i64 %v.i641033), !dbg !319
  %ret_type = alloca i64, align 8, !dbg !319
  store i64 %call1034, ptr %ret_type, align 8, !dbg !319
    #dbg_declare(ptr %ret_type, !97, !DIExpression(), !320)
  %call_name = alloca ptr, align 8, !dbg !321
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !321
    #dbg_declare(ptr %call_name, !98, !DIExpression(), !322)
  %streq1035 = call i64 @str_eq(i64 %call1034, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !321
  %or.l1036 = trunc i64 %streq1035 to i1, !dbg !321
  br i1 %or.l1036, label %or.merge1038, label %or.rhs1037, !dbg !321

then965:                                          ; preds = %for.body956
  %typed_args968 = load i64, ptr %typed_args, align 8, !dbg !317
  %arg_vals969 = load i64, ptr %arg_vals, align 8, !dbg !317
  %ti970 = load i64, ptr %ti, align 8, !dbg !317
  %idx971 = call i64 @List.__index(i64 %arg_vals969, i64 %ti970), !dbg !317
  %call972 = call i64 @List.push(i64 %typed_args968, i64 %idx971), !dbg !317
  br label %merge967, !dbg !317

else966:                                          ; preds = %for.body956
  %callee_name973 = load ptr, ptr %callee_name, align 8, !dbg !323
  %v.i64974 = ptrtoint ptr %callee_name973 to i64, !dbg !323
  %ti975 = load i64, ptr %ti, align 8, !dbg !323
  %call976 = call ptr @digit_str(i64 %ti975), !dbg !323
  %r.nat977 = ptrtoint ptr %call976 to i64, !dbg !323
  %a.ptr978 = inttoptr i64 %v.i64974 to ptr, !dbg !323
  %a.ptr979 = inttoptr i64 %r.nat977 to ptr, !dbg !323
  %call980 = call ptr @vela_str_concat3(ptr %a.ptr978, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), ptr %a.ptr979), !dbg !323
  %r.nat981 = ptrtoint ptr %call980 to i64, !dbg !323
  %pkey = alloca i64, align 8, !dbg !323
  store i64 %r.nat981, ptr %pkey, align 8, !dbg !323
    #dbg_declare(ptr %pkey, !95, !DIExpression(), !324)
  %ctx982 = load i64, ptr %ctx, align 8, !dbg !318
  %call983 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx982, i64 %r.nat981), !dbg !318
  %ptype = alloca i64, align 8, !dbg !318
  store i64 %call983, ptr %ptype, align 8, !dbg !318
    #dbg_declare(ptr %ptype, !96, !DIExpression(), !325)
  %streq = call i64 @str_eq(i64 %call983, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !318
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !318
  %strne = zext i1 %strne.cmp to i64, !dbg !318
  %cond984 = trunc i64 %strne to i1, !dbg !318
  br i1 %cond984, label %then985, label %else986, !dbg !318

merge967:                                         ; preds = %merge987, %then965
  %ifval1028 = phi i64 [ %call972, %then965 ], [ %ifval1027, %merge987 ], !dbg !318
  br label %for.inc957, !dbg !318

then985:                                          ; preds = %else966
  %typed_args988 = load i64, ptr %typed_args, align 8, !dbg !318
  %ctx989 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr990 = inttoptr i64 %ctx989 to ptr, !dbg !318
  %fget991 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr990), !dbg !318
  %arg_vals992 = load i64, ptr %arg_vals, align 8, !dbg !318
  %ti993 = load i64, ptr %ti, align 8, !dbg !318
  %idx994 = call i64 @List.__index(i64 %arg_vals992, i64 %ti993), !dbg !318
  %ctx995 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr996 = inttoptr i64 %ctx995 to ptr, !dbg !318
  %fget997 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr996), !dbg !318
  %ctx998 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr999 = inttoptr i64 %ctx998 to ptr, !dbg !318
  %fget1000 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr999), !dbg !318
  %ctx1001 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr1002 = inttoptr i64 %ctx1001 to ptr, !dbg !318
  %fget1003 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr1002), !dbg !318
  %ctx1004 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr1005 = inttoptr i64 %ctx1004 to ptr, !dbg !318
  %fget1006 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr1005), !dbg !318
  %ctx1007 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr1008 = inttoptr i64 %ctx1007 to ptr, !dbg !318
  %fget1009 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr1008), !dbg !318
  %ctx1010 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr1011 = inttoptr i64 %ctx1010 to ptr, !dbg !318
  %fget1012 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr1011), !dbg !318
  %ctx1013 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr1014 = inttoptr i64 %ctx1013 to ptr, !dbg !318
  %fget1015 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr1014), !dbg !318
  %ctx1016 = load i64, ptr %ctx, align 8, !dbg !318
  %a.ptr1017 = inttoptr i64 %ctx1016 to ptr, !dbg !318
  %call1018 = call i64 @codegen_target_ptr_bits(ptr %a.ptr1017), !dbg !318
  %a.ptr1019 = inttoptr i64 %call983 to ptr, !dbg !318
  %call1020 = call i64 @i64_to_typed_arg(i64 %fget991, i64 %idx994, ptr %a.ptr1019, i64 %fget997, i64 %fget1000, i64 %fget1003, i64 %fget1006, i64 %fget1009, i64 %fget1012, i64 %fget1015, i64 %call1018), !dbg !318
  %call1021 = call i64 @List.push(i64 %typed_args988, i64 %call1020), !dbg !318
  br label %merge987, !dbg !318

else986:                                          ; preds = %else966
  %typed_args1022 = load i64, ptr %typed_args, align 8, !dbg !318
  %arg_vals1023 = load i64, ptr %arg_vals, align 8, !dbg !318
  %ti1024 = load i64, ptr %ti, align 8, !dbg !318
  %idx1025 = call i64 @List.__index(i64 %arg_vals1023, i64 %ti1024), !dbg !318
  %call1026 = call i64 @List.push(i64 %typed_args1022, i64 %idx1025), !dbg !318
  br label %merge987, !dbg !318

merge987:                                         ; preds = %else986, %then985
  %ifval1027 = phi i64 [ %call1021, %then985 ], [ %call1026, %else986 ], !dbg !318
  br label %merge967, !dbg !318

or.rhs1037:                                       ; preds = %for.end958
  %streq1039 = call i64 @str_eq(i64 %call1034, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !321
  br label %or.merge1038, !dbg !321

or.merge1038:                                     ; preds = %or.rhs1037, %for.end958
  %or1040 = phi i64 [ 1, %for.end958 ], [ %streq1039, %or.rhs1037 ], !dbg !321
  %cond1041 = trunc i64 %or1040 to i1, !dbg !321
  br i1 %cond1041, label %then1042, label %else1043, !dbg !321

then1042:                                         ; preds = %or.merge1038
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !326
  br label %merge1044, !dbg !326

else1043:                                         ; preds = %or.merge1038
  br label %merge1044, !dbg !326

merge1044:                                        ; preds = %else1043, %then1042
  %ifval1045 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), %then1042 ], [ 0, %else1043 ], !dbg !326
  %ctx1046 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr1047 = inttoptr i64 %ctx1046 to ptr, !dbg !327
  %fget1048 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1047), !dbg !327
  %callee1049 = load i64, ptr %callee, align 8, !dbg !327
  %typed_args1050 = load i64, ptr %typed_args, align 8, !dbg !327
  %call_name1051 = load ptr, ptr %call_name, align 8, !dbg !327
  %v.i641052 = ptrtoint ptr %call_name1051 to i64, !dbg !327
  %a.ptr1053 = inttoptr i64 %v.i641052 to ptr, !dbg !327
  %call1054 = call i64 @vela_build_call(i64 %fget1048, i64 %call947, i64 %callee1049, i64 %typed_args1050, ptr %a.ptr1053), !dbg !327
  %raw = alloca i64, align 8, !dbg !327
  store i64 %call1054, ptr %raw, align 8, !dbg !327
    #dbg_declare(ptr %raw, !99, !DIExpression(), !328)
  %streq1055 = call i64 @str_eq(i64 %call1034, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !327
  %or.l1056 = trunc i64 %streq1055 to i1, !dbg !327
  br i1 %or.l1056, label %or.merge1058, label %or.rhs1057, !dbg !327

or.rhs1057:                                       ; preds = %merge1044
  %streq1059 = call i64 @str_eq(i64 %call1034, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !327
  br label %or.merge1058, !dbg !327

or.merge1058:                                     ; preds = %or.rhs1057, %merge1044
  %or1060 = phi i64 [ 1, %merge1044 ], [ %streq1059, %or.rhs1057 ], !dbg !327
  %cond1061 = trunc i64 %or1060 to i1, !dbg !327
  br i1 %cond1061, label %then1062, label %else1063, !dbg !327

then1062:                                         ; preds = %or.merge1058
  %ctx1065 = load i64, ptr %ctx, align 8, !dbg !329
  %a.ptr1066 = inttoptr i64 %ctx1065 to ptr, !dbg !329
  %call1067 = call i64 @codegen_target_ty_size(ptr %a.ptr1066), !dbg !329
  %call1068 = call i64 @LLVMConstInt(i64 %call1067, i64 0, i64 0), !dbg !329
  ret i64 %call1068, !dbg !329

else1063:                                         ; preds = %or.merge1058
  br label %merge1064, !dbg !329

merge1064:                                        ; preds = %else1063
  %ctx1069 = load i64, ptr %ctx, align 8, !dbg !314
  %xm.ptr1070 = inttoptr i64 %ctx1069 to ptr, !dbg !314
  %fget1071 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1070), !dbg !314
  %ctx1072 = load i64, ptr %ctx, align 8, !dbg !314
  %a.ptr1073 = inttoptr i64 %ctx1072 to ptr, !dbg !314
  %call1074 = call i64 @codegen_target_ty_size(ptr %a.ptr1073), !dbg !314
  %ctx1075 = load i64, ptr %ctx, align 8, !dbg !314
  %xm.ptr1076 = inttoptr i64 %ctx1075 to ptr, !dbg !314
  %fget1077 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr1076), !dbg !314
  %ctx1078 = load i64, ptr %ctx, align 8, !dbg !314
  %a.ptr1079 = inttoptr i64 %ctx1078 to ptr, !dbg !314
  %call1080 = call i64 @codegen_target_ptr_bits(ptr %a.ptr1079), !dbg !314
  %a.ptr1081 = inttoptr i64 %call1034 to ptr, !dbg !314
  %call1082 = call i64 @typed_result_to_i64(i64 %fget1071, i64 %call1054, ptr %a.ptr1081, i64 %call1074, i64 %fget1077, i64 %call1080), !dbg !314
  ret i64 %call1082, !dbg !314

then1088:                                         ; preds = %merge943
  %callee1091 = load i64, ptr %callee, align 8, !dbg !330
  %call1092 = call i64 @LLVMGlobalGetValueType(i64 %callee1091), !dbg !330
  %actual_fn_ty = alloca i64, align 8, !dbg !330
  store i64 %call1092, ptr %actual_fn_ty, align 8, !dbg !330
    #dbg_declare(ptr %actual_fn_ty, !100, !DIExpression(), !331)
  %ne1093 = icmp ne i64 %call1092, 0, !dbg !330
  %ne.i641094 = zext i1 %ne1093 to i64, !dbg !330
  %cond1095 = trunc i64 %ne.i641094 to i1, !dbg !330
  br i1 %cond1095, label %then1096, label %else1097, !dbg !330

else1089:                                         ; preds = %merge943
  br label %merge1090, !dbg !307

merge1090:                                        ; preds = %else1089, %merge1098
  %ifval1105 = phi i64 [ 0, %merge1098 ], [ 0, %else1089 ], !dbg !307
  br label %merge907, !dbg !307

then1096:                                         ; preds = %then1088
  %ctx1099 = load i64, ptr %ctx, align 8, !dbg !307
  %callee1100 = load i64, ptr %callee, align 8, !dbg !307
  %arg_vals1101 = load i64, ptr %arg_vals, align 8, !dbg !307
  %a.ptr1102 = inttoptr i64 %ctx1099 to ptr, !dbg !307
  %a.ptr1103 = inttoptr i64 %arg_vals1101 to ptr, !dbg !307
  %call1104 = call i64 @call_with_actual_fn_type(ptr %a.ptr1102, i64 %callee1100, i64 %call1092, ptr %a.ptr1103, i64 %call879), !dbg !307
  ret i64 %call1104, !dbg !307

else1097:                                         ; preds = %then1088
  br label %merge1098, !dbg !307

merge1098:                                        ; preds = %else1097
  br label %merge1090, !dbg !307
}

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @Expr.Ident()

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @codegen_inline_asm(i64, i64)

declare i64 @codegen_volatile_store(i64, i64)

declare i64 @codegen_volatile_load(i64, i64)

declare i64 @codegen_enable_stack(i64, i64)

declare i64 @CodegenCtx.is_isolated_foreign_fn(i64, i64)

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

define i64 @codegen_call_with_fn(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !332 {
entry:
  %ctx = alloca ptr, align 8, !dbg !310
  store ptr %0, ptr %ctx, align 8, !dbg !310
  %fn_val = alloca i64, align 8, !dbg !310
  store i64 %1, ptr %fn_val, align 8, !dbg !310
  %fn_name = alloca ptr, align 8, !dbg !310
  store ptr %2, ptr %fn_name, align 8, !dbg !310
  %e = alloca ptr, align 8, !dbg !310
  store ptr %3, ptr %e, align 8, !dbg !310
  %e1 = load i64, ptr %e, align 8, !dbg !347
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !347
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !347
  %args = alloca i64, align 8, !dbg !347
  store i64 %fget, ptr %args, align 8, !dbg !347
    #dbg_declare(ptr %args, !334, !DIExpression(), !348)
  %call = call i64 @List.len(i64 %fget), !dbg !349
  %arg_count = alloca i64, align 8, !dbg !349
  store i64 %call, ptr %arg_count, align 8, !dbg !349
    #dbg_declare(ptr %arg_count, !335, !DIExpression(), !350)
  %arg_vals = alloca i64, align 8, !dbg !351
  %call2 = call i64 @List.new(), !dbg !351
  store i64 %call2, ptr %arg_vals, align 8, !dbg !351
    #dbg_declare(ptr %arg_vals, !336, !DIExpression(), !352)
  %ai = alloca i64, align 8, !dbg !353
  store i64 0, ptr %ai, align 8, !dbg !353
  br label %for.cond, !dbg !353

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ai, align 8, !dbg !353
  %cmp = icmp slt i64 %i, %call, !dbg !353
  br i1 %cmp, label %for.body, label %for.end, !dbg !353

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !354
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !354
  %ai4 = load i64, ptr %ai, align 8, !dbg !354
  %idx = call i64 @List.__index(i64 %fget, i64 %ai4), !dbg !354
  %call5 = call i64 @codegen_expr(i64 %ctx3, i64 %idx), !dbg !354
  store i64 %call5, ptr %arg_val, align 8, !dbg !354
    #dbg_declare(ptr %arg_val, !337, !DIExpression(), !355)
  %arg_val6 = load i64, ptr %arg_val, align 8, !dbg !354
  %eq = icmp eq i64 %arg_val6, 0, !dbg !354
  %eq.i64 = zext i1 %eq to i64, !dbg !354
  %cond = trunc i64 %eq.i64 to i1, !dbg !354
  br i1 %cond, label %then, label %else, !dbg !354

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ai, align 8, !dbg !356
  %i.next = add i64 %i.cur, 1, !dbg !356
  store i64 %i.next, ptr %ai, align 8, !dbg !356
  br label %for.cond, !dbg !356

for.end:                                          ; preds = %for.cond
  %call13 = call i64 @abi_is_typed(), !dbg !356
  %ne = icmp ne i64 %call13, 0, !dbg !356
  %ne.i64 = zext i1 %ne to i64, !dbg !356
  %and.l = trunc i64 %ne.i64 to i1, !dbg !356
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !356

then:                                             ; preds = %for.body
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !356
  %a.ptr = inttoptr i64 %ctx7 to ptr, !dbg !356
  %call8 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !356
  %call9 = call i64 @LLVMConstInt(i64 %call8, i64 0, i64 0), !dbg !356
  store i64 %call9, ptr %arg_val, align 8, !dbg !356
  br label %merge, !dbg !356

else:                                             ; preds = %for.body
  br label %merge, !dbg !356

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !356
  %arg_vals10 = load i64, ptr %arg_vals, align 8, !dbg !356
  %arg_val11 = load i64, ptr %arg_val, align 8, !dbg !356
  %call12 = call i64 @List.push(i64 %arg_vals10, i64 %arg_val11), !dbg !356
  br label %for.inc, !dbg !356

and.rhs:                                          ; preds = %for.end
  %fn_name14 = load ptr, ptr %fn_name, align 8, !dbg !356
  %v.i64 = ptrtoint ptr %fn_name14 to i64, !dbg !356
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !356
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !356
  %strne = zext i1 %strne.cmp to i64, !dbg !356
  %and.r = trunc i64 %strne to i1, !dbg !356
  br label %and.merge, !dbg !356

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !356
  %cond15 = trunc i64 %and to i1, !dbg !356
  br i1 %cond15, label %then16, label %else17, !dbg !356

then16:                                           ; preds = %and.merge
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !357
  %fn_name20 = load ptr, ptr %fn_name, align 8, !dbg !357
  %v.i6421 = ptrtoint ptr %fn_name20 to i64, !dbg !357
  %call22 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx19, i64 %v.i6421), !dbg !357
  %typed_fn_ty = alloca i64, align 8, !dbg !357
  store i64 %call22, ptr %typed_fn_ty, align 8, !dbg !357
    #dbg_declare(ptr %typed_fn_ty, !338, !DIExpression(), !358)
  %ne23 = icmp ne i64 %call22, 0, !dbg !357
  %ne.i6424 = zext i1 %ne23 to i64, !dbg !357
  %cond25 = trunc i64 %ne.i6424 to i1, !dbg !357
  br i1 %cond25, label %then26, label %else27, !dbg !357

else17:                                           ; preds = %and.merge
  br label %merge18, !dbg !359

merge18:                                          ; preds = %else17, %merge160
  %ifval176 = phi i64 [ %ifval175, %merge160 ], [ 0, %else17 ], !dbg !359
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !360
  %a.ptr178 = inttoptr i64 %ctx177 to ptr, !dbg !360
  %call179 = call i64 @codegen_target_ty_size(ptr %a.ptr178), !dbg !360
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !360
  %a.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !360
  %call182 = call i64 @codegen_target_ty_size(ptr %a.ptr181), !dbg !360
  %call183 = call i64 @vela_make_fn_type_i64(i64 %call179, i64 %call182, i64 %call, i64 0), !dbg !360
  %fn_ty = alloca i64, align 8, !dbg !360
  store i64 %call183, ptr %fn_ty, align 8, !dbg !360
    #dbg_declare(ptr %fn_ty, !346, !DIExpression(), !361)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !362
  %xm.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !362
  %fget186 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr185), !dbg !362
  %fn_val187 = load i64, ptr %fn_val, align 8, !dbg !362
  %arg_vals188 = load i64, ptr %arg_vals, align 8, !dbg !362
  %call189 = call i64 @vela_build_call(i64 %fget186, i64 %call183, i64 %fn_val187, i64 %arg_vals188, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !362
  ret i64 %call189, !dbg !362

then26:                                           ; preds = %then16
  %typed_args = alloca i64, align 8, !dbg !363
  %call29 = call i64 @List.new(), !dbg !363
  store i64 %call29, ptr %typed_args, align 8, !dbg !363
    #dbg_declare(ptr %typed_args, !339, !DIExpression(), !364)
  %ti = alloca i64, align 8, !dbg !365
  store i64 0, ptr %ti, align 8, !dbg !365
  br label %for.cond30, !dbg !365

else27:                                           ; preds = %then16
  br label %merge28, !dbg !366

merge28:                                          ; preds = %else27
  %fn_val154 = load i64, ptr %fn_val, align 8, !dbg !366
  %ne155 = icmp ne i64 %fn_val154, 0, !dbg !366
  %ne.i64156 = zext i1 %ne155 to i64, !dbg !366
  %cond157 = trunc i64 %ne.i64156 to i1, !dbg !366
  br i1 %cond157, label %then158, label %else159, !dbg !366

for.cond30:                                       ; preds = %for.inc32, %then26
  %i34 = load i64, ptr %ti, align 8, !dbg !365
  %cmp35 = icmp slt i64 %i34, %call, !dbg !365
  br i1 %cmp35, label %for.body31, label %for.end33, !dbg !365

for.body31:                                       ; preds = %for.cond30
  %ti36 = load i64, ptr %ti, align 8, !dbg !365
  %ge = icmp sge i64 %ti36, 10, !dbg !365
  %ge.i64 = zext i1 %ge to i64, !dbg !365
  %cond37 = trunc i64 %ge.i64 to i1, !dbg !365
  br i1 %cond37, label %then38, label %else39, !dbg !365

for.inc32:                                        ; preds = %merge40
  %i.cur104 = load i64, ptr %ti, align 8, !dbg !367
  %i.next105 = add i64 %i.cur104, 1, !dbg !367
  store i64 %i.next105, ptr %ti, align 8, !dbg !367
  br label %for.cond30, !dbg !367

for.end33:                                        ; preds = %for.cond30
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !368
  %fn_name107 = load ptr, ptr %fn_name, align 8, !dbg !368
  %v.i64108 = ptrtoint ptr %fn_name107 to i64, !dbg !368
  %call109 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx106, i64 %v.i64108), !dbg !368
  %ret_type = alloca i64, align 8, !dbg !368
  store i64 %call109, ptr %ret_type, align 8, !dbg !368
    #dbg_declare(ptr %ret_type, !342, !DIExpression(), !369)
  %call_name = alloca ptr, align 8, !dbg !370
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !370
    #dbg_declare(ptr %call_name, !343, !DIExpression(), !371)
  %streq110 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !370
  %or.l = trunc i64 %streq110 to i1, !dbg !370
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !370

then38:                                           ; preds = %for.body31
  %typed_args41 = load i64, ptr %typed_args, align 8, !dbg !365
  %arg_vals42 = load i64, ptr %arg_vals, align 8, !dbg !365
  %ti43 = load i64, ptr %ti, align 8, !dbg !365
  %idx44 = call i64 @List.__index(i64 %arg_vals42, i64 %ti43), !dbg !365
  %call45 = call i64 @List.push(i64 %typed_args41, i64 %idx44), !dbg !365
  br label %merge40, !dbg !365

else39:                                           ; preds = %for.body31
  %fn_name46 = load ptr, ptr %fn_name, align 8, !dbg !372
  %v.i6447 = ptrtoint ptr %fn_name46 to i64, !dbg !372
  %ti48 = load i64, ptr %ti, align 8, !dbg !372
  %call49 = call ptr @digit_str(i64 %ti48), !dbg !372
  %r.nat = ptrtoint ptr %call49 to i64, !dbg !372
  %a.ptr50 = inttoptr i64 %v.i6447 to ptr, !dbg !372
  %a.ptr51 = inttoptr i64 %r.nat to ptr, !dbg !372
  %call52 = call ptr @vela_str_concat3(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), ptr %a.ptr51), !dbg !372
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !372
  %pkey = alloca i64, align 8, !dbg !372
  store i64 %r.nat53, ptr %pkey, align 8, !dbg !372
    #dbg_declare(ptr %pkey, !340, !DIExpression(), !373)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !367
  %call55 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx54, i64 %r.nat53), !dbg !367
  %ptype = alloca i64, align 8, !dbg !367
  store i64 %call55, ptr %ptype, align 8, !dbg !367
    #dbg_declare(ptr %ptype, !341, !DIExpression(), !374)
  %streq56 = call i64 @str_eq(i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !367
  %strne.cmp57 = icmp eq i64 %streq56, 0, !dbg !367
  %strne58 = zext i1 %strne.cmp57 to i64, !dbg !367
  %cond59 = trunc i64 %strne58 to i1, !dbg !367
  br i1 %cond59, label %then60, label %else61, !dbg !367

merge40:                                          ; preds = %merge62, %then38
  %ifval103 = phi i64 [ %call45, %then38 ], [ %ifval102, %merge62 ], !dbg !367
  br label %for.inc32, !dbg !367

then60:                                           ; preds = %else39
  %typed_args63 = load i64, ptr %typed_args, align 8, !dbg !367
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !367
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !367
  %arg_vals67 = load i64, ptr %arg_vals, align 8, !dbg !367
  %ti68 = load i64, ptr %ti, align 8, !dbg !367
  %idx69 = call i64 @List.__index(i64 %arg_vals67, i64 %ti68), !dbg !367
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !367
  %fget72 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr71), !dbg !367
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !367
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr74), !dbg !367
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !367
  %fget78 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr77), !dbg !367
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !367
  %fget81 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr80), !dbg !367
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !367
  %fget84 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr83), !dbg !367
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !367
  %fget87 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr86), !dbg !367
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !367
  %fget90 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr89), !dbg !367
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !367
  %a.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !367
  %call93 = call i64 @codegen_target_ptr_bits(ptr %a.ptr92), !dbg !367
  %a.ptr94 = inttoptr i64 %call55 to ptr, !dbg !367
  %call95 = call i64 @i64_to_typed_arg(i64 %fget66, i64 %idx69, ptr %a.ptr94, i64 %fget72, i64 %fget75, i64 %fget78, i64 %fget81, i64 %fget84, i64 %fget87, i64 %fget90, i64 %call93), !dbg !367
  %call96 = call i64 @List.push(i64 %typed_args63, i64 %call95), !dbg !367
  br label %merge62, !dbg !367

else61:                                           ; preds = %else39
  %typed_args97 = load i64, ptr %typed_args, align 8, !dbg !367
  %arg_vals98 = load i64, ptr %arg_vals, align 8, !dbg !367
  %ti99 = load i64, ptr %ti, align 8, !dbg !367
  %idx100 = call i64 @List.__index(i64 %arg_vals98, i64 %ti99), !dbg !367
  %call101 = call i64 @List.push(i64 %typed_args97, i64 %idx100), !dbg !367
  br label %merge62, !dbg !367

merge62:                                          ; preds = %else61, %then60
  %ifval102 = phi i64 [ %call96, %then60 ], [ %call101, %else61 ], !dbg !367
  br label %merge40, !dbg !367

or.rhs:                                           ; preds = %for.end33
  %streq111 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !370
  br label %or.merge, !dbg !370

or.merge:                                         ; preds = %or.rhs, %for.end33
  %or = phi i64 [ 1, %for.end33 ], [ %streq111, %or.rhs ], !dbg !370
  %cond112 = trunc i64 %or to i1, !dbg !370
  br i1 %cond112, label %then113, label %else114, !dbg !370

then113:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !375
  br label %merge115, !dbg !375

else114:                                          ; preds = %or.merge
  br label %merge115, !dbg !375

merge115:                                         ; preds = %else114, %then113
  %ifval116 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), %then113 ], [ 0, %else114 ], !dbg !375
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !376
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !376
  %fget119 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr118), !dbg !376
  %fn_val120 = load i64, ptr %fn_val, align 8, !dbg !376
  %typed_args121 = load i64, ptr %typed_args, align 8, !dbg !376
  %call_name122 = load ptr, ptr %call_name, align 8, !dbg !376
  %v.i64123 = ptrtoint ptr %call_name122 to i64, !dbg !376
  %a.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !376
  %call125 = call i64 @vela_build_call(i64 %fget119, i64 %call22, i64 %fn_val120, i64 %typed_args121, ptr %a.ptr124), !dbg !376
  %raw = alloca i64, align 8, !dbg !376
  store i64 %call125, ptr %raw, align 8, !dbg !376
    #dbg_declare(ptr %raw, !344, !DIExpression(), !377)
  %streq126 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !376
  %or.l127 = trunc i64 %streq126 to i1, !dbg !376
  br i1 %or.l127, label %or.merge129, label %or.rhs128, !dbg !376

or.rhs128:                                        ; preds = %merge115
  %streq130 = call i64 @str_eq(i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !376
  br label %or.merge129, !dbg !376

or.merge129:                                      ; preds = %or.rhs128, %merge115
  %or131 = phi i64 [ 1, %merge115 ], [ %streq130, %or.rhs128 ], !dbg !376
  %cond132 = trunc i64 %or131 to i1, !dbg !376
  br i1 %cond132, label %then133, label %else134, !dbg !376

then133:                                          ; preds = %or.merge129
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !378
  %a.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !378
  %call138 = call i64 @codegen_target_ty_size(ptr %a.ptr137), !dbg !378
  %call139 = call i64 @LLVMConstInt(i64 %call138, i64 0, i64 0), !dbg !378
  ret i64 %call139, !dbg !378

else134:                                          ; preds = %or.merge129
  br label %merge135, !dbg !378

merge135:                                         ; preds = %else134
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !366
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !366
  %fget142 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr141), !dbg !366
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !366
  %a.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !366
  %call145 = call i64 @codegen_target_ty_size(ptr %a.ptr144), !dbg !366
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !366
  %xm.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !366
  %fget148 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr147), !dbg !366
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !366
  %a.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !366
  %call151 = call i64 @codegen_target_ptr_bits(ptr %a.ptr150), !dbg !366
  %a.ptr152 = inttoptr i64 %call109 to ptr, !dbg !366
  %call153 = call i64 @typed_result_to_i64(i64 %fget142, i64 %call125, ptr %a.ptr152, i64 %call145, i64 %fget148, i64 %call151), !dbg !366
  ret i64 %call153, !dbg !366

then158:                                          ; preds = %merge28
  %fn_val161 = load i64, ptr %fn_val, align 8, !dbg !379
  %call162 = call i64 @LLVMGlobalGetValueType(i64 %fn_val161), !dbg !379
  %actual_fn_ty = alloca i64, align 8, !dbg !379
  store i64 %call162, ptr %actual_fn_ty, align 8, !dbg !379
    #dbg_declare(ptr %actual_fn_ty, !345, !DIExpression(), !380)
  %ne163 = icmp ne i64 %call162, 0, !dbg !379
  %ne.i64164 = zext i1 %ne163 to i64, !dbg !379
  %cond165 = trunc i64 %ne.i64164 to i1, !dbg !379
  br i1 %cond165, label %then166, label %else167, !dbg !379

else159:                                          ; preds = %merge28
  br label %merge160, !dbg !359

merge160:                                         ; preds = %else159, %merge168
  %ifval175 = phi i64 [ 0, %merge168 ], [ 0, %else159 ], !dbg !359
  br label %merge18, !dbg !359

then166:                                          ; preds = %then158
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !359
  %fn_val170 = load i64, ptr %fn_val, align 8, !dbg !359
  %arg_vals171 = load i64, ptr %arg_vals, align 8, !dbg !359
  %a.ptr172 = inttoptr i64 %ctx169 to ptr, !dbg !359
  %a.ptr173 = inttoptr i64 %arg_vals171 to ptr, !dbg !359
  %call174 = call i64 @call_with_actual_fn_type(ptr %a.ptr172, i64 %fn_val170, i64 %call162, ptr %a.ptr173, i64 %call), !dbg !359
  ret i64 %call174, !dbg !359

else167:                                          ; preds = %then158
  br label %merge168, !dbg !359

merge168:                                         ; preds = %else167
  br label %merge160, !dbg !359
}

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

define i64 @codegen_method_call(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !381 {
entry:
  %ctx = alloca ptr, align 8, !dbg !398
  store ptr %0, ptr %ctx, align 8, !dbg !398
  %fn_val = alloca i64, align 8, !dbg !398
  store i64 %1, ptr %fn_val, align 8, !dbg !398
  %fn_name = alloca ptr, align 8, !dbg !398
  store ptr %2, ptr %fn_name, align 8, !dbg !398
  %recv_id = alloca ptr, align 8, !dbg !398
  store ptr %3, ptr %recv_id, align 8, !dbg !398
  %e = alloca ptr, align 8, !dbg !398
  store ptr %4, ptr %e, align 8, !dbg !398
  %arg_vals = alloca i64, align 8, !dbg !406
  %call = call i64 @List.new(), !dbg !406
  store i64 %call, ptr %arg_vals, align 8, !dbg !406
    #dbg_declare(ptr %arg_vals, !383, !DIExpression(), !407)
  %recv_val = alloca i64, align 8, !dbg !408
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !408
  %recv_id2 = load i64, ptr %recv_id, align 8, !dbg !408
  %call3 = call i64 @codegen_ident(i64 %ctx1, i64 %recv_id2), !dbg !408
  store i64 %call3, ptr %recv_val, align 8, !dbg !408
    #dbg_declare(ptr %recv_val, !384, !DIExpression(), !409)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !408
  %eq = icmp eq i64 %recv_val4, 0, !dbg !408
  %eq.i64 = zext i1 %eq to i64, !dbg !408
  %cond = trunc i64 %eq.i64 to i1, !dbg !408
  br i1 %cond, label %then, label %else, !dbg !408

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !410
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !410
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !410
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !410
  store i64 %call7, ptr %recv_val, align 8, !dbg !410
  br label %merge, !dbg !410

else:                                             ; preds = %entry
  br label %merge, !dbg !410

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !410
  %arg_vals8 = load i64, ptr %arg_vals, align 8, !dbg !410
  %recv_val9 = load i64, ptr %recv_val, align 8, !dbg !410
  %call10 = call i64 @List.push(i64 %arg_vals8, i64 %recv_val9), !dbg !410
  %e11 = load i64, ptr %e, align 8, !dbg !411
  %xm.ptr = inttoptr i64 %e11 to ptr, !dbg !411
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !411
  %args = alloca i64, align 8, !dbg !411
  store i64 %fget, ptr %args, align 8, !dbg !411
    #dbg_declare(ptr %args, !385, !DIExpression(), !412)
  %call12 = call i64 @List.len(i64 %fget), !dbg !413
  %arg_count = alloca i64, align 8, !dbg !413
  store i64 %call12, ptr %arg_count, align 8, !dbg !413
    #dbg_declare(ptr %arg_count, !386, !DIExpression(), !414)
  %ai = alloca i64, align 8, !dbg !415
  store i64 0, ptr %ai, align 8, !dbg !415
  br label %for.cond, !dbg !415

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !415
  %cmp = icmp slt i64 %i, %call12, !dbg !415
  br i1 %cmp, label %for.body, label %for.end, !dbg !415

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !416
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !416
  %ai14 = load i64, ptr %ai, align 8, !dbg !416
  %idx = call i64 @List.__index(i64 %fget, i64 %ai14), !dbg !416
  %call15 = call i64 @codegen_expr(i64 %ctx13, i64 %idx), !dbg !416
  store i64 %call15, ptr %arg_val, align 8, !dbg !416
    #dbg_declare(ptr %arg_val, !387, !DIExpression(), !417)
  %arg_val16 = load i64, ptr %arg_val, align 8, !dbg !416
  %eq17 = icmp eq i64 %arg_val16, 0, !dbg !416
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !416
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !416
  br i1 %cond19, label %then20, label %else21, !dbg !416

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %ai, align 8, !dbg !418
  %i.next = add i64 %i.cur, 1, !dbg !418
  store i64 %i.next, ptr %ai, align 8, !dbg !418
  br label %for.cond, !dbg !418

for.end:                                          ; preds = %for.cond
  %add = add i64 %call12, 1, !dbg !419
  %total = alloca i64, align 8, !dbg !419
  store i64 %add, ptr %total, align 8, !dbg !419
    #dbg_declare(ptr %total, !388, !DIExpression(), !420)
  %call31 = call i64 @abi_is_typed(), !dbg !419
  %ne = icmp ne i64 %call31, 0, !dbg !419
  %ne.i64 = zext i1 %ne to i64, !dbg !419
  %and.l = trunc i64 %ne.i64 to i1, !dbg !419
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !419

then20:                                           ; preds = %for.body
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !418
  %a.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !418
  %call25 = call i64 @codegen_target_ty_size(ptr %a.ptr24), !dbg !418
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !418
  store i64 %call26, ptr %arg_val, align 8, !dbg !418
  br label %merge22, !dbg !418

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !418

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !418
  %arg_vals28 = load i64, ptr %arg_vals, align 8, !dbg !418
  %arg_val29 = load i64, ptr %arg_val, align 8, !dbg !418
  %call30 = call i64 @List.push(i64 %arg_vals28, i64 %arg_val29), !dbg !418
  br label %for.inc, !dbg !418

and.rhs:                                          ; preds = %for.end
  %fn_name32 = load ptr, ptr %fn_name, align 8, !dbg !419
  %v.i64 = ptrtoint ptr %fn_name32 to i64, !dbg !419
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !419
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !419
  %strne = zext i1 %strne.cmp to i64, !dbg !419
  %and.r = trunc i64 %strne to i1, !dbg !419
  br label %and.merge, !dbg !419

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !419
  %cond33 = trunc i64 %and to i1, !dbg !419
  br i1 %cond33, label %then34, label %else35, !dbg !419

then34:                                           ; preds = %and.merge
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !421
  %fn_name38 = load ptr, ptr %fn_name, align 8, !dbg !421
  %v.i6439 = ptrtoint ptr %fn_name38 to i64, !dbg !421
  %call40 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx37, i64 %v.i6439), !dbg !421
  %typed_fn_ty = alloca i64, align 8, !dbg !421
  store i64 %call40, ptr %typed_fn_ty, align 8, !dbg !421
    #dbg_declare(ptr %typed_fn_ty, !389, !DIExpression(), !422)
  %ne41 = icmp ne i64 %call40, 0, !dbg !421
  %ne.i6442 = zext i1 %ne41 to i64, !dbg !421
  %cond43 = trunc i64 %ne.i6442 to i1, !dbg !421
  br i1 %cond43, label %then44, label %else45, !dbg !421

else35:                                           ; preds = %and.merge
  br label %merge36, !dbg !423

merge36:                                          ; preds = %else35, %merge178
  %ifval194 = phi i64 [ %ifval193, %merge178 ], [ 0, %else35 ], !dbg !423
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !424
  %a.ptr196 = inttoptr i64 %ctx195 to ptr, !dbg !424
  %call197 = call i64 @codegen_target_ty_size(ptr %a.ptr196), !dbg !424
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !424
  %a.ptr199 = inttoptr i64 %ctx198 to ptr, !dbg !424
  %call200 = call i64 @codegen_target_ty_size(ptr %a.ptr199), !dbg !424
  %call201 = call i64 @vela_make_fn_type_i64(i64 %call197, i64 %call200, i64 %add, i64 0), !dbg !424
  %fn_ty = alloca i64, align 8, !dbg !424
  store i64 %call201, ptr %fn_ty, align 8, !dbg !424
    #dbg_declare(ptr %fn_ty, !397, !DIExpression(), !425)
  %ctx202 = load i64, ptr %ctx, align 8, !dbg !426
  %xm.ptr203 = inttoptr i64 %ctx202 to ptr, !dbg !426
  %fget204 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr203), !dbg !426
  %fn_val205 = load i64, ptr %fn_val, align 8, !dbg !426
  %arg_vals206 = load i64, ptr %arg_vals, align 8, !dbg !426
  %call207 = call i64 @vela_build_call(i64 %fget204, i64 %call201, i64 %fn_val205, i64 %arg_vals206, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !426
  ret i64 %call207, !dbg !426

then44:                                           ; preds = %then34
  %typed_args = alloca i64, align 8, !dbg !427
  %call47 = call i64 @List.new(), !dbg !427
  store i64 %call47, ptr %typed_args, align 8, !dbg !427
    #dbg_declare(ptr %typed_args, !390, !DIExpression(), !428)
  %ti = alloca i64, align 8, !dbg !429
  store i64 0, ptr %ti, align 8, !dbg !429
  br label %for.cond48, !dbg !429

else45:                                           ; preds = %then34
  br label %merge46, !dbg !430

merge46:                                          ; preds = %else45
  %fn_val172 = load i64, ptr %fn_val, align 8, !dbg !430
  %ne173 = icmp ne i64 %fn_val172, 0, !dbg !430
  %ne.i64174 = zext i1 %ne173 to i64, !dbg !430
  %cond175 = trunc i64 %ne.i64174 to i1, !dbg !430
  br i1 %cond175, label %then176, label %else177, !dbg !430

for.cond48:                                       ; preds = %for.inc50, %then44
  %i52 = load i64, ptr %ti, align 8, !dbg !429
  %cmp53 = icmp slt i64 %i52, %add, !dbg !429
  br i1 %cmp53, label %for.body49, label %for.end51, !dbg !429

for.body49:                                       ; preds = %for.cond48
  %ti54 = load i64, ptr %ti, align 8, !dbg !429
  %ge = icmp sge i64 %ti54, 10, !dbg !429
  %ge.i64 = zext i1 %ge to i64, !dbg !429
  %cond55 = trunc i64 %ge.i64 to i1, !dbg !429
  br i1 %cond55, label %then56, label %else57, !dbg !429

for.inc50:                                        ; preds = %merge58
  %i.cur122 = load i64, ptr %ti, align 8, !dbg !431
  %i.next123 = add i64 %i.cur122, 1, !dbg !431
  store i64 %i.next123, ptr %ti, align 8, !dbg !431
  br label %for.cond48, !dbg !431

for.end51:                                        ; preds = %for.cond48
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !432
  %fn_name125 = load ptr, ptr %fn_name, align 8, !dbg !432
  %v.i64126 = ptrtoint ptr %fn_name125 to i64, !dbg !432
  %call127 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx124, i64 %v.i64126), !dbg !432
  %ret_type = alloca i64, align 8, !dbg !432
  store i64 %call127, ptr %ret_type, align 8, !dbg !432
    #dbg_declare(ptr %ret_type, !393, !DIExpression(), !433)
  %call_name = alloca ptr, align 8, !dbg !434
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !434
    #dbg_declare(ptr %call_name, !394, !DIExpression(), !435)
  %streq128 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !434
  %or.l = trunc i64 %streq128 to i1, !dbg !434
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !434

then56:                                           ; preds = %for.body49
  %typed_args59 = load i64, ptr %typed_args, align 8, !dbg !429
  %arg_vals60 = load i64, ptr %arg_vals, align 8, !dbg !429
  %ti61 = load i64, ptr %ti, align 8, !dbg !429
  %idx62 = call i64 @List.__index(i64 %arg_vals60, i64 %ti61), !dbg !429
  %call63 = call i64 @List.push(i64 %typed_args59, i64 %idx62), !dbg !429
  br label %merge58, !dbg !429

else57:                                           ; preds = %for.body49
  %fn_name64 = load ptr, ptr %fn_name, align 8, !dbg !436
  %v.i6465 = ptrtoint ptr %fn_name64 to i64, !dbg !436
  %ti66 = load i64, ptr %ti, align 8, !dbg !436
  %call67 = call ptr @digit_str(i64 %ti66), !dbg !436
  %r.nat = ptrtoint ptr %call67 to i64, !dbg !436
  %a.ptr68 = inttoptr i64 %v.i6465 to ptr, !dbg !436
  %a.ptr69 = inttoptr i64 %r.nat to ptr, !dbg !436
  %call70 = call ptr @vela_str_concat3(ptr %a.ptr68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), ptr %a.ptr69), !dbg !436
  %r.nat71 = ptrtoint ptr %call70 to i64, !dbg !436
  %pkey = alloca i64, align 8, !dbg !436
  store i64 %r.nat71, ptr %pkey, align 8, !dbg !436
    #dbg_declare(ptr %pkey, !391, !DIExpression(), !437)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !431
  %call73 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx72, i64 %r.nat71), !dbg !431
  %ptype = alloca i64, align 8, !dbg !431
  store i64 %call73, ptr %ptype, align 8, !dbg !431
    #dbg_declare(ptr %ptype, !392, !DIExpression(), !438)
  %streq74 = call i64 @str_eq(i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !431
  %strne.cmp75 = icmp eq i64 %streq74, 0, !dbg !431
  %strne76 = zext i1 %strne.cmp75 to i64, !dbg !431
  %cond77 = trunc i64 %strne76 to i1, !dbg !431
  br i1 %cond77, label %then78, label %else79, !dbg !431

merge58:                                          ; preds = %merge80, %then56
  %ifval121 = phi i64 [ %call63, %then56 ], [ %ifval120, %merge80 ], !dbg !431
  br label %for.inc50, !dbg !431

then78:                                           ; preds = %else57
  %typed_args81 = load i64, ptr %typed_args, align 8, !dbg !431
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !431
  %fget84 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr83), !dbg !431
  %arg_vals85 = load i64, ptr %arg_vals, align 8, !dbg !431
  %ti86 = load i64, ptr %ti, align 8, !dbg !431
  %idx87 = call i64 @List.__index(i64 %arg_vals85, i64 %ti86), !dbg !431
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !431
  %fget90 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr89), !dbg !431
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !431
  %fget93 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr92), !dbg !431
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !431
  %fget96 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr95), !dbg !431
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !431
  %fget99 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr98), !dbg !431
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr101 = inttoptr i64 %ctx100 to ptr, !dbg !431
  %fget102 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr101), !dbg !431
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !431
  %fget105 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr104), !dbg !431
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !431
  %fget108 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr107), !dbg !431
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !431
  %a.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !431
  %call111 = call i64 @codegen_target_ptr_bits(ptr %a.ptr110), !dbg !431
  %a.ptr112 = inttoptr i64 %call73 to ptr, !dbg !431
  %call113 = call i64 @i64_to_typed_arg(i64 %fget84, i64 %idx87, ptr %a.ptr112, i64 %fget90, i64 %fget93, i64 %fget96, i64 %fget99, i64 %fget102, i64 %fget105, i64 %fget108, i64 %call111), !dbg !431
  %call114 = call i64 @List.push(i64 %typed_args81, i64 %call113), !dbg !431
  br label %merge80, !dbg !431

else79:                                           ; preds = %else57
  %typed_args115 = load i64, ptr %typed_args, align 8, !dbg !431
  %arg_vals116 = load i64, ptr %arg_vals, align 8, !dbg !431
  %ti117 = load i64, ptr %ti, align 8, !dbg !431
  %idx118 = call i64 @List.__index(i64 %arg_vals116, i64 %ti117), !dbg !431
  %call119 = call i64 @List.push(i64 %typed_args115, i64 %idx118), !dbg !431
  br label %merge80, !dbg !431

merge80:                                          ; preds = %else79, %then78
  %ifval120 = phi i64 [ %call114, %then78 ], [ %call119, %else79 ], !dbg !431
  br label %merge58, !dbg !431

or.rhs:                                           ; preds = %for.end51
  %streq129 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !434
  br label %or.merge, !dbg !434

or.merge:                                         ; preds = %or.rhs, %for.end51
  %or = phi i64 [ 1, %for.end51 ], [ %streq129, %or.rhs ], !dbg !434
  %cond130 = trunc i64 %or to i1, !dbg !434
  br i1 %cond130, label %then131, label %else132, !dbg !434

then131:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !439
  br label %merge133, !dbg !439

else132:                                          ; preds = %or.merge
  br label %merge133, !dbg !439

merge133:                                         ; preds = %else132, %then131
  %ifval134 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), %then131 ], [ 0, %else132 ], !dbg !439
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !440
  %xm.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !440
  %fget137 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr136), !dbg !440
  %fn_val138 = load i64, ptr %fn_val, align 8, !dbg !440
  %typed_args139 = load i64, ptr %typed_args, align 8, !dbg !440
  %call_name140 = load ptr, ptr %call_name, align 8, !dbg !440
  %v.i64141 = ptrtoint ptr %call_name140 to i64, !dbg !440
  %a.ptr142 = inttoptr i64 %v.i64141 to ptr, !dbg !440
  %call143 = call i64 @vela_build_call(i64 %fget137, i64 %call40, i64 %fn_val138, i64 %typed_args139, ptr %a.ptr142), !dbg !440
  %raw = alloca i64, align 8, !dbg !440
  store i64 %call143, ptr %raw, align 8, !dbg !440
    #dbg_declare(ptr %raw, !395, !DIExpression(), !441)
  %streq144 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !440
  %or.l145 = trunc i64 %streq144 to i1, !dbg !440
  br i1 %or.l145, label %or.merge147, label %or.rhs146, !dbg !440

or.rhs146:                                        ; preds = %merge133
  %streq148 = call i64 @str_eq(i64 %call127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !440
  br label %or.merge147, !dbg !440

or.merge147:                                      ; preds = %or.rhs146, %merge133
  %or149 = phi i64 [ 1, %merge133 ], [ %streq148, %or.rhs146 ], !dbg !440
  %cond150 = trunc i64 %or149 to i1, !dbg !440
  br i1 %cond150, label %then151, label %else152, !dbg !440

then151:                                          ; preds = %or.merge147
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !442
  %a.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !442
  %call156 = call i64 @codegen_target_ty_size(ptr %a.ptr155), !dbg !442
  %call157 = call i64 @LLVMConstInt(i64 %call156, i64 0, i64 0), !dbg !442
  ret i64 %call157, !dbg !442

else152:                                          ; preds = %or.merge147
  br label %merge153, !dbg !442

merge153:                                         ; preds = %else152
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !430
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !430
  %fget160 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr159), !dbg !430
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !430
  %a.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !430
  %call163 = call i64 @codegen_target_ty_size(ptr %a.ptr162), !dbg !430
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !430
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !430
  %fget166 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr165), !dbg !430
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !430
  %a.ptr168 = inttoptr i64 %ctx167 to ptr, !dbg !430
  %call169 = call i64 @codegen_target_ptr_bits(ptr %a.ptr168), !dbg !430
  %a.ptr170 = inttoptr i64 %call127 to ptr, !dbg !430
  %call171 = call i64 @typed_result_to_i64(i64 %fget160, i64 %call143, ptr %a.ptr170, i64 %call163, i64 %fget166, i64 %call169), !dbg !430
  ret i64 %call171, !dbg !430

then176:                                          ; preds = %merge46
  %fn_val179 = load i64, ptr %fn_val, align 8, !dbg !443
  %call180 = call i64 @LLVMGlobalGetValueType(i64 %fn_val179), !dbg !443
  %actual_fn_ty = alloca i64, align 8, !dbg !443
  store i64 %call180, ptr %actual_fn_ty, align 8, !dbg !443
    #dbg_declare(ptr %actual_fn_ty, !396, !DIExpression(), !444)
  %ne181 = icmp ne i64 %call180, 0, !dbg !443
  %ne.i64182 = zext i1 %ne181 to i64, !dbg !443
  %cond183 = trunc i64 %ne.i64182 to i1, !dbg !443
  br i1 %cond183, label %then184, label %else185, !dbg !443

else177:                                          ; preds = %merge46
  br label %merge178, !dbg !423

merge178:                                         ; preds = %else177, %merge186
  %ifval193 = phi i64 [ 0, %merge186 ], [ 0, %else177 ], !dbg !423
  br label %merge36, !dbg !423

then184:                                          ; preds = %then176
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !423
  %fn_val188 = load i64, ptr %fn_val, align 8, !dbg !423
  %arg_vals189 = load i64, ptr %arg_vals, align 8, !dbg !423
  %a.ptr190 = inttoptr i64 %ctx187 to ptr, !dbg !423
  %a.ptr191 = inttoptr i64 %arg_vals189 to ptr, !dbg !423
  %call192 = call i64 @call_with_actual_fn_type(ptr %a.ptr190, i64 %fn_val188, i64 %call180, ptr %a.ptr191, i64 %add), !dbg !423
  ret i64 %call192, !dbg !423

else185:                                          ; preds = %then176
  br label %merge186, !dbg !423

merge186:                                         ; preds = %else185
  br label %merge178, !dbg !423
}

declare i64 @auto_declare_fn(i64, i64, i64)

declare i64 @guess_receiver_type(i64, i64, i64)

declare i64 @resolve_guessed_method(i64, i64, i64, i64)

declare i64 @expr_is_string(i64, i64)

define i64 @codegen_method_call_expr(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !445 {
entry:
  %ctx = alloca ptr, align 8, !dbg !426
  store ptr %0, ptr %ctx, align 8, !dbg !426
  %fn_val = alloca i64, align 8, !dbg !426
  store i64 %1, ptr %fn_val, align 8, !dbg !426
  %fn_name = alloca ptr, align 8, !dbg !426
  store ptr %2, ptr %fn_name, align 8, !dbg !426
  %recv_expr = alloca ptr, align 8, !dbg !426
  store ptr %3, ptr %recv_expr, align 8, !dbg !426
  %e = alloca ptr, align 8, !dbg !426
  store ptr %4, ptr %e, align 8, !dbg !426
  %arg_vals = alloca i64, align 8, !dbg !462
  %call = call i64 @List.new(), !dbg !462
  store i64 %call, ptr %arg_vals, align 8, !dbg !462
    #dbg_declare(ptr %arg_vals, !447, !DIExpression(), !463)
  %recv_val = alloca i64, align 8, !dbg !464
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !464
  %recv_expr2 = load ptr, ptr %recv_expr, align 8, !dbg !464
  %v.i64 = ptrtoint ptr %recv_expr2 to i64, !dbg !464
  %call3 = call i64 @codegen_expr(i64 %ctx1, i64 %v.i64), !dbg !464
  store i64 %call3, ptr %recv_val, align 8, !dbg !464
    #dbg_declare(ptr %recv_val, !448, !DIExpression(), !465)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !464
  %eq = icmp eq i64 %recv_val4, 0, !dbg !464
  %eq.i64 = zext i1 %eq to i64, !dbg !464
  %cond = trunc i64 %eq.i64 to i1, !dbg !464
  br i1 %cond, label %then, label %else, !dbg !464

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !466
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !466
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !466
  %call7 = call i64 @LLVMConstInt(i64 %call6, i64 0, i64 0), !dbg !466
  store i64 %call7, ptr %recv_val, align 8, !dbg !466
  br label %merge, !dbg !466

else:                                             ; preds = %entry
  br label %merge, !dbg !466

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call7, %then ], [ 0, %else ], !dbg !466
  %arg_vals8 = load i64, ptr %arg_vals, align 8, !dbg !466
  %recv_val9 = load i64, ptr %recv_val, align 8, !dbg !466
  %call10 = call i64 @List.push(i64 %arg_vals8, i64 %recv_val9), !dbg !466
  %e11 = load i64, ptr %e, align 8, !dbg !467
  %xm.ptr = inttoptr i64 %e11 to ptr, !dbg !467
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !467
  %args = alloca i64, align 8, !dbg !467
  store i64 %fget, ptr %args, align 8, !dbg !467
    #dbg_declare(ptr %args, !449, !DIExpression(), !468)
  %call12 = call i64 @List.len(i64 %fget), !dbg !469
  %arg_count = alloca i64, align 8, !dbg !469
  store i64 %call12, ptr %arg_count, align 8, !dbg !469
    #dbg_declare(ptr %arg_count, !450, !DIExpression(), !470)
  %ai = alloca i64, align 8, !dbg !471
  store i64 0, ptr %ai, align 8, !dbg !471
  br label %for.cond, !dbg !471

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !471
  %cmp = icmp slt i64 %i, %call12, !dbg !471
  br i1 %cmp, label %for.body, label %for.end, !dbg !471

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !472
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !472
  %ai14 = load i64, ptr %ai, align 8, !dbg !472
  %idx = call i64 @List.__index(i64 %fget, i64 %ai14), !dbg !472
  %call15 = call i64 @codegen_expr(i64 %ctx13, i64 %idx), !dbg !472
  store i64 %call15, ptr %arg_val, align 8, !dbg !472
    #dbg_declare(ptr %arg_val, !451, !DIExpression(), !473)
  %arg_val16 = load i64, ptr %arg_val, align 8, !dbg !472
  %eq17 = icmp eq i64 %arg_val16, 0, !dbg !472
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !472
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !472
  br i1 %cond19, label %then20, label %else21, !dbg !472

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %ai, align 8, !dbg !474
  %i.next = add i64 %i.cur, 1, !dbg !474
  store i64 %i.next, ptr %ai, align 8, !dbg !474
  br label %for.cond, !dbg !474

for.end:                                          ; preds = %for.cond
  %add = add i64 %call12, 1, !dbg !475
  %total = alloca i64, align 8, !dbg !475
  store i64 %add, ptr %total, align 8, !dbg !475
    #dbg_declare(ptr %total, !452, !DIExpression(), !476)
  %call31 = call i64 @abi_is_typed(), !dbg !475
  %ne = icmp ne i64 %call31, 0, !dbg !475
  %ne.i64 = zext i1 %ne to i64, !dbg !475
  %and.l = trunc i64 %ne.i64 to i1, !dbg !475
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !475

then20:                                           ; preds = %for.body
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !474
  %a.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !474
  %call25 = call i64 @codegen_target_ty_size(ptr %a.ptr24), !dbg !474
  %call26 = call i64 @LLVMConstInt(i64 %call25, i64 0, i64 0), !dbg !474
  store i64 %call26, ptr %arg_val, align 8, !dbg !474
  br label %merge22, !dbg !474

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !474

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !474
  %arg_vals28 = load i64, ptr %arg_vals, align 8, !dbg !474
  %arg_val29 = load i64, ptr %arg_val, align 8, !dbg !474
  %call30 = call i64 @List.push(i64 %arg_vals28, i64 %arg_val29), !dbg !474
  br label %for.inc, !dbg !474

and.rhs:                                          ; preds = %for.end
  %fn_name32 = load ptr, ptr %fn_name, align 8, !dbg !475
  %v.i6433 = ptrtoint ptr %fn_name32 to i64, !dbg !475
  %streq = call i64 @str_eq(i64 %v.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !475
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !475
  %strne = zext i1 %strne.cmp to i64, !dbg !475
  %and.r = trunc i64 %strne to i1, !dbg !475
  br label %and.merge, !dbg !475

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !475
  %cond34 = trunc i64 %and to i1, !dbg !475
  br i1 %cond34, label %then35, label %else36, !dbg !475

then35:                                           ; preds = %and.merge
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !477
  %fn_name39 = load ptr, ptr %fn_name, align 8, !dbg !477
  %v.i6440 = ptrtoint ptr %fn_name39 to i64, !dbg !477
  %call41 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx38, i64 %v.i6440), !dbg !477
  %typed_fn_ty = alloca i64, align 8, !dbg !477
  store i64 %call41, ptr %typed_fn_ty, align 8, !dbg !477
    #dbg_declare(ptr %typed_fn_ty, !453, !DIExpression(), !478)
  %ne42 = icmp ne i64 %call41, 0, !dbg !477
  %ne.i6443 = zext i1 %ne42 to i64, !dbg !477
  %cond44 = trunc i64 %ne.i6443 to i1, !dbg !477
  br i1 %cond44, label %then45, label %else46, !dbg !477

else36:                                           ; preds = %and.merge
  br label %merge37, !dbg !479

merge37:                                          ; preds = %else36, %merge179
  %ifval195 = phi i64 [ %ifval194, %merge179 ], [ 0, %else36 ], !dbg !479
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !480
  %a.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !480
  %call198 = call i64 @codegen_target_ty_size(ptr %a.ptr197), !dbg !480
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !480
  %a.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !480
  %call201 = call i64 @codegen_target_ty_size(ptr %a.ptr200), !dbg !480
  %call202 = call i64 @vela_make_fn_type_i64(i64 %call198, i64 %call201, i64 %add, i64 0), !dbg !480
  %fn_ty = alloca i64, align 8, !dbg !480
  store i64 %call202, ptr %fn_ty, align 8, !dbg !480
    #dbg_declare(ptr %fn_ty, !461, !DIExpression(), !481)
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !482
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !482
  %fget205 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr204), !dbg !482
  %fn_val206 = load i64, ptr %fn_val, align 8, !dbg !482
  %arg_vals207 = load i64, ptr %arg_vals, align 8, !dbg !482
  %call208 = call i64 @vela_build_call(i64 %fget205, i64 %call202, i64 %fn_val206, i64 %arg_vals207, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !482
  ret i64 %call208, !dbg !482

then45:                                           ; preds = %then35
  %typed_args = alloca i64, align 8, !dbg !483
  %call48 = call i64 @List.new(), !dbg !483
  store i64 %call48, ptr %typed_args, align 8, !dbg !483
    #dbg_declare(ptr %typed_args, !454, !DIExpression(), !484)
  %ti = alloca i64, align 8, !dbg !485
  store i64 0, ptr %ti, align 8, !dbg !485
  br label %for.cond49, !dbg !485

else46:                                           ; preds = %then35
  br label %merge47, !dbg !486

merge47:                                          ; preds = %else46
  %fn_val173 = load i64, ptr %fn_val, align 8, !dbg !486
  %ne174 = icmp ne i64 %fn_val173, 0, !dbg !486
  %ne.i64175 = zext i1 %ne174 to i64, !dbg !486
  %cond176 = trunc i64 %ne.i64175 to i1, !dbg !486
  br i1 %cond176, label %then177, label %else178, !dbg !486

for.cond49:                                       ; preds = %for.inc51, %then45
  %i53 = load i64, ptr %ti, align 8, !dbg !485
  %cmp54 = icmp slt i64 %i53, %add, !dbg !485
  br i1 %cmp54, label %for.body50, label %for.end52, !dbg !485

for.body50:                                       ; preds = %for.cond49
  %ti55 = load i64, ptr %ti, align 8, !dbg !485
  %ge = icmp sge i64 %ti55, 10, !dbg !485
  %ge.i64 = zext i1 %ge to i64, !dbg !485
  %cond56 = trunc i64 %ge.i64 to i1, !dbg !485
  br i1 %cond56, label %then57, label %else58, !dbg !485

for.inc51:                                        ; preds = %merge59
  %i.cur123 = load i64, ptr %ti, align 8, !dbg !487
  %i.next124 = add i64 %i.cur123, 1, !dbg !487
  store i64 %i.next124, ptr %ti, align 8, !dbg !487
  br label %for.cond49, !dbg !487

for.end52:                                        ; preds = %for.cond49
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !488
  %fn_name126 = load ptr, ptr %fn_name, align 8, !dbg !488
  %v.i64127 = ptrtoint ptr %fn_name126 to i64, !dbg !488
  %call128 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx125, i64 %v.i64127), !dbg !488
  %ret_type = alloca i64, align 8, !dbg !488
  store i64 %call128, ptr %ret_type, align 8, !dbg !488
    #dbg_declare(ptr %ret_type, !457, !DIExpression(), !489)
  %call_name = alloca ptr, align 8, !dbg !490
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !490
    #dbg_declare(ptr %call_name, !458, !DIExpression(), !491)
  %streq129 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !490
  %or.l = trunc i64 %streq129 to i1, !dbg !490
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !490

then57:                                           ; preds = %for.body50
  %typed_args60 = load i64, ptr %typed_args, align 8, !dbg !485
  %arg_vals61 = load i64, ptr %arg_vals, align 8, !dbg !485
  %ti62 = load i64, ptr %ti, align 8, !dbg !485
  %idx63 = call i64 @List.__index(i64 %arg_vals61, i64 %ti62), !dbg !485
  %call64 = call i64 @List.push(i64 %typed_args60, i64 %idx63), !dbg !485
  br label %merge59, !dbg !485

else58:                                           ; preds = %for.body50
  %fn_name65 = load ptr, ptr %fn_name, align 8, !dbg !492
  %v.i6466 = ptrtoint ptr %fn_name65 to i64, !dbg !492
  %ti67 = load i64, ptr %ti, align 8, !dbg !492
  %call68 = call ptr @digit_str(i64 %ti67), !dbg !492
  %r.nat = ptrtoint ptr %call68 to i64, !dbg !492
  %a.ptr69 = inttoptr i64 %v.i6466 to ptr, !dbg !492
  %a.ptr70 = inttoptr i64 %r.nat to ptr, !dbg !492
  %call71 = call ptr @vela_str_concat3(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), ptr %a.ptr70), !dbg !492
  %r.nat72 = ptrtoint ptr %call71 to i64, !dbg !492
  %pkey = alloca i64, align 8, !dbg !492
  store i64 %r.nat72, ptr %pkey, align 8, !dbg !492
    #dbg_declare(ptr %pkey, !455, !DIExpression(), !493)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !487
  %call74 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx73, i64 %r.nat72), !dbg !487
  %ptype = alloca i64, align 8, !dbg !487
  store i64 %call74, ptr %ptype, align 8, !dbg !487
    #dbg_declare(ptr %ptype, !456, !DIExpression(), !494)
  %streq75 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !487
  %strne.cmp76 = icmp eq i64 %streq75, 0, !dbg !487
  %strne77 = zext i1 %strne.cmp76 to i64, !dbg !487
  %cond78 = trunc i64 %strne77 to i1, !dbg !487
  br i1 %cond78, label %then79, label %else80, !dbg !487

merge59:                                          ; preds = %merge81, %then57
  %ifval122 = phi i64 [ %call64, %then57 ], [ %ifval121, %merge81 ], !dbg !487
  br label %for.inc51, !dbg !487

then79:                                           ; preds = %else58
  %typed_args82 = load i64, ptr %typed_args, align 8, !dbg !487
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !487
  %fget85 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr84), !dbg !487
  %arg_vals86 = load i64, ptr %arg_vals, align 8, !dbg !487
  %ti87 = load i64, ptr %ti, align 8, !dbg !487
  %idx88 = call i64 @List.__index(i64 %arg_vals86, i64 %ti87), !dbg !487
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !487
  %fget91 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr90), !dbg !487
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !487
  %fget94 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr93), !dbg !487
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !487
  %fget97 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr96), !dbg !487
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !487
  %fget100 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr99), !dbg !487
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !487
  %fget103 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr102), !dbg !487
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !487
  %fget106 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr105), !dbg !487
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !487
  %fget109 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr108), !dbg !487
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !487
  %a.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !487
  %call112 = call i64 @codegen_target_ptr_bits(ptr %a.ptr111), !dbg !487
  %a.ptr113 = inttoptr i64 %call74 to ptr, !dbg !487
  %call114 = call i64 @i64_to_typed_arg(i64 %fget85, i64 %idx88, ptr %a.ptr113, i64 %fget91, i64 %fget94, i64 %fget97, i64 %fget100, i64 %fget103, i64 %fget106, i64 %fget109, i64 %call112), !dbg !487
  %call115 = call i64 @List.push(i64 %typed_args82, i64 %call114), !dbg !487
  br label %merge81, !dbg !487

else80:                                           ; preds = %else58
  %typed_args116 = load i64, ptr %typed_args, align 8, !dbg !487
  %arg_vals117 = load i64, ptr %arg_vals, align 8, !dbg !487
  %ti118 = load i64, ptr %ti, align 8, !dbg !487
  %idx119 = call i64 @List.__index(i64 %arg_vals117, i64 %ti118), !dbg !487
  %call120 = call i64 @List.push(i64 %typed_args116, i64 %idx119), !dbg !487
  br label %merge81, !dbg !487

merge81:                                          ; preds = %else80, %then79
  %ifval121 = phi i64 [ %call115, %then79 ], [ %call120, %else80 ], !dbg !487
  br label %merge59, !dbg !487

or.rhs:                                           ; preds = %for.end52
  %streq130 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !490
  br label %or.merge, !dbg !490

or.merge:                                         ; preds = %or.rhs, %for.end52
  %or = phi i64 [ 1, %for.end52 ], [ %streq130, %or.rhs ], !dbg !490
  %cond131 = trunc i64 %or to i1, !dbg !490
  br i1 %cond131, label %then132, label %else133, !dbg !490

then132:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !495
  br label %merge134, !dbg !495

else133:                                          ; preds = %or.merge
  br label %merge134, !dbg !495

merge134:                                         ; preds = %else133, %then132
  %ifval135 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), %then132 ], [ 0, %else133 ], !dbg !495
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !496
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !496
  %fget138 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr137), !dbg !496
  %fn_val139 = load i64, ptr %fn_val, align 8, !dbg !496
  %typed_args140 = load i64, ptr %typed_args, align 8, !dbg !496
  %call_name141 = load ptr, ptr %call_name, align 8, !dbg !496
  %v.i64142 = ptrtoint ptr %call_name141 to i64, !dbg !496
  %a.ptr143 = inttoptr i64 %v.i64142 to ptr, !dbg !496
  %call144 = call i64 @vela_build_call(i64 %fget138, i64 %call41, i64 %fn_val139, i64 %typed_args140, ptr %a.ptr143), !dbg !496
  %raw = alloca i64, align 8, !dbg !496
  store i64 %call144, ptr %raw, align 8, !dbg !496
    #dbg_declare(ptr %raw, !459, !DIExpression(), !497)
  %streq145 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !496
  %or.l146 = trunc i64 %streq145 to i1, !dbg !496
  br i1 %or.l146, label %or.merge148, label %or.rhs147, !dbg !496

or.rhs147:                                        ; preds = %merge134
  %streq149 = call i64 @str_eq(i64 %call128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !496
  br label %or.merge148, !dbg !496

or.merge148:                                      ; preds = %or.rhs147, %merge134
  %or150 = phi i64 [ 1, %merge134 ], [ %streq149, %or.rhs147 ], !dbg !496
  %cond151 = trunc i64 %or150 to i1, !dbg !496
  br i1 %cond151, label %then152, label %else153, !dbg !496

then152:                                          ; preds = %or.merge148
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !498
  %a.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !498
  %call157 = call i64 @codegen_target_ty_size(ptr %a.ptr156), !dbg !498
  %call158 = call i64 @LLVMConstInt(i64 %call157, i64 0, i64 0), !dbg !498
  ret i64 %call158, !dbg !498

else153:                                          ; preds = %or.merge148
  br label %merge154, !dbg !498

merge154:                                         ; preds = %else153
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !486
  %xm.ptr160 = inttoptr i64 %ctx159 to ptr, !dbg !486
  %fget161 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr160), !dbg !486
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !486
  %a.ptr163 = inttoptr i64 %ctx162 to ptr, !dbg !486
  %call164 = call i64 @codegen_target_ty_size(ptr %a.ptr163), !dbg !486
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !486
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !486
  %fget167 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr166), !dbg !486
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !486
  %a.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !486
  %call170 = call i64 @codegen_target_ptr_bits(ptr %a.ptr169), !dbg !486
  %a.ptr171 = inttoptr i64 %call128 to ptr, !dbg !486
  %call172 = call i64 @typed_result_to_i64(i64 %fget161, i64 %call144, ptr %a.ptr171, i64 %call164, i64 %fget167, i64 %call170), !dbg !486
  ret i64 %call172, !dbg !486

then177:                                          ; preds = %merge47
  %fn_val180 = load i64, ptr %fn_val, align 8, !dbg !499
  %call181 = call i64 @LLVMGlobalGetValueType(i64 %fn_val180), !dbg !499
  %actual_fn_ty = alloca i64, align 8, !dbg !499
  store i64 %call181, ptr %actual_fn_ty, align 8, !dbg !499
    #dbg_declare(ptr %actual_fn_ty, !460, !DIExpression(), !500)
  %ne182 = icmp ne i64 %call181, 0, !dbg !499
  %ne.i64183 = zext i1 %ne182 to i64, !dbg !499
  %cond184 = trunc i64 %ne.i64183 to i1, !dbg !499
  br i1 %cond184, label %then185, label %else186, !dbg !499

else178:                                          ; preds = %merge47
  br label %merge179, !dbg !479

merge179:                                         ; preds = %else178, %merge187
  %ifval194 = phi i64 [ 0, %merge187 ], [ 0, %else178 ], !dbg !479
  br label %merge37, !dbg !479

then185:                                          ; preds = %then177
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !479
  %fn_val189 = load i64, ptr %fn_val, align 8, !dbg !479
  %arg_vals190 = load i64, ptr %arg_vals, align 8, !dbg !479
  %a.ptr191 = inttoptr i64 %ctx188 to ptr, !dbg !479
  %a.ptr192 = inttoptr i64 %arg_vals190 to ptr, !dbg !479
  %call193 = call i64 @call_with_actual_fn_type(ptr %a.ptr191, i64 %fn_val189, i64 %call181, ptr %a.ptr192, i64 %add), !dbg !479
  ret i64 %call193, !dbg !479

else186:                                          ; preds = %then177
  br label %merge187, !dbg !479

merge187:                                         ; preds = %else186
  br label %merge179, !dbg !479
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

define i64 @call_with_actual_fn_type(ptr %0, i64 %1, i64 %2, ptr %3, i64 %4) !dbg !399 {
entry:
  %ctx = alloca ptr, align 8, !dbg !362
  store ptr %0, ptr %ctx, align 8, !dbg !362
  %fn_val = alloca i64, align 8, !dbg !362
  store i64 %1, ptr %fn_val, align 8, !dbg !362
  %actual_fn_ty = alloca i64, align 8, !dbg !362
  store i64 %2, ptr %actual_fn_ty, align 8, !dbg !362
  %arg_vals = alloca ptr, align 8, !dbg !362
  store ptr %3, ptr %arg_vals, align 8, !dbg !362
  %total = alloca i64, align 8, !dbg !362
  store i64 %4, ptr %total, align 8, !dbg !362
  %typed_args = alloca i64, align 8, !dbg !501
  %call = call i64 @List.new(), !dbg !501
  store i64 %call, ptr %typed_args, align 8, !dbg !501
    #dbg_declare(ptr %typed_args, !401, !DIExpression(), !502)
  %total1 = load i64, ptr %total, align 8, !dbg !503
  %ti = alloca i64, align 8, !dbg !503
  store i64 0, ptr %ti, align 8, !dbg !503
  br label %for.cond, !dbg !503

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ti, align 8, !dbg !503
  %cmp = icmp slt i64 %i, %total1, !dbg !503
  br i1 %cmp, label %for.body, label %for.end, !dbg !503

for.body:                                         ; preds = %for.cond
  %actual_fn_ty2 = load i64, ptr %actual_fn_ty, align 8, !dbg !504
  %ti3 = load i64, ptr %ti, align 8, !dbg !504
  %call4 = call i64 @vela_fn_type_get_param_type(i64 %actual_fn_ty2, i64 %ti3), !dbg !504
  %param_ty = alloca i64, align 8, !dbg !504
  store i64 %call4, ptr %param_ty, align 8, !dbg !504
    #dbg_declare(ptr %param_ty, !402, !DIExpression(), !505)
  %eq = icmp eq i64 %call4, 0, !dbg !504
  %eq.i64 = zext i1 %eq to i64, !dbg !504
  %cond = trunc i64 %eq.i64 to i1, !dbg !504
  br i1 %cond, label %then, label %else, !dbg !504

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ti, align 8, !dbg !504
  %i.next = add i64 %i.cur, 1, !dbg !504
  store i64 %i.next, ptr %ti, align 8, !dbg !504
  br label %for.cond, !dbg !504

for.end:                                          ; preds = %for.cond
  %actual_fn_ty122 = load i64, ptr %actual_fn_ty, align 8, !dbg !506
  %call123 = call i64 @LLVMGetReturnType(i64 %actual_fn_ty122), !dbg !506
  %actual_ret_ty = alloca i64, align 8, !dbg !506
  store i64 %call123, ptr %actual_ret_ty, align 8, !dbg !506
    #dbg_declare(ptr %actual_ret_ty, !403, !DIExpression(), !507)
  %call_name = alloca ptr, align 8, !dbg !508
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !508
    #dbg_declare(ptr %call_name, !404, !DIExpression(), !509)
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !508
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !508
  %fget126 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr125), !dbg !508
  %eq127 = icmp eq i64 %call123, %fget126, !dbg !508
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !508
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !508
  br i1 %cond129, label %then130, label %else131, !dbg !508

then:                                             ; preds = %for.body
  %typed_args5 = load i64, ptr %typed_args, align 8, !dbg !504
  %arg_vals6 = load i64, ptr %arg_vals, align 8, !dbg !504
  %ti7 = load i64, ptr %ti, align 8, !dbg !504
  %idx = call i64 @List.__index(i64 %arg_vals6, i64 %ti7), !dbg !504
  %call8 = call i64 @List.push(i64 %typed_args5, i64 %idx), !dbg !504
  br label %merge, !dbg !504

else:                                             ; preds = %for.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr = inttoptr i64 %ctx9 to ptr, !dbg !504
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !504
  %eq10 = icmp eq i64 %call4, %fget, !dbg !504
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !504
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !504
  br i1 %cond12, label %then13, label %else14, !dbg !504

merge:                                            ; preds = %merge15, %then
  %ifval121 = phi i64 [ %call8, %then ], [ %ifval120, %merge15 ], !dbg !504
  br label %for.inc, !dbg !504

then13:                                           ; preds = %else
  %typed_args16 = load i64, ptr %typed_args, align 8, !dbg !504
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !504
  %fget19 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr18), !dbg !504
  %arg_vals20 = load i64, ptr %arg_vals, align 8, !dbg !504
  %ti21 = load i64, ptr %ti, align 8, !dbg !504
  %idx22 = call i64 @List.__index(i64 %arg_vals20, i64 %ti21), !dbg !504
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !504
  %fget25 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr24), !dbg !504
  %call26 = call i64 @LLVMBuildIntToPtr(i64 %fget19, i64 %idx22, i64 %fget25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !504
  %call27 = call i64 @List.push(i64 %typed_args16, i64 %call26), !dbg !504
  br label %merge15, !dbg !504

else14:                                           ; preds = %else
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !504
  %fget30 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr29), !dbg !504
  %eq31 = icmp eq i64 %call4, %fget30, !dbg !504
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !504
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !504
  br i1 %cond33, label %then34, label %else35, !dbg !504

merge15:                                          ; preds = %merge36, %then13
  %ifval120 = phi i64 [ %call27, %then13 ], [ %ifval119, %merge36 ], !dbg !504
  br label %merge, !dbg !504

then34:                                           ; preds = %else14
  %typed_args37 = load i64, ptr %typed_args, align 8, !dbg !504
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !504
  %fget40 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr39), !dbg !504
  %arg_vals41 = load i64, ptr %arg_vals, align 8, !dbg !504
  %ti42 = load i64, ptr %ti, align 8, !dbg !504
  %idx43 = call i64 @List.__index(i64 %arg_vals41, i64 %ti42), !dbg !504
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !504
  %fget46 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr45), !dbg !504
  %call47 = call i64 @LLVMBuildTrunc(i64 %fget40, i64 %idx43, i64 %fget46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !504
  %call48 = call i64 @List.push(i64 %typed_args37, i64 %call47), !dbg !504
  br label %merge36, !dbg !504

else35:                                           ; preds = %else14
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !504
  %fget51 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr50), !dbg !504
  %eq52 = icmp eq i64 %call4, %fget51, !dbg !504
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !504
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !504
  br i1 %cond54, label %then55, label %else56, !dbg !504

merge36:                                          ; preds = %merge57, %then34
  %ifval119 = phi i64 [ %call48, %then34 ], [ %ifval118, %merge57 ], !dbg !504
  br label %merge15, !dbg !504

then55:                                           ; preds = %else35
  %typed_args58 = load i64, ptr %typed_args, align 8, !dbg !504
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !504
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !504
  %arg_vals62 = load i64, ptr %arg_vals, align 8, !dbg !504
  %ti63 = load i64, ptr %ti, align 8, !dbg !504
  %idx64 = call i64 @List.__index(i64 %arg_vals62, i64 %ti63), !dbg !504
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !504
  %fget67 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr66), !dbg !504
  %call68 = call i64 @LLVMBuildTrunc(i64 %fget61, i64 %idx64, i64 %fget67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !504
  %call69 = call i64 @List.push(i64 %typed_args58, i64 %call68), !dbg !504
  br label %merge57, !dbg !504

else56:                                           ; preds = %else35
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !504
  %fget72 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr71), !dbg !504
  %eq73 = icmp eq i64 %call4, %fget72, !dbg !504
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !504
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !504
  br i1 %cond75, label %then76, label %else77, !dbg !504

merge57:                                          ; preds = %merge78, %then55
  %ifval118 = phi i64 [ %call69, %then55 ], [ %ifval117, %merge78 ], !dbg !504
  br label %merge36, !dbg !504

then76:                                           ; preds = %else56
  %typed_args79 = load i64, ptr %typed_args, align 8, !dbg !504
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !504
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !504
  %arg_vals83 = load i64, ptr %arg_vals, align 8, !dbg !504
  %ti84 = load i64, ptr %ti, align 8, !dbg !504
  %idx85 = call i64 @List.__index(i64 %arg_vals83, i64 %ti84), !dbg !504
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !504
  %fget88 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr87), !dbg !504
  %call89 = call i64 @LLVMBuildTrunc(i64 %fget82, i64 %idx85, i64 %fget88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !504
  %call90 = call i64 @List.push(i64 %typed_args79, i64 %call89), !dbg !504
  br label %merge78, !dbg !504

else77:                                           ; preds = %else56
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !504
  %fget93 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr92), !dbg !504
  %eq94 = icmp eq i64 %call4, %fget93, !dbg !504
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !504
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !504
  br i1 %cond96, label %then97, label %else98, !dbg !504

merge78:                                          ; preds = %merge99, %then76
  %ifval117 = phi i64 [ %call90, %then76 ], [ %ifval, %merge99 ], !dbg !504
  br label %merge57, !dbg !504

then97:                                           ; preds = %else77
  %typed_args100 = load i64, ptr %typed_args, align 8, !dbg !504
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !504
  %fget103 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr102), !dbg !504
  %arg_vals104 = load i64, ptr %arg_vals, align 8, !dbg !504
  %ti105 = load i64, ptr %ti, align 8, !dbg !504
  %idx106 = call i64 @List.__index(i64 %arg_vals104, i64 %ti105), !dbg !504
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !504
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !504
  %fget109 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr108), !dbg !504
  %call110 = call i64 @LLVMBuildTrunc(i64 %fget103, i64 %idx106, i64 %fget109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !504
  %call111 = call i64 @List.push(i64 %typed_args100, i64 %call110), !dbg !504
  br label %merge99, !dbg !504

else98:                                           ; preds = %else77
  %typed_args112 = load i64, ptr %typed_args, align 8, !dbg !504
  %arg_vals113 = load i64, ptr %arg_vals, align 8, !dbg !504
  %ti114 = load i64, ptr %ti, align 8, !dbg !504
  %idx115 = call i64 @List.__index(i64 %arg_vals113, i64 %ti114), !dbg !504
  %call116 = call i64 @List.push(i64 %typed_args112, i64 %idx115), !dbg !504
  br label %merge99, !dbg !504

merge99:                                          ; preds = %else98, %then97
  %ifval = phi i64 [ %call111, %then97 ], [ %call116, %else98 ], !dbg !504
  br label %merge78, !dbg !504

then130:                                          ; preds = %for.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !510
  br label %merge132, !dbg !510

else131:                                          ; preds = %for.end
  br label %merge132, !dbg !510

merge132:                                         ; preds = %else131, %then130
  %ifval133 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), %then130 ], [ 0, %else131 ], !dbg !510
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !511
  %xm.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !511
  %fget136 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr135), !dbg !511
  %actual_fn_ty137 = load i64, ptr %actual_fn_ty, align 8, !dbg !511
  %fn_val138 = load i64, ptr %fn_val, align 8, !dbg !511
  %typed_args139 = load i64, ptr %typed_args, align 8, !dbg !511
  %call_name140 = load ptr, ptr %call_name, align 8, !dbg !511
  %v.i64 = ptrtoint ptr %call_name140 to i64, !dbg !511
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !511
  %call141 = call i64 @vela_build_call(i64 %fget136, i64 %actual_fn_ty137, i64 %fn_val138, i64 %typed_args139, ptr %a.ptr), !dbg !511
  %raw = alloca i64, align 8, !dbg !511
  store i64 %call141, ptr %raw, align 8, !dbg !511
    #dbg_declare(ptr %raw, !405, !DIExpression(), !512)
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !511
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !511
  %fget144 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr143), !dbg !511
  %eq145 = icmp eq i64 %call123, %fget144, !dbg !511
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !511
  %cond147 = trunc i64 %eq.i64146 to i1, !dbg !511
  br i1 %cond147, label %then148, label %else149, !dbg !511

then148:                                          ; preds = %merge132
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !513
  %a.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !513
  %call153 = call i64 @codegen_target_ty_size(ptr %a.ptr152), !dbg !513
  %call154 = call i64 @LLVMConstInt(i64 %call153, i64 0, i64 0), !dbg !513
  ret i64 %call154, !dbg !513

else149:                                          ; preds = %merge132
  br label %merge150, !dbg !513

merge150:                                         ; preds = %else149
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !513
  %xm.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !513
  %fget157 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr156), !dbg !513
  %eq158 = icmp eq i64 %call123, %fget157, !dbg !513
  %eq.i64159 = zext i1 %eq158 to i64, !dbg !513
  %cond160 = trunc i64 %eq.i64159 to i1, !dbg !513
  br i1 %cond160, label %then161, label %else162, !dbg !513

then161:                                          ; preds = %merge150
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !514
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !514
  %fget166 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr165), !dbg !514
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !514
  %a.ptr168 = inttoptr i64 %ctx167 to ptr, !dbg !514
  %call169 = call i64 @codegen_target_ty_size(ptr %a.ptr168), !dbg !514
  %call170 = call i64 @LLVMBuildPtrToInt(i64 %fget166, i64 %call141, i64 %call169, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !514
  ret i64 %call170, !dbg !514

else162:                                          ; preds = %merge150
  br label %merge163, !dbg !514

merge163:                                         ; preds = %else162
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !514
  %xm.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !514
  %fget173 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr172), !dbg !514
  %eq174 = icmp eq i64 %call123, %fget173, !dbg !514
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !514
  %cond176 = trunc i64 %eq.i64175 to i1, !dbg !514
  br i1 %cond176, label %then177, label %else178, !dbg !514

then177:                                          ; preds = %merge163
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !515
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !515
  %fget182 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr181), !dbg !515
  %ctx183 = load i64, ptr %ctx, align 8, !dbg !515
  %a.ptr184 = inttoptr i64 %ctx183 to ptr, !dbg !515
  %call185 = call i64 @codegen_target_ty_size(ptr %a.ptr184), !dbg !515
  %call186 = call i64 @LLVMBuildZExt(i64 %fget182, i64 %call141, i64 %call185, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !515
  ret i64 %call186, !dbg !515

else178:                                          ; preds = %merge163
  br label %merge179, !dbg !515

merge179:                                         ; preds = %else178
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !515
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !515
  %fget189 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr188), !dbg !515
  %eq190 = icmp eq i64 %call123, %fget189, !dbg !515
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !515
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !515
  br i1 %cond192, label %then193, label %else194, !dbg !515

then193:                                          ; preds = %merge179
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !516
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !516
  %fget198 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr197), !dbg !516
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !516
  %a.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !516
  %call201 = call i64 @codegen_target_ty_size(ptr %a.ptr200), !dbg !516
  %call202 = call i64 @LLVMBuildBitCast(i64 %fget198, i64 %call141, i64 %call201, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !516
  ret i64 %call202, !dbg !516

else194:                                          ; preds = %merge179
  br label %merge195, !dbg !516

merge195:                                         ; preds = %else194
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !516
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !516
  %fget205 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr204), !dbg !516
  %eq206 = icmp eq i64 %call123, %fget205, !dbg !516
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !516
  %or.l = trunc i64 %eq.i64207 to i1, !dbg !516
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !516

or.rhs:                                           ; preds = %merge195
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !516
  %xm.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !516
  %fget210 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr209), !dbg !516
  %eq211 = icmp eq i64 %call123, %fget210, !dbg !516
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !516
  br label %or.merge, !dbg !516

or.merge:                                         ; preds = %or.rhs, %merge195
  %or = phi i64 [ 1, %merge195 ], [ %eq.i64212, %or.rhs ], !dbg !516
  %or.l213 = trunc i64 %or to i1, !dbg !516
  br i1 %or.l213, label %or.merge215, label %or.rhs214, !dbg !516

or.rhs214:                                        ; preds = %or.merge
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !516
  %xm.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !516
  %fget218 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr217), !dbg !516
  %eq219 = icmp eq i64 %call123, %fget218, !dbg !516
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !516
  br label %or.merge215, !dbg !516

or.merge215:                                      ; preds = %or.rhs214, %or.merge
  %or221 = phi i64 [ 1, %or.merge ], [ %eq.i64220, %or.rhs214 ], !dbg !516
  %cond222 = trunc i64 %or221 to i1, !dbg !516
  br i1 %cond222, label %then223, label %else224, !dbg !516

then223:                                          ; preds = %or.merge215
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !517
  %xm.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !517
  %fget228 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr227), !dbg !517
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !517
  %a.ptr230 = inttoptr i64 %ctx229 to ptr, !dbg !517
  %call231 = call i64 @codegen_target_ty_size(ptr %a.ptr230), !dbg !517
  %call232 = call i64 @LLVMBuildZExt(i64 %fget228, i64 %call141, i64 %call231, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !517
  ret i64 %call232, !dbg !517

else224:                                          ; preds = %or.merge215
  br label %merge225, !dbg !517

merge225:                                         ; preds = %else224
  ret i64 %call141, !dbg !398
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
!6 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 130, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "rewritten", scope: !2, file: !1, line: 170, type: !7)
!9 = !DILocalVariable(name: "fe_field", scope: !2, file: !1, line: 177, type: !7)
!10 = !DILocalVariable(name: "id_name", scope: !2, file: !1, line: 180, type: !7)
!11 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 181, type: !7)
!12 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 184, type: !7)
!13 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 185, type: !7)
!14 = !DILocalVariable(name: "ctor_name", scope: !2, file: !1, line: 189, type: !7)
!15 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 190, type: !7)
!16 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 192, type: !7)
!17 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 193, type: !7)
!18 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 194, type: !7)
!19 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 197, type: !7)
!20 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 198, type: !7)
!21 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 200, type: !7)
!22 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 202, type: !7)
!23 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 203, type: !7)
!24 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 211, type: !7)
!25 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 212, type: !7)
!26 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 213, type: !7)
!27 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 214, type: !7)
!28 = !DILocalVariable(name: "qualified", scope: !2, file: !1, line: 219, type: !7)
!29 = !DILocalVariable(name: "qfn", scope: !2, file: !1, line: 220, type: !7)
!30 = !DILocalVariable(name: "q_params", scope: !2, file: !1, line: 227, type: !7)
!31 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 228, type: !7)
!32 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 230, type: !7)
!33 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 241, type: !7)
!34 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 242, type: !7)
!35 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 244, type: !7)
!36 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 246, type: !7)
!37 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 247, type: !7)
!38 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 251, type: !7)
!39 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 252, type: !7)
!40 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 253, type: !7)
!41 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 254, type: !7)
!42 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 255, type: !7)
!43 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 256, type: !7)
!44 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 262, type: !7)
!45 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 264, type: !7)
!46 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 265, type: !7)
!47 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 267, type: !7)
!48 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 269, type: !7)
!49 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 270, type: !7)
!50 = !DILocalVariable(name: "sfn", scope: !2, file: !1, line: 279, type: !7)
!51 = !DILocalVariable(name: "sym_type", scope: !2, file: !1, line: 284, type: !7)
!52 = !DILocalVariable(name: "smfn", scope: !2, file: !1, line: 288, type: !7)
!53 = !DILocalVariable(name: "method_name", scope: !2, file: !1, line: 291, type: !7)
!54 = !DILocalVariable(name: "mfn", scope: !2, file: !1, line: 292, type: !7)
!55 = !DILocalVariable(name: "amfn", scope: !2, file: !1, line: 297, type: !7)
!56 = !DILocalVariable(name: "id_first", scope: !2, file: !1, line: 304, type: !7)
!57 = !DILocalVariable(name: "guessed", scope: !2, file: !1, line: 306, type: !7)
!58 = !DILocalVariable(name: "g_method", scope: !2, file: !1, line: 308, type: !7)
!59 = !DILocalVariable(name: "gmfn", scope: !2, file: !1, line: 309, type: !7)
!60 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 317, type: !7)
!61 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 319, type: !7)
!62 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 326, type: !7)
!63 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 327, type: !7)
!64 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 328, type: !7)
!65 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 330, type: !7)
!66 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 332, type: !7)
!67 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 333, type: !7)
!68 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 336, type: !7)
!69 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 337, type: !7)
!70 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 338, type: !7)
!71 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 339, type: !7)
!72 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 340, type: !7)
!73 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 341, type: !7)
!74 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 342, type: !7)
!75 = !DILocalVariable(name: "aqfn", scope: !2, file: !1, line: 348, type: !7)
!76 = !DILocalVariable(name: "chain_recv", scope: !2, file: !1, line: 354, type: !7)
!77 = !DILocalVariable(name: "str_fn", scope: !2, file: !1, line: 357, type: !7)
!78 = !DILocalVariable(name: "chain_type", scope: !2, file: !1, line: 361, type: !7)
!79 = !DILocalVariable(name: "cstr_fn", scope: !2, file: !1, line: 364, type: !7)
!80 = !DILocalVariable(name: "ct_method", scope: !2, file: !1, line: 367, type: !7)
!81 = !DILocalVariable(name: "ct_fn", scope: !2, file: !1, line: 368, type: !7)
!82 = !DILocalVariable(name: "chain_guess", scope: !2, file: !1, line: 372, type: !7)
!83 = !DILocalVariable(name: "chain_method", scope: !2, file: !1, line: 374, type: !7)
!84 = !DILocalVariable(name: "chain_mfn", scope: !2, file: !1, line: 375, type: !7)
!85 = !DILocalVariable(name: "chain_fn", scope: !2, file: !1, line: 379, type: !7)
!86 = !DILocalVariable(name: "callee", scope: !2, file: !1, line: 388, type: !7)
!87 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 393, type: !7)
!88 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 404, type: !7)
!89 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 405, type: !7)
!90 = !DILocalVariable(name: "arg_vals", scope: !2, file: !1, line: 406, type: !7)
!91 = !DILocalVariable(name: "arg_val", scope: !2, file: !1, line: 408, type: !7)
!92 = !DILocalVariable(name: "callee_name", scope: !2, file: !1, line: 415, type: !7)
!93 = !DILocalVariable(name: "typed_fn_ty", scope: !2, file: !1, line: 423, type: !7)
!94 = !DILocalVariable(name: "typed_args", scope: !2, file: !1, line: 426, type: !7)
!95 = !DILocalVariable(name: "pkey", scope: !2, file: !1, line: 432, type: !7)
!96 = !DILocalVariable(name: "ptype", scope: !2, file: !1, line: 433, type: !7)
!97 = !DILocalVariable(name: "ret_type", scope: !2, file: !1, line: 441, type: !7)
!98 = !DILocalVariable(name: "call_name", scope: !2, file: !1, line: 442, type: !7)
!99 = !DILocalVariable(name: "raw", scope: !2, file: !1, line: 446, type: !7)
!100 = !DILocalVariable(name: "actual_fn_ty", scope: !2, file: !1, line: 455, type: !7)
!101 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 463, type: !7)
!102 = !DILocation(line: 161, column: 17, scope: !2)
!103 = !DILocation(line: 130, column: 13, scope: !2)
!104 = !DILocation(line: 130, scope: !2)
!105 = !DILocation(line: 132, column: 17, scope: !2)
!106 = !DILocation(line: 136, column: 17, scope: !2)
!107 = !DILocation(line: 139, column: 17, scope: !2)
!108 = !DILocation(line: 143, column: 17, scope: !2)
!109 = !DILocation(line: 148, column: 17, scope: !2)
!110 = !DILocation(line: 155, column: 17, scope: !2)
!111 = !DILocation(line: 170, column: 9, scope: !2)
!112 = !DILocation(line: 170, scope: !2)
!113 = !DILocation(line: 171, column: 35, scope: !2)
!114 = !DILocation(line: 380, column: 21, scope: !2)
!115 = !DILocation(line: 388, column: 5, scope: !2)
!116 = !DILocation(line: 388, scope: !2)
!117 = !DILocation(line: 177, column: 13, scope: !2)
!118 = !DILocation(line: 177, scope: !2)
!119 = !DILocation(line: 180, column: 21, scope: !2)
!120 = !DILocation(line: 180, scope: !2)
!121 = !DILocation(line: 181, column: 21, scope: !2)
!122 = !DILocation(line: 181, scope: !2)
!123 = !DILocation(line: 349, column: 21, scope: !2)
!124 = !DILocation(line: 184, column: 25, scope: !2)
!125 = !DILocation(line: 184, scope: !2)
!126 = !DILocation(line: 185, column: 25, scope: !2)
!127 = !DILocation(line: 185, scope: !2)
!128 = !DILocation(line: 215, column: 25, scope: !2)
!129 = !DILocation(line: 219, column: 21, scope: !2)
!130 = !DILocation(line: 219, scope: !2)
!131 = !DILocation(line: 220, column: 21, scope: !2)
!132 = !DILocation(line: 220, scope: !2)
!133 = !DILocation(line: 189, column: 29, scope: !2)
!134 = !DILocation(line: 189, scope: !2)
!135 = !DILocation(line: 190, column: 29, scope: !2)
!136 = !DILocation(line: 190, scope: !2)
!137 = !DILocation(line: 204, column: 29, scope: !2)
!138 = !DILocation(line: 192, column: 33, scope: !2)
!139 = !DILocation(line: 192, scope: !2)
!140 = !DILocation(line: 193, column: 33, scope: !2)
!141 = !DILocation(line: 193, scope: !2)
!142 = !DILocation(line: 194, column: 33, scope: !2)
!143 = !DILocation(line: 194, scope: !2)
!144 = !DILocation(line: 195, column: 33, scope: !2)
!145 = !DILocation(line: 197, column: 29, scope: !2)
!146 = !DILocation(line: 197, scope: !2)
!147 = !DILocation(line: 198, column: 29, scope: !2)
!148 = !DILocation(line: 198, scope: !2)
!149 = !DILocation(line: 200, column: 29, scope: !2)
!150 = !DILocation(line: 200, scope: !2)
!151 = !DILocation(line: 202, column: 29, scope: !2)
!152 = !DILocation(line: 202, scope: !2)
!153 = !DILocation(line: 203, column: 29, scope: !2)
!154 = !DILocation(line: 203, scope: !2)
!155 = !DILocation(line: 208, column: 29, scope: !2)
!156 = !DILocation(line: 211, column: 25, scope: !2)
!157 = !DILocation(line: 211, scope: !2)
!158 = !DILocation(line: 212, column: 25, scope: !2)
!159 = !DILocation(line: 212, scope: !2)
!160 = !DILocation(line: 213, column: 25, scope: !2)
!161 = !DILocation(line: 213, scope: !2)
!162 = !DILocation(line: 214, column: 25, scope: !2)
!163 = !DILocation(line: 214, scope: !2)
!164 = !DILocation(line: 227, column: 25, scope: !2)
!165 = !DILocation(line: 227, scope: !2)
!166 = !DILocation(line: 228, column: 25, scope: !2)
!167 = !DILocation(line: 228, scope: !2)
!168 = !DILocation(line: 274, column: 25, scope: !2)
!169 = !DILocation(line: 230, column: 29, scope: !2)
!170 = !DILocation(line: 230, scope: !2)
!171 = !DILocation(line: 257, column: 33, scope: !2)
!172 = !DILocation(line: 241, column: 37, scope: !2)
!173 = !DILocation(line: 241, scope: !2)
!174 = !DILocation(line: 242, column: 37, scope: !2)
!175 = !DILocation(line: 242, scope: !2)
!176 = !DILocation(line: 244, column: 37, scope: !2)
!177 = !DILocation(line: 244, scope: !2)
!178 = !DILocation(line: 246, column: 37, scope: !2)
!179 = !DILocation(line: 246, scope: !2)
!180 = !DILocation(line: 247, column: 37, scope: !2)
!181 = !DILocation(line: 247, scope: !2)
!182 = !DILocation(line: 248, column: 37, scope: !2)
!183 = !DILocation(line: 251, column: 33, scope: !2)
!184 = !DILocation(line: 251, scope: !2)
!185 = !DILocation(line: 252, column: 33, scope: !2)
!186 = !DILocation(line: 252, scope: !2)
!187 = !DILocation(line: 253, column: 33, scope: !2)
!188 = !DILocation(line: 253, scope: !2)
!189 = !DILocation(line: 254, column: 33, scope: !2)
!190 = !DILocation(line: 254, scope: !2)
!191 = !DILocation(line: 255, column: 33, scope: !2)
!192 = !DILocation(line: 255, scope: !2)
!193 = !DILocation(line: 256, column: 33, scope: !2)
!194 = !DILocation(line: 256, scope: !2)
!195 = !DILocation(line: 262, column: 29, scope: !2)
!196 = !DILocation(line: 262, scope: !2)
!197 = !DILocation(line: 271, column: 33, scope: !2)
!198 = !DILocation(line: 264, column: 33, scope: !2)
!199 = !DILocation(line: 264, scope: !2)
!200 = !DILocation(line: 265, column: 33, scope: !2)
!201 = !DILocation(line: 265, scope: !2)
!202 = !DILocation(line: 267, column: 33, scope: !2)
!203 = !DILocation(line: 267, scope: !2)
!204 = !DILocation(line: 269, column: 33, scope: !2)
!205 = !DILocation(line: 269, scope: !2)
!206 = !DILocation(line: 270, column: 33, scope: !2)
!207 = !DILocation(line: 270, scope: !2)
!208 = !DILocation(line: 279, column: 25, scope: !2)
!209 = !DILocation(line: 279, scope: !2)
!210 = !DILocation(line: 280, column: 25, scope: !2)
!211 = !DILocation(line: 284, column: 21, scope: !2)
!212 = !DILocation(line: 284, scope: !2)
!213 = !DILocation(line: 298, column: 25, scope: !2)
!214 = !DILocation(line: 304, column: 21, scope: !2)
!215 = !DILocation(line: 304, scope: !2)
!216 = !DILocation(line: 288, column: 29, scope: !2)
!217 = !DILocation(line: 288, scope: !2)
!218 = !DILocation(line: 289, column: 29, scope: !2)
!219 = !DILocation(line: 291, column: 25, scope: !2)
!220 = !DILocation(line: 291, scope: !2)
!221 = !DILocation(line: 292, column: 25, scope: !2)
!222 = !DILocation(line: 292, scope: !2)
!223 = !DILocation(line: 294, column: 29, scope: !2)
!224 = !DILocation(line: 297, column: 25, scope: !2)
!225 = !DILocation(line: 297, scope: !2)
!226 = !DILocation(line: 306, column: 25, scope: !2)
!227 = !DILocation(line: 306, scope: !2)
!228 = !DILocation(line: 310, column: 29, scope: !2)
!229 = !DILocation(line: 317, column: 21, scope: !2)
!230 = !DILocation(line: 317, scope: !2)
!231 = !DILocation(line: 308, column: 29, scope: !2)
!232 = !DILocation(line: 308, scope: !2)
!233 = !DILocation(line: 309, column: 29, scope: !2)
!234 = !DILocation(line: 309, scope: !2)
!235 = !DILocation(line: 319, column: 25, scope: !2)
!236 = !DILocation(line: 319, scope: !2)
!237 = !DILocation(line: 343, column: 29, scope: !2)
!238 = !DILocation(line: 348, column: 21, scope: !2)
!239 = !DILocation(line: 348, scope: !2)
!240 = !DILocation(line: 326, column: 33, scope: !2)
!241 = !DILocation(line: 326, scope: !2)
!242 = !DILocation(line: 327, column: 33, scope: !2)
!243 = !DILocation(line: 327, scope: !2)
!244 = !DILocation(line: 328, column: 33, scope: !2)
!245 = !DILocation(line: 328, scope: !2)
!246 = !DILocation(line: 330, column: 33, scope: !2)
!247 = !DILocation(line: 330, scope: !2)
!248 = !DILocation(line: 332, column: 33, scope: !2)
!249 = !DILocation(line: 332, scope: !2)
!250 = !DILocation(line: 333, column: 33, scope: !2)
!251 = !DILocation(line: 333, scope: !2)
!252 = !DILocation(line: 334, column: 33, scope: !2)
!253 = !DILocation(line: 336, column: 29, scope: !2)
!254 = !DILocation(line: 336, scope: !2)
!255 = !DILocation(line: 337, column: 29, scope: !2)
!256 = !DILocation(line: 337, scope: !2)
!257 = !DILocation(line: 338, column: 29, scope: !2)
!258 = !DILocation(line: 338, scope: !2)
!259 = !DILocation(line: 339, column: 29, scope: !2)
!260 = !DILocation(line: 339, scope: !2)
!261 = !DILocation(line: 340, column: 29, scope: !2)
!262 = !DILocation(line: 340, scope: !2)
!263 = !DILocation(line: 341, column: 29, scope: !2)
!264 = !DILocation(line: 341, scope: !2)
!265 = !DILocation(line: 342, column: 29, scope: !2)
!266 = !DILocation(line: 342, scope: !2)
!267 = !DILocation(line: 354, column: 21, scope: !2)
!268 = !DILocation(line: 354, scope: !2)
!269 = !DILocation(line: 357, column: 25, scope: !2)
!270 = !DILocation(line: 357, scope: !2)
!271 = !DILocation(line: 358, column: 25, scope: !2)
!272 = !DILocation(line: 361, column: 21, scope: !2)
!273 = !DILocation(line: 361, scope: !2)
!274 = !DILocation(line: 369, column: 25, scope: !2)
!275 = !DILocation(line: 372, column: 21, scope: !2)
!276 = !DILocation(line: 372, scope: !2)
!277 = !DILocation(line: 364, column: 29, scope: !2)
!278 = !DILocation(line: 364, scope: !2)
!279 = !DILocation(line: 365, column: 29, scope: !2)
!280 = !DILocation(line: 367, column: 25, scope: !2)
!281 = !DILocation(line: 367, scope: !2)
!282 = !DILocation(line: 368, column: 25, scope: !2)
!283 = !DILocation(line: 368, scope: !2)
!284 = !DILocation(line: 374, column: 25, scope: !2)
!285 = !DILocation(line: 374, scope: !2)
!286 = !DILocation(line: 375, column: 25, scope: !2)
!287 = !DILocation(line: 375, scope: !2)
!288 = !DILocation(line: 376, column: 25, scope: !2)
!289 = !DILocation(line: 379, column: 21, scope: !2)
!290 = !DILocation(line: 379, scope: !2)
!291 = !DILocation(line: 398, column: 17, scope: !2)
!292 = !DILocation(line: 404, column: 5, scope: !2)
!293 = !DILocation(line: 404, scope: !2)
!294 = !DILocation(line: 405, column: 5, scope: !2)
!295 = !DILocation(line: 405, scope: !2)
!296 = !DILocation(line: 406, column: 5, scope: !2)
!297 = !DILocation(line: 406, scope: !2)
!298 = !DILocation(line: 407, column: 5, scope: !2)
!299 = !DILocation(line: 393, column: 17, scope: !2)
!300 = !DILocation(line: 393, scope: !2)
!301 = !DILocation(line: 394, column: 24, scope: !2)
!302 = !DILocation(line: 408, column: 9, scope: !2)
!303 = !DILocation(line: 408, scope: !2)
!304 = !DILocation(line: 409, column: 35, scope: !2)
!305 = !DILocation(line: 415, column: 9, scope: !2)
!306 = !DILocation(line: 415, scope: !2)
!307 = !DILocation(line: 457, column: 17, scope: !2)
!308 = !DILocation(line: 463, column: 5, scope: !2)
!309 = !DILocation(line: 463, scope: !2)
!310 = !DILocation(line: 466, column: 5, scope: !2)
!311 = !DILocation(line: 418, column: 29, scope: !2)
!312 = !DILocation(line: 423, column: 13, scope: !2)
!313 = !DILocation(line: 423, scope: !2)
!314 = !DILocation(line: 450, column: 17, scope: !2)
!315 = !DILocation(line: 426, column: 17, scope: !2)
!316 = !DILocation(line: 426, scope: !2)
!317 = !DILocation(line: 427, column: 17, scope: !2)
!318 = !DILocation(line: 433, column: 25, scope: !2)
!319 = !DILocation(line: 441, column: 17, scope: !2)
!320 = !DILocation(line: 441, scope: !2)
!321 = !DILocation(line: 442, column: 17, scope: !2)
!322 = !DILocation(line: 442, scope: !2)
!323 = !DILocation(line: 432, column: 25, scope: !2)
!324 = !DILocation(line: 432, scope: !2)
!325 = !DILocation(line: 433, scope: !2)
!326 = !DILocation(line: 444, column: 31, scope: !2)
!327 = !DILocation(line: 446, column: 17, scope: !2)
!328 = !DILocation(line: 446, scope: !2)
!329 = !DILocation(line: 448, column: 21, scope: !2)
!330 = !DILocation(line: 455, column: 13, scope: !2)
!331 = !DILocation(line: 455, scope: !2)
!332 = distinct !DISubprogram(name: "codegen_call_with_fn", linkageName: "codegen_call_with_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !333)
!333 = !{!334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345, !346}
!334 = !DILocalVariable(name: "args", scope: !332, file: !1, line: 471, type: !7)
!335 = !DILocalVariable(name: "arg_count", scope: !332, file: !1, line: 472, type: !7)
!336 = !DILocalVariable(name: "arg_vals", scope: !332, file: !1, line: 473, type: !7)
!337 = !DILocalVariable(name: "arg_val", scope: !332, file: !1, line: 475, type: !7)
!338 = !DILocalVariable(name: "typed_fn_ty", scope: !332, file: !1, line: 481, type: !7)
!339 = !DILocalVariable(name: "typed_args", scope: !332, file: !1, line: 483, type: !7)
!340 = !DILocalVariable(name: "pkey", scope: !332, file: !1, line: 489, type: !7)
!341 = !DILocalVariable(name: "ptype", scope: !332, file: !1, line: 490, type: !7)
!342 = !DILocalVariable(name: "ret_type", scope: !332, file: !1, line: 498, type: !7)
!343 = !DILocalVariable(name: "call_name", scope: !332, file: !1, line: 499, type: !7)
!344 = !DILocalVariable(name: "raw", scope: !332, file: !1, line: 503, type: !7)
!345 = !DILocalVariable(name: "actual_fn_ty", scope: !332, file: !1, line: 511, type: !7)
!346 = !DILocalVariable(name: "fn_ty", scope: !332, file: !1, line: 517, type: !7)
!347 = !DILocation(line: 471, column: 5, scope: !332)
!348 = !DILocation(line: 471, scope: !332)
!349 = !DILocation(line: 472, column: 5, scope: !332)
!350 = !DILocation(line: 472, scope: !332)
!351 = !DILocation(line: 473, column: 5, scope: !332)
!352 = !DILocation(line: 473, scope: !332)
!353 = !DILocation(line: 474, column: 5, scope: !332)
!354 = !DILocation(line: 475, column: 9, scope: !332)
!355 = !DILocation(line: 475, scope: !332)
!356 = !DILocation(line: 476, column: 35, scope: !332)
!357 = !DILocation(line: 481, column: 9, scope: !332)
!358 = !DILocation(line: 481, scope: !332)
!359 = !DILocation(line: 513, column: 17, scope: !332)
!360 = !DILocation(line: 517, column: 5, scope: !332)
!361 = !DILocation(line: 517, scope: !332)
!362 = !DILocation(line: 518, column: 5, scope: !332)
!363 = !DILocation(line: 483, column: 13, scope: !332)
!364 = !DILocation(line: 483, scope: !332)
!365 = !DILocation(line: 484, column: 13, scope: !332)
!366 = !DILocation(line: 507, column: 13, scope: !332)
!367 = !DILocation(line: 490, column: 21, scope: !332)
!368 = !DILocation(line: 498, column: 13, scope: !332)
!369 = !DILocation(line: 498, scope: !332)
!370 = !DILocation(line: 499, column: 13, scope: !332)
!371 = !DILocation(line: 499, scope: !332)
!372 = !DILocation(line: 489, column: 21, scope: !332)
!373 = !DILocation(line: 489, scope: !332)
!374 = !DILocation(line: 490, scope: !332)
!375 = !DILocation(line: 501, column: 27, scope: !332)
!376 = !DILocation(line: 503, column: 13, scope: !332)
!377 = !DILocation(line: 503, scope: !332)
!378 = !DILocation(line: 505, column: 17, scope: !332)
!379 = !DILocation(line: 511, column: 13, scope: !332)
!380 = !DILocation(line: 511, scope: !332)
!381 = distinct !DISubprogram(name: "codegen_method_call", linkageName: "codegen_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !382)
!382 = !{!383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397}
!383 = !DILocalVariable(name: "arg_vals", scope: !381, file: !1, line: 570, type: !7)
!384 = !DILocalVariable(name: "recv_val", scope: !381, file: !1, line: 572, type: !7)
!385 = !DILocalVariable(name: "args", scope: !381, file: !1, line: 576, type: !7)
!386 = !DILocalVariable(name: "arg_count", scope: !381, file: !1, line: 577, type: !7)
!387 = !DILocalVariable(name: "arg_val", scope: !381, file: !1, line: 579, type: !7)
!388 = !DILocalVariable(name: "total", scope: !381, file: !1, line: 583, type: !7)
!389 = !DILocalVariable(name: "typed_fn_ty", scope: !381, file: !1, line: 586, type: !7)
!390 = !DILocalVariable(name: "typed_args", scope: !381, file: !1, line: 588, type: !7)
!391 = !DILocalVariable(name: "pkey", scope: !381, file: !1, line: 593, type: !7)
!392 = !DILocalVariable(name: "ptype", scope: !381, file: !1, line: 594, type: !7)
!393 = !DILocalVariable(name: "ret_type", scope: !381, file: !1, line: 602, type: !7)
!394 = !DILocalVariable(name: "call_name", scope: !381, file: !1, line: 603, type: !7)
!395 = !DILocalVariable(name: "raw", scope: !381, file: !1, line: 607, type: !7)
!396 = !DILocalVariable(name: "actual_fn_ty", scope: !381, file: !1, line: 615, type: !7)
!397 = !DILocalVariable(name: "fn_ty", scope: !381, file: !1, line: 621, type: !7)
!398 = !DILocation(line: 565, column: 5, scope: !399)
!399 = distinct !DISubprogram(name: "call_with_actual_fn_type", linkageName: "call_with_actual_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !400)
!400 = !{!401, !402, !403, !404, !405}
!401 = !DILocalVariable(name: "typed_args", scope: !399, file: !1, line: 523, type: !7)
!402 = !DILocalVariable(name: "param_ty", scope: !399, file: !1, line: 525, type: !7)
!403 = !DILocalVariable(name: "actual_ret_ty", scope: !399, file: !1, line: 543, type: !7)
!404 = !DILocalVariable(name: "call_name", scope: !399, file: !1, line: 544, type: !7)
!405 = !DILocalVariable(name: "raw", scope: !399, file: !1, line: 548, type: !7)
!406 = !DILocation(line: 570, column: 5, scope: !381)
!407 = !DILocation(line: 570, scope: !381)
!408 = !DILocation(line: 572, column: 5, scope: !381)
!409 = !DILocation(line: 572, scope: !381)
!410 = !DILocation(line: 573, column: 33, scope: !381)
!411 = !DILocation(line: 576, column: 5, scope: !381)
!412 = !DILocation(line: 576, scope: !381)
!413 = !DILocation(line: 577, column: 5, scope: !381)
!414 = !DILocation(line: 577, scope: !381)
!415 = !DILocation(line: 578, column: 5, scope: !381)
!416 = !DILocation(line: 579, column: 9, scope: !381)
!417 = !DILocation(line: 579, scope: !381)
!418 = !DILocation(line: 580, column: 35, scope: !381)
!419 = !DILocation(line: 583, column: 5, scope: !381)
!420 = !DILocation(line: 583, scope: !381)
!421 = !DILocation(line: 586, column: 9, scope: !381)
!422 = !DILocation(line: 586, scope: !381)
!423 = !DILocation(line: 617, column: 17, scope: !381)
!424 = !DILocation(line: 621, column: 5, scope: !381)
!425 = !DILocation(line: 621, scope: !381)
!426 = !DILocation(line: 622, column: 5, scope: !381)
!427 = !DILocation(line: 588, column: 13, scope: !381)
!428 = !DILocation(line: 588, scope: !381)
!429 = !DILocation(line: 589, column: 13, scope: !381)
!430 = !DILocation(line: 611, column: 13, scope: !381)
!431 = !DILocation(line: 594, column: 21, scope: !381)
!432 = !DILocation(line: 602, column: 13, scope: !381)
!433 = !DILocation(line: 602, scope: !381)
!434 = !DILocation(line: 603, column: 13, scope: !381)
!435 = !DILocation(line: 603, scope: !381)
!436 = !DILocation(line: 593, column: 21, scope: !381)
!437 = !DILocation(line: 593, scope: !381)
!438 = !DILocation(line: 594, scope: !381)
!439 = !DILocation(line: 605, column: 27, scope: !381)
!440 = !DILocation(line: 607, column: 13, scope: !381)
!441 = !DILocation(line: 607, scope: !381)
!442 = !DILocation(line: 609, column: 17, scope: !381)
!443 = !DILocation(line: 615, column: 13, scope: !381)
!444 = !DILocation(line: 615, scope: !381)
!445 = distinct !DISubprogram(name: "codegen_method_call_expr", linkageName: "codegen_method_call_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !446)
!446 = !{!447, !448, !449, !450, !451, !452, !453, !454, !455, !456, !457, !458, !459, !460, !461}
!447 = !DILocalVariable(name: "arg_vals", scope: !445, file: !1, line: 627, type: !7)
!448 = !DILocalVariable(name: "recv_val", scope: !445, file: !1, line: 628, type: !7)
!449 = !DILocalVariable(name: "args", scope: !445, file: !1, line: 631, type: !7)
!450 = !DILocalVariable(name: "arg_count", scope: !445, file: !1, line: 632, type: !7)
!451 = !DILocalVariable(name: "arg_val", scope: !445, file: !1, line: 634, type: !7)
!452 = !DILocalVariable(name: "total", scope: !445, file: !1, line: 638, type: !7)
!453 = !DILocalVariable(name: "typed_fn_ty", scope: !445, file: !1, line: 641, type: !7)
!454 = !DILocalVariable(name: "typed_args", scope: !445, file: !1, line: 643, type: !7)
!455 = !DILocalVariable(name: "pkey", scope: !445, file: !1, line: 648, type: !7)
!456 = !DILocalVariable(name: "ptype", scope: !445, file: !1, line: 649, type: !7)
!457 = !DILocalVariable(name: "ret_type", scope: !445, file: !1, line: 657, type: !7)
!458 = !DILocalVariable(name: "call_name", scope: !445, file: !1, line: 658, type: !7)
!459 = !DILocalVariable(name: "raw", scope: !445, file: !1, line: 662, type: !7)
!460 = !DILocalVariable(name: "actual_fn_ty", scope: !445, file: !1, line: 670, type: !7)
!461 = !DILocalVariable(name: "fn_ty", scope: !445, file: !1, line: 676, type: !7)
!462 = !DILocation(line: 627, column: 5, scope: !445)
!463 = !DILocation(line: 627, scope: !445)
!464 = !DILocation(line: 628, column: 5, scope: !445)
!465 = !DILocation(line: 628, scope: !445)
!466 = !DILocation(line: 629, column: 33, scope: !445)
!467 = !DILocation(line: 631, column: 5, scope: !445)
!468 = !DILocation(line: 631, scope: !445)
!469 = !DILocation(line: 632, column: 5, scope: !445)
!470 = !DILocation(line: 632, scope: !445)
!471 = !DILocation(line: 633, column: 5, scope: !445)
!472 = !DILocation(line: 634, column: 9, scope: !445)
!473 = !DILocation(line: 634, scope: !445)
!474 = !DILocation(line: 635, column: 35, scope: !445)
!475 = !DILocation(line: 638, column: 5, scope: !445)
!476 = !DILocation(line: 638, scope: !445)
!477 = !DILocation(line: 641, column: 9, scope: !445)
!478 = !DILocation(line: 641, scope: !445)
!479 = !DILocation(line: 672, column: 17, scope: !445)
!480 = !DILocation(line: 676, column: 5, scope: !445)
!481 = !DILocation(line: 676, scope: !445)
!482 = !DILocation(line: 677, column: 5, scope: !445)
!483 = !DILocation(line: 643, column: 13, scope: !445)
!484 = !DILocation(line: 643, scope: !445)
!485 = !DILocation(line: 644, column: 13, scope: !445)
!486 = !DILocation(line: 666, column: 13, scope: !445)
!487 = !DILocation(line: 649, column: 21, scope: !445)
!488 = !DILocation(line: 657, column: 13, scope: !445)
!489 = !DILocation(line: 657, scope: !445)
!490 = !DILocation(line: 658, column: 13, scope: !445)
!491 = !DILocation(line: 658, scope: !445)
!492 = !DILocation(line: 648, column: 21, scope: !445)
!493 = !DILocation(line: 648, scope: !445)
!494 = !DILocation(line: 649, scope: !445)
!495 = !DILocation(line: 660, column: 27, scope: !445)
!496 = !DILocation(line: 662, column: 13, scope: !445)
!497 = !DILocation(line: 662, scope: !445)
!498 = !DILocation(line: 664, column: 17, scope: !445)
!499 = !DILocation(line: 670, column: 13, scope: !445)
!500 = !DILocation(line: 670, scope: !445)
!501 = !DILocation(line: 523, column: 5, scope: !399)
!502 = !DILocation(line: 523, scope: !399)
!503 = !DILocation(line: 524, column: 5, scope: !399)
!504 = !DILocation(line: 525, column: 9, scope: !399)
!505 = !DILocation(line: 525, scope: !399)
!506 = !DILocation(line: 543, column: 5, scope: !399)
!507 = !DILocation(line: 543, scope: !399)
!508 = !DILocation(line: 544, column: 5, scope: !399)
!509 = !DILocation(line: 544, scope: !399)
!510 = !DILocation(line: 546, column: 19, scope: !399)
!511 = !DILocation(line: 548, column: 5, scope: !399)
!512 = !DILocation(line: 548, scope: !399)
!513 = !DILocation(line: 550, column: 9, scope: !399)
!514 = !DILocation(line: 553, column: 9, scope: !399)
!515 = !DILocation(line: 556, column: 9, scope: !399)
!516 = !DILocation(line: 559, column: 9, scope: !399)
!517 = !DILocation(line: 563, column: 9, scope: !399)
