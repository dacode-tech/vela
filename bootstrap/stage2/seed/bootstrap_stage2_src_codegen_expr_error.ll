; ModuleID = 'bootstrap/stage2/src/codegen/expr_error.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_error.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.2 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.is.null\00" }>
@.vstr.3 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.tag.gep\00" }>
@.vstr.4 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"prop.tag.null\00" }>
@.vstr.5 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"prop.tag.done\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.ptr\00" }>
@.vstr.7 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.tag.ptr\00" }>
@.vstr.8 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"prop.tag.i8\00" }>
@.vstr.9 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.tag.ext\00" }>
@.vstr.10 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"prop.tag.mask\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.tag\00" }>
@.vstr.12 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"prop.ptr2\00" }>
@.vstr.13 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"prop.is_ok\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"prop.ok\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.err\00" }>
@.vstr.16 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.pay.ptr\00" }>
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.payload\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.tag\00" }>
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"prop.is_ok\00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"prop.ok\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.err\00" }>
@.vstr.22 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.payload\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.25 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.is.null\00" }>
@.vstr.26 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.gep\00" }>
@.vstr.27 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.null\00" }>
@.vstr.28 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.done\00" }>
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.ptr\00" }>
@.vstr.30 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.ptr\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"fb.tag.i8\00" }>
@.vstr.32 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.ext\00" }>
@.vstr.33 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.mask\00" }>
@.vstr.34 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.tag\00" }>
@.vstr.35 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fb.ptr2\00" }>
@.vstr.36 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.is_ok\00" }>
@.vstr.37 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fb.ok\00" }>
@.vstr.38 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.fallback\00" }>
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.merge\00" }>
@.vstr.40 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.pay.ptr\00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.payload\00" }>
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.val\00" }>
@.vstr.43 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.tag\00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.is_ok\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fb.ok\00" }>
@.vstr.46 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.fallback\00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.merge\00" }>
@.vstr.48 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.payload\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.val\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"loc\00" }>
@.vstr.52 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__vela_test_set_loc\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sl\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sl\00" }>
@.vstr.55 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_eq\00" }>
@.vstr.56 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_eq_str\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqs\00" }>
@.vstr.58 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqs\00" }>
@.vstr.59 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_eq\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"aeq\00" }>
@.vstr.61 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_ne\00" }>
@.vstr.62 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_ne_str\00" }>
@.vstr.63 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"anes\00" }>
@.vstr.64 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"anes\00" }>
@.vstr.65 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_ne\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ane\00" }>
@.vstr.67 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"assert\00" }>
@.vstr.68 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_assert\00" }>
@.vstr.69 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"asrt\00" }>
@.vstr.70 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"expect\00" }>
@.vstr.71 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_expect\00" }>
@.vstr.72 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"exp\00" }>
@.vstr.73 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"assert_eq_i64\00" }>
@.vstr.74 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_eq\00" }>
@.vstr.75 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqi\00" }>
@.vstr.76 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"assert_true\00" }>
@.vstr.77 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_assert\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"at\00" }>
@.vstr.79 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"assert_contains\00" }>
@.vstr.80 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"__vela_test_assert_contains\00" }>
@.vstr.81 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"acnt\00" }>
@.vstr.82 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"acnt\00" }>
@.vstr.83 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_gt\00" }>
@.vstr.84 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_gt\00" }>
@.vstr.85 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"agt\00" }>
@.vstr.86 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_lt\00" }>
@.vstr.87 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_lt\00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"alt\00" }>
@.vstr.89 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_ge\00" }>
@.vstr.90 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_ge\00" }>
@.vstr.91 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"age\00" }>
@.vstr.92 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_le\00" }>
@.vstr.93 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_le\00" }>
@.vstr.94 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ale\00" }>
@.vstr.95 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fail\00" }>
@.vstr.96 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_test_fail\00" }>
@.vstr.97 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.98 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, ptr)

declare i64 @LLVMBuildAnd(i64, i64, i64, ptr)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildCall2(i64, i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildPhi(i64, i64, ptr)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, ptr)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

declare i64 @LLVMBuildZExt(i64, i64, i64, ptr)

declare i64 @LLVMBuildAShr(i64, i64, i64, ptr)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare void @vela_phi_add_incoming2(i64, i64, i64, i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare void @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMBuildGlobalStringPtr(i64, ptr, ptr)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, ptr)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @strlen(ptr)

declare i64 @abi_is_typed()

declare i64 @codegen_expr(ptr, ptr)

declare i1 @expr_is_string(ptr, ptr)

declare i64 @get_or_declare_fn(ptr, ptr, i64)

declare ptr @loc_num_str(i64)

declare i64 @codegen_target_ty_size(ptr)

define i64 @codegen_propagate(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %e = alloca ptr, align 8
  store ptr %1, ptr %e, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !39
  %e2 = load i64, ptr %e, align 8, !dbg !39
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !39
  %fget = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr), !dbg !39
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !39
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !39
  %call = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !39
  %val = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %val, align 8, !dbg !39
    #dbg_declare(ptr %val, !6, !DIExpression(), !40)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !41
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !41
  %fget6 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr5), !dbg !41
  %b = alloca i64, align 8, !dbg !41
  store i64 %fget6, ptr %b, align 8, !dbg !41
    #dbg_declare(ptr %b, !8, !DIExpression(), !42)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !43
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !43
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !43
  %fn_val = alloca i64, align 8, !dbg !43
  store i64 %fget9, ptr %fn_val, align 8, !dbg !43
    #dbg_declare(ptr %fn_val, !9, !DIExpression(), !44)
  %call10 = call i64 @abi_is_typed(), !dbg !43
  %ne = icmp ne i64 %call10, 0, !dbg !43
  %ne.i64 = zext i1 %ne to i64, !dbg !43
  %cond = trunc i64 %ne.i64 to i1, !dbg !43
  br i1 %cond, label %then, label %else, !dbg !43

then:                                             ; preds = %entry
  %enum_ty = alloca i64, align 8, !dbg !45
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !45
  %call12 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !45
  store i64 %call12, ptr %enum_ty, align 8, !dbg !45
    #dbg_declare(ptr %enum_ty, !10, !DIExpression(), !46)
  %enum_ty13 = load i64, ptr %enum_ty, align 8, !dbg !45
  %eq = icmp eq i64 %enum_ty13, 0, !dbg !45
  %eq.i64 = zext i1 %eq to i64, !dbg !45
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !45
  br i1 %cond14, label %then15, label %else16, !dbg !45

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else, %merge26
  %ifval108 = phi i64 [ 0, %merge26 ], [ 0, %else ], !dbg !47
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !48
  %a.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !48
  %call111 = call i64 @codegen_target_ty_size(ptr %a.ptr110), !dbg !48
  %call112 = call i64 @LLVMConstInt(i64 %call111, i64 255, i64 0), !dbg !48
  %mask = alloca i64, align 8, !dbg !48
  store i64 %call112, ptr %mask, align 8, !dbg !48
    #dbg_declare(ptr %mask, !31, !DIExpression(), !49)
  %call113 = call i64 @LLVMBuildAnd(i64 %fget6, i64 %call, i64 %call112, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !50
  %tag = alloca i64, align 8, !dbg !50
  store i64 %call113, ptr %tag, align 8, !dbg !50
    #dbg_declare(ptr %tag, !32, !DIExpression(), !51)
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !52
  %a.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !52
  %call116 = call i64 @codegen_target_ty_size(ptr %a.ptr115), !dbg !52
  %call117 = call i64 @LLVMConstInt(i64 %call116, i64 0, i64 0), !dbg !52
  %zero118 = alloca i64, align 8, !dbg !52
  store i64 %call117, ptr %zero118, align 8, !dbg !52
    #dbg_declare(ptr %zero118, !33, !DIExpression(), !53)
  %call119 = call i64 @LLVMBuildICmp(i64 %fget6, i64 32, i64 %call113, i64 %call117, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !54
  %cmp120 = alloca i64, align 8, !dbg !54
  store i64 %call119, ptr %cmp120, align 8, !dbg !54
    #dbg_declare(ptr %cmp120, !34, !DIExpression(), !55)
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !56
  %xm.ptr122 = inttoptr i64 %ctx121 to ptr, !dbg !56
  %fget123 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr122), !dbg !56
  %call124 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget123, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !56
  %ok_bb125 = alloca i64, align 8, !dbg !56
  store i64 %call124, ptr %ok_bb125, align 8, !dbg !56
    #dbg_declare(ptr %ok_bb125, !35, !DIExpression(), !57)
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !58
  %xm.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !58
  %fget128 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr127), !dbg !58
  %call129 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget128, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !58
  %err_bb130 = alloca i64, align 8, !dbg !58
  store i64 %call129, ptr %err_bb130, align 8, !dbg !58
    #dbg_declare(ptr %err_bb130, !36, !DIExpression(), !59)
  %call131 = call i64 @LLVMBuildCondBr(i64 %fget6, i64 %call119, i64 %call124, i64 %call129), !dbg !58
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call129), !dbg !58
  %call132 = call i64 @LLVMBuildRet(i64 %fget6, i64 %call), !dbg !58
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call124), !dbg !58
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !60
  %a.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !60
  %call135 = call i64 @codegen_target_ty_size(ptr %a.ptr134), !dbg !60
  %call136 = call i64 @LLVMConstInt(i64 %call135, i64 8, i64 0), !dbg !60
  %eight = alloca i64, align 8, !dbg !60
  store i64 %call136, ptr %eight, align 8, !dbg !60
    #dbg_declare(ptr %eight, !37, !DIExpression(), !61)
  %call137 = call i64 @LLVMBuildAShr(i64 %fget6, i64 %call, i64 %call136, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !62
  %payload = alloca i64, align 8, !dbg !62
  store i64 %call137, ptr %payload, align 8, !dbg !62
    #dbg_declare(ptr %payload, !38, !DIExpression(), !63)
  ret i64 %call137, !dbg !64

then15:                                           ; preds = %then
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !65
  %call19 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !65
  store i64 %call19, ptr %enum_ty, align 8, !dbg !65
  br label %merge17, !dbg !65

else16:                                           ; preds = %then
  br label %merge17, !dbg !65

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call19, %then15 ], [ 0, %else16 ], !dbg !65
  %enum_ty20 = load i64, ptr %enum_ty, align 8, !dbg !65
  %ne21 = icmp ne i64 %enum_ty20, 0, !dbg !65
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !65
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !65
  br i1 %cond23, label %then24, label %else25, !dbg !65

then24:                                           ; preds = %merge17
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !66
  %a.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !66
  %call29 = call i64 @codegen_target_ty_size(ptr %a.ptr28), !dbg !66
  %call30 = call i64 @LLVMConstInt(i64 %call29, i64 0, i64 0), !dbg !66
  %null_zero = alloca i64, align 8, !dbg !66
  store i64 %call30, ptr %null_zero, align 8, !dbg !66
    #dbg_declare(ptr %null_zero, !11, !DIExpression(), !67)
  %call31 = call i64 @LLVMBuildICmp(i64 %fget6, i64 32, i64 %call, i64 %call30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %is_null = alloca i64, align 8, !dbg !68
  store i64 %call31, ptr %is_null, align 8, !dbg !68
    #dbg_declare(ptr %is_null, !12, !DIExpression(), !69)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !70
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !70
  %fget34 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr33), !dbg !70
  %call35 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget34, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !70
  %gep_bb = alloca i64, align 8, !dbg !70
  store i64 %call35, ptr %gep_bb, align 8, !dbg !70
    #dbg_declare(ptr %gep_bb, !13, !DIExpression(), !71)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !72
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !72
  %fget38 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr37), !dbg !72
  %call39 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget38, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !72
  %null_bb = alloca i64, align 8, !dbg !72
  store i64 %call39, ptr %null_bb, align 8, !dbg !72
    #dbg_declare(ptr %null_bb, !14, !DIExpression(), !73)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !74
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !74
  %fget42 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr41), !dbg !74
  %call43 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget42, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !74
  %tag_done_bb = alloca i64, align 8, !dbg !74
  store i64 %call43, ptr %tag_done_bb, align 8, !dbg !74
    #dbg_declare(ptr %tag_done_bb, !15, !DIExpression(), !75)
  %call44 = call i64 @LLVMBuildCondBr(i64 %fget6, i64 %call31, i64 %call39, i64 %call35), !dbg !74
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call35), !dbg !74
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !76
  %xm.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !76
  %fget47 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr46), !dbg !76
  %call48 = call i64 @LLVMBuildIntToPtr(i64 %fget6, i64 %call, i64 %fget47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !76
  %val_ptr = alloca i64, align 8, !dbg !76
  store i64 %call48, ptr %val_ptr, align 8, !dbg !76
    #dbg_declare(ptr %val_ptr, !16, !DIExpression(), !77)
  %enum_ty49 = load i64, ptr %enum_ty, align 8, !dbg !78
  %call50 = call i64 @vela_build_struct_gep(i64 %fget6, i64 %enum_ty49, i64 %call48, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !78
  %tag_gep = alloca i64, align 8, !dbg !78
  store i64 %call50, ptr %tag_gep, align 8, !dbg !78
    #dbg_declare(ptr %tag_gep, !17, !DIExpression(), !79)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !80
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !80
  %fget53 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr52), !dbg !80
  %call54 = call i64 @LLVMBuildLoad2(i64 %fget6, i64 %fget53, i64 %call50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %tag_i8 = alloca i64, align 8, !dbg !80
  store i64 %call54, ptr %tag_i8, align 8, !dbg !80
    #dbg_declare(ptr %tag_i8, !18, !DIExpression(), !81)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !82
  %a.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !82
  %call57 = call i64 @codegen_target_ty_size(ptr %a.ptr56), !dbg !82
  %call58 = call i64 @LLVMBuildZExt(i64 %fget6, i64 %call54, i64 %call57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !82
  %tag_from_gep = alloca i64, align 8, !dbg !82
  store i64 %call58, ptr %tag_from_gep, align 8, !dbg !82
    #dbg_declare(ptr %tag_from_gep, !19, !DIExpression(), !83)
  %call59 = call i64 @LLVMBuildBr(i64 %fget6, i64 %call43), !dbg !82
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call39), !dbg !82
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !84
  %a.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !84
  %call62 = call i64 @codegen_target_ty_size(ptr %a.ptr61), !dbg !84
  %call63 = call i64 @LLVMConstInt(i64 %call62, i64 255, i64 0), !dbg !84
  %prop_mask = alloca i64, align 8, !dbg !84
  store i64 %call63, ptr %prop_mask, align 8, !dbg !84
    #dbg_declare(ptr %prop_mask, !20, !DIExpression(), !85)
  %call64 = call i64 @LLVMBuildAnd(i64 %fget6, i64 %call, i64 %call63, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !86
  %tag_from_mask = alloca i64, align 8, !dbg !86
  store i64 %call64, ptr %tag_from_mask, align 8, !dbg !86
    #dbg_declare(ptr %tag_from_mask, !21, !DIExpression(), !87)
  %call65 = call i64 @LLVMBuildBr(i64 %fget6, i64 %call43), !dbg !86
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call43), !dbg !86
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !88
  %a.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !88
  %call68 = call i64 @codegen_target_ty_size(ptr %a.ptr67), !dbg !88
  %call69 = call i64 @LLVMBuildPhi(i64 %fget6, i64 %call68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %ptag = alloca i64, align 8, !dbg !88
  store i64 %call69, ptr %ptag, align 8, !dbg !88
    #dbg_declare(ptr %ptag, !22, !DIExpression(), !89)
  call void @vela_phi_add_incoming2(i64 %call69, i64 %call58, i64 %call35, i64 %call64, i64 %call39), !dbg !88
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !90
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !90
  %fget72 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr71), !dbg !90
  %call73 = call i64 @LLVMBuildIntToPtr(i64 %fget6, i64 %call, i64 %fget72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !90
  %val_ptr2 = alloca i64, align 8, !dbg !90
  store i64 %call73, ptr %val_ptr2, align 8, !dbg !90
    #dbg_declare(ptr %val_ptr2, !23, !DIExpression(), !91)
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !92
  %a.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !92
  %call76 = call i64 @codegen_target_ty_size(ptr %a.ptr75), !dbg !92
  %call77 = call i64 @LLVMConstInt(i64 %call76, i64 0, i64 0), !dbg !92
  %zero = alloca i64, align 8, !dbg !92
  store i64 %call77, ptr %zero, align 8, !dbg !92
    #dbg_declare(ptr %zero, !24, !DIExpression(), !93)
  %call78 = call i64 @LLVMBuildICmp(i64 %fget6, i64 32, i64 %call69, i64 %call77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !94
  %cmp = alloca i64, align 8, !dbg !94
  store i64 %call78, ptr %cmp, align 8, !dbg !94
    #dbg_declare(ptr %cmp, !25, !DIExpression(), !95)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !96
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !96
  %fget81 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr80), !dbg !96
  %call82 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget81, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !96
  %ok_bb = alloca i64, align 8, !dbg !96
  store i64 %call82, ptr %ok_bb, align 8, !dbg !96
    #dbg_declare(ptr %ok_bb, !26, !DIExpression(), !97)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !98
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !98
  %fget85 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr84), !dbg !98
  %call86 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget85, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !98
  %err_bb = alloca i64, align 8, !dbg !98
  store i64 %call86, ptr %err_bb, align 8, !dbg !98
    #dbg_declare(ptr %err_bb, !27, !DIExpression(), !99)
  %call87 = call i64 @LLVMBuildCondBr(i64 %fget6, i64 %call78, i64 %call82, i64 %call86), !dbg !98
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call86), !dbg !98
  %call88 = call i64 @LLVMGlobalGetValueType(i64 %fget9), !dbg !100
  %fn_llvm_ty = alloca i64, align 8, !dbg !100
  store i64 %call88, ptr %fn_llvm_ty, align 8, !dbg !100
    #dbg_declare(ptr %fn_llvm_ty, !28, !DIExpression(), !101)
  %call89 = call i64 @LLVMGetReturnType(i64 %call88), !dbg !102
  %fn_ret_ty = alloca i64, align 8, !dbg !102
  store i64 %call89, ptr %fn_ret_ty, align 8, !dbg !102
    #dbg_declare(ptr %fn_ret_ty, !29, !DIExpression(), !103)
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !102
  %xm.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !102
  %fget92 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr91), !dbg !102
  %eq93 = icmp eq i64 %call89, %fget92, !dbg !102
  %eq.i6494 = zext i1 %eq93 to i64, !dbg !102
  %cond95 = trunc i64 %eq.i6494 to i1, !dbg !102
  br i1 %cond95, label %then96, label %else97, !dbg !102

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !47

merge26:                                          ; preds = %else25
  br label %merge, !dbg !47

then96:                                           ; preds = %then24
  %call99 = call i64 @LLVMBuildRet(i64 %fget6, i64 %call73), !dbg !102
  br label %merge98, !dbg !102

else97:                                           ; preds = %then24
  %call100 = call i64 @LLVMBuildRet(i64 %fget6, i64 %call), !dbg !102
  br label %merge98, !dbg !102

