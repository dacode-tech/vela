; ModuleID = 'bootstrap/stage2/src/codegen/expr_error.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_error.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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
@.vstr.10 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.val.int\00" }>
@.vstr.11 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"prop.tag.mask\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.tag\00" }>
@.vstr.13 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"prop.ptr2\00" }>
@.vstr.14 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"prop.is_ok\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"prop.ok\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.err\00" }>
@.vstr.17 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.pay.ptr\00" }>
@.vstr.18 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.payload\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.tag\00" }>
@.vstr.20 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"prop.is_ok\00" }>
@.vstr.21 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"prop.ok\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.err\00" }>
@.vstr.23 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.payload\00" }>
@.vstr.24 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.26 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.is.null\00" }>
@.vstr.27 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.gep\00" }>
@.vstr.28 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.null\00" }>
@.vstr.29 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.done\00" }>
@.vstr.30 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.ptr\00" }>
@.vstr.31 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.ptr\00" }>
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"fb.tag.i8\00" }>
@.vstr.33 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.ext\00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.val.int\00" }>
@.vstr.35 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.mask\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.tag\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fb.ptr2\00" }>
@.vstr.38 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.is_ok\00" }>
@.vstr.39 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fb.ok\00" }>
@.vstr.40 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.fallback\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.merge\00" }>
@.vstr.42 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.pay.ptr\00" }>
@.vstr.43 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.payload\00" }>
@.vstr.44 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.val\00" }>
@.vstr.45 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.tag\00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.is_ok\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fb.ok\00" }>
@.vstr.48 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.fallback\00" }>
@.vstr.49 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.merge\00" }>
@.vstr.50 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.payload\00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.val\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"loc\00" }>
@.vstr.54 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__vela_test_set_loc\00" }>
@.vstr.55 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sl\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sl\00" }>
@.vstr.57 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_eq\00" }>
@.vstr.58 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_eq_str\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqs\00" }>
@.vstr.60 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqs\00" }>
@.vstr.61 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_eq\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"aeq\00" }>
@.vstr.63 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_ne\00" }>
@.vstr.64 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_ne_str\00" }>
@.vstr.65 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"anes\00" }>
@.vstr.66 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"anes\00" }>
@.vstr.67 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_ne\00" }>
@.vstr.68 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ane\00" }>
@.vstr.69 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"assert\00" }>
@.vstr.70 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_assert\00" }>
@.vstr.71 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"asrt\00" }>
@.vstr.72 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"expect\00" }>
@.vstr.73 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_expect\00" }>
@.vstr.74 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"exp\00" }>
@.vstr.75 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"assert_eq_i64\00" }>
@.vstr.76 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_eq\00" }>
@.vstr.77 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqi\00" }>
@.vstr.78 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"assert_true\00" }>
@.vstr.79 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_assert\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"at\00" }>
@.vstr.81 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"assert_contains\00" }>
@.vstr.82 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"__vela_test_assert_contains\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"acnt\00" }>
@.vstr.84 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"acnt\00" }>
@.vstr.85 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_gt\00" }>
@.vstr.86 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_gt\00" }>
@.vstr.87 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"agt\00" }>
@.vstr.88 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_lt\00" }>
@.vstr.89 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_lt\00" }>
@.vstr.90 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"alt\00" }>
@.vstr.91 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_ge\00" }>
@.vstr.92 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_ge\00" }>
@.vstr.93 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"age\00" }>
@.vstr.94 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_le\00" }>
@.vstr.95 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_le\00" }>
@.vstr.96 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ale\00" }>
@.vstr.97 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fail\00" }>
@.vstr.98 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_test_fail\00" }>
@.vstr.99 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.100 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildAnd(i64, i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildCall2(i64, i64, i64, i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildPhi(i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildAShr(i64, i64, i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_phi_add_incoming2(i64, i64, i64, i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMBuildGlobalStringPtr(i64, i64, i64)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @LLVMConstNull(i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @strlen(i64)

declare i64 @abi_is_typed()

declare i64 @codegen_expr(i64, i64)

declare i64 @expr_is_string(i64, i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @loc_num_str(i64)

declare i64 @codegen_target_ty_size(i64)

define i64 @codegen_propagate(i64 %0, i64 %1) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %e = alloca i64, align 8
  store i64 %1, ptr %e, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !40, !tbaa !41
  %e2 = load i64, ptr %e, align 8, !dbg !40, !tbaa !41
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !40
  %x = load i64, ptr %field, align 8, !dbg !40
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %x), !dbg !40
  %val = alloca i64, align 8, !dbg !40
  store i64 %call, ptr %val, align 8, !dbg !40
    #dbg_declare(ptr %val, !6, !DIExpression(), !45)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !46, !tbaa !41
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !46
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !46
  %builder = load i64, ptr %field5, align 8, !dbg !46
  %b = alloca i64, align 8, !dbg !46
  store i64 %builder, ptr %b, align 8, !dbg !46
    #dbg_declare(ptr %b, !8, !DIExpression(), !47)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !41
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !48
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 22, !dbg !48
  %current_fn = load i64, ptr %field8, align 8, !dbg !48
  %fn_val = alloca i64, align 8, !dbg !48
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !48
    #dbg_declare(ptr %fn_val, !9, !DIExpression(), !49)
  %call9 = call i64 @abi_is_typed(), !dbg !48
  %ne = icmp ne i64 %call9, 0, !dbg !48
  %ne.i64 = zext i1 %ne to i64, !dbg !48
  %cond = trunc i64 %ne.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  %enum_ty = alloca i64, align 8, !dbg !50
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !50, !tbaa !41
  %call11 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !50
  store i64 %call11, ptr %enum_ty, align 8, !dbg !50, !tbaa !41
    #dbg_declare(ptr %enum_ty, !10, !DIExpression(), !51)
  %enum_ty12 = load i64, ptr %enum_ty, align 8, !dbg !50, !tbaa !41
  %eq = icmp eq i64 %enum_ty12, 0, !dbg !50
  %eq.i64 = zext i1 %eq to i64, !dbg !50
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !50
  br i1 %cond13, label %then14, label %else15, !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !52

merge:                                            ; preds = %else, %merge25
  %ifval174 = phi i64 [ 0, %merge25 ], [ 0, %else ], !dbg !52
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !53, !tbaa !41
  %call176 = call i64 @codegen_target_ty_size(i64 %ctx175), !dbg !53
  %call177 = call i64 @LLVMConstInt(i64 %call176, i64 255, i64 0), !dbg !53
  %mask = alloca i64, align 8, !dbg !53
  store i64 %call177, ptr %mask, align 8, !dbg !53
    #dbg_declare(ptr %mask, !32, !DIExpression(), !54)
  %call178 = call i64 @LLVMBuildAnd(i64 %builder, i64 %call, i64 %call177, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !55
  %tag = alloca i64, align 8, !dbg !55
  store i64 %call178, ptr %tag, align 8, !dbg !55
    #dbg_declare(ptr %tag, !33, !DIExpression(), !56)
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !57, !tbaa !41
  %call180 = call i64 @codegen_target_ty_size(i64 %ctx179), !dbg !57
  %call181 = call i64 @LLVMConstInt(i64 %call180, i64 0, i64 0), !dbg !57
  %zero182 = alloca i64, align 8, !dbg !57
  store i64 %call181, ptr %zero182, align 8, !dbg !57
    #dbg_declare(ptr %zero182, !34, !DIExpression(), !58)
  %call183 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call178, i64 %call181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !59
  %cmp184 = alloca i64, align 8, !dbg !59
  store i64 %call183, ptr %cmp184, align 8, !dbg !59
    #dbg_declare(ptr %cmp184, !35, !DIExpression(), !60)
  %ctx185 = load i64, ptr %ctx, align 8, !dbg !61, !tbaa !41
  %s.ptr186 = inttoptr i64 %ctx185 to ptr, !dbg !61
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 0, !dbg !61
  %llvm_ctx188 = load i64, ptr %field187, align 8, !dbg !61
  %call189 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx188, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !61
  %ok_bb190 = alloca i64, align 8, !dbg !61
  store i64 %call189, ptr %ok_bb190, align 8, !dbg !61
    #dbg_declare(ptr %ok_bb190, !36, !DIExpression(), !62)
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !63, !tbaa !41
  %s.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !63
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr192, i32 0, i32 0, !dbg !63
  %llvm_ctx194 = load i64, ptr %field193, align 8, !dbg !63
  %call195 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx194, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !63
  %err_bb196 = alloca i64, align 8, !dbg !63
  store i64 %call195, ptr %err_bb196, align 8, !dbg !63
    #dbg_declare(ptr %err_bb196, !37, !DIExpression(), !64)
  %call197 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call183, i64 %call189, i64 %call195), !dbg !63
  %call198 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call195), !dbg !63
  %call199 = call i64 @LLVMBuildRet(i64 %builder, i64 %call), !dbg !63
  %call200 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call189), !dbg !63
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !65, !tbaa !41
  %call202 = call i64 @codegen_target_ty_size(i64 %ctx201), !dbg !65
  %call203 = call i64 @LLVMConstInt(i64 %call202, i64 8, i64 0), !dbg !65
  %eight = alloca i64, align 8, !dbg !65
  store i64 %call203, ptr %eight, align 8, !dbg !65
    #dbg_declare(ptr %eight, !38, !DIExpression(), !66)
  %call204 = call i64 @LLVMBuildAShr(i64 %builder, i64 %call, i64 %call203, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !67
  %payload = alloca i64, align 8, !dbg !67
  store i64 %call204, ptr %payload, align 8, !dbg !67
    #dbg_declare(ptr %payload, !39, !DIExpression(), !68)
  ret i64 %call204, !dbg !69

then14:                                           ; preds = %then
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !70, !tbaa !41
  %call18 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !70
  store i64 %call18, ptr %enum_ty, align 8, !dbg !70, !tbaa !41
  br label %merge16, !dbg !70

else15:                                           ; preds = %then
  br label %merge16, !dbg !70

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call18, %then14 ], [ 0, %else15 ], !dbg !70
  %enum_ty19 = load i64, ptr %enum_ty, align 8, !dbg !70, !tbaa !41
  %ne20 = icmp ne i64 %enum_ty19, 0, !dbg !70
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !70
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !70
  br i1 %cond22, label %then23, label %else24, !dbg !70

then23:                                           ; preds = %merge16
  %null_zero = alloca i64, align 8, !dbg !71
  store i64 0, ptr %null_zero, align 8, !dbg !71, !tbaa !41
    #dbg_declare(ptr %null_zero, !11, !DIExpression(), !72)
  %call26 = call i64 @LLVMTypeOf(i64 %call), !dbg !71
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !71, !tbaa !41
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !71
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 13, !dbg !71
  %ty_ptr = load i64, ptr %field29, align 8, !dbg !71
  %eq30 = icmp eq i64 %call26, %ty_ptr, !dbg !71
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !71
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !71
  br i1 %cond32, label %then33, label %else34, !dbg !71

else24:                                           ; preds = %merge16
  br label %merge25, !dbg !52

merge25:                                          ; preds = %else24
  br label %merge, !dbg !52

then33:                                           ; preds = %then23
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !73, !tbaa !41
  %s.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !73
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 13, !dbg !73
  %ty_ptr39 = load i64, ptr %field38, align 8, !dbg !73
  %call40 = call i64 @LLVMConstNull(i64 %ty_ptr39), !dbg !73
  store i64 %call40, ptr %null_zero, align 8, !dbg !73, !tbaa !41
  br label %merge35, !dbg !73

else34:                                           ; preds = %then23
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !74, !tbaa !41
  %call42 = call i64 @codegen_target_ty_size(i64 %ctx41), !dbg !74
  %call43 = call i64 @LLVMConstInt(i64 %call42, i64 0, i64 0), !dbg !74
  store i64 %call43, ptr %null_zero, align 8, !dbg !74, !tbaa !41
  br label %merge35, !dbg !74

merge35:                                          ; preds = %else34, %then33
  %ifval44 = phi i64 [ %call40, %then33 ], [ %call43, %else34 ], !dbg !74
  %null_zero45 = load i64, ptr %null_zero, align 8, !dbg !75, !tbaa !41
  %call46 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call, i64 %null_zero45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !75
  %is_null = alloca i64, align 8, !dbg !75
  store i64 %call46, ptr %is_null, align 8, !dbg !75
    #dbg_declare(ptr %is_null, !12, !DIExpression(), !76)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !77, !tbaa !41
  %s.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !77
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !77
  %llvm_ctx = load i64, ptr %field49, align 8, !dbg !77
  %call50 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !77
  %gep_bb = alloca i64, align 8, !dbg !77
  store i64 %call50, ptr %gep_bb, align 8, !dbg !77
    #dbg_declare(ptr %gep_bb, !13, !DIExpression(), !78)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !79, !tbaa !41
  %s.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !79
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !79
  %llvm_ctx54 = load i64, ptr %field53, align 8, !dbg !79
  %call55 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx54, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !79
  %null_bb = alloca i64, align 8, !dbg !79
  store i64 %call55, ptr %null_bb, align 8, !dbg !79
    #dbg_declare(ptr %null_bb, !14, !DIExpression(), !80)
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !81, !tbaa !41
  %s.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !81
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !81
  %llvm_ctx59 = load i64, ptr %field58, align 8, !dbg !81
  %call60 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx59, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !81
  %tag_done_bb = alloca i64, align 8, !dbg !81
  store i64 %call60, ptr %tag_done_bb, align 8, !dbg !81
    #dbg_declare(ptr %tag_done_bb, !15, !DIExpression(), !82)
  %call61 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call46, i64 %call55, i64 %call50), !dbg !81
  %call62 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call50), !dbg !81
  %val_ptr = alloca i64, align 8, !dbg !83
  store i64 0, ptr %val_ptr, align 8, !dbg !83, !tbaa !41
    #dbg_declare(ptr %val_ptr, !16, !DIExpression(), !84)
  %call63 = call i64 @LLVMTypeOf(i64 %call), !dbg !83
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !83, !tbaa !41
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !83
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 13, !dbg !83
  %ty_ptr67 = load i64, ptr %field66, align 8, !dbg !83
  %eq68 = icmp eq i64 %call63, %ty_ptr67, !dbg !83
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !83
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !83
  br i1 %cond70, label %then71, label %else72, !dbg !83

then71:                                           ; preds = %merge35
  store i64 %call, ptr %val_ptr, align 8, !dbg !85, !tbaa !41
  br label %merge73, !dbg !85

else72:                                           ; preds = %merge35
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !86, !tbaa !41
  %s.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !86
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 13, !dbg !86
  %ty_ptr77 = load i64, ptr %field76, align 8, !dbg !86
  %call78 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call, i64 %ty_ptr77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !86
  store i64 %call78, ptr %val_ptr, align 8, !dbg !86, !tbaa !41
  br label %merge73, !dbg !86

merge73:                                          ; preds = %else72, %then71
  %ifval79 = phi i64 [ %call, %then71 ], [ %call78, %else72 ], !dbg !86
  %enum_ty80 = load i64, ptr %enum_ty, align 8, !dbg !87, !tbaa !41
  %val_ptr81 = load i64, ptr %val_ptr, align 8, !dbg !87, !tbaa !41
  %call82 = call i64 @vela_build_struct_gep(i64 %builder, i64 %enum_ty80, i64 %val_ptr81, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !87
  %tag_gep = alloca i64, align 8, !dbg !87
  store i64 %call82, ptr %tag_gep, align 8, !dbg !87
    #dbg_declare(ptr %tag_gep, !17, !DIExpression(), !88)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !89, !tbaa !41
  %s.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !89
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 7, !dbg !89
  %ty_i8 = load i64, ptr %field85, align 8, !dbg !89
  %call86 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_i8, i64 %call82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !89
  %tag_i8 = alloca i64, align 8, !dbg !89
  store i64 %call86, ptr %tag_i8, align 8, !dbg !89
    #dbg_declare(ptr %tag_i8, !18, !DIExpression(), !90)
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !91, !tbaa !41
  %call88 = call i64 @codegen_target_ty_size(i64 %ctx87), !dbg !91
  %call89 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call86, i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !91
  %tag_from_gep = alloca i64, align 8, !dbg !91
  store i64 %call89, ptr %tag_from_gep, align 8, !dbg !91
    #dbg_declare(ptr %tag_from_gep, !19, !DIExpression(), !92)
  %call90 = call i64 @LLVMBuildBr(i64 %builder, i64 %call60), !dbg !91
  %call91 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call55), !dbg !91
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !93, !tbaa !41
  %call93 = call i64 @codegen_target_ty_size(i64 %ctx92), !dbg !93
  %call94 = call i64 @LLVMConstInt(i64 %call93, i64 255, i64 0), !dbg !93
  %prop_mask = alloca i64, align 8, !dbg !93
  store i64 %call94, ptr %prop_mask, align 8, !dbg !93
    #dbg_declare(ptr %prop_mask, !20, !DIExpression(), !94)
  %prop_val_int = alloca i64, align 8, !dbg !95
  store i64 0, ptr %prop_val_int, align 8, !dbg !95, !tbaa !41
    #dbg_declare(ptr %prop_val_int, !21, !DIExpression(), !96)
  %call95 = call i64 @LLVMTypeOf(i64 %call), !dbg !95
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !95, !tbaa !41
  %s.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !95
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 13, !dbg !95
  %ty_ptr99 = load i64, ptr %field98, align 8, !dbg !95
  %eq100 = icmp eq i64 %call95, %ty_ptr99, !dbg !95
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !95
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !95
  br i1 %cond102, label %then103, label %else104, !dbg !95

then103:                                          ; preds = %merge73
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !97, !tbaa !41
  %call107 = call i64 @codegen_target_ty_size(i64 %ctx106), !dbg !97
  %call108 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %call, i64 %call107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !97
  store i64 %call108, ptr %prop_val_int, align 8, !dbg !97, !tbaa !41
  br label %merge105, !dbg !97

else104:                                          ; preds = %merge73
  store i64 %call, ptr %prop_val_int, align 8, !dbg !98, !tbaa !41
  br label %merge105, !dbg !98

merge105:                                         ; preds = %else104, %then103
  %ifval109 = phi i64 [ %call108, %then103 ], [ %call, %else104 ], !dbg !98
  %prop_val_int110 = load i64, ptr %prop_val_int, align 8, !dbg !99, !tbaa !41
  %call111 = call i64 @LLVMBuildAnd(i64 %builder, i64 %prop_val_int110, i64 %call94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !99
  %tag_from_mask = alloca i64, align 8, !dbg !99
  store i64 %call111, ptr %tag_from_mask, align 8, !dbg !99
    #dbg_declare(ptr %tag_from_mask, !22, !DIExpression(), !100)
  %call112 = call i64 @LLVMBuildBr(i64 %builder, i64 %call60), !dbg !99
  %call113 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call60), !dbg !99
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !101, !tbaa !41
  %call115 = call i64 @codegen_target_ty_size(i64 %ctx114), !dbg !101
  %call116 = call i64 @LLVMBuildPhi(i64 %builder, i64 %call115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !101
  %ptag = alloca i64, align 8, !dbg !101
  store i64 %call116, ptr %ptag, align 8, !dbg !101
    #dbg_declare(ptr %ptag, !23, !DIExpression(), !102)
  %call117 = call i64 @vela_phi_add_incoming2(i64 %call116, i64 %call89, i64 %call50, i64 %call111, i64 %call55), !dbg !101
  %val_ptr2 = alloca i64, align 8, !dbg !103
  store i64 0, ptr %val_ptr2, align 8, !dbg !103, !tbaa !41
    #dbg_declare(ptr %val_ptr2, !24, !DIExpression(), !104)
  %call118 = call i64 @LLVMTypeOf(i64 %call), !dbg !103
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !103, !tbaa !41
  %s.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !103
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 13, !dbg !103
  %ty_ptr122 = load i64, ptr %field121, align 8, !dbg !103
  %eq123 = icmp eq i64 %call118, %ty_ptr122, !dbg !103
  %eq.i64124 = zext i1 %eq123 to i64, !dbg !103
  %cond125 = trunc i64 %eq.i64124 to i1, !dbg !103
  br i1 %cond125, label %then126, label %else127, !dbg !103

then126:                                          ; preds = %merge105
  store i64 %call, ptr %val_ptr2, align 8, !dbg !105, !tbaa !41
  br label %merge128, !dbg !105

else127:                                          ; preds = %merge105
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !106, !tbaa !41
  %s.ptr130 = inttoptr i64 %ctx129 to ptr, !dbg !106
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 13, !dbg !106
  %ty_ptr132 = load i64, ptr %field131, align 8, !dbg !106
  %call133 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call, i64 %ty_ptr132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !106
  store i64 %call133, ptr %val_ptr2, align 8, !dbg !106, !tbaa !41
  br label %merge128, !dbg !106

merge128:                                         ; preds = %else127, %then126
  %ifval134 = phi i64 [ %call, %then126 ], [ %call133, %else127 ], !dbg !106
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !107, !tbaa !41
  %call136 = call i64 @codegen_target_ty_size(i64 %ctx135), !dbg !107
  %call137 = call i64 @LLVMConstInt(i64 %call136, i64 0, i64 0), !dbg !107
  %zero = alloca i64, align 8, !dbg !107
  store i64 %call137, ptr %zero, align 8, !dbg !107
    #dbg_declare(ptr %zero, !25, !DIExpression(), !108)
  %call138 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call116, i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !109
  %cmp = alloca i64, align 8, !dbg !109
  store i64 %call138, ptr %cmp, align 8, !dbg !109
    #dbg_declare(ptr %cmp, !26, !DIExpression(), !110)
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !111, !tbaa !41
  %s.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !111
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 0, !dbg !111
  %llvm_ctx142 = load i64, ptr %field141, align 8, !dbg !111
  %call143 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx142, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !111
  %ok_bb = alloca i64, align 8, !dbg !111
  store i64 %call143, ptr %ok_bb, align 8, !dbg !111
    #dbg_declare(ptr %ok_bb, !27, !DIExpression(), !112)
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !113, !tbaa !41
  %s.ptr145 = inttoptr i64 %ctx144 to ptr, !dbg !113
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 0, !dbg !113
  %llvm_ctx147 = load i64, ptr %field146, align 8, !dbg !113
  %call148 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx147, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !113
  %err_bb = alloca i64, align 8, !dbg !113
  store i64 %call148, ptr %err_bb, align 8, !dbg !113
    #dbg_declare(ptr %err_bb, !28, !DIExpression(), !114)
  %call149 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call138, i64 %call143, i64 %call148), !dbg !113
  %call150 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call148), !dbg !113
  %call151 = call i64 @LLVMGlobalGetValueType(i64 %current_fn), !dbg !115
  %fn_llvm_ty = alloca i64, align 8, !dbg !115
  store i64 %call151, ptr %fn_llvm_ty, align 8, !dbg !115
    #dbg_declare(ptr %fn_llvm_ty, !29, !DIExpression(), !116)
  %call152 = call i64 @LLVMGetReturnType(i64 %call151), !dbg !117
  %fn_ret_ty = alloca i64, align 8, !dbg !117
  store i64 %call152, ptr %fn_ret_ty, align 8, !dbg !117
    #dbg_declare(ptr %fn_ret_ty, !30, !DIExpression(), !118)
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !117, !tbaa !41
  %s.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !117
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr154, i32 0, i32 13, !dbg !117
  %ty_ptr156 = load i64, ptr %field155, align 8, !dbg !117
  %eq157 = icmp eq i64 %call152, %ty_ptr156, !dbg !117
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !117
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !117
  br i1 %cond159, label %then160, label %else161, !dbg !117

then160:                                          ; preds = %merge128
  %val_ptr2163 = load i64, ptr %val_ptr2, align 8, !dbg !117, !tbaa !41
  %call164 = call i64 @LLVMBuildRet(i64 %builder, i64 %val_ptr2163), !dbg !117
  br label %merge162, !dbg !117

else161:                                          ; preds = %merge128
  %call165 = call i64 @LLVMBuildRet(i64 %builder, i64 %call), !dbg !117
  br label %merge162, !dbg !117

merge162:                                         ; preds = %else161, %then160
  %ifval166 = phi i64 [ %call164, %then160 ], [ %call165, %else161 ], !dbg !117
  %call167 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call143), !dbg !117
  %enum_ty168 = load i64, ptr %enum_ty, align 8, !dbg !119, !tbaa !41
  %val_ptr2169 = load i64, ptr %val_ptr2, align 8, !dbg !119, !tbaa !41
  %call170 = call i64 @vela_build_struct_gep(i64 %builder, i64 %enum_ty168, i64 %val_ptr2169, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !119
  %pay_gep = alloca i64, align 8, !dbg !119
  store i64 %call170, ptr %pay_gep, align 8, !dbg !119
    #dbg_declare(ptr %pay_gep, !31, !DIExpression(), !120)
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !52, !tbaa !41
  %call172 = call i64 @codegen_target_ty_size(i64 %ctx171), !dbg !52
  %call173 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call172, i64 %call170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !52
  ret i64 %call173, !dbg !52
}

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

