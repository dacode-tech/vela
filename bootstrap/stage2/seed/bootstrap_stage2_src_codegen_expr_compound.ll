; ModuleID = 'bootstrap/stage2/src/codegen/expr_compound.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_compound.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"cond\00" }>
@.vstr.1 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"then\00" }>
@.vstr.2 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"else\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"merge\00" }>
@.vstr.4 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ifval\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"etag\00" }>
@.vstr.7 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.8 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"etag\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"etag\00" }>
@.vstr.11 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"etag\00" }>
@.vstr.12 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xm.ptr\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fget\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fget\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.19 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"s.ptr\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.29 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c".__field_get_\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.ptr\00" }>
@.vstr.31 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fget\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fget\00" }>
@.vstr.33 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"field access '.\00" }>
@.vstr.34 = internal constant <{ i64, [85 x i8] }> <{ i64 84, [85 x i8] c"' on unknown type \E2\80\94 possible cross-module struct not in current scope (P-LIVE-050)\00" }>
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"incl.end\00" }>
@.vstr.36 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"slc.i64\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.40 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"chr\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"chr\00" }>
@.vstr.43 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"List.__index\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"idx\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.47 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"slc.i64\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.50 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ptr\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.52 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_string_from_ptr_len\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlit\00" }>
@.vstr.54 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"unknown struct in literal or zero fields\00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.57 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"struct.i64\00" }>
@.vstr.58 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"List.with_capacity\00" }>
@.vstr.59 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.60 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"List.push\00" }>
@.vstr.61 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"arr.push\00" }>
@.vstr.62 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bs.diff\00" }>
@.vstr.63 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bs.width\00" }>
@.vstr.64 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bs.full\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bs.shl\00" }>
@.vstr.66 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"bs.nmask\00" }>
@.vstr.67 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"bs.mask\00" }>
@.vstr.68 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bs.shr\00" }>
@.vstr.69 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bs.extract\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @mmio_lookup_register(ptr)

declare i64 @mmio_lookup_periph(ptr)

declare i64 @mmio_codegen_reg_read(ptr, i64, ptr)

declare i64 @mmio_codegen_periph_read(ptr, i64, ptr, ptr)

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

declare i64 @LLVMBuildSelect(i64, i64, i64, i64, ptr)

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

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_target_ptr_bits(ptr)

define i64 @codegen_if(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %e = alloca ptr, align 8
  store ptr %1, ptr %e, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !22
  %e2 = load i64, ptr %e, align 8, !dbg !22
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !22
  %fget = call i64 @IfExpr.__field_get_cond(ptr %xm.ptr), !dbg !22
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !22
  %cond_raw = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %cond_raw, align 8, !dbg !22
    #dbg_declare(ptr %cond_raw, !6, !DIExpression(), !23)
  %eq = icmp eq i64 %call, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !24
  %a.ptr = inttoptr i64 %ctx3 to ptr, !dbg !24
  %call4 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !24
  %call5 = call i64 @LLVMConstInt(i64 %call4, i64 0, i64 0), !dbg !24
  ret i64 %call5, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !25
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !25
  %fget8 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr7), !dbg !25
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !25
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !25
  %fget11 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr10), !dbg !25
  %call12 = call i64 @LLVMBuildTrunc(i64 %fget8, i64 %call, i64 %fget11, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %cond_val = alloca i64, align 8, !dbg !25
  store i64 %call12, ptr %cond_val, align 8, !dbg !25
    #dbg_declare(ptr %cond_val, !8, !DIExpression(), !26)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !27
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !27
  %fget15 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr14), !dbg !27
  %fn_val = alloca i64, align 8, !dbg !27
  store i64 %fget15, ptr %fn_val, align 8, !dbg !27
    #dbg_declare(ptr %fn_val, !9, !DIExpression(), !28)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !29
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !29
  %fget18 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr17), !dbg !29
  %call19 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget18, i64 %fget15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !29
  %then_bb = alloca i64, align 8, !dbg !29
  store i64 %call19, ptr %then_bb, align 8, !dbg !29
    #dbg_declare(ptr %then_bb, !10, !DIExpression(), !30)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !31
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !31
  %fget22 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr21), !dbg !31
  %call23 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget22, i64 %fget15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !31
  %else_bb = alloca i64, align 8, !dbg !31
  store i64 %call23, ptr %else_bb, align 8, !dbg !31
    #dbg_declare(ptr %else_bb, !11, !DIExpression(), !32)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !33
  %fget26 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr25), !dbg !33
  %call27 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget26, i64 %fget15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %merge_bb = alloca i64, align 8, !dbg !33
  store i64 %call27, ptr %merge_bb, align 8, !dbg !33
    #dbg_declare(ptr %merge_bb, !12, !DIExpression(), !34)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !33
  %fget30 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr29), !dbg !33
  %call31 = call i64 @LLVMBuildCondBr(i64 %fget30, i64 %call12, i64 %call19, i64 %call23), !dbg !33
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !33
  %fget34 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr33), !dbg !33
  call void @LLVMPositionBuilderAtEnd(i64 %fget34, i64 %call19), !dbg !33
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !33
  %call36 = call i64 @CodegenCtx.push_scope(i64 %ctx35), !dbg !33
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !35
  %e38 = load i64, ptr %e, align 8, !dbg !35
  %xm.ptr39 = inttoptr i64 %e38 to ptr, !dbg !35
  %fget40 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr39), !dbg !35
  %call41 = call i64 @codegen_block(i64 %ctx37, i64 %fget40), !dbg !35
  %then_val = alloca i64, align 8, !dbg !35
  store i64 %call41, ptr %then_val, align 8, !dbg !35
    #dbg_declare(ptr %then_val, !13, !DIExpression(), !36)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !35
  %call43 = call i64 @CodegenCtx.pop_scope(i64 %ctx42), !dbg !35
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !37
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !37
  %fget46 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr45), !dbg !37
  %call47 = call i64 @LLVMGetInsertBlock(i64 %fget46), !dbg !37
  %then_exit_bb = alloca i64, align 8, !dbg !37
  store i64 %call47, ptr %then_exit_bb, align 8, !dbg !37
    #dbg_declare(ptr %then_exit_bb, !14, !DIExpression(), !38)
  %call48 = call i64 @LLVMGetBasicBlockTerminator(i64 %call47), !dbg !39
  %ne = icmp ne i64 %call48, 0, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  %then_has_term = alloca i64, align 8, !dbg !39
  store i64 %ne.i64, ptr %then_has_term, align 8, !dbg !39
    #dbg_declare(ptr %then_has_term, !15, !DIExpression(), !40)
  %not.cmp = icmp eq i64 %ne.i64, 0, !dbg !39
  %not = zext i1 %not.cmp to i64, !dbg !39
  %cond49 = trunc i64 %not to i1, !dbg !39
  br i1 %cond49, label %then50, label %else51, !dbg !39

then50:                                           ; preds = %merge
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !39
  %xm.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !39
  %fget55 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr54), !dbg !39
  %call56 = call i64 @LLVMBuildBr(i64 %fget55, i64 %call27), !dbg !39
  br label %merge52, !dbg !39

else51:                                           ; preds = %merge
  br label %merge52, !dbg !39

merge52:                                          ; preds = %else51, %then50
  %ifval = phi i64 [ %call56, %then50 ], [ 0, %else51 ], !dbg !39
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !39
  %xm.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !39
  %fget59 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr58), !dbg !39
  call void @LLVMPositionBuilderAtEnd(i64 %fget59, i64 %call23), !dbg !39
  %else_val = alloca i64, align 8, !dbg !41
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !41
  %a.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !41
  %call62 = call i64 @codegen_target_ty_size(ptr %a.ptr61), !dbg !41
  %call63 = call i64 @LLVMConstInt(i64 %call62, i64 0, i64 0), !dbg !41
  store i64 %call63, ptr %else_val, align 8, !dbg !41
    #dbg_declare(ptr %else_val, !16, !DIExpression(), !42)
  %e64 = load i64, ptr %e, align 8, !dbg !41
  %xm.ptr65 = inttoptr i64 %e64 to ptr, !dbg !41
  %fget66 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr65), !dbg !41
  %match.res = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  %tag = and i64 %fget66, 255, !dbg !41
  %tag.val = call i64 @Option.Some(), !dbg !41
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !41
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !41

match.end:                                        ; preds = %match.arm69, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !43
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !44
  %xm.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !44
  %fget74 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr73), !dbg !44
  %call75 = call i64 @LLVMGetInsertBlock(i64 %fget74), !dbg !44
  %else_exit_bb = alloca i64, align 8, !dbg !44
  store i64 %call75, ptr %else_exit_bb, align 8, !dbg !44
    #dbg_declare(ptr %else_exit_bb, !17, !DIExpression(), !45)
  %call76 = call i64 @LLVMGetBasicBlockTerminator(i64 %call75), !dbg !46
  %ne77 = icmp ne i64 %call76, 0, !dbg !46
  %ne.i6478 = zext i1 %ne77 to i64, !dbg !46
  %else_has_term = alloca i64, align 8, !dbg !46
  store i64 %ne.i6478, ptr %else_has_term, align 8, !dbg !46
    #dbg_declare(ptr %else_has_term, !18, !DIExpression(), !47)
  %not.cmp79 = icmp eq i64 %ne.i6478, 0, !dbg !46
  %not80 = zext i1 %not.cmp79 to i64, !dbg !46
  %cond81 = trunc i64 %not80 to i1, !dbg !46
  br i1 %cond81, label %then82, label %else83, !dbg !46

match.arm:                                        ; preds = %merge52
  %payload = ashr i64 %fget66, 8, !dbg !41
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !43
  %call68 = call i64 @codegen_expr(i64 %ctx67, i64 %payload), !dbg !43
  store i64 %call68, ptr %else_val, align 8, !dbg !43
  store i64 %call68, ptr %match.res, align 8, !dbg !43
  br label %match.end, !dbg !43

match.next:                                       ; preds = %merge52
  %tag.val70 = call i64 @Option.None(), !dbg !43
  %match.cmp71 = icmp eq i64 %tag, %tag.val70, !dbg !43
  br i1 %match.cmp71, label %match.arm69, label %match.end, !dbg !43

match.arm69:                                      ; preds = %match.next
  br label %match.end, !dbg !43

then82:                                           ; preds = %match.end
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !46
  %fget87 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr86), !dbg !46
  %call88 = call i64 @LLVMBuildBr(i64 %fget87, i64 %call27), !dbg !46
  br label %merge84, !dbg !46

else83:                                           ; preds = %match.end
  br label %merge84, !dbg !46

merge84:                                          ; preds = %else83, %then82
  %ifval89 = phi i64 [ %call88, %then82 ], [ 0, %else83 ], !dbg !46
  %and.l = trunc i64 %ne.i64 to i1, !dbg !46
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !46

and.rhs:                                          ; preds = %merge84
  %and.r = trunc i64 %ne.i6478 to i1, !dbg !46
  br label %and.merge, !dbg !46

and.merge:                                        ; preds = %and.rhs, %merge84
  %and = phi i64 [ 0, %merge84 ], [ %ne.i6478, %and.rhs ], !dbg !46
  %cond90 = trunc i64 %and to i1, !dbg !46
  br i1 %cond90, label %then91, label %else92, !dbg !46

then91:                                           ; preds = %and.merge
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !46
  %fget96 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr95), !dbg !46
  call void @LLVMPositionBuilderAtEnd(i64 %fget96, i64 %call27), !dbg !46
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !48
  %a.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !48
  %call99 = call i64 @codegen_target_ty_size(ptr %a.ptr98), !dbg !48
  %call100 = call i64 @LLVMConstInt(i64 %call99, i64 0, i64 0), !dbg !48
  ret i64 %call100, !dbg !48

else92:                                           ; preds = %and.merge
  br label %merge93, !dbg !48

merge93:                                          ; preds = %else92
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !48
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !48
  %fget103 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr102), !dbg !48
  call void @LLVMPositionBuilderAtEnd(i64 %fget103, i64 %call27), !dbg !48
  %not.cmp104 = icmp eq i64 %ne.i64, 0, !dbg !48
  %not105 = zext i1 %not.cmp104 to i64, !dbg !48
  %and.l106 = trunc i64 %not105 to i1, !dbg !48
  br i1 %and.l106, label %and.rhs107, label %and.merge108, !dbg !48

and.rhs107:                                       ; preds = %merge93
  %not.cmp109 = icmp eq i64 %ne.i6478, 0, !dbg !48
  %not110 = zext i1 %not.cmp109 to i64, !dbg !48
  %and.r111 = trunc i64 %not110 to i1, !dbg !48
  br label %and.merge108, !dbg !48

and.merge108:                                     ; preds = %and.rhs107, %merge93
  %and112 = phi i64 [ 0, %merge93 ], [ %not110, %and.rhs107 ], !dbg !48
  %cond113 = trunc i64 %and112 to i1, !dbg !48
  br i1 %cond113, label %then114, label %else115, !dbg !48

then114:                                          ; preds = %and.merge108
  %phi_then = alloca i64, align 8, !dbg !49
  store i64 %call41, ptr %phi_then, align 8, !dbg !49
    #dbg_declare(ptr %phi_then, !19, !DIExpression(), !50)
  %phi_then117 = load i64, ptr %phi_then, align 8, !dbg !49
  %eq118 = icmp eq i64 %phi_then117, 0, !dbg !49
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !49
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !49
  br i1 %cond120, label %then121, label %else122, !dbg !49

else115:                                          ; preds = %and.merge108
  br label %merge116, !dbg !51

merge116:                                         ; preds = %else115
  %cond151 = trunc i64 %ne.i64 to i1, !dbg !51
  br i1 %cond151, label %then152, label %else153, !dbg !51

then121:                                          ; preds = %then114
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !52
  %a.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !52
  %call126 = call i64 @codegen_target_ty_size(ptr %a.ptr125), !dbg !52
  %call127 = call i64 @LLVMConstInt(i64 %call126, i64 0, i64 0), !dbg !52
  store i64 %call127, ptr %phi_then, align 8, !dbg !52
  br label %merge123, !dbg !52

else122:                                          ; preds = %then114
  br label %merge123, !dbg !52

merge123:                                         ; preds = %else122, %then121
  %ifval128 = phi i64 [ %call127, %then121 ], [ 0, %else122 ], !dbg !52
  %phi_else = alloca i64, align 8, !dbg !53
  %else_val129 = load i64, ptr %else_val, align 8, !dbg !53
  store i64 %else_val129, ptr %phi_else, align 8, !dbg !53
    #dbg_declare(ptr %phi_else, !20, !DIExpression(), !54)
  %phi_else130 = load i64, ptr %phi_else, align 8, !dbg !53
  %eq131 = icmp eq i64 %phi_else130, 0, !dbg !53
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !53
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !53
  br i1 %cond133, label %then134, label %else135, !dbg !53

then134:                                          ; preds = %merge123
  %ctx137 = load i64, ptr %ctx, align 8, !dbg !55
  %a.ptr138 = inttoptr i64 %ctx137 to ptr, !dbg !55
  %call139 = call i64 @codegen_target_ty_size(ptr %a.ptr138), !dbg !55
  %call140 = call i64 @LLVMConstInt(i64 %call139, i64 0, i64 0), !dbg !55
  store i64 %call140, ptr %phi_else, align 8, !dbg !55
  br label %merge136, !dbg !55

else135:                                          ; preds = %merge123
  br label %merge136, !dbg !55

merge136:                                         ; preds = %else135, %then134
  %ifval141 = phi i64 [ %call140, %then134 ], [ 0, %else135 ], !dbg !55
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !56
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !56
  %fget144 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr143), !dbg !56
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !56
  %a.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !56
  %call147 = call i64 @codegen_target_ty_size(ptr %a.ptr146), !dbg !56
  %call148 = call i64 @LLVMBuildPhi(i64 %fget144, i64 %call147, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !56
  %phi = alloca i64, align 8, !dbg !56
  store i64 %call148, ptr %phi, align 8, !dbg !56
    #dbg_declare(ptr %phi, !21, !DIExpression(), !57)
  %phi_then149 = load i64, ptr %phi_then, align 8, !dbg !56
  %phi_else150 = load i64, ptr %phi_else, align 8, !dbg !56
  call void @vela_phi_add_incoming2(i64 %call148, i64 %phi_then149, i64 %call47, i64 %phi_else150, i64 %call75), !dbg !56
  ret i64 %call148, !dbg !51

then152:                                          ; preds = %merge116
  %else_val155 = load i64, ptr %else_val, align 8, !dbg !58
  ret i64 %else_val155, !dbg !58

else153:                                          ; preds = %merge116
  br label %merge154, !dbg !58

merge154:                                         ; preds = %else153
  ret i64 %call41, !dbg !59
}

declare i64 @codegen_expr(i64, i64)

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_i1(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.push_scope(i64)

declare i64 @codegen_block(i64, i64)

declare i64 @IfExpr.__field_get_then_block(i64)

declare i64 @CodegenCtx.pop_scope(i64)

declare i64 @IfExpr.__field_get_else_branch(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @resolve_cross_module_enum(ptr %0, ptr %1, ptr %2) !dbg !60 {
entry:
  %ctx = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %ctx, align 8, !dbg !59
  %enum_name = alloca ptr, align 8, !dbg !59
  store ptr %1, ptr %enum_name, align 8, !dbg !59
  %variant = alloca ptr, align 8, !dbg !59
  store ptr %2, ptr %variant, align 8, !dbg !59
  %enum_name1 = load ptr, ptr %enum_name, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %enum_name1 to i64, !dbg !73
  %variant2 = load ptr, ptr %variant, align 8, !dbg !73
  %v.i643 = ptrtoint ptr %variant2 to i64, !dbg !73
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !73
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !73
  %r.nat = ptrtoint ptr %call to i64, !dbg !73
  %ctor_name = alloca i64, align 8, !dbg !73
  store i64 %r.nat, ptr %ctor_name, align 8, !dbg !73
    #dbg_declare(ptr %ctor_name, !62, !DIExpression(), !74)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !75
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !75
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !75
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !75
  %call7 = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr6), !dbg !75
  %existing = alloca i64, align 8, !dbg !75
  store i64 %call7, ptr %existing, align 8, !dbg !75
    #dbg_declare(ptr %existing, !63, !DIExpression(), !76)
  %call8 = call i64 @abi_is_typed(), !dbg !75
  %ne = icmp ne i64 %call8, 0, !dbg !75
  %ne.i64 = zext i1 %ne to i64, !dbg !75
  %and.l = trunc i64 %ne.i64 to i1, !dbg !75
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !75

and.rhs:                                          ; preds = %entry
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !75
  %enum_name10 = load ptr, ptr %enum_name, align 8, !dbg !75
  %v.i6411 = ptrtoint ptr %enum_name10 to i64, !dbg !75
  %call12 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx9, i64 %v.i6411), !dbg !75
  %and.r = trunc i64 %call12 to i1, !dbg !75
  br label %and.merge, !dbg !75

and.merge:                                        ; preds = %and.rhs, %entry
  %and = phi i64 [ 0, %entry ], [ %call12, %and.rhs ], !dbg !75
  %cond = trunc i64 %and to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %and.merge
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !77
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !77
  %fget15 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr14), !dbg !77
  %call16 = call i64 @LLVMFunctionType(i64 %fget15, i64 0, i64 0, i64 0), !dbg !77
  %fn_ty = alloca i64, align 8, !dbg !77
  store i64 %call16, ptr %fn_ty, align 8, !dbg !77
    #dbg_declare(ptr %fn_ty, !64, !DIExpression(), !78)
  %ne17 = icmp ne i64 %call7, 0, !dbg !77
  %ne.i6418 = zext i1 %ne17 to i64, !dbg !77
  %cond19 = trunc i64 %ne.i6418 to i1, !dbg !77
  br i1 %cond19, label %then20, label %else21, !dbg !77

else:                                             ; preds = %and.merge
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %ne56 = icmp ne i64 %call7, 0, !dbg !79
  %ne.i6457 = zext i1 %ne56 to i64, !dbg !79
  %cond58 = trunc i64 %ne.i6457 to i1, !dbg !79
  br i1 %cond58, label %then59, label %else60, !dbg !79

