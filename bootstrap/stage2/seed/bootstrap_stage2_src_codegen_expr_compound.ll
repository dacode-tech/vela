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
@.vstr.33 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"incl.end\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.36 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"slc.i64\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"chr\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"chr\00" }>
@.vstr.41 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"List.__index\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"idx\00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.44 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"slc.i64\00" }>
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"slc\00" }>
@.vstr.47 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.48 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ptr\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.50 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_string_from_ptr_len\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"strlit\00" }>
@.vstr.52 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"unknown struct in literal or zero fields\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"struct\00" }>
@.vstr.54 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"field\00" }>
@.vstr.55 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"struct.i64\00" }>
@.vstr.56 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"List.with_capacity\00" }>
@.vstr.57 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"array\00" }>
@.vstr.58 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"List.push\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"arr.push\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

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

declare i64 @typed_result_to_i64(i64, i64, ptr, i64, i64)

declare i64 @i64_to_typed_arg(i64, i64, ptr, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare ptr @digit_str(i64)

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
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !24
  %fget5 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr4), !dbg !24
  %call6 = call i64 @LLVMConstInt(i64 %fget5, i64 0, i64 0), !dbg !24
  ret i64 %call6, !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !25
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !25
  %fget9 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr8), !dbg !25
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !25
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !25
  %fget12 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr11), !dbg !25
  %call13 = call i64 @LLVMBuildTrunc(i64 %fget9, i64 %call, i64 %fget12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %cond_val = alloca i64, align 8, !dbg !25
  store i64 %call13, ptr %cond_val, align 8, !dbg !25
    #dbg_declare(ptr %cond_val, !8, !DIExpression(), !26)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !27
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !27
  %fget16 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr15), !dbg !27
  %fn_val = alloca i64, align 8, !dbg !27
  store i64 %fget16, ptr %fn_val, align 8, !dbg !27
    #dbg_declare(ptr %fn_val, !9, !DIExpression(), !28)
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !29
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !29
  %fget19 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr18), !dbg !29
  %call20 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget19, i64 %fget16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !29
  %then_bb = alloca i64, align 8, !dbg !29
  store i64 %call20, ptr %then_bb, align 8, !dbg !29
    #dbg_declare(ptr %then_bb, !10, !DIExpression(), !30)
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !31
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !31
  %fget23 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr22), !dbg !31
  %call24 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget23, i64 %fget16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !31
  %else_bb = alloca i64, align 8, !dbg !31
  store i64 %call24, ptr %else_bb, align 8, !dbg !31
    #dbg_declare(ptr %else_bb, !11, !DIExpression(), !32)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !33
  %fget27 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr26), !dbg !33
  %call28 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget27, i64 %fget16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !33
  %merge_bb = alloca i64, align 8, !dbg !33
  store i64 %call28, ptr %merge_bb, align 8, !dbg !33
    #dbg_declare(ptr %merge_bb, !12, !DIExpression(), !34)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !33
  %fget31 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr30), !dbg !33
  %call32 = call i64 @LLVMBuildCondBr(i64 %fget31, i64 %call13, i64 %call20, i64 %call24), !dbg !33
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !33
  %fget35 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr34), !dbg !33
  call void @LLVMPositionBuilderAtEnd(i64 %fget35, i64 %call20), !dbg !33
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !33
  %call37 = call i64 @CodegenCtx.push_scope(i64 %ctx36), !dbg !33
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !35
  %e39 = load i64, ptr %e, align 8, !dbg !35
  %xm.ptr40 = inttoptr i64 %e39 to ptr, !dbg !35
  %fget41 = call i64 @IfExpr.__field_get_then_block(ptr %xm.ptr40), !dbg !35
  %call42 = call i64 @codegen_block(i64 %ctx38, i64 %fget41), !dbg !35
  %then_val = alloca i64, align 8, !dbg !35
  store i64 %call42, ptr %then_val, align 8, !dbg !35
    #dbg_declare(ptr %then_val, !13, !DIExpression(), !36)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !35
  %call44 = call i64 @CodegenCtx.pop_scope(i64 %ctx43), !dbg !35
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !37
  %xm.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !37
  %fget47 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr46), !dbg !37
  %call48 = call i64 @LLVMGetInsertBlock(i64 %fget47), !dbg !37
  %then_exit_bb = alloca i64, align 8, !dbg !37
  store i64 %call48, ptr %then_exit_bb, align 8, !dbg !37
    #dbg_declare(ptr %then_exit_bb, !14, !DIExpression(), !38)
  %call49 = call i64 @LLVMGetBasicBlockTerminator(i64 %call48), !dbg !39
  %ne = icmp ne i64 %call49, 0, !dbg !39
  %ne.i64 = zext i1 %ne to i64, !dbg !39
  %then_has_term = alloca i64, align 8, !dbg !39
  store i64 %ne.i64, ptr %then_has_term, align 8, !dbg !39
    #dbg_declare(ptr %then_has_term, !15, !DIExpression(), !40)
  %not.cmp = icmp eq i64 %ne.i64, 0, !dbg !39
  %not = zext i1 %not.cmp to i64, !dbg !39
  %cond50 = trunc i64 %not to i1, !dbg !39
  br i1 %cond50, label %then51, label %else52, !dbg !39

then51:                                           ; preds = %merge
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !39
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !39
  %fget56 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr55), !dbg !39
  %call57 = call i64 @LLVMBuildBr(i64 %fget56, i64 %call28), !dbg !39
  br label %merge53, !dbg !39

else52:                                           ; preds = %merge
  br label %merge53, !dbg !39

merge53:                                          ; preds = %else52, %then51
  %ifval = phi i64 [ %call57, %then51 ], [ 0, %else52 ], !dbg !39
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !39
  %xm.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !39
  %fget60 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr59), !dbg !39
  call void @LLVMPositionBuilderAtEnd(i64 %fget60, i64 %call24), !dbg !39
  %else_val = alloca i64, align 8, !dbg !41
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !41
  %xm.ptr62 = inttoptr i64 %ctx61 to ptr, !dbg !41
  %fget63 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr62), !dbg !41
  %call64 = call i64 @LLVMConstInt(i64 %fget63, i64 0, i64 0), !dbg !41
  store i64 %call64, ptr %else_val, align 8, !dbg !41
    #dbg_declare(ptr %else_val, !16, !DIExpression(), !42)
  %e65 = load i64, ptr %e, align 8, !dbg !41
  %xm.ptr66 = inttoptr i64 %e65 to ptr, !dbg !41
  %fget67 = call i64 @IfExpr.__field_get_else_branch(ptr %xm.ptr66), !dbg !41
  %match.res = alloca i64, align 8, !dbg !41
  store i64 0, ptr %match.res, align 8, !dbg !41
  %tag = and i64 %fget67, 255, !dbg !41
  %tag.val = call i64 @Option.Some(), !dbg !41
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !41
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !41

match.end:                                        ; preds = %match.arm70, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !43
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !44
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !44
  %fget75 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr74), !dbg !44
  %call76 = call i64 @LLVMGetInsertBlock(i64 %fget75), !dbg !44
  %else_exit_bb = alloca i64, align 8, !dbg !44
  store i64 %call76, ptr %else_exit_bb, align 8, !dbg !44
    #dbg_declare(ptr %else_exit_bb, !17, !DIExpression(), !45)
  %call77 = call i64 @LLVMGetBasicBlockTerminator(i64 %call76), !dbg !46
  %ne78 = icmp ne i64 %call77, 0, !dbg !46
  %ne.i6479 = zext i1 %ne78 to i64, !dbg !46
  %else_has_term = alloca i64, align 8, !dbg !46
  store i64 %ne.i6479, ptr %else_has_term, align 8, !dbg !46
    #dbg_declare(ptr %else_has_term, !18, !DIExpression(), !47)
  %not.cmp80 = icmp eq i64 %ne.i6479, 0, !dbg !46
  %not81 = zext i1 %not.cmp80 to i64, !dbg !46
  %cond82 = trunc i64 %not81 to i1, !dbg !46
  br i1 %cond82, label %then83, label %else84, !dbg !46

match.arm:                                        ; preds = %merge53
  %payload = ashr i64 %fget67, 8, !dbg !41
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !43
  %call69 = call i64 @codegen_expr(i64 %ctx68, i64 %payload), !dbg !43
  store i64 %call69, ptr %else_val, align 8, !dbg !43
  store i64 %call69, ptr %match.res, align 8, !dbg !43
  br label %match.end, !dbg !43

match.next:                                       ; preds = %merge53
  %tag.val71 = call i64 @Option.None(), !dbg !43
  %match.cmp72 = icmp eq i64 %tag, %tag.val71, !dbg !43
  br i1 %match.cmp72, label %match.arm70, label %match.end, !dbg !43

match.arm70:                                      ; preds = %match.next
  br label %match.end, !dbg !43

then83:                                           ; preds = %match.end
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !46
  %fget88 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr87), !dbg !46
  %call89 = call i64 @LLVMBuildBr(i64 %fget88, i64 %call28), !dbg !46
  br label %merge85, !dbg !46

else84:                                           ; preds = %match.end
  br label %merge85, !dbg !46

merge85:                                          ; preds = %else84, %then83
  %ifval90 = phi i64 [ %call89, %then83 ], [ 0, %else84 ], !dbg !46
  %and.l = trunc i64 %ne.i64 to i1, !dbg !46
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !46

and.rhs:                                          ; preds = %merge85
  %and.r = trunc i64 %ne.i6479 to i1, !dbg !46
  br label %and.merge, !dbg !46

and.merge:                                        ; preds = %and.rhs, %merge85
  %and = phi i64 [ 0, %merge85 ], [ %ne.i6479, %and.rhs ], !dbg !46
  %cond91 = trunc i64 %and to i1, !dbg !46
  br i1 %cond91, label %then92, label %else93, !dbg !46

then92:                                           ; preds = %and.merge
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !46
  %xm.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !46
  %fget97 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr96), !dbg !46
  call void @LLVMPositionBuilderAtEnd(i64 %fget97, i64 %call28), !dbg !46
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !48
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !48
  %fget100 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr99), !dbg !48
  %call101 = call i64 @LLVMConstInt(i64 %fget100, i64 0, i64 0), !dbg !48
  ret i64 %call101, !dbg !48

else93:                                           ; preds = %and.merge
  br label %merge94, !dbg !48

merge94:                                          ; preds = %else93
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !48
  %xm.ptr103 = inttoptr i64 %ctx102 to ptr, !dbg !48
  %fget104 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr103), !dbg !48
  call void @LLVMPositionBuilderAtEnd(i64 %fget104, i64 %call28), !dbg !48
  %not.cmp105 = icmp eq i64 %ne.i64, 0, !dbg !48
  %not106 = zext i1 %not.cmp105 to i64, !dbg !48
  %and.l107 = trunc i64 %not106 to i1, !dbg !48
  br i1 %and.l107, label %and.rhs108, label %and.merge109, !dbg !48

and.rhs108:                                       ; preds = %merge94
  %not.cmp110 = icmp eq i64 %ne.i6479, 0, !dbg !48
  %not111 = zext i1 %not.cmp110 to i64, !dbg !48
  %and.r112 = trunc i64 %not111 to i1, !dbg !48
  br label %and.merge109, !dbg !48

and.merge109:                                     ; preds = %and.rhs108, %merge94
  %and113 = phi i64 [ 0, %merge94 ], [ %not111, %and.rhs108 ], !dbg !48
  %cond114 = trunc i64 %and113 to i1, !dbg !48
  br i1 %cond114, label %then115, label %else116, !dbg !48

then115:                                          ; preds = %and.merge109
  %phi_then = alloca i64, align 8, !dbg !49
  store i64 %call42, ptr %phi_then, align 8, !dbg !49
    #dbg_declare(ptr %phi_then, !19, !DIExpression(), !50)
  %phi_then118 = load i64, ptr %phi_then, align 8, !dbg !49
  %eq119 = icmp eq i64 %phi_then118, 0, !dbg !49
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !49
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !49
  br i1 %cond121, label %then122, label %else123, !dbg !49

else116:                                          ; preds = %and.merge109
  br label %merge117, !dbg !51

merge117:                                         ; preds = %else116
  %cond152 = trunc i64 %ne.i64 to i1, !dbg !51
  br i1 %cond152, label %then153, label %else154, !dbg !51

then122:                                          ; preds = %then115
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !52
  %xm.ptr126 = inttoptr i64 %ctx125 to ptr, !dbg !52
  %fget127 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr126), !dbg !52
  %call128 = call i64 @LLVMConstInt(i64 %fget127, i64 0, i64 0), !dbg !52
  store i64 %call128, ptr %phi_then, align 8, !dbg !52
  br label %merge124, !dbg !52

else123:                                          ; preds = %then115
  br label %merge124, !dbg !52

merge124:                                         ; preds = %else123, %then122
  %ifval129 = phi i64 [ %call128, %then122 ], [ 0, %else123 ], !dbg !52
  %phi_else = alloca i64, align 8, !dbg !53
  %else_val130 = load i64, ptr %else_val, align 8, !dbg !53
  store i64 %else_val130, ptr %phi_else, align 8, !dbg !53
    #dbg_declare(ptr %phi_else, !20, !DIExpression(), !54)
  %phi_else131 = load i64, ptr %phi_else, align 8, !dbg !53
  %eq132 = icmp eq i64 %phi_else131, 0, !dbg !53
  %eq.i64133 = zext i1 %eq132 to i64, !dbg !53
  %cond134 = trunc i64 %eq.i64133 to i1, !dbg !53
  br i1 %cond134, label %then135, label %else136, !dbg !53

then135:                                          ; preds = %merge124
  %ctx138 = load i64, ptr %ctx, align 8, !dbg !55
  %xm.ptr139 = inttoptr i64 %ctx138 to ptr, !dbg !55
  %fget140 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr139), !dbg !55
  %call141 = call i64 @LLVMConstInt(i64 %fget140, i64 0, i64 0), !dbg !55
  store i64 %call141, ptr %phi_else, align 8, !dbg !55
  br label %merge137, !dbg !55

else136:                                          ; preds = %merge124
  br label %merge137, !dbg !55

merge137:                                         ; preds = %else136, %then135
  %ifval142 = phi i64 [ %call141, %then135 ], [ 0, %else136 ], !dbg !55
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !56
  %xm.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !56
  %fget145 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr144), !dbg !56
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !56
  %xm.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !56
  %fget148 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr147), !dbg !56
  %call149 = call i64 @LLVMBuildPhi(i64 %fget145, i64 %fget148, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !56
  %phi = alloca i64, align 8, !dbg !56
  store i64 %call149, ptr %phi, align 8, !dbg !56
    #dbg_declare(ptr %phi, !21, !DIExpression(), !57)
  %phi_then150 = load i64, ptr %phi_then, align 8, !dbg !56
  %phi_else151 = load i64, ptr %phi_else, align 8, !dbg !56
  call void @vela_phi_add_incoming2(i64 %call149, i64 %phi_then150, i64 %call48, i64 %phi_else151, i64 %call76), !dbg !56
  ret i64 %call149, !dbg !51

then153:                                          ; preds = %merge117
  %else_val156 = load i64, ptr %else_val, align 8, !dbg !58
  ret i64 %else_val156, !dbg !58

else154:                                          ; preds = %merge117
  br label %merge155, !dbg !58

merge155:                                         ; preds = %else154
  ret i64 %call42, !dbg !59
}

declare i64 @codegen_expr(i64, i64)

declare i64 @IfExpr.__field_get_cond(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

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
  %r.i64 = ptrtoint ptr %call to i64, !dbg !73
  %ctor_name = alloca i64, align 8, !dbg !73
  store i64 %r.i64, ptr %ctor_name, align 8, !dbg !73
    #dbg_declare(ptr %ctor_name, !62, !DIExpression(), !74)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !75
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !75
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !75
  %a.ptr6 = inttoptr i64 %r.i64 to ptr, !dbg !75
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
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !84
  %fget34 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr33), !dbg !84
  %call35 = call i64 @LLVMBuildPtrToInt(i64 %fget31, i64 %call28, i64 %fget34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !84
  ret i64 %call35, !dbg !84

else21:                                           ; preds = %then
  br label %merge22, !dbg !84

merge22:                                          ; preds = %else21
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !85
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !85
  %fget38 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr37), !dbg !85
  %a.ptr39 = inttoptr i64 %r.i64 to ptr, !dbg !85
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
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !79
  %fget54 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr53), !dbg !79
  %call55 = call i64 @LLVMBuildPtrToInt(i64 %fget51, i64 %call47, i64 %fget54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !79
  ret i64 %call55, !dbg !79

then59:                                           ; preds = %merge
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !91
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !91
  %fget64 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr63), !dbg !91
  %call65 = call i64 @LLVMFunctionType(i64 %fget64, i64 0, i64 0, i64 0), !dbg !91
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
  %xm.ptr72 = inttoptr i64 %ctx71 to ptr, !dbg !94
  %fget73 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr72), !dbg !94
  %call74 = call i64 @LLVMFunctionType(i64 %fget73, i64 0, i64 0, i64 0), !dbg !94
  %fn_ty75 = alloca i64, align 8, !dbg !94
  store i64 %call74, ptr %fn_ty75, align 8, !dbg !94
    #dbg_declare(ptr %fn_ty75, !71, !DIExpression(), !95)
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !96
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !96
  %fget78 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr77), !dbg !96
  %a.ptr79 = inttoptr i64 %r.i64 to ptr, !dbg !96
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
  %r.i64 = ptrtoint ptr %call to i64, !dbg !107
  %getter = alloca i64, align 8, !dbg !107
  store i64 %r.i64, ptr %getter, align 8, !dbg !107
    #dbg_declare(ptr %getter, !101, !DIExpression(), !108)
  %getter_args = alloca i64, align 8, !dbg !109
  %call5 = call i64 @List.new(), !dbg !109
  store i64 %call5, ptr %getter_args, align 8, !dbg !109
    #dbg_declare(ptr %getter_args, !102, !DIExpression(), !110)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !111
  %call7 = call i64 @get_or_declare_fn(i64 %ctx6, i64 %r.i64, i64 1), !dbg !111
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
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !115
  %fget19 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr18), !dbg !115
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !115
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !115
  %fget22 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr21), !dbg !115
  %call23 = call i64 @vela_make_fn_type_i64(i64 %fget19, i64 %fget22, i64 1, i64 0), !dbg !115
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
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !118
  %fget34 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr33), !dbg !118
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !118
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !118
  %fget37 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr36), !dbg !118
  %call38 = call i64 @vela_make_fn_type_i64(i64 %fget34, i64 %fget37, i64 1, i64 0), !dbg !118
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