define i64 @codegen_fallback(i64 %0, i64 %1) !dbg !121 {
entry:
  %ctx = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %ctx, align 8, !dbg !69
  %e = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %e, align 8, !dbg !69
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !167, !tbaa !41
  %e2 = load i64, ptr %e, align 8, !dbg !167, !tbaa !41
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !167
  %x = load i64, ptr %field, align 8, !dbg !167
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %x), !dbg !167
  %val = alloca i64, align 8, !dbg !167
  store i64 %call, ptr %val, align 8, !dbg !167
    #dbg_declare(ptr %val, !123, !DIExpression(), !168)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !169, !tbaa !41
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !169
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !169
  %builder = load i64, ptr %field5, align 8, !dbg !169
  %b = alloca i64, align 8, !dbg !169
  store i64 %builder, ptr %b, align 8, !dbg !169
    #dbg_declare(ptr %b, !124, !DIExpression(), !170)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !171, !tbaa !41
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !171
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 22, !dbg !171
  %current_fn = load i64, ptr %field8, align 8, !dbg !171
  %fn_val = alloca i64, align 8, !dbg !171
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !171
    #dbg_declare(ptr %fn_val, !125, !DIExpression(), !172)
  %call9 = call i64 @abi_is_typed(), !dbg !171
  %ne = icmp ne i64 %call9, 0, !dbg !171
  %ne.i64 = zext i1 %ne to i64, !dbg !171
  %cond = trunc i64 %ne.i64 to i1, !dbg !171
  br i1 %cond, label %then, label %else, !dbg !171

then:                                             ; preds = %entry
  %enum_ty = alloca i64, align 8, !dbg !173
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !173, !tbaa !41
  %call11 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !173
  store i64 %call11, ptr %enum_ty, align 8, !dbg !173, !tbaa !41
    #dbg_declare(ptr %enum_ty, !126, !DIExpression(), !174)
  %enum_ty12 = load i64, ptr %enum_ty, align 8, !dbg !173, !tbaa !41
  %eq = icmp eq i64 %enum_ty12, 0, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %cond13, label %then14, label %else15, !dbg !173

else:                                             ; preds = %entry
  br label %merge, !dbg !175

merge:                                            ; preds = %else, %merge25
  %ifval189 = phi i64 [ 0, %merge25 ], [ 0, %else ], !dbg !175
  %ctx190 = load i64, ptr %ctx, align 8, !dbg !176, !tbaa !41
  %call191 = call i64 @codegen_target_ty_size(i64 %ctx190), !dbg !176
  %call192 = call i64 @LLVMConstInt(i64 %call191, i64 255, i64 0), !dbg !176
  %mask = alloca i64, align 8, !dbg !176
  store i64 %call192, ptr %mask, align 8, !dbg !176
    #dbg_declare(ptr %mask, !153, !DIExpression(), !177)
  %call193 = call i64 @LLVMBuildAnd(i64 %builder, i64 %call, i64 %call192, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !178
  %tag = alloca i64, align 8, !dbg !178
  store i64 %call193, ptr %tag, align 8, !dbg !178
    #dbg_declare(ptr %tag, !154, !DIExpression(), !179)
  %ctx194 = load i64, ptr %ctx, align 8, !dbg !180, !tbaa !41
  %call195 = call i64 @codegen_target_ty_size(i64 %ctx194), !dbg !180
  %call196 = call i64 @LLVMConstInt(i64 %call195, i64 0, i64 0), !dbg !180
  %zero197 = alloca i64, align 8, !dbg !180
  store i64 %call196, ptr %zero197, align 8, !dbg !180
    #dbg_declare(ptr %zero197, !155, !DIExpression(), !181)
  %call198 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call193, i64 %call196, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !182
  %cmp199 = alloca i64, align 8, !dbg !182
  store i64 %call198, ptr %cmp199, align 8, !dbg !182
    #dbg_declare(ptr %cmp199, !156, !DIExpression(), !183)
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !184, !tbaa !41
  %s.ptr201 = inttoptr i64 %ctx200 to ptr, !dbg !184
  %field202 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr201, i32 0, i32 0, !dbg !184
  %llvm_ctx203 = load i64, ptr %field202, align 8, !dbg !184
  %call204 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx203, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !184
  %ok_bb205 = alloca i64, align 8, !dbg !184
  store i64 %call204, ptr %ok_bb205, align 8, !dbg !184
    #dbg_declare(ptr %ok_bb205, !157, !DIExpression(), !185)
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !186, !tbaa !41
  %s.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !186
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr207, i32 0, i32 0, !dbg !186
  %llvm_ctx209 = load i64, ptr %field208, align 8, !dbg !186
  %call210 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx209, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !186
  %fallback_bb211 = alloca i64, align 8, !dbg !186
  store i64 %call210, ptr %fallback_bb211, align 8, !dbg !186
    #dbg_declare(ptr %fallback_bb211, !158, !DIExpression(), !187)
  %ctx212 = load i64, ptr %ctx, align 8, !dbg !188, !tbaa !41
  %s.ptr213 = inttoptr i64 %ctx212 to ptr, !dbg !188
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr213, i32 0, i32 0, !dbg !188
  %llvm_ctx215 = load i64, ptr %field214, align 8, !dbg !188
  %call216 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx215, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !188
  %merge_bb217 = alloca i64, align 8, !dbg !188
  store i64 %call216, ptr %merge_bb217, align 8, !dbg !188
    #dbg_declare(ptr %merge_bb217, !159, !DIExpression(), !189)
  %call218 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call198, i64 %call204, i64 %call210), !dbg !188
  %call219 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call204), !dbg !188
  %ctx220 = load i64, ptr %ctx, align 8, !dbg !190, !tbaa !41
  %call221 = call i64 @codegen_target_ty_size(i64 %ctx220), !dbg !190
  %call222 = call i64 @LLVMConstInt(i64 %call221, i64 8, i64 0), !dbg !190
  %eight = alloca i64, align 8, !dbg !190
  store i64 %call222, ptr %eight, align 8, !dbg !190
    #dbg_declare(ptr %eight, !160, !DIExpression(), !191)
  %call223 = call i64 @LLVMBuildAShr(i64 %builder, i64 %call, i64 %call222, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !192
  %payload224 = alloca i64, align 8, !dbg !192
  store i64 %call223, ptr %payload224, align 8, !dbg !192
    #dbg_declare(ptr %payload224, !161, !DIExpression(), !193)
  %call225 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !194
  %ok_exit226 = alloca i64, align 8, !dbg !194
  store i64 %call225, ptr %ok_exit226, align 8, !dbg !194
    #dbg_declare(ptr %ok_exit226, !162, !DIExpression(), !195)
  %call227 = call i64 @LLVMBuildBr(i64 %builder, i64 %call216), !dbg !194
  %call228 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call210), !dbg !194
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !196, !tbaa !41
  %e230 = load i64, ptr %e, align 8, !dbg !196, !tbaa !41
  %s.ptr231 = inttoptr i64 %e230 to ptr, !dbg !196
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr231, i32 0, i32 3, !dbg !196
  %default233 = load i64, ptr %field232, align 8, !dbg !196
  %call234 = call i64 @codegen_expr(i64 %ctx229, i64 %default233), !dbg !196
  %default_val235 = alloca i64, align 8, !dbg !196
  store i64 %call234, ptr %default_val235, align 8, !dbg !196
    #dbg_declare(ptr %default_val235, !163, !DIExpression(), !197)
  %call236 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !198
  %fb_exit237 = alloca i64, align 8, !dbg !198
  store i64 %call236, ptr %fb_exit237, align 8, !dbg !198
    #dbg_declare(ptr %fb_exit237, !164, !DIExpression(), !199)
  %call238 = call i64 @LLVMGetBasicBlockTerminator(i64 %call236), !dbg !200
  %ne239 = icmp ne i64 %call238, 0, !dbg !200
  %ne.i64240 = zext i1 %ne239 to i64, !dbg !200
  %fb_has_term241 = alloca i64, align 8, !dbg !200
  store i64 %ne.i64240, ptr %fb_has_term241, align 8, !dbg !200
    #dbg_declare(ptr %fb_has_term241, !165, !DIExpression(), !201)
  %not.cmp242 = icmp eq i64 %ne.i64240, 0, !dbg !200
  %not243 = zext i1 %not.cmp242 to i64, !dbg !200
  %cond244 = trunc i64 %not243 to i1, !dbg !200
  br i1 %cond244, label %then245, label %else246, !dbg !200

then14:                                           ; preds = %then
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !202, !tbaa !41
  %call18 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !202
  store i64 %call18, ptr %enum_ty, align 8, !dbg !202, !tbaa !41
  br label %merge16, !dbg !202

else15:                                           ; preds = %then
  br label %merge16, !dbg !202

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call18, %then14 ], [ 0, %else15 ], !dbg !202
  %enum_ty19 = load i64, ptr %enum_ty, align 8, !dbg !202, !tbaa !41
  %ne20 = icmp ne i64 %enum_ty19, 0, !dbg !202
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !202
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !202
  br i1 %cond22, label %then23, label %else24, !dbg !202

then23:                                           ; preds = %merge16
  %null_zero = alloca i64, align 8, !dbg !203
  store i64 0, ptr %null_zero, align 8, !dbg !203, !tbaa !41
    #dbg_declare(ptr %null_zero, !127, !DIExpression(), !204)
  %call26 = call i64 @LLVMTypeOf(i64 %call), !dbg !203
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !203, !tbaa !41
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !203
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 13, !dbg !203
  %ty_ptr = load i64, ptr %field29, align 8, !dbg !203
  %eq30 = icmp eq i64 %call26, %ty_ptr, !dbg !203
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !203
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !203
  br i1 %cond32, label %then33, label %else34, !dbg !203

else24:                                           ; preds = %merge16
  br label %merge25, !dbg !175

merge25:                                          ; preds = %else24
  br label %merge, !dbg !175

then33:                                           ; preds = %then23
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !205, !tbaa !41
  %s.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !205
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 13, !dbg !205
  %ty_ptr39 = load i64, ptr %field38, align 8, !dbg !205
  %call40 = call i64 @LLVMConstNull(i64 %ty_ptr39), !dbg !205
  store i64 %call40, ptr %null_zero, align 8, !dbg !205, !tbaa !41
  br label %merge35, !dbg !205

else34:                                           ; preds = %then23
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !206, !tbaa !41
  %call42 = call i64 @codegen_target_ty_size(i64 %ctx41), !dbg !206
  %call43 = call i64 @LLVMConstInt(i64 %call42, i64 0, i64 0), !dbg !206
  store i64 %call43, ptr %null_zero, align 8, !dbg !206, !tbaa !41
  br label %merge35, !dbg !206

merge35:                                          ; preds = %else34, %then33
  %ifval44 = phi i64 [ %call40, %then33 ], [ %call43, %else34 ], !dbg !206
  %null_zero45 = load i64, ptr %null_zero, align 8, !dbg !207, !tbaa !41
  %call46 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call, i64 %null_zero45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !207
  %is_null = alloca i64, align 8, !dbg !207
  store i64 %call46, ptr %is_null, align 8, !dbg !207
    #dbg_declare(ptr %is_null, !128, !DIExpression(), !208)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !209, !tbaa !41
  %s.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !209
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !209
  %llvm_ctx = load i64, ptr %field49, align 8, !dbg !209
  %call50 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !209
  %gep_bb = alloca i64, align 8, !dbg !209
  store i64 %call50, ptr %gep_bb, align 8, !dbg !209
    #dbg_declare(ptr %gep_bb, !129, !DIExpression(), !210)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !41
  %s.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !211
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !211
  %llvm_ctx54 = load i64, ptr %field53, align 8, !dbg !211
  %call55 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx54, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !211
  %null_bb = alloca i64, align 8, !dbg !211
  store i64 %call55, ptr %null_bb, align 8, !dbg !211
    #dbg_declare(ptr %null_bb, !130, !DIExpression(), !212)
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !41
  %s.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !213
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !213
  %llvm_ctx59 = load i64, ptr %field58, align 8, !dbg !213
  %call60 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx59, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !213
  %tag_done_bb = alloca i64, align 8, !dbg !213
  store i64 %call60, ptr %tag_done_bb, align 8, !dbg !213
    #dbg_declare(ptr %tag_done_bb, !131, !DIExpression(), !214)
  %call61 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call46, i64 %call55, i64 %call50), !dbg !213
  %call62 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call50), !dbg !213
  %val_ptr = alloca i64, align 8, !dbg !215
  store i64 0, ptr %val_ptr, align 8, !dbg !215, !tbaa !41
    #dbg_declare(ptr %val_ptr, !132, !DIExpression(), !216)
  %call63 = call i64 @LLVMTypeOf(i64 %call), !dbg !215
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !41
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !215
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 13, !dbg !215
  %ty_ptr67 = load i64, ptr %field66, align 8, !dbg !215
  %eq68 = icmp eq i64 %call63, %ty_ptr67, !dbg !215
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !215
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !215
  br i1 %cond70, label %then71, label %else72, !dbg !215

then71:                                           ; preds = %merge35
  store i64 %call, ptr %val_ptr, align 8, !dbg !217, !tbaa !41
  br label %merge73, !dbg !217

else72:                                           ; preds = %merge35
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !218, !tbaa !41
  %s.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !218
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 13, !dbg !218
  %ty_ptr77 = load i64, ptr %field76, align 8, !dbg !218
  %call78 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call, i64 %ty_ptr77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !218
  store i64 %call78, ptr %val_ptr, align 8, !dbg !218, !tbaa !41
  br label %merge73, !dbg !218

merge73:                                          ; preds = %else72, %then71
  %ifval79 = phi i64 [ %call, %then71 ], [ %call78, %else72 ], !dbg !218
  %enum_ty80 = load i64, ptr %enum_ty, align 8, !dbg !219, !tbaa !41
  %val_ptr81 = load i64, ptr %val_ptr, align 8, !dbg !219, !tbaa !41
  %call82 = call i64 @vela_build_struct_gep(i64 %builder, i64 %enum_ty80, i64 %val_ptr81, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !219
  %tag_gep = alloca i64, align 8, !dbg !219
  store i64 %call82, ptr %tag_gep, align 8, !dbg !219
    #dbg_declare(ptr %tag_gep, !133, !DIExpression(), !220)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !221, !tbaa !41
  %s.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !221
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 7, !dbg !221
  %ty_i8 = load i64, ptr %field85, align 8, !dbg !221
  %call86 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_i8, i64 %call82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !221
  %tag_i8 = alloca i64, align 8, !dbg !221
  store i64 %call86, ptr %tag_i8, align 8, !dbg !221
    #dbg_declare(ptr %tag_i8, !134, !DIExpression(), !222)
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !41
  %call88 = call i64 @codegen_target_ty_size(i64 %ctx87), !dbg !223
  %call89 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call86, i64 %call88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !223
  %tag_from_gep = alloca i64, align 8, !dbg !223
  store i64 %call89, ptr %tag_from_gep, align 8, !dbg !223
    #dbg_declare(ptr %tag_from_gep, !135, !DIExpression(), !224)
  %call90 = call i64 @LLVMBuildBr(i64 %builder, i64 %call60), !dbg !223
  %call91 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call55), !dbg !223
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !225, !tbaa !41
  %call93 = call i64 @codegen_target_ty_size(i64 %ctx92), !dbg !225
  %call94 = call i64 @LLVMConstInt(i64 %call93, i64 255, i64 0), !dbg !225
  %fb_mask_val = alloca i64, align 8, !dbg !225
  store i64 %call94, ptr %fb_mask_val, align 8, !dbg !225
    #dbg_declare(ptr %fb_mask_val, !136, !DIExpression(), !226)
  %val_int = alloca i64, align 8, !dbg !227
  store i64 0, ptr %val_int, align 8, !dbg !227, !tbaa !41
    #dbg_declare(ptr %val_int, !137, !DIExpression(), !228)
  %call95 = call i64 @LLVMTypeOf(i64 %call), !dbg !227
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !227, !tbaa !41
  %s.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !227
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 13, !dbg !227
  %ty_ptr99 = load i64, ptr %field98, align 8, !dbg !227
  %eq100 = icmp eq i64 %call95, %ty_ptr99, !dbg !227
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !227
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !227
  br i1 %cond102, label %then103, label %else104, !dbg !227