merge98:                                          ; preds = %else97, %then96
  %ifval101 = phi i64 [ %call99, %then96 ], [ %call100, %else97 ], !dbg !102
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call82), !dbg !102
  %enum_ty102 = load i64, ptr %enum_ty, align 8, !dbg !104
  %call103 = call i64 @vela_build_struct_gep(i64 %fget6, i64 %enum_ty102, i64 %call73, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !104
  %pay_gep = alloca i64, align 8, !dbg !104
  store i64 %call103, ptr %pay_gep, align 8, !dbg !104
    #dbg_declare(ptr %pay_gep, !30, !DIExpression(), !105)
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !47
  %a.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !47
  %call106 = call i64 @codegen_target_ty_size(ptr %a.ptr105), !dbg !47
  %call107 = call i64 @LLVMBuildLoad2(i64 %fget6, i64 %call106, i64 %call103, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !47
  ret i64 %call107, !dbg !47
}

declare i64 @PropagateExpr.__field_get_x(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

define i64 @codegen_fallback(ptr %0, ptr %1) !dbg !106 {
entry:
  %ctx = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %ctx, align 8, !dbg !64
  %e = alloca ptr, align 8, !dbg !64
  store ptr %1, ptr %e, align 8, !dbg !64
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !151
  %e2 = load i64, ptr %e, align 8, !dbg !151
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !151
  %fget = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr), !dbg !151
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !151
  %a.ptr3 = inttoptr i64 %fget to ptr, !dbg !151
  %call = call i64 @codegen_expr(ptr %a.ptr, ptr %a.ptr3), !dbg !151
  %val = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %val, align 8, !dbg !151
    #dbg_declare(ptr %val, !108, !DIExpression(), !152)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !153
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !153
  %fget6 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr5), !dbg !153
  %b = alloca i64, align 8, !dbg !153
  store i64 %fget6, ptr %b, align 8, !dbg !153
    #dbg_declare(ptr %b, !109, !DIExpression(), !154)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !155
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !155
  %fget9 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr8), !dbg !155
  %fn_val = alloca i64, align 8, !dbg !155
  store i64 %fget9, ptr %fn_val, align 8, !dbg !155
    #dbg_declare(ptr %fn_val, !110, !DIExpression(), !156)
  %call10 = call i64 @abi_is_typed(), !dbg !155
  %ne = icmp ne i64 %call10, 0, !dbg !155
  %ne.i64 = zext i1 %ne to i64, !dbg !155
  %cond = trunc i64 %ne.i64 to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %entry
  %enum_ty = alloca i64, align 8, !dbg !157
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !157
  %call12 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !157
  store i64 %call12, ptr %enum_ty, align 8, !dbg !157
    #dbg_declare(ptr %enum_ty, !111, !DIExpression(), !158)
  %enum_ty13 = load i64, ptr %enum_ty, align 8, !dbg !157
  %eq = icmp eq i64 %enum_ty13, 0, !dbg !157
  %eq.i64 = zext i1 %eq to i64, !dbg !157
  %cond14 = trunc i64 %eq.i64 to i1, !dbg !157
  br i1 %cond14, label %then15, label %else16, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !159

merge:                                            ; preds = %else, %merge26
  %ifval125 = phi i64 [ 0, %merge26 ], [ 0, %else ], !dbg !159
  %ctx126 = load i64, ptr %ctx, align 8, !dbg !160
  %a.ptr127 = inttoptr i64 %ctx126 to ptr, !dbg !160
  %call128 = call i64 @codegen_target_ty_size(ptr %a.ptr127), !dbg !160
  %call129 = call i64 @LLVMConstInt(i64 %call128, i64 255, i64 0), !dbg !160
  %mask = alloca i64, align 8, !dbg !160
  store i64 %call129, ptr %mask, align 8, !dbg !160
    #dbg_declare(ptr %mask, !137, !DIExpression(), !161)
  %call130 = call i64 @LLVMBuildAnd(i64 %fget6, i64 %call, i64 %call129, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !162
  %tag = alloca i64, align 8, !dbg !162
  store i64 %call130, ptr %tag, align 8, !dbg !162
    #dbg_declare(ptr %tag, !138, !DIExpression(), !163)
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !164
  %a.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !164
  %call133 = call i64 @codegen_target_ty_size(ptr %a.ptr132), !dbg !164
  %call134 = call i64 @LLVMConstInt(i64 %call133, i64 0, i64 0), !dbg !164
  %zero135 = alloca i64, align 8, !dbg !164
  store i64 %call134, ptr %zero135, align 8, !dbg !164
    #dbg_declare(ptr %zero135, !139, !DIExpression(), !165)
  %call136 = call i64 @LLVMBuildICmp(i64 %fget6, i64 32, i64 %call130, i64 %call134, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !166
  %cmp137 = alloca i64, align 8, !dbg !166
  store i64 %call136, ptr %cmp137, align 8, !dbg !166
    #dbg_declare(ptr %cmp137, !140, !DIExpression(), !167)
  %ctx138 = load i64, ptr %ctx, align 8, !dbg !168
  %xm.ptr139 = inttoptr i64 %ctx138 to ptr, !dbg !168
  %fget140 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr139), !dbg !168
  %call141 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget140, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !168
  %ok_bb142 = alloca i64, align 8, !dbg !168
  store i64 %call141, ptr %ok_bb142, align 8, !dbg !168
    #dbg_declare(ptr %ok_bb142, !141, !DIExpression(), !169)
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !170
  %fget145 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr144), !dbg !170
  %call146 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget145, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !170
  %fallback_bb147 = alloca i64, align 8, !dbg !170
  store i64 %call146, ptr %fallback_bb147, align 8, !dbg !170
    #dbg_declare(ptr %fallback_bb147, !142, !DIExpression(), !171)
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !172
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !172
  %fget150 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr149), !dbg !172
  %call151 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget150, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !172
  %merge_bb152 = alloca i64, align 8, !dbg !172
  store i64 %call151, ptr %merge_bb152, align 8, !dbg !172
    #dbg_declare(ptr %merge_bb152, !143, !DIExpression(), !173)
  %call153 = call i64 @LLVMBuildCondBr(i64 %fget6, i64 %call136, i64 %call141, i64 %call146), !dbg !172
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call141), !dbg !172
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !174
  %a.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !174
  %call156 = call i64 @codegen_target_ty_size(ptr %a.ptr155), !dbg !174
  %call157 = call i64 @LLVMConstInt(i64 %call156, i64 8, i64 0), !dbg !174
  %eight = alloca i64, align 8, !dbg !174
  store i64 %call157, ptr %eight, align 8, !dbg !174
    #dbg_declare(ptr %eight, !144, !DIExpression(), !175)
  %call158 = call i64 @LLVMBuildAShr(i64 %fget6, i64 %call, i64 %call157, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !176
  %payload159 = alloca i64, align 8, !dbg !176
  store i64 %call158, ptr %payload159, align 8, !dbg !176
    #dbg_declare(ptr %payload159, !145, !DIExpression(), !177)
  %call160 = call i64 @LLVMGetInsertBlock(i64 %fget6), !dbg !178
  %ok_exit161 = alloca i64, align 8, !dbg !178
  store i64 %call160, ptr %ok_exit161, align 8, !dbg !178
    #dbg_declare(ptr %ok_exit161, !146, !DIExpression(), !179)
  %call162 = call i64 @LLVMBuildBr(i64 %fget6, i64 %call151), !dbg !178
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call146), !dbg !178
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !180
  %e164 = load i64, ptr %e, align 8, !dbg !180
  %xm.ptr165 = inttoptr i64 %e164 to ptr, !dbg !180
  %fget166 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr165), !dbg !180
  %a.ptr167 = inttoptr i64 %ctx163 to ptr, !dbg !180
  %a.ptr168 = inttoptr i64 %fget166 to ptr, !dbg !180
  %call169 = call i64 @codegen_expr(ptr %a.ptr167, ptr %a.ptr168), !dbg !180
  %default_val170 = alloca i64, align 8, !dbg !180
  store i64 %call169, ptr %default_val170, align 8, !dbg !180
    #dbg_declare(ptr %default_val170, !147, !DIExpression(), !181)
  %call171 = call i64 @LLVMGetInsertBlock(i64 %fget6), !dbg !182
  %fb_exit172 = alloca i64, align 8, !dbg !182
  store i64 %call171, ptr %fb_exit172, align 8, !dbg !182
    #dbg_declare(ptr %fb_exit172, !148, !DIExpression(), !183)
  %call173 = call i64 @LLVMGetBasicBlockTerminator(i64 %call171), !dbg !184
  %ne174 = icmp ne i64 %call173, 0, !dbg !184
  %ne.i64175 = zext i1 %ne174 to i64, !dbg !184
  %fb_has_term176 = alloca i64, align 8, !dbg !184
  store i64 %ne.i64175, ptr %fb_has_term176, align 8, !dbg !184
    #dbg_declare(ptr %fb_has_term176, !149, !DIExpression(), !185)
  %not.cmp177 = icmp eq i64 %ne.i64175, 0, !dbg !184
  %not178 = zext i1 %not.cmp177 to i64, !dbg !184
  %cond179 = trunc i64 %not178 to i1, !dbg !184
  br i1 %cond179, label %then180, label %else181, !dbg !184

then15:                                           ; preds = %then
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !186
  %call19 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !186
  store i64 %call19, ptr %enum_ty, align 8, !dbg !186
  br label %merge17, !dbg !186

else16:                                           ; preds = %then
  br label %merge17, !dbg !186

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ %call19, %then15 ], [ 0, %else16 ], !dbg !186
  %enum_ty20 = load i64, ptr %enum_ty, align 8, !dbg !186
  %ne21 = icmp ne i64 %enum_ty20, 0, !dbg !186
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !186
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !186
  br i1 %cond23, label %then24, label %else25, !dbg !186

then24:                                           ; preds = %merge17
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !187
  %a.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !187
  %call29 = call i64 @codegen_target_ty_size(ptr %a.ptr28), !dbg !187
  %call30 = call i64 @LLVMConstInt(i64 %call29, i64 0, i64 0), !dbg !187
  %null_zero = alloca i64, align 8, !dbg !187
  store i64 %call30, ptr %null_zero, align 8, !dbg !187
    #dbg_declare(ptr %null_zero, !112, !DIExpression(), !188)
  %call31 = call i64 @LLVMBuildICmp(i64 %fget6, i64 32, i64 %call, i64 %call30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !189
  %is_null = alloca i64, align 8, !dbg !189
  store i64 %call31, ptr %is_null, align 8, !dbg !189
    #dbg_declare(ptr %is_null, !113, !DIExpression(), !190)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !191
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !191
  %fget34 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr33), !dbg !191
  %call35 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget34, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !191
  %gep_bb = alloca i64, align 8, !dbg !191
  store i64 %call35, ptr %gep_bb, align 8, !dbg !191
    #dbg_declare(ptr %gep_bb, !114, !DIExpression(), !192)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !193
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !193
  %fget38 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr37), !dbg !193
  %call39 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget38, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !193
  %null_bb = alloca i64, align 8, !dbg !193
  store i64 %call39, ptr %null_bb, align 8, !dbg !193
    #dbg_declare(ptr %null_bb, !115, !DIExpression(), !194)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !195
  %xm.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !195
  %fget42 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr41), !dbg !195
  %call43 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget42, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !195
  %tag_done_bb = alloca i64, align 8, !dbg !195
  store i64 %call43, ptr %tag_done_bb, align 8, !dbg !195
    #dbg_declare(ptr %tag_done_bb, !116, !DIExpression(), !196)
  %call44 = call i64 @LLVMBuildCondBr(i64 %fget6, i64 %call31, i64 %call39, i64 %call35), !dbg !195
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call35), !dbg !195
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !197
  %xm.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !197
  %fget47 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr46), !dbg !197
  %call48 = call i64 @LLVMBuildIntToPtr(i64 %fget6, i64 %call, i64 %fget47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !197
  %val_ptr = alloca i64, align 8, !dbg !197
  store i64 %call48, ptr %val_ptr, align 8, !dbg !197
    #dbg_declare(ptr %val_ptr, !117, !DIExpression(), !198)
  %enum_ty49 = load i64, ptr %enum_ty, align 8, !dbg !199
  %call50 = call i64 @vela_build_struct_gep(i64 %fget6, i64 %enum_ty49, i64 %call48, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !199
  %tag_gep = alloca i64, align 8, !dbg !199
  store i64 %call50, ptr %tag_gep, align 8, !dbg !199
    #dbg_declare(ptr %tag_gep, !118, !DIExpression(), !200)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !201
  %xm.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !201
  %fget53 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr52), !dbg !201
  %call54 = call i64 @LLVMBuildLoad2(i64 %fget6, i64 %fget53, i64 %call50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !201
  %tag_i8 = alloca i64, align 8, !dbg !201
  store i64 %call54, ptr %tag_i8, align 8, !dbg !201
    #dbg_declare(ptr %tag_i8, !119, !DIExpression(), !202)
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !203
  %a.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !203
  %call57 = call i64 @codegen_target_ty_size(ptr %a.ptr56), !dbg !203
  %call58 = call i64 @LLVMBuildZExt(i64 %fget6, i64 %call54, i64 %call57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !203
  %tag_from_gep = alloca i64, align 8, !dbg !203
  store i64 %call58, ptr %tag_from_gep, align 8, !dbg !203
    #dbg_declare(ptr %tag_from_gep, !120, !DIExpression(), !204)
  %call59 = call i64 @LLVMBuildBr(i64 %fget6, i64 %call43), !dbg !203
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call39), !dbg !203
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !205
  %a.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !205
  %call62 = call i64 @codegen_target_ty_size(ptr %a.ptr61), !dbg !205
  %call63 = call i64 @LLVMConstInt(i64 %call62, i64 255, i64 0), !dbg !205
  %fb_mask_val = alloca i64, align 8, !dbg !205
  store i64 %call63, ptr %fb_mask_val, align 8, !dbg !205
    #dbg_declare(ptr %fb_mask_val, !121, !DIExpression(), !206)
  %call64 = call i64 @LLVMBuildAnd(i64 %fget6, i64 %call, i64 %call63, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !207
  %tag_from_mask = alloca i64, align 8, !dbg !207
  store i64 %call64, ptr %tag_from_mask, align 8, !dbg !207
    #dbg_declare(ptr %tag_from_mask, !122, !DIExpression(), !208)
  %call65 = call i64 @LLVMBuildBr(i64 %fget6, i64 %call43), !dbg !207
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call43), !dbg !207
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !209
  %a.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !209
  %call68 = call i64 @codegen_target_ty_size(ptr %a.ptr67), !dbg !209
  %call69 = call i64 @LLVMBuildPhi(i64 %fget6, i64 %call68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !209
  %ftag = alloca i64, align 8, !dbg !209
  store i64 %call69, ptr %ftag, align 8, !dbg !209
    #dbg_declare(ptr %ftag, !123, !DIExpression(), !210)
  call void @vela_phi_add_incoming2(i64 %call69, i64 %call58, i64 %call35, i64 %call64, i64 %call39), !dbg !209
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !211
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !211
  %fget72 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr71), !dbg !211
  %call73 = call i64 @LLVMBuildIntToPtr(i64 %fget6, i64 %call, i64 %fget72, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !211
  %val_ptr2 = alloca i64, align 8, !dbg !211
  store i64 %call73, ptr %val_ptr2, align 8, !dbg !211
    #dbg_declare(ptr %val_ptr2, !124, !DIExpression(), !212)
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !213
  %a.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !213
  %call76 = call i64 @codegen_target_ty_size(ptr %a.ptr75), !dbg !213
  %call77 = call i64 @LLVMConstInt(i64 %call76, i64 0, i64 0), !dbg !213
  %zero = alloca i64, align 8, !dbg !213
  store i64 %call77, ptr %zero, align 8, !dbg !213
    #dbg_declare(ptr %zero, !125, !DIExpression(), !214)
  %call78 = call i64 @LLVMBuildICmp(i64 %fget6, i64 32, i64 %call69, i64 %call77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !215
  %cmp = alloca i64, align 8, !dbg !215
  store i64 %call78, ptr %cmp, align 8, !dbg !215
    #dbg_declare(ptr %cmp, !126, !DIExpression(), !216)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !217
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !217
  %fget81 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr80), !dbg !217
  %call82 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget81, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !217
  %ok_bb = alloca i64, align 8, !dbg !217
  store i64 %call82, ptr %ok_bb, align 8, !dbg !217
    #dbg_declare(ptr %ok_bb, !127, !DIExpression(), !218)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !219
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !219
  %fget85 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr84), !dbg !219
  %call86 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget85, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !219
  %fallback_bb = alloca i64, align 8, !dbg !219
  store i64 %call86, ptr %fallback_bb, align 8, !dbg !219
    #dbg_declare(ptr %fallback_bb, !128, !DIExpression(), !220)
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !221
  %xm.ptr88 = inttoptr i64 %ctx87 to ptr, !dbg !221
  %fget89 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr88), !dbg !221
  %call90 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget89, i64 %fget9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !221
  %merge_bb = alloca i64, align 8, !dbg !221
  store i64 %call90, ptr %merge_bb, align 8, !dbg !221
    #dbg_declare(ptr %merge_bb, !129, !DIExpression(), !222)
  %call91 = call i64 @LLVMBuildCondBr(i64 %fget6, i64 %call78, i64 %call82, i64 %call86), !dbg !221
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call82), !dbg !221
  %enum_ty92 = load i64, ptr %enum_ty, align 8, !dbg !223
  %call93 = call i64 @vela_build_struct_gep(i64 %fget6, i64 %enum_ty92, i64 %call73, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !223
  %pay_gep = alloca i64, align 8, !dbg !223
  store i64 %call93, ptr %pay_gep, align 8, !dbg !223
    #dbg_declare(ptr %pay_gep, !130, !DIExpression(), !224)
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !225
  %a.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !225
  %call96 = call i64 @codegen_target_ty_size(ptr %a.ptr95), !dbg !225
  %call97 = call i64 @LLVMBuildLoad2(i64 %fget6, i64 %call96, i64 %call93, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !225
  %payload = alloca i64, align 8, !dbg !225
  store i64 %call97, ptr %payload, align 8, !dbg !225
    #dbg_declare(ptr %payload, !131, !DIExpression(), !226)
  %call98 = call i64 @LLVMGetInsertBlock(i64 %fget6), !dbg !227
  %ok_exit = alloca i64, align 8, !dbg !227
  store i64 %call98, ptr %ok_exit, align 8, !dbg !227
    #dbg_declare(ptr %ok_exit, !132, !DIExpression(), !228)
  %call99 = call i64 @LLVMBuildBr(i64 %fget6, i64 %call90), !dbg !227
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call86), !dbg !227
  %ctx100 = load i64, ptr %ctx, align 8, !dbg !229
  %e101 = load i64, ptr %e, align 8, !dbg !229
  %xm.ptr102 = inttoptr i64 %e101 to ptr, !dbg !229
  %fget103 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr102), !dbg !229
  %a.ptr104 = inttoptr i64 %ctx100 to ptr, !dbg !229
  %a.ptr105 = inttoptr i64 %fget103 to ptr, !dbg !229
  %call106 = call i64 @codegen_expr(ptr %a.ptr104, ptr %a.ptr105), !dbg !229
  %default_val = alloca i64, align 8, !dbg !229
  store i64 %call106, ptr %default_val, align 8, !dbg !229
    #dbg_declare(ptr %default_val, !133, !DIExpression(), !230)
  %call107 = call i64 @LLVMGetInsertBlock(i64 %fget6), !dbg !231
  %fb_exit = alloca i64, align 8, !dbg !231
  store i64 %call107, ptr %fb_exit, align 8, !dbg !231
    #dbg_declare(ptr %fb_exit, !134, !DIExpression(), !232)
  %call108 = call i64 @LLVMGetBasicBlockTerminator(i64 %call107), !dbg !233
  %ne109 = icmp ne i64 %call108, 0, !dbg !233
  %ne.i64110 = zext i1 %ne109 to i64, !dbg !233
  %fb_has_term = alloca i64, align 8, !dbg !233
  store i64 %ne.i64110, ptr %fb_has_term, align 8, !dbg !233
    #dbg_declare(ptr %fb_has_term, !135, !DIExpression(), !234)
  %not.cmp = icmp eq i64 %ne.i64110, 0, !dbg !233
  %not = zext i1 %not.cmp to i64, !dbg !233
  %cond111 = trunc i64 %not to i1, !dbg !233
  br i1 %cond111, label %then112, label %else113, !dbg !233

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !159