match.end:                                        ; preds = %match.arm181, %merge169
  %match.val = load i64, ptr %match.res, align 8, !dbg !162
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !163
  %e183 = load i64, ptr %e, align 8, !dbg !163
  %xm.ptr184 = inttoptr i64 %e183 to ptr, !dbg !163
  %fget185 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr184), !dbg !163
  %call186 = call i64 @infer_field_expr_type(i64 %ctx182, i64 %fget185), !dbg !163
  %inner_type = alloca i64, align 8, !dbg !163
  store i64 %call186, ptr %inner_type, align 8, !dbg !163
    #dbg_declare(ptr %inner_type, !143, !DIExpression(), !164)
  %e187 = load i64, ptr %e, align 8, !dbg !165
  %xm.ptr188 = inttoptr i64 %e187 to ptr, !dbg !165
  %fget189 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr188), !dbg !165
  %field_name = alloca i64, align 8, !dbg !165
  store i64 %fget189, ptr %field_name, align 8, !dbg !165
    #dbg_declare(ptr %field_name, !144, !DIExpression(), !166)
  %ctx190 = load i64, ptr %ctx, align 8, !dbg !167
  %e191 = load i64, ptr %e, align 8, !dbg !167
  %xm.ptr192 = inttoptr i64 %e191 to ptr, !dbg !167
  %fget193 = call i64 @FieldExpr.__field_get_x(ptr %xm.ptr192), !dbg !167
  %call194 = call i64 @codegen_expr(i64 %ctx190, i64 %fget193), !dbg !167
  %obj = alloca i64, align 8, !dbg !167
  store i64 %call194, ptr %obj, align 8, !dbg !167
    #dbg_declare(ptr %obj, !145, !DIExpression(), !168)
  %streq = call i64 @str_eq(i64 %call186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !167
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !167
  %strne = zext i1 %strne.cmp to i64, !dbg !167
  %cond195 = trunc i64 %strne to i1, !dbg !167
  br i1 %cond195, label %then196, label %else197, !dbg !167

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !120
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !120
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !120
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !169
  %id_name = alloca i64, align 8, !dbg !169
  store i64 %call, ptr %id_name, align 8, !dbg !169
    #dbg_declare(ptr %id_name, !123, !DIExpression(), !170)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !171
  %e3 = load i64, ptr %e, align 8, !dbg !171
  %xm.ptr4 = inttoptr i64 %e3 to ptr, !dbg !171
  %fget5 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr4), !dbg !171
  %call6 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx2, i64 %call, i64 %fget5), !dbg !171
  %tag7 = alloca i64, align 8, !dbg !171
  store i64 %call6, ptr %tag7, align 8, !dbg !171
    #dbg_declare(ptr %tag7, !124, !DIExpression(), !172)
  %ne = icmp ne i64 %call6, -1, !dbg !171
  %ne.i64 = zext i1 %ne to i64, !dbg !171
  %cond = trunc i64 %ne.i64 to i1, !dbg !171
  br i1 %cond, label %then, label %else, !dbg !171

match.next:                                       ; preds = %tag.done
  br label %match.arm181, !dbg !162

then:                                             ; preds = %match.arm
  %call8 = call i64 @abi_is_typed(), !dbg !171
  %ne9 = icmp ne i64 %call8, 0, !dbg !171
  %ne.i6410 = zext i1 %ne9 to i64, !dbg !171
  %and.l = trunc i64 %ne.i6410 to i1, !dbg !171
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !171

else:                                             ; preds = %match.arm
  br label %merge, !dbg !173

merge:                                            ; preds = %else
  %a.ptr47 = inttoptr i64 %call to ptr, !dbg !174
  %call48 = call i64 @byte_at(ptr %a.ptr47, i64 0), !dbg !174
  %first_byte = alloca i64, align 8, !dbg !174
  store i64 %call48, ptr %first_byte, align 8, !dbg !174
    #dbg_declare(ptr %first_byte, !130, !DIExpression(), !175)
  %ge = icmp sge i64 %call48, 65, !dbg !174
  %ge.i64 = zext i1 %ge to i64, !dbg !174
  %and.l49 = trunc i64 %ge.i64 to i1, !dbg !174
  br i1 %and.l49, label %and.rhs50, label %and.merge51, !dbg !174

and.rhs:                                          ; preds = %then
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !171
  %call12 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx11, i64 %call), !dbg !171
  %ne13 = icmp ne i64 %call12, 0, !dbg !171
  %ne.i6414 = zext i1 %ne13 to i64, !dbg !171
  %and.r = trunc i64 %ne.i6414 to i1, !dbg !171
  br label %and.merge, !dbg !171

and.merge:                                        ; preds = %and.rhs, %then
  %and = phi i64 [ 0, %then ], [ %ne.i6414, %and.rhs ], !dbg !171
  %cond15 = trunc i64 %and to i1, !dbg !171
  br i1 %cond15, label %then16, label %else17, !dbg !171

then16:                                           ; preds = %and.merge
  %e19 = load i64, ptr %e, align 8, !dbg !176
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !176
  %fget21 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr20), !dbg !176
  %a.ptr = inttoptr i64 %call to ptr, !dbg !176
  %a.ptr22 = inttoptr i64 %fget21 to ptr, !dbg !176
  %call23 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), ptr %a.ptr22), !dbg !176
  %r.i64 = ptrtoint ptr %call23 to i64, !dbg !176
  %ctor_name = alloca i64, align 8, !dbg !176
  store i64 %r.i64, ptr %ctor_name, align 8, !dbg !176
    #dbg_declare(ptr %ctor_name, !125, !DIExpression(), !177)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !178
  %call25 = call i64 @get_or_declare_fn(i64 %ctx24, i64 %r.i64, i64 0), !dbg !178
  %ctor_fn = alloca i64, align 8, !dbg !178
  store i64 %call25, ptr %ctor_fn, align 8, !dbg !178
    #dbg_declare(ptr %ctor_fn, !126, !DIExpression(), !179)
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !180
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !180
  %fget28 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr27), !dbg !180
  %call29 = call i64 @LLVMFunctionType(i64 %fget28, i64 0, i64 0, i64 0), !dbg !180
  %ctor_ty = alloca i64, align 8, !dbg !180
  store i64 %call29, ptr %ctor_ty, align 8, !dbg !180
    #dbg_declare(ptr %ctor_ty, !127, !DIExpression(), !181)
  %no_args = alloca i64, align 8, !dbg !182
  %call30 = call i64 @List.new(), !dbg !182
  store i64 %call30, ptr %no_args, align 8, !dbg !182
    #dbg_declare(ptr %no_args, !128, !DIExpression(), !183)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !184
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !184
  %fget33 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr32), !dbg !184
  %no_args34 = load i64, ptr %no_args, align 8, !dbg !184
  %call35 = call i64 @vela_build_call(i64 %fget33, i64 %call29, i64 %call25, i64 %no_args34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !184
  %ep = alloca i64, align 8, !dbg !184
  store i64 %call35, ptr %ep, align 8, !dbg !184
    #dbg_declare(ptr %ep, !129, !DIExpression(), !185)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !186
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !186
  %fget38 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr37), !dbg !186
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !186
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !186
  %fget41 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr40), !dbg !186
  %call42 = call i64 @LLVMBuildPtrToInt(i64 %fget38, i64 %call35, i64 %fget41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !186
  ret i64 %call42, !dbg !186

else17:                                           ; preds = %and.merge
  br label %merge18, !dbg !186

merge18:                                          ; preds = %else17
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !173
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !173
  %fget45 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr44), !dbg !173
  %call46 = call i64 @LLVMConstInt(i64 %fget45, i64 %call6, i64 0), !dbg !173
  ret i64 %call46, !dbg !173

and.rhs50:                                        ; preds = %merge
  %le = icmp sle i64 %call48, 90, !dbg !174
  %le.i64 = zext i1 %le to i64, !dbg !174
  %and.r52 = trunc i64 %le.i64 to i1, !dbg !174
  br label %and.merge51, !dbg !174

and.merge51:                                      ; preds = %and.rhs50, %merge
  %and53 = phi i64 [ 0, %merge ], [ %le.i64, %and.rhs50 ], !dbg !174
  %cond54 = trunc i64 %and53 to i1, !dbg !174
  br i1 %cond54, label %then55, label %else56, !dbg !174

then55:                                           ; preds = %and.merge51
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !174
  %call59 = call i64 @CodegenCtx.lookup_sym(i64 %ctx58, i64 %call), !dbg !174
  %eq = icmp eq i64 %call59, 0, !dbg !174
  %eq.i64 = zext i1 %eq to i64, !dbg !174
  %cond60 = trunc i64 %eq.i64 to i1, !dbg !174
  br i1 %cond60, label %then61, label %else62, !dbg !174

else56:                                           ; preds = %and.merge51
  br label %merge57, !dbg !187

merge57:                                          ; preds = %else56, %merge63
  %ifval = phi i64 [ 0, %merge63 ], [ 0, %else56 ], !dbg !187
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !188
  %call73 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx72, i64 %call), !dbg !188
  %sym_type = alloca i64, align 8, !dbg !188
  store i64 %call73, ptr %sym_type, align 8, !dbg !188
    #dbg_declare(ptr %sym_type, !132, !DIExpression(), !189)
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !190
  %call75 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx74, i64 %call73), !dbg !190
  %fcount = alloca i64, align 8, !dbg !190
  store i64 %call75, ptr %fcount, align 8, !dbg !190
    #dbg_declare(ptr %fcount, !133, !DIExpression(), !191)
  %gt = icmp sgt i64 %call75, 0, !dbg !190
  %gt.i64 = zext i1 %gt to i64, !dbg !190
  %cond76 = trunc i64 %gt.i64 to i1, !dbg !190
  br i1 %cond76, label %then77, label %else78, !dbg !190

then61:                                           ; preds = %then55
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !192
  %e65 = load i64, ptr %e, align 8, !dbg !192
  %xm.ptr66 = inttoptr i64 %e65 to ptr, !dbg !192
  %fget67 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr66), !dbg !192
  %a.ptr68 = inttoptr i64 %ctx64 to ptr, !dbg !192
  %a.ptr69 = inttoptr i64 %call to ptr, !dbg !192
  %a.ptr70 = inttoptr i64 %fget67 to ptr, !dbg !192
  %call71 = call i64 @resolve_cross_module_enum(ptr %a.ptr68, ptr %a.ptr69, ptr %a.ptr70), !dbg !192
  %xr = alloca i64, align 8, !dbg !192
  store i64 %call71, ptr %xr, align 8, !dbg !192
    #dbg_declare(ptr %xr, !131, !DIExpression(), !193)
  ret i64 %call71, !dbg !187

else62:                                           ; preds = %then55
  br label %merge63, !dbg !187

merge63:                                          ; preds = %else62
  br label %merge57, !dbg !187

then77:                                           ; preds = %merge57
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !194
  %e81 = load i64, ptr %e, align 8, !dbg !194
  %xm.ptr82 = inttoptr i64 %e81 to ptr, !dbg !194
  %fget83 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr82), !dbg !194
  %call84 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx80, i64 %call73, i64 %fget83), !dbg !194
  %fidx = alloca i64, align 8, !dbg !194
  store i64 %call84, ptr %fidx, align 8, !dbg !194
    #dbg_declare(ptr %fidx, !134, !DIExpression(), !195)
  %ne85 = icmp ne i64 %call84, -1, !dbg !194
  %ne.i6486 = zext i1 %ne85 to i64, !dbg !194
  %cond87 = trunc i64 %ne.i6486 to i1, !dbg !194
  br i1 %cond87, label %then88, label %else89, !dbg !194

else78:                                           ; preds = %merge57
  br label %merge79, !dbg !196

merge79:                                          ; preds = %else78, %merge90
  %ifval164 = phi i64 [ 0, %merge90 ], [ 0, %else78 ], !dbg !196
  %call165 = call i64 @__expr_str_eq(i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !196
  %not.cmp = icmp eq i64 %call165, 0, !dbg !196
  %not = zext i1 %not.cmp to i64, !dbg !196
  %cond166 = trunc i64 %not to i1, !dbg !196
  br i1 %cond166, label %then167, label %else168, !dbg !196

then88:                                           ; preds = %then77
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !197
  %call92 = call i64 @codegen_ident(i64 %ctx91, i64 %payload), !dbg !197
  %obj_val = alloca i64, align 8, !dbg !197
  store i64 %call92, ptr %obj_val, align 8, !dbg !197
    #dbg_declare(ptr %obj_val, !135, !DIExpression(), !198)
  %call93 = call i64 @abi_is_typed(), !dbg !197
  %ne94 = icmp ne i64 %call93, 0, !dbg !197
  %ne.i6495 = zext i1 %ne94 to i64, !dbg !197
  %cond96 = trunc i64 %ne.i6495 to i1, !dbg !197
  br i1 %cond96, label %then97, label %else98, !dbg !197

else89:                                           ; preds = %then77
  br label %merge90, !dbg !196

merge90:                                          ; preds = %else89
  br label %merge79, !dbg !196

then97:                                           ; preds = %then88
  %sty = alloca i64, align 8, !dbg !199
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !199
  %call101 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx100, i64 %call73), !dbg !199
  store i64 %call101, ptr %sty, align 8, !dbg !199
    #dbg_declare(ptr %sty, !136, !DIExpression(), !200)
  %sty102 = load i64, ptr %sty, align 8, !dbg !199
  %eq103 = icmp eq i64 %sty102, 0, !dbg !199
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !199
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !199
  br i1 %cond105, label %then106, label %else107, !dbg !199

else98:                                           ; preds = %then88
  br label %merge99, !dbg !201

merge99:                                          ; preds = %else98
  %ctx137 = load i64, ptr %ctx, align 8, !dbg !202
  %xm.ptr138 = inttoptr i64 %ctx137 to ptr, !dbg !202
  %fget139 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr138), !dbg !202
  %call140 = call i64 @vela_make_struct_type_i64(i64 %fget139, i64 %call75), !dbg !202
  %struct_ty = alloca i64, align 8, !dbg !202
  store i64 %call140, ptr %struct_ty, align 8, !dbg !202
    #dbg_declare(ptr %struct_ty, !139, !DIExpression(), !203)
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !204
  %xm.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !204
  %fget143 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr142), !dbg !204
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !204
  %xm.ptr145 = inttoptr i64 %ctx144 to ptr, !dbg !204
  %fget146 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr145), !dbg !204
  %call147 = call i64 @LLVMBuildIntToPtr(i64 %fget143, i64 %call92, i64 %fget146, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !204
  %ptr_val = alloca i64, align 8, !dbg !204
  store i64 %call147, ptr %ptr_val, align 8, !dbg !204
    #dbg_declare(ptr %ptr_val, !140, !DIExpression(), !205)
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !206
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !206
  %fget150 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr149), !dbg !206
  %call151 = call i64 @vela_build_struct_gep(i64 %fget150, i64 %call140, i64 %call147, i64 %call84, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !206
  %gep152 = alloca i64, align 8, !dbg !206
  store i64 %call151, ptr %gep152, align 8, !dbg !206
    #dbg_declare(ptr %gep152, !141, !DIExpression(), !207)
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !196
  %xm.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !196
  %fget155 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr154), !dbg !196
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !196
  %xm.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !196
  %fget158 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr157), !dbg !196
  %e159 = load i64, ptr %e, align 8, !dbg !196
  %xm.ptr160 = inttoptr i64 %e159 to ptr, !dbg !196
  %fget161 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr160), !dbg !196
  %a.ptr162 = inttoptr i64 %fget161 to ptr, !dbg !196
  %call163 = call i64 @LLVMBuildLoad2(i64 %fget155, i64 %fget158, i64 %call151, ptr %a.ptr162), !dbg !196
  ret i64 %call163, !dbg !196

then106:                                          ; preds = %then97
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !208
  %xm.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !208
  %fget111 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr110), !dbg !208
  %call112 = call i64 @vela_make_struct_type_i64(i64 %fget111, i64 %call75), !dbg !208
  store i64 %call112, ptr %sty, align 8, !dbg !208
  br label %merge108, !dbg !208

else107:                                          ; preds = %then97
  br label %merge108, !dbg !208

merge108:                                         ; preds = %else107, %then106
  %ifval113 = phi i64 [ %call112, %then106 ], [ 0, %else107 ], !dbg !208
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !209
  %fget116 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr115), !dbg !209
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !209
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !209
  %fget119 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr118), !dbg !209
  %call120 = call i64 @LLVMBuildIntToPtr(i64 %fget116, i64 %call92, i64 %fget119, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !209
  %obj_ptr = alloca i64, align 8, !dbg !209
  store i64 %call120, ptr %obj_ptr, align 8, !dbg !209
    #dbg_declare(ptr %obj_ptr, !137, !DIExpression(), !210)
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !211
  %xm.ptr122 = inttoptr i64 %ctx121 to ptr, !dbg !211
  %fget123 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr122), !dbg !211
  %sty124 = load i64, ptr %sty, align 8, !dbg !211
  %call125 = call i64 @vela_build_struct_gep(i64 %fget123, i64 %sty124, i64 %call120, i64 %call84, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !211
  %gep = alloca i64, align 8, !dbg !211
  store i64 %call125, ptr %gep, align 8, !dbg !211
    #dbg_declare(ptr %gep, !138, !DIExpression(), !212)
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !201
  %xm.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !201
  %fget128 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr127), !dbg !201
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !201
  %xm.ptr130 = inttoptr i64 %ctx129 to ptr, !dbg !201
  %fget131 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr130), !dbg !201
  %e132 = load i64, ptr %e, align 8, !dbg !201
  %xm.ptr133 = inttoptr i64 %e132 to ptr, !dbg !201
  %fget134 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr133), !dbg !201
  %a.ptr135 = inttoptr i64 %fget134 to ptr, !dbg !201
  %call136 = call i64 @LLVMBuildLoad2(i64 %fget128, i64 %fget131, i64 %call125, ptr %a.ptr135), !dbg !201
  ret i64 %call136, !dbg !201