then103:                                          ; preds = %merge73
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !229, !tbaa !41
  %call107 = call i64 @codegen_target_ty_size(i64 %ctx106), !dbg !229
  %call108 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %call, i64 %call107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !229
  store i64 %call108, ptr %val_int, align 8, !dbg !229, !tbaa !41
  br label %merge105, !dbg !229

else104:                                          ; preds = %merge73
  store i64 %call, ptr %val_int, align 8, !dbg !230, !tbaa !41
  br label %merge105, !dbg !230

merge105:                                         ; preds = %else104, %then103
  %ifval109 = phi i64 [ %call108, %then103 ], [ %call, %else104 ], !dbg !230
  %val_int110 = load i64, ptr %val_int, align 8, !dbg !231, !tbaa !41
  %call111 = call i64 @LLVMBuildAnd(i64 %builder, i64 %val_int110, i64 %call94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !231
  %tag_from_mask = alloca i64, align 8, !dbg !231
  store i64 %call111, ptr %tag_from_mask, align 8, !dbg !231
    #dbg_declare(ptr %tag_from_mask, !138, !DIExpression(), !232)
  %call112 = call i64 @LLVMBuildBr(i64 %builder, i64 %call60), !dbg !231
  %call113 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call60), !dbg !231
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !233, !tbaa !41
  %call115 = call i64 @codegen_target_ty_size(i64 %ctx114), !dbg !233
  %call116 = call i64 @LLVMBuildPhi(i64 %builder, i64 %call115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !233
  %ftag = alloca i64, align 8, !dbg !233
  store i64 %call116, ptr %ftag, align 8, !dbg !233
    #dbg_declare(ptr %ftag, !139, !DIExpression(), !234)
  %call117 = call i64 @vela_phi_add_incoming2(i64 %call116, i64 %call89, i64 %call50, i64 %call111, i64 %call55), !dbg !233
  %val_ptr2 = alloca i64, align 8, !dbg !235
  store i64 0, ptr %val_ptr2, align 8, !dbg !235, !tbaa !41
    #dbg_declare(ptr %val_ptr2, !140, !DIExpression(), !236)
  %call118 = call i64 @LLVMTypeOf(i64 %call), !dbg !235
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !235, !tbaa !41
  %s.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !235
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 13, !dbg !235
  %ty_ptr122 = load i64, ptr %field121, align 8, !dbg !235
  %eq123 = icmp eq i64 %call118, %ty_ptr122, !dbg !235
  %eq.i64124 = zext i1 %eq123 to i64, !dbg !235
  %cond125 = trunc i64 %eq.i64124 to i1, !dbg !235
  br i1 %cond125, label %then126, label %else127, !dbg !235

then126:                                          ; preds = %merge105
  store i64 %call, ptr %val_ptr2, align 8, !dbg !237, !tbaa !41
  br label %merge128, !dbg !237

else127:                                          ; preds = %merge105
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !41
  %s.ptr130 = inttoptr i64 %ctx129 to ptr, !dbg !238
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 13, !dbg !238
  %ty_ptr132 = load i64, ptr %field131, align 8, !dbg !238
  %call133 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call, i64 %ty_ptr132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !238
  store i64 %call133, ptr %val_ptr2, align 8, !dbg !238, !tbaa !41
  br label %merge128, !dbg !238

merge128:                                         ; preds = %else127, %then126
  %ifval134 = phi i64 [ %call, %then126 ], [ %call133, %else127 ], !dbg !238
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !239, !tbaa !41
  %call136 = call i64 @codegen_target_ty_size(i64 %ctx135), !dbg !239
  %call137 = call i64 @LLVMConstInt(i64 %call136, i64 0, i64 0), !dbg !239
  %zero = alloca i64, align 8, !dbg !239
  store i64 %call137, ptr %zero, align 8, !dbg !239
    #dbg_declare(ptr %zero, !141, !DIExpression(), !240)
  %call138 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call116, i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !241
  %cmp = alloca i64, align 8, !dbg !241
  store i64 %call138, ptr %cmp, align 8, !dbg !241
    #dbg_declare(ptr %cmp, !142, !DIExpression(), !242)
  %ctx139 = load i64, ptr %ctx, align 8, !dbg !243, !tbaa !41
  %s.ptr140 = inttoptr i64 %ctx139 to ptr, !dbg !243
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 0, !dbg !243
  %llvm_ctx142 = load i64, ptr %field141, align 8, !dbg !243
  %call143 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx142, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !243
  %ok_bb = alloca i64, align 8, !dbg !243
  store i64 %call143, ptr %ok_bb, align 8, !dbg !243
    #dbg_declare(ptr %ok_bb, !143, !DIExpression(), !244)
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !245, !tbaa !41
  %s.ptr145 = inttoptr i64 %ctx144 to ptr, !dbg !245
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 0, !dbg !245
  %llvm_ctx147 = load i64, ptr %field146, align 8, !dbg !245
  %call148 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx147, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !245
  %fallback_bb = alloca i64, align 8, !dbg !245
  store i64 %call148, ptr %fallback_bb, align 8, !dbg !245
    #dbg_declare(ptr %fallback_bb, !144, !DIExpression(), !246)
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !41
  %s.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !247
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 0, !dbg !247
  %llvm_ctx152 = load i64, ptr %field151, align 8, !dbg !247
  %call153 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx152, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !247
  %merge_bb = alloca i64, align 8, !dbg !247
  store i64 %call153, ptr %merge_bb, align 8, !dbg !247
    #dbg_declare(ptr %merge_bb, !145, !DIExpression(), !248)
  %call154 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call138, i64 %call143, i64 %call148), !dbg !247
  %call155 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call143), !dbg !247
  %enum_ty156 = load i64, ptr %enum_ty, align 8, !dbg !249, !tbaa !41
  %val_ptr2157 = load i64, ptr %val_ptr2, align 8, !dbg !249, !tbaa !41
  %call158 = call i64 @vela_build_struct_gep(i64 %builder, i64 %enum_ty156, i64 %val_ptr2157, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !249
  %pay_gep = alloca i64, align 8, !dbg !249
  store i64 %call158, ptr %pay_gep, align 8, !dbg !249
    #dbg_declare(ptr %pay_gep, !146, !DIExpression(), !250)
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !251, !tbaa !41
  %call160 = call i64 @codegen_target_ty_size(i64 %ctx159), !dbg !251
  %call161 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call160, i64 %call158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !251
  %payload = alloca i64, align 8, !dbg !251
  store i64 %call161, ptr %payload, align 8, !dbg !251
    #dbg_declare(ptr %payload, !147, !DIExpression(), !252)
  %call162 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !253
  %ok_exit = alloca i64, align 8, !dbg !253
  store i64 %call162, ptr %ok_exit, align 8, !dbg !253
    #dbg_declare(ptr %ok_exit, !148, !DIExpression(), !254)
  %call163 = call i64 @LLVMBuildBr(i64 %builder, i64 %call153), !dbg !253
  %call164 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call148), !dbg !253
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !41
  %e166 = load i64, ptr %e, align 8, !dbg !255, !tbaa !41
  %s.ptr167 = inttoptr i64 %e166 to ptr, !dbg !255
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 3, !dbg !255
  %default = load i64, ptr %field168, align 8, !dbg !255
  %call169 = call i64 @codegen_expr(i64 %ctx165, i64 %default), !dbg !255
  %default_val = alloca i64, align 8, !dbg !255
  store i64 %call169, ptr %default_val, align 8, !dbg !255
    #dbg_declare(ptr %default_val, !149, !DIExpression(), !256)
  %call170 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !257
  %fb_exit = alloca i64, align 8, !dbg !257
  store i64 %call170, ptr %fb_exit, align 8, !dbg !257
    #dbg_declare(ptr %fb_exit, !150, !DIExpression(), !258)
  %call171 = call i64 @LLVMGetBasicBlockTerminator(i64 %call170), !dbg !259
  %ne172 = icmp ne i64 %call171, 0, !dbg !259
  %ne.i64173 = zext i1 %ne172 to i64, !dbg !259
  %fb_has_term = alloca i64, align 8, !dbg !259
  store i64 %ne.i64173, ptr %fb_has_term, align 8, !dbg !259
    #dbg_declare(ptr %fb_has_term, !151, !DIExpression(), !260)
  %not.cmp = icmp eq i64 %ne.i64173, 0, !dbg !259
  %not = zext i1 %not.cmp to i64, !dbg !259
  %cond174 = trunc i64 %not to i1, !dbg !259
  br i1 %cond174, label %then175, label %else176, !dbg !259

then175:                                          ; preds = %merge128
  %call178 = call i64 @LLVMBuildBr(i64 %builder, i64 %call153), !dbg !259
  br label %merge177, !dbg !259

else176:                                          ; preds = %merge128
  br label %merge177, !dbg !259

merge177:                                         ; preds = %else176, %then175
  %ifval179 = phi i64 [ %call178, %then175 ], [ 0, %else176 ], !dbg !259
  %call180 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call153), !dbg !259
  %cond181 = trunc i64 %ne.i64173 to i1, !dbg !259
  br i1 %cond181, label %then182, label %else183, !dbg !259

then182:                                          ; preds = %merge177
  ret i64 %call161, !dbg !261

else183:                                          ; preds = %merge177
  br label %merge184, !dbg !261

merge184:                                         ; preds = %else183
  %ctx185 = load i64, ptr %ctx, align 8, !dbg !262, !tbaa !41
  %call186 = call i64 @codegen_target_ty_size(i64 %ctx185), !dbg !262
  %call187 = call i64 @LLVMBuildPhi(i64 %builder, i64 %call186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !262
  %phi = alloca i64, align 8, !dbg !262
  store i64 %call187, ptr %phi, align 8, !dbg !262
    #dbg_declare(ptr %phi, !152, !DIExpression(), !263)
  %call188 = call i64 @vela_phi_add_incoming2(i64 %call187, i64 %call161, i64 %call162, i64 %call169, i64 %call170), !dbg !262
  ret i64 %call187, !dbg !175

then245:                                          ; preds = %merge
  %call248 = call i64 @LLVMBuildBr(i64 %builder, i64 %call216), !dbg !200
  br label %merge247, !dbg !200

else246:                                          ; preds = %merge
  br label %merge247, !dbg !200

merge247:                                         ; preds = %else246, %then245
  %ifval249 = phi i64 [ %call248, %then245 ], [ 0, %else246 ], !dbg !200
  %call250 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call216), !dbg !200
  %cond251 = trunc i64 %ne.i64240 to i1, !dbg !200
  br i1 %cond251, label %then252, label %else253, !dbg !200

then252:                                          ; preds = %merge247
  ret i64 %call223, !dbg !264

else253:                                          ; preds = %merge247
  br label %merge254, !dbg !264

merge254:                                         ; preds = %else253
  %ctx255 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !41
  %call256 = call i64 @codegen_target_ty_size(i64 %ctx255), !dbg !265
  %call257 = call i64 @LLVMBuildPhi(i64 %builder, i64 %call256, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !265
  %phi258 = alloca i64, align 8, !dbg !265
  store i64 %call257, ptr %phi258, align 8, !dbg !265
    #dbg_declare(ptr %phi258, !166, !DIExpression(), !266)
  %call259 = call i64 @vela_phi_add_incoming2(i64 %call257, i64 %call223, i64 %call225, i64 %call234, i64 %call236), !dbg !265
  ret i64 %call257, !dbg !267
}

define i64 @emit_test_loc(i64 %0, i64 %1) !dbg !268 {
entry:
  %ctx = alloca i64, align 8, !dbg !267
  store i64 %0, ptr %ctx, align 8, !dbg !267
  %e = alloca i64, align 8, !dbg !267
  store i64 %1, ptr %e, align 8, !dbg !267
  %e1 = load i64, ptr %e, align 8, !dbg !279, !tbaa !41
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !279
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !279
  %lp_pos = load i64, ptr %field, align 8, !dbg !279
  %call = call i64 @pos_file(i64 %lp_pos), !dbg !279
  %file = alloca i64, align 8, !dbg !279
  store i64 %call, ptr %file, align 8, !dbg !279
    #dbg_declare(ptr %file, !270, !DIExpression(), !280)
  %e2 = load i64, ptr %e, align 8, !dbg !281, !tbaa !41
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !281
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !281
  %lp_pos5 = load i64, ptr %field4, align 8, !dbg !281
  %call6 = call i64 @pos_line(i64 %lp_pos5), !dbg !281
  %line = alloca i64, align 8, !dbg !281
  store i64 %call6, ptr %line, align 8, !dbg !281
    #dbg_declare(ptr %line, !271, !DIExpression(), !282)
  %call7 = call i64 @loc_num_str(i64 %call6), !dbg !283
  %call8 = call i64 @vela_str_concat3(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 %call7), !dbg !283
  %loc_str = alloca i64, align 8, !dbg !283
  store i64 %call8, ptr %loc_str, align 8, !dbg !283
    #dbg_declare(ptr %loc_str, !272, !DIExpression(), !284)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !41
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !285
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !285
  %builder = load i64, ptr %field11, align 8, !dbg !285
  %call12 = call i64 @LLVMBuildGlobalStringPtr(i64 %builder, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !285
  %loc_ptr = alloca i64, align 8, !dbg !285
  store i64 %call12, ptr %loc_ptr, align 8, !dbg !285
    #dbg_declare(ptr %loc_ptr, !273, !DIExpression(), !286)
  %loc_args = alloca i64, align 8, !dbg !287
  %call13 = call i64 @List.new(), !dbg !287
  store i64 %call13, ptr %loc_args, align 8, !dbg !287, !tbaa !41
    #dbg_declare(ptr %loc_args, !274, !DIExpression(), !288)
  %loc_args14 = load i64, ptr %loc_args, align 8, !dbg !287, !tbaa !41
  %call15 = call i64 @List.push(i64 %loc_args14, i64 %call12), !dbg !287
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !289, !tbaa !41
  %call17 = call i64 @get_or_declare_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 1), !dbg !289
  %set_loc = alloca i64, align 8, !dbg !289
  store i64 %call17, ptr %set_loc, align 8, !dbg !289
    #dbg_declare(ptr %set_loc, !275, !DIExpression(), !290)
  %call18 = call i64 @abi_is_typed(), !dbg !289
  %ne = icmp ne i64 %call18, 0, !dbg !289
  %ne.i64 = zext i1 %ne to i64, !dbg !289
  %cond = trunc i64 %ne.i64 to i1, !dbg !289
  br i1 %cond, label %then, label %else, !dbg !289

then:                                             ; preds = %entry
  %ptypes = alloca i64, align 8, !dbg !291
  %call19 = call i64 @List.new(), !dbg !291
  store i64 %call19, ptr %ptypes, align 8, !dbg !291, !tbaa !41
    #dbg_declare(ptr %ptypes, !276, !DIExpression(), !292)
  %ptypes20 = load i64, ptr %ptypes, align 8, !dbg !291, !tbaa !41
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !291, !tbaa !41
  %s.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !291
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 13, !dbg !291
  %ty_ptr = load i64, ptr %field23, align 8, !dbg !291
  %call24 = call i64 @List.push(i64 %ptypes20, i64 %ty_ptr), !dbg !291
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !293, !tbaa !41
  %call26 = call i64 @codegen_target_ty_size(i64 %ctx25), !dbg !293
  %ptypes27 = load i64, ptr %ptypes, align 8, !dbg !293, !tbaa !41
  %call28 = call i64 @vela_make_fn_type_typed(i64 %call26, i64 %ptypes27, i64 0), !dbg !293
  %ft = alloca i64, align 8, !dbg !293
  store i64 %call28, ptr %ft, align 8, !dbg !293
    #dbg_declare(ptr %ft, !277, !DIExpression(), !294)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !293, !tbaa !41
  %s.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !293
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !293
  %builder32 = load i64, ptr %field31, align 8, !dbg !293
  %loc_args33 = load i64, ptr %loc_args, align 8, !dbg !293, !tbaa !41
  %call34 = call i64 @vela_build_call(i64 %builder32, i64 %call28, i64 %call17, i64 %loc_args33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !293
  br label %merge, !dbg !293

else:                                             ; preds = %entry
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !295, !tbaa !41
  %call36 = call i64 @codegen_target_ty_size(i64 %ctx35), !dbg !295
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !295, !tbaa !41
  %call38 = call i64 @codegen_target_ty_size(i64 %ctx37), !dbg !295
  %call39 = call i64 @vela_make_fn_type_i64(i64 %call36, i64 %call38, i64 1, i64 0), !dbg !295
  %fn_ty = alloca i64, align 8, !dbg !295
  store i64 %call39, ptr %fn_ty, align 8, !dbg !295
    #dbg_declare(ptr %fn_ty, !278, !DIExpression(), !296)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !295, !tbaa !41
  %s.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !295
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !295
  %builder43 = load i64, ptr %field42, align 8, !dbg !295
  %loc_args44 = load i64, ptr %loc_args, align 8, !dbg !295, !tbaa !41
  %call45 = call i64 @vela_build_call(i64 %builder43, i64 %call39, i64 %call17, i64 %loc_args44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !295
  br label %merge, !dbg !295

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call34, %then ], [ %call45, %else ], !dbg !295
  ret i64 %ifval, !dbg !295
}

declare i64 @pos_file(i64)

declare i64 @pos_line(i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @try_rewrite_test_assert(i64 %0, i64 %1) !dbg !297 {
entry:
  %ctx = alloca i64, align 8, !dbg !295
  store i64 %0, ptr %ctx, align 8, !dbg !295
  %e = alloca i64, align 8, !dbg !295
  store i64 %1, ptr %e, align 8, !dbg !295
  %NOT_TEST_ASSERT = alloca i64, align 8, !dbg !373
  store i64 -2, ptr %NOT_TEST_ASSERT, align 8, !dbg !373
    #dbg_declare(ptr %NOT_TEST_ASSERT, !299, !DIExpression(), !374)
  %e1 = load i64, ptr %e, align 8, !dbg !373, !tbaa !41
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !373
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !373
  %func = load i64, ptr %field, align 8, !dbg !373
  %match.res = alloca i64, align 8, !dbg !373
  store i64 0, ptr %match.res, align 8, !dbg !373
  %tag = and i64 %func, 255, !dbg !373
  %match.cmp = icmp eq i64 %tag, 0, !dbg !373
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !373

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !375
  ret i64 -2, !dbg !376

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %func, 8, !dbg !373
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !377
  %fn_name = alloca i64, align 8, !dbg !377
  store i64 %call, ptr %fn_name, align 8, !dbg !377
    #dbg_declare(ptr %fn_name, !300, !DIExpression(), !378)
  %e2 = load i64, ptr %e, align 8, !dbg !379, !tbaa !41
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !379
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !379
  %args = load i64, ptr %field4, align 8, !dbg !379
  %args5 = alloca i64, align 8, !dbg !379
  store i64 %args, ptr %args5, align 8, !dbg !379
    #dbg_declare(ptr %args5, !301, !DIExpression(), !380)
  %call6 = call i64 @List.len(i64 %args), !dbg !381
  %arg_count = alloca i64, align 8, !dbg !381
  store i64 %call6, ptr %arg_count, align 8, !dbg !381
    #dbg_declare(ptr %arg_count, !302, !DIExpression(), !382)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !381
  %and.l = trunc i64 %streq to i1, !dbg !381
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !381

match.next:                                       ; preds = %entry
  br label %match.arm661, !dbg !383

and.rhs:                                          ; preds = %match.arm
  %eq = icmp eq i64 %call6, 2, !dbg !381
  %eq.i64 = zext i1 %eq to i64, !dbg !381
  %and.r = trunc i64 %eq.i64 to i1, !dbg !381
  br label %and.merge, !dbg !381

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %eq.i64, %and.rhs ], !dbg !381
  %cond = trunc i64 %and to i1, !dbg !381
  br i1 %cond, label %then, label %else, !dbg !381

then:                                             ; preds = %and.merge
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !41
  %idx = call i64 @List.__index(i64 %args, i64 0), !dbg !384
  %call8 = call i64 @expr_is_string(i64 %ctx7, i64 %idx), !dbg !384
  %or.l = trunc i64 %call8 to i1, !dbg !384
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !384

else:                                             ; preds = %and.merge
  br label %merge, !dbg !385

merge:                                            ; preds = %else
  %streq84 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !385
  %and.l85 = trunc i64 %streq84 to i1, !dbg !385
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !385

or.rhs:                                           ; preds = %then
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !41
  %idx10 = call i64 @List.__index(i64 %args, i64 1), !dbg !384
  %call11 = call i64 @expr_is_string(i64 %ctx9, i64 %idx10), !dbg !384
  br label %or.merge, !dbg !384

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %call11, %or.rhs ], !dbg !384
  %is_str = alloca i64, align 8, !dbg !384
  store i64 %or, ptr %is_str, align 8, !dbg !384
    #dbg_declare(ptr %is_str, !303, !DIExpression(), !386)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !387, !tbaa !41
  %idx13 = call i64 @List.__index(i64 %args, i64 0), !dbg !387
  %call14 = call i64 @codegen_expr(i64 %ctx12, i64 %idx13), !dbg !387
  %a = alloca i64, align 8, !dbg !387
  store i64 %call14, ptr %a, align 8, !dbg !387
    #dbg_declare(ptr %a, !304, !DIExpression(), !388)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !389, !tbaa !41
  %idx16 = call i64 @List.__index(i64 %args, i64 1), !dbg !389
  %call17 = call i64 @codegen_expr(i64 %ctx15, i64 %idx16), !dbg !389
  %b = alloca i64, align 8, !dbg !389
  store i64 %call17, ptr %b, align 8, !dbg !389
    #dbg_declare(ptr %b, !305, !DIExpression(), !390)
  %avals = alloca i64, align 8, !dbg !391
  %call18 = call i64 @List.new(), !dbg !391
  store i64 %call18, ptr %avals, align 8, !dbg !391, !tbaa !41
    #dbg_declare(ptr %avals, !306, !DIExpression(), !392)
  %avals19 = load i64, ptr %avals, align 8, !dbg !391, !tbaa !41
  %call20 = call i64 @List.push(i64 %avals19, i64 %call14), !dbg !391
  %avals21 = load i64, ptr %avals, align 8, !dbg !391, !tbaa !41
  %call22 = call i64 @List.push(i64 %avals21, i64 %call17), !dbg !391
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !391, !tbaa !41
  %e24 = load i64, ptr %e, align 8, !dbg !391, !tbaa !41
  %call25 = call i64 @emit_test_loc(i64 %ctx23, i64 %e24), !dbg !391
  %cond26 = trunc i64 %or to i1, !dbg !391
  br i1 %cond26, label %then27, label %else28, !dbg !391

then27:                                           ; preds = %or.merge
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !41
  %call31 = call i64 @get_or_declare_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 2), !dbg !393
  %rt = alloca i64, align 8, !dbg !393
  store i64 %call31, ptr %rt, align 8, !dbg !393
    #dbg_declare(ptr %rt, !307, !DIExpression(), !394)
  %call32 = call i64 @abi_is_typed(), !dbg !393
  %ne = icmp ne i64 %call32, 0, !dbg !393
  %ne.i64 = zext i1 %ne to i64, !dbg !393
  %cond33 = trunc i64 %ne.i64 to i1, !dbg !393
  br i1 %cond33, label %then34, label %else35, !dbg !393