merge26:                                          ; preds = %else25
  br label %merge, !dbg !159

then112:                                          ; preds = %then24
  %call115 = call i64 @LLVMBuildBr(i64 %fget6, i64 %call90), !dbg !233
  br label %merge114, !dbg !233

else113:                                          ; preds = %then24
  br label %merge114, !dbg !233

merge114:                                         ; preds = %else113, %then112
  %ifval116 = phi i64 [ %call115, %then112 ], [ 0, %else113 ], !dbg !233
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call90), !dbg !233
  %cond117 = trunc i64 %ne.i64110 to i1, !dbg !233
  br i1 %cond117, label %then118, label %else119, !dbg !233

then118:                                          ; preds = %merge114
  ret i64 %call97, !dbg !235

else119:                                          ; preds = %merge114
  br label %merge120, !dbg !235

merge120:                                         ; preds = %else119
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !236
  %a.ptr122 = inttoptr i64 %ctx121 to ptr, !dbg !236
  %call123 = call i64 @codegen_target_ty_size(ptr %a.ptr122), !dbg !236
  %call124 = call i64 @LLVMBuildPhi(i64 %fget6, i64 %call123, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !236
  %phi = alloca i64, align 8, !dbg !236
  store i64 %call124, ptr %phi, align 8, !dbg !236
    #dbg_declare(ptr %phi, !136, !DIExpression(), !237)
  call void @vela_phi_add_incoming2(i64 %call124, i64 %call97, i64 %call98, i64 %call106, i64 %call107), !dbg !236
  ret i64 %call124, !dbg !159

then180:                                          ; preds = %merge
  %call183 = call i64 @LLVMBuildBr(i64 %fget6, i64 %call151), !dbg !184
  br label %merge182, !dbg !184

else181:                                          ; preds = %merge
  br label %merge182, !dbg !184

merge182:                                         ; preds = %else181, %then180
  %ifval184 = phi i64 [ %call183, %then180 ], [ 0, %else181 ], !dbg !184
  call void @LLVMPositionBuilderAtEnd(i64 %fget6, i64 %call151), !dbg !184
  %cond185 = trunc i64 %ne.i64175 to i1, !dbg !184
  br i1 %cond185, label %then186, label %else187, !dbg !184

then186:                                          ; preds = %merge182
  ret i64 %call158, !dbg !238

else187:                                          ; preds = %merge182
  br label %merge188, !dbg !238

merge188:                                         ; preds = %else187
  %ctx189 = load i64, ptr %ctx, align 8, !dbg !239
  %a.ptr190 = inttoptr i64 %ctx189 to ptr, !dbg !239
  %call191 = call i64 @codegen_target_ty_size(ptr %a.ptr190), !dbg !239
  %call192 = call i64 @LLVMBuildPhi(i64 %fget6, i64 %call191, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !239
  %phi193 = alloca i64, align 8, !dbg !239
  store i64 %call192, ptr %phi193, align 8, !dbg !239
    #dbg_declare(ptr %phi193, !150, !DIExpression(), !240)
  call void @vela_phi_add_incoming2(i64 %call192, i64 %call158, i64 %call160, i64 %call169, i64 %call171), !dbg !239
  ret i64 %call192, !dbg !241
}

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

define void @emit_test_loc(ptr %0, ptr %1) !dbg !242 {
entry:
  %ctx = alloca ptr, align 8, !dbg !241
  store ptr %0, ptr %ctx, align 8, !dbg !241
  %e = alloca ptr, align 8, !dbg !241
  store ptr %1, ptr %e, align 8, !dbg !241
  %e1 = load i64, ptr %e, align 8, !dbg !253
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !253
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !253
  %call = call i64 @pos_file(i64 %fget), !dbg !253
  %file = alloca i64, align 8, !dbg !253
  store i64 %call, ptr %file, align 8, !dbg !253
    #dbg_declare(ptr %file, !244, !DIExpression(), !254)
  %e2 = load i64, ptr %e, align 8, !dbg !255
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !255
  %fget4 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr3), !dbg !255
  %call5 = call i64 @pos_line(i64 %fget4), !dbg !255
  %line = alloca i64, align 8, !dbg !255
  store i64 %call5, ptr %line, align 8, !dbg !255
    #dbg_declare(ptr %line, !245, !DIExpression(), !256)
  %call6 = call ptr @loc_num_str(i64 %call5), !dbg !257
  %r.nat = ptrtoint ptr %call6 to i64, !dbg !257
  %a.ptr = inttoptr i64 %call to ptr, !dbg !257
  %a.ptr7 = inttoptr i64 %r.nat to ptr, !dbg !257
  %call8 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), ptr %a.ptr7), !dbg !257
  %r.nat9 = ptrtoint ptr %call8 to i64, !dbg !257
  %loc_str = alloca i64, align 8, !dbg !257
  store i64 %r.nat9, ptr %loc_str, align 8, !dbg !257
    #dbg_declare(ptr %loc_str, !246, !DIExpression(), !258)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !259
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !259
  %fget12 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr11), !dbg !259
  %a.ptr13 = inttoptr i64 %r.nat9 to ptr, !dbg !259
  %call14 = call i64 @LLVMBuildGlobalStringPtr(i64 %fget12, ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !259
  %loc_ptr = alloca i64, align 8, !dbg !259
  store i64 %call14, ptr %loc_ptr, align 8, !dbg !259
    #dbg_declare(ptr %loc_ptr, !247, !DIExpression(), !260)
  %loc_args = alloca i64, align 8, !dbg !261
  %call15 = call i64 @List.new(), !dbg !261
  store i64 %call15, ptr %loc_args, align 8, !dbg !261
    #dbg_declare(ptr %loc_args, !248, !DIExpression(), !262)
  %loc_args16 = load i64, ptr %loc_args, align 8, !dbg !261
  %call17 = call i64 @List.push(i64 %loc_args16, i64 %call14), !dbg !261
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !263
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !263
  %call20 = call i64 @get_or_declare_fn(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !263
  %set_loc = alloca i64, align 8, !dbg !263
  store i64 %call20, ptr %set_loc, align 8, !dbg !263
    #dbg_declare(ptr %set_loc, !249, !DIExpression(), !264)
  %call21 = call i64 @abi_is_typed(), !dbg !263
  %ne = icmp ne i64 %call21, 0, !dbg !263
  %ne.i64 = zext i1 %ne to i64, !dbg !263
  %cond = trunc i64 %ne.i64 to i1, !dbg !263
  br i1 %cond, label %then, label %else, !dbg !263

then:                                             ; preds = %entry
  %ptypes = alloca i64, align 8, !dbg !265
  %call22 = call i64 @List.new(), !dbg !265
  store i64 %call22, ptr %ptypes, align 8, !dbg !265
    #dbg_declare(ptr %ptypes, !250, !DIExpression(), !266)
  %ptypes23 = load i64, ptr %ptypes, align 8, !dbg !265
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !265
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !265
  %fget26 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr25), !dbg !265
  %call27 = call i64 @List.push(i64 %ptypes23, i64 %fget26), !dbg !265
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !267
  %a.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !267
  %call30 = call i64 @codegen_target_ty_size(ptr %a.ptr29), !dbg !267
  %ptypes31 = load i64, ptr %ptypes, align 8, !dbg !267
  %call32 = call i64 @vela_make_fn_type_typed(i64 %call30, i64 %ptypes31, i64 0), !dbg !267
  %ft = alloca i64, align 8, !dbg !267
  store i64 %call32, ptr %ft, align 8, !dbg !267
    #dbg_declare(ptr %ft, !251, !DIExpression(), !268)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !267
  %xm.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !267
  %fget35 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr34), !dbg !267
  %loc_args36 = load i64, ptr %loc_args, align 8, !dbg !267
  %call37 = call i64 @vela_build_call(i64 %fget35, i64 %call32, i64 %call20, i64 %loc_args36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !267
  br label %merge, !dbg !267

else:                                             ; preds = %entry
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !269
  %a.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !269
  %call40 = call i64 @codegen_target_ty_size(ptr %a.ptr39), !dbg !269
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !269
  %a.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !269
  %call43 = call i64 @codegen_target_ty_size(ptr %a.ptr42), !dbg !269
  %call44 = call i64 @vela_make_fn_type_i64(i64 %call40, i64 %call43, i64 1, i64 0), !dbg !269
  %fn_ty = alloca i64, align 8, !dbg !269
  store i64 %call44, ptr %fn_ty, align 8, !dbg !269
    #dbg_declare(ptr %fn_ty, !252, !DIExpression(), !270)
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !269
  %xm.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !269
  %fget47 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr46), !dbg !269
  %loc_args48 = load i64, ptr %loc_args, align 8, !dbg !269
  %call49 = call i64 @vela_build_call(i64 %fget47, i64 %call44, i64 %call20, i64 %loc_args48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !269
  br label %merge, !dbg !269

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call37, %then ], [ %call49, %else ], !dbg !269
  ret void, !dbg !269
}

declare i64 @pos_file(i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare i64 @pos_line(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @try_rewrite_test_assert(ptr %0, ptr %1) !dbg !271 {
entry:
  %ctx = alloca ptr, align 8, !dbg !269
  store ptr %0, ptr %ctx, align 8, !dbg !269
  %e = alloca ptr, align 8, !dbg !269
  store ptr %1, ptr %e, align 8, !dbg !269
  %NOT_TEST_ASSERT = alloca i64, align 8, !dbg !347
  store i64 -2, ptr %NOT_TEST_ASSERT, align 8, !dbg !347
    #dbg_declare(ptr %NOT_TEST_ASSERT, !273, !DIExpression(), !348)
  %e1 = load i64, ptr %e, align 8, !dbg !347
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !347
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !347
  %match.res = alloca i64, align 8, !dbg !347
  store i64 0, ptr %match.res, align 8, !dbg !347
  %is.null = icmp eq i64 %fget, 0, !dbg !347
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !347

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !347
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !347
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !347
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !347
  br label %tag.done, !dbg !347

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !347
  br label %tag.done, !dbg !347

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !347
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !347
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !347
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !347
  %ctag = zext i8 %ctag.i8 to i64, !dbg !347
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !347
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !347

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !349
  ret i64 -2, !dbg !350

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !347
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !347
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !347
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !351
  %fn_name = alloca i64, align 8, !dbg !351
  store i64 %call, ptr %fn_name, align 8, !dbg !351
    #dbg_declare(ptr %fn_name, !274, !DIExpression(), !352)
  %e2 = load i64, ptr %e, align 8, !dbg !353
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !353
  %fget4 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr3), !dbg !353
  %args = alloca i64, align 8, !dbg !353
  store i64 %fget4, ptr %args, align 8, !dbg !353
    #dbg_declare(ptr %args, !275, !DIExpression(), !354)
  %call5 = call i64 @List.len(i64 %fget4), !dbg !355
  %arg_count = alloca i64, align 8, !dbg !355
  store i64 %call5, ptr %arg_count, align 8, !dbg !355
    #dbg_declare(ptr %arg_count, !276, !DIExpression(), !356)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !355
  %and.l = trunc i64 %streq to i1, !dbg !355
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !355

match.next:                                       ; preds = %tag.done
  br label %match.arm745, !dbg !357

and.rhs:                                          ; preds = %match.arm
  %eq = icmp eq i64 %call5, 2, !dbg !355
  %eq.i64 = zext i1 %eq to i64, !dbg !355
  %and.r = trunc i64 %eq.i64 to i1, !dbg !355
  br label %and.merge, !dbg !355

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %eq.i64, %and.rhs ], !dbg !355
  %cond = trunc i64 %and to i1, !dbg !355
  br i1 %cond, label %then, label %else, !dbg !355

then:                                             ; preds = %and.merge
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !358
  %idx = call i64 @List.__index(i64 %fget4, i64 0), !dbg !358
  %a.ptr = inttoptr i64 %ctx6 to ptr, !dbg !358
  %a.ptr7 = inttoptr i64 %idx to ptr, !dbg !358
  %call8 = call i1 @expr_is_string(ptr %a.ptr, ptr %a.ptr7), !dbg !358
  %p.nat = zext i1 %call8 to i64, !dbg !358
  %or.l = trunc i64 %p.nat to i1, !dbg !358
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !358

else:                                             ; preds = %and.merge
  br label %merge, !dbg !359

merge:                                            ; preds = %else
  %streq96 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !359
  %and.l97 = trunc i64 %streq96 to i1, !dbg !359
  br i1 %and.l97, label %and.rhs98, label %and.merge99, !dbg !359

or.rhs:                                           ; preds = %then
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !358
  %idx10 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !358
  %a.ptr11 = inttoptr i64 %ctx9 to ptr, !dbg !358
  %a.ptr12 = inttoptr i64 %idx10 to ptr, !dbg !358
  %call13 = call i1 @expr_is_string(ptr %a.ptr11, ptr %a.ptr12), !dbg !358
  %p.nat14 = zext i1 %call13 to i64, !dbg !358
  br label %or.merge, !dbg !358

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %p.nat14, %or.rhs ], !dbg !358
  %is_str = alloca i64, align 8, !dbg !358
  store i64 %or, ptr %is_str, align 8, !dbg !358
    #dbg_declare(ptr %is_str, !277, !DIExpression(), !360)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !361
  %idx16 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !361
  %a.ptr17 = inttoptr i64 %ctx15 to ptr, !dbg !361
  %a.ptr18 = inttoptr i64 %idx16 to ptr, !dbg !361
  %call19 = call i64 @codegen_expr(ptr %a.ptr17, ptr %a.ptr18), !dbg !361
  %a = alloca i64, align 8, !dbg !361
  store i64 %call19, ptr %a, align 8, !dbg !361
    #dbg_declare(ptr %a, !278, !DIExpression(), !362)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !363
  %idx21 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !363
  %a.ptr22 = inttoptr i64 %ctx20 to ptr, !dbg !363
  %a.ptr23 = inttoptr i64 %idx21 to ptr, !dbg !363
  %call24 = call i64 @codegen_expr(ptr %a.ptr22, ptr %a.ptr23), !dbg !363
  %b = alloca i64, align 8, !dbg !363
  store i64 %call24, ptr %b, align 8, !dbg !363
    #dbg_declare(ptr %b, !279, !DIExpression(), !364)
  %avals = alloca i64, align 8, !dbg !365
  %call25 = call i64 @List.new(), !dbg !365
  store i64 %call25, ptr %avals, align 8, !dbg !365
    #dbg_declare(ptr %avals, !280, !DIExpression(), !366)
  %avals26 = load i64, ptr %avals, align 8, !dbg !365
  %call27 = call i64 @List.push(i64 %avals26, i64 %call19), !dbg !365
  %avals28 = load i64, ptr %avals, align 8, !dbg !365
  %call29 = call i64 @List.push(i64 %avals28, i64 %call24), !dbg !365
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !365
  %e31 = load i64, ptr %e, align 8, !dbg !365
  %a.ptr32 = inttoptr i64 %ctx30 to ptr, !dbg !365
  %a.ptr33 = inttoptr i64 %e31 to ptr, !dbg !365
  call void @emit_test_loc(ptr %a.ptr32, ptr %a.ptr33), !dbg !365
  %cond34 = trunc i64 %or to i1, !dbg !365
  br i1 %cond34, label %then35, label %else36, !dbg !365