then167:                                          ; preds = %merge79
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !213
  %call171 = call i64 @codegen_ident(i64 %ctx170, i64 %payload), !dbg !213
  %obj_val172 = alloca i64, align 8, !dbg !213
  store i64 %call171, ptr %obj_val172, align 8, !dbg !213
    #dbg_declare(ptr %obj_val172, !142, !DIExpression(), !214)
  %ctx173 = load i64, ptr %ctx, align 8, !dbg !162
  %e174 = load i64, ptr %e, align 8, !dbg !162
  %xm.ptr175 = inttoptr i64 %e174 to ptr, !dbg !162
  %fget176 = call i64 @FieldExpr.__field_get_field(ptr %xm.ptr175), !dbg !162
  %a.ptr177 = inttoptr i64 %ctx173 to ptr, !dbg !162
  %a.ptr178 = inttoptr i64 %call73 to ptr, !dbg !162
  %a.ptr179 = inttoptr i64 %fget176 to ptr, !dbg !162
  %call180 = call i64 @resolve_cross_module_getter(ptr %a.ptr177, ptr %a.ptr178, ptr %a.ptr179, i64 %call171), !dbg !162
  ret i64 %call180, !dbg !162

else168:                                          ; preds = %merge79
  br label %merge169, !dbg !162

merge169:                                         ; preds = %else168
  store i64 0, ptr %match.res, align 8, !dbg !162
  br label %match.end, !dbg !162

match.arm181:                                     ; preds = %match.next
  br label %match.end, !dbg !162

then196:                                          ; preds = %match.end
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !215
  %call200 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx199, i64 %call186), !dbg !215
  %fcount201 = alloca i64, align 8, !dbg !215
  store i64 %call200, ptr %fcount201, align 8, !dbg !215
    #dbg_declare(ptr %fcount201, !146, !DIExpression(), !216)
  %gt202 = icmp sgt i64 %call200, 0, !dbg !215
  %gt.i64203 = zext i1 %gt202 to i64, !dbg !215
  %cond204 = trunc i64 %gt.i64203 to i1, !dbg !215
  br i1 %cond204, label %then205, label %else206, !dbg !215

else197:                                          ; preds = %match.end
  br label %merge198, !dbg !217

merge198:                                         ; preds = %else197
  %si = alloca i64, align 8, !dbg !218
  %ctx293 = load i64, ptr %ctx, align 8, !dbg !218
  %xm.ptr294 = inttoptr i64 %ctx293 to ptr, !dbg !218
  %fget295 = call i64 @CodegenCtx.__field_get_struct_field_names(ptr %xm.ptr294), !dbg !218
  %call296 = call i64 @List.len(i64 %fget295), !dbg !218
  store i64 %call296, ptr %si, align 8, !dbg !218
    #dbg_declare(ptr %si, !154, !DIExpression(), !219)
  br label %while.cond, !dbg !220

then205:                                          ; preds = %then196
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !221
  %call209 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx208, i64 %call186, i64 %fget189), !dbg !221
  %fidx210 = alloca i64, align 8, !dbg !221
  store i64 %call209, ptr %fidx210, align 8, !dbg !221
    #dbg_declare(ptr %fidx210, !147, !DIExpression(), !222)
  %ne211 = icmp ne i64 %call209, -1, !dbg !221
  %ne.i64212 = zext i1 %ne211 to i64, !dbg !221
  %cond213 = trunc i64 %ne.i64212 to i1, !dbg !221
  br i1 %cond213, label %then214, label %else215, !dbg !221

else206:                                          ; preds = %then196
  br label %merge207, !dbg !223

merge207:                                         ; preds = %else206, %merge216
  %ifval287 = phi i64 [ 0, %merge216 ], [ 0, %else206 ], !dbg !223
  %ctx288 = load i64, ptr %ctx, align 8, !dbg !217
  %a.ptr289 = inttoptr i64 %ctx288 to ptr, !dbg !217
  %a.ptr290 = inttoptr i64 %call186 to ptr, !dbg !217
  %a.ptr291 = inttoptr i64 %fget189 to ptr, !dbg !217
  %call292 = call i64 @resolve_cross_module_getter(ptr %a.ptr289, ptr %a.ptr290, ptr %a.ptr291, i64 %call194), !dbg !217
  ret i64 %call292, !dbg !217

then214:                                          ; preds = %then205
  %call217 = call i64 @abi_is_typed(), !dbg !221
  %ne218 = icmp ne i64 %call217, 0, !dbg !221
  %ne.i64219 = zext i1 %ne218 to i64, !dbg !221
  %cond220 = trunc i64 %ne.i64219 to i1, !dbg !221
  br i1 %cond220, label %then221, label %else222, !dbg !221

else215:                                          ; preds = %then205
  br label %merge216, !dbg !223

merge216:                                         ; preds = %else215
  br label %merge207, !dbg !223

then221:                                          ; preds = %then214
  %sty224 = alloca i64, align 8, !dbg !224
  %ctx225 = load i64, ptr %ctx, align 8, !dbg !224
  %call226 = call i64 @CodegenCtx.lookup_struct_llvm_type(i64 %ctx225, i64 %call186), !dbg !224
  store i64 %call226, ptr %sty224, align 8, !dbg !224
    #dbg_declare(ptr %sty224, !148, !DIExpression(), !225)
  %sty227 = load i64, ptr %sty224, align 8, !dbg !224
  %eq228 = icmp eq i64 %sty227, 0, !dbg !224
  %eq.i64229 = zext i1 %eq228 to i64, !dbg !224
  %cond230 = trunc i64 %eq.i64229 to i1, !dbg !224
  br i1 %cond230, label %then231, label %else232, !dbg !224

else222:                                          ; preds = %then214
  br label %merge223, !dbg !226

merge223:                                         ; preds = %else222
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !227
  %xm.ptr262 = inttoptr i64 %ctx261 to ptr, !dbg !227
  %fget263 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr262), !dbg !227
  %call264 = call i64 @vela_make_struct_type_i64(i64 %fget263, i64 %call200), !dbg !227
  %struct_ty265 = alloca i64, align 8, !dbg !227
  store i64 %call264, ptr %struct_ty265, align 8, !dbg !227
    #dbg_declare(ptr %struct_ty265, !151, !DIExpression(), !228)
  %ctx266 = load i64, ptr %ctx, align 8, !dbg !229
  %xm.ptr267 = inttoptr i64 %ctx266 to ptr, !dbg !229
  %fget268 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr267), !dbg !229
  %ctx269 = load i64, ptr %ctx, align 8, !dbg !229
  %xm.ptr270 = inttoptr i64 %ctx269 to ptr, !dbg !229
  %fget271 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr270), !dbg !229
  %call272 = call i64 @LLVMBuildIntToPtr(i64 %fget268, i64 %call194, i64 %fget271, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !229
  %ptr_val273 = alloca i64, align 8, !dbg !229
  store i64 %call272, ptr %ptr_val273, align 8, !dbg !229
    #dbg_declare(ptr %ptr_val273, !152, !DIExpression(), !230)
  %ctx274 = load i64, ptr %ctx, align 8, !dbg !231
  %xm.ptr275 = inttoptr i64 %ctx274 to ptr, !dbg !231
  %fget276 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr275), !dbg !231
  %call277 = call i64 @vela_build_struct_gep(i64 %fget276, i64 %call264, i64 %call272, i64 %call209, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !231
  %gep278 = alloca i64, align 8, !dbg !231
  store i64 %call277, ptr %gep278, align 8, !dbg !231
    #dbg_declare(ptr %gep278, !153, !DIExpression(), !232)
  %ctx279 = load i64, ptr %ctx, align 8, !dbg !223
  %xm.ptr280 = inttoptr i64 %ctx279 to ptr, !dbg !223
  %fget281 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr280), !dbg !223
  %ctx282 = load i64, ptr %ctx, align 8, !dbg !223
  %xm.ptr283 = inttoptr i64 %ctx282 to ptr, !dbg !223
  %fget284 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr283), !dbg !223
  %a.ptr285 = inttoptr i64 %fget189 to ptr, !dbg !223
  %call286 = call i64 @LLVMBuildLoad2(i64 %fget281, i64 %fget284, i64 %call277, ptr %a.ptr285), !dbg !223
  ret i64 %call286, !dbg !223

then231:                                          ; preds = %then221
  %ctx234 = load i64, ptr %ctx, align 8, !dbg !233
  %xm.ptr235 = inttoptr i64 %ctx234 to ptr, !dbg !233
  %fget236 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr235), !dbg !233
  %call237 = call i64 @vela_make_struct_type_i64(i64 %fget236, i64 %call200), !dbg !233
  store i64 %call237, ptr %sty224, align 8, !dbg !233
  br label %merge233, !dbg !233

else232:                                          ; preds = %then221
  br label %merge233, !dbg !233

merge233:                                         ; preds = %else232, %then231
  %ifval238 = phi i64 [ %call237, %then231 ], [ 0, %else232 ], !dbg !233
  %ctx239 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr240 = inttoptr i64 %ctx239 to ptr, !dbg !234
  %fget241 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr240), !dbg !234
  %ctx242 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr243 = inttoptr i64 %ctx242 to ptr, !dbg !234
  %fget244 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr243), !dbg !234
  %call245 = call i64 @LLVMBuildIntToPtr(i64 %fget241, i64 %call194, i64 %fget244, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !234
  %obj_ptr246 = alloca i64, align 8, !dbg !234
  store i64 %call245, ptr %obj_ptr246, align 8, !dbg !234
    #dbg_declare(ptr %obj_ptr246, !149, !DIExpression(), !235)
  %ctx247 = load i64, ptr %ctx, align 8, !dbg !236
  %xm.ptr248 = inttoptr i64 %ctx247 to ptr, !dbg !236
  %fget249 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr248), !dbg !236
  %sty250 = load i64, ptr %sty224, align 8, !dbg !236
  %call251 = call i64 @vela_build_struct_gep(i64 %fget249, i64 %sty250, i64 %call245, i64 %call209, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !236
  %gep252 = alloca i64, align 8, !dbg !236
  store i64 %call251, ptr %gep252, align 8, !dbg !236
    #dbg_declare(ptr %gep252, !150, !DIExpression(), !237)
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr254 = inttoptr i64 %ctx253 to ptr, !dbg !226
  %fget255 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr254), !dbg !226
  %ctx256 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr257 = inttoptr i64 %ctx256 to ptr, !dbg !226
  %fget258 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr257), !dbg !226
  %a.ptr259 = inttoptr i64 %fget189 to ptr, !dbg !226
  %call260 = call i64 @LLVMBuildLoad2(i64 %fget255, i64 %fget258, i64 %call251, ptr %a.ptr259), !dbg !226
  ret i64 %call260, !dbg !226

while.cond:                                       ; preds = %merge310, %merge198
  %si297 = load i64, ptr %si, align 8, !dbg !220
  %gt298 = icmp sgt i64 %si297, 0, !dbg !220
  %gt.i64299 = zext i1 %gt298 to i64, !dbg !220
  %cond300 = trunc i64 %gt.i64299 to i1, !dbg !220
  br i1 %cond300, label %while.body, label %while.end, !dbg !220

while.body:                                       ; preds = %while.cond
  %si301 = load i64, ptr %si, align 8, !dbg !238
  %sub = sub i64 %si301, 1, !dbg !238
  store i64 %sub, ptr %si, align 8, !dbg !238
  %ctx302 = load i64, ptr %ctx, align 8, !dbg !238
  %xm.ptr303 = inttoptr i64 %ctx302 to ptr, !dbg !238
  %fget304 = call i64 @CodegenCtx.__field_get_struct_field_names(ptr %xm.ptr303), !dbg !238
  %si305 = load i64, ptr %si, align 8, !dbg !238
  %idx = call i64 @List.__index(i64 %fget304, i64 %si305), !dbg !238
  %call306 = call i64 @str_eq(i64 %idx, i64 %fget189), !dbg !238
  %cond307 = trunc i64 %call306 to i1, !dbg !238
  br i1 %cond307, label %then308, label %else309, !dbg !238

while.end:                                        ; preds = %while.cond
  ret i64 %call194, !dbg !239

then308:                                          ; preds = %while.body
  %ctx311 = load i64, ptr %ctx, align 8, !dbg !240
  %xm.ptr312 = inttoptr i64 %ctx311 to ptr, !dbg !240
  %fget313 = call i64 @CodegenCtx.__field_get_struct_type_names(ptr %xm.ptr312), !dbg !240
  %si314 = load i64, ptr %si, align 8, !dbg !240
  %idx315 = call i64 @List.__index(i64 %fget313, i64 %si314), !dbg !240
  %st = alloca i64, align 8, !dbg !240
  store i64 %idx315, ptr %st, align 8, !dbg !240
    #dbg_declare(ptr %st, !155, !DIExpression(), !241)
  %a.ptr316 = inttoptr i64 %idx315 to ptr, !dbg !242
  %a.ptr317 = inttoptr i64 %fget189 to ptr, !dbg !242
  %call318 = call ptr @vela_str_concat3(ptr %a.ptr316, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), ptr %a.ptr317), !dbg !242
  %r.i64319 = ptrtoint ptr %call318 to i64, !dbg !242
  %getter = alloca i64, align 8, !dbg !242
  store i64 %r.i64319, ptr %getter, align 8, !dbg !242
    #dbg_declare(ptr %getter, !156, !DIExpression(), !243)
  %ctx320 = load i64, ptr %ctx, align 8, !dbg !244
  %xm.ptr321 = inttoptr i64 %ctx320 to ptr, !dbg !244
  %fget322 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr321), !dbg !244
  %a.ptr323 = inttoptr i64 %r.i64319 to ptr, !dbg !244
  %call324 = call i64 @LLVMGetNamedFunction(i64 %fget322, ptr %a.ptr323), !dbg !244
  %gfn = alloca i64, align 8, !dbg !244
  store i64 %call324, ptr %gfn, align 8, !dbg !244
    #dbg_declare(ptr %gfn, !157, !DIExpression(), !245)
  %ne325 = icmp ne i64 %call324, 0, !dbg !244
  %ne.i64326 = zext i1 %ne325 to i64, !dbg !244
  %cond327 = trunc i64 %ne.i64326 to i1, !dbg !244
  br i1 %cond327, label %then328, label %else329, !dbg !244

else309:                                          ; preds = %while.body
  br label %merge310, !dbg !246

merge310:                                         ; preds = %else309, %merge330
  %ifval376 = phi i64 [ 0, %merge330 ], [ 0, %else309 ], !dbg !246
  br label %while.cond, !dbg !246

then328:                                          ; preds = %then308
  %gargs = alloca i64, align 8, !dbg !247
  %call331 = call i64 @List.new(), !dbg !247
  store i64 %call331, ptr %gargs, align 8, !dbg !247
    #dbg_declare(ptr %gargs, !158, !DIExpression(), !248)
  %call332 = call i64 @abi_is_typed(), !dbg !247
  %ne333 = icmp ne i64 %call332, 0, !dbg !247
  %ne.i64334 = zext i1 %ne333 to i64, !dbg !247
  %cond335 = trunc i64 %ne.i64334 to i1, !dbg !247
  br i1 %cond335, label %then336, label %else337, !dbg !247

else329:                                          ; preds = %then308
  br label %merge330, !dbg !246

merge330:                                         ; preds = %else329
  br label %merge310, !dbg !246

then336:                                          ; preds = %then328
  %ctx339 = load i64, ptr %ctx, align 8, !dbg !249
  %xm.ptr340 = inttoptr i64 %ctx339 to ptr, !dbg !249
  %fget341 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr340), !dbg !249
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !249
  %xm.ptr343 = inttoptr i64 %ctx342 to ptr, !dbg !249
  %fget344 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr343), !dbg !249
  %call345 = call i64 @LLVMBuildIntToPtr(i64 %fget341, i64 %call194, i64 %fget344, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !249
  %obj_ptr346 = alloca i64, align 8, !dbg !249
  store i64 %call345, ptr %obj_ptr346, align 8, !dbg !249
    #dbg_declare(ptr %obj_ptr346, !159, !DIExpression(), !250)
  %gargs347 = load i64, ptr %gargs, align 8, !dbg !249
  %call348 = call i64 @List.push(i64 %gargs347, i64 %call345), !dbg !249
  %ctx349 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr350 = inttoptr i64 %ctx349 to ptr, !dbg !251
  %fget351 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr350), !dbg !251
  %ctx352 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr353 = inttoptr i64 %ctx352 to ptr, !dbg !251
  %fget354 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr353), !dbg !251
  %call355 = call i64 @vela_make_fn_type_i64(i64 %fget351, i64 %fget354, i64 1, i64 0), !dbg !251
  %gfn_ty = alloca i64, align 8, !dbg !251
  store i64 %call355, ptr %gfn_ty, align 8, !dbg !251
    #dbg_declare(ptr %gfn_ty, !160, !DIExpression(), !252)
  %ctx356 = load i64, ptr %ctx, align 8, !dbg !253
  %xm.ptr357 = inttoptr i64 %ctx356 to ptr, !dbg !253
  %fget358 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr357), !dbg !253
  %gargs359 = load i64, ptr %gargs, align 8, !dbg !253
  %call360 = call i64 @vela_build_call(i64 %fget358, i64 %call355, i64 %call324, i64 %gargs359, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !253
  ret i64 %call360, !dbg !253

else337:                                          ; preds = %then328
  br label %merge338, !dbg !253

merge338:                                         ; preds = %else337
  %gargs361 = load i64, ptr %gargs, align 8, !dbg !253
  %call362 = call i64 @List.push(i64 %gargs361, i64 %call194), !dbg !253
  %ctx363 = load i64, ptr %ctx, align 8, !dbg !254
  %xm.ptr364 = inttoptr i64 %ctx363 to ptr, !dbg !254
  %fget365 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr364), !dbg !254
  %ctx366 = load i64, ptr %ctx, align 8, !dbg !254
  %xm.ptr367 = inttoptr i64 %ctx366 to ptr, !dbg !254
  %fget368 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr367), !dbg !254
  %call369 = call i64 @vela_make_fn_type_i64(i64 %fget365, i64 %fget368, i64 1, i64 0), !dbg !254
  %gfn_ty370 = alloca i64, align 8, !dbg !254
  store i64 %call369, ptr %gfn_ty370, align 8, !dbg !254
    #dbg_declare(ptr %gfn_ty370, !161, !DIExpression(), !255)
  %ctx371 = load i64, ptr %ctx, align 8, !dbg !246
  %xm.ptr372 = inttoptr i64 %ctx371 to ptr, !dbg !246
  %fget373 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr372), !dbg !246
  %gargs374 = load i64, ptr %gargs, align 8, !dbg !246
  %call375 = call i64 @vela_build_call(i64 %fget373, i64 %call369, i64 %call324, i64 %gargs374, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !246
  ret i64 %call375, !dbg !246
}

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @Expr.Ident()

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.lookup_sym(i64, i64)

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_count(i64, i64)