else28:                                           ; preds = %or.merge
  br label %merge29, !dbg !395

merge29:                                          ; preds = %else28
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !396, !tbaa !41
  %call70 = call i64 @codegen_target_ty_size(i64 %ctx69), !dbg !396
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !396, !tbaa !41
  %call72 = call i64 @codegen_target_ty_size(i64 %ctx71), !dbg !396
  %call73 = call i64 @vela_make_fn_type_i64(i64 %call70, i64 %call72, i64 2, i64 0), !dbg !396
  %fn_ty74 = alloca i64, align 8, !dbg !396
  store i64 %call73, ptr %fn_ty74, align 8, !dbg !396
    #dbg_declare(ptr %fn_ty74, !311, !DIExpression(), !397)
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !398, !tbaa !41
  %call76 = call i64 @get_or_declare_fn(i64 %ctx75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 2), !dbg !398
  %rt77 = alloca i64, align 8, !dbg !398
  store i64 %call76, ptr %rt77, align 8, !dbg !398
    #dbg_declare(ptr %rt77, !312, !DIExpression(), !399)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !385, !tbaa !41
  %s.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !385
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 2, !dbg !385
  %builder81 = load i64, ptr %field80, align 8, !dbg !385
  %avals82 = load i64, ptr %avals, align 8, !dbg !385, !tbaa !41
  %call83 = call i64 @vela_build_call(i64 %builder81, i64 %call73, i64 %call76, i64 %avals82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !385
  ret i64 %call83, !dbg !385

then34:                                           ; preds = %then27
  %str_ptypes = alloca i64, align 8, !dbg !400
  %call37 = call i64 @List.new(), !dbg !400
  store i64 %call37, ptr %str_ptypes, align 8, !dbg !400, !tbaa !41
    #dbg_declare(ptr %str_ptypes, !308, !DIExpression(), !401)
  %str_ptypes38 = load i64, ptr %str_ptypes, align 8, !dbg !400, !tbaa !41
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !400, !tbaa !41
  %s.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !400
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 13, !dbg !400
  %ty_ptr = load i64, ptr %field41, align 8, !dbg !400
  %call42 = call i64 @List.push(i64 %str_ptypes38, i64 %ty_ptr), !dbg !400
  %str_ptypes43 = load i64, ptr %str_ptypes, align 8, !dbg !400, !tbaa !41
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !400, !tbaa !41
  %s.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !400
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 13, !dbg !400
  %ty_ptr47 = load i64, ptr %field46, align 8, !dbg !400
  %call48 = call i64 @List.push(i64 %str_ptypes43, i64 %ty_ptr47), !dbg !400
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !402, !tbaa !41
  %call50 = call i64 @codegen_target_ty_size(i64 %ctx49), !dbg !402
  %str_ptypes51 = load i64, ptr %str_ptypes, align 8, !dbg !402, !tbaa !41
  %call52 = call i64 @vela_make_fn_type_typed(i64 %call50, i64 %str_ptypes51, i64 0), !dbg !402
  %str_fn_ty = alloca i64, align 8, !dbg !402
  store i64 %call52, ptr %str_fn_ty, align 8, !dbg !402
    #dbg_declare(ptr %str_fn_ty, !309, !DIExpression(), !403)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !404, !tbaa !41
  %s.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !404
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 2, !dbg !404
  %builder = load i64, ptr %field55, align 8, !dbg !404
  %avals56 = load i64, ptr %avals, align 8, !dbg !404, !tbaa !41
  %call57 = call i64 @vela_build_call(i64 %builder, i64 %call52, i64 %call31, i64 %avals56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !404
  ret i64 %call57, !dbg !404

else35:                                           ; preds = %then27
  br label %merge36, !dbg !404

merge36:                                          ; preds = %else35
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !405, !tbaa !41
  %call59 = call i64 @codegen_target_ty_size(i64 %ctx58), !dbg !405
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !405, !tbaa !41
  %call61 = call i64 @codegen_target_ty_size(i64 %ctx60), !dbg !405
  %call62 = call i64 @vela_make_fn_type_i64(i64 %call59, i64 %call61, i64 2, i64 0), !dbg !405
  %fn_ty = alloca i64, align 8, !dbg !405
  store i64 %call62, ptr %fn_ty, align 8, !dbg !405
    #dbg_declare(ptr %fn_ty, !310, !DIExpression(), !406)
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !395, !tbaa !41
  %s.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !395
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !395
  %builder66 = load i64, ptr %field65, align 8, !dbg !395
  %avals67 = load i64, ptr %avals, align 8, !dbg !395, !tbaa !41
  %call68 = call i64 @vela_build_call(i64 %builder66, i64 %call62, i64 %call31, i64 %avals67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !395
  ret i64 %call68, !dbg !395

and.rhs86:                                        ; preds = %merge
  %eq88 = icmp eq i64 %call6, 2, !dbg !385
  %eq.i6489 = zext i1 %eq88 to i64, !dbg !385
  %and.r90 = trunc i64 %eq.i6489 to i1, !dbg !385
  br label %and.merge87, !dbg !385

and.merge87:                                      ; preds = %and.rhs86, %merge
  %and91 = phi i64 [ 0, %merge ], [ %eq.i6489, %and.rhs86 ], !dbg !385
  %cond92 = trunc i64 %and91 to i1, !dbg !385
  br i1 %cond92, label %then93, label %else94, !dbg !385

then93:                                           ; preds = %and.merge87
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !407, !tbaa !41
  %idx97 = call i64 @List.__index(i64 %args, i64 0), !dbg !407
  %call98 = call i64 @expr_is_string(i64 %ctx96, i64 %idx97), !dbg !407
  %or.l99 = trunc i64 %call98 to i1, !dbg !407
  br i1 %or.l99, label %or.merge101, label %or.rhs100, !dbg !407

else94:                                           ; preds = %and.merge87
  br label %merge95, !dbg !408

merge95:                                          ; preds = %else94
  %streq190 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !408
  %and.l191 = trunc i64 %streq190 to i1, !dbg !408
  br i1 %and.l191, label %and.rhs192, label %and.merge193, !dbg !408

or.rhs100:                                        ; preds = %then93
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !407, !tbaa !41
  %idx103 = call i64 @List.__index(i64 %args, i64 1), !dbg !407
  %call104 = call i64 @expr_is_string(i64 %ctx102, i64 %idx103), !dbg !407
  br label %or.merge101, !dbg !407

or.merge101:                                      ; preds = %or.rhs100, %then93
  %or105 = phi i64 [ 1, %then93 ], [ %call104, %or.rhs100 ], !dbg !407
  %is_str106 = alloca i64, align 8, !dbg !407
  store i64 %or105, ptr %is_str106, align 8, !dbg !407
    #dbg_declare(ptr %is_str106, !313, !DIExpression(), !409)
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !410, !tbaa !41
  %idx108 = call i64 @List.__index(i64 %args, i64 0), !dbg !410
  %call109 = call i64 @codegen_expr(i64 %ctx107, i64 %idx108), !dbg !410
  %a110 = alloca i64, align 8, !dbg !410
  store i64 %call109, ptr %a110, align 8, !dbg !410
    #dbg_declare(ptr %a110, !314, !DIExpression(), !411)
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !412, !tbaa !41
  %idx112 = call i64 @List.__index(i64 %args, i64 1), !dbg !412
  %call113 = call i64 @codegen_expr(i64 %ctx111, i64 %idx112), !dbg !412
  %b114 = alloca i64, align 8, !dbg !412
  store i64 %call113, ptr %b114, align 8, !dbg !412
    #dbg_declare(ptr %b114, !315, !DIExpression(), !413)
  %avals115 = alloca i64, align 8, !dbg !414
  %call116 = call i64 @List.new(), !dbg !414
  store i64 %call116, ptr %avals115, align 8, !dbg !414, !tbaa !41
    #dbg_declare(ptr %avals115, !316, !DIExpression(), !415)
  %avals117 = load i64, ptr %avals115, align 8, !dbg !414, !tbaa !41
  %call118 = call i64 @List.push(i64 %avals117, i64 %call109), !dbg !414
  %avals119 = load i64, ptr %avals115, align 8, !dbg !414, !tbaa !41
  %call120 = call i64 @List.push(i64 %avals119, i64 %call113), !dbg !414
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !414, !tbaa !41
  %e122 = load i64, ptr %e, align 8, !dbg !414, !tbaa !41
  %call123 = call i64 @emit_test_loc(i64 %ctx121, i64 %e122), !dbg !414
  %cond124 = trunc i64 %or105 to i1, !dbg !414
  br i1 %cond124, label %then125, label %else126, !dbg !414

then125:                                          ; preds = %or.merge101
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !416, !tbaa !41
  %call129 = call i64 @get_or_declare_fn(i64 %ctx128, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 2), !dbg !416
  %rt130 = alloca i64, align 8, !dbg !416
  store i64 %call129, ptr %rt130, align 8, !dbg !416
    #dbg_declare(ptr %rt130, !317, !DIExpression(), !417)
  %call131 = call i64 @abi_is_typed(), !dbg !416
  %ne132 = icmp ne i64 %call131, 0, !dbg !416
  %ne.i64133 = zext i1 %ne132 to i64, !dbg !416
  %cond134 = trunc i64 %ne.i64133 to i1, !dbg !416
  br i1 %cond134, label %then135, label %else136, !dbg !416

else126:                                          ; preds = %or.merge101
  br label %merge127, !dbg !418

merge127:                                         ; preds = %else126
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !419, !tbaa !41
  %call176 = call i64 @codegen_target_ty_size(i64 %ctx175), !dbg !419
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !419, !tbaa !41
  %call178 = call i64 @codegen_target_ty_size(i64 %ctx177), !dbg !419
  %call179 = call i64 @vela_make_fn_type_i64(i64 %call176, i64 %call178, i64 2, i64 0), !dbg !419
  %fn_ty180 = alloca i64, align 8, !dbg !419
  store i64 %call179, ptr %fn_ty180, align 8, !dbg !419
    #dbg_declare(ptr %fn_ty180, !321, !DIExpression(), !420)
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !421, !tbaa !41
  %call182 = call i64 @get_or_declare_fn(i64 %ctx181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 2), !dbg !421
  %rt183 = alloca i64, align 8, !dbg !421
  store i64 %call182, ptr %rt183, align 8, !dbg !421
    #dbg_declare(ptr %rt183, !322, !DIExpression(), !422)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !408, !tbaa !41
  %s.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !408
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 2, !dbg !408
  %builder187 = load i64, ptr %field186, align 8, !dbg !408
  %avals188 = load i64, ptr %avals115, align 8, !dbg !408, !tbaa !41
  %call189 = call i64 @vela_build_call(i64 %builder187, i64 %call179, i64 %call182, i64 %avals188, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !408
  ret i64 %call189, !dbg !408

then135:                                          ; preds = %then125
  %str_ptypes138 = alloca i64, align 8, !dbg !423
  %call139 = call i64 @List.new(), !dbg !423
  store i64 %call139, ptr %str_ptypes138, align 8, !dbg !423, !tbaa !41
    #dbg_declare(ptr %str_ptypes138, !318, !DIExpression(), !424)
  %str_ptypes140 = load i64, ptr %str_ptypes138, align 8, !dbg !423, !tbaa !41
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !423, !tbaa !41
  %s.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !423
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 13, !dbg !423
  %ty_ptr144 = load i64, ptr %field143, align 8, !dbg !423
  %call145 = call i64 @List.push(i64 %str_ptypes140, i64 %ty_ptr144), !dbg !423
  %str_ptypes146 = load i64, ptr %str_ptypes138, align 8, !dbg !423, !tbaa !41
  %ctx147 = load i64, ptr %ctx, align 8, !dbg !423, !tbaa !41
  %s.ptr148 = inttoptr i64 %ctx147 to ptr, !dbg !423
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr148, i32 0, i32 13, !dbg !423
  %ty_ptr150 = load i64, ptr %field149, align 8, !dbg !423
  %call151 = call i64 @List.push(i64 %str_ptypes146, i64 %ty_ptr150), !dbg !423
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !41
  %call153 = call i64 @codegen_target_ty_size(i64 %ctx152), !dbg !425
  %str_ptypes154 = load i64, ptr %str_ptypes138, align 8, !dbg !425, !tbaa !41
  %call155 = call i64 @vela_make_fn_type_typed(i64 %call153, i64 %str_ptypes154, i64 0), !dbg !425
  %str_fn_ty156 = alloca i64, align 8, !dbg !425
  store i64 %call155, ptr %str_fn_ty156, align 8, !dbg !425
    #dbg_declare(ptr %str_fn_ty156, !319, !DIExpression(), !426)
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !427, !tbaa !41
  %s.ptr158 = inttoptr i64 %ctx157 to ptr, !dbg !427
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 2, !dbg !427
  %builder160 = load i64, ptr %field159, align 8, !dbg !427
  %avals161 = load i64, ptr %avals115, align 8, !dbg !427, !tbaa !41
  %call162 = call i64 @vela_build_call(i64 %builder160, i64 %call155, i64 %call129, i64 %avals161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !427
  ret i64 %call162, !dbg !427

else136:                                          ; preds = %then125
  br label %merge137, !dbg !427

merge137:                                         ; preds = %else136
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !428, !tbaa !41
  %call164 = call i64 @codegen_target_ty_size(i64 %ctx163), !dbg !428
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !428, !tbaa !41
  %call166 = call i64 @codegen_target_ty_size(i64 %ctx165), !dbg !428
  %call167 = call i64 @vela_make_fn_type_i64(i64 %call164, i64 %call166, i64 2, i64 0), !dbg !428
  %fn_ty168 = alloca i64, align 8, !dbg !428
  store i64 %call167, ptr %fn_ty168, align 8, !dbg !428
    #dbg_declare(ptr %fn_ty168, !320, !DIExpression(), !429)
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !418, !tbaa !41
  %s.ptr170 = inttoptr i64 %ctx169 to ptr, !dbg !418
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 2, !dbg !418
  %builder172 = load i64, ptr %field171, align 8, !dbg !418
  %avals173 = load i64, ptr %avals115, align 8, !dbg !418, !tbaa !41
  %call174 = call i64 @vela_build_call(i64 %builder172, i64 %call167, i64 %call129, i64 %avals173, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !418
  ret i64 %call174, !dbg !418

and.rhs192:                                       ; preds = %merge95
  %eq194 = icmp eq i64 %call6, 1, !dbg !408
  %eq.i64195 = zext i1 %eq194 to i64, !dbg !408
  %and.r196 = trunc i64 %eq.i64195 to i1, !dbg !408
  br label %and.merge193, !dbg !408

and.merge193:                                     ; preds = %and.rhs192, %merge95
  %and197 = phi i64 [ 0, %merge95 ], [ %eq.i64195, %and.rhs192 ], !dbg !408
  %cond198 = trunc i64 %and197 to i1, !dbg !408
  br i1 %cond198, label %then199, label %else200, !dbg !408

then199:                                          ; preds = %and.merge193
  %ctx202 = load i64, ptr %ctx, align 8, !dbg !430, !tbaa !41
  %idx203 = call i64 @List.__index(i64 %args, i64 0), !dbg !430
  %call204 = call i64 @codegen_expr(i64 %ctx202, i64 %idx203), !dbg !430
  %cond205 = alloca i64, align 8, !dbg !430
  store i64 %call204, ptr %cond205, align 8, !dbg !430
    #dbg_declare(ptr %cond205, !323, !DIExpression(), !431)
  %avals206 = alloca i64, align 8, !dbg !432
  %call207 = call i64 @List.new(), !dbg !432
  store i64 %call207, ptr %avals206, align 8, !dbg !432, !tbaa !41
    #dbg_declare(ptr %avals206, !324, !DIExpression(), !433)
  %avals208 = load i64, ptr %avals206, align 8, !dbg !432, !tbaa !41
  %call209 = call i64 @List.push(i64 %avals208, i64 %call204), !dbg !432
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !432, !tbaa !41
  %e211 = load i64, ptr %e, align 8, !dbg !432, !tbaa !41
  %call212 = call i64 @emit_test_loc(i64 %ctx210, i64 %e211), !dbg !432
  %ctx213 = load i64, ptr %ctx, align 8, !dbg !434, !tbaa !41
  %call214 = call i64 @codegen_target_ty_size(i64 %ctx213), !dbg !434
  %ctx215 = load i64, ptr %ctx, align 8, !dbg !434, !tbaa !41
  %call216 = call i64 @codegen_target_ty_size(i64 %ctx215), !dbg !434
  %call217 = call i64 @vela_make_fn_type_i64(i64 %call214, i64 %call216, i64 1, i64 0), !dbg !434
  %fn_ty218 = alloca i64, align 8, !dbg !434
  store i64 %call217, ptr %fn_ty218, align 8, !dbg !434
    #dbg_declare(ptr %fn_ty218, !325, !DIExpression(), !435)
  %ctx219 = load i64, ptr %ctx, align 8, !dbg !436, !tbaa !41
  %call220 = call i64 @get_or_declare_fn(i64 %ctx219, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), i64 1), !dbg !436
  %rt221 = alloca i64, align 8, !dbg !436
  store i64 %call220, ptr %rt221, align 8, !dbg !436
    #dbg_declare(ptr %rt221, !326, !DIExpression(), !437)
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !438, !tbaa !41
  %s.ptr223 = inttoptr i64 %ctx222 to ptr, !dbg !438
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr223, i32 0, i32 2, !dbg !438
  %builder225 = load i64, ptr %field224, align 8, !dbg !438
  %avals226 = load i64, ptr %avals206, align 8, !dbg !438, !tbaa !41
  %call227 = call i64 @vela_build_call(i64 %builder225, i64 %call217, i64 %call220, i64 %avals226, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !438
  ret i64 %call227, !dbg !438

else200:                                          ; preds = %and.merge193
  br label %merge201, !dbg !438

merge201:                                         ; preds = %else200
  %streq228 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !438
  %and.l229 = trunc i64 %streq228 to i1, !dbg !438
  br i1 %and.l229, label %and.rhs230, label %and.merge231, !dbg !438

and.rhs230:                                       ; preds = %merge201
  %eq232 = icmp eq i64 %call6, 1, !dbg !438
  %eq.i64233 = zext i1 %eq232 to i64, !dbg !438
  %and.r234 = trunc i64 %eq.i64233 to i1, !dbg !438
  br label %and.merge231, !dbg !438

and.merge231:                                     ; preds = %and.rhs230, %merge201
  %and235 = phi i64 [ 0, %merge201 ], [ %eq.i64233, %and.rhs230 ], !dbg !438
  %cond236 = trunc i64 %and235 to i1, !dbg !438
  br i1 %cond236, label %then237, label %else238, !dbg !438

then237:                                          ; preds = %and.merge231
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !439, !tbaa !41
  %idx241 = call i64 @List.__index(i64 %args, i64 0), !dbg !439
  %call242 = call i64 @codegen_expr(i64 %ctx240, i64 %idx241), !dbg !439
  %cond243 = alloca i64, align 8, !dbg !439
  store i64 %call242, ptr %cond243, align 8, !dbg !439
    #dbg_declare(ptr %cond243, !327, !DIExpression(), !440)
  %avals244 = alloca i64, align 8, !dbg !441
  %call245 = call i64 @List.new(), !dbg !441
  store i64 %call245, ptr %avals244, align 8, !dbg !441, !tbaa !41
    #dbg_declare(ptr %avals244, !328, !DIExpression(), !442)
  %avals246 = load i64, ptr %avals244, align 8, !dbg !441, !tbaa !41
  %call247 = call i64 @List.push(i64 %avals246, i64 %call242), !dbg !441
  %ctx248 = load i64, ptr %ctx, align 8, !dbg !441, !tbaa !41
  %e249 = load i64, ptr %e, align 8, !dbg !441, !tbaa !41
  %call250 = call i64 @emit_test_loc(i64 %ctx248, i64 %e249), !dbg !441
  %ctx251 = load i64, ptr %ctx, align 8, !dbg !443, !tbaa !41
  %call252 = call i64 @codegen_target_ty_size(i64 %ctx251), !dbg !443
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !443, !tbaa !41
  %call254 = call i64 @codegen_target_ty_size(i64 %ctx253), !dbg !443
  %call255 = call i64 @vela_make_fn_type_i64(i64 %call252, i64 %call254, i64 1, i64 0), !dbg !443
  %fn_ty256 = alloca i64, align 8, !dbg !443
  store i64 %call255, ptr %fn_ty256, align 8, !dbg !443
    #dbg_declare(ptr %fn_ty256, !329, !DIExpression(), !444)
  %ctx257 = load i64, ptr %ctx, align 8, !dbg !445, !tbaa !41
  %call258 = call i64 @get_or_declare_fn(i64 %ctx257, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 1), !dbg !445
  %rt259 = alloca i64, align 8, !dbg !445
  store i64 %call258, ptr %rt259, align 8, !dbg !445
    #dbg_declare(ptr %rt259, !330, !DIExpression(), !446)
  %ctx260 = load i64, ptr %ctx, align 8, !dbg !447, !tbaa !41
  %s.ptr261 = inttoptr i64 %ctx260 to ptr, !dbg !447
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 2, !dbg !447
  %builder263 = load i64, ptr %field262, align 8, !dbg !447
  %avals264 = load i64, ptr %avals244, align 8, !dbg !447, !tbaa !41
  %call265 = call i64 @vela_build_call(i64 %builder263, i64 %call255, i64 %call258, i64 %avals264, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !447
  ret i64 %call265, !dbg !447

else238:                                          ; preds = %and.merge231
  br label %merge239, !dbg !447

merge239:                                         ; preds = %else238
  %streq266 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !447
  %and.l267 = trunc i64 %streq266 to i1, !dbg !447
  br i1 %and.l267, label %and.rhs268, label %and.merge269, !dbg !447

and.rhs268:                                       ; preds = %merge239
  %eq270 = icmp eq i64 %call6, 2, !dbg !447
  %eq.i64271 = zext i1 %eq270 to i64, !dbg !447
  %and.r272 = trunc i64 %eq.i64271 to i1, !dbg !447
  br label %and.merge269, !dbg !447

and.merge269:                                     ; preds = %and.rhs268, %merge239
  %and273 = phi i64 [ 0, %merge239 ], [ %eq.i64271, %and.rhs268 ], !dbg !447
  %cond274 = trunc i64 %and273 to i1, !dbg !447
  br i1 %cond274, label %then275, label %else276, !dbg !447

then275:                                          ; preds = %and.merge269
  %ctx278 = load i64, ptr %ctx, align 8, !dbg !448, !tbaa !41
  %idx279 = call i64 @List.__index(i64 %args, i64 0), !dbg !448
  %call280 = call i64 @codegen_expr(i64 %ctx278, i64 %idx279), !dbg !448
  %a281 = alloca i64, align 8, !dbg !448
  store i64 %call280, ptr %a281, align 8, !dbg !448
    #dbg_declare(ptr %a281, !331, !DIExpression(), !449)
  %ctx282 = load i64, ptr %ctx, align 8, !dbg !450, !tbaa !41
  %idx283 = call i64 @List.__index(i64 %args, i64 1), !dbg !450
  %call284 = call i64 @codegen_expr(i64 %ctx282, i64 %idx283), !dbg !450
  %b285 = alloca i64, align 8, !dbg !450
  store i64 %call284, ptr %b285, align 8, !dbg !450
    #dbg_declare(ptr %b285, !332, !DIExpression(), !451)
  %avals286 = alloca i64, align 8, !dbg !452
  %call287 = call i64 @List.new(), !dbg !452
  store i64 %call287, ptr %avals286, align 8, !dbg !452, !tbaa !41
    #dbg_declare(ptr %avals286, !333, !DIExpression(), !453)
  %avals288 = load i64, ptr %avals286, align 8, !dbg !452, !tbaa !41
  %call289 = call i64 @List.push(i64 %avals288, i64 %call280), !dbg !452
  %avals290 = load i64, ptr %avals286, align 8, !dbg !452, !tbaa !41
  %call291 = call i64 @List.push(i64 %avals290, i64 %call284), !dbg !452
  %ctx292 = load i64, ptr %ctx, align 8, !dbg !452, !tbaa !41
  %e293 = load i64, ptr %e, align 8, !dbg !452, !tbaa !41
  %call294 = call i64 @emit_test_loc(i64 %ctx292, i64 %e293), !dbg !452
  %ctx295 = load i64, ptr %ctx, align 8, !dbg !454, !tbaa !41
  %call296 = call i64 @codegen_target_ty_size(i64 %ctx295), !dbg !454
  %ctx297 = load i64, ptr %ctx, align 8, !dbg !454, !tbaa !41
  %call298 = call i64 @codegen_target_ty_size(i64 %ctx297), !dbg !454
  %call299 = call i64 @vela_make_fn_type_i64(i64 %call296, i64 %call298, i64 2, i64 0), !dbg !454
  %fn_ty300 = alloca i64, align 8, !dbg !454
  store i64 %call299, ptr %fn_ty300, align 8, !dbg !454
    #dbg_declare(ptr %fn_ty300, !334, !DIExpression(), !455)
  %ctx301 = load i64, ptr %ctx, align 8, !dbg !456, !tbaa !41
  %call302 = call i64 @get_or_declare_fn(i64 %ctx301, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 2), !dbg !456
  %rt303 = alloca i64, align 8, !dbg !456
  store i64 %call302, ptr %rt303, align 8, !dbg !456
    #dbg_declare(ptr %rt303, !335, !DIExpression(), !457)
  %ctx304 = load i64, ptr %ctx, align 8, !dbg !458, !tbaa !41
  %s.ptr305 = inttoptr i64 %ctx304 to ptr, !dbg !458
  %field306 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr305, i32 0, i32 2, !dbg !458
  %builder307 = load i64, ptr %field306, align 8, !dbg !458
  %avals308 = load i64, ptr %avals286, align 8, !dbg !458, !tbaa !41
  %call309 = call i64 @vela_build_call(i64 %builder307, i64 %call299, i64 %call302, i64 %avals308, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !458
  ret i64 %call309, !dbg !458

else276:                                          ; preds = %and.merge269
  br label %merge277, !dbg !458

merge277:                                         ; preds = %else276
  %streq310 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !458
  %and.l311 = trunc i64 %streq310 to i1, !dbg !458
  br i1 %and.l311, label %and.rhs312, label %and.merge313, !dbg !458

and.rhs312:                                       ; preds = %merge277
  %eq314 = icmp eq i64 %call6, 1, !dbg !458
  %eq.i64315 = zext i1 %eq314 to i64, !dbg !458
  %and.r316 = trunc i64 %eq.i64315 to i1, !dbg !458
  br label %and.merge313, !dbg !458

and.merge313:                                     ; preds = %and.rhs312, %merge277
  %and317 = phi i64 [ 0, %merge277 ], [ %eq.i64315, %and.rhs312 ], !dbg !458
  %cond318 = trunc i64 %and317 to i1, !dbg !458
  br i1 %cond318, label %then319, label %else320, !dbg !458

then319:                                          ; preds = %and.merge313
  %ctx322 = load i64, ptr %ctx, align 8, !dbg !459, !tbaa !41
  %idx323 = call i64 @List.__index(i64 %args, i64 0), !dbg !459
  %call324 = call i64 @codegen_expr(i64 %ctx322, i64 %idx323), !dbg !459
  %cond325 = alloca i64, align 8, !dbg !459
  store i64 %call324, ptr %cond325, align 8, !dbg !459
    #dbg_declare(ptr %cond325, !336, !DIExpression(), !460)
  %avals326 = alloca i64, align 8, !dbg !461
  %call327 = call i64 @List.new(), !dbg !461
  store i64 %call327, ptr %avals326, align 8, !dbg !461, !tbaa !41
    #dbg_declare(ptr %avals326, !337, !DIExpression(), !462)
  %avals328 = load i64, ptr %avals326, align 8, !dbg !461, !tbaa !41
  %call329 = call i64 @List.push(i64 %avals328, i64 %call324), !dbg !461
  %ctx330 = load i64, ptr %ctx, align 8, !dbg !461, !tbaa !41
  %e331 = load i64, ptr %e, align 8, !dbg !461, !tbaa !41
  %call332 = call i64 @emit_test_loc(i64 %ctx330, i64 %e331), !dbg !461
  %ctx333 = load i64, ptr %ctx, align 8, !dbg !463, !tbaa !41
  %call334 = call i64 @codegen_target_ty_size(i64 %ctx333), !dbg !463
  %ctx335 = load i64, ptr %ctx, align 8, !dbg !463, !tbaa !41
  %call336 = call i64 @codegen_target_ty_size(i64 %ctx335), !dbg !463
  %call337 = call i64 @vela_make_fn_type_i64(i64 %call334, i64 %call336, i64 1, i64 0), !dbg !463
  %fn_ty338 = alloca i64, align 8, !dbg !463
  store i64 %call337, ptr %fn_ty338, align 8, !dbg !463
    #dbg_declare(ptr %fn_ty338, !338, !DIExpression(), !464)
  %ctx339 = load i64, ptr %ctx, align 8, !dbg !465, !tbaa !41
  %call340 = call i64 @get_or_declare_fn(i64 %ctx339, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 1), !dbg !465
  %rt341 = alloca i64, align 8, !dbg !465
  store i64 %call340, ptr %rt341, align 8, !dbg !465
    #dbg_declare(ptr %rt341, !339, !DIExpression(), !466)
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !467, !tbaa !41
  %s.ptr343 = inttoptr i64 %ctx342 to ptr, !dbg !467
  %field344 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr343, i32 0, i32 2, !dbg !467
  %builder345 = load i64, ptr %field344, align 8, !dbg !467
  %avals346 = load i64, ptr %avals326, align 8, !dbg !467, !tbaa !41
  %call347 = call i64 @vela_build_call(i64 %builder345, i64 %call337, i64 %call340, i64 %avals346, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !467
  ret i64 %call347, !dbg !467

else320:                                          ; preds = %and.merge313
  br label %merge321, !dbg !467

merge321:                                         ; preds = %else320
  %streq348 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !467
  %and.l349 = trunc i64 %streq348 to i1, !dbg !467
  br i1 %and.l349, label %and.rhs350, label %and.merge351, !dbg !467

and.rhs350:                                       ; preds = %merge321
  %eq352 = icmp eq i64 %call6, 2, !dbg !467
  %eq.i64353 = zext i1 %eq352 to i64, !dbg !467
  %and.r354 = trunc i64 %eq.i64353 to i1, !dbg !467
  br label %and.merge351, !dbg !467

and.merge351:                                     ; preds = %and.rhs350, %merge321
  %and355 = phi i64 [ 0, %merge321 ], [ %eq.i64353, %and.rhs350 ], !dbg !467
  %cond356 = trunc i64 %and355 to i1, !dbg !467
  br i1 %cond356, label %then357, label %else358, !dbg !467

then357:                                          ; preds = %and.merge351
  %ctx360 = load i64, ptr %ctx, align 8, !dbg !468, !tbaa !41
  %idx361 = call i64 @List.__index(i64 %args, i64 0), !dbg !468
  %call362 = call i64 @codegen_expr(i64 %ctx360, i64 %idx361), !dbg !468
  %a363 = alloca i64, align 8, !dbg !468
  store i64 %call362, ptr %a363, align 8, !dbg !468
    #dbg_declare(ptr %a363, !340, !DIExpression(), !469)
  %ctx364 = load i64, ptr %ctx, align 8, !dbg !470, !tbaa !41
  %idx365 = call i64 @List.__index(i64 %args, i64 1), !dbg !470
  %call366 = call i64 @codegen_expr(i64 %ctx364, i64 %idx365), !dbg !470
  %b367 = alloca i64, align 8, !dbg !470
  store i64 %call366, ptr %b367, align 8, !dbg !470
    #dbg_declare(ptr %b367, !341, !DIExpression(), !471)
  %avals368 = alloca i64, align 8, !dbg !472
  %call369 = call i64 @List.new(), !dbg !472
  store i64 %call369, ptr %avals368, align 8, !dbg !472, !tbaa !41
    #dbg_declare(ptr %avals368, !342, !DIExpression(), !473)
  %avals370 = load i64, ptr %avals368, align 8, !dbg !472, !tbaa !41
  %call371 = call i64 @List.push(i64 %avals370, i64 %call362), !dbg !472
  %avals372 = load i64, ptr %avals368, align 8, !dbg !472, !tbaa !41
  %call373 = call i64 @List.push(i64 %avals372, i64 %call366), !dbg !472
  %ctx374 = load i64, ptr %ctx, align 8, !dbg !472, !tbaa !41
  %e375 = load i64, ptr %e, align 8, !dbg !472, !tbaa !41
  %call376 = call i64 @emit_test_loc(i64 %ctx374, i64 %e375), !dbg !472
  %ctx377 = load i64, ptr %ctx, align 8, !dbg !474, !tbaa !41
  %call378 = call i64 @get_or_declare_fn(i64 %ctx377, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), i64 2), !dbg !474
  %rt379 = alloca i64, align 8, !dbg !474
  store i64 %call378, ptr %rt379, align 8, !dbg !474
    #dbg_declare(ptr %rt379, !343, !DIExpression(), !475)
  %call380 = call i64 @abi_is_typed(), !dbg !474
  %ne381 = icmp ne i64 %call380, 0, !dbg !474
  %ne.i64382 = zext i1 %ne381 to i64, !dbg !474
  %cond383 = trunc i64 %ne.i64382 to i1, !dbg !474
  br i1 %cond383, label %then384, label %else385, !dbg !474

else358:                                          ; preds = %and.merge351
  br label %merge359, !dbg !476

merge359:                                         ; preds = %else358
  %streq422 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !476
  %and.l423 = trunc i64 %streq422 to i1, !dbg !476
  br i1 %and.l423, label %and.rhs424, label %and.merge425, !dbg !476

then384:                                          ; preds = %then357
  %ptypes = alloca i64, align 8, !dbg !477
  %call387 = call i64 @List.new(), !dbg !477
  store i64 %call387, ptr %ptypes, align 8, !dbg !477, !tbaa !41
    #dbg_declare(ptr %ptypes, !344, !DIExpression(), !478)
  %ptypes388 = load i64, ptr %ptypes, align 8, !dbg !477, !tbaa !41
  %ctx389 = load i64, ptr %ctx, align 8, !dbg !477, !tbaa !41
  %s.ptr390 = inttoptr i64 %ctx389 to ptr, !dbg !477
  %field391 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr390, i32 0, i32 13, !dbg !477
  %ty_ptr392 = load i64, ptr %field391, align 8, !dbg !477
  %call393 = call i64 @List.push(i64 %ptypes388, i64 %ty_ptr392), !dbg !477
  %ptypes394 = load i64, ptr %ptypes, align 8, !dbg !477, !tbaa !41
  %ctx395 = load i64, ptr %ctx, align 8, !dbg !477, !tbaa !41
  %s.ptr396 = inttoptr i64 %ctx395 to ptr, !dbg !477
  %field397 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr396, i32 0, i32 13, !dbg !477
  %ty_ptr398 = load i64, ptr %field397, align 8, !dbg !477
  %call399 = call i64 @List.push(i64 %ptypes394, i64 %ty_ptr398), !dbg !477
  %ctx400 = load i64, ptr %ctx, align 8, !dbg !479, !tbaa !41
  %call401 = call i64 @codegen_target_ty_size(i64 %ctx400), !dbg !479
  %ptypes402 = load i64, ptr %ptypes, align 8, !dbg !479, !tbaa !41
  %call403 = call i64 @vela_make_fn_type_typed(i64 %call401, i64 %ptypes402, i64 0), !dbg !479
  %ft = alloca i64, align 8, !dbg !479
  store i64 %call403, ptr %ft, align 8, !dbg !479
    #dbg_declare(ptr %ft, !345, !DIExpression(), !480)
  %ctx404 = load i64, ptr %ctx, align 8, !dbg !481, !tbaa !41
  %s.ptr405 = inttoptr i64 %ctx404 to ptr, !dbg !481
  %field406 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr405, i32 0, i32 2, !dbg !481
  %builder407 = load i64, ptr %field406, align 8, !dbg !481
  %avals408 = load i64, ptr %avals368, align 8, !dbg !481, !tbaa !41
  %call409 = call i64 @vela_build_call(i64 %builder407, i64 %call403, i64 %call378, i64 %avals408, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !481
  ret i64 %call409, !dbg !481

else385:                                          ; preds = %then357
  br label %merge386, !dbg !481

merge386:                                         ; preds = %else385
  %ctx410 = load i64, ptr %ctx, align 8, !dbg !482, !tbaa !41
  %call411 = call i64 @codegen_target_ty_size(i64 %ctx410), !dbg !482
  %ctx412 = load i64, ptr %ctx, align 8, !dbg !482, !tbaa !41
  %call413 = call i64 @codegen_target_ty_size(i64 %ctx412), !dbg !482
  %call414 = call i64 @vela_make_fn_type_i64(i64 %call411, i64 %call413, i64 2, i64 0), !dbg !482
  %fn_ty415 = alloca i64, align 8, !dbg !482
  store i64 %call414, ptr %fn_ty415, align 8, !dbg !482
    #dbg_declare(ptr %fn_ty415, !346, !DIExpression(), !483)
  %ctx416 = load i64, ptr %ctx, align 8, !dbg !476, !tbaa !41
  %s.ptr417 = inttoptr i64 %ctx416 to ptr, !dbg !476
  %field418 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr417, i32 0, i32 2, !dbg !476
  %builder419 = load i64, ptr %field418, align 8, !dbg !476
  %avals420 = load i64, ptr %avals368, align 8, !dbg !476, !tbaa !41
  %call421 = call i64 @vela_build_call(i64 %builder419, i64 %call414, i64 %call378, i64 %avals420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !476
  ret i64 %call421, !dbg !476

and.rhs424:                                       ; preds = %merge359
  %eq426 = icmp eq i64 %call6, 2, !dbg !476
  %eq.i64427 = zext i1 %eq426 to i64, !dbg !476
  %and.r428 = trunc i64 %eq.i64427 to i1, !dbg !476
  br label %and.merge425, !dbg !476

and.merge425:                                     ; preds = %and.rhs424, %merge359
  %and429 = phi i64 [ 0, %merge359 ], [ %eq.i64427, %and.rhs424 ], !dbg !476
  %cond430 = trunc i64 %and429 to i1, !dbg !476
  br i1 %cond430, label %then431, label %else432, !dbg !476

then431:                                          ; preds = %and.merge425
  %ctx434 = load i64, ptr %ctx, align 8, !dbg !484, !tbaa !41
  %idx435 = call i64 @List.__index(i64 %args, i64 0), !dbg !484
  %call436 = call i64 @codegen_expr(i64 %ctx434, i64 %idx435), !dbg !484
  %a437 = alloca i64, align 8, !dbg !484
  store i64 %call436, ptr %a437, align 8, !dbg !484
    #dbg_declare(ptr %a437, !347, !DIExpression(), !485)
  %ctx438 = load i64, ptr %ctx, align 8, !dbg !486, !tbaa !41
  %idx439 = call i64 @List.__index(i64 %args, i64 1), !dbg !486
  %call440 = call i64 @codegen_expr(i64 %ctx438, i64 %idx439), !dbg !486
  %b441 = alloca i64, align 8, !dbg !486
  store i64 %call440, ptr %b441, align 8, !dbg !486
    #dbg_declare(ptr %b441, !348, !DIExpression(), !487)
  %avals442 = alloca i64, align 8, !dbg !488
  %call443 = call i64 @List.new(), !dbg !488
  store i64 %call443, ptr %avals442, align 8, !dbg !488, !tbaa !41
    #dbg_declare(ptr %avals442, !349, !DIExpression(), !489)
  %avals444 = load i64, ptr %avals442, align 8, !dbg !488, !tbaa !41
  %call445 = call i64 @List.push(i64 %avals444, i64 %call436), !dbg !488
  %avals446 = load i64, ptr %avals442, align 8, !dbg !488, !tbaa !41
  %call447 = call i64 @List.push(i64 %avals446, i64 %call440), !dbg !488
  %ctx448 = load i64, ptr %ctx, align 8, !dbg !488, !tbaa !41
  %e449 = load i64, ptr %e, align 8, !dbg !488, !tbaa !41
  %call450 = call i64 @emit_test_loc(i64 %ctx448, i64 %e449), !dbg !488
  %ctx451 = load i64, ptr %ctx, align 8, !dbg !490, !tbaa !41
  %call452 = call i64 @codegen_target_ty_size(i64 %ctx451), !dbg !490
  %ctx453 = load i64, ptr %ctx, align 8, !dbg !490, !tbaa !41
  %call454 = call i64 @codegen_target_ty_size(i64 %ctx453), !dbg !490
  %call455 = call i64 @vela_make_fn_type_i64(i64 %call452, i64 %call454, i64 2, i64 0), !dbg !490
  %fn_ty456 = alloca i64, align 8, !dbg !490
  store i64 %call455, ptr %fn_ty456, align 8, !dbg !490
    #dbg_declare(ptr %fn_ty456, !350, !DIExpression(), !491)
  %ctx457 = load i64, ptr %ctx, align 8, !dbg !492, !tbaa !41
  %call458 = call i64 @get_or_declare_fn(i64 %ctx457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), i64 2), !dbg !492
  %rt459 = alloca i64, align 8, !dbg !492
  store i64 %call458, ptr %rt459, align 8, !dbg !492
    #dbg_declare(ptr %rt459, !351, !DIExpression(), !493)
  %ctx460 = load i64, ptr %ctx, align 8, !dbg !494, !tbaa !41
  %s.ptr461 = inttoptr i64 %ctx460 to ptr, !dbg !494
  %field462 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr461, i32 0, i32 2, !dbg !494
  %builder463 = load i64, ptr %field462, align 8, !dbg !494
  %avals464 = load i64, ptr %avals442, align 8, !dbg !494, !tbaa !41
  %call465 = call i64 @vela_build_call(i64 %builder463, i64 %call455, i64 %call458, i64 %avals464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !494
  ret i64 %call465, !dbg !494

else432:                                          ; preds = %and.merge425
  br label %merge433, !dbg !494

merge433:                                         ; preds = %else432
  %streq466 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !494
  %and.l467 = trunc i64 %streq466 to i1, !dbg !494
  br i1 %and.l467, label %and.rhs468, label %and.merge469, !dbg !494

and.rhs468:                                       ; preds = %merge433
  %eq470 = icmp eq i64 %call6, 2, !dbg !494
  %eq.i64471 = zext i1 %eq470 to i64, !dbg !494
  %and.r472 = trunc i64 %eq.i64471 to i1, !dbg !494
  br label %and.merge469, !dbg !494

and.merge469:                                     ; preds = %and.rhs468, %merge433
  %and473 = phi i64 [ 0, %merge433 ], [ %eq.i64471, %and.rhs468 ], !dbg !494
  %cond474 = trunc i64 %and473 to i1, !dbg !494
  br i1 %cond474, label %then475, label %else476, !dbg !494

then475:                                          ; preds = %and.merge469
  %ctx478 = load i64, ptr %ctx, align 8, !dbg !495, !tbaa !41
  %idx479 = call i64 @List.__index(i64 %args, i64 0), !dbg !495
  %call480 = call i64 @codegen_expr(i64 %ctx478, i64 %idx479), !dbg !495
  %a481 = alloca i64, align 8, !dbg !495
  store i64 %call480, ptr %a481, align 8, !dbg !495
    #dbg_declare(ptr %a481, !352, !DIExpression(), !496)
  %ctx482 = load i64, ptr %ctx, align 8, !dbg !497, !tbaa !41
  %idx483 = call i64 @List.__index(i64 %args, i64 1), !dbg !497
  %call484 = call i64 @codegen_expr(i64 %ctx482, i64 %idx483), !dbg !497
  %b485 = alloca i64, align 8, !dbg !497
  store i64 %call484, ptr %b485, align 8, !dbg !497
    #dbg_declare(ptr %b485, !353, !DIExpression(), !498)
  %avals486 = alloca i64, align 8, !dbg !499
  %call487 = call i64 @List.new(), !dbg !499
  store i64 %call487, ptr %avals486, align 8, !dbg !499, !tbaa !41
    #dbg_declare(ptr %avals486, !354, !DIExpression(), !500)
  %avals488 = load i64, ptr %avals486, align 8, !dbg !499, !tbaa !41
  %call489 = call i64 @List.push(i64 %avals488, i64 %call480), !dbg !499
  %avals490 = load i64, ptr %avals486, align 8, !dbg !499, !tbaa !41
  %call491 = call i64 @List.push(i64 %avals490, i64 %call484), !dbg !499
  %ctx492 = load i64, ptr %ctx, align 8, !dbg !499, !tbaa !41
  %e493 = load i64, ptr %e, align 8, !dbg !499, !tbaa !41
  %call494 = call i64 @emit_test_loc(i64 %ctx492, i64 %e493), !dbg !499
  %ctx495 = load i64, ptr %ctx, align 8, !dbg !501, !tbaa !41
  %call496 = call i64 @codegen_target_ty_size(i64 %ctx495), !dbg !501
  %ctx497 = load i64, ptr %ctx, align 8, !dbg !501, !tbaa !41
  %call498 = call i64 @codegen_target_ty_size(i64 %ctx497), !dbg !501
  %call499 = call i64 @vela_make_fn_type_i64(i64 %call496, i64 %call498, i64 2, i64 0), !dbg !501
  %fn_ty500 = alloca i64, align 8, !dbg !501
  store i64 %call499, ptr %fn_ty500, align 8, !dbg !501
    #dbg_declare(ptr %fn_ty500, !355, !DIExpression(), !502)
  %ctx501 = load i64, ptr %ctx, align 8, !dbg !503, !tbaa !41
  %call502 = call i64 @get_or_declare_fn(i64 %ctx501, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), i64 2), !dbg !503
  %rt503 = alloca i64, align 8, !dbg !503
  store i64 %call502, ptr %rt503, align 8, !dbg !503
    #dbg_declare(ptr %rt503, !356, !DIExpression(), !504)
  %ctx504 = load i64, ptr %ctx, align 8, !dbg !505, !tbaa !41
  %s.ptr505 = inttoptr i64 %ctx504 to ptr, !dbg !505
  %field506 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr505, i32 0, i32 2, !dbg !505
  %builder507 = load i64, ptr %field506, align 8, !dbg !505
  %avals508 = load i64, ptr %avals486, align 8, !dbg !505, !tbaa !41
  %call509 = call i64 @vela_build_call(i64 %builder507, i64 %call499, i64 %call502, i64 %avals508, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !505
  ret i64 %call509, !dbg !505

else476:                                          ; preds = %and.merge469
  br label %merge477, !dbg !505

merge477:                                         ; preds = %else476
  %streq510 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !505
  %and.l511 = trunc i64 %streq510 to i1, !dbg !505
  br i1 %and.l511, label %and.rhs512, label %and.merge513, !dbg !505

and.rhs512:                                       ; preds = %merge477
  %eq514 = icmp eq i64 %call6, 2, !dbg !505
  %eq.i64515 = zext i1 %eq514 to i64, !dbg !505
  %and.r516 = trunc i64 %eq.i64515 to i1, !dbg !505
  br label %and.merge513, !dbg !505

and.merge513:                                     ; preds = %and.rhs512, %merge477
  %and517 = phi i64 [ 0, %merge477 ], [ %eq.i64515, %and.rhs512 ], !dbg !505
  %cond518 = trunc i64 %and517 to i1, !dbg !505
  br i1 %cond518, label %then519, label %else520, !dbg !505

then519:                                          ; preds = %and.merge513
  %ctx522 = load i64, ptr %ctx, align 8, !dbg !506, !tbaa !41
  %idx523 = call i64 @List.__index(i64 %args, i64 0), !dbg !506
  %call524 = call i64 @codegen_expr(i64 %ctx522, i64 %idx523), !dbg !506
  %a525 = alloca i64, align 8, !dbg !506
  store i64 %call524, ptr %a525, align 8, !dbg !506
    #dbg_declare(ptr %a525, !357, !DIExpression(), !507)
  %ctx526 = load i64, ptr %ctx, align 8, !dbg !508, !tbaa !41
  %idx527 = call i64 @List.__index(i64 %args, i64 1), !dbg !508
  %call528 = call i64 @codegen_expr(i64 %ctx526, i64 %idx527), !dbg !508
  %b529 = alloca i64, align 8, !dbg !508
  store i64 %call528, ptr %b529, align 8, !dbg !508
    #dbg_declare(ptr %b529, !358, !DIExpression(), !509)
  %avals530 = alloca i64, align 8, !dbg !510
  %call531 = call i64 @List.new(), !dbg !510
  store i64 %call531, ptr %avals530, align 8, !dbg !510, !tbaa !41
    #dbg_declare(ptr %avals530, !359, !DIExpression(), !511)
  %avals532 = load i64, ptr %avals530, align 8, !dbg !510, !tbaa !41
  %call533 = call i64 @List.push(i64 %avals532, i64 %call524), !dbg !510
  %avals534 = load i64, ptr %avals530, align 8, !dbg !510, !tbaa !41
  %call535 = call i64 @List.push(i64 %avals534, i64 %call528), !dbg !510
  %ctx536 = load i64, ptr %ctx, align 8, !dbg !510, !tbaa !41
  %e537 = load i64, ptr %e, align 8, !dbg !510, !tbaa !41
  %call538 = call i64 @emit_test_loc(i64 %ctx536, i64 %e537), !dbg !510
  %ctx539 = load i64, ptr %ctx, align 8, !dbg !512, !tbaa !41
  %call540 = call i64 @codegen_target_ty_size(i64 %ctx539), !dbg !512
  %ctx541 = load i64, ptr %ctx, align 8, !dbg !512, !tbaa !41
  %call542 = call i64 @codegen_target_ty_size(i64 %ctx541), !dbg !512
  %call543 = call i64 @vela_make_fn_type_i64(i64 %call540, i64 %call542, i64 2, i64 0), !dbg !512
  %fn_ty544 = alloca i64, align 8, !dbg !512
  store i64 %call543, ptr %fn_ty544, align 8, !dbg !512
    #dbg_declare(ptr %fn_ty544, !360, !DIExpression(), !513)
  %ctx545 = load i64, ptr %ctx, align 8, !dbg !514, !tbaa !41
  %call546 = call i64 @get_or_declare_fn(i64 %ctx545, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), i64 2), !dbg !514
  %rt547 = alloca i64, align 8, !dbg !514
  store i64 %call546, ptr %rt547, align 8, !dbg !514
    #dbg_declare(ptr %rt547, !361, !DIExpression(), !515)
  %ctx548 = load i64, ptr %ctx, align 8, !dbg !516, !tbaa !41
  %s.ptr549 = inttoptr i64 %ctx548 to ptr, !dbg !516
  %field550 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr549, i32 0, i32 2, !dbg !516
  %builder551 = load i64, ptr %field550, align 8, !dbg !516
  %avals552 = load i64, ptr %avals530, align 8, !dbg !516, !tbaa !41
  %call553 = call i64 @vela_build_call(i64 %builder551, i64 %call543, i64 %call546, i64 %avals552, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !516
  ret i64 %call553, !dbg !516

else520:                                          ; preds = %and.merge513
  br label %merge521, !dbg !516

merge521:                                         ; preds = %else520
  %streq554 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !516
  %and.l555 = trunc i64 %streq554 to i1, !dbg !516
  br i1 %and.l555, label %and.rhs556, label %and.merge557, !dbg !516

and.rhs556:                                       ; preds = %merge521
  %eq558 = icmp eq i64 %call6, 2, !dbg !516
  %eq.i64559 = zext i1 %eq558 to i64, !dbg !516
  %and.r560 = trunc i64 %eq.i64559 to i1, !dbg !516
  br label %and.merge557, !dbg !516

and.merge557:                                     ; preds = %and.rhs556, %merge521
  %and561 = phi i64 [ 0, %merge521 ], [ %eq.i64559, %and.rhs556 ], !dbg !516
  %cond562 = trunc i64 %and561 to i1, !dbg !516
  br i1 %cond562, label %then563, label %else564, !dbg !516

then563:                                          ; preds = %and.merge557
  %ctx566 = load i64, ptr %ctx, align 8, !dbg !517, !tbaa !41
  %idx567 = call i64 @List.__index(i64 %args, i64 0), !dbg !517
  %call568 = call i64 @codegen_expr(i64 %ctx566, i64 %idx567), !dbg !517
  %a569 = alloca i64, align 8, !dbg !517
  store i64 %call568, ptr %a569, align 8, !dbg !517
    #dbg_declare(ptr %a569, !362, !DIExpression(), !518)
  %ctx570 = load i64, ptr %ctx, align 8, !dbg !519, !tbaa !41
  %idx571 = call i64 @List.__index(i64 %args, i64 1), !dbg !519
  %call572 = call i64 @codegen_expr(i64 %ctx570, i64 %idx571), !dbg !519
  %b573 = alloca i64, align 8, !dbg !519
  store i64 %call572, ptr %b573, align 8, !dbg !519
    #dbg_declare(ptr %b573, !363, !DIExpression(), !520)
  %avals574 = alloca i64, align 8, !dbg !521
  %call575 = call i64 @List.new(), !dbg !521
  store i64 %call575, ptr %avals574, align 8, !dbg !521, !tbaa !41
    #dbg_declare(ptr %avals574, !364, !DIExpression(), !522)
  %avals576 = load i64, ptr %avals574, align 8, !dbg !521, !tbaa !41
  %call577 = call i64 @List.push(i64 %avals576, i64 %call568), !dbg !521
  %avals578 = load i64, ptr %avals574, align 8, !dbg !521, !tbaa !41
  %call579 = call i64 @List.push(i64 %avals578, i64 %call572), !dbg !521
  %ctx580 = load i64, ptr %ctx, align 8, !dbg !521, !tbaa !41
  %e581 = load i64, ptr %e, align 8, !dbg !521, !tbaa !41
  %call582 = call i64 @emit_test_loc(i64 %ctx580, i64 %e581), !dbg !521
  %ctx583 = load i64, ptr %ctx, align 8, !dbg !523, !tbaa !41
  %call584 = call i64 @codegen_target_ty_size(i64 %ctx583), !dbg !523
  %ctx585 = load i64, ptr %ctx, align 8, !dbg !523, !tbaa !41
  %call586 = call i64 @codegen_target_ty_size(i64 %ctx585), !dbg !523
  %call587 = call i64 @vela_make_fn_type_i64(i64 %call584, i64 %call586, i64 2, i64 0), !dbg !523
  %fn_ty588 = alloca i64, align 8, !dbg !523
  store i64 %call587, ptr %fn_ty588, align 8, !dbg !523
    #dbg_declare(ptr %fn_ty588, !365, !DIExpression(), !524)
  %ctx589 = load i64, ptr %ctx, align 8, !dbg !525, !tbaa !41
  %call590 = call i64 @get_or_declare_fn(i64 %ctx589, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 2), !dbg !525
  %rt591 = alloca i64, align 8, !dbg !525
  store i64 %call590, ptr %rt591, align 8, !dbg !525
    #dbg_declare(ptr %rt591, !366, !DIExpression(), !526)
  %ctx592 = load i64, ptr %ctx, align 8, !dbg !527, !tbaa !41
  %s.ptr593 = inttoptr i64 %ctx592 to ptr, !dbg !527
  %field594 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr593, i32 0, i32 2, !dbg !527
  %builder595 = load i64, ptr %field594, align 8, !dbg !527
  %avals596 = load i64, ptr %avals574, align 8, !dbg !527, !tbaa !41
  %call597 = call i64 @vela_build_call(i64 %builder595, i64 %call587, i64 %call590, i64 %avals596, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !527
  ret i64 %call597, !dbg !527

else564:                                          ; preds = %and.merge557
  br label %merge565, !dbg !527

merge565:                                         ; preds = %else564
  %streq598 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !527
  %and.l599 = trunc i64 %streq598 to i1, !dbg !527
  br i1 %and.l599, label %and.rhs600, label %and.merge601, !dbg !527

and.rhs600:                                       ; preds = %merge565
  %eq602 = icmp eq i64 %call6, 1, !dbg !527
  %eq.i64603 = zext i1 %eq602 to i64, !dbg !527
  %and.r604 = trunc i64 %eq.i64603 to i1, !dbg !527
  br label %and.merge601, !dbg !527

and.merge601:                                     ; preds = %and.rhs600, %merge565
  %and605 = phi i64 [ 0, %merge565 ], [ %eq.i64603, %and.rhs600 ], !dbg !527
  %cond606 = trunc i64 %and605 to i1, !dbg !527
  br i1 %cond606, label %then607, label %else608, !dbg !527

then607:                                          ; preds = %and.merge601
  %ctx610 = load i64, ptr %ctx, align 8, !dbg !528, !tbaa !41
  %idx611 = call i64 @List.__index(i64 %args, i64 0), !dbg !528
  %call612 = call i64 @codegen_expr(i64 %ctx610, i64 %idx611), !dbg !528
  %msg = alloca i64, align 8, !dbg !528
  store i64 %call612, ptr %msg, align 8, !dbg !528
    #dbg_declare(ptr %msg, !367, !DIExpression(), !529)
  %avals613 = alloca i64, align 8, !dbg !530
  %call614 = call i64 @List.new(), !dbg !530
  store i64 %call614, ptr %avals613, align 8, !dbg !530, !tbaa !41
    #dbg_declare(ptr %avals613, !368, !DIExpression(), !531)
  %avals615 = load i64, ptr %avals613, align 8, !dbg !530, !tbaa !41
  %call616 = call i64 @List.push(i64 %avals615, i64 %call612), !dbg !530
  %ctx617 = load i64, ptr %ctx, align 8, !dbg !530, !tbaa !41
  %e618 = load i64, ptr %e, align 8, !dbg !530, !tbaa !41
  %call619 = call i64 @emit_test_loc(i64 %ctx617, i64 %e618), !dbg !530
  %ctx620 = load i64, ptr %ctx, align 8, !dbg !532, !tbaa !41
  %call621 = call i64 @get_or_declare_fn(i64 %ctx620, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), i64 1), !dbg !532
  %rt622 = alloca i64, align 8, !dbg !532
  store i64 %call621, ptr %rt622, align 8, !dbg !532
    #dbg_declare(ptr %rt622, !369, !DIExpression(), !533)
  %call623 = call i64 @abi_is_typed(), !dbg !532
  %ne624 = icmp ne i64 %call623, 0, !dbg !532
  %ne.i64625 = zext i1 %ne624 to i64, !dbg !532
  %cond626 = trunc i64 %ne.i64625 to i1, !dbg !532
  br i1 %cond626, label %then627, label %else628, !dbg !532

else608:                                          ; preds = %and.merge601
  br label %merge609, !dbg !534

merge609:                                         ; preds = %else608
  ret i64 -2, !dbg !383

then627:                                          ; preds = %then607
  %ptypes630 = alloca i64, align 8, !dbg !535
  %call631 = call i64 @List.new(), !dbg !535
  store i64 %call631, ptr %ptypes630, align 8, !dbg !535, !tbaa !41
    #dbg_declare(ptr %ptypes630, !370, !DIExpression(), !536)
  %ptypes632 = load i64, ptr %ptypes630, align 8, !dbg !535, !tbaa !41
  %ctx633 = load i64, ptr %ctx, align 8, !dbg !535, !tbaa !41
  %s.ptr634 = inttoptr i64 %ctx633 to ptr, !dbg !535
  %field635 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr634, i32 0, i32 13, !dbg !535
  %ty_ptr636 = load i64, ptr %field635, align 8, !dbg !535
  %call637 = call i64 @List.push(i64 %ptypes632, i64 %ty_ptr636), !dbg !535
  %ctx638 = load i64, ptr %ctx, align 8, !dbg !537, !tbaa !41
  %call639 = call i64 @codegen_target_ty_size(i64 %ctx638), !dbg !537
  %ptypes640 = load i64, ptr %ptypes630, align 8, !dbg !537, !tbaa !41
  %call641 = call i64 @vela_make_fn_type_typed(i64 %call639, i64 %ptypes640, i64 0), !dbg !537
  %ft642 = alloca i64, align 8, !dbg !537
  store i64 %call641, ptr %ft642, align 8, !dbg !537
    #dbg_declare(ptr %ft642, !371, !DIExpression(), !538)
  %ctx643 = load i64, ptr %ctx, align 8, !dbg !539, !tbaa !41
  %s.ptr644 = inttoptr i64 %ctx643 to ptr, !dbg !539
  %field645 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr644, i32 0, i32 2, !dbg !539
  %builder646 = load i64, ptr %field645, align 8, !dbg !539
  %avals647 = load i64, ptr %avals613, align 8, !dbg !539, !tbaa !41
  %call648 = call i64 @vela_build_call(i64 %builder646, i64 %call641, i64 %call621, i64 %avals647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !539
  ret i64 %call648, !dbg !539

else628:                                          ; preds = %then607
  br label %merge629, !dbg !539

merge629:                                         ; preds = %else628
  %ctx649 = load i64, ptr %ctx, align 8, !dbg !540, !tbaa !41
  %call650 = call i64 @codegen_target_ty_size(i64 %ctx649), !dbg !540
  %ctx651 = load i64, ptr %ctx, align 8, !dbg !540, !tbaa !41
  %call652 = call i64 @codegen_target_ty_size(i64 %ctx651), !dbg !540
  %call653 = call i64 @vela_make_fn_type_i64(i64 %call650, i64 %call652, i64 1, i64 0), !dbg !540
  %fn_ty654 = alloca i64, align 8, !dbg !540
  store i64 %call653, ptr %fn_ty654, align 8, !dbg !540
    #dbg_declare(ptr %fn_ty654, !372, !DIExpression(), !541)
  %ctx655 = load i64, ptr %ctx, align 8, !dbg !534, !tbaa !41
  %s.ptr656 = inttoptr i64 %ctx655 to ptr, !dbg !534
  %field657 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr656, i32 0, i32 2, !dbg !534
  %builder658 = load i64, ptr %field657, align 8, !dbg !534
  %avals659 = load i64, ptr %avals613, align 8, !dbg !534, !tbaa !41
  %call660 = call i64 @vela_build_call(i64 %builder658, i64 %call653, i64 %call621, i64 %avals659, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !534
  ret i64 %call660, !dbg !534

match.arm661:                                     ; preds = %match.next
  ret i64 -2, !dbg !375
}

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @List.len(i64)

declare i64 @str_eq(i64, i64)

declare i64 @List.__index(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_error.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_propagate", linkageName: "codegen_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39}
!6 = !DILocalVariable(name: "val", scope: !2, file: !1, line: 69, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "b", scope: !2, file: !1, line: 70, type: !7)
!9 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 71, type: !7)
!10 = !DILocalVariable(name: "enum_ty", scope: !2, file: !1, line: 75, type: !7)
!11 = !DILocalVariable(name: "null_zero", scope: !2, file: !1, line: 80, type: !7)
!12 = !DILocalVariable(name: "is_null", scope: !2, file: !1, line: 86, type: !7)
!13 = !DILocalVariable(name: "gep_bb", scope: !2, file: !1, line: 87, type: !7)
!14 = !DILocalVariable(name: "null_bb", scope: !2, file: !1, line: 88, type: !7)
!15 = !DILocalVariable(name: "tag_done_bb", scope: !2, file: !1, line: 89, type: !7)
!16 = !DILocalVariable(name: "val_ptr", scope: !2, file: !1, line: 94, type: !7)
!17 = !DILocalVariable(name: "tag_gep", scope: !2, file: !1, line: 100, type: !7)
!18 = !DILocalVariable(name: "tag_i8", scope: !2, file: !1, line: 101, type: !7)
!19 = !DILocalVariable(name: "tag_from_gep", scope: !2, file: !1, line: 102, type: !7)
!20 = !DILocalVariable(name: "prop_mask", scope: !2, file: !1, line: 107, type: !7)
!21 = !DILocalVariable(name: "prop_val_int", scope: !2, file: !1, line: 109, type: !7)
!22 = !DILocalVariable(name: "tag_from_mask", scope: !2, file: !1, line: 115, type: !7)
!23 = !DILocalVariable(name: "ptag", scope: !2, file: !1, line: 120, type: !7)
!24 = !DILocalVariable(name: "val_ptr2", scope: !2, file: !1, line: 123, type: !7)
!25 = !DILocalVariable(name: "zero", scope: !2, file: !1, line: 130, type: !7)
!26 = !DILocalVariable(name: "cmp", scope: !2, file: !1, line: 131, type: !7)
!27 = !DILocalVariable(name: "ok_bb", scope: !2, file: !1, line: 132, type: !7)
!28 = !DILocalVariable(name: "err_bb", scope: !2, file: !1, line: 133, type: !7)
!29 = !DILocalVariable(name: "fn_llvm_ty", scope: !2, file: !1, line: 137, type: !7)
!30 = !DILocalVariable(name: "fn_ret_ty", scope: !2, file: !1, line: 138, type: !7)
!31 = !DILocalVariable(name: "pay_gep", scope: !2, file: !1, line: 145, type: !7)
!32 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 151, type: !7)
!33 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 152, type: !7)
!34 = !DILocalVariable(name: "zero", scope: !2, file: !1, line: 155, type: !7)
!35 = !DILocalVariable(name: "cmp", scope: !2, file: !1, line: 156, type: !7)
!36 = !DILocalVariable(name: "ok_bb", scope: !2, file: !1, line: 157, type: !7)
!37 = !DILocalVariable(name: "err_bb", scope: !2, file: !1, line: 158, type: !7)
!38 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 167, type: !7)
!39 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 168, type: !7)
!40 = !DILocation(line: 69, column: 5, scope: !2)
!41 = !{!42, !42, i64 0}
!42 = !{!"vela_i64", !43, i64 0}
!43 = !{!"omnipotent_char", !44, i64 0}
!44 = !{!"Vela TBAA"}
!45 = !DILocation(line: 69, scope: !2)
!46 = !DILocation(line: 70, column: 5, scope: !2)
!47 = !DILocation(line: 70, scope: !2)
!48 = !DILocation(line: 71, column: 5, scope: !2)
!49 = !DILocation(line: 71, scope: !2)
!50 = !DILocation(line: 75, column: 9, scope: !2)
!51 = !DILocation(line: 75, scope: !2)
!52 = !DILocation(line: 146, column: 13, scope: !2)
!53 = !DILocation(line: 151, column: 5, scope: !2)
!54 = !DILocation(line: 151, scope: !2)
!55 = !DILocation(line: 152, column: 5, scope: !2)
!56 = !DILocation(line: 152, scope: !2)
!57 = !DILocation(line: 155, column: 5, scope: !2)
!58 = !DILocation(line: 155, scope: !2)
!59 = !DILocation(line: 156, column: 5, scope: !2)
!60 = !DILocation(line: 156, scope: !2)
!61 = !DILocation(line: 157, column: 5, scope: !2)
!62 = !DILocation(line: 157, scope: !2)
!63 = !DILocation(line: 158, column: 5, scope: !2)
!64 = !DILocation(line: 158, scope: !2)
!65 = !DILocation(line: 167, column: 5, scope: !2)
!66 = !DILocation(line: 167, scope: !2)
!67 = !DILocation(line: 168, column: 5, scope: !2)
!68 = !DILocation(line: 168, scope: !2)
!69 = !DILocation(line: 169, column: 5, scope: !2)
!70 = !DILocation(line: 76, column: 35, scope: !2)
!71 = !DILocation(line: 80, column: 13, scope: !2)
!72 = !DILocation(line: 80, scope: !2)
!73 = !DILocation(line: 82, column: 27, scope: !2)
!74 = !DILocation(line: 84, column: 27, scope: !2)
!75 = !DILocation(line: 86, column: 13, scope: !2)
!76 = !DILocation(line: 86, scope: !2)
!77 = !DILocation(line: 87, column: 13, scope: !2)
!78 = !DILocation(line: 87, scope: !2)
!79 = !DILocation(line: 88, column: 13, scope: !2)
!80 = !DILocation(line: 88, scope: !2)
!81 = !DILocation(line: 89, column: 13, scope: !2)
!82 = !DILocation(line: 89, scope: !2)
!83 = !DILocation(line: 94, column: 13, scope: !2)
!84 = !DILocation(line: 94, scope: !2)
!85 = !DILocation(line: 96, column: 25, scope: !2)
!86 = !DILocation(line: 98, column: 25, scope: !2)
!87 = !DILocation(line: 100, column: 13, scope: !2)
!88 = !DILocation(line: 100, scope: !2)
!89 = !DILocation(line: 101, column: 13, scope: !2)
!90 = !DILocation(line: 101, scope: !2)
!91 = !DILocation(line: 102, column: 13, scope: !2)
!92 = !DILocation(line: 102, scope: !2)
!93 = !DILocation(line: 107, column: 13, scope: !2)
!94 = !DILocation(line: 107, scope: !2)
!95 = !DILocation(line: 109, column: 13, scope: !2)
!96 = !DILocation(line: 109, scope: !2)
!97 = !DILocation(line: 111, column: 30, scope: !2)
!98 = !DILocation(line: 113, column: 30, scope: !2)
!99 = !DILocation(line: 115, column: 13, scope: !2)
!100 = !DILocation(line: 115, scope: !2)
!101 = !DILocation(line: 120, column: 13, scope: !2)
!102 = !DILocation(line: 120, scope: !2)
!103 = !DILocation(line: 123, column: 13, scope: !2)
!104 = !DILocation(line: 123, scope: !2)
!105 = !DILocation(line: 125, column: 26, scope: !2)
!106 = !DILocation(line: 127, column: 26, scope: !2)
!107 = !DILocation(line: 130, column: 13, scope: !2)
!108 = !DILocation(line: 130, scope: !2)
!109 = !DILocation(line: 131, column: 13, scope: !2)
!110 = !DILocation(line: 131, scope: !2)
!111 = !DILocation(line: 132, column: 13, scope: !2)
!112 = !DILocation(line: 132, scope: !2)
!113 = !DILocation(line: 133, column: 13, scope: !2)
!114 = !DILocation(line: 133, scope: !2)
!115 = !DILocation(line: 137, column: 13, scope: !2)
!116 = !DILocation(line: 137, scope: !2)
!117 = !DILocation(line: 138, column: 13, scope: !2)
!118 = !DILocation(line: 138, scope: !2)
!119 = !DILocation(line: 145, column: 13, scope: !2)
!120 = !DILocation(line: 145, scope: !2)
!121 = distinct !DISubprogram(name: "codegen_fallback", linkageName: "codegen_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !122)
!122 = !{!123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166}
!123 = !DILocalVariable(name: "val", scope: !121, file: !1, line: 173, type: !7)
!124 = !DILocalVariable(name: "b", scope: !121, file: !1, line: 174, type: !7)
!125 = !DILocalVariable(name: "fn_val", scope: !121, file: !1, line: 175, type: !7)
!126 = !DILocalVariable(name: "enum_ty", scope: !121, file: !1, line: 179, type: !7)
!127 = !DILocalVariable(name: "null_zero", scope: !121, file: !1, line: 184, type: !7)
!128 = !DILocalVariable(name: "is_null", scope: !121, file: !1, line: 190, type: !7)
!129 = !DILocalVariable(name: "gep_bb", scope: !121, file: !1, line: 191, type: !7)
!130 = !DILocalVariable(name: "null_bb", scope: !121, file: !1, line: 192, type: !7)
!131 = !DILocalVariable(name: "tag_done_bb", scope: !121, file: !1, line: 193, type: !7)
!132 = !DILocalVariable(name: "val_ptr", scope: !121, file: !1, line: 198, type: !7)
!133 = !DILocalVariable(name: "tag_gep", scope: !121, file: !1, line: 204, type: !7)
!134 = !DILocalVariable(name: "tag_i8", scope: !121, file: !1, line: 205, type: !7)
!135 = !DILocalVariable(name: "tag_from_gep", scope: !121, file: !1, line: 206, type: !7)
!136 = !DILocalVariable(name: "fb_mask_val", scope: !121, file: !1, line: 211, type: !7)
!137 = !DILocalVariable(name: "val_int", scope: !121, file: !1, line: 213, type: !7)
!138 = !DILocalVariable(name: "tag_from_mask", scope: !121, file: !1, line: 219, type: !7)
!139 = !DILocalVariable(name: "ftag", scope: !121, file: !1, line: 224, type: !7)
!140 = !DILocalVariable(name: "val_ptr2", scope: !121, file: !1, line: 226, type: !7)
!141 = !DILocalVariable(name: "zero", scope: !121, file: !1, line: 233, type: !7)
!142 = !DILocalVariable(name: "cmp", scope: !121, file: !1, line: 234, type: !7)
!143 = !DILocalVariable(name: "ok_bb", scope: !121, file: !1, line: 235, type: !7)
!144 = !DILocalVariable(name: "fallback_bb", scope: !121, file: !1, line: 236, type: !7)
!145 = !DILocalVariable(name: "merge_bb", scope: !121, file: !1, line: 237, type: !7)
!146 = !DILocalVariable(name: "pay_gep", scope: !121, file: !1, line: 240, type: !7)
!147 = !DILocalVariable(name: "payload", scope: !121, file: !1, line: 241, type: !7)
!148 = !DILocalVariable(name: "ok_exit", scope: !121, file: !1, line: 242, type: !7)
!149 = !DILocalVariable(name: "default_val", scope: !121, file: !1, line: 245, type: !7)
!150 = !DILocalVariable(name: "fb_exit", scope: !121, file: !1, line: 246, type: !7)
!151 = !DILocalVariable(name: "fb_has_term", scope: !121, file: !1, line: 247, type: !7)
!152 = !DILocalVariable(name: "phi", scope: !121, file: !1, line: 255, type: !7)
!153 = !DILocalVariable(name: "mask", scope: !121, file: !1, line: 262, type: !7)
!154 = !DILocalVariable(name: "tag", scope: !121, file: !1, line: 263, type: !7)
!155 = !DILocalVariable(name: "zero", scope: !121, file: !1, line: 266, type: !7)
!156 = !DILocalVariable(name: "cmp", scope: !121, file: !1, line: 267, type: !7)
!157 = !DILocalVariable(name: "ok_bb", scope: !121, file: !1, line: 268, type: !7)
!158 = !DILocalVariable(name: "fallback_bb", scope: !121, file: !1, line: 269, type: !7)
!159 = !DILocalVariable(name: "merge_bb", scope: !121, file: !1, line: 270, type: !7)
!160 = !DILocalVariable(name: "eight", scope: !121, file: !1, line: 275, type: !7)
!161 = !DILocalVariable(name: "payload", scope: !121, file: !1, line: 276, type: !7)
!162 = !DILocalVariable(name: "ok_exit", scope: !121, file: !1, line: 277, type: !7)
!163 = !DILocalVariable(name: "default_val", scope: !121, file: !1, line: 282, type: !7)
!164 = !DILocalVariable(name: "fb_exit", scope: !121, file: !1, line: 283, type: !7)
!165 = !DILocalVariable(name: "fb_has_term", scope: !121, file: !1, line: 284, type: !7)
!166 = !DILocalVariable(name: "phi", scope: !121, file: !1, line: 295, type: !7)
!167 = !DILocation(line: 173, column: 5, scope: !121)
!168 = !DILocation(line: 173, scope: !121)
!169 = !DILocation(line: 174, column: 5, scope: !121)
!170 = !DILocation(line: 174, scope: !121)
!171 = !DILocation(line: 175, column: 5, scope: !121)
!172 = !DILocation(line: 175, scope: !121)
!173 = !DILocation(line: 179, column: 9, scope: !121)
!174 = !DILocation(line: 179, scope: !121)
!175 = !DILocation(line: 257, column: 13, scope: !121)
!176 = !DILocation(line: 262, column: 5, scope: !121)
!177 = !DILocation(line: 262, scope: !121)
!178 = !DILocation(line: 263, column: 5, scope: !121)
!179 = !DILocation(line: 263, scope: !121)
!180 = !DILocation(line: 266, column: 5, scope: !121)
!181 = !DILocation(line: 266, scope: !121)
!182 = !DILocation(line: 267, column: 5, scope: !121)
!183 = !DILocation(line: 267, scope: !121)
!184 = !DILocation(line: 268, column: 5, scope: !121)
!185 = !DILocation(line: 268, scope: !121)
!186 = !DILocation(line: 269, column: 5, scope: !121)
!187 = !DILocation(line: 269, scope: !121)
!188 = !DILocation(line: 270, column: 5, scope: !121)
!189 = !DILocation(line: 270, scope: !121)
!190 = !DILocation(line: 275, column: 5, scope: !121)
!191 = !DILocation(line: 275, scope: !121)
!192 = !DILocation(line: 276, column: 5, scope: !121)
!193 = !DILocation(line: 276, scope: !121)
!194 = !DILocation(line: 277, column: 5, scope: !121)
!195 = !DILocation(line: 277, scope: !121)
!196 = !DILocation(line: 282, column: 5, scope: !121)
!197 = !DILocation(line: 282, scope: !121)
!198 = !DILocation(line: 283, column: 5, scope: !121)
!199 = !DILocation(line: 283, scope: !121)
!200 = !DILocation(line: 284, column: 5, scope: !121)
!201 = !DILocation(line: 284, scope: !121)
!202 = !DILocation(line: 180, column: 35, scope: !121)
!203 = !DILocation(line: 184, column: 13, scope: !121)
!204 = !DILocation(line: 184, scope: !121)
!205 = !DILocation(line: 186, column: 27, scope: !121)
!206 = !DILocation(line: 188, column: 27, scope: !121)
!207 = !DILocation(line: 190, column: 13, scope: !121)
!208 = !DILocation(line: 190, scope: !121)
!209 = !DILocation(line: 191, column: 13, scope: !121)
!210 = !DILocation(line: 191, scope: !121)
!211 = !DILocation(line: 192, column: 13, scope: !121)
!212 = !DILocation(line: 192, scope: !121)
!213 = !DILocation(line: 193, column: 13, scope: !121)
!214 = !DILocation(line: 193, scope: !121)
!215 = !DILocation(line: 198, column: 13, scope: !121)
!216 = !DILocation(line: 198, scope: !121)
!217 = !DILocation(line: 200, column: 25, scope: !121)
!218 = !DILocation(line: 202, column: 25, scope: !121)
!219 = !DILocation(line: 204, column: 13, scope: !121)
!220 = !DILocation(line: 204, scope: !121)
!221 = !DILocation(line: 205, column: 13, scope: !121)
!222 = !DILocation(line: 205, scope: !121)
!223 = !DILocation(line: 206, column: 13, scope: !121)
!224 = !DILocation(line: 206, scope: !121)
!225 = !DILocation(line: 211, column: 13, scope: !121)
!226 = !DILocation(line: 211, scope: !121)
!227 = !DILocation(line: 213, column: 13, scope: !121)
!228 = !DILocation(line: 213, scope: !121)
!229 = !DILocation(line: 215, column: 25, scope: !121)
!230 = !DILocation(line: 217, column: 25, scope: !121)
!231 = !DILocation(line: 219, column: 13, scope: !121)
!232 = !DILocation(line: 219, scope: !121)
!233 = !DILocation(line: 224, column: 13, scope: !121)
!234 = !DILocation(line: 224, scope: !121)
!235 = !DILocation(line: 226, column: 13, scope: !121)
!236 = !DILocation(line: 226, scope: !121)
!237 = !DILocation(line: 228, column: 26, scope: !121)
!238 = !DILocation(line: 230, column: 26, scope: !121)
!239 = !DILocation(line: 233, column: 13, scope: !121)
!240 = !DILocation(line: 233, scope: !121)
!241 = !DILocation(line: 234, column: 13, scope: !121)
!242 = !DILocation(line: 234, scope: !121)
!243 = !DILocation(line: 235, column: 13, scope: !121)
!244 = !DILocation(line: 235, scope: !121)
!245 = !DILocation(line: 236, column: 13, scope: !121)
!246 = !DILocation(line: 236, scope: !121)
!247 = !DILocation(line: 237, column: 13, scope: !121)
!248 = !DILocation(line: 237, scope: !121)
!249 = !DILocation(line: 240, column: 13, scope: !121)
!250 = !DILocation(line: 240, scope: !121)
!251 = !DILocation(line: 241, column: 13, scope: !121)
!252 = !DILocation(line: 241, scope: !121)
!253 = !DILocation(line: 242, column: 13, scope: !121)
!254 = !DILocation(line: 242, scope: !121)
!255 = !DILocation(line: 245, column: 13, scope: !121)
!256 = !DILocation(line: 245, scope: !121)
!257 = !DILocation(line: 246, column: 13, scope: !121)
!258 = !DILocation(line: 246, scope: !121)
!259 = !DILocation(line: 247, column: 13, scope: !121)
!260 = !DILocation(line: 247, scope: !121)
!261 = !DILocation(line: 253, column: 17, scope: !121)
!262 = !DILocation(line: 255, column: 13, scope: !121)
!263 = !DILocation(line: 255, scope: !121)
!264 = !DILocation(line: 293, column: 9, scope: !121)
!265 = !DILocation(line: 295, column: 5, scope: !121)
!266 = !DILocation(line: 295, scope: !121)
!267 = !DILocation(line: 297, column: 5, scope: !121)
!268 = distinct !DISubprogram(name: "emit_test_loc", linkageName: "emit_test_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270, !271, !272, !273, !274, !275, !276, !277, !278}
!270 = !DILocalVariable(name: "file", scope: !268, file: !1, line: 306, type: !7)
!271 = !DILocalVariable(name: "line", scope: !268, file: !1, line: 307, type: !7)
!272 = !DILocalVariable(name: "loc_str", scope: !268, file: !1, line: 308, type: !7)
!273 = !DILocalVariable(name: "loc_ptr", scope: !268, file: !1, line: 309, type: !7)
!274 = !DILocalVariable(name: "loc_args", scope: !268, file: !1, line: 310, type: !7)
!275 = !DILocalVariable(name: "set_loc", scope: !268, file: !1, line: 312, type: !7)
!276 = !DILocalVariable(name: "ptypes", scope: !268, file: !1, line: 314, type: !7)
!277 = !DILocalVariable(name: "ft", scope: !268, file: !1, line: 316, type: !7)
!278 = !DILocalVariable(name: "fn_ty", scope: !268, file: !1, line: 319, type: !7)
!279 = !DILocation(line: 306, column: 5, scope: !268)
!280 = !DILocation(line: 306, scope: !268)
!281 = !DILocation(line: 307, column: 5, scope: !268)
!282 = !DILocation(line: 307, scope: !268)
!283 = !DILocation(line: 308, column: 5, scope: !268)
!284 = !DILocation(line: 308, scope: !268)
!285 = !DILocation(line: 309, column: 5, scope: !268)
!286 = !DILocation(line: 309, scope: !268)
!287 = !DILocation(line: 310, column: 5, scope: !268)
!288 = !DILocation(line: 310, scope: !268)
!289 = !DILocation(line: 312, column: 5, scope: !268)
!290 = !DILocation(line: 312, scope: !268)
!291 = !DILocation(line: 314, column: 9, scope: !268)
!292 = !DILocation(line: 314, scope: !268)
!293 = !DILocation(line: 316, column: 9, scope: !268)
!294 = !DILocation(line: 316, scope: !268)
!295 = !DILocation(line: 319, column: 9, scope: !268)
!296 = !DILocation(line: 319, scope: !268)
!297 = distinct !DISubprogram(name: "try_rewrite_test_assert", linkageName: "try_rewrite_test_assert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !298)
!298 = !{!299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372}
!299 = !DILocalVariable(name: "NOT_TEST_ASSERT", scope: !297, file: !1, line: 327, type: !7)
!300 = !DILocalVariable(name: "fn_name", scope: !297, file: !1, line: 332, type: !7)
!301 = !DILocalVariable(name: "args", scope: !297, file: !1, line: 333, type: !7)
!302 = !DILocalVariable(name: "arg_count", scope: !297, file: !1, line: 334, type: !7)
!303 = !DILocalVariable(name: "is_str", scope: !297, file: !1, line: 338, type: !7)
!304 = !DILocalVariable(name: "a", scope: !297, file: !1, line: 339, type: !7)
!305 = !DILocalVariable(name: "b", scope: !297, file: !1, line: 340, type: !7)
!306 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 341, type: !7)
!307 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 346, type: !7)
!308 = !DILocalVariable(name: "str_ptypes", scope: !297, file: !1, line: 348, type: !7)
!309 = !DILocalVariable(name: "str_fn_ty", scope: !297, file: !1, line: 351, type: !7)
!310 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 354, type: !7)
!311 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 357, type: !7)
!312 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 358, type: !7)
!313 = !DILocalVariable(name: "is_str", scope: !297, file: !1, line: 362, type: !7)
!314 = !DILocalVariable(name: "a", scope: !297, file: !1, line: 363, type: !7)
!315 = !DILocalVariable(name: "b", scope: !297, file: !1, line: 364, type: !7)
!316 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 365, type: !7)
!317 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 370, type: !7)
!318 = !DILocalVariable(name: "str_ptypes", scope: !297, file: !1, line: 372, type: !7)
!319 = !DILocalVariable(name: "str_fn_ty", scope: !297, file: !1, line: 375, type: !7)
!320 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 378, type: !7)
!321 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 381, type: !7)
!322 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 382, type: !7)
!323 = !DILocalVariable(name: "cond", scope: !297, file: !1, line: 386, type: !7)
!324 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 387, type: !7)
!325 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 390, type: !7)
!326 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 391, type: !7)
!327 = !DILocalVariable(name: "cond", scope: !297, file: !1, line: 395, type: !7)
!328 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 396, type: !7)
!329 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 399, type: !7)
!330 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 400, type: !7)
!331 = !DILocalVariable(name: "a", scope: !297, file: !1, line: 405, type: !7)
!332 = !DILocalVariable(name: "b", scope: !297, file: !1, line: 406, type: !7)
!333 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 407, type: !7)
!334 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 411, type: !7)
!335 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 412, type: !7)
!336 = !DILocalVariable(name: "cond", scope: !297, file: !1, line: 416, type: !7)
!337 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 417, type: !7)
!338 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 420, type: !7)
!339 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 421, type: !7)
!340 = !DILocalVariable(name: "a", scope: !297, file: !1, line: 426, type: !7)
!341 = !DILocalVariable(name: "b", scope: !297, file: !1, line: 427, type: !7)
!342 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 428, type: !7)
!343 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 432, type: !7)
!344 = !DILocalVariable(name: "ptypes", scope: !297, file: !1, line: 434, type: !7)
!345 = !DILocalVariable(name: "ft", scope: !297, file: !1, line: 437, type: !7)
!346 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 440, type: !7)
!347 = !DILocalVariable(name: "a", scope: !297, file: !1, line: 445, type: !7)
!348 = !DILocalVariable(name: "b", scope: !297, file: !1, line: 446, type: !7)
!349 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 447, type: !7)
!350 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 451, type: !7)
!351 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 452, type: !7)
!352 = !DILocalVariable(name: "a", scope: !297, file: !1, line: 456, type: !7)
!353 = !DILocalVariable(name: "b", scope: !297, file: !1, line: 457, type: !7)
!354 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 458, type: !7)
!355 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 462, type: !7)
!356 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 463, type: !7)
!357 = !DILocalVariable(name: "a", scope: !297, file: !1, line: 467, type: !7)
!358 = !DILocalVariable(name: "b", scope: !297, file: !1, line: 468, type: !7)
!359 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 469, type: !7)
!360 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 473, type: !7)
!361 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 474, type: !7)
!362 = !DILocalVariable(name: "a", scope: !297, file: !1, line: 478, type: !7)
!363 = !DILocalVariable(name: "b", scope: !297, file: !1, line: 479, type: !7)
!364 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 480, type: !7)
!365 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 484, type: !7)
!366 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 485, type: !7)
!367 = !DILocalVariable(name: "msg", scope: !297, file: !1, line: 490, type: !7)
!368 = !DILocalVariable(name: "avals", scope: !297, file: !1, line: 491, type: !7)
!369 = !DILocalVariable(name: "rt", scope: !297, file: !1, line: 494, type: !7)
!370 = !DILocalVariable(name: "ptypes", scope: !297, file: !1, line: 496, type: !7)
!371 = !DILocalVariable(name: "ft", scope: !297, file: !1, line: 498, type: !7)
!372 = !DILocalVariable(name: "fn_ty", scope: !297, file: !1, line: 501, type: !7)
!373 = !DILocation(line: 327, column: 5, scope: !297)
!374 = !DILocation(line: 327, scope: !297)
!375 = !DILocation(line: 506, column: 16, scope: !297)
!376 = !DILocation(line: 508, column: 5, scope: !297)
!377 = !DILocation(line: 332, column: 13, scope: !297)
!378 = !DILocation(line: 332, scope: !297)
!379 = !DILocation(line: 333, column: 13, scope: !297)
!380 = !DILocation(line: 333, scope: !297)
!381 = !DILocation(line: 334, column: 13, scope: !297)
!382 = !DILocation(line: 334, scope: !297)
!383 = !DILocation(line: 504, column: 13, scope: !297)
!384 = !DILocation(line: 338, column: 17, scope: !297)
!385 = !DILocation(line: 359, column: 17, scope: !297)
!386 = !DILocation(line: 338, scope: !297)
!387 = !DILocation(line: 339, column: 17, scope: !297)
!388 = !DILocation(line: 339, scope: !297)
!389 = !DILocation(line: 340, column: 17, scope: !297)
!390 = !DILocation(line: 340, scope: !297)
!391 = !DILocation(line: 341, column: 17, scope: !297)
!392 = !DILocation(line: 341, scope: !297)
!393 = !DILocation(line: 346, column: 21, scope: !297)
!394 = !DILocation(line: 346, scope: !297)
!395 = !DILocation(line: 355, column: 21, scope: !297)
!396 = !DILocation(line: 357, column: 17, scope: !297)
!397 = !DILocation(line: 357, scope: !297)
!398 = !DILocation(line: 358, column: 17, scope: !297)
!399 = !DILocation(line: 358, scope: !297)
!400 = !DILocation(line: 348, column: 25, scope: !297)
!401 = !DILocation(line: 348, scope: !297)
!402 = !DILocation(line: 351, column: 25, scope: !297)
!403 = !DILocation(line: 351, scope: !297)
!404 = !DILocation(line: 352, column: 25, scope: !297)
!405 = !DILocation(line: 354, column: 21, scope: !297)
!406 = !DILocation(line: 354, scope: !297)
!407 = !DILocation(line: 362, column: 17, scope: !297)
!408 = !DILocation(line: 383, column: 17, scope: !297)
!409 = !DILocation(line: 362, scope: !297)
!410 = !DILocation(line: 363, column: 17, scope: !297)
!411 = !DILocation(line: 363, scope: !297)
!412 = !DILocation(line: 364, column: 17, scope: !297)
!413 = !DILocation(line: 364, scope: !297)
!414 = !DILocation(line: 365, column: 17, scope: !297)
!415 = !DILocation(line: 365, scope: !297)
!416 = !DILocation(line: 370, column: 21, scope: !297)
!417 = !DILocation(line: 370, scope: !297)
!418 = !DILocation(line: 379, column: 21, scope: !297)
!419 = !DILocation(line: 381, column: 17, scope: !297)
!420 = !DILocation(line: 381, scope: !297)
!421 = !DILocation(line: 382, column: 17, scope: !297)
!422 = !DILocation(line: 382, scope: !297)
!423 = !DILocation(line: 372, column: 25, scope: !297)
!424 = !DILocation(line: 372, scope: !297)
!425 = !DILocation(line: 375, column: 25, scope: !297)
!426 = !DILocation(line: 375, scope: !297)
!427 = !DILocation(line: 376, column: 25, scope: !297)
!428 = !DILocation(line: 378, column: 21, scope: !297)
!429 = !DILocation(line: 378, scope: !297)
!430 = !DILocation(line: 386, column: 17, scope: !297)
!431 = !DILocation(line: 386, scope: !297)
!432 = !DILocation(line: 387, column: 17, scope: !297)
!433 = !DILocation(line: 387, scope: !297)
!434 = !DILocation(line: 390, column: 17, scope: !297)
!435 = !DILocation(line: 390, scope: !297)
!436 = !DILocation(line: 391, column: 17, scope: !297)
!437 = !DILocation(line: 391, scope: !297)
!438 = !DILocation(line: 392, column: 17, scope: !297)
!439 = !DILocation(line: 395, column: 17, scope: !297)
!440 = !DILocation(line: 395, scope: !297)
!441 = !DILocation(line: 396, column: 17, scope: !297)
!442 = !DILocation(line: 396, scope: !297)
!443 = !DILocation(line: 399, column: 17, scope: !297)
!444 = !DILocation(line: 399, scope: !297)
!445 = !DILocation(line: 400, column: 17, scope: !297)
!446 = !DILocation(line: 400, scope: !297)
!447 = !DILocation(line: 401, column: 17, scope: !297)
!448 = !DILocation(line: 405, column: 17, scope: !297)
!449 = !DILocation(line: 405, scope: !297)
!450 = !DILocation(line: 406, column: 17, scope: !297)
!451 = !DILocation(line: 406, scope: !297)
!452 = !DILocation(line: 407, column: 17, scope: !297)
!453 = !DILocation(line: 407, scope: !297)
!454 = !DILocation(line: 411, column: 17, scope: !297)
!455 = !DILocation(line: 411, scope: !297)
!456 = !DILocation(line: 412, column: 17, scope: !297)
!457 = !DILocation(line: 412, scope: !297)
!458 = !DILocation(line: 413, column: 17, scope: !297)
!459 = !DILocation(line: 416, column: 17, scope: !297)
!460 = !DILocation(line: 416, scope: !297)
!461 = !DILocation(line: 417, column: 17, scope: !297)
!462 = !DILocation(line: 417, scope: !297)
!463 = !DILocation(line: 420, column: 17, scope: !297)
!464 = !DILocation(line: 420, scope: !297)
!465 = !DILocation(line: 421, column: 17, scope: !297)
!466 = !DILocation(line: 421, scope: !297)
!467 = !DILocation(line: 422, column: 17, scope: !297)
!468 = !DILocation(line: 426, column: 17, scope: !297)
!469 = !DILocation(line: 426, scope: !297)
!470 = !DILocation(line: 427, column: 17, scope: !297)
!471 = !DILocation(line: 427, scope: !297)
!472 = !DILocation(line: 428, column: 17, scope: !297)
!473 = !DILocation(line: 428, scope: !297)
!474 = !DILocation(line: 432, column: 17, scope: !297)
!475 = !DILocation(line: 432, scope: !297)
!476 = !DILocation(line: 441, column: 17, scope: !297)
!477 = !DILocation(line: 434, column: 21, scope: !297)
!478 = !DILocation(line: 434, scope: !297)
!479 = !DILocation(line: 437, column: 21, scope: !297)
!480 = !DILocation(line: 437, scope: !297)
!481 = !DILocation(line: 438, column: 21, scope: !297)
!482 = !DILocation(line: 440, column: 17, scope: !297)
!483 = !DILocation(line: 440, scope: !297)
!484 = !DILocation(line: 445, column: 17, scope: !297)
!485 = !DILocation(line: 445, scope: !297)
!486 = !DILocation(line: 446, column: 17, scope: !297)
!487 = !DILocation(line: 446, scope: !297)
!488 = !DILocation(line: 447, column: 17, scope: !297)
!489 = !DILocation(line: 447, scope: !297)
!490 = !DILocation(line: 451, column: 17, scope: !297)
!491 = !DILocation(line: 451, scope: !297)
!492 = !DILocation(line: 452, column: 17, scope: !297)
!493 = !DILocation(line: 452, scope: !297)
!494 = !DILocation(line: 453, column: 17, scope: !297)
!495 = !DILocation(line: 456, column: 17, scope: !297)
!496 = !DILocation(line: 456, scope: !297)
!497 = !DILocation(line: 457, column: 17, scope: !297)
!498 = !DILocation(line: 457, scope: !297)
!499 = !DILocation(line: 458, column: 17, scope: !297)
!500 = !DILocation(line: 458, scope: !297)
!501 = !DILocation(line: 462, column: 17, scope: !297)
!502 = !DILocation(line: 462, scope: !297)
!503 = !DILocation(line: 463, column: 17, scope: !297)
!504 = !DILocation(line: 463, scope: !297)
!505 = !DILocation(line: 464, column: 17, scope: !297)
!506 = !DILocation(line: 467, column: 17, scope: !297)
!507 = !DILocation(line: 467, scope: !297)
!508 = !DILocation(line: 468, column: 17, scope: !297)
!509 = !DILocation(line: 468, scope: !297)
!510 = !DILocation(line: 469, column: 17, scope: !297)
!511 = !DILocation(line: 469, scope: !297)
!512 = !DILocation(line: 473, column: 17, scope: !297)
!513 = !DILocation(line: 473, scope: !297)
!514 = !DILocation(line: 474, column: 17, scope: !297)
!515 = !DILocation(line: 474, scope: !297)
!516 = !DILocation(line: 475, column: 17, scope: !297)
!517 = !DILocation(line: 478, column: 17, scope: !297)
!518 = !DILocation(line: 478, scope: !297)
!519 = !DILocation(line: 479, column: 17, scope: !297)
!520 = !DILocation(line: 479, scope: !297)
!521 = !DILocation(line: 480, column: 17, scope: !297)
!522 = !DILocation(line: 480, scope: !297)
!523 = !DILocation(line: 484, column: 17, scope: !297)
!524 = !DILocation(line: 484, scope: !297)
!525 = !DILocation(line: 485, column: 17, scope: !297)
!526 = !DILocation(line: 485, scope: !297)
!527 = !DILocation(line: 486, column: 17, scope: !297)
!528 = !DILocation(line: 490, column: 17, scope: !297)
!529 = !DILocation(line: 490, scope: !297)
!530 = !DILocation(line: 491, column: 17, scope: !297)
!531 = !DILocation(line: 491, scope: !297)
!532 = !DILocation(line: 494, column: 17, scope: !297)
!533 = !DILocation(line: 494, scope: !297)
!534 = !DILocation(line: 502, column: 17, scope: !297)
!535 = !DILocation(line: 496, column: 21, scope: !297)
!536 = !DILocation(line: 496, scope: !297)
!537 = !DILocation(line: 498, column: 21, scope: !297)
!538 = !DILocation(line: 498, scope: !297)
!539 = !DILocation(line: 499, column: 21, scope: !297)
!540 = !DILocation(line: 501, column: 17, scope: !297)
!541 = !DILocation(line: 501, scope: !297)