then20:                                           ; preds = %then
  %no_args = alloca i64, align 8, !dbg !80
  %call23 = call i64 @List.new(), !dbg !80
  store i64 %call23, ptr %no_args, align 8, !dbg !80
    #dbg_declare(ptr %no_args, !65, !DIExpression(), !81)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !82
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !82
  %fget26 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr25), !dbg !82
  %no_args27 = load i64, ptr %no_args, align 8, !dbg !82
  %call28 = call i64 @vela_build_call(i64 %fget26, i64 %call16, i64 %call7, i64 %no_args27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !82
  %ep = alloca i64, align 8, !dbg !82
  store i64 %call28, ptr %ep, align 8, !dbg !82
    #dbg_declare(ptr %ep, !66, !DIExpression(), !83)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !84
  %xm.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !84
  %fget31 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr30), !dbg !84
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !84
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !84
  %call34 = call i64 @codegen_target_ty_size(ptr %a.ptr33), !dbg !84
  %call35 = call i64 @LLVMBuildPtrToInt(i64 %fget31, i64 %call28, i64 %call34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !84
  ret i64 %call35, !dbg !84

else21:                                           ; preds = %then
  br label %merge22, !dbg !84

merge22:                                          ; preds = %else21
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !85
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !85
  %fget38 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr37), !dbg !85
  %a.ptr39 = inttoptr i64 %r.nat to ptr, !dbg !85
  %call40 = call i64 @LLVMAddFunction(i64 %fget38, ptr %a.ptr39, i64 %call16), !dbg !85
  %fn_ref = alloca i64, align 8, !dbg !85
  store i64 %call40, ptr %fn_ref, align 8, !dbg !85
    #dbg_declare(ptr %fn_ref, !67, !DIExpression(), !86)
  %no_args41 = alloca i64, align 8, !dbg !87
  %call42 = call i64 @List.new(), !dbg !87
  store i64 %call42, ptr %no_args41, align 8, !dbg !87
    #dbg_declare(ptr %no_args41, !68, !DIExpression(), !88)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !89
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !89
  %fget45 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr44), !dbg !89
  %no_args46 = load i64, ptr %no_args41, align 8, !dbg !89
  %call47 = call i64 @vela_build_call(i64 %fget45, i64 %call16, i64 %call40, i64 %no_args46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !89
  %ep48 = alloca i64, align 8, !dbg !89
  store i64 %call47, ptr %ep48, align 8, !dbg !89
    #dbg_declare(ptr %ep48, !69, !DIExpression(), !90)
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !79
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !79
  %fget51 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr50), !dbg !79
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !79
  %a.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !79
  %call54 = call i64 @codegen_target_ty_size(ptr %a.ptr53), !dbg !79
  %call55 = call i64 @LLVMBuildPtrToInt(i64 %fget51, i64 %call47, i64 %call54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !79
  ret i64 %call55, !dbg !79

then59:                                           ; preds = %merge
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !91
  %a.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !91
  %call64 = call i64 @codegen_target_ty_size(ptr %a.ptr63), !dbg !91
  %call65 = call i64 @LLVMFunctionType(i64 %call64, i64 0, i64 0, i64 0), !dbg !91
  %fn_ty66 = alloca i64, align 8, !dbg !91
  store i64 %call65, ptr %fn_ty66, align 8, !dbg !91
    #dbg_declare(ptr %fn_ty66, !70, !DIExpression(), !92)
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !93
  %xm.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !93
  %fget69 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr68), !dbg !93
  %call70 = call i64 @vela_build_call(i64 %fget69, i64 %call65, i64 %call7, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !93
  ret i64 %call70, !dbg !93

else60:                                           ; preds = %merge
  br label %merge61, !dbg !93

merge61:                                          ; preds = %else60
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !94
  %a.ptr72 = inttoptr i64 %ctx71 to ptr, !dbg !94
  %call73 = call i64 @codegen_target_ty_size(ptr %a.ptr72), !dbg !94
  %call74 = call i64 @LLVMFunctionType(i64 %call73, i64 0, i64 0, i64 0), !dbg !94
  %fn_ty75 = alloca i64, align 8, !dbg !94
  store i64 %call74, ptr %fn_ty75, align 8, !dbg !94
    #dbg_declare(ptr %fn_ty75, !71, !DIExpression(), !95)
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !96
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !96
  %fget78 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr77), !dbg !96
  %a.ptr79 = inttoptr i64 %r.nat to ptr, !dbg !96
  %call80 = call i64 @LLVMAddFunction(i64 %fget78, ptr %a.ptr79, i64 %call74), !dbg !96
  %fn_ref81 = alloca i64, align 8, !dbg !96
  store i64 %call80, ptr %fn_ref81, align 8, !dbg !96
    #dbg_declare(ptr %fn_ref81, !72, !DIExpression(), !97)
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !98
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !98
  %fget84 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr83), !dbg !98
  %call85 = call i64 @vela_build_call(i64 %fget84, i64 %call74, i64 %call80, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !98
  ret i64 %call85, !dbg !98
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.enum_type_has_payload(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @List.new()

define i64 @resolve_cross_module_getter(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !99 {
entry:
  %ctx = alloca ptr, align 8, !dbg !98
  store ptr %0, ptr %ctx, align 8, !dbg !98
  %sym_type = alloca ptr, align 8, !dbg !98
  store ptr %1, ptr %sym_type, align 8, !dbg !98
  %field = alloca ptr, align 8, !dbg !98
  store ptr %2, ptr %field, align 8, !dbg !98
  %obj_val = alloca i64, align 8, !dbg !98
  store i64 %3, ptr %obj_val, align 8, !dbg !98
  %sym_type1 = load ptr, ptr %sym_type, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %sym_type1 to i64, !dbg !107
  %field2 = load ptr, ptr %field, align 8, !dbg !107
  %v.i643 = ptrtoint ptr %field2 to i64, !dbg !107
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !107
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !107
  %call = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), ptr %a.ptr4), !dbg !107
  %r.nat = ptrtoint ptr %call to i64, !dbg !107
  %getter = alloca i64, align 8, !dbg !107
  store i64 %r.nat, ptr %getter, align 8, !dbg !107
    #dbg_declare(ptr %getter, !101, !DIExpression(), !108)
  %getter_args = alloca i64, align 8, !dbg !109
  %call5 = call i64 @List.new(), !dbg !109
  store i64 %call5, ptr %getter_args, align 8, !dbg !109
    #dbg_declare(ptr %getter_args, !102, !DIExpression(), !110)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !111
  %call7 = call i64 @get_or_declare_fn(i64 %ctx6, i64 %r.nat, i64 1), !dbg !111
  %fn_ref = alloca i64, align 8, !dbg !111
  store i64 %call7, ptr %fn_ref, align 8, !dbg !111
    #dbg_declare(ptr %fn_ref, !103, !DIExpression(), !112)
  %call8 = call i64 @abi_is_typed(), !dbg !111
  %ne = icmp ne i64 %call8, 0, !dbg !111
  %ne.i64 = zext i1 %ne to i64, !dbg !111
  %cond = trunc i64 %ne.i64 to i1, !dbg !111
  br i1 %cond, label %then, label %else, !dbg !111

then:                                             ; preds = %entry
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !113
  %xm.ptr = inttoptr i64 %ctx9 to ptr, !dbg !113
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !113
  %obj_val10 = load i64, ptr %obj_val, align 8, !dbg !113
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !113
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !113
  %fget13 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr12), !dbg !113
  %call14 = call i64 @LLVMBuildIntToPtr(i64 %fget, i64 %obj_val10, i64 %fget13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !113
  %obj_ptr = alloca i64, align 8, !dbg !113
  store i64 %call14, ptr %obj_ptr, align 8, !dbg !113
    #dbg_declare(ptr %obj_ptr, !104, !DIExpression(), !114)
  %getter_args15 = load i64, ptr %getter_args, align 8, !dbg !113
  %call16 = call i64 @List.push(i64 %getter_args15, i64 %call14), !dbg !113
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !115
  %a.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !115
  %call19 = call i64 @codegen_target_ty_size(ptr %a.ptr18), !dbg !115
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !115
  %fget22 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr21), !dbg !115
  %call23 = call i64 @vela_make_fn_type_i64(i64 %call19, i64 %fget22, i64 1, i64 0), !dbg !115
  %fn_ty = alloca i64, align 8, !dbg !115
  store i64 %call23, ptr %fn_ty, align 8, !dbg !115
    #dbg_declare(ptr %fn_ty, !105, !DIExpression(), !116)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !117
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !117
  %fget26 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr25), !dbg !117
  %getter_args27 = load i64, ptr %getter_args, align 8, !dbg !117
  %call28 = call i64 @vela_build_call(i64 %fget26, i64 %call23, i64 %call7, i64 %getter_args27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !117
  ret i64 %call28, !dbg !117

else:                                             ; preds = %entry
  br label %merge, !dbg !117

merge:                                            ; preds = %else
  %getter_args29 = load i64, ptr %getter_args, align 8, !dbg !117
  %obj_val30 = load i64, ptr %obj_val, align 8, !dbg !117
  %call31 = call i64 @List.push(i64 %getter_args29, i64 %obj_val30), !dbg !117
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !118
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !118
  %call34 = call i64 @codegen_target_ty_size(ptr %a.ptr33), !dbg !118
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !118
  %a.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !118
  %call37 = call i64 @codegen_target_ty_size(ptr %a.ptr36), !dbg !118
  %call38 = call i64 @vela_make_fn_type_i64(i64 %call34, i64 %call37, i64 1, i64 0), !dbg !118
  %fn_ty39 = alloca i64, align 8, !dbg !118
  store i64 %call38, ptr %fn_ty39, align 8, !dbg !118
    #dbg_declare(ptr %fn_ty39, !106, !DIExpression(), !119)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !120
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !120
  %fget42 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr41), !dbg !120
  %getter_args43 = load i64, ptr %getter_args, align 8, !dbg !120
  %call44 = call i64 @vela_build_call(i64 %fget42, i64 %call38, i64 %call7, i64 %getter_args43, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !120
  ret i64 %call44, !dbg !120
}

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @List.push(i64, i64)

define i64 @codegen_field(ptr %0, ptr %1) !dbg !121 {
entry:
  %ctx = alloca ptr, align 8, !dbg !120
  store ptr %0, ptr %ctx, align 8, !dbg !120
  %e = alloca ptr, align 8, !dbg !120
  store ptr %1, ptr %e, align 8, !dbg !120
  %e1 = load i64, ptr %e, align 8, !dbg !120
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !120
  %fget = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr), !dbg !120
  %match.res = alloca i64, align 8, !dbg !120
  store i64 0, ptr %match.res, align 8, !dbg !120
  %is.null = icmp eq i64 %fget, 0, !dbg !120
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !120

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !120
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !120
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !120
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !120
  br label %tag.done, !dbg !120

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !120
  br label %tag.done, !dbg !120

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !120
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !120
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !120
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !120
  %ctag = zext i8 %ctag.i8 to i64, !dbg !120
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !120
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !120

match.end:                                        ; preds = %match.arm208, %merge196
  %match.val = load i64, ptr %match.res, align 8, !dbg !167
  %e209 = load i64, ptr %e, align 8, !dbg !167
  %xm.ptr210 = inttoptr i64 %e209 to ptr, !dbg !167
  %fget211 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr210), !dbg !167
  %match.res212 = alloca i64, align 8, !dbg !167
  store i64 0, ptr %match.res212, align 8, !dbg !167
  %is.null213 = icmp eq i64 %fget211, 0, !dbg !167
  br i1 %is.null213, label %tag.null215, label %tag.gep214, !dbg !167

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !120
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !120
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !120
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !168
  %id_name = alloca i64, align 8, !dbg !168
  store i64 %call, ptr %id_name, align 8, !dbg !168
    #dbg_declare(ptr %id_name, !123, !DIExpression(), !169)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !170
  %call2 = call i64 @mmio_lookup_register(ptr %a.ptr), !dbg !170
  %reg_idx = alloca i64, align 8, !dbg !170
  store i64 %call2, ptr %reg_idx, align 8, !dbg !170
    #dbg_declare(ptr %reg_idx, !124, !DIExpression(), !171)
  %ne = icmp ne i64 %call2, -1, !dbg !170
  %ne.i64 = zext i1 %ne to i64, !dbg !170
  %cond = trunc i64 %ne.i64 to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

match.next:                                       ; preds = %tag.done
  br label %match.arm208, !dbg !167

then:                                             ; preds = %match.arm
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !172
  %e4 = load i64, ptr %e, align 8, !dbg !172
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !172
  %fget6 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr5), !dbg !172
  %a.ptr7 = inttoptr i64 %ctx3 to ptr, !dbg !172
  %a.ptr8 = inttoptr i64 %fget6 to ptr, !dbg !172
  %call9 = call i64 @mmio_codegen_reg_read(ptr %a.ptr7, i64 %call2, ptr %a.ptr8), !dbg !172
  ret i64 %call9, !dbg !172

else:                                             ; preds = %match.arm
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %a.ptr10 = inttoptr i64 %call to ptr, !dbg !173
  %call11 = call i64 @mmio_lookup_periph(ptr %a.ptr10), !dbg !173
  %periph_idx = alloca i64, align 8, !dbg !173
  store i64 %call11, ptr %periph_idx, align 8, !dbg !173
    #dbg_declare(ptr %periph_idx, !125, !DIExpression(), !174)
  %ne12 = icmp ne i64 %call11, -1, !dbg !173
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !173
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !173
  br i1 %cond14, label %then15, label %else16, !dbg !173

then15:                                           ; preds = %merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !175
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !175
  %call20 = call i64 @codegen_target_ty_size(ptr %a.ptr19), !dbg !175
  %call21 = call i64 @LLVMConstInt(i64 %call20, i64 0, i64 0), !dbg !175
  ret i64 %call21, !dbg !175

else16:                                           ; preds = %merge
  br label %merge17, !dbg !175

merge17:                                          ; preds = %else16
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !176
  %e23 = load i64, ptr %e, align 8, !dbg !176
  %xm.ptr24 = inttoptr i64 %e23 to ptr, !dbg !176
  %fget25 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr24), !dbg !176
  %call26 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx22, i64 %call, i64 %fget25), !dbg !176
  %tag27 = alloca i64, align 8, !dbg !176
  store i64 %call26, ptr %tag27, align 8, !dbg !176
    #dbg_declare(ptr %tag27, !126, !DIExpression(), !177)
  %ne28 = icmp ne i64 %call26, -1, !dbg !176
  %ne.i6429 = zext i1 %ne28 to i64, !dbg !176
  %cond30 = trunc i64 %ne.i6429 to i1, !dbg !176
  br i1 %cond30, label %then31, label %else32, !dbg !176

then31:                                           ; preds = %merge17
  %call34 = call i64 @abi_is_typed(), !dbg !176
  %ne35 = icmp ne i64 %call34, 0, !dbg !176
  %ne.i6436 = zext i1 %ne35 to i64, !dbg !176
  %and.l = trunc i64 %ne.i6436 to i1, !dbg !176
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !176

else32:                                           ; preds = %merge17
  br label %merge33, !dbg !178

merge33:                                          ; preds = %else32
  %a.ptr74 = inttoptr i64 %call to ptr, !dbg !179
  %call75 = call i64 @byte_at(ptr %a.ptr74, i64 0), !dbg !179
  %first_byte = alloca i64, align 8, !dbg !179
  store i64 %call75, ptr %first_byte, align 8, !dbg !179
    #dbg_declare(ptr %first_byte, !132, !DIExpression(), !180)
  %ge = icmp sge i64 %call75, 65, !dbg !179
  %ge.i64 = zext i1 %ge to i64, !dbg !179
  %and.l76 = trunc i64 %ge.i64 to i1, !dbg !179
  br i1 %and.l76, label %and.rhs77, label %and.merge78, !dbg !179

and.rhs:                                          ; preds = %then31
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !176
  %call38 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx37, i64 %call), !dbg !176
  %ne39 = icmp ne i64 %call38, 0, !dbg !176
  %ne.i6440 = zext i1 %ne39 to i64, !dbg !176
  %and.r = trunc i64 %ne.i6440 to i1, !dbg !176
  br label %and.merge, !dbg !176

and.merge:                                        ; preds = %and.rhs, %then31
  %and = phi i64 [ 0, %then31 ], [ %ne.i6440, %and.rhs ], !dbg !176
  %cond41 = trunc i64 %and to i1, !dbg !176
  br i1 %cond41, label %then42, label %else43, !dbg !176

then42:                                           ; preds = %and.merge
  %e45 = load i64, ptr %e, align 8, !dbg !181
  %xm.ptr46 = inttoptr i64 %e45 to ptr, !dbg !181
  %fget47 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr46), !dbg !181
  %a.ptr48 = inttoptr i64 %call to ptr, !dbg !181
  %a.ptr49 = inttoptr i64 %fget47 to ptr, !dbg !181
  %call50 = call ptr @vela_str_concat3(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), ptr %a.ptr49), !dbg !181
  %r.nat = ptrtoint ptr %call50 to i64, !dbg !181
  %ctor_name = alloca i64, align 8, !dbg !181
  store i64 %r.nat, ptr %ctor_name, align 8, !dbg !181
    #dbg_declare(ptr %ctor_name, !127, !DIExpression(), !182)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !183
  %call52 = call i64 @get_or_declare_fn(i64 %ctx51, i64 %r.nat, i64 0), !dbg !183
  %ctor_fn = alloca i64, align 8, !dbg !183
  store i64 %call52, ptr %ctor_fn, align 8, !dbg !183
    #dbg_declare(ptr %ctor_fn, !128, !DIExpression(), !184)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !185
  %xm.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !185
  %fget55 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr54), !dbg !185
  %call56 = call i64 @LLVMFunctionType(i64 %fget55, i64 0, i64 0, i64 0), !dbg !185
  %ctor_ty = alloca i64, align 8, !dbg !185
  store i64 %call56, ptr %ctor_ty, align 8, !dbg !185
    #dbg_declare(ptr %ctor_ty, !129, !DIExpression(), !186)
  %no_args = alloca i64, align 8, !dbg !187
  %call57 = call i64 @List.new(), !dbg !187
  store i64 %call57, ptr %no_args, align 8, !dbg !187
    #dbg_declare(ptr %no_args, !130, !DIExpression(), !188)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !189
  %xm.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !189
  %fget60 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr59), !dbg !189
  %no_args61 = load i64, ptr %no_args, align 8, !dbg !189
  %call62 = call i64 @vela_build_call(i64 %fget60, i64 %call56, i64 %call52, i64 %no_args61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !189
  %ep = alloca i64, align 8, !dbg !189
  store i64 %call62, ptr %ep, align 8, !dbg !189
    #dbg_declare(ptr %ep, !131, !DIExpression(), !190)
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !191
  %xm.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !191
  %fget65 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr64), !dbg !191
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !191
  %a.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !191
  %call68 = call i64 @codegen_target_ty_size(ptr %a.ptr67), !dbg !191
  %call69 = call i64 @LLVMBuildPtrToInt(i64 %fget65, i64 %call62, i64 %call68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !191
  ret i64 %call69, !dbg !191

else43:                                           ; preds = %and.merge
  br label %merge44, !dbg !191

merge44:                                          ; preds = %else43
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !178
  %a.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !178
  %call72 = call i64 @codegen_target_ty_size(ptr %a.ptr71), !dbg !178
  %call73 = call i64 @LLVMConstInt(i64 %call72, i64 %call26, i64 0), !dbg !178
  ret i64 %call73, !dbg !178

and.rhs77:                                        ; preds = %merge33
  %le = icmp sle i64 %call75, 90, !dbg !179
  %le.i64 = zext i1 %le to i64, !dbg !179
  %and.r79 = trunc i64 %le.i64 to i1, !dbg !179
  br label %and.merge78, !dbg !179

and.merge78:                                      ; preds = %and.rhs77, %merge33
  %and80 = phi i64 [ 0, %merge33 ], [ %le.i64, %and.rhs77 ], !dbg !179
  %cond81 = trunc i64 %and80 to i1, !dbg !179
  br i1 %cond81, label %then82, label %else83, !dbg !179

then82:                                           ; preds = %and.merge78
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !179
  %call86 = call i64 @CodegenCtx.lookup_sym(i64 %ctx85, i64 %call), !dbg !179
  %eq = icmp eq i64 %call86, 0, !dbg !179
  %eq.i64 = zext i1 %eq to i64, !dbg !179
  %cond87 = trunc i64 %eq.i64 to i1, !dbg !179
  br i1 %cond87, label %then88, label %else89, !dbg !179

else83:                                           ; preds = %and.merge78
  br label %merge84, !dbg !192

merge84:                                          ; preds = %else83, %merge90
  %ifval = phi i64 [ 0, %merge90 ], [ 0, %else83 ], !dbg !192
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !193
  %call100 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx99, i64 %call), !dbg !193
  %sym_type = alloca i64, align 8, !dbg !193
  store i64 %call100, ptr %sym_type, align 8, !dbg !193
    #dbg_declare(ptr %sym_type, !134, !DIExpression(), !194)
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !195
  %call102 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx101, i64 %call100), !dbg !195
  %fcount = alloca i64, align 8, !dbg !195
  store i64 %call102, ptr %fcount, align 8, !dbg !195
    #dbg_declare(ptr %fcount, !135, !DIExpression(), !196)
  %gt = icmp sgt i64 %call102, 0, !dbg !195
  %gt.i64 = zext i1 %gt to i64, !dbg !195
  %cond103 = trunc i64 %gt.i64 to i1, !dbg !195
  br i1 %cond103, label %then104, label %else105, !dbg !195

then88:                                           ; preds = %then82
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !197
  %e92 = load i64, ptr %e, align 8, !dbg !197
  %xm.ptr93 = inttoptr i64 %e92 to ptr, !dbg !197
  %fget94 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr93), !dbg !197
  %a.ptr95 = inttoptr i64 %ctx91 to ptr, !dbg !197
  %a.ptr96 = inttoptr i64 %call to ptr, !dbg !197
  %a.ptr97 = inttoptr i64 %fget94 to ptr, !dbg !197
  %call98 = call i64 @resolve_cross_module_enum(ptr %a.ptr95, ptr %a.ptr96, ptr %a.ptr97), !dbg !197
  %xr = alloca i64, align 8, !dbg !197
  store i64 %call98, ptr %xr, align 8, !dbg !197
    #dbg_declare(ptr %xr, !133, !DIExpression(), !198)
  ret i64 %call98, !dbg !192

else89:                                           ; preds = %then82
  br label %merge90, !dbg !192

merge90:                                          ; preds = %else89
  br label %merge84, !dbg !192

then104:                                          ; preds = %merge84
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !199
  %e108 = load i64, ptr %e, align 8, !dbg !199
  %xm.ptr109 = inttoptr i64 %e108 to ptr, !dbg !199
  %fget110 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr109), !dbg !199
  %call111 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx107, i64 %call100, i64 %fget110), !dbg !199
  %fidx = alloca i64, align 8, !dbg !199
  store i64 %call111, ptr %fidx, align 8, !dbg !199
    #dbg_declare(ptr %fidx, !136, !DIExpression(), !200)
  %ne112 = icmp ne i64 %call111, -1, !dbg !199
  %ne.i64113 = zext i1 %ne112 to i64, !dbg !199
  %cond114 = trunc i64 %ne.i64113 to i1, !dbg !199
  br i1 %cond114, label %then115, label %else116, !dbg !199

else105:                                          ; preds = %merge84
  br label %merge106, !dbg !201