declare i64 @CodegenCtx.lookup_struct_field_index(i64, i64, i64)

declare i64 @codegen_ident(i64, i64)

declare i64 @CodegenCtx.lookup_struct_llvm_type(i64, i64)

declare i64 @__expr_str_eq(i64, i64)

declare i64 @infer_field_expr_type(i64, i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_struct_field_names(i64)

declare i64 @List.__index(i64, i64)

declare i64 @CodegenCtx.__field_get_struct_type_names(i64)

define i64 @codegen_index(ptr %0, ptr %1) !dbg !256 {
entry:
  %ctx = alloca ptr, align 8, !dbg !239
  store ptr %0, ptr %ctx, align 8, !dbg !239
  %e = alloca ptr, align 8, !dbg !239
  store ptr %1, ptr %e, align 8, !dbg !239
  %e1 = load i64, ptr %e, align 8, !dbg !239
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !239
  %fget = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr), !dbg !239
  %match.res = alloca i64, align 8, !dbg !239
  store i64 0, ptr %match.res, align 8, !dbg !239
  %is.null = icmp eq i64 %fget, 0, !dbg !239
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !239

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !239
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !239
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !239
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !239
  br label %tag.done, !dbg !239

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !239
  br label %tag.done, !dbg !239

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !239
  %ctor.ptr = call ptr @Expr.Range(), !dbg !239
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !239
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !239
  %ctag = zext i8 %ctag.i8 to i64, !dbg !239
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !239
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !239

match.end:                                        ; preds = %match.arm86
  %match.val = load i64, ptr %match.res, align 8, !dbg !278
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !279
  %e88 = load i64, ptr %e, align 8, !dbg !279
  %xm.ptr89 = inttoptr i64 %e88 to ptr, !dbg !279
  %fget90 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr89), !dbg !279
  %call91 = call i64 @codegen_expr(i64 %ctx87, i64 %fget90), !dbg !279
  %arr = alloca i64, align 8, !dbg !279
  store i64 %call91, ptr %arr, align 8, !dbg !279
    #dbg_declare(ptr %arr, !268, !DIExpression(), !280)
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !281
  %e93 = load i64, ptr %e, align 8, !dbg !281
  %xm.ptr94 = inttoptr i64 %e93 to ptr, !dbg !281
  %fget95 = call i64 @IndexExpr.__field_get_index(ptr %xm.ptr94), !dbg !281
  %call96 = call i64 @codegen_expr(i64 %ctx92, i64 %fget95), !dbg !281
  %idx = alloca i64, align 8, !dbg !281
  store i64 %call96, ptr %idx, align 8, !dbg !281
    #dbg_declare(ptr %idx, !269, !DIExpression(), !282)
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !281
  %e98 = load i64, ptr %e, align 8, !dbg !281
  %xm.ptr99 = inttoptr i64 %e98 to ptr, !dbg !281
  %fget100 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr99), !dbg !281
  %call101 = call i64 @expr_is_string(i64 %ctx97, i64 %fget100), !dbg !281
  %cond102 = trunc i64 %call101 to i1, !dbg !281
  br i1 %cond102, label %then103, label %else104, !dbg !281

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !239
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !239
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !239
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !283
  %e3 = load i64, ptr %e, align 8, !dbg !283
  %xm.ptr4 = inttoptr i64 %e3 to ptr, !dbg !283
  %fget5 = call i64 @IndexExpr.__field_get_x(ptr %xm.ptr4), !dbg !283
  %call = call i64 @codegen_expr(i64 %ctx2, i64 %fget5), !dbg !283
  %subject = alloca i64, align 8, !dbg !283
  store i64 %call, ptr %subject, align 8, !dbg !283
    #dbg_declare(ptr %subject, !258, !DIExpression(), !284)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !285
  %xm.ptr7 = inttoptr i64 %payload to ptr, !dbg !285
  %fget8 = call i64 @RangeExpr.__field_get_start(ptr %xm.ptr7), !dbg !285
  %call9 = call i64 @codegen_expr(i64 %ctx6, i64 %fget8), !dbg !285
  %start_val = alloca i64, align 8, !dbg !285
  store i64 %call9, ptr %start_val, align 8, !dbg !285
    #dbg_declare(ptr %start_val, !259, !DIExpression(), !286)
  %end_val = alloca i64, align 8, !dbg !287
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !287
  %xm.ptr11 = inttoptr i64 %payload to ptr, !dbg !287
  %fget12 = call i64 @RangeExpr.__field_get_end(ptr %xm.ptr11), !dbg !287
  %call13 = call i64 @codegen_expr(i64 %ctx10, i64 %fget12), !dbg !287
  store i64 %call13, ptr %end_val, align 8, !dbg !287
    #dbg_declare(ptr %end_val, !260, !DIExpression(), !288)
  %xm.ptr14 = inttoptr i64 %payload to ptr, !dbg !287
  %fget15 = call i64 @RangeExpr.__field_get_inclusive(ptr %xm.ptr14), !dbg !287
  %cond = trunc i64 %fget15 to i1, !dbg !287
  br i1 %cond, label %then, label %else, !dbg !287

match.next:                                       ; preds = %tag.done
  br label %match.arm86, !dbg !278

then:                                             ; preds = %match.arm
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !289
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !289
  %fget18 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr17), !dbg !289
  %call19 = call i64 @LLVMConstInt(i64 %fget18, i64 1, i64 0), !dbg !289
  %one = alloca i64, align 8, !dbg !289
  store i64 %call19, ptr %one, align 8, !dbg !289
    #dbg_declare(ptr %one, !261, !DIExpression(), !290)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !291
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !291
  %fget22 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr21), !dbg !291
  %end_val23 = load i64, ptr %end_val, align 8, !dbg !291
  %call24 = call i64 @LLVMBuildAdd(i64 %fget22, i64 %end_val23, i64 %call19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !291
  store i64 %call24, ptr %end_val, align 8, !dbg !291
  br label %merge, !dbg !291

else:                                             ; preds = %match.arm
  br label %merge, !dbg !291

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ 0, %else ], !dbg !291
  %sl_args = alloca i64, align 8, !dbg !292
  %call25 = call i64 @List.new(), !dbg !292
  store i64 %call25, ptr %sl_args, align 8, !dbg !292
    #dbg_declare(ptr %sl_args, !262, !DIExpression(), !293)
  %sl_args26 = load i64, ptr %sl_args, align 8, !dbg !292
  %call27 = call i64 @List.push(i64 %sl_args26, i64 %call), !dbg !292
  %sl_args28 = load i64, ptr %sl_args, align 8, !dbg !292
  %call29 = call i64 @List.push(i64 %sl_args28, i64 %call9), !dbg !292
  %sl_args30 = load i64, ptr %sl_args, align 8, !dbg !292
  %end_val31 = load i64, ptr %end_val, align 8, !dbg !292
  %call32 = call i64 @List.push(i64 %sl_args30, i64 %end_val31), !dbg !292
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !294
  %call34 = call i64 @get_or_declare_fn(i64 %ctx33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 3), !dbg !294
  %sl_fn = alloca i64, align 8, !dbg !294
  store i64 %call34, ptr %sl_fn, align 8, !dbg !294
    #dbg_declare(ptr %sl_fn, !263, !DIExpression(), !295)
  %call35 = call i64 @abi_is_typed(), !dbg !294
  %ne = icmp ne i64 %call35, 0, !dbg !294
  %ne.i64 = zext i1 %ne to i64, !dbg !294
  %cond36 = trunc i64 %ne.i64 to i1, !dbg !294
  br i1 %cond36, label %then37, label %else38, !dbg !294

then37:                                           ; preds = %merge
  %sl_ptypes = alloca i64, align 8, !dbg !296
  %call40 = call i64 @List.new(), !dbg !296
  store i64 %call40, ptr %sl_ptypes, align 8, !dbg !296
    #dbg_declare(ptr %sl_ptypes, !264, !DIExpression(), !297)
  %sl_ptypes41 = load i64, ptr %sl_ptypes, align 8, !dbg !296
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !296
  %xm.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !296
  %fget44 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr43), !dbg !296
  %call45 = call i64 @List.push(i64 %sl_ptypes41, i64 %fget44), !dbg !296
  %sl_ptypes46 = load i64, ptr %sl_ptypes, align 8, !dbg !296
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !296
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !296
  %fget49 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr48), !dbg !296
  %call50 = call i64 @List.push(i64 %sl_ptypes46, i64 %fget49), !dbg !296
  %sl_ptypes51 = load i64, ptr %sl_ptypes, align 8, !dbg !296
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !296
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !296
  %fget54 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr53), !dbg !296
  %call55 = call i64 @List.push(i64 %sl_ptypes51, i64 %fget54), !dbg !296
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !298
  %xm.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !298
  %fget58 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr57), !dbg !298
  %sl_ptypes59 = load i64, ptr %sl_ptypes, align 8, !dbg !298
  %call60 = call i64 @vela_make_fn_type_typed(i64 %fget58, i64 %sl_ptypes59, i64 0), !dbg !298
  %sl_ty = alloca i64, align 8, !dbg !298
  store i64 %call60, ptr %sl_ty, align 8, !dbg !298
    #dbg_declare(ptr %sl_ty, !265, !DIExpression(), !299)
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !300
  %xm.ptr62 = inttoptr i64 %ctx61 to ptr, !dbg !300
  %fget63 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr62), !dbg !300
  %sl_args64 = load i64, ptr %sl_args, align 8, !dbg !300
  %call65 = call i64 @vela_build_call(i64 %fget63, i64 %call60, i64 %call34, i64 %sl_args64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !300
  %sl_raw = alloca i64, align 8, !dbg !300
  store i64 %call65, ptr %sl_raw, align 8, !dbg !300
    #dbg_declare(ptr %sl_raw, !266, !DIExpression(), !301)
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !302
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !302
  %fget68 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr67), !dbg !302
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !302
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !302
  %fget71 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr70), !dbg !302
  %call72 = call i64 @LLVMBuildPtrToInt(i64 %fget68, i64 %call65, i64 %fget71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !302
  ret i64 %call72, !dbg !302

else38:                                           ; preds = %merge
  br label %merge39, !dbg !302

merge39:                                          ; preds = %else38
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !303
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !303
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr74), !dbg !303
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !303
  %xm.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !303
  %fget78 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr77), !dbg !303
  %call79 = call i64 @vela_make_fn_type_i64(i64 %fget75, i64 %fget78, i64 3, i64 0), !dbg !303
  %sl_ty80 = alloca i64, align 8, !dbg !303
  store i64 %call79, ptr %sl_ty80, align 8, !dbg !303
    #dbg_declare(ptr %sl_ty80, !267, !DIExpression(), !304)
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !278
  %xm.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !278
  %fget83 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr82), !dbg !278
  %sl_args84 = load i64, ptr %sl_args, align 8, !dbg !278
  %call85 = call i64 @vela_build_call(i64 %fget83, i64 %call79, i64 %call34, i64 %sl_args84, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !278
  ret i64 %call85, !dbg !278

match.arm86:                                      ; preds = %match.next
  br label %match.end, !dbg !278

then103:                                          ; preds = %match.end
  %ba_args = alloca i64, align 8, !dbg !305
  %call106 = call i64 @List.new(), !dbg !305
  store i64 %call106, ptr %ba_args, align 8, !dbg !305
    #dbg_declare(ptr %ba_args, !270, !DIExpression(), !306)
  %ba_args107 = load i64, ptr %ba_args, align 8, !dbg !305
  %call108 = call i64 @List.push(i64 %ba_args107, i64 %call91), !dbg !305
  %ba_args109 = load i64, ptr %ba_args, align 8, !dbg !305
  %call110 = call i64 @List.push(i64 %ba_args109, i64 %call96), !dbg !305
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !307
  %call112 = call i64 @get_or_declare_fn(i64 %ctx111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 2), !dbg !307
  %ba_fn = alloca i64, align 8, !dbg !307
  store i64 %call112, ptr %ba_fn, align 8, !dbg !307
    #dbg_declare(ptr %ba_fn, !271, !DIExpression(), !308)
  %call113 = call i64 @abi_is_typed(), !dbg !307
  %ne114 = icmp ne i64 %call113, 0, !dbg !307
  %ne.i64115 = zext i1 %ne114 to i64, !dbg !307
  %cond116 = trunc i64 %ne.i64115 to i1, !dbg !307
  br i1 %cond116, label %then117, label %else118, !dbg !307

else104:                                          ; preds = %match.end
  br label %merge105, !dbg !309

merge105:                                         ; preds = %else104
  %index_args = alloca i64, align 8, !dbg !310
  %call154 = call i64 @List.new(), !dbg !310
  store i64 %call154, ptr %index_args, align 8, !dbg !310
    #dbg_declare(ptr %index_args, !275, !DIExpression(), !311)
  %index_args155 = load i64, ptr %index_args, align 8, !dbg !310
  %call156 = call i64 @List.push(i64 %index_args155, i64 %call91), !dbg !310
  %index_args157 = load i64, ptr %index_args, align 8, !dbg !310
  %call158 = call i64 @List.push(i64 %index_args157, i64 %call96), !dbg !310
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !312
  %call160 = call i64 @get_or_declare_fn(i64 %ctx159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 2), !dbg !312
  %fn_ref = alloca i64, align 8, !dbg !312
  store i64 %call160, ptr %fn_ref, align 8, !dbg !312
    #dbg_declare(ptr %fn_ref, !276, !DIExpression(), !313)
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !314
  %xm.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !314
  %fget163 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr162), !dbg !314
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !314
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !314
  %fget166 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr165), !dbg !314
  %call167 = call i64 @vela_make_fn_type_i64(i64 %fget163, i64 %fget166, i64 2, i64 0), !dbg !314
  %fn_ty = alloca i64, align 8, !dbg !314
  store i64 %call167, ptr %fn_ty, align 8, !dbg !314
    #dbg_declare(ptr %fn_ty, !277, !DIExpression(), !315)
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !316
  %fget170 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr169), !dbg !316
  %index_args171 = load i64, ptr %index_args, align 8, !dbg !316
  %call172 = call i64 @vela_build_call(i64 %fget170, i64 %call167, i64 %call160, i64 %index_args171, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !316
  ret i64 %call172, !dbg !316

then117:                                          ; preds = %then103
  %ba_ptypes = alloca i64, align 8, !dbg !317
  %call120 = call i64 @List.new(), !dbg !317
  store i64 %call120, ptr %ba_ptypes, align 8, !dbg !317
    #dbg_declare(ptr %ba_ptypes, !272, !DIExpression(), !318)
  %ba_ptypes121 = load i64, ptr %ba_ptypes, align 8, !dbg !317
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !317
  %xm.ptr123 = inttoptr i64 %ctx122 to ptr, !dbg !317
  %fget124 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr123), !dbg !317
  %call125 = call i64 @List.push(i64 %ba_ptypes121, i64 %fget124), !dbg !317
  %ba_ptypes126 = load i64, ptr %ba_ptypes, align 8, !dbg !317
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !317
  %xm.ptr128 = inttoptr i64 %ctx127 to ptr, !dbg !317
  %fget129 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr128), !dbg !317
  %call130 = call i64 @List.push(i64 %ba_ptypes126, i64 %fget129), !dbg !317
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !319
  %xm.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !319
  %fget133 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr132), !dbg !319
  %ba_ptypes134 = load i64, ptr %ba_ptypes, align 8, !dbg !319
  %call135 = call i64 @vela_make_fn_type_typed(i64 %fget133, i64 %ba_ptypes134, i64 0), !dbg !319
  %ba_ty = alloca i64, align 8, !dbg !319
  store i64 %call135, ptr %ba_ty, align 8, !dbg !319
    #dbg_declare(ptr %ba_ty, !273, !DIExpression(), !320)
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !321
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !321
  %fget138 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr137), !dbg !321
  %ba_args139 = load i64, ptr %ba_args, align 8, !dbg !321
  %call140 = call i64 @vela_build_call(i64 %fget138, i64 %call135, i64 %call112, i64 %ba_args139, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !321
  ret i64 %call140, !dbg !321

else118:                                          ; preds = %then103
  br label %merge119, !dbg !321

merge119:                                         ; preds = %else118
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !322
  %fget143 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr142), !dbg !322
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr145 = inttoptr i64 %ctx144 to ptr, !dbg !322
  %fget146 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr145), !dbg !322
  %call147 = call i64 @vela_make_fn_type_i64(i64 %fget143, i64 %fget146, i64 2, i64 0), !dbg !322
  %ba_ty148 = alloca i64, align 8, !dbg !322
  store i64 %call147, ptr %ba_ty148, align 8, !dbg !322
    #dbg_declare(ptr %ba_ty148, !274, !DIExpression(), !323)
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !309
  %xm.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !309
  %fget151 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr150), !dbg !309
  %ba_args152 = load i64, ptr %ba_args, align 8, !dbg !309
  %call153 = call i64 @vela_build_call(i64 %fget151, i64 %call147, i64 %call112, i64 %ba_args152, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !309
  ret i64 %call153, !dbg !309
}