then35:                                           ; preds = %or.merge
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !367
  %a.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !367
  %call40 = call i64 @get_or_declare_fn(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !367
  %rt = alloca i64, align 8, !dbg !367
  store i64 %call40, ptr %rt, align 8, !dbg !367
    #dbg_declare(ptr %rt, !281, !DIExpression(), !368)
  %call41 = call i64 @abi_is_typed(), !dbg !367
  %ne = icmp ne i64 %call41, 0, !dbg !367
  %ne.i64 = zext i1 %ne to i64, !dbg !367
  %cond42 = trunc i64 %ne.i64 to i1, !dbg !367
  br i1 %cond42, label %then43, label %else44, !dbg !367

else36:                                           ; preds = %or.merge
  br label %merge37, !dbg !369

merge37:                                          ; preds = %else36
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !370
  %a.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !370
  %call81 = call i64 @codegen_target_ty_size(ptr %a.ptr80), !dbg !370
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !370
  %a.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !370
  %call84 = call i64 @codegen_target_ty_size(ptr %a.ptr83), !dbg !370
  %call85 = call i64 @vela_make_fn_type_i64(i64 %call81, i64 %call84, i64 2, i64 0), !dbg !370
  %fn_ty86 = alloca i64, align 8, !dbg !370
  store i64 %call85, ptr %fn_ty86, align 8, !dbg !370
    #dbg_declare(ptr %fn_ty86, !285, !DIExpression(), !371)
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !372
  %a.ptr88 = inttoptr i64 %ctx87 to ptr, !dbg !372
  %call89 = call i64 @get_or_declare_fn(ptr %a.ptr88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !372
  %rt90 = alloca i64, align 8, !dbg !372
  store i64 %call89, ptr %rt90, align 8, !dbg !372
    #dbg_declare(ptr %rt90, !286, !DIExpression(), !373)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !359
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !359
  %fget93 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr92), !dbg !359
  %avals94 = load i64, ptr %avals, align 8, !dbg !359
  %call95 = call i64 @vela_build_call(i64 %fget93, i64 %call85, i64 %call89, i64 %avals94, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !359
  ret i64 %call95, !dbg !359

then43:                                           ; preds = %then35
  %str_ptypes = alloca i64, align 8, !dbg !374
  %call46 = call i64 @List.new(), !dbg !374
  store i64 %call46, ptr %str_ptypes, align 8, !dbg !374
    #dbg_declare(ptr %str_ptypes, !282, !DIExpression(), !375)
  %str_ptypes47 = load i64, ptr %str_ptypes, align 8, !dbg !374
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !374
  %xm.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !374
  %fget50 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr49), !dbg !374
  %call51 = call i64 @List.push(i64 %str_ptypes47, i64 %fget50), !dbg !374
  %str_ptypes52 = load i64, ptr %str_ptypes, align 8, !dbg !374
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !374
  %xm.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !374
  %fget55 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr54), !dbg !374
  %call56 = call i64 @List.push(i64 %str_ptypes52, i64 %fget55), !dbg !374
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !376
  %a.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !376
  %call59 = call i64 @codegen_target_ty_size(ptr %a.ptr58), !dbg !376
  %str_ptypes60 = load i64, ptr %str_ptypes, align 8, !dbg !376
  %call61 = call i64 @vela_make_fn_type_typed(i64 %call59, i64 %str_ptypes60, i64 0), !dbg !376
  %str_fn_ty = alloca i64, align 8, !dbg !376
  store i64 %call61, ptr %str_fn_ty, align 8, !dbg !376
    #dbg_declare(ptr %str_fn_ty, !283, !DIExpression(), !377)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !378
  %xm.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !378
  %fget64 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr63), !dbg !378
  %avals65 = load i64, ptr %avals, align 8, !dbg !378
  %call66 = call i64 @vela_build_call(i64 %fget64, i64 %call61, i64 %call40, i64 %avals65, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !378
  ret i64 %call66, !dbg !378

else44:                                           ; preds = %then35
  br label %merge45, !dbg !378

merge45:                                          ; preds = %else44
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !379
  %a.ptr68 = inttoptr i64 %ctx67 to ptr, !dbg !379
  %call69 = call i64 @codegen_target_ty_size(ptr %a.ptr68), !dbg !379
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !379
  %a.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !379
  %call72 = call i64 @codegen_target_ty_size(ptr %a.ptr71), !dbg !379
  %call73 = call i64 @vela_make_fn_type_i64(i64 %call69, i64 %call72, i64 2, i64 0), !dbg !379
  %fn_ty = alloca i64, align 8, !dbg !379
  store i64 %call73, ptr %fn_ty, align 8, !dbg !379
    #dbg_declare(ptr %fn_ty, !284, !DIExpression(), !380)
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !369
  %xm.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !369
  %fget76 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr75), !dbg !369
  %avals77 = load i64, ptr %avals, align 8, !dbg !369
  %call78 = call i64 @vela_build_call(i64 %fget76, i64 %call73, i64 %call40, i64 %avals77, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !369
  ret i64 %call78, !dbg !369

and.rhs98:                                        ; preds = %merge
  %eq100 = icmp eq i64 %call5, 2, !dbg !359
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !359
  %and.r102 = trunc i64 %eq.i64101 to i1, !dbg !359
  br label %and.merge99, !dbg !359

and.merge99:                                      ; preds = %and.rhs98, %merge
  %and103 = phi i64 [ 0, %merge ], [ %eq.i64101, %and.rhs98 ], !dbg !359
  %cond104 = trunc i64 %and103 to i1, !dbg !359
  br i1 %cond104, label %then105, label %else106, !dbg !359

then105:                                          ; preds = %and.merge99
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !381
  %idx109 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !381
  %a.ptr110 = inttoptr i64 %ctx108 to ptr, !dbg !381
  %a.ptr111 = inttoptr i64 %idx109 to ptr, !dbg !381
  %call112 = call i1 @expr_is_string(ptr %a.ptr110, ptr %a.ptr111), !dbg !381
  %p.nat113 = zext i1 %call112 to i64, !dbg !381
  %or.l114 = trunc i64 %p.nat113 to i1, !dbg !381
  br i1 %or.l114, label %or.merge116, label %or.rhs115, !dbg !381

else106:                                          ; preds = %and.merge99
  br label %merge107, !dbg !382

merge107:                                         ; preds = %else106
  %streq215 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !382
  %and.l216 = trunc i64 %streq215 to i1, !dbg !382
  br i1 %and.l216, label %and.rhs217, label %and.merge218, !dbg !382

or.rhs115:                                        ; preds = %then105
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !381
  %idx118 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !381
  %a.ptr119 = inttoptr i64 %ctx117 to ptr, !dbg !381
  %a.ptr120 = inttoptr i64 %idx118 to ptr, !dbg !381
  %call121 = call i1 @expr_is_string(ptr %a.ptr119, ptr %a.ptr120), !dbg !381
  %p.nat122 = zext i1 %call121 to i64, !dbg !381
  br label %or.merge116, !dbg !381

or.merge116:                                      ; preds = %or.rhs115, %then105
  %or123 = phi i64 [ 1, %then105 ], [ %p.nat122, %or.rhs115 ], !dbg !381
  %is_str124 = alloca i64, align 8, !dbg !381
  store i64 %or123, ptr %is_str124, align 8, !dbg !381
    #dbg_declare(ptr %is_str124, !287, !DIExpression(), !383)
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !384
  %idx126 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !384
  %a.ptr127 = inttoptr i64 %ctx125 to ptr, !dbg !384
  %a.ptr128 = inttoptr i64 %idx126 to ptr, !dbg !384
  %call129 = call i64 @codegen_expr(ptr %a.ptr127, ptr %a.ptr128), !dbg !384
  %a130 = alloca i64, align 8, !dbg !384
  store i64 %call129, ptr %a130, align 8, !dbg !384
    #dbg_declare(ptr %a130, !288, !DIExpression(), !385)
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !386
  %idx132 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !386
  %a.ptr133 = inttoptr i64 %ctx131 to ptr, !dbg !386
  %a.ptr134 = inttoptr i64 %idx132 to ptr, !dbg !386
  %call135 = call i64 @codegen_expr(ptr %a.ptr133, ptr %a.ptr134), !dbg !386
  %b136 = alloca i64, align 8, !dbg !386
  store i64 %call135, ptr %b136, align 8, !dbg !386
    #dbg_declare(ptr %b136, !289, !DIExpression(), !387)
  %avals137 = alloca i64, align 8, !dbg !388
  %call138 = call i64 @List.new(), !dbg !388
  store i64 %call138, ptr %avals137, align 8, !dbg !388
    #dbg_declare(ptr %avals137, !290, !DIExpression(), !389)
  %avals139 = load i64, ptr %avals137, align 8, !dbg !388
  %call140 = call i64 @List.push(i64 %avals139, i64 %call129), !dbg !388
  %avals141 = load i64, ptr %avals137, align 8, !dbg !388
  %call142 = call i64 @List.push(i64 %avals141, i64 %call135), !dbg !388
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !388
  %e144 = load i64, ptr %e, align 8, !dbg !388
  %a.ptr145 = inttoptr i64 %ctx143 to ptr, !dbg !388
  %a.ptr146 = inttoptr i64 %e144 to ptr, !dbg !388
  call void @emit_test_loc(ptr %a.ptr145, ptr %a.ptr146), !dbg !388
  %cond147 = trunc i64 %or123 to i1, !dbg !388
  br i1 %cond147, label %then148, label %else149, !dbg !388

then148:                                          ; preds = %or.merge116
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !390
  %a.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !390
  %call153 = call i64 @get_or_declare_fn(ptr %a.ptr152, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !390
  %rt154 = alloca i64, align 8, !dbg !390
  store i64 %call153, ptr %rt154, align 8, !dbg !390
    #dbg_declare(ptr %rt154, !291, !DIExpression(), !391)
  %call155 = call i64 @abi_is_typed(), !dbg !390
  %ne156 = icmp ne i64 %call155, 0, !dbg !390
  %ne.i64157 = zext i1 %ne156 to i64, !dbg !390
  %cond158 = trunc i64 %ne.i64157 to i1, !dbg !390
  br i1 %cond158, label %then159, label %else160, !dbg !390

else149:                                          ; preds = %or.merge116
  br label %merge150, !dbg !392

merge150:                                         ; preds = %else149
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !393
  %a.ptr199 = inttoptr i64 %ctx198 to ptr, !dbg !393
  %call200 = call i64 @codegen_target_ty_size(ptr %a.ptr199), !dbg !393
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !393
  %a.ptr202 = inttoptr i64 %ctx201 to ptr, !dbg !393
  %call203 = call i64 @codegen_target_ty_size(ptr %a.ptr202), !dbg !393
  %call204 = call i64 @vela_make_fn_type_i64(i64 %call200, i64 %call203, i64 2, i64 0), !dbg !393
  %fn_ty205 = alloca i64, align 8, !dbg !393
  store i64 %call204, ptr %fn_ty205, align 8, !dbg !393
    #dbg_declare(ptr %fn_ty205, !295, !DIExpression(), !394)
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !395
  %a.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !395
  %call208 = call i64 @get_or_declare_fn(ptr %a.ptr207, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !395
  %rt209 = alloca i64, align 8, !dbg !395
  store i64 %call208, ptr %rt209, align 8, !dbg !395
    #dbg_declare(ptr %rt209, !296, !DIExpression(), !396)
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !382
  %xm.ptr211 = inttoptr i64 %ctx210 to ptr, !dbg !382
  %fget212 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr211), !dbg !382
  %avals213 = load i64, ptr %avals137, align 8, !dbg !382
  %call214 = call i64 @vela_build_call(i64 %fget212, i64 %call204, i64 %call208, i64 %avals213, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !382
  ret i64 %call214, !dbg !382

then159:                                          ; preds = %then148
  %str_ptypes162 = alloca i64, align 8, !dbg !397
  %call163 = call i64 @List.new(), !dbg !397
  store i64 %call163, ptr %str_ptypes162, align 8, !dbg !397
    #dbg_declare(ptr %str_ptypes162, !292, !DIExpression(), !398)
  %str_ptypes164 = load i64, ptr %str_ptypes162, align 8, !dbg !397
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !397
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !397
  %fget167 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr166), !dbg !397
  %call168 = call i64 @List.push(i64 %str_ptypes164, i64 %fget167), !dbg !397
  %str_ptypes169 = load i64, ptr %str_ptypes162, align 8, !dbg !397
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !397
  %xm.ptr171 = inttoptr i64 %ctx170 to ptr, !dbg !397
  %fget172 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr171), !dbg !397
  %call173 = call i64 @List.push(i64 %str_ptypes169, i64 %fget172), !dbg !397
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !399
  %a.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !399
  %call176 = call i64 @codegen_target_ty_size(ptr %a.ptr175), !dbg !399
  %str_ptypes177 = load i64, ptr %str_ptypes162, align 8, !dbg !399
  %call178 = call i64 @vela_make_fn_type_typed(i64 %call176, i64 %str_ptypes177, i64 0), !dbg !399
  %str_fn_ty179 = alloca i64, align 8, !dbg !399
  store i64 %call178, ptr %str_fn_ty179, align 8, !dbg !399
    #dbg_declare(ptr %str_fn_ty179, !293, !DIExpression(), !400)
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !401
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !401
  %fget182 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr181), !dbg !401
  %avals183 = load i64, ptr %avals137, align 8, !dbg !401
  %call184 = call i64 @vela_build_call(i64 %fget182, i64 %call178, i64 %call153, i64 %avals183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !401
  ret i64 %call184, !dbg !401

else160:                                          ; preds = %then148
  br label %merge161, !dbg !401

merge161:                                         ; preds = %else160
  %ctx185 = load i64, ptr %ctx, align 8, !dbg !402
  %a.ptr186 = inttoptr i64 %ctx185 to ptr, !dbg !402
  %call187 = call i64 @codegen_target_ty_size(ptr %a.ptr186), !dbg !402
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !402
  %a.ptr189 = inttoptr i64 %ctx188 to ptr, !dbg !402
  %call190 = call i64 @codegen_target_ty_size(ptr %a.ptr189), !dbg !402
  %call191 = call i64 @vela_make_fn_type_i64(i64 %call187, i64 %call190, i64 2, i64 0), !dbg !402
  %fn_ty192 = alloca i64, align 8, !dbg !402
  store i64 %call191, ptr %fn_ty192, align 8, !dbg !402
    #dbg_declare(ptr %fn_ty192, !294, !DIExpression(), !403)
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !392
  %xm.ptr194 = inttoptr i64 %ctx193 to ptr, !dbg !392
  %fget195 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr194), !dbg !392
  %avals196 = load i64, ptr %avals137, align 8, !dbg !392
  %call197 = call i64 @vela_build_call(i64 %fget195, i64 %call191, i64 %call153, i64 %avals196, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !392
  ret i64 %call197, !dbg !392

and.rhs217:                                       ; preds = %merge107
  %eq219 = icmp eq i64 %call5, 1, !dbg !382
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !382
  %and.r221 = trunc i64 %eq.i64220 to i1, !dbg !382
  br label %and.merge218, !dbg !382

and.merge218:                                     ; preds = %and.rhs217, %merge107
  %and222 = phi i64 [ 0, %merge107 ], [ %eq.i64220, %and.rhs217 ], !dbg !382
  %cond223 = trunc i64 %and222 to i1, !dbg !382
  br i1 %cond223, label %then224, label %else225, !dbg !382

then224:                                          ; preds = %and.merge218
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !404
  %idx228 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !404
  %a.ptr229 = inttoptr i64 %ctx227 to ptr, !dbg !404
  %a.ptr230 = inttoptr i64 %idx228 to ptr, !dbg !404
  %call231 = call i64 @codegen_expr(ptr %a.ptr229, ptr %a.ptr230), !dbg !404
  %cond232 = alloca i64, align 8, !dbg !404
  store i64 %call231, ptr %cond232, align 8, !dbg !404
    #dbg_declare(ptr %cond232, !297, !DIExpression(), !405)
  %avals233 = alloca i64, align 8, !dbg !406
  %call234 = call i64 @List.new(), !dbg !406
  store i64 %call234, ptr %avals233, align 8, !dbg !406
    #dbg_declare(ptr %avals233, !298, !DIExpression(), !407)
  %avals235 = load i64, ptr %avals233, align 8, !dbg !406
  %call236 = call i64 @List.push(i64 %avals235, i64 %call231), !dbg !406
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !406
  %e238 = load i64, ptr %e, align 8, !dbg !406
  %a.ptr239 = inttoptr i64 %ctx237 to ptr, !dbg !406
  %a.ptr240 = inttoptr i64 %e238 to ptr, !dbg !406
  call void @emit_test_loc(ptr %a.ptr239, ptr %a.ptr240), !dbg !406
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !408
  %a.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !408
  %call243 = call i64 @codegen_target_ty_size(ptr %a.ptr242), !dbg !408
  %ctx244 = load i64, ptr %ctx, align 8, !dbg !408
  %a.ptr245 = inttoptr i64 %ctx244 to ptr, !dbg !408
  %call246 = call i64 @codegen_target_ty_size(ptr %a.ptr245), !dbg !408
  %call247 = call i64 @vela_make_fn_type_i64(i64 %call243, i64 %call246, i64 1, i64 0), !dbg !408
  %fn_ty248 = alloca i64, align 8, !dbg !408
  store i64 %call247, ptr %fn_ty248, align 8, !dbg !408
    #dbg_declare(ptr %fn_ty248, !299, !DIExpression(), !409)
  %ctx249 = load i64, ptr %ctx, align 8, !dbg !410
  %a.ptr250 = inttoptr i64 %ctx249 to ptr, !dbg !410
  %call251 = call i64 @get_or_declare_fn(ptr %a.ptr250, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !410
  %rt252 = alloca i64, align 8, !dbg !410
  store i64 %call251, ptr %rt252, align 8, !dbg !410
    #dbg_declare(ptr %rt252, !300, !DIExpression(), !411)
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !412
  %xm.ptr254 = inttoptr i64 %ctx253 to ptr, !dbg !412
  %fget255 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr254), !dbg !412
  %avals256 = load i64, ptr %avals233, align 8, !dbg !412
  %call257 = call i64 @vela_build_call(i64 %fget255, i64 %call247, i64 %call251, i64 %avals256, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !412
  ret i64 %call257, !dbg !412

else225:                                          ; preds = %and.merge218
  br label %merge226, !dbg !412

merge226:                                         ; preds = %else225
  %streq258 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !412
  %and.l259 = trunc i64 %streq258 to i1, !dbg !412
  br i1 %and.l259, label %and.rhs260, label %and.merge261, !dbg !412

and.rhs260:                                       ; preds = %merge226
  %eq262 = icmp eq i64 %call5, 1, !dbg !412
  %eq.i64263 = zext i1 %eq262 to i64, !dbg !412
  %and.r264 = trunc i64 %eq.i64263 to i1, !dbg !412
  br label %and.merge261, !dbg !412

and.merge261:                                     ; preds = %and.rhs260, %merge226
  %and265 = phi i64 [ 0, %merge226 ], [ %eq.i64263, %and.rhs260 ], !dbg !412
  %cond266 = trunc i64 %and265 to i1, !dbg !412
  br i1 %cond266, label %then267, label %else268, !dbg !412

then267:                                          ; preds = %and.merge261
  %ctx270 = load i64, ptr %ctx, align 8, !dbg !413
  %idx271 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !413
  %a.ptr272 = inttoptr i64 %ctx270 to ptr, !dbg !413
  %a.ptr273 = inttoptr i64 %idx271 to ptr, !dbg !413
  %call274 = call i64 @codegen_expr(ptr %a.ptr272, ptr %a.ptr273), !dbg !413
  %cond275 = alloca i64, align 8, !dbg !413
  store i64 %call274, ptr %cond275, align 8, !dbg !413
    #dbg_declare(ptr %cond275, !301, !DIExpression(), !414)
  %avals276 = alloca i64, align 8, !dbg !415
  %call277 = call i64 @List.new(), !dbg !415
  store i64 %call277, ptr %avals276, align 8, !dbg !415
    #dbg_declare(ptr %avals276, !302, !DIExpression(), !416)
  %avals278 = load i64, ptr %avals276, align 8, !dbg !415
  %call279 = call i64 @List.push(i64 %avals278, i64 %call274), !dbg !415
  %ctx280 = load i64, ptr %ctx, align 8, !dbg !415
  %e281 = load i64, ptr %e, align 8, !dbg !415
  %a.ptr282 = inttoptr i64 %ctx280 to ptr, !dbg !415
  %a.ptr283 = inttoptr i64 %e281 to ptr, !dbg !415
  call void @emit_test_loc(ptr %a.ptr282, ptr %a.ptr283), !dbg !415
  %ctx284 = load i64, ptr %ctx, align 8, !dbg !417
  %a.ptr285 = inttoptr i64 %ctx284 to ptr, !dbg !417
  %call286 = call i64 @codegen_target_ty_size(ptr %a.ptr285), !dbg !417
  %ctx287 = load i64, ptr %ctx, align 8, !dbg !417
  %a.ptr288 = inttoptr i64 %ctx287 to ptr, !dbg !417
  %call289 = call i64 @codegen_target_ty_size(ptr %a.ptr288), !dbg !417
  %call290 = call i64 @vela_make_fn_type_i64(i64 %call286, i64 %call289, i64 1, i64 0), !dbg !417
  %fn_ty291 = alloca i64, align 8, !dbg !417
  store i64 %call290, ptr %fn_ty291, align 8, !dbg !417
    #dbg_declare(ptr %fn_ty291, !303, !DIExpression(), !418)
  %ctx292 = load i64, ptr %ctx, align 8, !dbg !419
  %a.ptr293 = inttoptr i64 %ctx292 to ptr, !dbg !419
  %call294 = call i64 @get_or_declare_fn(ptr %a.ptr293, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !419
  %rt295 = alloca i64, align 8, !dbg !419
  store i64 %call294, ptr %rt295, align 8, !dbg !419
    #dbg_declare(ptr %rt295, !304, !DIExpression(), !420)
  %ctx296 = load i64, ptr %ctx, align 8, !dbg !421
  %xm.ptr297 = inttoptr i64 %ctx296 to ptr, !dbg !421
  %fget298 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr297), !dbg !421
  %avals299 = load i64, ptr %avals276, align 8, !dbg !421
  %call300 = call i64 @vela_build_call(i64 %fget298, i64 %call290, i64 %call294, i64 %avals299, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !421
  ret i64 %call300, !dbg !421

else268:                                          ; preds = %and.merge261
  br label %merge269, !dbg !421

merge269:                                         ; preds = %else268
  %streq301 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !421
  %and.l302 = trunc i64 %streq301 to i1, !dbg !421
  br i1 %and.l302, label %and.rhs303, label %and.merge304, !dbg !421

and.rhs303:                                       ; preds = %merge269
  %eq305 = icmp eq i64 %call5, 2, !dbg !421
  %eq.i64306 = zext i1 %eq305 to i64, !dbg !421
  %and.r307 = trunc i64 %eq.i64306 to i1, !dbg !421
  br label %and.merge304, !dbg !421

and.merge304:                                     ; preds = %and.rhs303, %merge269
  %and308 = phi i64 [ 0, %merge269 ], [ %eq.i64306, %and.rhs303 ], !dbg !421
  %cond309 = trunc i64 %and308 to i1, !dbg !421
  br i1 %cond309, label %then310, label %else311, !dbg !421

then310:                                          ; preds = %and.merge304
  %ctx313 = load i64, ptr %ctx, align 8, !dbg !422
  %idx314 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !422
  %a.ptr315 = inttoptr i64 %ctx313 to ptr, !dbg !422
  %a.ptr316 = inttoptr i64 %idx314 to ptr, !dbg !422
  %call317 = call i64 @codegen_expr(ptr %a.ptr315, ptr %a.ptr316), !dbg !422
  %a318 = alloca i64, align 8, !dbg !422
  store i64 %call317, ptr %a318, align 8, !dbg !422
    #dbg_declare(ptr %a318, !305, !DIExpression(), !423)
  %ctx319 = load i64, ptr %ctx, align 8, !dbg !424
  %idx320 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !424
  %a.ptr321 = inttoptr i64 %ctx319 to ptr, !dbg !424
  %a.ptr322 = inttoptr i64 %idx320 to ptr, !dbg !424
  %call323 = call i64 @codegen_expr(ptr %a.ptr321, ptr %a.ptr322), !dbg !424
  %b324 = alloca i64, align 8, !dbg !424
  store i64 %call323, ptr %b324, align 8, !dbg !424
    #dbg_declare(ptr %b324, !306, !DIExpression(), !425)
  %avals325 = alloca i64, align 8, !dbg !426
  %call326 = call i64 @List.new(), !dbg !426
  store i64 %call326, ptr %avals325, align 8, !dbg !426
    #dbg_declare(ptr %avals325, !307, !DIExpression(), !427)
  %avals327 = load i64, ptr %avals325, align 8, !dbg !426
  %call328 = call i64 @List.push(i64 %avals327, i64 %call317), !dbg !426
  %avals329 = load i64, ptr %avals325, align 8, !dbg !426
  %call330 = call i64 @List.push(i64 %avals329, i64 %call323), !dbg !426
  %ctx331 = load i64, ptr %ctx, align 8, !dbg !426
  %e332 = load i64, ptr %e, align 8, !dbg !426
  %a.ptr333 = inttoptr i64 %ctx331 to ptr, !dbg !426
  %a.ptr334 = inttoptr i64 %e332 to ptr, !dbg !426
  call void @emit_test_loc(ptr %a.ptr333, ptr %a.ptr334), !dbg !426
  %ctx335 = load i64, ptr %ctx, align 8, !dbg !428
  %a.ptr336 = inttoptr i64 %ctx335 to ptr, !dbg !428
  %call337 = call i64 @codegen_target_ty_size(ptr %a.ptr336), !dbg !428
  %ctx338 = load i64, ptr %ctx, align 8, !dbg !428
  %a.ptr339 = inttoptr i64 %ctx338 to ptr, !dbg !428
  %call340 = call i64 @codegen_target_ty_size(ptr %a.ptr339), !dbg !428
  %call341 = call i64 @vela_make_fn_type_i64(i64 %call337, i64 %call340, i64 2, i64 0), !dbg !428
  %fn_ty342 = alloca i64, align 8, !dbg !428
  store i64 %call341, ptr %fn_ty342, align 8, !dbg !428
    #dbg_declare(ptr %fn_ty342, !308, !DIExpression(), !429)
  %ctx343 = load i64, ptr %ctx, align 8, !dbg !430
  %a.ptr344 = inttoptr i64 %ctx343 to ptr, !dbg !430
  %call345 = call i64 @get_or_declare_fn(ptr %a.ptr344, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !430
  %rt346 = alloca i64, align 8, !dbg !430
  store i64 %call345, ptr %rt346, align 8, !dbg !430
    #dbg_declare(ptr %rt346, !309, !DIExpression(), !431)
  %ctx347 = load i64, ptr %ctx, align 8, !dbg !432
  %xm.ptr348 = inttoptr i64 %ctx347 to ptr, !dbg !432
  %fget349 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr348), !dbg !432
  %avals350 = load i64, ptr %avals325, align 8, !dbg !432
  %call351 = call i64 @vela_build_call(i64 %fget349, i64 %call341, i64 %call345, i64 %avals350, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !432
  ret i64 %call351, !dbg !432

else311:                                          ; preds = %and.merge304
  br label %merge312, !dbg !432

merge312:                                         ; preds = %else311
  %streq352 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !432
  %and.l353 = trunc i64 %streq352 to i1, !dbg !432
  br i1 %and.l353, label %and.rhs354, label %and.merge355, !dbg !432

and.rhs354:                                       ; preds = %merge312
  %eq356 = icmp eq i64 %call5, 1, !dbg !432
  %eq.i64357 = zext i1 %eq356 to i64, !dbg !432
  %and.r358 = trunc i64 %eq.i64357 to i1, !dbg !432
  br label %and.merge355, !dbg !432

and.merge355:                                     ; preds = %and.rhs354, %merge312
  %and359 = phi i64 [ 0, %merge312 ], [ %eq.i64357, %and.rhs354 ], !dbg !432
  %cond360 = trunc i64 %and359 to i1, !dbg !432
  br i1 %cond360, label %then361, label %else362, !dbg !432

then361:                                          ; preds = %and.merge355
  %ctx364 = load i64, ptr %ctx, align 8, !dbg !433
  %idx365 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !433
  %a.ptr366 = inttoptr i64 %ctx364 to ptr, !dbg !433
  %a.ptr367 = inttoptr i64 %idx365 to ptr, !dbg !433
  %call368 = call i64 @codegen_expr(ptr %a.ptr366, ptr %a.ptr367), !dbg !433
  %cond369 = alloca i64, align 8, !dbg !433
  store i64 %call368, ptr %cond369, align 8, !dbg !433
    #dbg_declare(ptr %cond369, !310, !DIExpression(), !434)
  %avals370 = alloca i64, align 8, !dbg !435
  %call371 = call i64 @List.new(), !dbg !435
  store i64 %call371, ptr %avals370, align 8, !dbg !435
    #dbg_declare(ptr %avals370, !311, !DIExpression(), !436)
  %avals372 = load i64, ptr %avals370, align 8, !dbg !435
  %call373 = call i64 @List.push(i64 %avals372, i64 %call368), !dbg !435
  %ctx374 = load i64, ptr %ctx, align 8, !dbg !435
  %e375 = load i64, ptr %e, align 8, !dbg !435
  %a.ptr376 = inttoptr i64 %ctx374 to ptr, !dbg !435
  %a.ptr377 = inttoptr i64 %e375 to ptr, !dbg !435
  call void @emit_test_loc(ptr %a.ptr376, ptr %a.ptr377), !dbg !435
  %ctx378 = load i64, ptr %ctx, align 8, !dbg !437
  %a.ptr379 = inttoptr i64 %ctx378 to ptr, !dbg !437
  %call380 = call i64 @codegen_target_ty_size(ptr %a.ptr379), !dbg !437
  %ctx381 = load i64, ptr %ctx, align 8, !dbg !437
  %a.ptr382 = inttoptr i64 %ctx381 to ptr, !dbg !437
  %call383 = call i64 @codegen_target_ty_size(ptr %a.ptr382), !dbg !437
  %call384 = call i64 @vela_make_fn_type_i64(i64 %call380, i64 %call383, i64 1, i64 0), !dbg !437
  %fn_ty385 = alloca i64, align 8, !dbg !437
  store i64 %call384, ptr %fn_ty385, align 8, !dbg !437
    #dbg_declare(ptr %fn_ty385, !312, !DIExpression(), !438)
  %ctx386 = load i64, ptr %ctx, align 8, !dbg !439
  %a.ptr387 = inttoptr i64 %ctx386 to ptr, !dbg !439
  %call388 = call i64 @get_or_declare_fn(ptr %a.ptr387, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !439
  %rt389 = alloca i64, align 8, !dbg !439
  store i64 %call388, ptr %rt389, align 8, !dbg !439
    #dbg_declare(ptr %rt389, !313, !DIExpression(), !440)
  %ctx390 = load i64, ptr %ctx, align 8, !dbg !441
  %xm.ptr391 = inttoptr i64 %ctx390 to ptr, !dbg !441
  %fget392 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr391), !dbg !441
  %avals393 = load i64, ptr %avals370, align 8, !dbg !441
  %call394 = call i64 @vela_build_call(i64 %fget392, i64 %call384, i64 %call388, i64 %avals393, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !441
  ret i64 %call394, !dbg !441

else362:                                          ; preds = %and.merge355
  br label %merge363, !dbg !441

merge363:                                         ; preds = %else362
  %streq395 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !441
  %and.l396 = trunc i64 %streq395 to i1, !dbg !441
  br i1 %and.l396, label %and.rhs397, label %and.merge398, !dbg !441

and.rhs397:                                       ; preds = %merge363
  %eq399 = icmp eq i64 %call5, 2, !dbg !441
  %eq.i64400 = zext i1 %eq399 to i64, !dbg !441
  %and.r401 = trunc i64 %eq.i64400 to i1, !dbg !441
  br label %and.merge398, !dbg !441

and.merge398:                                     ; preds = %and.rhs397, %merge363
  %and402 = phi i64 [ 0, %merge363 ], [ %eq.i64400, %and.rhs397 ], !dbg !441
  %cond403 = trunc i64 %and402 to i1, !dbg !441
  br i1 %cond403, label %then404, label %else405, !dbg !441

then404:                                          ; preds = %and.merge398
  %ctx407 = load i64, ptr %ctx, align 8, !dbg !442
  %idx408 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !442
  %a.ptr409 = inttoptr i64 %ctx407 to ptr, !dbg !442
  %a.ptr410 = inttoptr i64 %idx408 to ptr, !dbg !442
  %call411 = call i64 @codegen_expr(ptr %a.ptr409, ptr %a.ptr410), !dbg !442
  %a412 = alloca i64, align 8, !dbg !442
  store i64 %call411, ptr %a412, align 8, !dbg !442
    #dbg_declare(ptr %a412, !314, !DIExpression(), !443)
  %ctx413 = load i64, ptr %ctx, align 8, !dbg !444
  %idx414 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !444
  %a.ptr415 = inttoptr i64 %ctx413 to ptr, !dbg !444
  %a.ptr416 = inttoptr i64 %idx414 to ptr, !dbg !444
  %call417 = call i64 @codegen_expr(ptr %a.ptr415, ptr %a.ptr416), !dbg !444
  %b418 = alloca i64, align 8, !dbg !444
  store i64 %call417, ptr %b418, align 8, !dbg !444
    #dbg_declare(ptr %b418, !315, !DIExpression(), !445)
  %avals419 = alloca i64, align 8, !dbg !446
  %call420 = call i64 @List.new(), !dbg !446
  store i64 %call420, ptr %avals419, align 8, !dbg !446
    #dbg_declare(ptr %avals419, !316, !DIExpression(), !447)
  %avals421 = load i64, ptr %avals419, align 8, !dbg !446
  %call422 = call i64 @List.push(i64 %avals421, i64 %call411), !dbg !446
  %avals423 = load i64, ptr %avals419, align 8, !dbg !446
  %call424 = call i64 @List.push(i64 %avals423, i64 %call417), !dbg !446
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !446
  %e426 = load i64, ptr %e, align 8, !dbg !446
  %a.ptr427 = inttoptr i64 %ctx425 to ptr, !dbg !446
  %a.ptr428 = inttoptr i64 %e426 to ptr, !dbg !446
  call void @emit_test_loc(ptr %a.ptr427, ptr %a.ptr428), !dbg !446
  %ctx429 = load i64, ptr %ctx, align 8, !dbg !448
  %a.ptr430 = inttoptr i64 %ctx429 to ptr, !dbg !448
  %call431 = call i64 @get_or_declare_fn(ptr %a.ptr430, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !448
  %rt432 = alloca i64, align 8, !dbg !448
  store i64 %call431, ptr %rt432, align 8, !dbg !448
    #dbg_declare(ptr %rt432, !317, !DIExpression(), !449)
  %call433 = call i64 @abi_is_typed(), !dbg !448
  %ne434 = icmp ne i64 %call433, 0, !dbg !448
  %ne.i64435 = zext i1 %ne434 to i64, !dbg !448
  %cond436 = trunc i64 %ne.i64435 to i1, !dbg !448
  br i1 %cond436, label %then437, label %else438, !dbg !448

else405:                                          ; preds = %and.merge398
  br label %merge406, !dbg !450

merge406:                                         ; preds = %else405
  %streq474 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !450
  %and.l475 = trunc i64 %streq474 to i1, !dbg !450
  br i1 %and.l475, label %and.rhs476, label %and.merge477, !dbg !450

then437:                                          ; preds = %then404
  %ptypes = alloca i64, align 8, !dbg !451
  %call440 = call i64 @List.new(), !dbg !451
  store i64 %call440, ptr %ptypes, align 8, !dbg !451
    #dbg_declare(ptr %ptypes, !318, !DIExpression(), !452)
  %ptypes441 = load i64, ptr %ptypes, align 8, !dbg !451
  %ctx442 = load i64, ptr %ctx, align 8, !dbg !451
  %xm.ptr443 = inttoptr i64 %ctx442 to ptr, !dbg !451
  %fget444 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr443), !dbg !451
  %call445 = call i64 @List.push(i64 %ptypes441, i64 %fget444), !dbg !451
  %ptypes446 = load i64, ptr %ptypes, align 8, !dbg !451
  %ctx447 = load i64, ptr %ctx, align 8, !dbg !451
  %xm.ptr448 = inttoptr i64 %ctx447 to ptr, !dbg !451
  %fget449 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr448), !dbg !451
  %call450 = call i64 @List.push(i64 %ptypes446, i64 %fget449), !dbg !451
  %ctx451 = load i64, ptr %ctx, align 8, !dbg !453
  %a.ptr452 = inttoptr i64 %ctx451 to ptr, !dbg !453
  %call453 = call i64 @codegen_target_ty_size(ptr %a.ptr452), !dbg !453
  %ptypes454 = load i64, ptr %ptypes, align 8, !dbg !453
  %call455 = call i64 @vela_make_fn_type_typed(i64 %call453, i64 %ptypes454, i64 0), !dbg !453
  %ft = alloca i64, align 8, !dbg !453
  store i64 %call455, ptr %ft, align 8, !dbg !453
    #dbg_declare(ptr %ft, !319, !DIExpression(), !454)
  %ctx456 = load i64, ptr %ctx, align 8, !dbg !455
  %xm.ptr457 = inttoptr i64 %ctx456 to ptr, !dbg !455
  %fget458 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr457), !dbg !455
  %avals459 = load i64, ptr %avals419, align 8, !dbg !455
  %call460 = call i64 @vela_build_call(i64 %fget458, i64 %call455, i64 %call431, i64 %avals459, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !455
  ret i64 %call460, !dbg !455

else438:                                          ; preds = %then404
  br label %merge439, !dbg !455

merge439:                                         ; preds = %else438
  %ctx461 = load i64, ptr %ctx, align 8, !dbg !456
  %a.ptr462 = inttoptr i64 %ctx461 to ptr, !dbg !456
  %call463 = call i64 @codegen_target_ty_size(ptr %a.ptr462), !dbg !456
  %ctx464 = load i64, ptr %ctx, align 8, !dbg !456
  %a.ptr465 = inttoptr i64 %ctx464 to ptr, !dbg !456
  %call466 = call i64 @codegen_target_ty_size(ptr %a.ptr465), !dbg !456
  %call467 = call i64 @vela_make_fn_type_i64(i64 %call463, i64 %call466, i64 2, i64 0), !dbg !456
  %fn_ty468 = alloca i64, align 8, !dbg !456
  store i64 %call467, ptr %fn_ty468, align 8, !dbg !456
    #dbg_declare(ptr %fn_ty468, !320, !DIExpression(), !457)
  %ctx469 = load i64, ptr %ctx, align 8, !dbg !450
  %xm.ptr470 = inttoptr i64 %ctx469 to ptr, !dbg !450
  %fget471 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr470), !dbg !450
  %avals472 = load i64, ptr %avals419, align 8, !dbg !450
  %call473 = call i64 @vela_build_call(i64 %fget471, i64 %call467, i64 %call431, i64 %avals472, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !450
  ret i64 %call473, !dbg !450

and.rhs476:                                       ; preds = %merge406
  %eq478 = icmp eq i64 %call5, 2, !dbg !450
  %eq.i64479 = zext i1 %eq478 to i64, !dbg !450
  %and.r480 = trunc i64 %eq.i64479 to i1, !dbg !450
  br label %and.merge477, !dbg !450

and.merge477:                                     ; preds = %and.rhs476, %merge406
  %and481 = phi i64 [ 0, %merge406 ], [ %eq.i64479, %and.rhs476 ], !dbg !450
  %cond482 = trunc i64 %and481 to i1, !dbg !450
  br i1 %cond482, label %then483, label %else484, !dbg !450

then483:                                          ; preds = %and.merge477
  %ctx486 = load i64, ptr %ctx, align 8, !dbg !458
  %idx487 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !458
  %a.ptr488 = inttoptr i64 %ctx486 to ptr, !dbg !458
  %a.ptr489 = inttoptr i64 %idx487 to ptr, !dbg !458
  %call490 = call i64 @codegen_expr(ptr %a.ptr488, ptr %a.ptr489), !dbg !458
  %a491 = alloca i64, align 8, !dbg !458
  store i64 %call490, ptr %a491, align 8, !dbg !458
    #dbg_declare(ptr %a491, !321, !DIExpression(), !459)
  %ctx492 = load i64, ptr %ctx, align 8, !dbg !460
  %idx493 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !460
  %a.ptr494 = inttoptr i64 %ctx492 to ptr, !dbg !460
  %a.ptr495 = inttoptr i64 %idx493 to ptr, !dbg !460
  %call496 = call i64 @codegen_expr(ptr %a.ptr494, ptr %a.ptr495), !dbg !460
  %b497 = alloca i64, align 8, !dbg !460
  store i64 %call496, ptr %b497, align 8, !dbg !460
    #dbg_declare(ptr %b497, !322, !DIExpression(), !461)
  %avals498 = alloca i64, align 8, !dbg !462
  %call499 = call i64 @List.new(), !dbg !462
  store i64 %call499, ptr %avals498, align 8, !dbg !462
    #dbg_declare(ptr %avals498, !323, !DIExpression(), !463)
  %avals500 = load i64, ptr %avals498, align 8, !dbg !462
  %call501 = call i64 @List.push(i64 %avals500, i64 %call490), !dbg !462
  %avals502 = load i64, ptr %avals498, align 8, !dbg !462
  %call503 = call i64 @List.push(i64 %avals502, i64 %call496), !dbg !462
  %ctx504 = load i64, ptr %ctx, align 8, !dbg !462
  %e505 = load i64, ptr %e, align 8, !dbg !462
  %a.ptr506 = inttoptr i64 %ctx504 to ptr, !dbg !462
  %a.ptr507 = inttoptr i64 %e505 to ptr, !dbg !462
  call void @emit_test_loc(ptr %a.ptr506, ptr %a.ptr507), !dbg !462
  %ctx508 = load i64, ptr %ctx, align 8, !dbg !464
  %a.ptr509 = inttoptr i64 %ctx508 to ptr, !dbg !464
  %call510 = call i64 @codegen_target_ty_size(ptr %a.ptr509), !dbg !464
  %ctx511 = load i64, ptr %ctx, align 8, !dbg !464
  %a.ptr512 = inttoptr i64 %ctx511 to ptr, !dbg !464
  %call513 = call i64 @codegen_target_ty_size(ptr %a.ptr512), !dbg !464
  %call514 = call i64 @vela_make_fn_type_i64(i64 %call510, i64 %call513, i64 2, i64 0), !dbg !464
  %fn_ty515 = alloca i64, align 8, !dbg !464
  store i64 %call514, ptr %fn_ty515, align 8, !dbg !464
    #dbg_declare(ptr %fn_ty515, !324, !DIExpression(), !465)
  %ctx516 = load i64, ptr %ctx, align 8, !dbg !466
  %a.ptr517 = inttoptr i64 %ctx516 to ptr, !dbg !466
  %call518 = call i64 @get_or_declare_fn(ptr %a.ptr517, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !466
  %rt519 = alloca i64, align 8, !dbg !466
  store i64 %call518, ptr %rt519, align 8, !dbg !466
    #dbg_declare(ptr %rt519, !325, !DIExpression(), !467)
  %ctx520 = load i64, ptr %ctx, align 8, !dbg !468
  %xm.ptr521 = inttoptr i64 %ctx520 to ptr, !dbg !468
  %fget522 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr521), !dbg !468
  %avals523 = load i64, ptr %avals498, align 8, !dbg !468
  %call524 = call i64 @vela_build_call(i64 %fget522, i64 %call514, i64 %call518, i64 %avals523, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !468
  ret i64 %call524, !dbg !468

else484:                                          ; preds = %and.merge477
  br label %merge485, !dbg !468

merge485:                                         ; preds = %else484
  %streq525 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !468
  %and.l526 = trunc i64 %streq525 to i1, !dbg !468
  br i1 %and.l526, label %and.rhs527, label %and.merge528, !dbg !468

and.rhs527:                                       ; preds = %merge485
  %eq529 = icmp eq i64 %call5, 2, !dbg !468
  %eq.i64530 = zext i1 %eq529 to i64, !dbg !468
  %and.r531 = trunc i64 %eq.i64530 to i1, !dbg !468
  br label %and.merge528, !dbg !468

and.merge528:                                     ; preds = %and.rhs527, %merge485
  %and532 = phi i64 [ 0, %merge485 ], [ %eq.i64530, %and.rhs527 ], !dbg !468
  %cond533 = trunc i64 %and532 to i1, !dbg !468
  br i1 %cond533, label %then534, label %else535, !dbg !468

then534:                                          ; preds = %and.merge528
  %ctx537 = load i64, ptr %ctx, align 8, !dbg !469
  %idx538 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !469
  %a.ptr539 = inttoptr i64 %ctx537 to ptr, !dbg !469
  %a.ptr540 = inttoptr i64 %idx538 to ptr, !dbg !469
  %call541 = call i64 @codegen_expr(ptr %a.ptr539, ptr %a.ptr540), !dbg !469
  %a542 = alloca i64, align 8, !dbg !469
  store i64 %call541, ptr %a542, align 8, !dbg !469
    #dbg_declare(ptr %a542, !326, !DIExpression(), !470)
  %ctx543 = load i64, ptr %ctx, align 8, !dbg !471
  %idx544 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !471
  %a.ptr545 = inttoptr i64 %ctx543 to ptr, !dbg !471
  %a.ptr546 = inttoptr i64 %idx544 to ptr, !dbg !471
  %call547 = call i64 @codegen_expr(ptr %a.ptr545, ptr %a.ptr546), !dbg !471
  %b548 = alloca i64, align 8, !dbg !471
  store i64 %call547, ptr %b548, align 8, !dbg !471
    #dbg_declare(ptr %b548, !327, !DIExpression(), !472)
  %avals549 = alloca i64, align 8, !dbg !473
  %call550 = call i64 @List.new(), !dbg !473
  store i64 %call550, ptr %avals549, align 8, !dbg !473
    #dbg_declare(ptr %avals549, !328, !DIExpression(), !474)
  %avals551 = load i64, ptr %avals549, align 8, !dbg !473
  %call552 = call i64 @List.push(i64 %avals551, i64 %call541), !dbg !473
  %avals553 = load i64, ptr %avals549, align 8, !dbg !473
  %call554 = call i64 @List.push(i64 %avals553, i64 %call547), !dbg !473
  %ctx555 = load i64, ptr %ctx, align 8, !dbg !473
  %e556 = load i64, ptr %e, align 8, !dbg !473
  %a.ptr557 = inttoptr i64 %ctx555 to ptr, !dbg !473
  %a.ptr558 = inttoptr i64 %e556 to ptr, !dbg !473
  call void @emit_test_loc(ptr %a.ptr557, ptr %a.ptr558), !dbg !473
  %ctx559 = load i64, ptr %ctx, align 8, !dbg !475
  %a.ptr560 = inttoptr i64 %ctx559 to ptr, !dbg !475
  %call561 = call i64 @codegen_target_ty_size(ptr %a.ptr560), !dbg !475
  %ctx562 = load i64, ptr %ctx, align 8, !dbg !475
  %a.ptr563 = inttoptr i64 %ctx562 to ptr, !dbg !475
  %call564 = call i64 @codegen_target_ty_size(ptr %a.ptr563), !dbg !475
  %call565 = call i64 @vela_make_fn_type_i64(i64 %call561, i64 %call564, i64 2, i64 0), !dbg !475
  %fn_ty566 = alloca i64, align 8, !dbg !475
  store i64 %call565, ptr %fn_ty566, align 8, !dbg !475
    #dbg_declare(ptr %fn_ty566, !329, !DIExpression(), !476)
  %ctx567 = load i64, ptr %ctx, align 8, !dbg !477
  %a.ptr568 = inttoptr i64 %ctx567 to ptr, !dbg !477
  %call569 = call i64 @get_or_declare_fn(ptr %a.ptr568, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !477
  %rt570 = alloca i64, align 8, !dbg !477
  store i64 %call569, ptr %rt570, align 8, !dbg !477
    #dbg_declare(ptr %rt570, !330, !DIExpression(), !478)
  %ctx571 = load i64, ptr %ctx, align 8, !dbg !479
  %xm.ptr572 = inttoptr i64 %ctx571 to ptr, !dbg !479
  %fget573 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr572), !dbg !479
  %avals574 = load i64, ptr %avals549, align 8, !dbg !479
  %call575 = call i64 @vela_build_call(i64 %fget573, i64 %call565, i64 %call569, i64 %avals574, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !479
  ret i64 %call575, !dbg !479

else535:                                          ; preds = %and.merge528
  br label %merge536, !dbg !479

merge536:                                         ; preds = %else535
  %streq576 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !479
  %and.l577 = trunc i64 %streq576 to i1, !dbg !479
  br i1 %and.l577, label %and.rhs578, label %and.merge579, !dbg !479

and.rhs578:                                       ; preds = %merge536
  %eq580 = icmp eq i64 %call5, 2, !dbg !479
  %eq.i64581 = zext i1 %eq580 to i64, !dbg !479
  %and.r582 = trunc i64 %eq.i64581 to i1, !dbg !479
  br label %and.merge579, !dbg !479

and.merge579:                                     ; preds = %and.rhs578, %merge536
  %and583 = phi i64 [ 0, %merge536 ], [ %eq.i64581, %and.rhs578 ], !dbg !479
  %cond584 = trunc i64 %and583 to i1, !dbg !479
  br i1 %cond584, label %then585, label %else586, !dbg !479

then585:                                          ; preds = %and.merge579
  %ctx588 = load i64, ptr %ctx, align 8, !dbg !480
  %idx589 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !480
  %a.ptr590 = inttoptr i64 %ctx588 to ptr, !dbg !480
  %a.ptr591 = inttoptr i64 %idx589 to ptr, !dbg !480
  %call592 = call i64 @codegen_expr(ptr %a.ptr590, ptr %a.ptr591), !dbg !480
  %a593 = alloca i64, align 8, !dbg !480
  store i64 %call592, ptr %a593, align 8, !dbg !480
    #dbg_declare(ptr %a593, !331, !DIExpression(), !481)
  %ctx594 = load i64, ptr %ctx, align 8, !dbg !482
  %idx595 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !482
  %a.ptr596 = inttoptr i64 %ctx594 to ptr, !dbg !482
  %a.ptr597 = inttoptr i64 %idx595 to ptr, !dbg !482
  %call598 = call i64 @codegen_expr(ptr %a.ptr596, ptr %a.ptr597), !dbg !482
  %b599 = alloca i64, align 8, !dbg !482
  store i64 %call598, ptr %b599, align 8, !dbg !482
    #dbg_declare(ptr %b599, !332, !DIExpression(), !483)
  %avals600 = alloca i64, align 8, !dbg !484
  %call601 = call i64 @List.new(), !dbg !484
  store i64 %call601, ptr %avals600, align 8, !dbg !484
    #dbg_declare(ptr %avals600, !333, !DIExpression(), !485)
  %avals602 = load i64, ptr %avals600, align 8, !dbg !484
  %call603 = call i64 @List.push(i64 %avals602, i64 %call592), !dbg !484
  %avals604 = load i64, ptr %avals600, align 8, !dbg !484
  %call605 = call i64 @List.push(i64 %avals604, i64 %call598), !dbg !484
  %ctx606 = load i64, ptr %ctx, align 8, !dbg !484
  %e607 = load i64, ptr %e, align 8, !dbg !484
  %a.ptr608 = inttoptr i64 %ctx606 to ptr, !dbg !484
  %a.ptr609 = inttoptr i64 %e607 to ptr, !dbg !484
  call void @emit_test_loc(ptr %a.ptr608, ptr %a.ptr609), !dbg !484
  %ctx610 = load i64, ptr %ctx, align 8, !dbg !486
  %a.ptr611 = inttoptr i64 %ctx610 to ptr, !dbg !486
  %call612 = call i64 @codegen_target_ty_size(ptr %a.ptr611), !dbg !486
  %ctx613 = load i64, ptr %ctx, align 8, !dbg !486
  %a.ptr614 = inttoptr i64 %ctx613 to ptr, !dbg !486
  %call615 = call i64 @codegen_target_ty_size(ptr %a.ptr614), !dbg !486
  %call616 = call i64 @vela_make_fn_type_i64(i64 %call612, i64 %call615, i64 2, i64 0), !dbg !486
  %fn_ty617 = alloca i64, align 8, !dbg !486
  store i64 %call616, ptr %fn_ty617, align 8, !dbg !486
    #dbg_declare(ptr %fn_ty617, !334, !DIExpression(), !487)
  %ctx618 = load i64, ptr %ctx, align 8, !dbg !488
  %a.ptr619 = inttoptr i64 %ctx618 to ptr, !dbg !488
  %call620 = call i64 @get_or_declare_fn(ptr %a.ptr619, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !488
  %rt621 = alloca i64, align 8, !dbg !488
  store i64 %call620, ptr %rt621, align 8, !dbg !488
    #dbg_declare(ptr %rt621, !335, !DIExpression(), !489)
  %ctx622 = load i64, ptr %ctx, align 8, !dbg !490
  %xm.ptr623 = inttoptr i64 %ctx622 to ptr, !dbg !490
  %fget624 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr623), !dbg !490
  %avals625 = load i64, ptr %avals600, align 8, !dbg !490
  %call626 = call i64 @vela_build_call(i64 %fget624, i64 %call616, i64 %call620, i64 %avals625, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !490
  ret i64 %call626, !dbg !490

else586:                                          ; preds = %and.merge579
  br label %merge587, !dbg !490

merge587:                                         ; preds = %else586
  %streq627 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !490
  %and.l628 = trunc i64 %streq627 to i1, !dbg !490
  br i1 %and.l628, label %and.rhs629, label %and.merge630, !dbg !490

and.rhs629:                                       ; preds = %merge587
  %eq631 = icmp eq i64 %call5, 2, !dbg !490
  %eq.i64632 = zext i1 %eq631 to i64, !dbg !490
  %and.r633 = trunc i64 %eq.i64632 to i1, !dbg !490
  br label %and.merge630, !dbg !490

and.merge630:                                     ; preds = %and.rhs629, %merge587
  %and634 = phi i64 [ 0, %merge587 ], [ %eq.i64632, %and.rhs629 ], !dbg !490
  %cond635 = trunc i64 %and634 to i1, !dbg !490
  br i1 %cond635, label %then636, label %else637, !dbg !490

then636:                                          ; preds = %and.merge630
  %ctx639 = load i64, ptr %ctx, align 8, !dbg !491
  %idx640 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !491
  %a.ptr641 = inttoptr i64 %ctx639 to ptr, !dbg !491
  %a.ptr642 = inttoptr i64 %idx640 to ptr, !dbg !491
  %call643 = call i64 @codegen_expr(ptr %a.ptr641, ptr %a.ptr642), !dbg !491
  %a644 = alloca i64, align 8, !dbg !491
  store i64 %call643, ptr %a644, align 8, !dbg !491
    #dbg_declare(ptr %a644, !336, !DIExpression(), !492)
  %ctx645 = load i64, ptr %ctx, align 8, !dbg !493
  %idx646 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !493
  %a.ptr647 = inttoptr i64 %ctx645 to ptr, !dbg !493
  %a.ptr648 = inttoptr i64 %idx646 to ptr, !dbg !493
  %call649 = call i64 @codegen_expr(ptr %a.ptr647, ptr %a.ptr648), !dbg !493
  %b650 = alloca i64, align 8, !dbg !493
  store i64 %call649, ptr %b650, align 8, !dbg !493
    #dbg_declare(ptr %b650, !337, !DIExpression(), !494)
  %avals651 = alloca i64, align 8, !dbg !495
  %call652 = call i64 @List.new(), !dbg !495
  store i64 %call652, ptr %avals651, align 8, !dbg !495
    #dbg_declare(ptr %avals651, !338, !DIExpression(), !496)
  %avals653 = load i64, ptr %avals651, align 8, !dbg !495
  %call654 = call i64 @List.push(i64 %avals653, i64 %call643), !dbg !495
  %avals655 = load i64, ptr %avals651, align 8, !dbg !495
  %call656 = call i64 @List.push(i64 %avals655, i64 %call649), !dbg !495
  %ctx657 = load i64, ptr %ctx, align 8, !dbg !495
  %e658 = load i64, ptr %e, align 8, !dbg !495
  %a.ptr659 = inttoptr i64 %ctx657 to ptr, !dbg !495
  %a.ptr660 = inttoptr i64 %e658 to ptr, !dbg !495
  call void @emit_test_loc(ptr %a.ptr659, ptr %a.ptr660), !dbg !495
  %ctx661 = load i64, ptr %ctx, align 8, !dbg !497
  %a.ptr662 = inttoptr i64 %ctx661 to ptr, !dbg !497
  %call663 = call i64 @codegen_target_ty_size(ptr %a.ptr662), !dbg !497
  %ctx664 = load i64, ptr %ctx, align 8, !dbg !497
  %a.ptr665 = inttoptr i64 %ctx664 to ptr, !dbg !497
  %call666 = call i64 @codegen_target_ty_size(ptr %a.ptr665), !dbg !497
  %call667 = call i64 @vela_make_fn_type_i64(i64 %call663, i64 %call666, i64 2, i64 0), !dbg !497
  %fn_ty668 = alloca i64, align 8, !dbg !497
  store i64 %call667, ptr %fn_ty668, align 8, !dbg !497
    #dbg_declare(ptr %fn_ty668, !339, !DIExpression(), !498)
  %ctx669 = load i64, ptr %ctx, align 8, !dbg !499
  %a.ptr670 = inttoptr i64 %ctx669 to ptr, !dbg !499
  %call671 = call i64 @get_or_declare_fn(ptr %a.ptr670, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !499
  %rt672 = alloca i64, align 8, !dbg !499
  store i64 %call671, ptr %rt672, align 8, !dbg !499
    #dbg_declare(ptr %rt672, !340, !DIExpression(), !500)
  %ctx673 = load i64, ptr %ctx, align 8, !dbg !501
  %xm.ptr674 = inttoptr i64 %ctx673 to ptr, !dbg !501
  %fget675 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr674), !dbg !501
  %avals676 = load i64, ptr %avals651, align 8, !dbg !501
  %call677 = call i64 @vela_build_call(i64 %fget675, i64 %call667, i64 %call671, i64 %avals676, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !501
  ret i64 %call677, !dbg !501

else637:                                          ; preds = %and.merge630
  br label %merge638, !dbg !501

merge638:                                         ; preds = %else637
  %streq678 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !501
  %and.l679 = trunc i64 %streq678 to i1, !dbg !501
  br i1 %and.l679, label %and.rhs680, label %and.merge681, !dbg !501

and.rhs680:                                       ; preds = %merge638
  %eq682 = icmp eq i64 %call5, 1, !dbg !501
  %eq.i64683 = zext i1 %eq682 to i64, !dbg !501
  %and.r684 = trunc i64 %eq.i64683 to i1, !dbg !501
  br label %and.merge681, !dbg !501

and.merge681:                                     ; preds = %and.rhs680, %merge638
  %and685 = phi i64 [ 0, %merge638 ], [ %eq.i64683, %and.rhs680 ], !dbg !501
  %cond686 = trunc i64 %and685 to i1, !dbg !501
  br i1 %cond686, label %then687, label %else688, !dbg !501

then687:                                          ; preds = %and.merge681
  %ctx690 = load i64, ptr %ctx, align 8, !dbg !502
  %idx691 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !502
  %a.ptr692 = inttoptr i64 %ctx690 to ptr, !dbg !502
  %a.ptr693 = inttoptr i64 %idx691 to ptr, !dbg !502
  %call694 = call i64 @codegen_expr(ptr %a.ptr692, ptr %a.ptr693), !dbg !502
  %msg = alloca i64, align 8, !dbg !502
  store i64 %call694, ptr %msg, align 8, !dbg !502
    #dbg_declare(ptr %msg, !341, !DIExpression(), !503)
  %avals695 = alloca i64, align 8, !dbg !504
  %call696 = call i64 @List.new(), !dbg !504
  store i64 %call696, ptr %avals695, align 8, !dbg !504
    #dbg_declare(ptr %avals695, !342, !DIExpression(), !505)
  %avals697 = load i64, ptr %avals695, align 8, !dbg !504
  %call698 = call i64 @List.push(i64 %avals697, i64 %call694), !dbg !504
  %ctx699 = load i64, ptr %ctx, align 8, !dbg !504
  %e700 = load i64, ptr %e, align 8, !dbg !504
  %a.ptr701 = inttoptr i64 %ctx699 to ptr, !dbg !504
  %a.ptr702 = inttoptr i64 %e700 to ptr, !dbg !504
  call void @emit_test_loc(ptr %a.ptr701, ptr %a.ptr702), !dbg !504
  %ctx703 = load i64, ptr %ctx, align 8, !dbg !506
  %a.ptr704 = inttoptr i64 %ctx703 to ptr, !dbg !506
  %call705 = call i64 @get_or_declare_fn(ptr %a.ptr704, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !506
  %rt706 = alloca i64, align 8, !dbg !506
  store i64 %call705, ptr %rt706, align 8, !dbg !506
    #dbg_declare(ptr %rt706, !343, !DIExpression(), !507)
  %call707 = call i64 @abi_is_typed(), !dbg !506
  %ne708 = icmp ne i64 %call707, 0, !dbg !506
  %ne.i64709 = zext i1 %ne708 to i64, !dbg !506
  %cond710 = trunc i64 %ne.i64709 to i1, !dbg !506
  br i1 %cond710, label %then711, label %else712, !dbg !506

else688:                                          ; preds = %and.merge681
  br label %merge689, !dbg !508

merge689:                                         ; preds = %else688
  ret i64 -2, !dbg !357

then711:                                          ; preds = %then687
  %ptypes714 = alloca i64, align 8, !dbg !509
  %call715 = call i64 @List.new(), !dbg !509
  store i64 %call715, ptr %ptypes714, align 8, !dbg !509
    #dbg_declare(ptr %ptypes714, !344, !DIExpression(), !510)
  %ptypes716 = load i64, ptr %ptypes714, align 8, !dbg !509
  %ctx717 = load i64, ptr %ctx, align 8, !dbg !509
  %xm.ptr718 = inttoptr i64 %ctx717 to ptr, !dbg !509
  %fget719 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr718), !dbg !509
  %call720 = call i64 @List.push(i64 %ptypes716, i64 %fget719), !dbg !509
  %ctx721 = load i64, ptr %ctx, align 8, !dbg !511
  %a.ptr722 = inttoptr i64 %ctx721 to ptr, !dbg !511
  %call723 = call i64 @codegen_target_ty_size(ptr %a.ptr722), !dbg !511
  %ptypes724 = load i64, ptr %ptypes714, align 8, !dbg !511
  %call725 = call i64 @vela_make_fn_type_typed(i64 %call723, i64 %ptypes724, i64 0), !dbg !511
  %ft726 = alloca i64, align 8, !dbg !511
  store i64 %call725, ptr %ft726, align 8, !dbg !511
    #dbg_declare(ptr %ft726, !345, !DIExpression(), !512)
  %ctx727 = load i64, ptr %ctx, align 8, !dbg !513
  %xm.ptr728 = inttoptr i64 %ctx727 to ptr, !dbg !513
  %fget729 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr728), !dbg !513
  %avals730 = load i64, ptr %avals695, align 8, !dbg !513
  %call731 = call i64 @vela_build_call(i64 %fget729, i64 %call725, i64 %call705, i64 %avals730, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !513
  ret i64 %call731, !dbg !513

else712:                                          ; preds = %then687
  br label %merge713, !dbg !513

merge713:                                         ; preds = %else712
  %ctx732 = load i64, ptr %ctx, align 8, !dbg !514
  %a.ptr733 = inttoptr i64 %ctx732 to ptr, !dbg !514
  %call734 = call i64 @codegen_target_ty_size(ptr %a.ptr733), !dbg !514
  %ctx735 = load i64, ptr %ctx, align 8, !dbg !514
  %a.ptr736 = inttoptr i64 %ctx735 to ptr, !dbg !514
  %call737 = call i64 @codegen_target_ty_size(ptr %a.ptr736), !dbg !514
  %call738 = call i64 @vela_make_fn_type_i64(i64 %call734, i64 %call737, i64 1, i64 0), !dbg !514
  %fn_ty739 = alloca i64, align 8, !dbg !514
  store i64 %call738, ptr %fn_ty739, align 8, !dbg !514
    #dbg_declare(ptr %fn_ty739, !346, !DIExpression(), !515)
  %ctx740 = load i64, ptr %ctx, align 8, !dbg !508
  %xm.ptr741 = inttoptr i64 %ctx740 to ptr, !dbg !508
  %fget742 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr741), !dbg !508
  %avals743 = load i64, ptr %avals695, align 8, !dbg !508
  %call744 = call i64 @vela_build_call(i64 %fget742, i64 %call738, i64 %call705, i64 %avals743, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !508
  ret i64 %call744, !dbg !508

match.arm745:                                     ; preds = %match.next
  ret i64 -2, !dbg !349
}

declare i64 @CallExpr.__field_get_func(i64)

declare ptr @Expr.Ident(i64)

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @List.len(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @List.__index(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_error.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_propagate", linkageName: "codegen_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38}
!6 = !DILocalVariable(name: "val", scope: !2, file: !1, line: 67, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "b", scope: !2, file: !1, line: 68, type: !7)
!9 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 69, type: !7)
!10 = !DILocalVariable(name: "enum_ty", scope: !2, file: !1, line: 73, type: !7)
!11 = !DILocalVariable(name: "null_zero", scope: !2, file: !1, line: 77, type: !7)
!12 = !DILocalVariable(name: "is_null", scope: !2, file: !1, line: 78, type: !7)
!13 = !DILocalVariable(name: "gep_bb", scope: !2, file: !1, line: 79, type: !7)
!14 = !DILocalVariable(name: "null_bb", scope: !2, file: !1, line: 80, type: !7)
!15 = !DILocalVariable(name: "tag_done_bb", scope: !2, file: !1, line: 81, type: !7)
!16 = !DILocalVariable(name: "val_ptr", scope: !2, file: !1, line: 86, type: !7)
!17 = !DILocalVariable(name: "tag_gep", scope: !2, file: !1, line: 87, type: !7)
!18 = !DILocalVariable(name: "tag_i8", scope: !2, file: !1, line: 88, type: !7)
!19 = !DILocalVariable(name: "tag_from_gep", scope: !2, file: !1, line: 89, type: !7)
!20 = !DILocalVariable(name: "prop_mask", scope: !2, file: !1, line: 94, type: !7)
!21 = !DILocalVariable(name: "tag_from_mask", scope: !2, file: !1, line: 95, type: !7)
!22 = !DILocalVariable(name: "ptag", scope: !2, file: !1, line: 100, type: !7)
!23 = !DILocalVariable(name: "val_ptr2", scope: !2, file: !1, line: 102, type: !7)
!24 = !DILocalVariable(name: "zero", scope: !2, file: !1, line: 104, type: !7)
!25 = !DILocalVariable(name: "cmp", scope: !2, file: !1, line: 105, type: !7)
!26 = !DILocalVariable(name: "ok_bb", scope: !2, file: !1, line: 106, type: !7)
!27 = !DILocalVariable(name: "err_bb", scope: !2, file: !1, line: 107, type: !7)
!28 = !DILocalVariable(name: "fn_llvm_ty", scope: !2, file: !1, line: 111, type: !7)
!29 = !DILocalVariable(name: "fn_ret_ty", scope: !2, file: !1, line: 112, type: !7)
!30 = !DILocalVariable(name: "pay_gep", scope: !2, file: !1, line: 119, type: !7)
!31 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 125, type: !7)
!32 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 126, type: !7)
!33 = !DILocalVariable(name: "zero", scope: !2, file: !1, line: 129, type: !7)
!34 = !DILocalVariable(name: "cmp", scope: !2, file: !1, line: 130, type: !7)
!35 = !DILocalVariable(name: "ok_bb", scope: !2, file: !1, line: 131, type: !7)
!36 = !DILocalVariable(name: "err_bb", scope: !2, file: !1, line: 132, type: !7)
!37 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 141, type: !7)
!38 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 142, type: !7)
!39 = !DILocation(line: 67, column: 5, scope: !2)
!40 = !DILocation(line: 67, scope: !2)
!41 = !DILocation(line: 68, column: 5, scope: !2)
!42 = !DILocation(line: 68, scope: !2)
!43 = !DILocation(line: 69, column: 5, scope: !2)
!44 = !DILocation(line: 69, scope: !2)
!45 = !DILocation(line: 73, column: 9, scope: !2)
!46 = !DILocation(line: 73, scope: !2)
!47 = !DILocation(line: 120, column: 13, scope: !2)
!48 = !DILocation(line: 125, column: 5, scope: !2)
!49 = !DILocation(line: 125, scope: !2)
!50 = !DILocation(line: 126, column: 5, scope: !2)
!51 = !DILocation(line: 126, scope: !2)
!52 = !DILocation(line: 129, column: 5, scope: !2)
!53 = !DILocation(line: 129, scope: !2)
!54 = !DILocation(line: 130, column: 5, scope: !2)
!55 = !DILocation(line: 130, scope: !2)
!56 = !DILocation(line: 131, column: 5, scope: !2)
!57 = !DILocation(line: 131, scope: !2)
!58 = !DILocation(line: 132, column: 5, scope: !2)
!59 = !DILocation(line: 132, scope: !2)
!60 = !DILocation(line: 141, column: 5, scope: !2)
!61 = !DILocation(line: 141, scope: !2)
!62 = !DILocation(line: 142, column: 5, scope: !2)
!63 = !DILocation(line: 142, scope: !2)
!64 = !DILocation(line: 143, column: 5, scope: !2)
!65 = !DILocation(line: 74, column: 35, scope: !2)
!66 = !DILocation(line: 77, column: 13, scope: !2)
!67 = !DILocation(line: 77, scope: !2)
!68 = !DILocation(line: 78, column: 13, scope: !2)
!69 = !DILocation(line: 78, scope: !2)
!70 = !DILocation(line: 79, column: 13, scope: !2)
!71 = !DILocation(line: 79, scope: !2)
!72 = !DILocation(line: 80, column: 13, scope: !2)
!73 = !DILocation(line: 80, scope: !2)
!74 = !DILocation(line: 81, column: 13, scope: !2)
!75 = !DILocation(line: 81, scope: !2)
!76 = !DILocation(line: 86, column: 13, scope: !2)
!77 = !DILocation(line: 86, scope: !2)
!78 = !DILocation(line: 87, column: 13, scope: !2)
!79 = !DILocation(line: 87, scope: !2)
!80 = !DILocation(line: 88, column: 13, scope: !2)
!81 = !DILocation(line: 88, scope: !2)
!82 = !DILocation(line: 89, column: 13, scope: !2)
!83 = !DILocation(line: 89, scope: !2)
!84 = !DILocation(line: 94, column: 13, scope: !2)
!85 = !DILocation(line: 94, scope: !2)
!86 = !DILocation(line: 95, column: 13, scope: !2)
!87 = !DILocation(line: 95, scope: !2)
!88 = !DILocation(line: 100, column: 13, scope: !2)
!89 = !DILocation(line: 100, scope: !2)
!90 = !DILocation(line: 102, column: 13, scope: !2)
!91 = !DILocation(line: 102, scope: !2)
!92 = !DILocation(line: 104, column: 13, scope: !2)
!93 = !DILocation(line: 104, scope: !2)
!94 = !DILocation(line: 105, column: 13, scope: !2)
!95 = !DILocation(line: 105, scope: !2)
!96 = !DILocation(line: 106, column: 13, scope: !2)
!97 = !DILocation(line: 106, scope: !2)
!98 = !DILocation(line: 107, column: 13, scope: !2)
!99 = !DILocation(line: 107, scope: !2)
!100 = !DILocation(line: 111, column: 13, scope: !2)
!101 = !DILocation(line: 111, scope: !2)
!102 = !DILocation(line: 112, column: 13, scope: !2)
!103 = !DILocation(line: 112, scope: !2)
!104 = !DILocation(line: 119, column: 13, scope: !2)
!105 = !DILocation(line: 119, scope: !2)
!106 = distinct !DISubprogram(name: "codegen_fallback", linkageName: "codegen_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150}
!108 = !DILocalVariable(name: "val", scope: !106, file: !1, line: 147, type: !7)
!109 = !DILocalVariable(name: "b", scope: !106, file: !1, line: 148, type: !7)
!110 = !DILocalVariable(name: "fn_val", scope: !106, file: !1, line: 149, type: !7)
!111 = !DILocalVariable(name: "enum_ty", scope: !106, file: !1, line: 153, type: !7)
!112 = !DILocalVariable(name: "null_zero", scope: !106, file: !1, line: 157, type: !7)
!113 = !DILocalVariable(name: "is_null", scope: !106, file: !1, line: 158, type: !7)
!114 = !DILocalVariable(name: "gep_bb", scope: !106, file: !1, line: 159, type: !7)
!115 = !DILocalVariable(name: "null_bb", scope: !106, file: !1, line: 160, type: !7)
!116 = !DILocalVariable(name: "tag_done_bb", scope: !106, file: !1, line: 161, type: !7)
!117 = !DILocalVariable(name: "val_ptr", scope: !106, file: !1, line: 166, type: !7)
!118 = !DILocalVariable(name: "tag_gep", scope: !106, file: !1, line: 167, type: !7)
!119 = !DILocalVariable(name: "tag_i8", scope: !106, file: !1, line: 168, type: !7)
!120 = !DILocalVariable(name: "tag_from_gep", scope: !106, file: !1, line: 169, type: !7)
!121 = !DILocalVariable(name: "fb_mask_val", scope: !106, file: !1, line: 174, type: !7)
!122 = !DILocalVariable(name: "tag_from_mask", scope: !106, file: !1, line: 175, type: !7)
!123 = !DILocalVariable(name: "ftag", scope: !106, file: !1, line: 180, type: !7)
!124 = !DILocalVariable(name: "val_ptr2", scope: !106, file: !1, line: 182, type: !7)
!125 = !DILocalVariable(name: "zero", scope: !106, file: !1, line: 184, type: !7)
!126 = !DILocalVariable(name: "cmp", scope: !106, file: !1, line: 185, type: !7)
!127 = !DILocalVariable(name: "ok_bb", scope: !106, file: !1, line: 186, type: !7)
!128 = !DILocalVariable(name: "fallback_bb", scope: !106, file: !1, line: 187, type: !7)
!129 = !DILocalVariable(name: "merge_bb", scope: !106, file: !1, line: 188, type: !7)
!130 = !DILocalVariable(name: "pay_gep", scope: !106, file: !1, line: 191, type: !7)
!131 = !DILocalVariable(name: "payload", scope: !106, file: !1, line: 192, type: !7)
!132 = !DILocalVariable(name: "ok_exit", scope: !106, file: !1, line: 193, type: !7)
!133 = !DILocalVariable(name: "default_val", scope: !106, file: !1, line: 196, type: !7)
!134 = !DILocalVariable(name: "fb_exit", scope: !106, file: !1, line: 197, type: !7)
!135 = !DILocalVariable(name: "fb_has_term", scope: !106, file: !1, line: 198, type: !7)
!136 = !DILocalVariable(name: "phi", scope: !106, file: !1, line: 206, type: !7)
!137 = !DILocalVariable(name: "mask", scope: !106, file: !1, line: 213, type: !7)
!138 = !DILocalVariable(name: "tag", scope: !106, file: !1, line: 214, type: !7)
!139 = !DILocalVariable(name: "zero", scope: !106, file: !1, line: 217, type: !7)
!140 = !DILocalVariable(name: "cmp", scope: !106, file: !1, line: 218, type: !7)
!141 = !DILocalVariable(name: "ok_bb", scope: !106, file: !1, line: 219, type: !7)
!142 = !DILocalVariable(name: "fallback_bb", scope: !106, file: !1, line: 220, type: !7)
!143 = !DILocalVariable(name: "merge_bb", scope: !106, file: !1, line: 221, type: !7)
!144 = !DILocalVariable(name: "eight", scope: !106, file: !1, line: 226, type: !7)
!145 = !DILocalVariable(name: "payload", scope: !106, file: !1, line: 227, type: !7)
!146 = !DILocalVariable(name: "ok_exit", scope: !106, file: !1, line: 228, type: !7)
!147 = !DILocalVariable(name: "default_val", scope: !106, file: !1, line: 233, type: !7)
!148 = !DILocalVariable(name: "fb_exit", scope: !106, file: !1, line: 234, type: !7)
!149 = !DILocalVariable(name: "fb_has_term", scope: !106, file: !1, line: 235, type: !7)
!150 = !DILocalVariable(name: "phi", scope: !106, file: !1, line: 246, type: !7)
!151 = !DILocation(line: 147, column: 5, scope: !106)
!152 = !DILocation(line: 147, scope: !106)
!153 = !DILocation(line: 148, column: 5, scope: !106)
!154 = !DILocation(line: 148, scope: !106)
!155 = !DILocation(line: 149, column: 5, scope: !106)
!156 = !DILocation(line: 149, scope: !106)
!157 = !DILocation(line: 153, column: 9, scope: !106)
!158 = !DILocation(line: 153, scope: !106)
!159 = !DILocation(line: 208, column: 13, scope: !106)
!160 = !DILocation(line: 213, column: 5, scope: !106)
!161 = !DILocation(line: 213, scope: !106)
!162 = !DILocation(line: 214, column: 5, scope: !106)
!163 = !DILocation(line: 214, scope: !106)
!164 = !DILocation(line: 217, column: 5, scope: !106)
!165 = !DILocation(line: 217, scope: !106)
!166 = !DILocation(line: 218, column: 5, scope: !106)
!167 = !DILocation(line: 218, scope: !106)
!168 = !DILocation(line: 219, column: 5, scope: !106)
!169 = !DILocation(line: 219, scope: !106)
!170 = !DILocation(line: 220, column: 5, scope: !106)
!171 = !DILocation(line: 220, scope: !106)
!172 = !DILocation(line: 221, column: 5, scope: !106)
!173 = !DILocation(line: 221, scope: !106)
!174 = !DILocation(line: 226, column: 5, scope: !106)
!175 = !DILocation(line: 226, scope: !106)
!176 = !DILocation(line: 227, column: 5, scope: !106)
!177 = !DILocation(line: 227, scope: !106)
!178 = !DILocation(line: 228, column: 5, scope: !106)
!179 = !DILocation(line: 228, scope: !106)
!180 = !DILocation(line: 233, column: 5, scope: !106)
!181 = !DILocation(line: 233, scope: !106)
!182 = !DILocation(line: 234, column: 5, scope: !106)
!183 = !DILocation(line: 234, scope: !106)
!184 = !DILocation(line: 235, column: 5, scope: !106)
!185 = !DILocation(line: 235, scope: !106)
!186 = !DILocation(line: 154, column: 35, scope: !106)
!187 = !DILocation(line: 157, column: 13, scope: !106)
!188 = !DILocation(line: 157, scope: !106)
!189 = !DILocation(line: 158, column: 13, scope: !106)
!190 = !DILocation(line: 158, scope: !106)
!191 = !DILocation(line: 159, column: 13, scope: !106)
!192 = !DILocation(line: 159, scope: !106)
!193 = !DILocation(line: 160, column: 13, scope: !106)
!194 = !DILocation(line: 160, scope: !106)
!195 = !DILocation(line: 161, column: 13, scope: !106)
!196 = !DILocation(line: 161, scope: !106)
!197 = !DILocation(line: 166, column: 13, scope: !106)
!198 = !DILocation(line: 166, scope: !106)
!199 = !DILocation(line: 167, column: 13, scope: !106)
!200 = !DILocation(line: 167, scope: !106)
!201 = !DILocation(line: 168, column: 13, scope: !106)
!202 = !DILocation(line: 168, scope: !106)
!203 = !DILocation(line: 169, column: 13, scope: !106)
!204 = !DILocation(line: 169, scope: !106)
!205 = !DILocation(line: 174, column: 13, scope: !106)
!206 = !DILocation(line: 174, scope: !106)
!207 = !DILocation(line: 175, column: 13, scope: !106)
!208 = !DILocation(line: 175, scope: !106)
!209 = !DILocation(line: 180, column: 13, scope: !106)
!210 = !DILocation(line: 180, scope: !106)
!211 = !DILocation(line: 182, column: 13, scope: !106)
!212 = !DILocation(line: 182, scope: !106)
!213 = !DILocation(line: 184, column: 13, scope: !106)
!214 = !DILocation(line: 184, scope: !106)
!215 = !DILocation(line: 185, column: 13, scope: !106)
!216 = !DILocation(line: 185, scope: !106)
!217 = !DILocation(line: 186, column: 13, scope: !106)
!218 = !DILocation(line: 186, scope: !106)
!219 = !DILocation(line: 187, column: 13, scope: !106)
!220 = !DILocation(line: 187, scope: !106)
!221 = !DILocation(line: 188, column: 13, scope: !106)
!222 = !DILocation(line: 188, scope: !106)
!223 = !DILocation(line: 191, column: 13, scope: !106)
!224 = !DILocation(line: 191, scope: !106)
!225 = !DILocation(line: 192, column: 13, scope: !106)
!226 = !DILocation(line: 192, scope: !106)
!227 = !DILocation(line: 193, column: 13, scope: !106)
!228 = !DILocation(line: 193, scope: !106)
!229 = !DILocation(line: 196, column: 13, scope: !106)
!230 = !DILocation(line: 196, scope: !106)
!231 = !DILocation(line: 197, column: 13, scope: !106)
!232 = !DILocation(line: 197, scope: !106)
!233 = !DILocation(line: 198, column: 13, scope: !106)
!234 = !DILocation(line: 198, scope: !106)
!235 = !DILocation(line: 204, column: 17, scope: !106)
!236 = !DILocation(line: 206, column: 13, scope: !106)
!237 = !DILocation(line: 206, scope: !106)
!238 = !DILocation(line: 244, column: 9, scope: !106)
!239 = !DILocation(line: 246, column: 5, scope: !106)
!240 = !DILocation(line: 246, scope: !106)
!241 = !DILocation(line: 248, column: 5, scope: !106)
!242 = distinct !DISubprogram(name: "emit_test_loc", linkageName: "emit_test_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !243)
!243 = !{!244, !245, !246, !247, !248, !249, !250, !251, !252}
!244 = !DILocalVariable(name: "file", scope: !242, file: !1, line: 257, type: !7)
!245 = !DILocalVariable(name: "line", scope: !242, file: !1, line: 258, type: !7)
!246 = !DILocalVariable(name: "loc_str", scope: !242, file: !1, line: 259, type: !7)
!247 = !DILocalVariable(name: "loc_ptr", scope: !242, file: !1, line: 260, type: !7)
!248 = !DILocalVariable(name: "loc_args", scope: !242, file: !1, line: 261, type: !7)
!249 = !DILocalVariable(name: "set_loc", scope: !242, file: !1, line: 263, type: !7)
!250 = !DILocalVariable(name: "ptypes", scope: !242, file: !1, line: 265, type: !7)
!251 = !DILocalVariable(name: "ft", scope: !242, file: !1, line: 267, type: !7)
!252 = !DILocalVariable(name: "fn_ty", scope: !242, file: !1, line: 270, type: !7)
!253 = !DILocation(line: 257, column: 5, scope: !242)
!254 = !DILocation(line: 257, scope: !242)
!255 = !DILocation(line: 258, column: 5, scope: !242)
!256 = !DILocation(line: 258, scope: !242)
!257 = !DILocation(line: 259, column: 5, scope: !242)
!258 = !DILocation(line: 259, scope: !242)
!259 = !DILocation(line: 260, column: 5, scope: !242)
!260 = !DILocation(line: 260, scope: !242)
!261 = !DILocation(line: 261, column: 5, scope: !242)
!262 = !DILocation(line: 261, scope: !242)
!263 = !DILocation(line: 263, column: 5, scope: !242)
!264 = !DILocation(line: 263, scope: !242)
!265 = !DILocation(line: 265, column: 9, scope: !242)
!266 = !DILocation(line: 265, scope: !242)
!267 = !DILocation(line: 267, column: 9, scope: !242)
!268 = !DILocation(line: 267, scope: !242)
!269 = !DILocation(line: 270, column: 9, scope: !242)
!270 = !DILocation(line: 270, scope: !242)
!271 = distinct !DISubprogram(name: "try_rewrite_test_assert", linkageName: "try_rewrite_test_assert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !272)
!272 = !{!273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345, !346}
!273 = !DILocalVariable(name: "NOT_TEST_ASSERT", scope: !271, file: !1, line: 278, type: !7)
!274 = !DILocalVariable(name: "fn_name", scope: !271, file: !1, line: 283, type: !7)
!275 = !DILocalVariable(name: "args", scope: !271, file: !1, line: 284, type: !7)
!276 = !DILocalVariable(name: "arg_count", scope: !271, file: !1, line: 285, type: !7)
!277 = !DILocalVariable(name: "is_str", scope: !271, file: !1, line: 289, type: !7)
!278 = !DILocalVariable(name: "a", scope: !271, file: !1, line: 290, type: !7)
!279 = !DILocalVariable(name: "b", scope: !271, file: !1, line: 291, type: !7)
!280 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 292, type: !7)
!281 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 297, type: !7)
!282 = !DILocalVariable(name: "str_ptypes", scope: !271, file: !1, line: 299, type: !7)
!283 = !DILocalVariable(name: "str_fn_ty", scope: !271, file: !1, line: 302, type: !7)
!284 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 305, type: !7)
!285 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 308, type: !7)
!286 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 309, type: !7)
!287 = !DILocalVariable(name: "is_str", scope: !271, file: !1, line: 313, type: !7)
!288 = !DILocalVariable(name: "a", scope: !271, file: !1, line: 314, type: !7)
!289 = !DILocalVariable(name: "b", scope: !271, file: !1, line: 315, type: !7)
!290 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 316, type: !7)
!291 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 321, type: !7)
!292 = !DILocalVariable(name: "str_ptypes", scope: !271, file: !1, line: 323, type: !7)
!293 = !DILocalVariable(name: "str_fn_ty", scope: !271, file: !1, line: 326, type: !7)
!294 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 329, type: !7)
!295 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 332, type: !7)
!296 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 333, type: !7)
!297 = !DILocalVariable(name: "cond", scope: !271, file: !1, line: 337, type: !7)
!298 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 338, type: !7)
!299 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 341, type: !7)
!300 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 342, type: !7)
!301 = !DILocalVariable(name: "cond", scope: !271, file: !1, line: 346, type: !7)
!302 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 347, type: !7)
!303 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 350, type: !7)
!304 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 351, type: !7)
!305 = !DILocalVariable(name: "a", scope: !271, file: !1, line: 356, type: !7)
!306 = !DILocalVariable(name: "b", scope: !271, file: !1, line: 357, type: !7)
!307 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 358, type: !7)
!308 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 362, type: !7)
!309 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 363, type: !7)
!310 = !DILocalVariable(name: "cond", scope: !271, file: !1, line: 367, type: !7)
!311 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 368, type: !7)
!312 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 371, type: !7)
!313 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 372, type: !7)
!314 = !DILocalVariable(name: "a", scope: !271, file: !1, line: 377, type: !7)
!315 = !DILocalVariable(name: "b", scope: !271, file: !1, line: 378, type: !7)
!316 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 379, type: !7)
!317 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 383, type: !7)
!318 = !DILocalVariable(name: "ptypes", scope: !271, file: !1, line: 385, type: !7)
!319 = !DILocalVariable(name: "ft", scope: !271, file: !1, line: 388, type: !7)
!320 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 391, type: !7)
!321 = !DILocalVariable(name: "a", scope: !271, file: !1, line: 396, type: !7)
!322 = !DILocalVariable(name: "b", scope: !271, file: !1, line: 397, type: !7)
!323 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 398, type: !7)
!324 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 402, type: !7)
!325 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 403, type: !7)
!326 = !DILocalVariable(name: "a", scope: !271, file: !1, line: 407, type: !7)
!327 = !DILocalVariable(name: "b", scope: !271, file: !1, line: 408, type: !7)
!328 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 409, type: !7)
!329 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 413, type: !7)
!330 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 414, type: !7)
!331 = !DILocalVariable(name: "a", scope: !271, file: !1, line: 418, type: !7)
!332 = !DILocalVariable(name: "b", scope: !271, file: !1, line: 419, type: !7)
!333 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 420, type: !7)
!334 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 424, type: !7)
!335 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 425, type: !7)
!336 = !DILocalVariable(name: "a", scope: !271, file: !1, line: 429, type: !7)
!337 = !DILocalVariable(name: "b", scope: !271, file: !1, line: 430, type: !7)
!338 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 431, type: !7)
!339 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 435, type: !7)
!340 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 436, type: !7)
!341 = !DILocalVariable(name: "msg", scope: !271, file: !1, line: 441, type: !7)
!342 = !DILocalVariable(name: "avals", scope: !271, file: !1, line: 442, type: !7)
!343 = !DILocalVariable(name: "rt", scope: !271, file: !1, line: 445, type: !7)
!344 = !DILocalVariable(name: "ptypes", scope: !271, file: !1, line: 447, type: !7)
!345 = !DILocalVariable(name: "ft", scope: !271, file: !1, line: 449, type: !7)
!346 = !DILocalVariable(name: "fn_ty", scope: !271, file: !1, line: 452, type: !7)
!347 = !DILocation(line: 278, column: 5, scope: !271)
!348 = !DILocation(line: 278, scope: !271)
!349 = !DILocation(line: 457, column: 16, scope: !271)
!350 = !DILocation(line: 459, column: 5, scope: !271)
!351 = !DILocation(line: 283, column: 13, scope: !271)
!352 = !DILocation(line: 283, scope: !271)
!353 = !DILocation(line: 284, column: 13, scope: !271)
!354 = !DILocation(line: 284, scope: !271)
!355 = !DILocation(line: 285, column: 13, scope: !271)
!356 = !DILocation(line: 285, scope: !271)
!357 = !DILocation(line: 455, column: 13, scope: !271)
!358 = !DILocation(line: 289, column: 17, scope: !271)
!359 = !DILocation(line: 310, column: 17, scope: !271)
!360 = !DILocation(line: 289, scope: !271)
!361 = !DILocation(line: 290, column: 17, scope: !271)
!362 = !DILocation(line: 290, scope: !271)
!363 = !DILocation(line: 291, column: 17, scope: !271)
!364 = !DILocation(line: 291, scope: !271)
!365 = !DILocation(line: 292, column: 17, scope: !271)
!366 = !DILocation(line: 292, scope: !271)
!367 = !DILocation(line: 297, column: 21, scope: !271)
!368 = !DILocation(line: 297, scope: !271)
!369 = !DILocation(line: 306, column: 21, scope: !271)
!370 = !DILocation(line: 308, column: 17, scope: !271)
!371 = !DILocation(line: 308, scope: !271)
!372 = !DILocation(line: 309, column: 17, scope: !271)
!373 = !DILocation(line: 309, scope: !271)
!374 = !DILocation(line: 299, column: 25, scope: !271)
!375 = !DILocation(line: 299, scope: !271)
!376 = !DILocation(line: 302, column: 25, scope: !271)
!377 = !DILocation(line: 302, scope: !271)
!378 = !DILocation(line: 303, column: 25, scope: !271)
!379 = !DILocation(line: 305, column: 21, scope: !271)
!380 = !DILocation(line: 305, scope: !271)
!381 = !DILocation(line: 313, column: 17, scope: !271)
!382 = !DILocation(line: 334, column: 17, scope: !271)
!383 = !DILocation(line: 313, scope: !271)
!384 = !DILocation(line: 314, column: 17, scope: !271)
!385 = !DILocation(line: 314, scope: !271)
!386 = !DILocation(line: 315, column: 17, scope: !271)
!387 = !DILocation(line: 315, scope: !271)
!388 = !DILocation(line: 316, column: 17, scope: !271)
!389 = !DILocation(line: 316, scope: !271)
!390 = !DILocation(line: 321, column: 21, scope: !271)
!391 = !DILocation(line: 321, scope: !271)
!392 = !DILocation(line: 330, column: 21, scope: !271)
!393 = !DILocation(line: 332, column: 17, scope: !271)
!394 = !DILocation(line: 332, scope: !271)
!395 = !DILocation(line: 333, column: 17, scope: !271)
!396 = !DILocation(line: 333, scope: !271)
!397 = !DILocation(line: 323, column: 25, scope: !271)
!398 = !DILocation(line: 323, scope: !271)
!399 = !DILocation(line: 326, column: 25, scope: !271)
!400 = !DILocation(line: 326, scope: !271)
!401 = !DILocation(line: 327, column: 25, scope: !271)
!402 = !DILocation(line: 329, column: 21, scope: !271)
!403 = !DILocation(line: 329, scope: !271)
!404 = !DILocation(line: 337, column: 17, scope: !271)
!405 = !DILocation(line: 337, scope: !271)
!406 = !DILocation(line: 338, column: 17, scope: !271)
!407 = !DILocation(line: 338, scope: !271)
!408 = !DILocation(line: 341, column: 17, scope: !271)
!409 = !DILocation(line: 341, scope: !271)
!410 = !DILocation(line: 342, column: 17, scope: !271)
!411 = !DILocation(line: 342, scope: !271)
!412 = !DILocation(line: 343, column: 17, scope: !271)
!413 = !DILocation(line: 346, column: 17, scope: !271)
!414 = !DILocation(line: 346, scope: !271)
!415 = !DILocation(line: 347, column: 17, scope: !271)
!416 = !DILocation(line: 347, scope: !271)
!417 = !DILocation(line: 350, column: 17, scope: !271)
!418 = !DILocation(line: 350, scope: !271)
!419 = !DILocation(line: 351, column: 17, scope: !271)
!420 = !DILocation(line: 351, scope: !271)
!421 = !DILocation(line: 352, column: 17, scope: !271)
!422 = !DILocation(line: 356, column: 17, scope: !271)
!423 = !DILocation(line: 356, scope: !271)
!424 = !DILocation(line: 357, column: 17, scope: !271)
!425 = !DILocation(line: 357, scope: !271)
!426 = !DILocation(line: 358, column: 17, scope: !271)
!427 = !DILocation(line: 358, scope: !271)
!428 = !DILocation(line: 362, column: 17, scope: !271)
!429 = !DILocation(line: 362, scope: !271)
!430 = !DILocation(line: 363, column: 17, scope: !271)
!431 = !DILocation(line: 363, scope: !271)
!432 = !DILocation(line: 364, column: 17, scope: !271)
!433 = !DILocation(line: 367, column: 17, scope: !271)
!434 = !DILocation(line: 367, scope: !271)
!435 = !DILocation(line: 368, column: 17, scope: !271)
!436 = !DILocation(line: 368, scope: !271)
!437 = !DILocation(line: 371, column: 17, scope: !271)
!438 = !DILocation(line: 371, scope: !271)
!439 = !DILocation(line: 372, column: 17, scope: !271)
!440 = !DILocation(line: 372, scope: !271)
!441 = !DILocation(line: 373, column: 17, scope: !271)
!442 = !DILocation(line: 377, column: 17, scope: !271)
!443 = !DILocation(line: 377, scope: !271)
!444 = !DILocation(line: 378, column: 17, scope: !271)
!445 = !DILocation(line: 378, scope: !271)
!446 = !DILocation(line: 379, column: 17, scope: !271)
!447 = !DILocation(line: 379, scope: !271)
!448 = !DILocation(line: 383, column: 17, scope: !271)
!449 = !DILocation(line: 383, scope: !271)
!450 = !DILocation(line: 392, column: 17, scope: !271)
!451 = !DILocation(line: 385, column: 21, scope: !271)
!452 = !DILocation(line: 385, scope: !271)
!453 = !DILocation(line: 388, column: 21, scope: !271)
!454 = !DILocation(line: 388, scope: !271)
!455 = !DILocation(line: 389, column: 21, scope: !271)
!456 = !DILocation(line: 391, column: 17, scope: !271)
!457 = !DILocation(line: 391, scope: !271)
!458 = !DILocation(line: 396, column: 17, scope: !271)
!459 = !DILocation(line: 396, scope: !271)
!460 = !DILocation(line: 397, column: 17, scope: !271)
!461 = !DILocation(line: 397, scope: !271)
!462 = !DILocation(line: 398, column: 17, scope: !271)
!463 = !DILocation(line: 398, scope: !271)
!464 = !DILocation(line: 402, column: 17, scope: !271)
!465 = !DILocation(line: 402, scope: !271)
!466 = !DILocation(line: 403, column: 17, scope: !271)
!467 = !DILocation(line: 403, scope: !271)
!468 = !DILocation(line: 404, column: 17, scope: !271)
!469 = !DILocation(line: 407, column: 17, scope: !271)
!470 = !DILocation(line: 407, scope: !271)
!471 = !DILocation(line: 408, column: 17, scope: !271)
!472 = !DILocation(line: 408, scope: !271)
!473 = !DILocation(line: 409, column: 17, scope: !271)
!474 = !DILocation(line: 409, scope: !271)
!475 = !DILocation(line: 413, column: 17, scope: !271)
!476 = !DILocation(line: 413, scope: !271)
!477 = !DILocation(line: 414, column: 17, scope: !271)
!478 = !DILocation(line: 414, scope: !271)
!479 = !DILocation(line: 415, column: 17, scope: !271)
!480 = !DILocation(line: 418, column: 17, scope: !271)
!481 = !DILocation(line: 418, scope: !271)
!482 = !DILocation(line: 419, column: 17, scope: !271)
!483 = !DILocation(line: 419, scope: !271)
!484 = !DILocation(line: 420, column: 17, scope: !271)
!485 = !DILocation(line: 420, scope: !271)
!486 = !DILocation(line: 424, column: 17, scope: !271)
!487 = !DILocation(line: 424, scope: !271)
!488 = !DILocation(line: 425, column: 17, scope: !271)
!489 = !DILocation(line: 425, scope: !271)
!490 = !DILocation(line: 426, column: 17, scope: !271)
!491 = !DILocation(line: 429, column: 17, scope: !271)
!492 = !DILocation(line: 429, scope: !271)
!493 = !DILocation(line: 430, column: 17, scope: !271)
!494 = !DILocation(line: 430, scope: !271)
!495 = !DILocation(line: 431, column: 17, scope: !271)
!496 = !DILocation(line: 431, scope: !271)
!497 = !DILocation(line: 435, column: 17, scope: !271)
!498 = !DILocation(line: 435, scope: !271)
!499 = !DILocation(line: 436, column: 17, scope: !271)
!500 = !DILocation(line: 436, scope: !271)
!501 = !DILocation(line: 437, column: 17, scope: !271)
!502 = !DILocation(line: 441, column: 17, scope: !271)
!503 = !DILocation(line: 441, scope: !271)
!504 = !DILocation(line: 442, column: 17, scope: !271)
!505 = !DILocation(line: 442, scope: !271)
!506 = !DILocation(line: 445, column: 17, scope: !271)
!507 = !DILocation(line: 445, scope: !271)
!508 = !DILocation(line: 453, column: 17, scope: !271)
!509 = !DILocation(line: 447, column: 21, scope: !271)
!510 = !DILocation(line: 447, scope: !271)
!511 = !DILocation(line: 449, column: 21, scope: !271)
!512 = !DILocation(line: 449, scope: !271)
!513 = !DILocation(line: 450, column: 21, scope: !271)
!514 = !DILocation(line: 452, column: 17, scope: !271)
!515 = !DILocation(line: 452, scope: !271)