merge106:                                         ; preds = %else105, %merge117
  %ifval191 = phi i64 [ 0, %merge117 ], [ 0, %else105 ], !dbg !201
  %call192 = call i64 @__expr_str_eq(i64 %call100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !201
  %not.cmp = icmp eq i64 %call192, 0, !dbg !201
  %not = zext i1 %not.cmp to i64, !dbg !201
  %cond193 = trunc i64 %not to i1, !dbg !201
  br i1 %cond193, label %then194, label %else195, !dbg !201

then115:                                          ; preds = %then104
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !202
  %call119 = call i64 @codegen_ident(i64 %ctx118, i64 %payload), !dbg !202
  %obj_val = alloca i64, align 8, !dbg !202
  store i64 %call119, ptr %obj_val, align 8, !dbg !202
    #dbg_declare(ptr %obj_val, !137, !DIExpression(), !203)
  %call120 = call i64 @abi_is_typed(), !dbg !202
  %ne121 = icmp ne i64 %call120, 0, !dbg !202
  %ne.i64122 = zext i1 %ne121 to i64, !dbg !202
  %cond123 = trunc i64 %ne.i64122 to i1, !dbg !202
  br i1 %cond123, label %then124, label %else125, !dbg !202

else116:                                          ; preds = %then104
  br label %merge117, !dbg !201

merge117:                                         ; preds = %else116
  br label %merge106, !dbg !201

then124:                                          ; preds = %then115
  %sty = alloca i64, align 8, !dbg !204
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !204
  %call128 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx127, i64 %call100), !dbg !204
  store i64 %call128, ptr %sty, align 8, !dbg !204
    #dbg_declare(ptr %sty, !138, !DIExpression(), !205)
  %sty129 = load i64, ptr %sty, align 8, !dbg !204
  %eq130 = icmp eq i64 %sty129, 0, !dbg !204
  %eq.i64131 = zext i1 %eq130 to i64, !dbg !204
  %cond132 = trunc i64 %eq.i64131 to i1, !dbg !204
  br i1 %cond132, label %then133, label %else134, !dbg !204

else125:                                          ; preds = %then115
  br label %merge126, !dbg !206

merge126:                                         ; preds = %else125
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !207
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !207
  %fget166 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr165), !dbg !207
  %call167 = call i64 @vela_make_struct_type_i64(i64 %fget166, i64 %call102), !dbg !207
  %struct_ty = alloca i64, align 8, !dbg !207
  store i64 %call167, ptr %struct_ty, align 8, !dbg !207
    #dbg_declare(ptr %struct_ty, !141, !DIExpression(), !208)
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !209
  %fget170 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr169), !dbg !209
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !209
  %fget173 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr172), !dbg !209
  %call174 = call i64 @LLVMBuildIntToPtr(i64 %fget170, i64 %call119, i64 %fget173, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !209
  %ptr_val = alloca i64, align 8, !dbg !209
  store i64 %call174, ptr %ptr_val, align 8, !dbg !209
    #dbg_declare(ptr %ptr_val, !142, !DIExpression(), !210)
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !211
  %xm.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !211
  %fget177 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr176), !dbg !211
  %call178 = call i64 @vela_build_struct_gep(i64 %fget177, i64 %call167, i64 %call174, i64 %call111, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !211
  %gep179 = alloca i64, align 8, !dbg !211
  store i64 %call178, ptr %gep179, align 8, !dbg !211
    #dbg_declare(ptr %gep179, !143, !DIExpression(), !212)
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !201
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !201
  %fget182 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr181), !dbg !201
  %ctx183 = load i64, ptr %ctx, align 8, !dbg !201
  %a.ptr184 = inttoptr i64 %ctx183 to ptr, !dbg !201
  %call185 = call i64 @codegen_target_ty_size(ptr %a.ptr184), !dbg !201
  %e186 = load i64, ptr %e, align 8, !dbg !201
  %xm.ptr187 = inttoptr i64 %e186 to ptr, !dbg !201
  %fget188 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr187), !dbg !201
  %a.ptr189 = inttoptr i64 %fget188 to ptr, !dbg !201
  %call190 = call i64 @LLVMBuildLoad2(i64 %fget182, i64 %call185, i64 %call178, ptr %a.ptr189), !dbg !201
  ret i64 %call190, !dbg !201

then133:                                          ; preds = %then124
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !213
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !213
  %fget138 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr137), !dbg !213
  %call139 = call i64 @vela_make_struct_type_i64(i64 %fget138, i64 %call102), !dbg !213
  store i64 %call139, ptr %sty, align 8, !dbg !213
  br label %merge135, !dbg !213

else134:                                          ; preds = %then124
  br label %merge135, !dbg !213

merge135:                                         ; preds = %else134, %then133
  %ifval140 = phi i64 [ %call139, %then133 ], [ 0, %else134 ], !dbg !213
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !214
  %xm.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !214
  %fget143 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr142), !dbg !214
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !214
  %xm.ptr145 = inttoptr i64 %ctx144 to ptr, !dbg !214
  %fget146 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr145), !dbg !214
  %call147 = call i64 @LLVMBuildIntToPtr(i64 %fget143, i64 %call119, i64 %fget146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !214
  %obj_ptr = alloca i64, align 8, !dbg !214
  store i64 %call147, ptr %obj_ptr, align 8, !dbg !214
    #dbg_declare(ptr %obj_ptr, !139, !DIExpression(), !215)
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !216
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !216
  %fget150 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr149), !dbg !216
  %sty151 = load i64, ptr %sty, align 8, !dbg !216
  %call152 = call i64 @vela_build_struct_gep(i64 %fget150, i64 %sty151, i64 %call147, i64 %call111, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !216
  %gep = alloca i64, align 8, !dbg !216
  store i64 %call152, ptr %gep, align 8, !dbg !216
    #dbg_declare(ptr %gep, !140, !DIExpression(), !217)
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !206
  %xm.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !206
  %fget155 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr154), !dbg !206
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !206
  %a.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !206
  %call158 = call i64 @codegen_target_ty_size(ptr %a.ptr157), !dbg !206
  %e159 = load i64, ptr %e, align 8, !dbg !206
  %xm.ptr160 = inttoptr i64 %e159 to ptr, !dbg !206
  %fget161 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr160), !dbg !206
  %a.ptr162 = inttoptr i64 %fget161 to ptr, !dbg !206
  %call163 = call i64 @LLVMBuildLoad2(i64 %fget155, i64 %call158, i64 %call152, ptr %a.ptr162), !dbg !206
  ret i64 %call163, !dbg !206

then194:                                          ; preds = %merge106
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !218
  %call198 = call i64 @codegen_ident(i64 %ctx197, i64 %payload), !dbg !218
  %obj_val199 = alloca i64, align 8, !dbg !218
  store i64 %call198, ptr %obj_val199, align 8, !dbg !218
    #dbg_declare(ptr %obj_val199, !144, !DIExpression(), !219)
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !167
  %e201 = load i64, ptr %e, align 8, !dbg !167
  %xm.ptr202 = inttoptr i64 %e201 to ptr, !dbg !167
  %fget203 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr202), !dbg !167
  %a.ptr204 = inttoptr i64 %ctx200 to ptr, !dbg !167
  %a.ptr205 = inttoptr i64 %call100 to ptr, !dbg !167
  %a.ptr206 = inttoptr i64 %fget203 to ptr, !dbg !167
  %call207 = call i64 @resolve_cross_module_getter(ptr %a.ptr204, ptr %a.ptr205, ptr %a.ptr206, i64 %call198), !dbg !167
  ret i64 %call207, !dbg !167

else195:                                          ; preds = %merge106
  br label %merge196, !dbg !167

merge196:                                         ; preds = %else195
  store i64 0, ptr %match.res, align 8, !dbg !167
  br label %match.end, !dbg !167

match.arm208:                                     ; preds = %match.next
  br label %match.end, !dbg !167

tag.gep214:                                       ; preds = %match.end
  %subj.ptr217 = inttoptr i64 %fget211 to ptr, !dbg !167
  %tag.ptr218 = getelementptr inbounds nuw %Expr, ptr %subj.ptr217, i32 0, i32 0, !dbg !167
  %tag.i8219 = load i8, ptr %tag.ptr218, align 1, !dbg !167
  %tag.ext220 = zext i8 %tag.i8219 to i64, !dbg !167
  br label %tag.done216, !dbg !167

tag.null215:                                      ; preds = %match.end
  %tag.mask221 = and i64 %fget211, 255, !dbg !167
  br label %tag.done216, !dbg !167

tag.done216:                                      ; preds = %tag.null215, %tag.gep214
  %tag222 = phi i64 [ %tag.ext220, %tag.gep214 ], [ %tag.mask221, %tag.null215 ], !dbg !167
  %ctor.ptr225 = call ptr @Expr.Field(), !dbg !167
  %ctag.ptr226 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr225, i32 0, i32 0, !dbg !167
  %ctag.i8227 = load i8, ptr %ctag.ptr226, align 1, !dbg !167
  %ctag228 = zext i8 %ctag.i8227 to i64, !dbg !167
  %match.cmp229 = icmp eq i64 %tag222, %ctag228, !dbg !167
  br i1 %match.cmp229, label %match.arm224, label %match.next230, !dbg !167

match.end223:                                     ; preds = %match.arm277, %match.end247
  %match.val278 = load i64, ptr %match.res212, align 8, !dbg !220
  %ctx279 = load i64, ptr %ctx, align 8, !dbg !221
  %e280 = load i64, ptr %e, align 8, !dbg !221
  %xm.ptr281 = inttoptr i64 %e280 to ptr, !dbg !221
  %fget282 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr281), !dbg !221
  %call283 = call i64 @infer_field_expr_type(i64 %ctx279, i64 %fget282), !dbg !221
  %inner_type = alloca i64, align 8, !dbg !221
  store i64 %call283, ptr %inner_type, align 8, !dbg !221
    #dbg_declare(ptr %inner_type, !148, !DIExpression(), !222)
  %e284 = load i64, ptr %e, align 8, !dbg !223
  %xm.ptr285 = inttoptr i64 %e284 to ptr, !dbg !223
  %fget286 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr285), !dbg !223
  %field_name = alloca i64, align 8, !dbg !223
  store i64 %fget286, ptr %field_name, align 8, !dbg !223
    #dbg_declare(ptr %field_name, !149, !DIExpression(), !224)
  %ctx287 = load i64, ptr %ctx, align 8, !dbg !225
  %e288 = load i64, ptr %e, align 8, !dbg !225
  %xm.ptr289 = inttoptr i64 %e288 to ptr, !dbg !225
  %fget290 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr289), !dbg !225
  %call291 = call i64 @codegen_expr(i64 %ctx287, i64 %fget290), !dbg !225
  %obj = alloca i64, align 8, !dbg !225
  store i64 %call291, ptr %obj, align 8, !dbg !225
    #dbg_declare(ptr %obj, !150, !DIExpression(), !226)
  %streq = call i64 @str_eq(i64 %call283, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !225
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !225
  %strne = zext i1 %strne.cmp to i64, !dbg !225
  %cond292 = trunc i64 %strne to i1, !dbg !225
  br i1 %cond292, label %then293, label %else294, !dbg !225

match.arm224:                                     ; preds = %tag.done216
  %subj.ptr2231 = inttoptr i64 %fget211 to ptr, !dbg !167
  %pay.ptr232 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2231, i32 0, i32 1, !dbg !167
  %payload233 = load i64, ptr %pay.ptr232, align 8, !dbg !167
  %call234 = call i64 @FieldExpr.__field_get_field(i64 %payload233), !dbg !227
  %entry_name = alloca i64, align 8, !dbg !227
  store i64 %call234, ptr %entry_name, align 8, !dbg !227
    #dbg_declare(ptr %entry_name, !145, !DIExpression(), !228)
  %call235 = call i64 @FieldExpr.__field_get_x(i64 %payload233), !dbg !227
  %match.res236 = alloca i64, align 8, !dbg !227
  store i64 0, ptr %match.res236, align 8, !dbg !227
  %is.null237 = icmp eq i64 %call235, 0, !dbg !227
  br i1 %is.null237, label %tag.null239, label %tag.gep238, !dbg !227

match.next230:                                    ; preds = %tag.done216
  br label %match.arm277, !dbg !220

tag.gep238:                                       ; preds = %match.arm224
  %subj.ptr241 = inttoptr i64 %call235 to ptr, !dbg !227
  %tag.ptr242 = getelementptr inbounds nuw %Expr, ptr %subj.ptr241, i32 0, i32 0, !dbg !227
  %tag.i8243 = load i8, ptr %tag.ptr242, align 1, !dbg !227
  %tag.ext244 = zext i8 %tag.i8243 to i64, !dbg !227
  br label %tag.done240, !dbg !227

tag.null239:                                      ; preds = %match.arm224
  %tag.mask245 = and i64 %call235, 255, !dbg !227
  br label %tag.done240, !dbg !227

tag.done240:                                      ; preds = %tag.null239, %tag.gep238
  %tag246 = phi i64 [ %tag.ext244, %tag.gep238 ], [ %tag.mask245, %tag.null239 ], !dbg !227
  %ctor.ptr249 = call ptr @Expr.Ident(), !dbg !227
  %ctag.ptr250 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr249, i32 0, i32 0, !dbg !227
  %ctag.i8251 = load i8, ptr %ctag.ptr250, align 1, !dbg !227
  %ctag252 = zext i8 %ctag.i8251 to i64, !dbg !227
  %match.cmp253 = icmp eq i64 %tag246, %ctag252, !dbg !227
  br i1 %match.cmp253, label %match.arm248, label %match.next254, !dbg !227

match.end247:                                     ; preds = %match.arm275, %merge266
  %match.val276 = load i64, ptr %match.res236, align 8, !dbg !220
  store i64 %match.val276, ptr %match.res212, align 8, !dbg !220
  br label %match.end223, !dbg !220

match.arm248:                                     ; preds = %tag.done240
  %subj.ptr2255 = inttoptr i64 %call235 to ptr, !dbg !227
  %pay.ptr256 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2255, i32 0, i32 1, !dbg !227
  %payload257 = load i64, ptr %pay.ptr256, align 8, !dbg !227
  %call258 = call i64 @IdentExpr.__field_get_name(i64 %payload257), !dbg !229
  %pname = alloca i64, align 8, !dbg !229
  store i64 %call258, ptr %pname, align 8, !dbg !229
    #dbg_declare(ptr %pname, !146, !DIExpression(), !230)
  %a.ptr259 = inttoptr i64 %call258 to ptr, !dbg !231
  %call260 = call i64 @mmio_lookup_periph(ptr %a.ptr259), !dbg !231
  %pidx = alloca i64, align 8, !dbg !231
  store i64 %call260, ptr %pidx, align 8, !dbg !231
    #dbg_declare(ptr %pidx, !147, !DIExpression(), !232)
  %ne261 = icmp ne i64 %call260, -1, !dbg !231
  %ne.i64262 = zext i1 %ne261 to i64, !dbg !231
  %cond263 = trunc i64 %ne.i64262 to i1, !dbg !231
  br i1 %cond263, label %then264, label %else265, !dbg !231

match.next254:                                    ; preds = %tag.done240
  br label %match.arm275, !dbg !220

then264:                                          ; preds = %match.arm248
  %ctx267 = load i64, ptr %ctx, align 8, !dbg !220
  %e268 = load i64, ptr %e, align 8, !dbg !220
  %xm.ptr269 = inttoptr i64 %e268 to ptr, !dbg !220
  %fget270 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr269), !dbg !220
  %a.ptr271 = inttoptr i64 %ctx267 to ptr, !dbg !220
  %a.ptr272 = inttoptr i64 %call234 to ptr, !dbg !220
  %a.ptr273 = inttoptr i64 %fget270 to ptr, !dbg !220
  %call274 = call i64 @mmio_codegen_periph_read(ptr %a.ptr271, i64 %call260, ptr %a.ptr272, ptr %a.ptr273), !dbg !220
  ret i64 %call274, !dbg !220

else265:                                          ; preds = %match.arm248
  br label %merge266, !dbg !220

merge266:                                         ; preds = %else265
  store i64 0, ptr %match.res236, align 8, !dbg !220
  br label %match.end247, !dbg !220

match.arm275:                                     ; preds = %match.next254
  br label %match.end247, !dbg !220

match.arm277:                                     ; preds = %match.next230
  br label %match.end223, !dbg !220

then293:                                          ; preds = %match.end223
  %ctx296 = load i64, ptr %ctx, align 8, !dbg !233
  %call297 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx296, i64 %call283), !dbg !233
  %fcount298 = alloca i64, align 8, !dbg !233
  store i64 %call297, ptr %fcount298, align 8, !dbg !233
    #dbg_declare(ptr %fcount298, !151, !DIExpression(), !234)
  %gt299 = icmp sgt i64 %call297, 0, !dbg !233
  %gt.i64300 = zext i1 %gt299 to i64, !dbg !233
  %cond301 = trunc i64 %gt.i64300 to i1, !dbg !233
  br i1 %cond301, label %then302, label %else303, !dbg !233

else294:                                          ; preds = %match.end223
  br label %merge295, !dbg !235

merge295:                                         ; preds = %else294
  %si = alloca i64, align 8, !dbg !236
  %ctx390 = load i64, ptr %ctx, align 8, !dbg !236
  %xm.ptr391 = inttoptr i64 %ctx390 to ptr, !dbg !236
  %fget392 = call i64 @CodegenCtx.__field_get_struct_field_names(ptr %xm.ptr391), !dbg !236
  %call393 = call i64 @List.len(i64 %fget392), !dbg !236
  store i64 %call393, ptr %si, align 8, !dbg !236
    #dbg_declare(ptr %si, !159, !DIExpression(), !237)
  br label %while.cond, !dbg !238

then302:                                          ; preds = %then293
  %ctx305 = load i64, ptr %ctx, align 8, !dbg !239
  %call306 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx305, i64 %call283, i64 %fget286), !dbg !239
  %fidx307 = alloca i64, align 8, !dbg !239
  store i64 %call306, ptr %fidx307, align 8, !dbg !239
    #dbg_declare(ptr %fidx307, !152, !DIExpression(), !240)
  %ne308 = icmp ne i64 %call306, -1, !dbg !239
  %ne.i64309 = zext i1 %ne308 to i64, !dbg !239
  %cond310 = trunc i64 %ne.i64309 to i1, !dbg !239
  br i1 %cond310, label %then311, label %else312, !dbg !239

else303:                                          ; preds = %then293
  br label %merge304, !dbg !241

merge304:                                         ; preds = %else303, %merge313
  %ifval384 = phi i64 [ 0, %merge313 ], [ 0, %else303 ], !dbg !241
  %ctx385 = load i64, ptr %ctx, align 8, !dbg !235
  %a.ptr386 = inttoptr i64 %ctx385 to ptr, !dbg !235
  %a.ptr387 = inttoptr i64 %call283 to ptr, !dbg !235
  %a.ptr388 = inttoptr i64 %fget286 to ptr, !dbg !235
  %call389 = call i64 @resolve_cross_module_getter(ptr %a.ptr386, ptr %a.ptr387, ptr %a.ptr388, i64 %call291), !dbg !235
  ret i64 %call389, !dbg !235

then311:                                          ; preds = %then302
  %call314 = call i64 @abi_is_typed(), !dbg !239
  %ne315 = icmp ne i64 %call314, 0, !dbg !239
  %ne.i64316 = zext i1 %ne315 to i64, !dbg !239
  %cond317 = trunc i64 %ne.i64316 to i1, !dbg !239
  br i1 %cond317, label %then318, label %else319, !dbg !239

else312:                                          ; preds = %then302
  br label %merge313, !dbg !241

merge313:                                         ; preds = %else312
  br label %merge304, !dbg !241

then318:                                          ; preds = %then311
  %sty321 = alloca i64, align 8, !dbg !242
  %ctx322 = load i64, ptr %ctx, align 8, !dbg !242
  %call323 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx322, i64 %call283), !dbg !242
  store i64 %call323, ptr %sty321, align 8, !dbg !242
    #dbg_declare(ptr %sty321, !153, !DIExpression(), !243)
  %sty324 = load i64, ptr %sty321, align 8, !dbg !242
  %eq325 = icmp eq i64 %sty324, 0, !dbg !242
  %eq.i64326 = zext i1 %eq325 to i64, !dbg !242
  %cond327 = trunc i64 %eq.i64326 to i1, !dbg !242
  br i1 %cond327, label %then328, label %else329, !dbg !242

else319:                                          ; preds = %then311
  br label %merge320, !dbg !244

merge320:                                         ; preds = %else319
  %ctx358 = load i64, ptr %ctx, align 8, !dbg !245
  %xm.ptr359 = inttoptr i64 %ctx358 to ptr, !dbg !245
  %fget360 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr359), !dbg !245
  %call361 = call i64 @vela_make_struct_type_i64(i64 %fget360, i64 %call297), !dbg !245
  %struct_ty362 = alloca i64, align 8, !dbg !245
  store i64 %call361, ptr %struct_ty362, align 8, !dbg !245
    #dbg_declare(ptr %struct_ty362, !156, !DIExpression(), !246)
  %ctx363 = load i64, ptr %ctx, align 8, !dbg !247
  %xm.ptr364 = inttoptr i64 %ctx363 to ptr, !dbg !247
  %fget365 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr364), !dbg !247
  %ctx366 = load i64, ptr %ctx, align 8, !dbg !247
  %xm.ptr367 = inttoptr i64 %ctx366 to ptr, !dbg !247
  %fget368 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr367), !dbg !247
  %call369 = call i64 @LLVMBuildIntToPtr(i64 %fget365, i64 %call291, i64 %fget368, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !247
  %ptr_val370 = alloca i64, align 8, !dbg !247
  store i64 %call369, ptr %ptr_val370, align 8, !dbg !247
    #dbg_declare(ptr %ptr_val370, !157, !DIExpression(), !248)
  %ctx371 = load i64, ptr %ctx, align 8, !dbg !249
  %xm.ptr372 = inttoptr i64 %ctx371 to ptr, !dbg !249
  %fget373 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr372), !dbg !249
  %call374 = call i64 @vela_build_struct_gep(i64 %fget373, i64 %call361, i64 %call369, i64 %call306, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !249
  %gep375 = alloca i64, align 8, !dbg !249
  store i64 %call374, ptr %gep375, align 8, !dbg !249
    #dbg_declare(ptr %gep375, !158, !DIExpression(), !250)
  %ctx376 = load i64, ptr %ctx, align 8, !dbg !241
  %xm.ptr377 = inttoptr i64 %ctx376 to ptr, !dbg !241
  %fget378 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr377), !dbg !241
  %ctx379 = load i64, ptr %ctx, align 8, !dbg !241
  %a.ptr380 = inttoptr i64 %ctx379 to ptr, !dbg !241
  %call381 = call i64 @codegen_target_ty_size(ptr %a.ptr380), !dbg !241
  %a.ptr382 = inttoptr i64 %fget286 to ptr, !dbg !241
  %call383 = call i64 @LLVMBuildLoad2(i64 %fget378, i64 %call381, i64 %call374, ptr %a.ptr382), !dbg !241
  ret i64 %call383, !dbg !241