declare i64 @IndexExpr.__field_get_index(i64)

declare i64 @Expr.Range()

declare i64 @IndexExpr.__field_get_x(i64)

declare i64 @RangeExpr.__field_get_start(i64)

declare i64 @RangeExpr.__field_get_end(i64)

declare i64 @RangeExpr.__field_get_inclusive(i64)

declare i64 @expr_is_string(i64, i64)

define i64 @codegen_slice(ptr %0, ptr %1) !dbg !324 {
entry:
  %ctx = alloca ptr, align 8, !dbg !316
  store ptr %0, ptr %ctx, align 8, !dbg !316
  %e = alloca ptr, align 8, !dbg !316
  store ptr %1, ptr %e, align 8, !dbg !316
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !335
  %e2 = load i64, ptr %e, align 8, !dbg !335
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !335
  %fget = call i64 @SliceExpr.__field_get_x(ptr %xm.ptr), !dbg !335
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !335
  %subject = alloca i64, align 8, !dbg !335
  store i64 %call, ptr %subject, align 8, !dbg !335
    #dbg_declare(ptr %subject, !326, !DIExpression(), !336)
  %low = alloca i64, align 8, !dbg !337
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !337
  %fget5 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr4), !dbg !337
  %call6 = call i64 @LLVMConstInt(i64 %fget5, i64 0, i64 0), !dbg !337
  store i64 %call6, ptr %low, align 8, !dbg !337
    #dbg_declare(ptr %low, !327, !DIExpression(), !338)
  %e7 = load i64, ptr %e, align 8, !dbg !337
  %xm.ptr8 = inttoptr i64 %e7 to ptr, !dbg !337
  %fget9 = call i64 @SliceExpr.__field_get_low(ptr %xm.ptr8), !dbg !337
  %match.res = alloca i64, align 8, !dbg !337
  store i64 0, ptr %match.res, align 8, !dbg !337
  %tag = and i64 %fget9, 255, !dbg !337
  %tag.val = call i64 @Option.Some(), !dbg !337
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !337
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !337

match.end:                                        ; preds = %match.arm12, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !339
  %high = alloca i64, align 8, !dbg !340
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !340
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !340
  %fget17 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr16), !dbg !340
  %call18 = call i64 @LLVMConstInt(i64 %fget17, i64 0, i64 0), !dbg !340
  store i64 %call18, ptr %high, align 8, !dbg !340
    #dbg_declare(ptr %high, !328, !DIExpression(), !341)
  %e19 = load i64, ptr %e, align 8, !dbg !340
  %xm.ptr20 = inttoptr i64 %e19 to ptr, !dbg !340
  %fget21 = call i64 @SliceExpr.__field_get_high(ptr %xm.ptr20), !dbg !340
  %match.res22 = alloca i64, align 8, !dbg !340
  store i64 0, ptr %match.res22, align 8, !dbg !340
  %tag23 = and i64 %fget21, 255, !dbg !340
  %tag.val26 = call i64 @Option.Some(), !dbg !340
  %match.cmp27 = icmp eq i64 %tag23, %tag.val26, !dbg !340
  br i1 %match.cmp27, label %match.arm25, label %match.next28, !dbg !340

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %fget9, 8, !dbg !337
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !339
  %call11 = call i64 @codegen_expr(i64 %ctx10, i64 %payload), !dbg !339
  store i64 %call11, ptr %low, align 8, !dbg !339
  store i64 %call11, ptr %match.res, align 8, !dbg !339
  br label %match.end, !dbg !339

match.next:                                       ; preds = %entry
  %tag.val13 = call i64 @Option.None(), !dbg !339
  %match.cmp14 = icmp eq i64 %tag, %tag.val13, !dbg !339
  br i1 %match.cmp14, label %match.arm12, label %match.end, !dbg !339

match.arm12:                                      ; preds = %match.next
  br label %match.end, !dbg !339

match.end24:                                      ; preds = %match.arm32, %match.next28, %match.arm25
  %match.val35 = load i64, ptr %match.res22, align 8, !dbg !342
  %sl_args = alloca i64, align 8, !dbg !343
  %call36 = call i64 @List.new(), !dbg !343
  store i64 %call36, ptr %sl_args, align 8, !dbg !343
    #dbg_declare(ptr %sl_args, !329, !DIExpression(), !344)
  %sl_args37 = load i64, ptr %sl_args, align 8, !dbg !343
  %call38 = call i64 @List.push(i64 %sl_args37, i64 %call), !dbg !343
  %sl_args39 = load i64, ptr %sl_args, align 8, !dbg !343
  %low40 = load i64, ptr %low, align 8, !dbg !343
  %call41 = call i64 @List.push(i64 %sl_args39, i64 %low40), !dbg !343
  %sl_args42 = load i64, ptr %sl_args, align 8, !dbg !343
  %high43 = load i64, ptr %high, align 8, !dbg !343
  %call44 = call i64 @List.push(i64 %sl_args42, i64 %high43), !dbg !343
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !345
  %call46 = call i64 @get_or_declare_fn(i64 %ctx45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 3), !dbg !345
  %sl_fn = alloca i64, align 8, !dbg !345
  store i64 %call46, ptr %sl_fn, align 8, !dbg !345
    #dbg_declare(ptr %sl_fn, !330, !DIExpression(), !346)
  %call47 = call i64 @abi_is_typed(), !dbg !345
  %ne = icmp ne i64 %call47, 0, !dbg !345
  %ne.i64 = zext i1 %ne to i64, !dbg !345
  %cond = trunc i64 %ne.i64 to i1, !dbg !345
  br i1 %cond, label %then, label %else, !dbg !345

match.arm25:                                      ; preds = %match.end
  %payload29 = ashr i64 %fget21, 8, !dbg !340
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !342
  %call31 = call i64 @codegen_expr(i64 %ctx30, i64 %payload29), !dbg !342
  store i64 %call31, ptr %high, align 8, !dbg !342
  store i64 %call31, ptr %match.res22, align 8, !dbg !342
  br label %match.end24, !dbg !342

match.next28:                                     ; preds = %match.end
  %tag.val33 = call i64 @Option.None(), !dbg !342
  %match.cmp34 = icmp eq i64 %tag23, %tag.val33, !dbg !342
  br i1 %match.cmp34, label %match.arm32, label %match.end24, !dbg !342

match.arm32:                                      ; preds = %match.next28
  br label %match.end24, !dbg !342

then:                                             ; preds = %match.end24
  %sl_ptypes = alloca i64, align 8, !dbg !347
  %call48 = call i64 @List.new(), !dbg !347
  store i64 %call48, ptr %sl_ptypes, align 8, !dbg !347
    #dbg_declare(ptr %sl_ptypes, !331, !DIExpression(), !348)
  %sl_ptypes49 = load i64, ptr %sl_ptypes, align 8, !dbg !347
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !347
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !347
  %fget52 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr51), !dbg !347
  %call53 = call i64 @List.push(i64 %sl_ptypes49, i64 %fget52), !dbg !347
  %sl_ptypes54 = load i64, ptr %sl_ptypes, align 8, !dbg !347
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !347
  %xm.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !347
  %fget57 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr56), !dbg !347
  %call58 = call i64 @List.push(i64 %sl_ptypes54, i64 %fget57), !dbg !347
  %sl_ptypes59 = load i64, ptr %sl_ptypes, align 8, !dbg !347
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !347
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !347
  %fget62 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr61), !dbg !347
  %call63 = call i64 @List.push(i64 %sl_ptypes59, i64 %fget62), !dbg !347
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !349
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !349
  %fget66 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr65), !dbg !349
  %sl_ptypes67 = load i64, ptr %sl_ptypes, align 8, !dbg !349
  %call68 = call i64 @vela_make_fn_type_typed(i64 %fget66, i64 %sl_ptypes67, i64 0), !dbg !349
  %sl_ty = alloca i64, align 8, !dbg !349
  store i64 %call68, ptr %sl_ty, align 8, !dbg !349
    #dbg_declare(ptr %sl_ty, !332, !DIExpression(), !350)
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !351
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !351
  %fget71 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr70), !dbg !351
  %sl_args72 = load i64, ptr %sl_args, align 8, !dbg !351
  %call73 = call i64 @vela_build_call(i64 %fget71, i64 %call68, i64 %call46, i64 %sl_args72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %sl_raw = alloca i64, align 8, !dbg !351
  store i64 %call73, ptr %sl_raw, align 8, !dbg !351
    #dbg_declare(ptr %sl_raw, !333, !DIExpression(), !352)
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !353
  %fget76 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr75), !dbg !353
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr78 = inttoptr i64 %ctx77 to ptr, !dbg !353
  %fget79 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr78), !dbg !353
  %call80 = call i64 @LLVMBuildPtrToInt(i64 %fget76, i64 %call73, i64 %fget79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !353
  ret i64 %call80, !dbg !353

else:                                             ; preds = %match.end24
  br label %merge, !dbg !353

merge:                                            ; preds = %else
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !354
  %xm.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !354
  %fget83 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr82), !dbg !354
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !354
  %xm.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !354
  %fget86 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr85), !dbg !354
  %call87 = call i64 @vela_make_fn_type_i64(i64 %fget83, i64 %fget86, i64 3, i64 0), !dbg !354
  %sl_ty88 = alloca i64, align 8, !dbg !354
  store i64 %call87, ptr %sl_ty88, align 8, !dbg !354
    #dbg_declare(ptr %sl_ty88, !334, !DIExpression(), !355)
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !356
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !356
  %fget91 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr90), !dbg !356
  %sl_args92 = load i64, ptr %sl_args, align 8, !dbg !356
  %call93 = call i64 @vela_build_call(i64 %fget91, i64 %call87, i64 %call46, i64 %sl_args92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !356
  ret i64 %call93, !dbg !356
}

declare i64 @SliceExpr.__field_get_x(i64)

declare i64 @SliceExpr.__field_get_low(i64)

declare i64 @SliceExpr.__field_get_high(i64)

define i64 @codegen_struct_lit(ptr %0, ptr %1) !dbg !357 {
entry:
  %ctx = alloca ptr, align 8, !dbg !356
  store ptr %0, ptr %ctx, align 8, !dbg !356
  %e = alloca ptr, align 8, !dbg !356
  store ptr %1, ptr %e, align 8, !dbg !356
  %e1 = load i64, ptr %e, align 8, !dbg !387
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !387
  %fget = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr), !dbg !387
  %sname = alloca i64, align 8, !dbg !387
  store i64 %fget, ptr %sname, align 8, !dbg !387
    #dbg_declare(ptr %sname, !359, !DIExpression(), !388)
  %streq = call i64 @str_eq(i64 %fget, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !387
  %cond = trunc i64 %streq to i1, !dbg !387
  br i1 %cond, label %then, label %else, !dbg !387

then:                                             ; preds = %entry
  %e2 = load i64, ptr %e, align 8, !dbg !389
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !389
  %fget4 = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr3), !dbg !389
  %inits = alloca i64, align 8, !dbg !389
  store i64 %fget4, ptr %inits, align 8, !dbg !389
    #dbg_declare(ptr %inits, !360, !DIExpression(), !390)
  %call = call i64 @List.len(i64 %fget4), !dbg !391
  %init_count = alloca i64, align 8, !dbg !391
  store i64 %call, ptr %init_count, align 8, !dbg !391
    #dbg_declare(ptr %init_count, !361, !DIExpression(), !392)
  %ptr_val = alloca i64, align 8, !dbg !393
  store i64 0, ptr %ptr_val, align 8, !dbg !393
    #dbg_declare(ptr %ptr_val, !362, !DIExpression(), !394)
  %len_val = alloca i64, align 8, !dbg !395
  store i64 0, ptr %len_val, align 8, !dbg !395
    #dbg_declare(ptr %len_val, !363, !DIExpression(), !396)
  %si = alloca i64, align 8, !dbg !397
  store i64 0, ptr %si, align 8, !dbg !397
  br label %for.cond, !dbg !397

else:                                             ; preds = %entry
  br label %merge, !dbg !398

merge:                                            ; preds = %else
  %e42 = load i64, ptr %e, align 8, !dbg !399
  %xm.ptr43 = inttoptr i64 %e42 to ptr, !dbg !399
  %fget44 = call i64 @StructLitExpr.__field_get_type_name(ptr %xm.ptr43), !dbg !399
  %sname45 = alloca i64, align 8, !dbg !399
  store i64 %fget44, ptr %sname45, align 8, !dbg !399
    #dbg_declare(ptr %sname45, !371, !DIExpression(), !400)
  %field_count = alloca i64, align 8, !dbg !401
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !401
  %call47 = call i64 @CodegenCtx.lookup_struct_field_count(i64 %ctx46, i64 %fget44), !dbg !401
  store i64 %call47, ptr %field_count, align 8, !dbg !401
    #dbg_declare(ptr %field_count, !372, !DIExpression(), !402)
  %field_count48 = load i64, ptr %field_count, align 8, !dbg !401
  %eq = icmp eq i64 %field_count48, 0, !dbg !401
  %eq.i64 = zext i1 %eq to i64, !dbg !401
  %cond49 = trunc i64 %eq.i64 to i1, !dbg !401
  br i1 %cond49, label %then50, label %else51, !dbg !401

for.cond:                                         ; preds = %for.inc, %then
  %i = load i64, ptr %si, align 8, !dbg !397
  %cmp = icmp slt i64 %i, %call, !dbg !397
  br i1 %cmp, label %for.body, label %for.end, !dbg !397

for.body:                                         ; preds = %for.cond
  %si5 = load i64, ptr %si, align 8, !dbg !403
  %idx = call i64 @List.__index(i64 %fget4, i64 %si5), !dbg !403
  %init_s = alloca i64, align 8, !dbg !403
  store i64 %idx, ptr %init_s, align 8, !dbg !403
    #dbg_declare(ptr %init_s, !364, !DIExpression(), !404)
  %call6 = call i64 @FieldInit.__field_get_name(i64 %idx), !dbg !405
  %fname = alloca i64, align 8, !dbg !405
  store i64 %call6, ptr %fname, align 8, !dbg !405
    #dbg_declare(ptr %fname, !365, !DIExpression(), !406)
  %call7 = call i64 @FieldInit.__field_get_value(i64 %idx), !dbg !407
  %fval_expr = alloca i64, align 8, !dbg !407
  store i64 %call7, ptr %fval_expr, align 8, !dbg !407
    #dbg_declare(ptr %fval_expr, !366, !DIExpression(), !408)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !409
  %call9 = call i64 @codegen_expr(i64 %ctx8, i64 %call7), !dbg !409
  %fval = alloca i64, align 8, !dbg !409
  store i64 %call9, ptr %fval, align 8, !dbg !409
    #dbg_declare(ptr %fval, !367, !DIExpression(), !410)
  %streq10 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !409
  %cond11 = trunc i64 %streq10 to i1, !dbg !409
  br i1 %cond11, label %then12, label %else13, !dbg !409

for.inc:                                          ; preds = %merge19
  %i.cur = load i64, ptr %si, align 8, !dbg !411
  %i.next = add i64 %i.cur, 1, !dbg !411
  store i64 %i.next, ptr %si, align 8, !dbg !411
  br label %for.cond, !dbg !411

for.end:                                          ; preds = %for.cond
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !412
  %call22 = call i64 @get_or_declare_fn(i64 %ctx21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 2), !dbg !412
  %sfn = alloca i64, align 8, !dbg !412
  store i64 %call22, ptr %sfn, align 8, !dbg !412
    #dbg_declare(ptr %sfn, !368, !DIExpression(), !413)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !414
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !414
  %fget25 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr24), !dbg !414
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !414
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !414
  %fget28 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr27), !dbg !414
  %call29 = call i64 @vela_make_fn_type_i64(i64 %fget25, i64 %fget28, i64 2, i64 0), !dbg !414
  %sft = alloca i64, align 8, !dbg !414
  store i64 %call29, ptr %sft, align 8, !dbg !414
    #dbg_declare(ptr %sft, !369, !DIExpression(), !415)
  %sargs = alloca i64, align 8, !dbg !416
  %call30 = call i64 @List.new(), !dbg !416
  store i64 %call30, ptr %sargs, align 8, !dbg !416
    #dbg_declare(ptr %sargs, !370, !DIExpression(), !417)
  %sargs31 = load i64, ptr %sargs, align 8, !dbg !416
  %ptr_val32 = load i64, ptr %ptr_val, align 8, !dbg !416
  %call33 = call i64 @List.push(i64 %sargs31, i64 %ptr_val32), !dbg !416
  %sargs34 = load i64, ptr %sargs, align 8, !dbg !416
  %len_val35 = load i64, ptr %len_val, align 8, !dbg !416
  %call36 = call i64 @List.push(i64 %sargs34, i64 %len_val35), !dbg !416
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !398
  %xm.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !398
  %fget39 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr38), !dbg !398
  %sargs40 = load i64, ptr %sargs, align 8, !dbg !398
  %call41 = call i64 @vela_build_call(i64 %fget39, i64 %call29, i64 %call22, i64 %sargs40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !398
  ret i64 %call41, !dbg !398

then12:                                           ; preds = %for.body
  store i64 %call9, ptr %ptr_val, align 8, !dbg !418
  br label %merge14, !dbg !418

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !418

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %call9, %then12 ], [ 0, %else13 ], !dbg !418
  %streq15 = call i64 @str_eq(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !418
  %cond16 = trunc i64 %streq15 to i1, !dbg !418
  br i1 %cond16, label %then17, label %else18, !dbg !418

then17:                                           ; preds = %merge14
  store i64 %call9, ptr %len_val, align 8, !dbg !411
  br label %merge19, !dbg !411

else18:                                           ; preds = %merge14
  br label %merge19, !dbg !411

merge19:                                          ; preds = %else18, %then17
  %ifval20 = phi i64 [ %call9, %then17 ], [ 0, %else18 ], !dbg !411
  br label %for.inc, !dbg !411

then50:                                           ; preds = %merge
  %e53 = load i64, ptr %e, align 8, !dbg !419
  %xm.ptr54 = inttoptr i64 %e53 to ptr, !dbg !419
  %fget55 = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr54), !dbg !419
  %inits56 = alloca i64, align 8, !dbg !419
  store i64 %fget55, ptr %inits56, align 8, !dbg !419
    #dbg_declare(ptr %inits56, !373, !DIExpression(), !420)
  %call57 = call i64 @List.len(i64 %fget55), !dbg !421
  %init_count58 = alloca i64, align 8, !dbg !421
  store i64 %call57, ptr %init_count58, align 8, !dbg !421
    #dbg_declare(ptr %init_count58, !374, !DIExpression(), !422)
  %eq59 = icmp eq i64 %call57, 0, !dbg !421
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !421
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !421
  br i1 %cond61, label %then62, label %else63, !dbg !421