then328:                                          ; preds = %then318
  %ctx331 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr332 = inttoptr i64 %ctx331 to ptr, !dbg !251
  %fget333 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr332), !dbg !251
  %call334 = call i64 @vela_make_struct_type_i64(i64 %fget333, i64 %call297), !dbg !251
  store i64 %call334, ptr %sty321, align 8, !dbg !251
  br label %merge330, !dbg !251

else329:                                          ; preds = %then318
  br label %merge330, !dbg !251

merge330:                                         ; preds = %else329, %then328
  %ifval335 = phi i64 [ %call334, %then328 ], [ 0, %else329 ], !dbg !251
  %ctx336 = load i64, ptr %ctx, align 8, !dbg !252
  %xm.ptr337 = inttoptr i64 %ctx336 to ptr, !dbg !252
  %fget338 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr337), !dbg !252
  %ctx339 = load i64, ptr %ctx, align 8, !dbg !252
  %xm.ptr340 = inttoptr i64 %ctx339 to ptr, !dbg !252
  %fget341 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr340), !dbg !252
  %call342 = call i64 @LLVMBuildIntToPtr(i64 %fget338, i64 %call291, i64 %fget341, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !252
  %obj_ptr343 = alloca i64, align 8, !dbg !252
  store i64 %call342, ptr %obj_ptr343, align 8, !dbg !252
    #dbg_declare(ptr %obj_ptr343, !154, !DIExpression(), !253)
  %ctx344 = load i64, ptr %ctx, align 8, !dbg !254
  %xm.ptr345 = inttoptr i64 %ctx344 to ptr, !dbg !254
  %fget346 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr345), !dbg !254
  %sty347 = load i64, ptr %sty321, align 8, !dbg !254
  %call348 = call i64 @vela_build_struct_gep(i64 %fget346, i64 %sty347, i64 %call342, i64 %call306, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !254
  %gep349 = alloca i64, align 8, !dbg !254
  store i64 %call348, ptr %gep349, align 8, !dbg !254
    #dbg_declare(ptr %gep349, !155, !DIExpression(), !255)
  %ctx350 = load i64, ptr %ctx, align 8, !dbg !244
  %xm.ptr351 = inttoptr i64 %ctx350 to ptr, !dbg !244
  %fget352 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr351), !dbg !244
  %ctx353 = load i64, ptr %ctx, align 8, !dbg !244
  %a.ptr354 = inttoptr i64 %ctx353 to ptr, !dbg !244
  %call355 = call i64 @codegen_target_ty_size(ptr %a.ptr354), !dbg !244
  %a.ptr356 = inttoptr i64 %fget286 to ptr, !dbg !244
  %call357 = call i64 @LLVMBuildLoad2(i64 %fget352, i64 %call355, i64 %call348, ptr %a.ptr356), !dbg !244
  ret i64 %call357, !dbg !244

while.cond:                                       ; preds = %merge407, %merge295
  %si394 = load i64, ptr %si, align 8, !dbg !238
  %gt395 = icmp sgt i64 %si394, 0, !dbg !238
  %gt.i64396 = zext i1 %gt395 to i64, !dbg !238
  %cond397 = trunc i64 %gt.i64396 to i1, !dbg !238
  br i1 %cond397, label %while.body, label %while.end, !dbg !238

while.body:                                       ; preds = %while.cond
  %si398 = load i64, ptr %si, align 8, !dbg !256
  %sub = sub i64 %si398, 1, !dbg !256
  store i64 %sub, ptr %si, align 8, !dbg !256
  %ctx399 = load i64, ptr %ctx, align 8, !dbg !256
  %xm.ptr400 = inttoptr i64 %ctx399 to ptr, !dbg !256
  %fget401 = call i64 @CodegenCtx.__field_get_struct_field_names(ptr %xm.ptr400), !dbg !256
  %si402 = load i64, ptr %si, align 8, !dbg !256
  %idx = call i64 @List.__index(i64 %fget401, i64 %si402), !dbg !256
  %call403 = call i64 @str_eq(i64 %idx, i64 %fget286), !dbg !256
  %cond404 = trunc i64 %call403 to i1, !dbg !256
  br i1 %cond404, label %then405, label %else406, !dbg !256

while.end:                                        ; preds = %while.cond
  %ctx474 = load i64, ptr %ctx, align 8, !dbg !257
  %a.ptr475 = inttoptr i64 %fget286 to ptr, !dbg !257
  %call476 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), ptr %a.ptr475, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [85 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !257
  %r.nat477 = ptrtoint ptr %call476 to i64, !dbg !257
  %call478 = call i64 @CodegenCtx.error(i64 %ctx474, i64 %r.nat477), !dbg !257
  ret i64 %call291, !dbg !258

then405:                                          ; preds = %while.body
  %ctx408 = load i64, ptr %ctx, align 8, !dbg !259
  %xm.ptr409 = inttoptr i64 %ctx408 to ptr, !dbg !259
  %fget410 = call i64 @CodegenCtx.__field_get_struct_type_names(ptr %xm.ptr409), !dbg !259
  %si411 = load i64, ptr %si, align 8, !dbg !259
  %idx412 = call i64 @List.__index(i64 %fget410, i64 %si411), !dbg !259
  %st = alloca i64, align 8, !dbg !259
  store i64 %idx412, ptr %st, align 8, !dbg !259
    #dbg_declare(ptr %st, !160, !DIExpression(), !260)
  %a.ptr413 = inttoptr i64 %idx412 to ptr, !dbg !261
  %a.ptr414 = inttoptr i64 %fget286 to ptr, !dbg !261
  %call415 = call ptr @vela_str_concat3(ptr %a.ptr413, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), ptr %a.ptr414), !dbg !261
  %r.nat416 = ptrtoint ptr %call415 to i64, !dbg !261
  %getter = alloca i64, align 8, !dbg !261
  store i64 %r.nat416, ptr %getter, align 8, !dbg !261
    #dbg_declare(ptr %getter, !161, !DIExpression(), !262)
  %ctx417 = load i64, ptr %ctx, align 8, !dbg !263
  %xm.ptr418 = inttoptr i64 %ctx417 to ptr, !dbg !263
  %fget419 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr418), !dbg !263
  %a.ptr420 = inttoptr i64 %r.nat416 to ptr, !dbg !263
  %call421 = call i64 @LLVMGetNamedFunction(i64 %fget419, ptr %a.ptr420), !dbg !263
  %gfn = alloca i64, align 8, !dbg !263
  store i64 %call421, ptr %gfn, align 8, !dbg !263
    #dbg_declare(ptr %gfn, !162, !DIExpression(), !264)
  %ne422 = icmp ne i64 %call421, 0, !dbg !263
  %ne.i64423 = zext i1 %ne422 to i64, !dbg !263
  %cond424 = trunc i64 %ne.i64423 to i1, !dbg !263
  br i1 %cond424, label %then425, label %else426, !dbg !263

else406:                                          ; preds = %while.body
  br label %merge407, !dbg !257

merge407:                                         ; preds = %else406, %merge427
  %ifval473 = phi i64 [ 0, %merge427 ], [ 0, %else406 ], !dbg !257
  br label %while.cond, !dbg !257

then425:                                          ; preds = %then405
  %gargs = alloca i64, align 8, !dbg !265
  %call428 = call i64 @List.new(), !dbg !265
  store i64 %call428, ptr %gargs, align 8, !dbg !265
    #dbg_declare(ptr %gargs, !163, !DIExpression(), !266)
  %call429 = call i64 @abi_is_typed(), !dbg !265
  %ne430 = icmp ne i64 %call429, 0, !dbg !265
  %ne.i64431 = zext i1 %ne430 to i64, !dbg !265
  %cond432 = trunc i64 %ne.i64431 to i1, !dbg !265
  br i1 %cond432, label %then433, label %else434, !dbg !265

else426:                                          ; preds = %then405
  br label %merge427, !dbg !257

merge427:                                         ; preds = %else426
  br label %merge407, !dbg !257

then433:                                          ; preds = %then425
  %ctx436 = load i64, ptr %ctx, align 8, !dbg !267
  %xm.ptr437 = inttoptr i64 %ctx436 to ptr, !dbg !267
  %fget438 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr437), !dbg !267
  %ctx439 = load i64, ptr %ctx, align 8, !dbg !267
  %xm.ptr440 = inttoptr i64 %ctx439 to ptr, !dbg !267
  %fget441 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr440), !dbg !267
  %call442 = call i64 @LLVMBuildIntToPtr(i64 %fget438, i64 %call291, i64 %fget441, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !267
  %obj_ptr443 = alloca i64, align 8, !dbg !267
  store i64 %call442, ptr %obj_ptr443, align 8, !dbg !267
    #dbg_declare(ptr %obj_ptr443, !164, !DIExpression(), !268)
  %gargs444 = load i64, ptr %gargs, align 8, !dbg !267
  %call445 = call i64 @List.push(i64 %gargs444, i64 %call442), !dbg !267
  %ctx446 = load i64, ptr %ctx, align 8, !dbg !269
  %a.ptr447 = inttoptr i64 %ctx446 to ptr, !dbg !269
  %call448 = call i64 @codegen_target_ty_size(ptr %a.ptr447), !dbg !269
  %ctx449 = load i64, ptr %ctx, align 8, !dbg !269
  %xm.ptr450 = inttoptr i64 %ctx449 to ptr, !dbg !269
  %fget451 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr450), !dbg !269
  %call452 = call i64 @vela_make_fn_type_i64(i64 %call448, i64 %fget451, i64 1, i64 0), !dbg !269
  %gfn_ty = alloca i64, align 8, !dbg !269
  store i64 %call452, ptr %gfn_ty, align 8, !dbg !269
    #dbg_declare(ptr %gfn_ty, !165, !DIExpression(), !270)
  %ctx453 = load i64, ptr %ctx, align 8, !dbg !271
  %xm.ptr454 = inttoptr i64 %ctx453 to ptr, !dbg !271
  %fget455 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr454), !dbg !271
  %gargs456 = load i64, ptr %gargs, align 8, !dbg !271
  %call457 = call i64 @vela_build_call(i64 %fget455, i64 %call452, i64 %call421, i64 %gargs456, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !271
  ret i64 %call457, !dbg !271

else434:                                          ; preds = %then425
  br label %merge435, !dbg !271

merge435:                                         ; preds = %else434
  %gargs458 = load i64, ptr %gargs, align 8, !dbg !271
  %call459 = call i64 @List.push(i64 %gargs458, i64 %call291), !dbg !271
  %ctx460 = load i64, ptr %ctx, align 8, !dbg !272
  %a.ptr461 = inttoptr i64 %ctx460 to ptr, !dbg !272
  %call462 = call i64 @codegen_target_ty_size(ptr %a.ptr461), !dbg !272
  %ctx463 = load i64, ptr %ctx, align 8, !dbg !272
  %a.ptr464 = inttoptr i64 %ctx463 to ptr, !dbg !272
  %call465 = call i64 @codegen_target_ty_size(ptr %a.ptr464), !dbg !272
  %call466 = call i64 @vela_make_fn_type_i64(i64 %call462, i64 %call465, i64 1, i64 0), !dbg !272
  %gfn_ty467 = alloca i64, align 8, !dbg !272
  store i64 %call466, ptr %gfn_ty467, align 8, !dbg !272
    #dbg_declare(ptr %gfn_ty467, !166, !DIExpression(), !273)
  %ctx468 = load i64, ptr %ctx, align 8, !dbg !257
  %xm.ptr469 = inttoptr i64 %ctx468 to ptr, !dbg !257
  %fget470 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr469), !dbg !257
  %gargs471 = load i64, ptr %gargs, align 8, !dbg !257
  %call472 = call i64 @vela_build_call(i64 %fget470, i64 %call466, i64 %call421, i64 %gargs471, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !257
  ret i64 %call472, !dbg !257
}

declare i64 @FieldExpr.__field_get_x(i64)

declare ptr @Expr.Ident(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_sym(i64, i64)

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_count(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_index(i64, i64, i64)

declare i64 @codegen_ident(i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

declare ptr @Expr.Field(i64)

declare i64 @infer_field_expr_type(i64, i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_struct_field_names(i64)

declare i64 @List.__index(i64, i64)

declare i64 @CodegenCtx.__field_get_struct_type_names(i64)

declare i64 @CodegenCtx.error(i64, i64)

define i64 @codegen_index(ptr %0, ptr %1) !dbg !274 {
entry:
  %ctx = alloca ptr, align 8, !dbg !258
  store ptr %0, ptr %ctx, align 8, !dbg !258
  %e = alloca ptr, align 8, !dbg !258
  store ptr %1, ptr %e, align 8, !dbg !258
  %e1 = load i64, ptr %e, align 8, !dbg !258
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !258
  %fget = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr), !dbg !258
  %match.res = alloca i64, align 8, !dbg !258
  store i64 0, ptr %match.res, align 8, !dbg !258
  %is.null = icmp eq i64 %fget, 0, !dbg !258
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !258

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !258
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !258
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !258
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !258
  br label %tag.done, !dbg !258

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !258
  br label %tag.done, !dbg !258

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !258
  %ctor.ptr = call ptr @Expr.Range(), !dbg !258
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !258
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !258
  %ctag = zext i8 %ctag.i8 to i64, !dbg !258
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !258
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !258

match.end:                                        ; preds = %match.arm85
  %match.val = load i64, ptr %match.res, align 8, !dbg !296
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !297
  %e87 = load i64, ptr %e, align 8, !dbg !297
  %xm.ptr88 = inttoptr i64 %e87 to ptr, !dbg !297
  %fget89 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr88), !dbg !297
  %call90 = call i64 @codegen_expr(i64 %ctx86, i64 %fget89), !dbg !297
  %arr = alloca i64, align 8, !dbg !297
  store i64 %call90, ptr %arr, align 8, !dbg !297
    #dbg_declare(ptr %arr, !286, !DIExpression(), !298)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !299
  %e92 = load i64, ptr %e, align 8, !dbg !299
  %xm.ptr93 = inttoptr i64 %e92 to ptr, !dbg !299
  %fget94 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr93), !dbg !299
  %call95 = call i64 @codegen_expr(i64 %ctx91, i64 %fget94), !dbg !299
  %idx = alloca i64, align 8, !dbg !299
  store i64 %call95, ptr %idx, align 8, !dbg !299
    #dbg_declare(ptr %idx, !287, !DIExpression(), !300)
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !299
  %e97 = load i64, ptr %e, align 8, !dbg !299
  %xm.ptr98 = inttoptr i64 %e97 to ptr, !dbg !299
  %fget99 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr98), !dbg !299
  %call100 = call i64 @expr_is_string(i64 %ctx96, i64 %fget99), !dbg !299
  %cond101 = trunc i64 %call100 to i1, !dbg !299
  br i1 %cond101, label %then102, label %else103, !dbg !299

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !258
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !258
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !258
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !301
  %e3 = load i64, ptr %e, align 8, !dbg !301
  %xm.ptr4 = inttoptr i64 %e3 to ptr, !dbg !301
  %fget5 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr4), !dbg !301
  %call = call i64 @codegen_expr(i64 %ctx2, i64 %fget5), !dbg !301
  %subject = alloca i64, align 8, !dbg !301
  store i64 %call, ptr %subject, align 8, !dbg !301
    #dbg_declare(ptr %subject, !276, !DIExpression(), !302)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !303
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !303
  %fget8 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr7), !dbg !303
  %call9 = call i64 @codegen_expr(i64 %ctx6, i64 %fget8), !dbg !303
  %start_val = alloca i64, align 8, !dbg !303
  store i64 %call9, ptr %start_val, align 8, !dbg !303
    #dbg_declare(ptr %start_val, !277, !DIExpression(), !304)
  %end_val = alloca i64, align 8, !dbg !305
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !305
  %xm.ptr11 = inttoptr i64 %payload to ptr, !dbg !305
  %fget12 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr11), !dbg !305
  %call13 = call i64 @codegen_expr(i64 %ctx10, i64 %fget12), !dbg !305
  store i64 %call13, ptr %end_val, align 8, !dbg !305
    #dbg_declare(ptr %end_val, !278, !DIExpression(), !306)
  %xm.ptr14 = inttoptr i64 %payload to ptr, !dbg !305
  %fget15 = call i64 @RangeExpr.__field_get_inclusive(ptr %xm.ptr14), !dbg !305
  %cond = trunc i64 %fget15 to i1, !dbg !305
  br i1 %cond, label %then, label %else, !dbg !305

match.next:                                       ; preds = %tag.done
  br label %match.arm85, !dbg !296

then:                                             ; preds = %match.arm
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !307
  %a.ptr = inttoptr i64 %ctx16 to ptr, !dbg !307
  %call17 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !307
  %call18 = call i64 @LLVMConstInt(i64 %call17, i64 1, i64 0), !dbg !307
  %one = alloca i64, align 8, !dbg !307
  store i64 %call18, ptr %one, align 8, !dbg !307
    #dbg_declare(ptr %one, !279, !DIExpression(), !308)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !309
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !309
  %fget21 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr20), !dbg !309
  %end_val22 = load i64, ptr %end_val, align 8, !dbg !309
  %call23 = call i64 @LLVMBuildAdd(i64 %fget21, i64 %end_val22, i64 %call18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !309
  store i64 %call23, ptr %end_val, align 8, !dbg !309
  br label %merge, !dbg !309

else:                                             ; preds = %match.arm
  br label %merge, !dbg !309

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call23, %then ], [ 0, %else ], !dbg !309
  %sl_args = alloca i64, align 8, !dbg !310
  %call24 = call i64 @List.new(), !dbg !310
  store i64 %call24, ptr %sl_args, align 8, !dbg !310
    #dbg_declare(ptr %sl_args, !280, !DIExpression(), !311)
  %sl_args25 = load i64, ptr %sl_args, align 8, !dbg !310
  %call26 = call i64 @List.push(i64 %sl_args25, i64 %call), !dbg !310
  %sl_args27 = load i64, ptr %sl_args, align 8, !dbg !310
  %call28 = call i64 @List.push(i64 %sl_args27, i64 %call9), !dbg !310
  %sl_args29 = load i64, ptr %sl_args, align 8, !dbg !310
  %end_val30 = load i64, ptr %end_val, align 8, !dbg !310
  %call31 = call i64 @List.push(i64 %sl_args29, i64 %end_val30), !dbg !310
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !312
  %call33 = call i64 @get_or_declare_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 3), !dbg !312
  %sl_fn = alloca i64, align 8, !dbg !312
  store i64 %call33, ptr %sl_fn, align 8, !dbg !312
    #dbg_declare(ptr %sl_fn, !281, !DIExpression(), !313)
  %call34 = call i64 @abi_is_typed(), !dbg !312
  %ne = icmp ne i64 %call34, 0, !dbg !312
  %ne.i64 = zext i1 %ne to i64, !dbg !312
  %cond35 = trunc i64 %ne.i64 to i1, !dbg !312
  br i1 %cond35, label %then36, label %else37, !dbg !312