else51:                                           ; preds = %merge
  br label %merge52, !dbg !423

merge52:                                          ; preds = %else51, %for.end74
  %ifval87 = phi i64 [ %call57, %for.end74 ], [ 0, %else51 ], !dbg !423
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !424
  %xm.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !424
  %fget90 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr89), !dbg !424
  %field_count91 = load i64, ptr %field_count, align 8, !dbg !424
  %call92 = call i64 @vela_make_struct_type_i64(i64 %fget90, i64 %field_count91), !dbg !424
  %struct_ty = alloca i64, align 8, !dbg !424
  store i64 %call92, ptr %struct_ty, align 8, !dbg !424
    #dbg_declare(ptr %struct_ty, !377, !DIExpression(), !425)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !426
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !426
  %fget95 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr94), !dbg !426
  %call96 = call i64 @LLVMBuildMalloc(i64 %fget95, i64 %call92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !426
  %alloca = alloca i64, align 8, !dbg !426
  store i64 %call96, ptr %alloca, align 8, !dbg !426
    #dbg_declare(ptr %alloca, !378, !DIExpression(), !427)
  %e97 = load i64, ptr %e, align 8, !dbg !428
  %xm.ptr98 = inttoptr i64 %e97 to ptr, !dbg !428
  %fget99 = call i64 @StructLitExpr.__field_get_fields(ptr %xm.ptr98), !dbg !428
  %inits100 = alloca i64, align 8, !dbg !428
  store i64 %fget99, ptr %inits100, align 8, !dbg !428
    #dbg_declare(ptr %inits100, !379, !DIExpression(), !429)
  %call101 = call i64 @List.len(i64 %fget99), !dbg !430
  %init_count102 = alloca i64, align 8, !dbg !430
  store i64 %call101, ptr %init_count102, align 8, !dbg !430
    #dbg_declare(ptr %init_count102, !380, !DIExpression(), !431)
  %fi = alloca i64, align 8, !dbg !432
  store i64 0, ptr %fi, align 8, !dbg !432
  br label %for.cond103, !dbg !432

then62:                                           ; preds = %then50
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !421
  %call66 = call i64 @CodegenCtx.error(i64 %ctx65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !421
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !433
  %xm.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !433
  %fget69 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr68), !dbg !433
  %call70 = call i64 @LLVMConstInt(i64 %fget69, i64 0, i64 0), !dbg !433
  ret i64 %call70, !dbg !433

else63:                                           ; preds = %then50
  br label %merge64, !dbg !433

merge64:                                          ; preds = %else63
  %ri = alloca i64, align 8, !dbg !434
  store i64 0, ptr %ri, align 8, !dbg !434
  br label %for.cond71, !dbg !434

for.cond71:                                       ; preds = %for.inc73, %merge64
  %i75 = load i64, ptr %ri, align 8, !dbg !434
  %cmp76 = icmp slt i64 %i75, %call57, !dbg !434
  br i1 %cmp76, label %for.body72, label %for.end74, !dbg !434

for.body72:                                       ; preds = %for.cond71
  %ri77 = load i64, ptr %ri, align 8, !dbg !435
  %idx78 = call i64 @List.__index(i64 %fget55, i64 %ri77), !dbg !435
  %init_r = alloca i64, align 8, !dbg !435
  store i64 %idx78, ptr %init_r, align 8, !dbg !435
    #dbg_declare(ptr %init_r, !375, !DIExpression(), !436)
  %call79 = call i64 @FieldInit.__field_get_name(i64 %idx78), !dbg !437
  %rname = alloca i64, align 8, !dbg !437
  store i64 %call79, ptr %rname, align 8, !dbg !437
    #dbg_declare(ptr %rname, !376, !DIExpression(), !438)
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !437
  %ri81 = load i64, ptr %ri, align 8, !dbg !437
  %call82 = call i64 @CodegenCtx.register_struct_field(i64 %ctx80, i64 %fget44, i64 %call79, i64 %ri81), !dbg !437
  br label %for.inc73, !dbg !437

for.inc73:                                        ; preds = %for.body72
  %i.cur83 = load i64, ptr %ri, align 8, !dbg !437
  %i.next84 = add i64 %i.cur83, 1, !dbg !437
  store i64 %i.next84, ptr %ri, align 8, !dbg !437
  br label %for.cond71, !dbg !437

for.end74:                                        ; preds = %for.cond71
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !437
  %call86 = call i64 @CodegenCtx.register_struct_count(i64 %ctx85, i64 %fget44, i64 %call57), !dbg !437
  store i64 %call57, ptr %field_count, align 8, !dbg !423
  br label %merge52, !dbg !423

for.cond103:                                      ; preds = %for.inc105, %merge52
  %i107 = load i64, ptr %fi, align 8, !dbg !432
  %cmp108 = icmp slt i64 %i107, %call101, !dbg !432
  br i1 %cmp108, label %for.body104, label %for.end106, !dbg !432

for.body104:                                      ; preds = %for.cond103
  %fi109 = load i64, ptr %fi, align 8, !dbg !439
  %idx110 = call i64 @List.__index(i64 %fget99, i64 %fi109), !dbg !439
  %init_i = alloca i64, align 8, !dbg !439
  store i64 %idx110, ptr %init_i, align 8, !dbg !439
    #dbg_declare(ptr %init_i, !381, !DIExpression(), !440)
  %call111 = call i64 @FieldInit.__field_get_name(i64 %idx110), !dbg !441
  %fname112 = alloca i64, align 8, !dbg !441
  store i64 %call111, ptr %fname112, align 8, !dbg !441
    #dbg_declare(ptr %fname112, !382, !DIExpression(), !442)
  %call113 = call i64 @FieldInit.__field_get_value(i64 %idx110), !dbg !443
  %fval_expr114 = alloca i64, align 8, !dbg !443
  store i64 %call113, ptr %fval_expr114, align 8, !dbg !443
    #dbg_declare(ptr %fval_expr114, !383, !DIExpression(), !444)
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !445
  %call116 = call i64 @codegen_expr(i64 %ctx115, i64 %call113), !dbg !445
  %fval117 = alloca i64, align 8, !dbg !445
  store i64 %call116, ptr %fval117, align 8, !dbg !445
    #dbg_declare(ptr %fval117, !384, !DIExpression(), !446)
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !447
  %call119 = call i64 @CodegenCtx.lookup_struct_field_index(i64 %ctx118, i64 %fget44, i64 %call111), !dbg !447
  %idx120 = alloca i64, align 8, !dbg !447
  store i64 %call119, ptr %idx120, align 8, !dbg !447
    #dbg_declare(ptr %idx120, !385, !DIExpression(), !448)
  %ne = icmp ne i64 %call119, -1, !dbg !447
  %ne.i64 = zext i1 %ne to i64, !dbg !447
  %cond121 = trunc i64 %ne.i64 to i1, !dbg !447
  br i1 %cond121, label %then122, label %else123, !dbg !447

for.inc105:                                       ; preds = %merge124
  %i.cur149 = load i64, ptr %fi, align 8, !dbg !449
  %i.next150 = add i64 %i.cur149, 1, !dbg !449
  store i64 %i.next150, ptr %fi, align 8, !dbg !449
  br label %for.cond103, !dbg !449

for.end106:                                       ; preds = %for.cond103
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !450
  %xm.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !450
  %fget153 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr152), !dbg !450
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !450
  %xm.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !450
  %fget156 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr155), !dbg !450
  %call157 = call i64 @LLVMBuildPtrToInt(i64 %fget153, i64 %call96, i64 %fget156, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !450
  ret i64 %call157, !dbg !450

then122:                                          ; preds = %for.body104
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !449
  %xm.ptr126 = inttoptr i64 %ctx125 to ptr, !dbg !449
  %fget127 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr126), !dbg !449
  %call128 = call i64 @vela_build_struct_gep(i64 %fget127, i64 %call92, i64 %call96, i64 %call119, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !449
  %gep = alloca i64, align 8, !dbg !449
  store i64 %call128, ptr %gep, align 8, !dbg !449
    #dbg_declare(ptr %gep, !386, !DIExpression(), !451)
  %ne129 = icmp ne i64 %call116, 0, !dbg !449
  %ne.i64130 = zext i1 %ne129 to i64, !dbg !449
  %cond131 = trunc i64 %ne.i64130 to i1, !dbg !449
  br i1 %cond131, label %then132, label %else133, !dbg !449

else123:                                          ; preds = %for.body104
  br label %merge124, !dbg !449

merge124:                                         ; preds = %else123, %merge134
  %ifval148 = phi i64 [ %ifval147, %merge134 ], [ 0, %else123 ], !dbg !449
  br label %for.inc105, !dbg !449

then132:                                          ; preds = %then122
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !449
  %xm.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !449
  %fget137 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr136), !dbg !449
  %call138 = call i64 @LLVMBuildStore(i64 %fget137, i64 %call116, i64 %call128), !dbg !449
  br label %merge134, !dbg !449

else133:                                          ; preds = %then122
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !449
  %xm.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !449
  %fget141 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr140), !dbg !449
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !449
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !449
  %fget144 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr143), !dbg !449
  %call145 = call i64 @LLVMConstInt(i64 %fget144, i64 0, i64 0), !dbg !449
  %call146 = call i64 @LLVMBuildStore(i64 %fget141, i64 %call145, i64 %call128), !dbg !449
  br label %merge134, !dbg !449

merge134:                                         ; preds = %else133, %then132
  %ifval147 = phi i64 [ %call138, %then132 ], [ %call146, %else133 ], !dbg !449
  br label %merge124, !dbg !449
}

declare i64 @StructLitExpr.__field_get_type_name(i64)

declare i64 @StructLitExpr.__field_get_fields(i64)

declare i64 @FieldInit.__field_get_name(i64)

declare i64 @FieldInit.__field_get_value(i64)

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @CodegenCtx.register_struct_field(i64, i64, i64, i64)

declare i64 @CodegenCtx.register_struct_count(i64, i64, i64)

define i64 @codegen_array_lit(ptr %0, ptr %1) !dbg !452 {
entry:
  %ctx = alloca ptr, align 8, !dbg !450
  store ptr %0, ptr %ctx, align 8, !dbg !450
  %e = alloca ptr, align 8, !dbg !450
  store ptr %1, ptr %e, align 8, !dbg !450
  %e1 = load i64, ptr %e, align 8, !dbg !465
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !465
  %fget = call i64 @ArrayLitExpr.__field_get_elems(ptr %xm.ptr), !dbg !465
  %elems = alloca i64, align 8, !dbg !465
  store i64 %fget, ptr %elems, align 8, !dbg !465
    #dbg_declare(ptr %elems, !454, !DIExpression(), !466)
  %call = call i64 @List.len(i64 %fget), !dbg !467
  %count = alloca i64, align 8, !dbg !467
  store i64 %call, ptr %count, align 8, !dbg !467
    #dbg_declare(ptr %count, !455, !DIExpression(), !468)
  %eq = icmp eq i64 %call, 0, !dbg !467
  %eq.i64 = zext i1 %eq to i64, !dbg !467
  %cond = trunc i64 %eq.i64 to i1, !dbg !467
  br i1 %cond, label %then, label %else, !dbg !467

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !469
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !469
  %fget4 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr3), !dbg !469
  %call5 = call i64 @LLVMConstInt(i64 %fget4, i64 0, i64 0), !dbg !469
  ret i64 %call5, !dbg !469

else:                                             ; preds = %entry
  br label %merge, !dbg !469

merge:                                            ; preds = %else
  %cap_args = alloca i64, align 8, !dbg !470
  %call6 = call i64 @List.new(), !dbg !470
  store i64 %call6, ptr %cap_args, align 8, !dbg !470
    #dbg_declare(ptr %cap_args, !456, !DIExpression(), !471)
  %cap_args7 = load i64, ptr %cap_args, align 8, !dbg !470
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !470
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !470
  %fget10 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr9), !dbg !470
  %call11 = call i64 @LLVMConstInt(i64 %fget10, i64 %call, i64 0), !dbg !470
  %call12 = call i64 @List.push(i64 %cap_args7, i64 %call11), !dbg !470
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !472
  %call14 = call i64 @get_or_declare_fn(i64 %ctx13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 1), !dbg !472
  %cap_fn = alloca i64, align 8, !dbg !472
  store i64 %call14, ptr %cap_fn, align 8, !dbg !472
    #dbg_declare(ptr %cap_fn, !457, !DIExpression(), !473)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !474
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !474
  %fget17 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr16), !dbg !474
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !474
  %xm.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !474
  %fget20 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr19), !dbg !474
  %call21 = call i64 @vela_make_fn_type_i64(i64 %fget17, i64 %fget20, i64 1, i64 0), !dbg !474
  %cap_ty = alloca i64, align 8, !dbg !474
  store i64 %call21, ptr %cap_ty, align 8, !dbg !474
    #dbg_declare(ptr %cap_ty, !458, !DIExpression(), !475)
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !476
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !476
  %fget24 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr23), !dbg !476
  %cap_args25 = load i64, ptr %cap_args, align 8, !dbg !476
  %call26 = call i64 @vela_build_call(i64 %fget24, i64 %call21, i64 %call14, i64 %cap_args25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !476
  %list_val = alloca i64, align 8, !dbg !476
  store i64 %call26, ptr %list_val, align 8, !dbg !476
    #dbg_declare(ptr %list_val, !459, !DIExpression(), !477)
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !478
  %call28 = call i64 @get_or_declare_fn(i64 %ctx27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 2), !dbg !478
  %push_fn = alloca i64, align 8, !dbg !478
  store i64 %call28, ptr %push_fn, align 8, !dbg !478
    #dbg_declare(ptr %push_fn, !460, !DIExpression(), !479)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !480
  %xm.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !480
  %fget31 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr30), !dbg !480
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !480
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !480
  %fget34 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr33), !dbg !480
  %call35 = call i64 @vela_make_fn_type_i64(i64 %fget31, i64 %fget34, i64 2, i64 0), !dbg !480
  %push_ty = alloca i64, align 8, !dbg !480
  store i64 %call35, ptr %push_ty, align 8, !dbg !480
    #dbg_declare(ptr %push_ty, !461, !DIExpression(), !481)
  %ei = alloca i64, align 8, !dbg !482
  store i64 0, ptr %ei, align 8, !dbg !482
  br label %for.cond, !dbg !482

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ei, align 8, !dbg !482
  %cmp = icmp slt i64 %i, %call, !dbg !482
  br i1 %cmp, label %for.body, label %for.end, !dbg !482

for.body:                                         ; preds = %for.cond
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !483
  %ei37 = load i64, ptr %ei, align 8, !dbg !483
  %idx = call i64 @List.__index(i64 %fget, i64 %ei37), !dbg !483
  %call38 = call i64 @codegen_expr(i64 %ctx36, i64 %idx), !dbg !483
  %elem_val = alloca i64, align 8, !dbg !483
  store i64 %call38, ptr %elem_val, align 8, !dbg !483
    #dbg_declare(ptr %elem_val, !462, !DIExpression(), !484)
  %push_args = alloca i64, align 8, !dbg !485
  %call39 = call i64 @List.new(), !dbg !485
  store i64 %call39, ptr %push_args, align 8, !dbg !485
    #dbg_declare(ptr %push_args, !463, !DIExpression(), !486)
  %push_args40 = load i64, ptr %push_args, align 8, !dbg !485
  %call41 = call i64 @List.push(i64 %push_args40, i64 %call26), !dbg !485
  %ne = icmp ne i64 %call38, 0, !dbg !485
  %ne.i64 = zext i1 %ne to i64, !dbg !485
  %cond42 = trunc i64 %ne.i64 to i1, !dbg !485
  br i1 %cond42, label %then43, label %else44, !dbg !485

for.inc:                                          ; preds = %merge45
  %i.cur = load i64, ptr %ei, align 8, !dbg !487
  %i.next = add i64 %i.cur, 1, !dbg !487
  store i64 %i.next, ptr %ei, align 8, !dbg !487
  br label %for.cond, !dbg !487

for.end:                                          ; preds = %for.cond
  ret i64 %call26, !dbg !488

then43:                                           ; preds = %for.body
  %push_args46 = load i64, ptr %push_args, align 8, !dbg !485
  %call47 = call i64 @List.push(i64 %push_args46, i64 %call38), !dbg !485
  br label %merge45, !dbg !485

else44:                                           ; preds = %for.body
  %push_args48 = load i64, ptr %push_args, align 8, !dbg !485
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !485
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !485
  %fget51 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr50), !dbg !485
  %call52 = call i64 @LLVMConstInt(i64 %fget51, i64 0, i64 0), !dbg !485
  %call53 = call i64 @List.push(i64 %push_args48, i64 %call52), !dbg !485
  br label %merge45, !dbg !485