then36:                                           ; preds = %merge
  %sl_ptypes = alloca i64, align 8, !dbg !314
  %call39 = call i64 @List.new(), !dbg !314
  store i64 %call39, ptr %sl_ptypes, align 8, !dbg !314
    #dbg_declare(ptr %sl_ptypes, !282, !DIExpression(), !315)
  %sl_ptypes40 = load i64, ptr %sl_ptypes, align 8, !dbg !314
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !314
  %xm.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !314
  %fget43 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr42), !dbg !314
  %call44 = call i64 @List.push(i64 %sl_ptypes40, i64 %fget43), !dbg !314
  %sl_ptypes45 = load i64, ptr %sl_ptypes, align 8, !dbg !314
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !314
  %a.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !314
  %call48 = call i64 @codegen_target_ty_size(ptr %a.ptr47), !dbg !314
  %call49 = call i64 @List.push(i64 %sl_ptypes45, i64 %call48), !dbg !314
  %sl_ptypes50 = load i64, ptr %sl_ptypes, align 8, !dbg !314
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !314
  %a.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !314
  %call53 = call i64 @codegen_target_ty_size(ptr %a.ptr52), !dbg !314
  %call54 = call i64 @List.push(i64 %sl_ptypes50, i64 %call53), !dbg !314
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !316
  %fget57 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr56), !dbg !316
  %sl_ptypes58 = load i64, ptr %sl_ptypes, align 8, !dbg !316
  %call59 = call i64 @vela_make_fn_type_typed(i64 %fget57, i64 %sl_ptypes58, i64 0), !dbg !316
  %sl_ty = alloca i64, align 8, !dbg !316
  store i64 %call59, ptr %sl_ty, align 8, !dbg !316
    #dbg_declare(ptr %sl_ty, !283, !DIExpression(), !317)
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !318
  %fget62 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr61), !dbg !318
  %sl_args63 = load i64, ptr %sl_args, align 8, !dbg !318
  %call64 = call i64 @vela_build_call(i64 %fget62, i64 %call59, i64 %call33, i64 %sl_args63, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !318
  %sl_raw = alloca i64, align 8, !dbg !318
  store i64 %call64, ptr %sl_raw, align 8, !dbg !318
    #dbg_declare(ptr %sl_raw, !284, !DIExpression(), !319)
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !320
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !320
  %fget67 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr66), !dbg !320
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !320
  %a.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !320
  %call70 = call i64 @codegen_target_ty_size(ptr %a.ptr69), !dbg !320
  %call71 = call i64 @LLVMBuildPtrToInt(i64 %fget67, i64 %call64, i64 %call70, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !320
  ret i64 %call71, !dbg !320

else37:                                           ; preds = %merge
  br label %merge38, !dbg !320

merge38:                                          ; preds = %else37
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !321
  %a.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !321
  %call74 = call i64 @codegen_target_ty_size(ptr %a.ptr73), !dbg !321
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !321
  %a.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !321
  %call77 = call i64 @codegen_target_ty_size(ptr %a.ptr76), !dbg !321
  %call78 = call i64 @vela_make_fn_type_i64(i64 %call74, i64 %call77, i64 3, i64 0), !dbg !321
  %sl_ty79 = alloca i64, align 8, !dbg !321
  store i64 %call78, ptr %sl_ty79, align 8, !dbg !321
    #dbg_declare(ptr %sl_ty79, !285, !DIExpression(), !322)
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !296
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !296
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !296
  %sl_args83 = load i64, ptr %sl_args, align 8, !dbg !296
  %call84 = call i64 @vela_build_call(i64 %fget82, i64 %call78, i64 %call33, i64 %sl_args83, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !296
  ret i64 %call84, !dbg !296

match.arm85:                                      ; preds = %match.next
  br label %match.end, !dbg !296

then102:                                          ; preds = %match.end
  %ba_args = alloca i64, align 8, !dbg !323
  %call105 = call i64 @List.new(), !dbg !323
  store i64 %call105, ptr %ba_args, align 8, !dbg !323
    #dbg_declare(ptr %ba_args, !288, !DIExpression(), !324)
  %ba_args106 = load i64, ptr %ba_args, align 8, !dbg !323
  %call107 = call i64 @List.push(i64 %ba_args106, i64 %call90), !dbg !323
  %ba_args108 = load i64, ptr %ba_args, align 8, !dbg !323
  %call109 = call i64 @List.push(i64 %ba_args108, i64 %call95), !dbg !323
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !325
  %call111 = call i64 @get_or_declare_fn(i64 %ctx110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 2), !dbg !325
  %ba_fn = alloca i64, align 8, !dbg !325
  store i64 %call111, ptr %ba_fn, align 8, !dbg !325
    #dbg_declare(ptr %ba_fn, !289, !DIExpression(), !326)
  %call112 = call i64 @abi_is_typed(), !dbg !325
  %ne113 = icmp ne i64 %call112, 0, !dbg !325
  %ne.i64114 = zext i1 %ne113 to i64, !dbg !325
  %cond115 = trunc i64 %ne.i64114 to i1, !dbg !325
  br i1 %cond115, label %then116, label %else117, !dbg !325

else103:                                          ; preds = %match.end
  br label %merge104, !dbg !327

merge104:                                         ; preds = %else103
  %index_args = alloca i64, align 8, !dbg !328
  %call153 = call i64 @List.new(), !dbg !328
  store i64 %call153, ptr %index_args, align 8, !dbg !328
    #dbg_declare(ptr %index_args, !293, !DIExpression(), !329)
  %index_args154 = load i64, ptr %index_args, align 8, !dbg !328
  %call155 = call i64 @List.push(i64 %index_args154, i64 %call90), !dbg !328
  %index_args156 = load i64, ptr %index_args, align 8, !dbg !328
  %call157 = call i64 @List.push(i64 %index_args156, i64 %call95), !dbg !328
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !330
  %call159 = call i64 @get_or_declare_fn(i64 %ctx158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 2), !dbg !330
  %fn_ref = alloca i64, align 8, !dbg !330
  store i64 %call159, ptr %fn_ref, align 8, !dbg !330
    #dbg_declare(ptr %fn_ref, !294, !DIExpression(), !331)
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !332
  %a.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !332
  %call162 = call i64 @codegen_target_ty_size(ptr %a.ptr161), !dbg !332
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !332
  %a.ptr164 = inttoptr i64 %ctx163 to ptr, !dbg !332
  %call165 = call i64 @codegen_target_ty_size(ptr %a.ptr164), !dbg !332
  %call166 = call i64 @vela_make_fn_type_i64(i64 %call162, i64 %call165, i64 2, i64 0), !dbg !332
  %fn_ty = alloca i64, align 8, !dbg !332
  store i64 %call166, ptr %fn_ty, align 8, !dbg !332
    #dbg_declare(ptr %fn_ty, !295, !DIExpression(), !333)
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !334
  %xm.ptr168 = inttoptr i64 %ctx167 to ptr, !dbg !334
  %fget169 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr168), !dbg !334
  %index_args170 = load i64, ptr %index_args, align 8, !dbg !334
  %call171 = call i64 @vela_build_call(i64 %fget169, i64 %call166, i64 %call159, i64 %index_args170, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !334
  ret i64 %call171, !dbg !334

then116:                                          ; preds = %then102
  %ba_ptypes = alloca i64, align 8, !dbg !335
  %call119 = call i64 @List.new(), !dbg !335
  store i64 %call119, ptr %ba_ptypes, align 8, !dbg !335
    #dbg_declare(ptr %ba_ptypes, !290, !DIExpression(), !336)
  %ba_ptypes120 = load i64, ptr %ba_ptypes, align 8, !dbg !335
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !335
  %xm.ptr122 = inttoptr i64 %ctx121 to ptr, !dbg !335
  %fget123 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr122), !dbg !335
  %call124 = call i64 @List.push(i64 %ba_ptypes120, i64 %fget123), !dbg !335
  %ba_ptypes125 = load i64, ptr %ba_ptypes, align 8, !dbg !335
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !335
  %a.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !335
  %call128 = call i64 @codegen_target_ty_size(ptr %a.ptr127), !dbg !335
  %call129 = call i64 @List.push(i64 %ba_ptypes125, i64 %call128), !dbg !335
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !337
  %a.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !337
  %call132 = call i64 @codegen_target_ty_size(ptr %a.ptr131), !dbg !337
  %ba_ptypes133 = load i64, ptr %ba_ptypes, align 8, !dbg !337
  %call134 = call i64 @vela_make_fn_type_typed(i64 %call132, i64 %ba_ptypes133, i64 0), !dbg !337
  %ba_ty = alloca i64, align 8, !dbg !337
  store i64 %call134, ptr %ba_ty, align 8, !dbg !337
    #dbg_declare(ptr %ba_ty, !291, !DIExpression(), !338)
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !339
  %xm.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !339
  %fget137 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr136), !dbg !339
  %ba_args138 = load i64, ptr %ba_args, align 8, !dbg !339
  %call139 = call i64 @vela_build_call(i64 %fget137, i64 %call134, i64 %call111, i64 %ba_args138, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !339
  ret i64 %call139, !dbg !339

else117:                                          ; preds = %then102
  br label %merge118, !dbg !339

merge118:                                         ; preds = %else117
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !340
  %a.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !340
  %call142 = call i64 @codegen_target_ty_size(ptr %a.ptr141), !dbg !340
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !340
  %a.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !340
  %call145 = call i64 @codegen_target_ty_size(ptr %a.ptr144), !dbg !340
  %call146 = call i64 @vela_make_fn_type_i64(i64 %call142, i64 %call145, i64 2, i64 0), !dbg !340
  %ba_ty147 = alloca i64, align 8, !dbg !340
  store i64 %call146, ptr %ba_ty147, align 8, !dbg !340
    #dbg_declare(ptr %ba_ty147, !292, !DIExpression(), !341)
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !327
  %fget150 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr149), !dbg !327
  %ba_args151 = load i64, ptr %ba_args, align 8, !dbg !327
  %call152 = call i64 @vela_build_call(i64 %fget150, i64 %call146, i64 %call111, i64 %ba_args151, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !327
  ret i64 %call152, !dbg !327
}

declare i64 @IndexExpr.__field_get_index(i64)

declare ptr @Expr.Range(i64)

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @RangeExpr.__field_get_inclusive(i64)

declare i64 @expr_is_string(i64, i64)

define i64 @codegen_slice(ptr %0, ptr %1) !dbg !342 {
entry:
  %ctx = alloca ptr, align 8, !dbg !334
  store ptr %0, ptr %ctx, align 8, !dbg !334
  %e = alloca ptr, align 8, !dbg !334
  store ptr %1, ptr %e, align 8, !dbg !334
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !353
  %e2 = load i64, ptr %e, align 8, !dbg !353
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !353
  %fget = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr), !dbg !353
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !353
  %subject = alloca i64, align 8, !dbg !353
  store i64 %call, ptr %subject, align 8, !dbg !353
    #dbg_declare(ptr %subject, !344, !DIExpression(), !354)
  %low = alloca i64, align 8, !dbg !355
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !355
  %a.ptr = inttoptr i64 %ctx3 to ptr, !dbg !355
  %call4 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !355
  %call5 = call i64 @LLVMConstInt(i64 %call4, i64 0, i64 0), !dbg !355
  store i64 %call5, ptr %low, align 8, !dbg !355
    #dbg_declare(ptr %low, !345, !DIExpression(), !356)
  %e6 = load i64, ptr %e, align 8, !dbg !355
  %xm.ptr7 = inttoptr i64 %e6 to ptr, !dbg !355
  %fget8 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr7), !dbg !355
  %match.res = alloca i64, align 8, !dbg !355
  store i64 0, ptr %match.res, align 8, !dbg !355
  %tag = and i64 %fget8, 255, !dbg !355
  %tag.val = call i64 @Option.Some(), !dbg !355
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !355
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !355

match.end:                                        ; preds = %match.arm11, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !357
  %high = alloca i64, align 8, !dbg !358
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !358
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !358
  %call16 = call i64 @codegen_target_ty_size(ptr %a.ptr15), !dbg !358
  %call17 = call i64 @LLVMConstInt(i64 %call16, i64 0, i64 0), !dbg !358
  store i64 %call17, ptr %high, align 8, !dbg !358
    #dbg_declare(ptr %high, !346, !DIExpression(), !359)
  %e18 = load i64, ptr %e, align 8, !dbg !358
  %xm.ptr19 = inttoptr i64 %e18 to ptr, !dbg !358
  %fget20 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr19), !dbg !358
  %match.res21 = alloca i64, align 8, !dbg !358
  store i64 0, ptr %match.res21, align 8, !dbg !358
  %tag22 = and i64 %fget20, 255, !dbg !358
  %tag.val25 = call i64 @Option.Some(), !dbg !358
  %match.cmp26 = icmp eq i64 %tag22, %tag.val25, !dbg !358
  br i1 %match.cmp26, label %match.arm24, label %match.next27, !dbg !358

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget8, 8, !dbg !355
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !357
  %call10 = call i64 @codegen_expr(i64 %ctx9, i64 %payload), !dbg !357
  store i64 %call10, ptr %low, align 8, !dbg !357
  store i64 %call10, ptr %match.res, align 8, !dbg !357
  br label %match.end, !dbg !357

match.next:                                       ; preds = %entry
  %tag.val12 = call i64 @Option.None(), !dbg !357
  %match.cmp13 = icmp eq i64 %tag, %tag.val12, !dbg !357
  br i1 %match.cmp13, label %match.arm11, label %match.end, !dbg !357

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !357

match.end23:                                      ; preds = %match.arm31, %match.next27, %match.arm24
  %match.val34 = load i64, ptr %match.res21, align 8, !dbg !360
  %sl_args = alloca i64, align 8, !dbg !361
  %call35 = call i64 @List.new(), !dbg !361
  store i64 %call35, ptr %sl_args, align 8, !dbg !361
    #dbg_declare(ptr %sl_args, !347, !DIExpression(), !362)
  %sl_args36 = load i64, ptr %sl_args, align 8, !dbg !361
  %call37 = call i64 @List.push(i64 %sl_args36, i64 %call), !dbg !361
  %sl_args38 = load i64, ptr %sl_args, align 8, !dbg !361
  %low39 = load i64, ptr %low, align 8, !dbg !361
  %call40 = call i64 @List.push(i64 %sl_args38, i64 %low39), !dbg !361
  %sl_args41 = load i64, ptr %sl_args, align 8, !dbg !361
  %high42 = load i64, ptr %high, align 8, !dbg !361
  %call43 = call i64 @List.push(i64 %sl_args41, i64 %high42), !dbg !361
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !363
  %call45 = call i64 @get_or_declare_fn(i64 %ctx44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 3), !dbg !363
  %sl_fn = alloca i64, align 8, !dbg !363
  store i64 %call45, ptr %sl_fn, align 8, !dbg !363
    #dbg_declare(ptr %sl_fn, !348, !DIExpression(), !364)
  %call46 = call i64 @abi_is_typed(), !dbg !363
  %ne = icmp ne i64 %call46, 0, !dbg !363
  %ne.i64 = zext i1 %ne to i64, !dbg !363
  %cond = trunc i64 %ne.i64 to i1, !dbg !363
  br i1 %cond, label %then, label %else, !dbg !363

match.arm24:                                      ; preds = %match.end
  %payload28 = ashr i64 %fget20, 8, !dbg !358
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !360
  %call30 = call i64 @codegen_expr(i64 %ctx29, i64 %payload28), !dbg !360
  store i64 %call30, ptr %high, align 8, !dbg !360
  store i64 %call30, ptr %match.res21, align 8, !dbg !360
  br label %match.end23, !dbg !360

match.next27:                                     ; preds = %match.end
  %tag.val32 = call i64 @Option.None(), !dbg !360
  %match.cmp33 = icmp eq i64 %tag22, %tag.val32, !dbg !360
  br i1 %match.cmp33, label %match.arm31, label %match.end23, !dbg !360

match.arm31:                                      ; preds = %match.next27
  br label %match.end23, !dbg !360

then:                                             ; preds = %match.end23
  %sl_ptypes = alloca i64, align 8, !dbg !365
  %call47 = call i64 @List.new(), !dbg !365
  store i64 %call47, ptr %sl_ptypes, align 8, !dbg !365
    #dbg_declare(ptr %sl_ptypes, !349, !DIExpression(), !366)
  %sl_ptypes48 = load i64, ptr %sl_ptypes, align 8, !dbg !365
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !365
  %fget51 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr50), !dbg !365
  %call52 = call i64 @List.push(i64 %sl_ptypes48, i64 %fget51), !dbg !365
  %sl_ptypes53 = load i64, ptr %sl_ptypes, align 8, !dbg !365
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !365
  %a.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !365
  %call56 = call i64 @codegen_target_ty_size(ptr %a.ptr55), !dbg !365
  %call57 = call i64 @List.push(i64 %sl_ptypes53, i64 %call56), !dbg !365
  %sl_ptypes58 = load i64, ptr %sl_ptypes, align 8, !dbg !365
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !365
  %a.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !365
  %call61 = call i64 @codegen_target_ty_size(ptr %a.ptr60), !dbg !365
  %call62 = call i64 @List.push(i64 %sl_ptypes58, i64 %call61), !dbg !365
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !367
  %fget65 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr64), !dbg !367
  %sl_ptypes66 = load i64, ptr %sl_ptypes, align 8, !dbg !367
  %call67 = call i64 @vela_make_fn_type_typed(i64 %fget65, i64 %sl_ptypes66, i64 0), !dbg !367
  %sl_ty = alloca i64, align 8, !dbg !367
  store i64 %call67, ptr %sl_ty, align 8, !dbg !367
    #dbg_declare(ptr %sl_ty, !350, !DIExpression(), !368)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !369
  %xm.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !369
  %fget70 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr69), !dbg !369
  %sl_args71 = load i64, ptr %sl_args, align 8, !dbg !369
  %call72 = call i64 @vela_build_call(i64 %fget70, i64 %call67, i64 %call45, i64 %sl_args71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !369
  %sl_raw = alloca i64, align 8, !dbg !369
  store i64 %call72, ptr %sl_raw, align 8, !dbg !369
    #dbg_declare(ptr %sl_raw, !351, !DIExpression(), !370)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !371
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !371
  %fget75 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr74), !dbg !371
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !371
  %a.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !371
  %call78 = call i64 @codegen_target_ty_size(ptr %a.ptr77), !dbg !371
  %call79 = call i64 @LLVMBuildPtrToInt(i64 %fget75, i64 %call72, i64 %call78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !371
  ret i64 %call79, !dbg !371

else:                                             ; preds = %match.end23
  br label %merge, !dbg !371

merge:                                            ; preds = %else
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !372
  %a.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !372
  %call82 = call i64 @codegen_target_ty_size(ptr %a.ptr81), !dbg !372
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !372
  %a.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !372
  %call85 = call i64 @codegen_target_ty_size(ptr %a.ptr84), !dbg !372
  %call86 = call i64 @vela_make_fn_type_i64(i64 %call82, i64 %call85, i64 3, i64 0), !dbg !372
  %sl_ty87 = alloca i64, align 8, !dbg !372
  store i64 %call86, ptr %sl_ty87, align 8, !dbg !372
    #dbg_declare(ptr %sl_ty87, !352, !DIExpression(), !373)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !374
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !374
  %fget90 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr89), !dbg !374
  %sl_args91 = load i64, ptr %sl_args, align 8, !dbg !374
  %call92 = call i64 @vela_build_call(i64 %fget90, i64 %call86, i64 %call45, i64 %sl_args91, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !374
  ret i64 %call92, !dbg !374
}

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

define i64 @codegen_struct_lit(ptr %0, ptr %1) !dbg !375 {
entry:
  %ctx = alloca ptr, align 8, !dbg !374
  store ptr %0, ptr %ctx, align 8, !dbg !374
  %e = alloca ptr, align 8, !dbg !374
  store ptr %1, ptr %e, align 8, !dbg !374
  %e1 = load i64, ptr %e, align 8, !dbg !405
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !405
  %fget = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr), !dbg !405
  %sname = alloca i64, align 8, !dbg !405
  store i64 %fget, ptr %sname, align 8, !dbg !405
    #dbg_declare(ptr %sname, !377, !DIExpression(), !406)
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !405
  %cond = trunc i64 %streq to i1, !dbg !405
  br i1 %cond, label %then, label %else, !dbg !405

then:                                             ; preds = %entry
  %e2 = load i64, ptr %e, align 8, !dbg !407
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !407
  %fget4 = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr3), !dbg !407
  %inits = alloca i64, align 8, !dbg !407
  store i64 %fget4, ptr %inits, align 8, !dbg !407
    #dbg_declare(ptr %inits, !378, !DIExpression(), !408)
  %call = call i64 @List.len(i64 %fget4), !dbg !409
  %init_count = alloca i64, align 8, !dbg !409
  store i64 %call, ptr %init_count, align 8, !dbg !409
    #dbg_declare(ptr %init_count, !379, !DIExpression(), !410)
  %ptr_val = alloca i64, align 8, !dbg !411
  store i64 0, ptr %ptr_val, align 8, !dbg !411
    #dbg_declare(ptr %ptr_val, !380, !DIExpression(), !412)
  %len_val = alloca i64, align 8, !dbg !413
  store i64 0, ptr %len_val, align 8, !dbg !413
    #dbg_declare(ptr %len_val, !381, !DIExpression(), !414)
  %si = alloca i64, align 8, !dbg !415
  store i64 0, ptr %si, align 8, !dbg !415
  br label %for.cond, !dbg !415

else:                                             ; preds = %entry
  br label %merge, !dbg !416

merge:                                            ; preds = %else
  %e41 = load i64, ptr %e, align 8, !dbg !417
  %xm.ptr42 = inttoptr i64 %e41 to ptr, !dbg !417
  %fget43 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr42), !dbg !417
  %sname44 = alloca i64, align 8, !dbg !417
  store i64 %fget43, ptr %sname44, align 8, !dbg !417
    #dbg_declare(ptr %sname44, !389, !DIExpression(), !418)
  %field_count = alloca i64, align 8, !dbg !419
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !419
  %call46 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx45, i64 %fget43), !dbg !419
  store i64 %call46, ptr %field_count, align 8, !dbg !419
    #dbg_declare(ptr %field_count, !390, !DIExpression(), !420)
  %field_count47 = load i64, ptr %field_count, align 8, !dbg !419
  %eq = icmp eq i64 %field_count47, 0, !dbg !419
  %eq.i64 = zext i1 %eq to i64, !dbg !419
  %cond48 = trunc i64 %eq.i64 to i1, !dbg !419
  br i1 %cond48, label %then49, label %else50, !dbg !419

for.cond:                                         ; preds = %for.inc, %then
  %i = load i64, ptr %si, align 8, !dbg !415
  %cmp = icmp slt i64 %i, %call, !dbg !415
  br i1 %cmp, label %for.body, label %for.end, !dbg !415

for.body:                                         ; preds = %for.cond
  %si5 = load i64, ptr %si, align 8, !dbg !421
  %idx = call i64 @List.__index(i64 %fget4, i64 %si5), !dbg !421
  %init_s = alloca i64, align 8, !dbg !421
  store i64 %idx, ptr %init_s, align 8, !dbg !421
    #dbg_declare(ptr %init_s, !382, !DIExpression(), !422)
  %call6 = call i64 @FieldInit.__field_get_name(i64 %idx), !dbg !423
  %fname = alloca i64, align 8, !dbg !423
  store i64 %call6, ptr %fname, align 8, !dbg !423
    #dbg_declare(ptr %fname, !383, !DIExpression(), !424)
  %call7 = call i64 @FieldInit.__field_get_value(i64 %idx), !dbg !425
  %fval_expr = alloca i64, align 8, !dbg !425
  store i64 %call7, ptr %fval_expr, align 8, !dbg !425
    #dbg_declare(ptr %fval_expr, !384, !DIExpression(), !426)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !427
  %call9 = call i64 @codegen_expr(i64 %ctx8, i64 %call7), !dbg !427
  %fval = alloca i64, align 8, !dbg !427
  store i64 %call9, ptr %fval, align 8, !dbg !427
    #dbg_declare(ptr %fval, !385, !DIExpression(), !428)
  %streq10 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !427
  %cond11 = trunc i64 %streq10 to i1, !dbg !427
  br i1 %cond11, label %then12, label %else13, !dbg !427

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %si, align 8, !dbg !429
  %i.next = add i64 %i.cur, 1, !dbg !429
  store i64 %i.next, ptr %si, align 8, !dbg !429
  br label %for.cond, !dbg !429

for.end:                                          ; preds = %for.cond
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !430
  %call22 = call i64 @get_or_declare_fn(i64 %ctx21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 2), !dbg !430
  %sfn = alloca i64, align 8, !dbg !430
  store i64 %call22, ptr %sfn, align 8, !dbg !430
    #dbg_declare(ptr %sfn, !386, !DIExpression(), !431)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !432
  %a.ptr = inttoptr i64 %ctx23 to ptr, !dbg !432
  %call24 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !432
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !432
  %a.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !432
  %call27 = call i64 @codegen_target_ty_size(ptr %a.ptr26), !dbg !432
  %call28 = call i64 @vela_make_fn_type_i64(i64 %call24, i64 %call27, i64 2, i64 0), !dbg !432
  %sft = alloca i64, align 8, !dbg !432
  store i64 %call28, ptr %sft, align 8, !dbg !432
    #dbg_declare(ptr %sft, !387, !DIExpression(), !433)
  %sargs = alloca i64, align 8, !dbg !434
  %call29 = call i64 @List.new(), !dbg !434
  store i64 %call29, ptr %sargs, align 8, !dbg !434
    #dbg_declare(ptr %sargs, !388, !DIExpression(), !435)
  %sargs30 = load i64, ptr %sargs, align 8, !dbg !434
  %ptr_val31 = load i64, ptr %ptr_val, align 8, !dbg !434
  %call32 = call i64 @List.push(i64 %sargs30, i64 %ptr_val31), !dbg !434
  %sargs33 = load i64, ptr %sargs, align 8, !dbg !434
  %len_val34 = load i64, ptr %len_val, align 8, !dbg !434
  %call35 = call i64 @List.push(i64 %sargs33, i64 %len_val34), !dbg !434
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !416
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !416
  %fget38 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr37), !dbg !416
  %sargs39 = load i64, ptr %sargs, align 8, !dbg !416
  %call40 = call i64 @vela_build_call(i64 %fget38, i64 %call28, i64 %call22, i64 %sargs39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !416
  ret i64 %call40, !dbg !416

then12:                                           ; preds = %for.body
  store i64 %call9, ptr %ptr_val, align 8, !dbg !436
  br label %merge14, !dbg !436

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !436

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %call9, %then12 ], [ 0, %else13 ], !dbg !436
  %streq15 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !436
  %cond16 = trunc i64 %streq15 to i1, !dbg !436
  br i1 %cond16, label %then17, label %else18, !dbg !436

then17:                                           ; preds = %merge14
  store i64 %call9, ptr %len_val, align 8, !dbg !429
  br label %merge19, !dbg !429

else18:                                           ; preds = %merge14
  br label %merge19, !dbg !429

merge19:                                          ; preds = %else18, %then17
  %ifval20 = phi i64 [ %call9, %then17 ], [ 0, %else18 ], !dbg !429
  br label %for.inc, !dbg !429

then49:                                           ; preds = %merge
  %e52 = load i64, ptr %e, align 8, !dbg !437
  %xm.ptr53 = inttoptr i64 %e52 to ptr, !dbg !437
  %fget54 = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr53), !dbg !437
  %inits55 = alloca i64, align 8, !dbg !437
  store i64 %fget54, ptr %inits55, align 8, !dbg !437
    #dbg_declare(ptr %inits55, !391, !DIExpression(), !438)
  %call56 = call i64 @List.len(i64 %fget54), !dbg !439
  %init_count57 = alloca i64, align 8, !dbg !439
  store i64 %call56, ptr %init_count57, align 8, !dbg !439
    #dbg_declare(ptr %init_count57, !392, !DIExpression(), !440)
  %eq58 = icmp eq i64 %call56, 0, !dbg !439
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !439
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !439
  br i1 %cond60, label %then61, label %else62, !dbg !439

else50:                                           ; preds = %merge
  br label %merge51, !dbg !441

merge51:                                          ; preds = %else50, %for.end73
  %ifval86 = phi i64 [ %call56, %for.end73 ], [ 0, %else50 ], !dbg !441
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !442
  %xm.ptr88 = inttoptr i64 %ctx87 to ptr, !dbg !442
  %fget89 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr88), !dbg !442
  %field_count90 = load i64, ptr %field_count, align 8, !dbg !442
  %call91 = call i64 @vela_make_struct_type_i64(i64 %fget89, i64 %field_count90), !dbg !442
  %struct_ty = alloca i64, align 8, !dbg !442
  store i64 %call91, ptr %struct_ty, align 8, !dbg !442
    #dbg_declare(ptr %struct_ty, !395, !DIExpression(), !443)
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !444
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !444
  %fget94 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr93), !dbg !444
  %call95 = call i64 @LLVMBuildMalloc(i64 %fget94, i64 %call91, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !444
  %alloca = alloca i64, align 8, !dbg !444
  store i64 %call95, ptr %alloca, align 8, !dbg !444
    #dbg_declare(ptr %alloca, !396, !DIExpression(), !445)
  %e96 = load i64, ptr %e, align 8, !dbg !446
  %xm.ptr97 = inttoptr i64 %e96 to ptr, !dbg !446
  %fget98 = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr97), !dbg !446
  %inits99 = alloca i64, align 8, !dbg !446
  store i64 %fget98, ptr %inits99, align 8, !dbg !446
    #dbg_declare(ptr %inits99, !397, !DIExpression(), !447)
  %call100 = call i64 @List.len(i64 %fget98), !dbg !448
  %init_count101 = alloca i64, align 8, !dbg !448
  store i64 %call100, ptr %init_count101, align 8, !dbg !448
    #dbg_declare(ptr %init_count101, !398, !DIExpression(), !449)
  %fi = alloca i64, align 8, !dbg !450
  store i64 0, ptr %fi, align 8, !dbg !450
  br label %for.cond102, !dbg !450

then61:                                           ; preds = %then49
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !439
  %call65 = call i64 @CodegenCtx.error(i64 %ctx64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !439
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !451
  %a.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !451
  %call68 = call i64 @codegen_target_ty_size(ptr %a.ptr67), !dbg !451
  %call69 = call i64 @LLVMConstInt(i64 %call68, i64 0, i64 0), !dbg !451
  ret i64 %call69, !dbg !451

else62:                                           ; preds = %then49
  br label %merge63, !dbg !451

merge63:                                          ; preds = %else62
  %ri = alloca i64, align 8, !dbg !452
  store i64 0, ptr %ri, align 8, !dbg !452
  br label %for.cond70, !dbg !452

for.cond70:                                       ; preds = %for.inc72, %merge63
  %i74 = load i64, ptr %ri, align 8, !dbg !452
  %cmp75 = icmp slt i64 %i74, %call56, !dbg !452
  br i1 %cmp75, label %for.body71, label %for.end73, !dbg !452

for.body71:                                       ; preds = %for.cond70
  %ri76 = load i64, ptr %ri, align 8, !dbg !453
  %idx77 = call i64 @List.__index(i64 %fget54, i64 %ri76), !dbg !453
  %init_r = alloca i64, align 8, !dbg !453
  store i64 %idx77, ptr %init_r, align 8, !dbg !453
    #dbg_declare(ptr %init_r, !393, !DIExpression(), !454)
  %call78 = call i64 @FieldInit.__field_get_name(i64 %idx77), !dbg !455
  %rname = alloca i64, align 8, !dbg !455
  store i64 %call78, ptr %rname, align 8, !dbg !455
    #dbg_declare(ptr %rname, !394, !DIExpression(), !456)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !455
  %ri80 = load i64, ptr %ri, align 8, !dbg !455
  %call81 = call i64 @CodegenCtx.register_struct_field(i64 %ctx79, i64 %fget43, i64 %call78, i64 %ri80), !dbg !455
  br label %for.inc72, !dbg !455

for.inc72:                                        ; preds = %for.body71
  %i.cur82 = load i64, ptr %ri, align 8, !dbg !455
  %i.next83 = add i64 %i.cur82, 1, !dbg !455
  store i64 %i.next83, ptr %ri, align 8, !dbg !455
  br label %for.cond70, !dbg !455

for.end73:                                        ; preds = %for.cond70
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !455
  %call85 = call i64 @CodegenCtx.register_struct_count(i64 %ctx84, i64 %fget43, i64 %call56), !dbg !455
  store i64 %call56, ptr %field_count, align 8, !dbg !441
  br label %merge51, !dbg !441

for.cond102:                                      ; preds = %for.inc104, %merge51
  %i106 = load i64, ptr %fi, align 8, !dbg !450
  %cmp107 = icmp slt i64 %i106, %call100, !dbg !450
  br i1 %cmp107, label %for.body103, label %for.end105, !dbg !450

for.body103:                                      ; preds = %for.cond102
  %fi108 = load i64, ptr %fi, align 8, !dbg !457
  %idx109 = call i64 @List.__index(i64 %fget98, i64 %fi108), !dbg !457
  %init_i = alloca i64, align 8, !dbg !457
  store i64 %idx109, ptr %init_i, align 8, !dbg !457
    #dbg_declare(ptr %init_i, !399, !DIExpression(), !458)
  %call110 = call i64 @FieldInit.__field_get_name(i64 %idx109), !dbg !459
  %fname111 = alloca i64, align 8, !dbg !459
  store i64 %call110, ptr %fname111, align 8, !dbg !459
    #dbg_declare(ptr %fname111, !400, !DIExpression(), !460)
  %call112 = call i64 @FieldInit.__field_get_value(i64 %idx109), !dbg !461
  %fval_expr113 = alloca i64, align 8, !dbg !461
  store i64 %call112, ptr %fval_expr113, align 8, !dbg !461
    #dbg_declare(ptr %fval_expr113, !401, !DIExpression(), !462)
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !463
  %call115 = call i64 @codegen_expr(i64 %ctx114, i64 %call112), !dbg !463
  %fval116 = alloca i64, align 8, !dbg !463
  store i64 %call115, ptr %fval116, align 8, !dbg !463
    #dbg_declare(ptr %fval116, !402, !DIExpression(), !464)
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !465
  %call118 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx117, i64 %fget43, i64 %call110), !dbg !465
  %idx119 = alloca i64, align 8, !dbg !465
  store i64 %call118, ptr %idx119, align 8, !dbg !465
    #dbg_declare(ptr %idx119, !403, !DIExpression(), !466)
  %ne = icmp ne i64 %call118, -1, !dbg !465
  %ne.i64 = zext i1 %ne to i64, !dbg !465
  %cond120 = trunc i64 %ne.i64 to i1, !dbg !465
  br i1 %cond120, label %then121, label %else122, !dbg !465

for.inc104:                                       ; preds = %merge123
  %i.cur148 = load i64, ptr %fi, align 8, !dbg !467
  %i.next149 = add i64 %i.cur148, 1, !dbg !467
  store i64 %i.next149, ptr %fi, align 8, !dbg !467
  br label %for.cond102, !dbg !467

for.end105:                                       ; preds = %for.cond102
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !468
  %xm.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !468
  %fget152 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr151), !dbg !468
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !468
  %a.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !468
  %call155 = call i64 @codegen_target_ty_size(ptr %a.ptr154), !dbg !468
  %call156 = call i64 @LLVMBuildPtrToInt(i64 %fget152, i64 %call95, i64 %call155, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !468
  ret i64 %call156, !dbg !468

then121:                                          ; preds = %for.body103
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !467
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !467
  %fget126 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr125), !dbg !467
  %call127 = call i64 @vela_build_struct_gep(i64 %fget126, i64 %call91, i64 %call95, i64 %call118, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !467
  %gep = alloca i64, align 8, !dbg !467
  store i64 %call127, ptr %gep, align 8, !dbg !467
    #dbg_declare(ptr %gep, !404, !DIExpression(), !469)
  %ne128 = icmp ne i64 %call115, 0, !dbg !467
  %ne.i64129 = zext i1 %ne128 to i64, !dbg !467
  %cond130 = trunc i64 %ne.i64129 to i1, !dbg !467
  br i1 %cond130, label %then131, label %else132, !dbg !467

else122:                                          ; preds = %for.body103
  br label %merge123, !dbg !467

merge123:                                         ; preds = %else122, %merge133
  %ifval147 = phi i64 [ %ifval146, %merge133 ], [ 0, %else122 ], !dbg !467
  br label %for.inc104, !dbg !467

then131:                                          ; preds = %then121
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !467
  %xm.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !467
  %fget136 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr135), !dbg !467
  %call137 = call i64 @LLVMBuildStore(i64 %fget136, i64 %call115, i64 %call127), !dbg !467
  br label %merge133, !dbg !467

else132:                                          ; preds = %then121
  %ctx138 = load i64, ptr %ctx, align 8, !dbg !467
  %xm.ptr139 = inttoptr i64 %ctx138 to ptr, !dbg !467
  %fget140 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr139), !dbg !467
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !467
  %a.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !467
  %call143 = call i64 @codegen_target_ty_size(ptr %a.ptr142), !dbg !467
  %call144 = call i64 @LLVMConstInt(i64 %call143, i64 0, i64 0), !dbg !467
  %call145 = call i64 @LLVMBuildStore(i64 %fget140, i64 %call144, i64 %call127), !dbg !467
  br label %merge133, !dbg !467

merge133:                                         ; preds = %else132, %then131
  %ifval146 = phi i64 [ %call137, %then131 ], [ %call145, %else132 ], !dbg !467
  br label %merge123, !dbg !467
}

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_name(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

define i64 @codegen_array_lit(ptr %0, ptr %1) !dbg !470 {
entry:
  %ctx = alloca ptr, align 8, !dbg !468
  store ptr %0, ptr %ctx, align 8, !dbg !468
  %e = alloca ptr, align 8, !dbg !468
  store ptr %1, ptr %e, align 8, !dbg !468
  %e1 = load i64, ptr %e, align 8, !dbg !483
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !483
  %fget = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr), !dbg !483
  %elems = alloca i64, align 8, !dbg !483
  store i64 %fget, ptr %elems, align 8, !dbg !483
    #dbg_declare(ptr %elems, !472, !DIExpression(), !484)
  %call = call i64 @List.len(i64 %fget), !dbg !485
  %count = alloca i64, align 8, !dbg !485
  store i64 %call, ptr %count, align 8, !dbg !485
    #dbg_declare(ptr %count, !473, !DIExpression(), !486)
  %eq = icmp eq i64 %call, 0, !dbg !485
  %eq.i64 = zext i1 %eq to i64, !dbg !485
  %cond = trunc i64 %eq.i64 to i1, !dbg !485
  br i1 %cond, label %then, label %else, !dbg !485

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !487
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !487
  %call3 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !487
  %call4 = call i64 @LLVMConstInt(i64 %call3, i64 0, i64 0), !dbg !487
  ret i64 %call4, !dbg !487

else:                                             ; preds = %entry
  br label %merge, !dbg !487

merge:                                            ; preds = %else
  %cap_args = alloca i64, align 8, !dbg !488
  %call5 = call i64 @List.new(), !dbg !488
  store i64 %call5, ptr %cap_args, align 8, !dbg !488
    #dbg_declare(ptr %cap_args, !474, !DIExpression(), !489)
  %cap_args6 = load i64, ptr %cap_args, align 8, !dbg !488
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !488
  %a.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !488
  %call9 = call i64 @codegen_target_ty_size(ptr %a.ptr8), !dbg !488
  %call10 = call i64 @LLVMConstInt(i64 %call9, i64 %call, i64 0), !dbg !488
  %call11 = call i64 @List.push(i64 %cap_args6, i64 %call10), !dbg !488
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !490
  %call13 = call i64 @get_or_declare_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 1), !dbg !490
  %cap_fn = alloca i64, align 8, !dbg !490
  store i64 %call13, ptr %cap_fn, align 8, !dbg !490
    #dbg_declare(ptr %cap_fn, !475, !DIExpression(), !491)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !492
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !492
  %call16 = call i64 @codegen_target_ty_size(ptr %a.ptr15), !dbg !492
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !492
  %a.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !492
  %call19 = call i64 @codegen_target_ty_size(ptr %a.ptr18), !dbg !492
  %call20 = call i64 @vela_make_fn_type_i64(i64 %call16, i64 %call19, i64 1, i64 0), !dbg !492
  %cap_ty = alloca i64, align 8, !dbg !492
  store i64 %call20, ptr %cap_ty, align 8, !dbg !492
    #dbg_declare(ptr %cap_ty, !476, !DIExpression(), !493)
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !494
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !494
  %fget23 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr22), !dbg !494
  %cap_args24 = load i64, ptr %cap_args, align 8, !dbg !494
  %call25 = call i64 @vela_build_call(i64 %fget23, i64 %call20, i64 %call13, i64 %cap_args24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !494
  %list_val = alloca i64, align 8, !dbg !494
  store i64 %call25, ptr %list_val, align 8, !dbg !494
    #dbg_declare(ptr %list_val, !477, !DIExpression(), !495)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !496
  %call27 = call i64 @get_or_declare_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 2), !dbg !496
  %push_fn = alloca i64, align 8, !dbg !496
  store i64 %call27, ptr %push_fn, align 8, !dbg !496
    #dbg_declare(ptr %push_fn, !478, !DIExpression(), !497)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !498
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !498
  %call30 = call i64 @codegen_target_ty_size(ptr %a.ptr29), !dbg !498
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !498
  %a.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !498
  %call33 = call i64 @codegen_target_ty_size(ptr %a.ptr32), !dbg !498
  %call34 = call i64 @vela_make_fn_type_i64(i64 %call30, i64 %call33, i64 2, i64 0), !dbg !498
  %push_ty = alloca i64, align 8, !dbg !498
  store i64 %call34, ptr %push_ty, align 8, !dbg !498
    #dbg_declare(ptr %push_ty, !479, !DIExpression(), !499)
  %ei = alloca i64, align 8, !dbg !500
  store i64 0, ptr %ei, align 8, !dbg !500
  br label %for.cond, !dbg !500

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ei, align 8, !dbg !500
  %cmp = icmp slt i64 %i, %call, !dbg !500
  br i1 %cmp, label %for.body, label %for.end, !dbg !500

for.body:                                         ; preds = %for.cond
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !501
  %ei36 = load i64, ptr %ei, align 8, !dbg !501
  %idx = call i64 @List.__index(i64 %fget, i64 %ei36), !dbg !501
  %call37 = call i64 @codegen_expr(i64 %ctx35, i64 %idx), !dbg !501
  %elem_val = alloca i64, align 8, !dbg !501
  store i64 %call37, ptr %elem_val, align 8, !dbg !501
    #dbg_declare(ptr %elem_val, !480, !DIExpression(), !502)
  %push_args = alloca i64, align 8, !dbg !503
  %call38 = call i64 @List.new(), !dbg !503
  store i64 %call38, ptr %push_args, align 8, !dbg !503
    #dbg_declare(ptr %push_args, !481, !DIExpression(), !504)
  %push_args39 = load i64, ptr %push_args, align 8, !dbg !503
  %call40 = call i64 @List.push(i64 %push_args39, i64 %call25), !dbg !503
  %ne = icmp ne i64 %call37, 0, !dbg !503
  %ne.i64 = zext i1 %ne to i64, !dbg !503
  %cond41 = trunc i64 %ne.i64 to i1, !dbg !503
  br i1 %cond41, label %then42, label %else43, !dbg !503

for.inc:                                          ; preds = %merge44
  %i.cur = load i64, ptr %ei, align 8, !dbg !505
  %i.next = add i64 %i.cur, 1, !dbg !505
  store i64 %i.next, ptr %ei, align 8, !dbg !505
  br label %for.cond, !dbg !505

for.end:                                          ; preds = %for.cond
  ret i64 %call25, !dbg !506

then42:                                           ; preds = %for.body
  %push_args45 = load i64, ptr %push_args, align 8, !dbg !503
  %call46 = call i64 @List.push(i64 %push_args45, i64 %call37), !dbg !503
  br label %merge44, !dbg !503

else43:                                           ; preds = %for.body
  %push_args47 = load i64, ptr %push_args, align 8, !dbg !503
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !503
  %a.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !503
  %call50 = call i64 @codegen_target_ty_size(ptr %a.ptr49), !dbg !503
  %call51 = call i64 @LLVMConstInt(i64 %call50, i64 0, i64 0), !dbg !503
  %call52 = call i64 @List.push(i64 %push_args47, i64 %call51), !dbg !503
  br label %merge44, !dbg !503

merge44:                                          ; preds = %else43, %then42
  %ifval = phi i64 [ %call46, %then42 ], [ %call52, %else43 ], !dbg !503
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !505
  %xm.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !505
  %fget55 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr54), !dbg !505
  %push_args56 = load i64, ptr %push_args, align 8, !dbg !505
  %call57 = call i64 @vela_build_call(i64 %fget55, i64 %call34, i64 %call27, i64 %push_args56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !505
  %_push = alloca i64, align 8, !dbg !505
  store i64 %call57, ptr %_push, align 8, !dbg !505
    #dbg_declare(ptr %_push, !482, !DIExpression(), !507)
  br label %for.inc, !dbg !505
}

declare i64 @ArrayLitExpr.__field_get_elems(i64)