merge45:                                          ; preds = %else44, %then43
  %ifval = phi i64 [ %call47, %then43 ], [ %call53, %else44 ], !dbg !485
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !487
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !487
  %fget56 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr55), !dbg !487
  %push_args57 = load i64, ptr %push_args, align 8, !dbg !487
  %call58 = call i64 @vela_build_call(i64 %fget56, i64 %call35, i64 %call28, i64 %push_args57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !487
  %_push = alloca i64, align 8, !dbg !487
  store i64 %call58, ptr %_push, align 8, !dbg !487
    #dbg_declare(ptr %_push, !464, !DIExpression(), !489)
  br label %for.inc, !dbg !487
}

declare i64 @ArrayLitExpr.__field_get_elems(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_compound.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_if", linkageName: "codegen_if", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21}
!6 = !DILocalVariable(name: "cond_raw", scope: !2, file: !1, line: 106, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "cond_val", scope: !2, file: !1, line: 109, type: !7)
!9 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 110, type: !7)
!10 = !DILocalVariable(name: "then_bb", scope: !2, file: !1, line: 112, type: !7)
!11 = !DILocalVariable(name: "else_bb", scope: !2, file: !1, line: 113, type: !7)
!12 = !DILocalVariable(name: "merge_bb", scope: !2, file: !1, line: 114, type: !7)
!13 = !DILocalVariable(name: "then_val", scope: !2, file: !1, line: 121, type: !7)
!14 = !DILocalVariable(name: "then_exit_bb", scope: !2, file: !1, line: 123, type: !7)
!15 = !DILocalVariable(name: "then_has_term", scope: !2, file: !1, line: 124, type: !7)
!16 = !DILocalVariable(name: "else_val", scope: !2, file: !1, line: 131, type: !7)
!17 = !DILocalVariable(name: "else_exit_bb", scope: !2, file: !1, line: 138, type: !7)
!18 = !DILocalVariable(name: "else_has_term", scope: !2, file: !1, line: 139, type: !7)
!19 = !DILocalVariable(name: "phi_then", scope: !2, file: !1, line: 155, type: !7)
!20 = !DILocalVariable(name: "phi_else", scope: !2, file: !1, line: 157, type: !7)
!21 = !DILocalVariable(name: "phi", scope: !2, file: !1, line: 159, type: !7)
!22 = !DILocation(line: 106, column: 5, scope: !2)
!23 = !DILocation(line: 106, scope: !2)
!24 = !DILocation(line: 107, column: 24, scope: !2)
!25 = !DILocation(line: 109, column: 5, scope: !2)
!26 = !DILocation(line: 109, scope: !2)
!27 = !DILocation(line: 110, column: 5, scope: !2)
!28 = !DILocation(line: 110, scope: !2)
!29 = !DILocation(line: 112, column: 5, scope: !2)
!30 = !DILocation(line: 112, scope: !2)
!31 = !DILocation(line: 113, column: 5, scope: !2)
!32 = !DILocation(line: 113, scope: !2)
!33 = !DILocation(line: 114, column: 5, scope: !2)
!34 = !DILocation(line: 114, scope: !2)
!35 = !DILocation(line: 121, column: 5, scope: !2)
!36 = !DILocation(line: 121, scope: !2)
!37 = !DILocation(line: 123, column: 5, scope: !2)
!38 = !DILocation(line: 123, scope: !2)
!39 = !DILocation(line: 124, column: 5, scope: !2)
!40 = !DILocation(line: 124, scope: !2)
!41 = !DILocation(line: 131, column: 5, scope: !2)
!42 = !DILocation(line: 131, scope: !2)
!43 = !DILocation(line: 134, column: 22, scope: !2)
!44 = !DILocation(line: 138, column: 5, scope: !2)
!45 = !DILocation(line: 138, scope: !2)
!46 = !DILocation(line: 139, column: 5, scope: !2)
!47 = !DILocation(line: 139, scope: !2)
!48 = !DILocation(line: 148, column: 9, scope: !2)
!49 = !DILocation(line: 155, column: 9, scope: !2)
!50 = !DILocation(line: 155, scope: !2)
!51 = !DILocation(line: 161, column: 9, scope: !2)
!52 = !DILocation(line: 156, column: 37, scope: !2)
!53 = !DILocation(line: 157, column: 9, scope: !2)
!54 = !DILocation(line: 157, scope: !2)
!55 = !DILocation(line: 158, column: 37, scope: !2)
!56 = !DILocation(line: 159, column: 9, scope: !2)
!57 = !DILocation(line: 159, scope: !2)
!58 = !DILocation(line: 165, column: 9, scope: !2)
!59 = !DILocation(line: 167, column: 5, scope: !2)
!60 = distinct !DISubprogram(name: "resolve_cross_module_enum", linkageName: "resolve_cross_module_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !61)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72}
!62 = !DILocalVariable(name: "ctor_name", scope: !60, file: !1, line: 177, type: !7)
!63 = !DILocalVariable(name: "existing", scope: !60, file: !1, line: 178, type: !7)
!64 = !DILocalVariable(name: "fn_ty", scope: !60, file: !1, line: 181, type: !7)
!65 = !DILocalVariable(name: "no_args", scope: !60, file: !1, line: 183, type: !7)
!66 = !DILocalVariable(name: "ep", scope: !60, file: !1, line: 184, type: !7)
!67 = !DILocalVariable(name: "fn_ref", scope: !60, file: !1, line: 187, type: !7)
!68 = !DILocalVariable(name: "no_args", scope: !60, file: !1, line: 188, type: !7)
!69 = !DILocalVariable(name: "ep", scope: !60, file: !1, line: 189, type: !7)
!70 = !DILocalVariable(name: "fn_ty", scope: !60, file: !1, line: 193, type: !7)
!71 = !DILocalVariable(name: "fn_ty", scope: !60, file: !1, line: 196, type: !7)
!72 = !DILocalVariable(name: "fn_ref", scope: !60, file: !1, line: 197, type: !7)
!73 = !DILocation(line: 177, column: 5, scope: !60)
!74 = !DILocation(line: 177, scope: !60)
!75 = !DILocation(line: 178, column: 5, scope: !60)
!76 = !DILocation(line: 178, scope: !60)
!77 = !DILocation(line: 181, column: 9, scope: !60)
!78 = !DILocation(line: 181, scope: !60)
!79 = !DILocation(line: 190, column: 9, scope: !60)
!80 = !DILocation(line: 183, column: 13, scope: !60)
!81 = !DILocation(line: 183, scope: !60)
!82 = !DILocation(line: 184, column: 13, scope: !60)
!83 = !DILocation(line: 184, scope: !60)
!84 = !DILocation(line: 185, column: 13, scope: !60)
!85 = !DILocation(line: 187, column: 9, scope: !60)
!86 = !DILocation(line: 187, scope: !60)
!87 = !DILocation(line: 188, column: 9, scope: !60)
!88 = !DILocation(line: 188, scope: !60)
!89 = !DILocation(line: 189, column: 9, scope: !60)
!90 = !DILocation(line: 189, scope: !60)
!91 = !DILocation(line: 193, column: 9, scope: !60)
!92 = !DILocation(line: 193, scope: !60)
!93 = !DILocation(line: 194, column: 9, scope: !60)
!94 = !DILocation(line: 196, column: 5, scope: !60)
!95 = !DILocation(line: 196, scope: !60)
!96 = !DILocation(line: 197, column: 5, scope: !60)
!97 = !DILocation(line: 197, scope: !60)
!98 = !DILocation(line: 198, column: 5, scope: !60)
!99 = distinct !DISubprogram(name: "resolve_cross_module_getter", linkageName: "resolve_cross_module_getter", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101, !102, !103, !104, !105, !106}
!101 = !DILocalVariable(name: "getter", scope: !99, file: !1, line: 203, type: !7)
!102 = !DILocalVariable(name: "getter_args", scope: !99, file: !1, line: 204, type: !7)
!103 = !DILocalVariable(name: "fn_ref", scope: !99, file: !1, line: 205, type: !7)
!104 = !DILocalVariable(name: "obj_ptr", scope: !99, file: !1, line: 208, type: !7)
!105 = !DILocalVariable(name: "fn_ty", scope: !99, file: !1, line: 210, type: !7)
!106 = !DILocalVariable(name: "fn_ty", scope: !99, file: !1, line: 214, type: !7)
!107 = !DILocation(line: 203, column: 5, scope: !99)
!108 = !DILocation(line: 203, scope: !99)
!109 = !DILocation(line: 204, column: 5, scope: !99)
!110 = !DILocation(line: 204, scope: !99)
!111 = !DILocation(line: 205, column: 5, scope: !99)
!112 = !DILocation(line: 205, scope: !99)
!113 = !DILocation(line: 208, column: 9, scope: !99)
!114 = !DILocation(line: 208, scope: !99)
!115 = !DILocation(line: 210, column: 9, scope: !99)
!116 = !DILocation(line: 210, scope: !99)
!117 = !DILocation(line: 211, column: 9, scope: !99)
!118 = !DILocation(line: 214, column: 5, scope: !99)
!119 = !DILocation(line: 214, scope: !99)
!120 = !DILocation(line: 215, column: 5, scope: !99)
!121 = distinct !DISubprogram(name: "codegen_field", linkageName: "codegen_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161}
!123 = !DILocalVariable(name: "id_name", scope: !121, file: !1, line: 222, type: !7)
!124 = !DILocalVariable(name: "tag", scope: !121, file: !1, line: 225, type: !7)
!125 = !DILocalVariable(name: "ctor_name", scope: !121, file: !1, line: 229, type: !7)
!126 = !DILocalVariable(name: "ctor_fn", scope: !121, file: !1, line: 230, type: !7)
!127 = !DILocalVariable(name: "ctor_ty", scope: !121, file: !1, line: 231, type: !7)
!128 = !DILocalVariable(name: "no_args", scope: !121, file: !1, line: 232, type: !7)
!129 = !DILocalVariable(name: "ep", scope: !121, file: !1, line: 233, type: !7)
!130 = !DILocalVariable(name: "first_byte", scope: !121, file: !1, line: 240, type: !7)
!131 = !DILocalVariable(name: "xr", scope: !121, file: !1, line: 243, type: !7)
!132 = !DILocalVariable(name: "sym_type", scope: !121, file: !1, line: 249, type: !7)
!133 = !DILocalVariable(name: "fcount", scope: !121, file: !1, line: 250, type: !7)
!134 = !DILocalVariable(name: "fidx", scope: !121, file: !1, line: 252, type: !7)
!135 = !DILocalVariable(name: "obj_val", scope: !121, file: !1, line: 254, type: !7)
!136 = !DILocalVariable(name: "sty", scope: !121, file: !1, line: 257, type: !7)
!137 = !DILocalVariable(name: "obj_ptr", scope: !121, file: !1, line: 261, type: !7)
!138 = !DILocalVariable(name: "gep", scope: !121, file: !1, line: 262, type: !7)
!139 = !DILocalVariable(name: "struct_ty", scope: !121, file: !1, line: 265, type: !7)
!140 = !DILocalVariable(name: "ptr_val", scope: !121, file: !1, line: 266, type: !7)
!141 = !DILocalVariable(name: "gep", scope: !121, file: !1, line: 267, type: !7)
!142 = !DILocalVariable(name: "obj_val", scope: !121, file: !1, line: 274, type: !7)
!143 = !DILocalVariable(name: "inner_type", scope: !121, file: !1, line: 288, type: !7)
!144 = !DILocalVariable(name: "field_name", scope: !121, file: !1, line: 289, type: !7)
!145 = !DILocalVariable(name: "obj", scope: !121, file: !1, line: 290, type: !7)
!146 = !DILocalVariable(name: "fcount", scope: !121, file: !1, line: 292, type: !7)
!147 = !DILocalVariable(name: "fidx", scope: !121, file: !1, line: 294, type: !7)
!148 = !DILocalVariable(name: "sty", scope: !121, file: !1, line: 297, type: !7)
!149 = !DILocalVariable(name: "obj_ptr", scope: !121, file: !1, line: 301, type: !7)
!150 = !DILocalVariable(name: "gep", scope: !121, file: !1, line: 302, type: !7)
!151 = !DILocalVariable(name: "struct_ty", scope: !121, file: !1, line: 305, type: !7)
!152 = !DILocalVariable(name: "ptr_val", scope: !121, file: !1, line: 306, type: !7)
!153 = !DILocalVariable(name: "gep", scope: !121, file: !1, line: 307, type: !7)
!154 = !DILocalVariable(name: "si", scope: !121, file: !1, line: 317, type: !7)
!155 = !DILocalVariable(name: "st", scope: !121, file: !1, line: 321, type: !7)
!156 = !DILocalVariable(name: "getter", scope: !121, file: !1, line: 322, type: !7)
!157 = !DILocalVariable(name: "gfn", scope: !121, file: !1, line: 323, type: !7)
!158 = !DILocalVariable(name: "gargs", scope: !121, file: !1, line: 325, type: !7)
!159 = !DILocalVariable(name: "obj_ptr", scope: !121, file: !1, line: 327, type: !7)
!160 = !DILocalVariable(name: "gfn_ty", scope: !121, file: !1, line: 329, type: !7)
!161 = !DILocalVariable(name: "gfn_ty", scope: !121, file: !1, line: 333, type: !7)
!162 = !DILocation(line: 275, column: 17, scope: !121)
!163 = !DILocation(line: 288, column: 5, scope: !121)
!164 = !DILocation(line: 288, scope: !121)
!165 = !DILocation(line: 289, column: 5, scope: !121)
!166 = !DILocation(line: 289, scope: !121)
!167 = !DILocation(line: 290, column: 5, scope: !121)
!168 = !DILocation(line: 290, scope: !121)
!169 = !DILocation(line: 222, column: 13, scope: !121)
!170 = !DILocation(line: 222, scope: !121)
!171 = !DILocation(line: 225, column: 13, scope: !121)
!172 = !DILocation(line: 225, scope: !121)
!173 = !DILocation(line: 236, column: 17, scope: !121)
!174 = !DILocation(line: 240, column: 13, scope: !121)
!175 = !DILocation(line: 240, scope: !121)
!176 = !DILocation(line: 229, column: 21, scope: !121)
!177 = !DILocation(line: 229, scope: !121)
!178 = !DILocation(line: 230, column: 21, scope: !121)
!179 = !DILocation(line: 230, scope: !121)
!180 = !DILocation(line: 231, column: 21, scope: !121)
!181 = !DILocation(line: 231, scope: !121)
!182 = !DILocation(line: 232, column: 21, scope: !121)
!183 = !DILocation(line: 232, scope: !121)
!184 = !DILocation(line: 233, column: 21, scope: !121)
!185 = !DILocation(line: 233, scope: !121)
!186 = !DILocation(line: 234, column: 21, scope: !121)
!187 = !DILocation(line: 244, column: 21, scope: !121)
!188 = !DILocation(line: 249, column: 13, scope: !121)
!189 = !DILocation(line: 249, scope: !121)
!190 = !DILocation(line: 250, column: 13, scope: !121)
!191 = !DILocation(line: 250, scope: !121)
!192 = !DILocation(line: 243, column: 21, scope: !121)
!193 = !DILocation(line: 243, scope: !121)
!194 = !DILocation(line: 252, column: 17, scope: !121)
!195 = !DILocation(line: 252, scope: !121)
!196 = !DILocation(line: 268, column: 21, scope: !121)
!197 = !DILocation(line: 254, column: 21, scope: !121)
!198 = !DILocation(line: 254, scope: !121)
!199 = !DILocation(line: 257, column: 25, scope: !121)
!200 = !DILocation(line: 257, scope: !121)
!201 = !DILocation(line: 263, column: 25, scope: !121)
!202 = !DILocation(line: 265, column: 21, scope: !121)
!203 = !DILocation(line: 265, scope: !121)
!204 = !DILocation(line: 266, column: 21, scope: !121)
!205 = !DILocation(line: 266, scope: !121)
!206 = !DILocation(line: 267, column: 21, scope: !121)
!207 = !DILocation(line: 267, scope: !121)
!208 = !DILocation(line: 259, column: 33, scope: !121)
!209 = !DILocation(line: 261, column: 25, scope: !121)
!210 = !DILocation(line: 261, scope: !121)
!211 = !DILocation(line: 262, column: 25, scope: !121)
!212 = !DILocation(line: 262, scope: !121)
!213 = !DILocation(line: 274, column: 17, scope: !121)
!214 = !DILocation(line: 274, scope: !121)
!215 = !DILocation(line: 292, column: 9, scope: !121)
!216 = !DILocation(line: 292, scope: !121)
!217 = !DILocation(line: 312, column: 9, scope: !121)
!218 = !DILocation(line: 317, column: 5, scope: !121)
!219 = !DILocation(line: 317, scope: !121)
!220 = !DILocation(line: 318, column: 5, scope: !121)
!221 = !DILocation(line: 294, column: 13, scope: !121)
!222 = !DILocation(line: 294, scope: !121)
!223 = !DILocation(line: 308, column: 17, scope: !121)
!224 = !DILocation(line: 297, column: 21, scope: !121)
!225 = !DILocation(line: 297, scope: !121)
!226 = !DILocation(line: 303, column: 21, scope: !121)
!227 = !DILocation(line: 305, column: 17, scope: !121)
!228 = !DILocation(line: 305, scope: !121)
!229 = !DILocation(line: 306, column: 17, scope: !121)
!230 = !DILocation(line: 306, scope: !121)
!231 = !DILocation(line: 307, column: 17, scope: !121)
!232 = !DILocation(line: 307, scope: !121)
!233 = !DILocation(line: 299, column: 29, scope: !121)
!234 = !DILocation(line: 301, column: 21, scope: !121)
!235 = !DILocation(line: 301, scope: !121)
!236 = !DILocation(line: 302, column: 21, scope: !121)
!237 = !DILocation(line: 302, scope: !121)
!238 = !DILocation(line: 319, column: 12, scope: !121)
!239 = !DILocation(line: 338, column: 5, scope: !121)
!240 = !DILocation(line: 321, column: 13, scope: !121)
!241 = !DILocation(line: 321, scope: !121)
!242 = !DILocation(line: 322, column: 13, scope: !121)
!243 = !DILocation(line: 322, scope: !121)
!244 = !DILocation(line: 323, column: 13, scope: !121)
!245 = !DILocation(line: 323, scope: !121)
!246 = !DILocation(line: 334, column: 17, scope: !121)
!247 = !DILocation(line: 325, column: 17, scope: !121)
!248 = !DILocation(line: 325, scope: !121)
!249 = !DILocation(line: 327, column: 21, scope: !121)
!250 = !DILocation(line: 327, scope: !121)
!251 = !DILocation(line: 329, column: 21, scope: !121)
!252 = !DILocation(line: 329, scope: !121)
!253 = !DILocation(line: 330, column: 21, scope: !121)
!254 = !DILocation(line: 333, column: 17, scope: !121)
!255 = !DILocation(line: 333, scope: !121)
!256 = distinct !DISubprogram(name: "codegen_index", linkageName: "codegen_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !257)
!257 = !{!258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277}
!258 = !DILocalVariable(name: "subject", scope: !256, file: !1, line: 346, type: !7)
!259 = !DILocalVariable(name: "start_val", scope: !256, file: !1, line: 347, type: !7)
!260 = !DILocalVariable(name: "end_val", scope: !256, file: !1, line: 348, type: !7)
!261 = !DILocalVariable(name: "one", scope: !256, file: !1, line: 350, type: !7)
!262 = !DILocalVariable(name: "sl_args", scope: !256, file: !1, line: 353, type: !7)
!263 = !DILocalVariable(name: "sl_fn", scope: !256, file: !1, line: 357, type: !7)
!264 = !DILocalVariable(name: "sl_ptypes", scope: !256, file: !1, line: 359, type: !7)
!265 = !DILocalVariable(name: "sl_ty", scope: !256, file: !1, line: 363, type: !7)
!266 = !DILocalVariable(name: "sl_raw", scope: !256, file: !1, line: 364, type: !7)
!267 = !DILocalVariable(name: "sl_ty", scope: !256, file: !1, line: 367, type: !7)
!268 = !DILocalVariable(name: "arr", scope: !256, file: !1, line: 372, type: !7)
!269 = !DILocalVariable(name: "idx", scope: !256, file: !1, line: 373, type: !7)
!270 = !DILocalVariable(name: "ba_args", scope: !256, file: !1, line: 376, type: !7)
!271 = !DILocalVariable(name: "ba_fn", scope: !256, file: !1, line: 379, type: !7)
!272 = !DILocalVariable(name: "ba_ptypes", scope: !256, file: !1, line: 381, type: !7)
!273 = !DILocalVariable(name: "ba_ty", scope: !256, file: !1, line: 384, type: !7)
!274 = !DILocalVariable(name: "ba_ty", scope: !256, file: !1, line: 387, type: !7)
!275 = !DILocalVariable(name: "index_args", scope: !256, file: !1, line: 390, type: !7)
!276 = !DILocalVariable(name: "fn_ref", scope: !256, file: !1, line: 393, type: !7)
!277 = !DILocalVariable(name: "fn_ty", scope: !256, file: !1, line: 394, type: !7)
!278 = !DILocation(line: 368, column: 13, scope: !256)
!279 = !DILocation(line: 372, column: 5, scope: !256)
!280 = !DILocation(line: 372, scope: !256)
!281 = !DILocation(line: 373, column: 5, scope: !256)
!282 = !DILocation(line: 373, scope: !256)
!283 = !DILocation(line: 346, column: 13, scope: !256)
!284 = !DILocation(line: 346, scope: !256)
!285 = !DILocation(line: 347, column: 13, scope: !256)
!286 = !DILocation(line: 347, scope: !256)
!287 = !DILocation(line: 348, column: 13, scope: !256)
!288 = !DILocation(line: 348, scope: !256)
!289 = !DILocation(line: 350, column: 17, scope: !256)
!290 = !DILocation(line: 350, scope: !256)
!291 = !DILocation(line: 351, column: 25, scope: !256)
!292 = !DILocation(line: 353, column: 13, scope: !256)
!293 = !DILocation(line: 353, scope: !256)
!294 = !DILocation(line: 357, column: 13, scope: !256)
!295 = !DILocation(line: 357, scope: !256)
!296 = !DILocation(line: 359, column: 17, scope: !256)
!297 = !DILocation(line: 359, scope: !256)
!298 = !DILocation(line: 363, column: 17, scope: !256)
!299 = !DILocation(line: 363, scope: !256)
!300 = !DILocation(line: 364, column: 17, scope: !256)
!301 = !DILocation(line: 364, scope: !256)
!302 = !DILocation(line: 365, column: 17, scope: !256)
!303 = !DILocation(line: 367, column: 13, scope: !256)
!304 = !DILocation(line: 367, scope: !256)
!305 = !DILocation(line: 376, column: 9, scope: !256)
!306 = !DILocation(line: 376, scope: !256)
!307 = !DILocation(line: 379, column: 9, scope: !256)
!308 = !DILocation(line: 379, scope: !256)
!309 = !DILocation(line: 388, column: 9, scope: !256)
!310 = !DILocation(line: 390, column: 5, scope: !256)
!311 = !DILocation(line: 390, scope: !256)
!312 = !DILocation(line: 393, column: 5, scope: !256)
!313 = !DILocation(line: 393, scope: !256)
!314 = !DILocation(line: 394, column: 5, scope: !256)
!315 = !DILocation(line: 394, scope: !256)
!316 = !DILocation(line: 395, column: 5, scope: !256)
!317 = !DILocation(line: 381, column: 13, scope: !256)
!318 = !DILocation(line: 381, scope: !256)
!319 = !DILocation(line: 384, column: 13, scope: !256)
!320 = !DILocation(line: 384, scope: !256)
!321 = !DILocation(line: 385, column: 13, scope: !256)
!322 = !DILocation(line: 387, column: 9, scope: !256)
!323 = !DILocation(line: 387, scope: !256)
!324 = distinct !DISubprogram(name: "codegen_slice", linkageName: "codegen_slice", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !325)
!325 = !{!326, !327, !328, !329, !330, !331, !332, !333, !334}
!326 = !DILocalVariable(name: "subject", scope: !324, file: !1, line: 402, type: !7)
!327 = !DILocalVariable(name: "low", scope: !324, file: !1, line: 405, type: !7)
!328 = !DILocalVariable(name: "high", scope: !324, file: !1, line: 413, type: !7)
!329 = !DILocalVariable(name: "sl_args", scope: !324, file: !1, line: 419, type: !7)
!330 = !DILocalVariable(name: "sl_fn", scope: !324, file: !1, line: 423, type: !7)
!331 = !DILocalVariable(name: "sl_ptypes", scope: !324, file: !1, line: 425, type: !7)
!332 = !DILocalVariable(name: "sl_ty", scope: !324, file: !1, line: 429, type: !7)
!333 = !DILocalVariable(name: "sl_raw", scope: !324, file: !1, line: 430, type: !7)
!334 = !DILocalVariable(name: "sl_ty", scope: !324, file: !1, line: 433, type: !7)
!335 = !DILocation(line: 402, column: 5, scope: !324)
!336 = !DILocation(line: 402, scope: !324)
!337 = !DILocation(line: 405, column: 5, scope: !324)
!338 = !DILocation(line: 405, scope: !324)
!339 = !DILocation(line: 407, column: 34, scope: !324)
!340 = !DILocation(line: 413, column: 5, scope: !324)
!341 = !DILocation(line: 413, scope: !324)
!342 = !DILocation(line: 415, column: 35, scope: !324)
!343 = !DILocation(line: 419, column: 5, scope: !324)
!344 = !DILocation(line: 419, scope: !324)
!345 = !DILocation(line: 423, column: 5, scope: !324)
!346 = !DILocation(line: 423, scope: !324)
!347 = !DILocation(line: 425, column: 9, scope: !324)
!348 = !DILocation(line: 425, scope: !324)
!349 = !DILocation(line: 429, column: 9, scope: !324)
!350 = !DILocation(line: 429, scope: !324)
!351 = !DILocation(line: 430, column: 9, scope: !324)
!352 = !DILocation(line: 430, scope: !324)
!353 = !DILocation(line: 431, column: 9, scope: !324)
!354 = !DILocation(line: 433, column: 5, scope: !324)
!355 = !DILocation(line: 433, scope: !324)
!356 = !DILocation(line: 434, column: 5, scope: !324)
!357 = distinct !DISubprogram(name: "codegen_struct_lit", linkageName: "codegen_struct_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !358)
!358 = !{!359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386}
!359 = !DILocalVariable(name: "sname", scope: !357, file: !1, line: 440, type: !7)
!360 = !DILocalVariable(name: "inits", scope: !357, file: !1, line: 442, type: !7)
!361 = !DILocalVariable(name: "init_count", scope: !357, file: !1, line: 443, type: !7)
!362 = !DILocalVariable(name: "ptr_val", scope: !357, file: !1, line: 444, type: !7)
!363 = !DILocalVariable(name: "len_val", scope: !357, file: !1, line: 445, type: !7)
!364 = !DILocalVariable(name: "init_s", scope: !357, file: !1, line: 447, type: !7)
!365 = !DILocalVariable(name: "fname", scope: !357, file: !1, line: 448, type: !7)
!366 = !DILocalVariable(name: "fval_expr", scope: !357, file: !1, line: 449, type: !7)
!367 = !DILocalVariable(name: "fval", scope: !357, file: !1, line: 450, type: !7)
!368 = !DILocalVariable(name: "sfn", scope: !357, file: !1, line: 458, type: !7)
!369 = !DILocalVariable(name: "sft", scope: !357, file: !1, line: 459, type: !7)
!370 = !DILocalVariable(name: "sargs", scope: !357, file: !1, line: 460, type: !7)
!371 = !DILocalVariable(name: "sname", scope: !357, file: !1, line: 467, type: !7)
!372 = !DILocalVariable(name: "field_count", scope: !357, file: !1, line: 468, type: !7)
!373 = !DILocalVariable(name: "inits", scope: !357, file: !1, line: 471, type: !7)
!374 = !DILocalVariable(name: "init_count", scope: !357, file: !1, line: 472, type: !7)
!375 = !DILocalVariable(name: "init_r", scope: !357, file: !1, line: 479, type: !7)
!376 = !DILocalVariable(name: "rname", scope: !357, file: !1, line: 480, type: !7)
!377 = !DILocalVariable(name: "struct_ty", scope: !357, file: !1, line: 488, type: !7)
!378 = !DILocalVariable(name: "alloca", scope: !357, file: !1, line: 492, type: !7)
!379 = !DILocalVariable(name: "inits", scope: !357, file: !1, line: 495, type: !7)
!380 = !DILocalVariable(name: "init_count", scope: !357, file: !1, line: 496, type: !7)
!381 = !DILocalVariable(name: "init_i", scope: !357, file: !1, line: 498, type: !7)
!382 = !DILocalVariable(name: "fname", scope: !357, file: !1, line: 499, type: !7)
!383 = !DILocalVariable(name: "fval_expr", scope: !357, file: !1, line: 500, type: !7)
!384 = !DILocalVariable(name: "fval", scope: !357, file: !1, line: 501, type: !7)
!385 = !DILocalVariable(name: "idx", scope: !357, file: !1, line: 504, type: !7)
!386 = !DILocalVariable(name: "gep", scope: !357, file: !1, line: 506, type: !7)
!387 = !DILocation(line: 440, column: 5, scope: !357)
!388 = !DILocation(line: 440, scope: !357)
!389 = !DILocation(line: 442, column: 9, scope: !357)
!390 = !DILocation(line: 442, scope: !357)
!391 = !DILocation(line: 443, column: 9, scope: !357)
!392 = !DILocation(line: 443, scope: !357)
!393 = !DILocation(line: 444, column: 9, scope: !357)
!394 = !DILocation(line: 444, scope: !357)
!395 = !DILocation(line: 445, column: 9, scope: !357)
!396 = !DILocation(line: 445, scope: !357)
!397 = !DILocation(line: 446, column: 9, scope: !357)
!398 = !DILocation(line: 463, column: 9, scope: !357)
!399 = !DILocation(line: 467, column: 5, scope: !357)
!400 = !DILocation(line: 467, scope: !357)
!401 = !DILocation(line: 468, column: 5, scope: !357)
!402 = !DILocation(line: 468, scope: !357)
!403 = !DILocation(line: 447, column: 13, scope: !357)
!404 = !DILocation(line: 447, scope: !357)
!405 = !DILocation(line: 448, column: 13, scope: !357)
!406 = !DILocation(line: 448, scope: !357)
!407 = !DILocation(line: 449, column: 13, scope: !357)
!408 = !DILocation(line: 449, scope: !357)
!409 = !DILocation(line: 450, column: 13, scope: !357)
!410 = !DILocation(line: 450, scope: !357)
!411 = !DILocation(line: 455, column: 25, scope: !357)
!412 = !DILocation(line: 458, column: 9, scope: !357)
!413 = !DILocation(line: 458, scope: !357)
!414 = !DILocation(line: 459, column: 9, scope: !357)
!415 = !DILocation(line: 459, scope: !357)
!416 = !DILocation(line: 460, column: 9, scope: !357)
!417 = !DILocation(line: 460, scope: !357)
!418 = !DILocation(line: 452, column: 25, scope: !357)
!419 = !DILocation(line: 471, column: 9, scope: !357)
!420 = !DILocation(line: 471, scope: !357)
!421 = !DILocation(line: 472, column: 9, scope: !357)
!422 = !DILocation(line: 472, scope: !357)
!423 = !DILocation(line: 484, column: 21, scope: !357)
!424 = !DILocation(line: 488, column: 5, scope: !357)
!425 = !DILocation(line: 488, scope: !357)
!426 = !DILocation(line: 492, column: 5, scope: !357)
!427 = !DILocation(line: 492, scope: !357)
!428 = !DILocation(line: 495, column: 5, scope: !357)
!429 = !DILocation(line: 495, scope: !357)
!430 = !DILocation(line: 496, column: 5, scope: !357)
!431 = !DILocation(line: 496, scope: !357)
!432 = !DILocation(line: 497, column: 5, scope: !357)
!433 = !DILocation(line: 475, column: 13, scope: !357)
!434 = !DILocation(line: 478, column: 9, scope: !357)
!435 = !DILocation(line: 479, column: 13, scope: !357)
!436 = !DILocation(line: 479, scope: !357)
!437 = !DILocation(line: 480, column: 13, scope: !357)
!438 = !DILocation(line: 480, scope: !357)
!439 = !DILocation(line: 498, column: 9, scope: !357)
!440 = !DILocation(line: 498, scope: !357)
!441 = !DILocation(line: 499, column: 9, scope: !357)
!442 = !DILocation(line: 499, scope: !357)
!443 = !DILocation(line: 500, column: 9, scope: !357)
!444 = !DILocation(line: 500, scope: !357)
!445 = !DILocation(line: 501, column: 9, scope: !357)
!446 = !DILocation(line: 501, scope: !357)
!447 = !DILocation(line: 504, column: 9, scope: !357)
!448 = !DILocation(line: 504, scope: !357)
!449 = !DILocation(line: 506, column: 13, scope: !357)
!450 = !DILocation(line: 517, column: 5, scope: !357)
!451 = !DILocation(line: 506, scope: !357)
!452 = distinct !DISubprogram(name: "codegen_array_lit", linkageName: "codegen_array_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !453)
!453 = !{!454, !455, !456, !457, !458, !459, !460, !461, !462, !463, !464}
!454 = !DILocalVariable(name: "elems", scope: !452, file: !1, line: 521, type: !7)
!455 = !DILocalVariable(name: "count", scope: !452, file: !1, line: 522, type: !7)
!456 = !DILocalVariable(name: "cap_args", scope: !452, file: !1, line: 527, type: !7)
!457 = !DILocalVariable(name: "cap_fn", scope: !452, file: !1, line: 529, type: !7)
!458 = !DILocalVariable(name: "cap_ty", scope: !452, file: !1, line: 530, type: !7)
!459 = !DILocalVariable(name: "list_val", scope: !452, file: !1, line: 531, type: !7)
!460 = !DILocalVariable(name: "push_fn", scope: !452, file: !1, line: 533, type: !7)
!461 = !DILocalVariable(name: "push_ty", scope: !452, file: !1, line: 534, type: !7)
!462 = !DILocalVariable(name: "elem_val", scope: !452, file: !1, line: 536, type: !7)
!463 = !DILocalVariable(name: "push_args", scope: !452, file: !1, line: 537, type: !7)
!464 = !DILocalVariable(name: "_push", scope: !452, file: !1, line: 546, type: !7)
!465 = !DILocation(line: 521, column: 5, scope: !452)
!466 = !DILocation(line: 521, scope: !452)
!467 = !DILocation(line: 522, column: 5, scope: !452)
!468 = !DILocation(line: 522, scope: !452)
!469 = !DILocation(line: 524, column: 9, scope: !452)
!470 = !DILocation(line: 527, column: 5, scope: !452)
!471 = !DILocation(line: 527, scope: !452)
!472 = !DILocation(line: 529, column: 5, scope: !452)
!473 = !DILocation(line: 529, scope: !452)
!474 = !DILocation(line: 530, column: 5, scope: !452)
!475 = !DILocation(line: 530, scope: !452)
!476 = !DILocation(line: 531, column: 5, scope: !452)
!477 = !DILocation(line: 531, scope: !452)
!478 = !DILocation(line: 533, column: 5, scope: !452)
!479 = !DILocation(line: 533, scope: !452)
!480 = !DILocation(line: 534, column: 5, scope: !452)
!481 = !DILocation(line: 534, scope: !452)
!482 = !DILocation(line: 535, column: 5, scope: !452)
!483 = !DILocation(line: 536, column: 9, scope: !452)
!484 = !DILocation(line: 536, scope: !452)
!485 = !DILocation(line: 537, column: 9, scope: !452)
!486 = !DILocation(line: 537, scope: !452)
!487 = !DILocation(line: 546, column: 9, scope: !452)
!488 = !DILocation(line: 548, column: 5, scope: !452)
!489 = !DILocation(line: 546, scope: !452)