define i64 @codegen_bitslice(ptr %0, ptr %1) !dbg !508 {
entry:
  %ctx = alloca ptr, align 8, !dbg !506
  store ptr %0, ptr %ctx, align 8, !dbg !506
  %e = alloca ptr, align 8, !dbg !506
  store ptr %1, ptr %e, align 8, !dbg !506
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !523
  %e2 = load i64, ptr %e, align 8, !dbg !523
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !523
  %fget = call i64 @BitSliceExpr.__field_get_x(ptr %xm.ptr), !dbg !523
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !523
  %val = alloca i64, align 8, !dbg !523
  store i64 %call, ptr %val, align 8, !dbg !523
    #dbg_declare(ptr %val, !510, !DIExpression(), !524)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !525
  %e4 = load i64, ptr %e, align 8, !dbg !525
  %xm.ptr5 = inttoptr i64 %e4 to ptr, !dbg !525
  %fget6 = call i64 @BitSliceExpr.__field_get_hi(ptr %xm.ptr5), !dbg !525
  %call7 = call i64 @codegen_expr(i64 %ctx3, i64 %fget6), !dbg !525
  %hi_val = alloca i64, align 8, !dbg !525
  store i64 %call7, ptr %hi_val, align 8, !dbg !525
    #dbg_declare(ptr %hi_val, !511, !DIExpression(), !526)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !527
  %e9 = load i64, ptr %e, align 8, !dbg !527
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !527
  %fget11 = call i64 @BitSliceExpr.__field_get_lo(ptr %xm.ptr10), !dbg !527
  %call12 = call i64 @codegen_expr(i64 %ctx8, i64 %fget11), !dbg !527
  %lo_val = alloca i64, align 8, !dbg !527
  store i64 %call12, ptr %lo_val, align 8, !dbg !527
    #dbg_declare(ptr %lo_val, !512, !DIExpression(), !528)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !529
  %a.ptr = inttoptr i64 %ctx13 to ptr, !dbg !529
  %call14 = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !529
  %call15 = call i64 @LLVMConstInt(i64 %call14, i64 1, i64 0), !dbg !529
  %one = alloca i64, align 8, !dbg !529
  store i64 %call15, ptr %one, align 8, !dbg !529
    #dbg_declare(ptr %one, !513, !DIExpression(), !530)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !531
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !531
  %fget18 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr17), !dbg !531
  %call19 = call i64 @LLVMBuildSub(i64 %fget18, i64 %call7, i64 %call12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !531
  %diff = alloca i64, align 8, !dbg !531
  store i64 %call19, ptr %diff, align 8, !dbg !531
    #dbg_declare(ptr %diff, !514, !DIExpression(), !532)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !533
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !533
  %fget22 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr21), !dbg !533
  %call23 = call i64 @LLVMBuildAdd(i64 %fget22, i64 %call19, i64 %call15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !533
  %width = alloca i64, align 8, !dbg !533
  store i64 %call23, ptr %width, align 8, !dbg !533
    #dbg_declare(ptr %width, !515, !DIExpression(), !534)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !535
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !535
  %call26 = call i64 @codegen_target_ty_size(ptr %a.ptr25), !dbg !535
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !535
  %a.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !535
  %call29 = call i64 @codegen_target_ptr_bits(ptr %a.ptr28), !dbg !535
  %call30 = call i64 @LLVMConstInt(i64 %call26, i64 %call29, i64 0), !dbg !535
  %c64 = alloca i64, align 8, !dbg !535
  store i64 %call30, ptr %c64, align 8, !dbg !535
    #dbg_declare(ptr %c64, !516, !DIExpression(), !536)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !537
  %a.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !537
  %call33 = call i64 @codegen_target_ty_size(ptr %a.ptr32), !dbg !537
  %call34 = call i64 @LLVMConstInt(i64 %call33, i64 -1, i64 0), !dbg !537
  %all_ones = alloca i64, align 8, !dbg !537
  store i64 %call34, ptr %all_ones, align 8, !dbg !537
    #dbg_declare(ptr %all_ones, !517, !DIExpression(), !538)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !539
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !539
  %fget37 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr36), !dbg !539
  %call38 = call i64 @LLVMBuildICmp(i64 %fget37, i64 35, i64 %call23, i64 %call30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !539
  %is_full = alloca i64, align 8, !dbg !539
  store i64 %call38, ptr %is_full, align 8, !dbg !539
    #dbg_declare(ptr %is_full, !518, !DIExpression(), !540)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !541
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !541
  %fget41 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr40), !dbg !541
  %call42 = call i64 @LLVMBuildShl(i64 %fget41, i64 %call15, i64 %call23, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !541
  %shl = alloca i64, align 8, !dbg !541
  store i64 %call42, ptr %shl, align 8, !dbg !541
    #dbg_declare(ptr %shl, !519, !DIExpression(), !542)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !543
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !543
  %fget45 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr44), !dbg !543
  %call46 = call i64 @LLVMBuildSub(i64 %fget45, i64 %call42, i64 %call15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !543
  %narrow_mask = alloca i64, align 8, !dbg !543
  store i64 %call46, ptr %narrow_mask, align 8, !dbg !543
    #dbg_declare(ptr %narrow_mask, !520, !DIExpression(), !544)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !545
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !545
  %fget49 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr48), !dbg !545
  %call50 = call i64 @LLVMBuildSelect(i64 %fget49, i64 %call38, i64 %call34, i64 %call46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !545
  %mask = alloca i64, align 8, !dbg !545
  store i64 %call50, ptr %mask, align 8, !dbg !545
    #dbg_declare(ptr %mask, !521, !DIExpression(), !546)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !547
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !547
  %fget53 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr52), !dbg !547
  %call54 = call i64 @LLVMBuildLShr(i64 %fget53, i64 %call, i64 %call12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !547
  %shifted = alloca i64, align 8, !dbg !547
  store i64 %call54, ptr %shifted, align 8, !dbg !547
    #dbg_declare(ptr %shifted, !522, !DIExpression(), !548)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !549
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !549
  %fget57 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr56), !dbg !549
  %call58 = call i64 @LLVMBuildAnd(i64 %fget57, i64 %call54, i64 %call50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !549
  ret i64 %call58, !dbg !549
}

declare i64 @BitSliceExpr.__field_get_x(i64)

declare i64 @BitSliceExpr.__field_get_hi(i64)

declare i64 @BitSliceExpr.__field_get_lo(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_compound.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_if", linkageName: "codegen_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21}
!6 = !DILocalVariable(name: "cond_raw", scope: !2, file: !1, line: 117, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "cond_val", scope: !2, file: !1, line: 120, type: !7)
!9 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 121, type: !7)
!10 = !DILocalVariable(name: "then_bb", scope: !2, file: !1, line: 123, type: !7)
!11 = !DILocalVariable(name: "else_bb", scope: !2, file: !1, line: 124, type: !7)
!12 = !DILocalVariable(name: "merge_bb", scope: !2, file: !1, line: 125, type: !7)
!13 = !DILocalVariable(name: "then_val", scope: !2, file: !1, line: 132, type: !7)
!14 = !DILocalVariable(name: "then_exit_bb", scope: !2, file: !1, line: 134, type: !7)
!15 = !DILocalVariable(name: "then_has_term", scope: !2, file: !1, line: 135, type: !7)
!16 = !DILocalVariable(name: "else_val", scope: !2, file: !1, line: 142, type: !7)
!17 = !DILocalVariable(name: "else_exit_bb", scope: !2, file: !1, line: 149, type: !7)
!18 = !DILocalVariable(name: "else_has_term", scope: !2, file: !1, line: 150, type: !7)
!19 = !DILocalVariable(name: "phi_then", scope: !2, file: !1, line: 166, type: !7)
!20 = !DILocalVariable(name: "phi_else", scope: !2, file: !1, line: 168, type: !7)
!21 = !DILocalVariable(name: "phi", scope: !2, file: !1, line: 170, type: !7)
!22 = !DILocation(line: 117, column: 5, scope: !2)
!23 = !DILocation(line: 117, scope: !2)
!24 = !DILocation(line: 118, column: 24, scope: !2)
!25 = !DILocation(line: 120, column: 5, scope: !2)
!26 = !DILocation(line: 120, scope: !2)
!27 = !DILocation(line: 121, column: 5, scope: !2)
!28 = !DILocation(line: 121, scope: !2)
!29 = !DILocation(line: 123, column: 5, scope: !2)
!30 = !DILocation(line: 123, scope: !2)
!31 = !DILocation(line: 124, column: 5, scope: !2)
!32 = !DILocation(line: 124, scope: !2)
!33 = !DILocation(line: 125, column: 5, scope: !2)
!34 = !DILocation(line: 125, scope: !2)
!35 = !DILocation(line: 132, column: 5, scope: !2)
!36 = !DILocation(line: 132, scope: !2)
!37 = !DILocation(line: 134, column: 5, scope: !2)
!38 = !DILocation(line: 134, scope: !2)
!39 = !DILocation(line: 135, column: 5, scope: !2)
!40 = !DILocation(line: 135, scope: !2)
!41 = !DILocation(line: 142, column: 5, scope: !2)
!42 = !DILocation(line: 142, scope: !2)
!43 = !DILocation(line: 145, column: 22, scope: !2)
!44 = !DILocation(line: 149, column: 5, scope: !2)
!45 = !DILocation(line: 149, scope: !2)
!46 = !DILocation(line: 150, column: 5, scope: !2)
!47 = !DILocation(line: 150, scope: !2)
!48 = !DILocation(line: 159, column: 9, scope: !2)
!49 = !DILocation(line: 166, column: 9, scope: !2)
!50 = !DILocation(line: 166, scope: !2)
!51 = !DILocation(line: 172, column: 9, scope: !2)
!52 = !DILocation(line: 167, column: 37, scope: !2)
!53 = !DILocation(line: 168, column: 9, scope: !2)
!54 = !DILocation(line: 168, scope: !2)
!55 = !DILocation(line: 169, column: 37, scope: !2)
!56 = !DILocation(line: 170, column: 9, scope: !2)
!57 = !DILocation(line: 170, scope: !2)
!58 = !DILocation(line: 176, column: 9, scope: !2)
!59 = !DILocation(line: 178, column: 5, scope: !2)
!60 = distinct !DISubprogram(name: "resolve_cross_module_enum", linkageName: "resolve_cross_module_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72}
!62 = !DILocalVariable(name: "ctor_name", scope: !60, file: !1, line: 188, type: !7)
!63 = !DILocalVariable(name: "existing", scope: !60, file: !1, line: 189, type: !7)
!64 = !DILocalVariable(name: "fn_ty", scope: !60, file: !1, line: 192, type: !7)
!65 = !DILocalVariable(name: "no_args", scope: !60, file: !1, line: 194, type: !7)
!66 = !DILocalVariable(name: "ep", scope: !60, file: !1, line: 195, type: !7)
!67 = !DILocalVariable(name: "fn_ref", scope: !60, file: !1, line: 198, type: !7)
!68 = !DILocalVariable(name: "no_args", scope: !60, file: !1, line: 199, type: !7)
!69 = !DILocalVariable(name: "ep", scope: !60, file: !1, line: 200, type: !7)
!70 = !DILocalVariable(name: "fn_ty", scope: !60, file: !1, line: 204, type: !7)
!71 = !DILocalVariable(name: "fn_ty", scope: !60, file: !1, line: 207, type: !7)
!72 = !DILocalVariable(name: "fn_ref", scope: !60, file: !1, line: 208, type: !7)
!73 = !DILocation(line: 188, column: 5, scope: !60)
!74 = !DILocation(line: 188, scope: !60)
!75 = !DILocation(line: 189, column: 5, scope: !60)
!76 = !DILocation(line: 189, scope: !60)
!77 = !DILocation(line: 192, column: 9, scope: !60)
!78 = !DILocation(line: 192, scope: !60)
!79 = !DILocation(line: 201, column: 9, scope: !60)
!80 = !DILocation(line: 194, column: 13, scope: !60)
!81 = !DILocation(line: 194, scope: !60)
!82 = !DILocation(line: 195, column: 13, scope: !60)
!83 = !DILocation(line: 195, scope: !60)
!84 = !DILocation(line: 196, column: 13, scope: !60)
!85 = !DILocation(line: 198, column: 9, scope: !60)
!86 = !DILocation(line: 198, scope: !60)
!87 = !DILocation(line: 199, column: 9, scope: !60)
!88 = !DILocation(line: 199, scope: !60)
!89 = !DILocation(line: 200, column: 9, scope: !60)
!90 = !DILocation(line: 200, scope: !60)
!91 = !DILocation(line: 204, column: 9, scope: !60)
!92 = !DILocation(line: 204, scope: !60)
!93 = !DILocation(line: 205, column: 9, scope: !60)
!94 = !DILocation(line: 207, column: 5, scope: !60)
!95 = !DILocation(line: 207, scope: !60)
!96 = !DILocation(line: 208, column: 5, scope: !60)
!97 = !DILocation(line: 208, scope: !60)
!98 = !DILocation(line: 209, column: 5, scope: !60)
!99 = distinct !DISubprogram(name: "resolve_cross_module_getter", linkageName: "resolve_cross_module_getter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103, !104, !105, !106}
!101 = !DILocalVariable(name: "getter", scope: !99, file: !1, line: 214, type: !7)
!102 = !DILocalVariable(name: "getter_args", scope: !99, file: !1, line: 215, type: !7)
!103 = !DILocalVariable(name: "fn_ref", scope: !99, file: !1, line: 216, type: !7)
!104 = !DILocalVariable(name: "obj_ptr", scope: !99, file: !1, line: 219, type: !7)
!105 = !DILocalVariable(name: "fn_ty", scope: !99, file: !1, line: 221, type: !7)
!106 = !DILocalVariable(name: "fn_ty", scope: !99, file: !1, line: 225, type: !7)
!107 = !DILocation(line: 214, column: 5, scope: !99)
!108 = !DILocation(line: 214, scope: !99)
!109 = !DILocation(line: 215, column: 5, scope: !99)
!110 = !DILocation(line: 215, scope: !99)
!111 = !DILocation(line: 216, column: 5, scope: !99)
!112 = !DILocation(line: 216, scope: !99)
!113 = !DILocation(line: 219, column: 9, scope: !99)
!114 = !DILocation(line: 219, scope: !99)
!115 = !DILocation(line: 221, column: 9, scope: !99)
!116 = !DILocation(line: 221, scope: !99)
!117 = !DILocation(line: 222, column: 9, scope: !99)
!118 = !DILocation(line: 225, column: 5, scope: !99)
!119 = !DILocation(line: 225, scope: !99)
!120 = !DILocation(line: 226, column: 5, scope: !99)
!121 = distinct !DISubprogram(name: "codegen_field", linkageName: "codegen_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166}
!123 = !DILocalVariable(name: "id_name", scope: !121, file: !1, line: 233, type: !7)
!124 = !DILocalVariable(name: "reg_idx", scope: !121, file: !1, line: 236, type: !7)
!125 = !DILocalVariable(name: "periph_idx", scope: !121, file: !1, line: 242, type: !7)
!126 = !DILocalVariable(name: "tag", scope: !121, file: !1, line: 248, type: !7)
!127 = !DILocalVariable(name: "ctor_name", scope: !121, file: !1, line: 252, type: !7)
!128 = !DILocalVariable(name: "ctor_fn", scope: !121, file: !1, line: 253, type: !7)
!129 = !DILocalVariable(name: "ctor_ty", scope: !121, file: !1, line: 254, type: !7)
!130 = !DILocalVariable(name: "no_args", scope: !121, file: !1, line: 255, type: !7)
!131 = !DILocalVariable(name: "ep", scope: !121, file: !1, line: 256, type: !7)
!132 = !DILocalVariable(name: "first_byte", scope: !121, file: !1, line: 263, type: !7)
!133 = !DILocalVariable(name: "xr", scope: !121, file: !1, line: 266, type: !7)
!134 = !DILocalVariable(name: "sym_type", scope: !121, file: !1, line: 272, type: !7)
!135 = !DILocalVariable(name: "fcount", scope: !121, file: !1, line: 273, type: !7)
!136 = !DILocalVariable(name: "fidx", scope: !121, file: !1, line: 275, type: !7)
!137 = !DILocalVariable(name: "obj_val", scope: !121, file: !1, line: 277, type: !7)
!138 = !DILocalVariable(name: "sty", scope: !121, file: !1, line: 280, type: !7)
!139 = !DILocalVariable(name: "obj_ptr", scope: !121, file: !1, line: 284, type: !7)
!140 = !DILocalVariable(name: "gep", scope: !121, file: !1, line: 285, type: !7)
!141 = !DILocalVariable(name: "struct_ty", scope: !121, file: !1, line: 288, type: !7)
!142 = !DILocalVariable(name: "ptr_val", scope: !121, file: !1, line: 289, type: !7)
!143 = !DILocalVariable(name: "gep", scope: !121, file: !1, line: 290, type: !7)
!144 = !DILocalVariable(name: "obj_val", scope: !121, file: !1, line: 297, type: !7)
!145 = !DILocalVariable(name: "entry_name", scope: !121, file: !1, line: 308, type: !7)
!146 = !DILocalVariable(name: "pname", scope: !121, file: !1, line: 311, type: !7)
!147 = !DILocalVariable(name: "pidx", scope: !121, file: !1, line: 312, type: !7)
!148 = !DILocalVariable(name: "inner_type", scope: !121, file: !1, line: 331, type: !7)
!149 = !DILocalVariable(name: "field_name", scope: !121, file: !1, line: 332, type: !7)
!150 = !DILocalVariable(name: "obj", scope: !121, file: !1, line: 333, type: !7)
!151 = !DILocalVariable(name: "fcount", scope: !121, file: !1, line: 335, type: !7)
!152 = !DILocalVariable(name: "fidx", scope: !121, file: !1, line: 337, type: !7)
!153 = !DILocalVariable(name: "sty", scope: !121, file: !1, line: 340, type: !7)
!154 = !DILocalVariable(name: "obj_ptr", scope: !121, file: !1, line: 344, type: !7)
!155 = !DILocalVariable(name: "gep", scope: !121, file: !1, line: 345, type: !7)
!156 = !DILocalVariable(name: "struct_ty", scope: !121, file: !1, line: 348, type: !7)
!157 = !DILocalVariable(name: "ptr_val", scope: !121, file: !1, line: 349, type: !7)
!158 = !DILocalVariable(name: "gep", scope: !121, file: !1, line: 350, type: !7)
!159 = !DILocalVariable(name: "si", scope: !121, file: !1, line: 360, type: !7)
!160 = !DILocalVariable(name: "st", scope: !121, file: !1, line: 364, type: !7)
!161 = !DILocalVariable(name: "getter", scope: !121, file: !1, line: 365, type: !7)
!162 = !DILocalVariable(name: "gfn", scope: !121, file: !1, line: 366, type: !7)
!163 = !DILocalVariable(name: "gargs", scope: !121, file: !1, line: 368, type: !7)
!164 = !DILocalVariable(name: "obj_ptr", scope: !121, file: !1, line: 370, type: !7)
!165 = !DILocalVariable(name: "gfn_ty", scope: !121, file: !1, line: 372, type: !7)
!166 = !DILocalVariable(name: "gfn_ty", scope: !121, file: !1, line: 376, type: !7)
!167 = !DILocation(line: 298, column: 17, scope: !121)
!168 = !DILocation(line: 233, column: 13, scope: !121)
!169 = !DILocation(line: 233, scope: !121)
!170 = !DILocation(line: 236, column: 13, scope: !121)
!171 = !DILocation(line: 236, scope: !121)
!172 = !DILocation(line: 238, column: 17, scope: !121)
!173 = !DILocation(line: 242, column: 13, scope: !121)
!174 = !DILocation(line: 242, scope: !121)
!175 = !DILocation(line: 244, column: 17, scope: !121)
!176 = !DILocation(line: 248, column: 13, scope: !121)
!177 = !DILocation(line: 248, scope: !121)
!178 = !DILocation(line: 259, column: 17, scope: !121)
!179 = !DILocation(line: 263, column: 13, scope: !121)
!180 = !DILocation(line: 263, scope: !121)
!181 = !DILocation(line: 252, column: 21, scope: !121)
!182 = !DILocation(line: 252, scope: !121)
!183 = !DILocation(line: 253, column: 21, scope: !121)
!184 = !DILocation(line: 253, scope: !121)
!185 = !DILocation(line: 254, column: 21, scope: !121)
!186 = !DILocation(line: 254, scope: !121)
!187 = !DILocation(line: 255, column: 21, scope: !121)
!188 = !DILocation(line: 255, scope: !121)
!189 = !DILocation(line: 256, column: 21, scope: !121)
!190 = !DILocation(line: 256, scope: !121)
!191 = !DILocation(line: 257, column: 21, scope: !121)
!192 = !DILocation(line: 267, column: 21, scope: !121)
!193 = !DILocation(line: 272, column: 13, scope: !121)
!194 = !DILocation(line: 272, scope: !121)
!195 = !DILocation(line: 273, column: 13, scope: !121)
!196 = !DILocation(line: 273, scope: !121)
!197 = !DILocation(line: 266, column: 21, scope: !121)
!198 = !DILocation(line: 266, scope: !121)
!199 = !DILocation(line: 275, column: 17, scope: !121)
!200 = !DILocation(line: 275, scope: !121)
!201 = !DILocation(line: 291, column: 21, scope: !121)
!202 = !DILocation(line: 277, column: 21, scope: !121)
!203 = !DILocation(line: 277, scope: !121)
!204 = !DILocation(line: 280, column: 25, scope: !121)
!205 = !DILocation(line: 280, scope: !121)
!206 = !DILocation(line: 286, column: 25, scope: !121)
!207 = !DILocation(line: 288, column: 21, scope: !121)
!208 = !DILocation(line: 288, scope: !121)
!209 = !DILocation(line: 289, column: 21, scope: !121)
!210 = !DILocation(line: 289, scope: !121)
!211 = !DILocation(line: 290, column: 21, scope: !121)
!212 = !DILocation(line: 290, scope: !121)
!213 = !DILocation(line: 282, column: 33, scope: !121)
!214 = !DILocation(line: 284, column: 25, scope: !121)
!215 = !DILocation(line: 284, scope: !121)
!216 = !DILocation(line: 285, column: 25, scope: !121)
!217 = !DILocation(line: 285, scope: !121)
!218 = !DILocation(line: 297, column: 17, scope: !121)
!219 = !DILocation(line: 297, scope: !121)
!220 = !DILocation(line: 314, column: 25, scope: !121)
!221 = !DILocation(line: 331, column: 5, scope: !121)
!222 = !DILocation(line: 331, scope: !121)
!223 = !DILocation(line: 332, column: 5, scope: !121)
!224 = !DILocation(line: 332, scope: !121)
!225 = !DILocation(line: 333, column: 5, scope: !121)
!226 = !DILocation(line: 333, scope: !121)
!227 = !DILocation(line: 308, column: 13, scope: !121)
!228 = !DILocation(line: 308, scope: !121)
!229 = !DILocation(line: 311, column: 21, scope: !121)
!230 = !DILocation(line: 311, scope: !121)
!231 = !DILocation(line: 312, column: 21, scope: !121)
!232 = !DILocation(line: 312, scope: !121)
!233 = !DILocation(line: 335, column: 9, scope: !121)
!234 = !DILocation(line: 335, scope: !121)
!235 = !DILocation(line: 355, column: 9, scope: !121)
!236 = !DILocation(line: 360, column: 5, scope: !121)
!237 = !DILocation(line: 360, scope: !121)
!238 = !DILocation(line: 361, column: 5, scope: !121)
!239 = !DILocation(line: 337, column: 13, scope: !121)
!240 = !DILocation(line: 337, scope: !121)
!241 = !DILocation(line: 351, column: 17, scope: !121)
!242 = !DILocation(line: 340, column: 21, scope: !121)
!243 = !DILocation(line: 340, scope: !121)
!244 = !DILocation(line: 346, column: 21, scope: !121)
!245 = !DILocation(line: 348, column: 17, scope: !121)
!246 = !DILocation(line: 348, scope: !121)
!247 = !DILocation(line: 349, column: 17, scope: !121)
!248 = !DILocation(line: 349, scope: !121)
!249 = !DILocation(line: 350, column: 17, scope: !121)
!250 = !DILocation(line: 350, scope: !121)
!251 = !DILocation(line: 342, column: 29, scope: !121)
!252 = !DILocation(line: 344, column: 21, scope: !121)
!253 = !DILocation(line: 344, scope: !121)
!254 = !DILocation(line: 345, column: 21, scope: !121)
!255 = !DILocation(line: 345, scope: !121)
!256 = !DILocation(line: 362, column: 12, scope: !121)
!257 = !DILocation(line: 377, column: 17, scope: !121)
!258 = !DILocation(line: 392, column: 5, scope: !121)
!259 = !DILocation(line: 364, column: 13, scope: !121)
!260 = !DILocation(line: 364, scope: !121)
!261 = !DILocation(line: 365, column: 13, scope: !121)
!262 = !DILocation(line: 365, scope: !121)
!263 = !DILocation(line: 366, column: 13, scope: !121)
!264 = !DILocation(line: 366, scope: !121)
!265 = !DILocation(line: 368, column: 17, scope: !121)
!266 = !DILocation(line: 368, scope: !121)
!267 = !DILocation(line: 370, column: 21, scope: !121)
!268 = !DILocation(line: 370, scope: !121)
!269 = !DILocation(line: 372, column: 21, scope: !121)
!270 = !DILocation(line: 372, scope: !121)
!271 = !DILocation(line: 373, column: 21, scope: !121)
!272 = !DILocation(line: 376, column: 17, scope: !121)
!273 = !DILocation(line: 376, scope: !121)
!274 = distinct !DISubprogram(name: "codegen_index", linkageName: "codegen_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !275)
!275 = !{!276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295}
!276 = !DILocalVariable(name: "subject", scope: !274, file: !1, line: 400, type: !7)
!277 = !DILocalVariable(name: "start_val", scope: !274, file: !1, line: 401, type: !7)
!278 = !DILocalVariable(name: "end_val", scope: !274, file: !1, line: 402, type: !7)
!279 = !DILocalVariable(name: "one", scope: !274, file: !1, line: 404, type: !7)
!280 = !DILocalVariable(name: "sl_args", scope: !274, file: !1, line: 407, type: !7)
!281 = !DILocalVariable(name: "sl_fn", scope: !274, file: !1, line: 411, type: !7)
!282 = !DILocalVariable(name: "sl_ptypes", scope: !274, file: !1, line: 413, type: !7)
!283 = !DILocalVariable(name: "sl_ty", scope: !274, file: !1, line: 417, type: !7)
!284 = !DILocalVariable(name: "sl_raw", scope: !274, file: !1, line: 418, type: !7)
!285 = !DILocalVariable(name: "sl_ty", scope: !274, file: !1, line: 421, type: !7)
!286 = !DILocalVariable(name: "arr", scope: !274, file: !1, line: 426, type: !7)
!287 = !DILocalVariable(name: "idx", scope: !274, file: !1, line: 427, type: !7)
!288 = !DILocalVariable(name: "ba_args", scope: !274, file: !1, line: 430, type: !7)
!289 = !DILocalVariable(name: "ba_fn", scope: !274, file: !1, line: 433, type: !7)
!290 = !DILocalVariable(name: "ba_ptypes", scope: !274, file: !1, line: 435, type: !7)
!291 = !DILocalVariable(name: "ba_ty", scope: !274, file: !1, line: 438, type: !7)
!292 = !DILocalVariable(name: "ba_ty", scope: !274, file: !1, line: 441, type: !7)
!293 = !DILocalVariable(name: "index_args", scope: !274, file: !1, line: 444, type: !7)
!294 = !DILocalVariable(name: "fn_ref", scope: !274, file: !1, line: 447, type: !7)
!295 = !DILocalVariable(name: "fn_ty", scope: !274, file: !1, line: 448, type: !7)
!296 = !DILocation(line: 422, column: 13, scope: !274)
!297 = !DILocation(line: 426, column: 5, scope: !274)
!298 = !DILocation(line: 426, scope: !274)
!299 = !DILocation(line: 427, column: 5, scope: !274)
!300 = !DILocation(line: 427, scope: !274)
!301 = !DILocation(line: 400, column: 13, scope: !274)
!302 = !DILocation(line: 400, scope: !274)
!303 = !DILocation(line: 401, column: 13, scope: !274)
!304 = !DILocation(line: 401, scope: !274)
!305 = !DILocation(line: 402, column: 13, scope: !274)
!306 = !DILocation(line: 402, scope: !274)
!307 = !DILocation(line: 404, column: 17, scope: !274)
!308 = !DILocation(line: 404, scope: !274)
!309 = !DILocation(line: 405, column: 25, scope: !274)
!310 = !DILocation(line: 407, column: 13, scope: !274)
!311 = !DILocation(line: 407, scope: !274)
!312 = !DILocation(line: 411, column: 13, scope: !274)
!313 = !DILocation(line: 411, scope: !274)
!314 = !DILocation(line: 413, column: 17, scope: !274)
!315 = !DILocation(line: 413, scope: !274)
!316 = !DILocation(line: 417, column: 17, scope: !274)
!317 = !DILocation(line: 417, scope: !274)
!318 = !DILocation(line: 418, column: 17, scope: !274)
!319 = !DILocation(line: 418, scope: !274)
!320 = !DILocation(line: 419, column: 17, scope: !274)
!321 = !DILocation(line: 421, column: 13, scope: !274)
!322 = !DILocation(line: 421, scope: !274)
!323 = !DILocation(line: 430, column: 9, scope: !274)
!324 = !DILocation(line: 430, scope: !274)
!325 = !DILocation(line: 433, column: 9, scope: !274)
!326 = !DILocation(line: 433, scope: !274)
!327 = !DILocation(line: 442, column: 9, scope: !274)
!328 = !DILocation(line: 444, column: 5, scope: !274)
!329 = !DILocation(line: 444, scope: !274)
!330 = !DILocation(line: 447, column: 5, scope: !274)
!331 = !DILocation(line: 447, scope: !274)
!332 = !DILocation(line: 448, column: 5, scope: !274)
!333 = !DILocation(line: 448, scope: !274)
!334 = !DILocation(line: 449, column: 5, scope: !274)
!335 = !DILocation(line: 435, column: 13, scope: !274)
!336 = !DILocation(line: 435, scope: !274)
!337 = !DILocation(line: 438, column: 13, scope: !274)
!338 = !DILocation(line: 438, scope: !274)
!339 = !DILocation(line: 439, column: 13, scope: !274)
!340 = !DILocation(line: 441, column: 9, scope: !274)
!341 = !DILocation(line: 441, scope: !274)
!342 = distinct !DISubprogram(name: "codegen_slice", linkageName: "codegen_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !343)
!343 = !{!344, !345, !346, !347, !348, !349, !350, !351, !352}
!344 = !DILocalVariable(name: "subject", scope: !342, file: !1, line: 456, type: !7)
!345 = !DILocalVariable(name: "low", scope: !342, file: !1, line: 459, type: !7)
!346 = !DILocalVariable(name: "high", scope: !342, file: !1, line: 467, type: !7)
!347 = !DILocalVariable(name: "sl_args", scope: !342, file: !1, line: 473, type: !7)
!348 = !DILocalVariable(name: "sl_fn", scope: !342, file: !1, line: 477, type: !7)
!349 = !DILocalVariable(name: "sl_ptypes", scope: !342, file: !1, line: 479, type: !7)
!350 = !DILocalVariable(name: "sl_ty", scope: !342, file: !1, line: 483, type: !7)
!351 = !DILocalVariable(name: "sl_raw", scope: !342, file: !1, line: 484, type: !7)
!352 = !DILocalVariable(name: "sl_ty", scope: !342, file: !1, line: 487, type: !7)
!353 = !DILocation(line: 456, column: 5, scope: !342)
!354 = !DILocation(line: 456, scope: !342)
!355 = !DILocation(line: 459, column: 5, scope: !342)
!356 = !DILocation(line: 459, scope: !342)
!357 = !DILocation(line: 461, column: 34, scope: !342)
!358 = !DILocation(line: 467, column: 5, scope: !342)
!359 = !DILocation(line: 467, scope: !342)
!360 = !DILocation(line: 469, column: 35, scope: !342)
!361 = !DILocation(line: 473, column: 5, scope: !342)
!362 = !DILocation(line: 473, scope: !342)
!363 = !DILocation(line: 477, column: 5, scope: !342)
!364 = !DILocation(line: 477, scope: !342)
!365 = !DILocation(line: 479, column: 9, scope: !342)
!366 = !DILocation(line: 479, scope: !342)
!367 = !DILocation(line: 483, column: 9, scope: !342)
!368 = !DILocation(line: 483, scope: !342)
!369 = !DILocation(line: 484, column: 9, scope: !342)
!370 = !DILocation(line: 484, scope: !342)
!371 = !DILocation(line: 485, column: 9, scope: !342)
!372 = !DILocation(line: 487, column: 5, scope: !342)
!373 = !DILocation(line: 487, scope: !342)
!374 = !DILocation(line: 488, column: 5, scope: !342)
!375 = distinct !DISubprogram(name: "codegen_struct_lit", linkageName: "codegen_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !376)
!376 = !{!377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398, !399, !400, !401, !402, !403, !404}
!377 = !DILocalVariable(name: "sname", scope: !375, file: !1, line: 494, type: !7)
!378 = !DILocalVariable(name: "inits", scope: !375, file: !1, line: 496, type: !7)
!379 = !DILocalVariable(name: "init_count", scope: !375, file: !1, line: 497, type: !7)
!380 = !DILocalVariable(name: "ptr_val", scope: !375, file: !1, line: 498, type: !7)
!381 = !DILocalVariable(name: "len_val", scope: !375, file: !1, line: 499, type: !7)
!382 = !DILocalVariable(name: "init_s", scope: !375, file: !1, line: 501, type: !7)
!383 = !DILocalVariable(name: "fname", scope: !375, file: !1, line: 502, type: !7)
!384 = !DILocalVariable(name: "fval_expr", scope: !375, file: !1, line: 503, type: !7)
!385 = !DILocalVariable(name: "fval", scope: !375, file: !1, line: 504, type: !7)
!386 = !DILocalVariable(name: "sfn", scope: !375, file: !1, line: 512, type: !7)
!387 = !DILocalVariable(name: "sft", scope: !375, file: !1, line: 513, type: !7)
!388 = !DILocalVariable(name: "sargs", scope: !375, file: !1, line: 514, type: !7)
!389 = !DILocalVariable(name: "sname", scope: !375, file: !1, line: 521, type: !7)
!390 = !DILocalVariable(name: "field_count", scope: !375, file: !1, line: 522, type: !7)
!391 = !DILocalVariable(name: "inits", scope: !375, file: !1, line: 525, type: !7)
!392 = !DILocalVariable(name: "init_count", scope: !375, file: !1, line: 526, type: !7)
!393 = !DILocalVariable(name: "init_r", scope: !375, file: !1, line: 533, type: !7)
!394 = !DILocalVariable(name: "rname", scope: !375, file: !1, line: 534, type: !7)
!395 = !DILocalVariable(name: "struct_ty", scope: !375, file: !1, line: 542, type: !7)
!396 = !DILocalVariable(name: "alloca", scope: !375, file: !1, line: 546, type: !7)
!397 = !DILocalVariable(name: "inits", scope: !375, file: !1, line: 549, type: !7)
!398 = !DILocalVariable(name: "init_count", scope: !375, file: !1, line: 550, type: !7)
!399 = !DILocalVariable(name: "init_i", scope: !375, file: !1, line: 552, type: !7)
!400 = !DILocalVariable(name: "fname", scope: !375, file: !1, line: 553, type: !7)
!401 = !DILocalVariable(name: "fval_expr", scope: !375, file: !1, line: 554, type: !7)
!402 = !DILocalVariable(name: "fval", scope: !375, file: !1, line: 555, type: !7)
!403 = !DILocalVariable(name: "idx", scope: !375, file: !1, line: 558, type: !7)
!404 = !DILocalVariable(name: "gep", scope: !375, file: !1, line: 560, type: !7)
!405 = !DILocation(line: 494, column: 5, scope: !375)
!406 = !DILocation(line: 494, scope: !375)
!407 = !DILocation(line: 496, column: 9, scope: !375)
!408 = !DILocation(line: 496, scope: !375)
!409 = !DILocation(line: 497, column: 9, scope: !375)
!410 = !DILocation(line: 497, scope: !375)
!411 = !DILocation(line: 498, column: 9, scope: !375)
!412 = !DILocation(line: 498, scope: !375)
!413 = !DILocation(line: 499, column: 9, scope: !375)
!414 = !DILocation(line: 499, scope: !375)
!415 = !DILocation(line: 500, column: 9, scope: !375)
!416 = !DILocation(line: 517, column: 9, scope: !375)
!417 = !DILocation(line: 521, column: 5, scope: !375)
!418 = !DILocation(line: 521, scope: !375)
!419 = !DILocation(line: 522, column: 5, scope: !375)
!420 = !DILocation(line: 522, scope: !375)
!421 = !DILocation(line: 501, column: 13, scope: !375)
!422 = !DILocation(line: 501, scope: !375)
!423 = !DILocation(line: 502, column: 13, scope: !375)
!424 = !DILocation(line: 502, scope: !375)
!425 = !DILocation(line: 503, column: 13, scope: !375)
!426 = !DILocation(line: 503, scope: !375)
!427 = !DILocation(line: 504, column: 13, scope: !375)
!428 = !DILocation(line: 504, scope: !375)
!429 = !DILocation(line: 509, column: 25, scope: !375)
!430 = !DILocation(line: 512, column: 9, scope: !375)
!431 = !DILocation(line: 512, scope: !375)
!432 = !DILocation(line: 513, column: 9, scope: !375)
!433 = !DILocation(line: 513, scope: !375)
!434 = !DILocation(line: 514, column: 9, scope: !375)
!435 = !DILocation(line: 514, scope: !375)
!436 = !DILocation(line: 506, column: 25, scope: !375)
!437 = !DILocation(line: 525, column: 9, scope: !375)
!438 = !DILocation(line: 525, scope: !375)
!439 = !DILocation(line: 526, column: 9, scope: !375)
!440 = !DILocation(line: 526, scope: !375)
!441 = !DILocation(line: 538, column: 21, scope: !375)
!442 = !DILocation(line: 542, column: 5, scope: !375)
!443 = !DILocation(line: 542, scope: !375)
!444 = !DILocation(line: 546, column: 5, scope: !375)
!445 = !DILocation(line: 546, scope: !375)
!446 = !DILocation(line: 549, column: 5, scope: !375)
!447 = !DILocation(line: 549, scope: !375)
!448 = !DILocation(line: 550, column: 5, scope: !375)
!449 = !DILocation(line: 550, scope: !375)
!450 = !DILocation(line: 551, column: 5, scope: !375)
!451 = !DILocation(line: 529, column: 13, scope: !375)
!452 = !DILocation(line: 532, column: 9, scope: !375)
!453 = !DILocation(line: 533, column: 13, scope: !375)
!454 = !DILocation(line: 533, scope: !375)
!455 = !DILocation(line: 534, column: 13, scope: !375)
!456 = !DILocation(line: 534, scope: !375)
!457 = !DILocation(line: 552, column: 9, scope: !375)
!458 = !DILocation(line: 552, scope: !375)
!459 = !DILocation(line: 553, column: 9, scope: !375)
!460 = !DILocation(line: 553, scope: !375)
!461 = !DILocation(line: 554, column: 9, scope: !375)
!462 = !DILocation(line: 554, scope: !375)
!463 = !DILocation(line: 555, column: 9, scope: !375)
!464 = !DILocation(line: 555, scope: !375)
!465 = !DILocation(line: 558, column: 9, scope: !375)
!466 = !DILocation(line: 558, scope: !375)
!467 = !DILocation(line: 560, column: 13, scope: !375)
!468 = !DILocation(line: 571, column: 5, scope: !375)
!469 = !DILocation(line: 560, scope: !375)
!470 = distinct !DISubprogram(name: "codegen_array_lit", linkageName: "codegen_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !471)
!471 = !{!472, !473, !474, !475, !476, !477, !478, !479, !480, !481, !482}
!472 = !DILocalVariable(name: "elems", scope: !470, file: !1, line: 575, type: !7)
!473 = !DILocalVariable(name: "count", scope: !470, file: !1, line: 576, type: !7)
!474 = !DILocalVariable(name: "cap_args", scope: !470, file: !1, line: 581, type: !7)
!475 = !DILocalVariable(name: "cap_fn", scope: !470, file: !1, line: 583, type: !7)
!476 = !DILocalVariable(name: "cap_ty", scope: !470, file: !1, line: 584, type: !7)
!477 = !DILocalVariable(name: "list_val", scope: !470, file: !1, line: 585, type: !7)
!478 = !DILocalVariable(name: "push_fn", scope: !470, file: !1, line: 587, type: !7)
!479 = !DILocalVariable(name: "push_ty", scope: !470, file: !1, line: 588, type: !7)
!480 = !DILocalVariable(name: "elem_val", scope: !470, file: !1, line: 590, type: !7)
!481 = !DILocalVariable(name: "push_args", scope: !470, file: !1, line: 591, type: !7)
!482 = !DILocalVariable(name: "_push", scope: !470, file: !1, line: 600, type: !7)
!483 = !DILocation(line: 575, column: 5, scope: !470)
!484 = !DILocation(line: 575, scope: !470)
!485 = !DILocation(line: 576, column: 5, scope: !470)
!486 = !DILocation(line: 576, scope: !470)
!487 = !DILocation(line: 578, column: 9, scope: !470)
!488 = !DILocation(line: 581, column: 5, scope: !470)
!489 = !DILocation(line: 581, scope: !470)
!490 = !DILocation(line: 583, column: 5, scope: !470)
!491 = !DILocation(line: 583, scope: !470)
!492 = !DILocation(line: 584, column: 5, scope: !470)
!493 = !DILocation(line: 584, scope: !470)
!494 = !DILocation(line: 585, column: 5, scope: !470)
!495 = !DILocation(line: 585, scope: !470)
!496 = !DILocation(line: 587, column: 5, scope: !470)
!497 = !DILocation(line: 587, scope: !470)
!498 = !DILocation(line: 588, column: 5, scope: !470)
!499 = !DILocation(line: 588, scope: !470)
!500 = !DILocation(line: 589, column: 5, scope: !470)
!501 = !DILocation(line: 590, column: 9, scope: !470)
!502 = !DILocation(line: 590, scope: !470)
!503 = !DILocation(line: 591, column: 9, scope: !470)
!504 = !DILocation(line: 591, scope: !470)
!505 = !DILocation(line: 600, column: 9, scope: !470)
!506 = !DILocation(line: 602, column: 5, scope: !470)
!507 = !DILocation(line: 600, scope: !470)
!508 = distinct !DISubprogram(name: "codegen_bitslice", linkageName: "codegen_bitslice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !509)
!509 = !{!510, !511, !512, !513, !514, !515, !516, !517, !518, !519, !520, !521, !522}
!510 = !DILocalVariable(name: "val", scope: !508, file: !1, line: 610, type: !7)
!511 = !DILocalVariable(name: "hi_val", scope: !508, file: !1, line: 611, type: !7)
!512 = !DILocalVariable(name: "lo_val", scope: !508, file: !1, line: 612, type: !7)
!513 = !DILocalVariable(name: "one", scope: !508, file: !1, line: 613, type: !7)
!514 = !DILocalVariable(name: "diff", scope: !508, file: !1, line: 614, type: !7)
!515 = !DILocalVariable(name: "width", scope: !508, file: !1, line: 615, type: !7)
!516 = !DILocalVariable(name: "c64", scope: !508, file: !1, line: 617, type: !7)
!517 = !DILocalVariable(name: "all_ones", scope: !508, file: !1, line: 618, type: !7)
!518 = !DILocalVariable(name: "is_full", scope: !508, file: !1, line: 619, type: !7)
!519 = !DILocalVariable(name: "shl", scope: !508, file: !1, line: 620, type: !7)
!520 = !DILocalVariable(name: "narrow_mask", scope: !508, file: !1, line: 621, type: !7)
!521 = !DILocalVariable(name: "mask", scope: !508, file: !1, line: 622, type: !7)
!522 = !DILocalVariable(name: "shifted", scope: !508, file: !1, line: 623, type: !7)
!523 = !DILocation(line: 610, column: 5, scope: !508)
!524 = !DILocation(line: 610, scope: !508)
!525 = !DILocation(line: 611, column: 5, scope: !508)
!526 = !DILocation(line: 611, scope: !508)
!527 = !DILocation(line: 612, column: 5, scope: !508)
!528 = !DILocation(line: 612, scope: !508)
!529 = !DILocation(line: 613, column: 5, scope: !508)
!530 = !DILocation(line: 613, scope: !508)
!531 = !DILocation(line: 614, column: 5, scope: !508)
!532 = !DILocation(line: 614, scope: !508)
!533 = !DILocation(line: 615, column: 5, scope: !508)
!534 = !DILocation(line: 615, scope: !508)
!535 = !DILocation(line: 617, column: 5, scope: !508)
!536 = !DILocation(line: 617, scope: !508)
!537 = !DILocation(line: 618, column: 5, scope: !508)
!538 = !DILocation(line: 618, scope: !508)
!539 = !DILocation(line: 619, column: 5, scope: !508)
!540 = !DILocation(line: 619, scope: !508)
!541 = !DILocation(line: 620, column: 5, scope: !508)
!542 = !DILocation(line: 620, scope: !508)
!543 = !DILocation(line: 621, column: 5, scope: !508)
!544 = !DILocation(line: 621, scope: !508)
!545 = !DILocation(line: 622, column: 5, scope: !508)
!546 = !DILocation(line: 622, scope: !508)
!547 = !DILocation(line: 623, column: 5, scope: !508)
!548 = !DILocation(line: 623, scope: !508)
!549 = !DILocation(line: 624, column: 5, scope: !508)
