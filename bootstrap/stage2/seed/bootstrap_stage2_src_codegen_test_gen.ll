; ModuleID = 'bootstrap/stage2/src/codegen/test_gen.vl'
source_filename = "bootstrap/stage2/src/codegen/test_gen.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@ICMP_EQ = constant i64 32
@ICMP_NE = constant i64 33
@.vstr = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"__vela_test_\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.3 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"vela: no test blocks found\00" }>
@.vstr.4 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_user_main\00" }>
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"entry\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"puts\00" }>
@.vstr.7 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"__vela_test_reset\00" }>
@.vstr.8 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_test_set_name\00" }>
@.vstr.9 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_test_did_fail\00" }>
@.vstr.10 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"__vela_test_record_pass\00" }>
@.vstr.11 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"__vela_test_record_fail\00" }>
@.vstr.12 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_test_get_pass_count\00" }>
@.vstr.13 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_test_get_fail_count\00" }>
@.vstr.14 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_i64_to_string\00" }>
@.vstr.15 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_string_concat\00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"running \00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" tests\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hdr\00" }>
@.vstr.19 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.20 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fail_count\00" }>
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"tname\00" }>
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"test \00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" ...\00" }>
@.vstr.26 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"tlabel\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"is_fail\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"tfail\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"tpass\00" }>
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"tcont\00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"  FAILED: \00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fmsg\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"cf\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"nf\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"  ok: \00" }>
@.vstr.42 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"pmsg\00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"pc\00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fc\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ps\00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fs\00" }>
@.vstr.50 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"passed: \00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s1\00" }>
@.vstr.52 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", failed: \00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s2\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s3\00" }>
@.vstr.55 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"__vela_raw_cstr\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sc\00" }>
@.vstr.57 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ff\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"hf\00" }>
@.vstr.60 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ret_fail\00" }>
@.vstr.61 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ret_pass\00" }>
@.vstr.62 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"__vela_test_reset\00" }>
@.vstr.63 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_test_set_name\00" }>
@.vstr.64 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_test_did_fail\00" }>
@.vstr.65 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"__vela_test_record_pass\00" }>
@.vstr.66 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"__vela_test_record_fail\00" }>
@.vstr.67 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_test_get_pass_count\00" }>
@.vstr.68 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"__vela_test_get_fail_count\00" }>
@.vstr.69 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_eq\00" }>
@.vstr.70 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_eq_str\00" }>
@.vstr.71 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_ne\00" }>
@.vstr.72 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_ne_str\00" }>
@.vstr.73 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_assert\00" }>
@.vstr.74 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_expect\00" }>
@.vstr.75 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"__vela_test_assert_contains\00" }>
@.vstr.76 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_gt\00" }>
@.vstr.77 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_lt\00" }>
@.vstr.78 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_ge\00" }>
@.vstr.79 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_le\00" }>
@.vstr.80 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_test_fail\00" }>
@.vstr.81 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__vela_test_set_loc\00" }>
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.83 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.84 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.85 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.86 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.87 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.88 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.89 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.90 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.92 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.93 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.94 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.95 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

declare void @eprintln(ptr)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare void @LLVMSetLinkage(i64, i64)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMBuildGlobalStringPtr(i64, ptr, ptr)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, ptr)

declare i64 @LLVMBuildAlloca(i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @vela_make_lps_global(i64, i64, i64, ptr, i64)

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_block(ptr, ptr)

declare void @codegen_decl(ptr, ptr)

declare void @emit_isolated_module_registration(ptr)

define void @codegen_test_decl(ptr %0, ptr %1, i64 %2) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %td = alloca ptr, align 8
  store ptr %1, ptr %td, align 8
  %index = alloca i64, align 8
  store i64 %2, ptr %index, align 8
  %index1 = load i64, ptr %index, align 8, !dbg !16
  %call = call ptr @i64_to_string(i64 %index1), !dbg !16
  %r.nat = ptrtoint ptr %call to i64, !dbg !16
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !16
  %call2 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !16
  %r.nat3 = ptrtoint ptr %call2 to i64, !dbg !16
  %fn_name = alloca i64, align 8, !dbg !16
  store i64 %r.nat3, ptr %fn_name, align 8, !dbg !16
    #dbg_declare(ptr %fn_name, !6, !DIExpression(), !17)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !18
  %a.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !18
  %call6 = call i64 @codegen_target_ty_size(ptr %a.ptr5), !dbg !18
  %call7 = call i64 @LLVMFunctionType(i64 %call6, i64 0, i64 0, i64 0), !dbg !18
  %fn_ty = alloca i64, align 8, !dbg !18
  store i64 %call7, ptr %fn_ty, align 8, !dbg !18
    #dbg_declare(ptr %fn_ty, !8, !DIExpression(), !19)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !20
  %xm.ptr = inttoptr i64 %ctx8 to ptr, !dbg !20
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !20
  %a.ptr9 = inttoptr i64 %r.nat3 to ptr, !dbg !20
  %call10 = call i64 @LLVMAddFunction(i64 %fget, ptr %a.ptr9, i64 %call7), !dbg !20
  %fn_val = alloca i64, align 8, !dbg !20
  store i64 %call10, ptr %fn_val, align 8, !dbg !20
    #dbg_declare(ptr %fn_val, !9, !DIExpression(), !21)
  call void @LLVMSetLinkage(i64 %call10, i64 0), !dbg !20
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !22
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !22
  %fget13 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr12), !dbg !22
  %prev_fn = alloca i64, align 8, !dbg !22
  store i64 %fget13, ptr %prev_fn, align 8, !dbg !22
    #dbg_declare(ptr %prev_fn, !10, !DIExpression(), !23)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !24
  %fset = call i64 @CodegenCtx.__field_set_current_fn(i64 %ctx14, i64 %call10), !dbg !24
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !25
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !25
  %fget17 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr16), !dbg !25
  %call18 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget17, i64 %call10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !25
  %entry19 = alloca i64, align 8, !dbg !25
  store i64 %call18, ptr %entry19, align 8, !dbg !25
    #dbg_declare(ptr %entry19, !11, !DIExpression(), !26)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !25
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !25
  %fget22 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr21), !dbg !25
  %call23 = call i64 @LLVMPositionBuilderAtEnd(i64 %fget22, i64 %call18), !dbg !25
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !25
  %call25 = call i64 @CodegenCtx.push_scope(i64 %ctx24), !dbg !25
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !25
  %call27 = call i64 @CodegenCtx.clear_defers(i64 %ctx26), !dbg !25
  %td28 = load i64, ptr %td, align 8, !dbg !27
  %xm.ptr29 = inttoptr i64 %td28 to ptr, !dbg !27
  %fget30 = call i64 @TestDecl.__field_get_body(ptr %xm.ptr29), !dbg !27
  %body = alloca i64, align 8, !dbg !27
  store i64 %fget30, ptr %body, align 8, !dbg !27
    #dbg_declare(ptr %body, !12, !DIExpression(), !28)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !27
  %a.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !27
  %a.ptr33 = inttoptr i64 %fget30 to ptr, !dbg !27
  %call34 = call i64 @codegen_block(ptr %a.ptr32, ptr %a.ptr33), !dbg !27
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !29
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !29
  %fget37 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr36), !dbg !29
  %call38 = call i64 @LLVMGetInsertBlock(i64 %fget37), !dbg !29
  %bb = alloca i64, align 8, !dbg !29
  store i64 %call38, ptr %bb, align 8, !dbg !29
    #dbg_declare(ptr %bb, !13, !DIExpression(), !30)
  %ne = icmp ne i64 %call38, 0, !dbg !29
  %ne.i64 = zext i1 %ne to i64, !dbg !29
  %cond = trunc i64 %ne.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  %call39 = call i64 @LLVMGetBasicBlockTerminator(i64 %call38), !dbg !31
  %term = alloca i64, align 8, !dbg !31
  store i64 %call39, ptr %term, align 8, !dbg !31
    #dbg_declare(ptr %term, !14, !DIExpression(), !32)
  %eq = icmp eq i64 %call39, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond40 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond40, label %then41, label %else42, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else, %merge43
  %ifval52 = phi i64 [ %ifval, %merge43 ], [ 0, %else ], !dbg !33
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !33
  %call54 = call i64 @CodegenCtx.pop_scope(i64 %ctx53), !dbg !33
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !34
  %fset56 = call i64 @CodegenCtx.__field_set_current_fn(i64 %ctx55, i64 %fget13), !dbg !34
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !34
  %xm.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !34
  %fget59 = call i64 @CodegenCtx.__field_get_test_names(ptr %xm.ptr58), !dbg !34
  %td60 = load i64, ptr %td, align 8, !dbg !34
  %xm.ptr61 = inttoptr i64 %td60 to ptr, !dbg !34
  %fget62 = call i64 @TestDecl.__field_get_description(ptr %xm.ptr61), !dbg !34
  %call63 = call i64 @List.push(i64 %fget59, i64 %fget62), !dbg !34
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !34
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !34
  %fget66 = call i64 @CodegenCtx.__field_get_test_fn_names(ptr %xm.ptr65), !dbg !34
  %call67 = call i64 @List.push(i64 %fget66, i64 %r.nat3), !dbg !34
  ret void, !dbg !34

then41:                                           ; preds = %then
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !33
  %a.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !33
  %call46 = call i64 @codegen_target_ty_size(ptr %a.ptr45), !dbg !33
  %call47 = call i64 @LLVMConstInt(i64 %call46, i64 0, i64 0), !dbg !33
  %zero = alloca i64, align 8, !dbg !33
  store i64 %call47, ptr %zero, align 8, !dbg !33
    #dbg_declare(ptr %zero, !15, !DIExpression(), !35)
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !33
  %xm.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !33
  %fget50 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr49), !dbg !33
  %call51 = call i64 @LLVMBuildRet(i64 %fget50, i64 %call47), !dbg !33
  br label %merge43, !dbg !33

else42:                                           ; preds = %then
  br label %merge43, !dbg !33

merge43:                                          ; preds = %else42, %then41
  %ifval = phi i64 [ %call51, %then41 ], [ 0, %else42 ], !dbg !33
  br label %merge, !dbg !33
}

define internal ptr @i64_to_string(i64 %0) !dbg !36 {
entry:
  %n = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %n, align 8, !dbg !44
  %n1 = load i64, ptr %n, align 8, !dbg !44
  %eq = icmp eq i64 %n1, 0, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !49
  %eq3 = icmp eq i64 %n2, 1, !dbg !49
  %eq.i644 = zext i1 %eq3 to i64, !dbg !49
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !49
  br i1 %cond5, label %then6, label %else7, !dbg !49

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !50

else7:                                            ; preds = %merge
  br label %merge8, !dbg !50

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !50
  %eq10 = icmp eq i64 %n9, 2, !dbg !50
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !50
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !50
  br i1 %cond12, label %then13, label %else14, !dbg !50

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), !dbg !51

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !51

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !51
  %eq17 = icmp eq i64 %n16, 3, !dbg !51
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !51
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !51
  br i1 %cond19, label %then20, label %else21, !dbg !51

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !52

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !52

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !52
  %eq24 = icmp eq i64 %n23, 4, !dbg !52
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !52
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !52
  br i1 %cond26, label %then27, label %else28, !dbg !52

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), !dbg !53

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !53

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !53
  %eq31 = icmp eq i64 %n30, 5, !dbg !53
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !53
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !53
  br i1 %cond33, label %then34, label %else35, !dbg !53

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !54

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !54

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !54
  %eq38 = icmp eq i64 %n37, 6, !dbg !54
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !54
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !54
  br i1 %cond40, label %then41, label %else42, !dbg !54

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), !dbg !55

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !55

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !55
  %eq45 = icmp eq i64 %n44, 7, !dbg !55
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !55
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !55
  br i1 %cond47, label %then48, label %else49, !dbg !55

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), !dbg !56

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !56

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !56
  %eq52 = icmp eq i64 %n51, 8, !dbg !56
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !56
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !56
  br i1 %cond54, label %then55, label %else56, !dbg !56

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !57

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !57

merge57:                                          ; preds = %else56
  %n58 = load i64, ptr %n, align 8, !dbg !57
  %eq59 = icmp eq i64 %n58, 9, !dbg !57
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !57
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !57
  br i1 %cond61, label %then62, label %else63, !dbg !57

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), !dbg !58

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !58

merge64:                                          ; preds = %else63
  %n65 = load i64, ptr %n, align 8, !dbg !58
  %lt = icmp slt i64 %n65, 100, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond66 = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond66, label %then67, label %else68, !dbg !58

then67:                                           ; preds = %merge64
  %n70 = load i64, ptr %n, align 8, !dbg !59
  %div = sdiv i64 %n70, 10, !dbg !59
  %tens = alloca i64, align 8, !dbg !59
  store i64 %div, ptr %tens, align 8, !dbg !59
    #dbg_declare(ptr %tens, !38, !DIExpression(), !60)
  %n71 = load i64, ptr %n, align 8, !dbg !61
  %rem = srem i64 %n71, 10, !dbg !61
  %ones = alloca i64, align 8, !dbg !61
  store i64 %rem, ptr %ones, align 8, !dbg !61
    #dbg_declare(ptr %ones, !39, !DIExpression(), !62)
  %call = call ptr @i64_to_string(i64 %div), !dbg !63
  %r.nat = ptrtoint ptr %call to i64, !dbg !63
  %call72 = call ptr @i64_to_string(i64 %rem), !dbg !63
  %r.nat73 = ptrtoint ptr %call72 to i64, !dbg !63
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !63
  %a.ptr74 = inttoptr i64 %r.nat73 to ptr, !dbg !63
  %call75 = call ptr @vela_str_concat3(ptr %a.ptr, ptr %a.ptr74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !63
  %r.nat76 = ptrtoint ptr %call75 to i64, !dbg !63
  %ret.ptr = inttoptr i64 %r.nat76 to ptr, !dbg !63
  ret ptr %ret.ptr, !dbg !63

else68:                                           ; preds = %merge64
  br label %merge69, !dbg !63

merge69:                                          ; preds = %else68
  %n77 = load i64, ptr %n, align 8, !dbg !63
  %lt78 = icmp slt i64 %n77, 1000, !dbg !63
  %lt.i6479 = zext i1 %lt78 to i64, !dbg !63
  %cond80 = trunc i64 %lt.i6479 to i1, !dbg !63
  br i1 %cond80, label %then81, label %else82, !dbg !63

then81:                                           ; preds = %merge69
  %n84 = load i64, ptr %n, align 8, !dbg !64
  %div85 = sdiv i64 %n84, 100, !dbg !64
  %hundreds = alloca i64, align 8, !dbg !64
  store i64 %div85, ptr %hundreds, align 8, !dbg !64
    #dbg_declare(ptr %hundreds, !40, !DIExpression(), !65)
  %n86 = load i64, ptr %n, align 8, !dbg !66
  %rem87 = srem i64 %n86, 100, !dbg !66
  %rest = alloca i64, align 8, !dbg !66
  store i64 %rem87, ptr %rest, align 8, !dbg !66
    #dbg_declare(ptr %rest, !41, !DIExpression(), !67)
  %call88 = call ptr @i64_to_string(i64 %div85), !dbg !68
  %r.nat89 = ptrtoint ptr %call88 to i64, !dbg !68
  %call90 = call ptr @i64_to_string(i64 %rem87), !dbg !68
  %r.nat91 = ptrtoint ptr %call90 to i64, !dbg !68
  %a.ptr92 = inttoptr i64 %r.nat89 to ptr, !dbg !68
  %a.ptr93 = inttoptr i64 %r.nat91 to ptr, !dbg !68
  %call94 = call ptr @vela_str_concat3(ptr %a.ptr92, ptr %a.ptr93, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %r.nat95 = ptrtoint ptr %call94 to i64, !dbg !68
  %ret.ptr96 = inttoptr i64 %r.nat95 to ptr, !dbg !68
  ret ptr %ret.ptr96, !dbg !68

else82:                                           ; preds = %merge69
  br label %merge83, !dbg !68

merge83:                                          ; preds = %else82
  %n97 = load i64, ptr %n, align 8, !dbg !69
  %div98 = sdiv i64 %n97, 1000, !dbg !69
  %thousands = alloca i64, align 8, !dbg !69
  store i64 %div98, ptr %thousands, align 8, !dbg !69
    #dbg_declare(ptr %thousands, !42, !DIExpression(), !70)
  %n99 = load i64, ptr %n, align 8, !dbg !71
  %rem100 = srem i64 %n99, 1000, !dbg !71
  %rest101 = alloca i64, align 8, !dbg !71
  store i64 %rem100, ptr %rest101, align 8, !dbg !71
    #dbg_declare(ptr %rest101, !43, !DIExpression(), !72)
  %call102 = call ptr @i64_to_string(i64 %div98), !dbg !73
  %r.nat103 = ptrtoint ptr %call102 to i64, !dbg !73
  %call104 = call ptr @i64_to_string(i64 %rem100), !dbg !73
  %r.nat105 = ptrtoint ptr %call104 to i64, !dbg !73
  %a.ptr106 = inttoptr i64 %r.nat103 to ptr, !dbg !73
  %a.ptr107 = inttoptr i64 %r.nat105 to ptr, !dbg !73
  %call108 = call ptr @vela_str_concat3(ptr %a.ptr106, ptr %a.ptr107, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !73
  %r.nat109 = ptrtoint ptr %call108 to i64, !dbg !73
  %ret.ptr110 = inttoptr i64 %r.nat109 to ptr, !dbg !73
  ret ptr %ret.ptr110, !dbg !73
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @CodegenCtx.__field_set_current_fn(i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.push_scope(i64)

declare i64 @CodegenCtx.clear_defers(i64)

declare i64 @TestDecl.__field_get_body(i64)

declare i64 @CodegenCtx.pop_scope(i64)

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_test_names(i64)

declare i64 @TestDecl.__field_get_description(i64)

declare i64 @CodegenCtx.__field_get_test_fn_names(i64)

define void @codegen_test_harness(ptr %0) !dbg !74 {
entry:
  %ctx = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %ctx, align 8, !dbg !34
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !159
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !159
  %fget = call i64 @CodegenCtx.__field_get_test_names(ptr %xm.ptr), !dbg !159
  %call = call i64 @List.len(i64 %fget), !dbg !159
  %test_count = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %test_count, align 8, !dbg !159
    #dbg_declare(ptr %test_count, !76, !DIExpression(), !160)
  %eq = icmp eq i64 %call, 0, !dbg !159
  %eq.i64 = zext i1 %eq to i64, !dbg !159
  %cond = trunc i64 %eq.i64 to i1, !dbg !159
  br i1 %cond, label %then, label %else, !dbg !159

then:                                             ; preds = %entry
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !159
  ret void, !dbg !161

else:                                             ; preds = %entry
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %emit_count = alloca i64, align 8, !dbg !162
  store i64 0, ptr %emit_count, align 8, !dbg !162
    #dbg_declare(ptr %emit_count, !77, !DIExpression(), !163)
  %ci = alloca i64, align 8, !dbg !164
  store i64 0, ptr %ci, align 8, !dbg !164
  br label %for.cond, !dbg !164

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ci, align 8, !dbg !164
  %cmp = icmp slt i64 %i, %call, !dbg !164
  br i1 %cmp, label %for.body, label %for.end, !dbg !164

for.body:                                         ; preds = %for.cond
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !164
  %xm.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !164
  %fget4 = call i64 @CodegenCtx.__field_get_test_filter(ptr %xm.ptr3), !dbg !164
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !164
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !164
  %fget7 = call i64 @CodegenCtx.__field_get_test_names(ptr %xm.ptr6), !dbg !164
  %ci8 = load i64, ptr %ci, align 8, !dbg !164
  %idx = call i64 @List.__index(i64 %fget7, i64 %ci8), !dbg !164
  %a.ptr = inttoptr i64 %fget4 to ptr, !dbg !164
  %a.ptr9 = inttoptr i64 %idx to ptr, !dbg !164
  %call10 = call i1 @test_should_emit(ptr %a.ptr, ptr %a.ptr9), !dbg !164
  %p.nat = zext i1 %call10 to i64, !dbg !164
  %cond11 = trunc i64 %p.nat to i1, !dbg !164
  br i1 %cond11, label %then12, label %else13, !dbg !164

for.inc:                                          ; preds = %merge14
  %i.cur = load i64, ptr %ci, align 8, !dbg !165
  %i.next = add i64 %i.cur, 1, !dbg !165
  store i64 %i.next, ptr %ci, align 8, !dbg !165
  br label %for.cond, !dbg !165

for.end:                                          ; preds = %for.cond
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !165
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !165
  call void @declare_test_runtime(ptr %a.ptr17), !dbg !165
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !166
  %a.ptr19 = inttoptr i64 %ctx18 to ptr, !dbg !166
  %call20 = call i64 @codegen_target_ty_size(ptr %a.ptr19), !dbg !166
  %call21 = call i64 @LLVMFunctionType(i64 %call20, i64 0, i64 0, i64 0), !dbg !166
  %fn_ty = alloca i64, align 8, !dbg !166
  store i64 %call21, ptr %fn_ty, align 8, !dbg !166
    #dbg_declare(ptr %fn_ty, !78, !DIExpression(), !167)
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !168
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !168
  %fget24 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr23), !dbg !168
  %call25 = call i64 @LLVMAddFunction(i64 %fget24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), i64 %call21), !dbg !168
  %fn_val = alloca i64, align 8, !dbg !168
  store i64 %call25, ptr %fn_val, align 8, !dbg !168
    #dbg_declare(ptr %fn_val, !79, !DIExpression(), !169)
  call void @LLVMSetLinkage(i64 %call25, i64 0), !dbg !168
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !170
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !170
  %fget28 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr27), !dbg !170
  %prev_fn = alloca i64, align 8, !dbg !170
  store i64 %fget28, ptr %prev_fn, align 8, !dbg !170
    #dbg_declare(ptr %prev_fn, !80, !DIExpression(), !171)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !172
  %fset = call i64 @CodegenCtx.__field_set_current_fn(i64 %ctx29, i64 %call25), !dbg !172
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !173
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !173
  %fget32 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr31), !dbg !173
  %call33 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget32, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !173
  %entry34 = alloca i64, align 8, !dbg !173
  store i64 %call33, ptr %entry34, align 8, !dbg !173
    #dbg_declare(ptr %entry34, !81, !DIExpression(), !174)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !173
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !173
  %fget37 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr36), !dbg !173
  %call38 = call i64 @LLVMPositionBuilderAtEnd(i64 %fget37, i64 %call33), !dbg !173
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !173
  %a.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !173
  call void @emit_isolated_module_registration(ptr %a.ptr40), !dbg !173
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !175
  %a.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !175
  %call43 = call i64 @get_or_declare_test_fn(ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !175
  %puts_fn = alloca i64, align 8, !dbg !175
  store i64 %call43, ptr %puts_fn, align 8, !dbg !175
    #dbg_declare(ptr %puts_fn, !82, !DIExpression(), !176)
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !177
  %a.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !177
  %call46 = call i64 @codegen_target_ty_size(ptr %a.ptr45), !dbg !177
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !177
  %a.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !177
  %call49 = call i64 @codegen_target_ty_size(ptr %a.ptr48), !dbg !177
  %call50 = call i64 @vela_make_fn_type_i64(i64 %call46, i64 %call49, i64 1, i64 0), !dbg !177
  %puts_ty = alloca i64, align 8, !dbg !177
  store i64 %call50, ptr %puts_ty, align 8, !dbg !177
    #dbg_declare(ptr %puts_ty, !83, !DIExpression(), !178)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !179
  %a.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !179
  %call53 = call i64 @get_or_declare_test_fn(ptr %a.ptr52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !179
  %reset_fn = alloca i64, align 8, !dbg !179
  store i64 %call53, ptr %reset_fn, align 8, !dbg !179
    #dbg_declare(ptr %reset_fn, !84, !DIExpression(), !180)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !181
  %a.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !181
  %call56 = call i64 @codegen_target_ty_size(ptr %a.ptr55), !dbg !181
  %call57 = call i64 @LLVMFunctionType(i64 %call56, i64 0, i64 0, i64 0), !dbg !181
  %reset_ty = alloca i64, align 8, !dbg !181
  store i64 %call57, ptr %reset_ty, align 8, !dbg !181
    #dbg_declare(ptr %reset_ty, !85, !DIExpression(), !182)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !183
  %a.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !183
  %call60 = call i64 @get_or_declare_test_fn(ptr %a.ptr59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !183
  %set_name_fn = alloca i64, align 8, !dbg !183
  store i64 %call60, ptr %set_name_fn, align 8, !dbg !183
    #dbg_declare(ptr %set_name_fn, !86, !DIExpression(), !184)
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !185
  %a.ptr62 = inttoptr i64 %ctx61 to ptr, !dbg !185
  %call63 = call i64 @codegen_target_ty_size(ptr %a.ptr62), !dbg !185
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !185
  %a.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !185
  %call66 = call i64 @codegen_target_ty_size(ptr %a.ptr65), !dbg !185
  %call67 = call i64 @vela_make_fn_type_i64(i64 %call63, i64 %call66, i64 1, i64 0), !dbg !185
  %set_name_ty = alloca i64, align 8, !dbg !185
  store i64 %call67, ptr %set_name_ty, align 8, !dbg !185
    #dbg_declare(ptr %set_name_ty, !87, !DIExpression(), !186)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !187
  %a.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !187
  %call70 = call i64 @get_or_declare_test_fn(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !187
  %did_fail_fn = alloca i64, align 8, !dbg !187
  store i64 %call70, ptr %did_fail_fn, align 8, !dbg !187
    #dbg_declare(ptr %did_fail_fn, !88, !DIExpression(), !188)
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !189
  %a.ptr72 = inttoptr i64 %ctx71 to ptr, !dbg !189
  %call73 = call i64 @codegen_target_ty_size(ptr %a.ptr72), !dbg !189
  %call74 = call i64 @LLVMFunctionType(i64 %call73, i64 0, i64 0, i64 0), !dbg !189
  %did_fail_ty = alloca i64, align 8, !dbg !189
  store i64 %call74, ptr %did_fail_ty, align 8, !dbg !189
    #dbg_declare(ptr %did_fail_ty, !89, !DIExpression(), !190)
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !191
  %a.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !191
  %call77 = call i64 @get_or_declare_test_fn(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !191
  %record_pass_fn = alloca i64, align 8, !dbg !191
  store i64 %call77, ptr %record_pass_fn, align 8, !dbg !191
    #dbg_declare(ptr %record_pass_fn, !90, !DIExpression(), !192)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !193
  %a.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !193
  %call80 = call i64 @get_or_declare_test_fn(ptr %a.ptr79, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !193
  %record_fail_fn = alloca i64, align 8, !dbg !193
  store i64 %call80, ptr %record_fail_fn, align 8, !dbg !193
    #dbg_declare(ptr %record_fail_fn, !91, !DIExpression(), !194)
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !195
  %a.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !195
  %call83 = call i64 @codegen_target_ty_size(ptr %a.ptr82), !dbg !195
  %call84 = call i64 @LLVMFunctionType(i64 %call83, i64 0, i64 0, i64 0), !dbg !195
  %record_ty = alloca i64, align 8, !dbg !195
  store i64 %call84, ptr %record_ty, align 8, !dbg !195
    #dbg_declare(ptr %record_ty, !92, !DIExpression(), !196)
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !197
  %a.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !197
  %call87 = call i64 @get_or_declare_test_fn(ptr %a.ptr86, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !197
  %get_pass_fn = alloca i64, align 8, !dbg !197
  store i64 %call87, ptr %get_pass_fn, align 8, !dbg !197
    #dbg_declare(ptr %get_pass_fn, !93, !DIExpression(), !198)
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !199
  %a.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !199
  %call90 = call i64 @get_or_declare_test_fn(ptr %a.ptr89, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !199
  %get_fail_fn = alloca i64, align 8, !dbg !199
  store i64 %call90, ptr %get_fail_fn, align 8, !dbg !199
    #dbg_declare(ptr %get_fail_fn, !94, !DIExpression(), !200)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !201
  %a.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !201
  %call93 = call i64 @codegen_target_ty_size(ptr %a.ptr92), !dbg !201
  %call94 = call i64 @LLVMFunctionType(i64 %call93, i64 0, i64 0, i64 0), !dbg !201
  %get_count_ty = alloca i64, align 8, !dbg !201
  store i64 %call94, ptr %get_count_ty, align 8, !dbg !201
    #dbg_declare(ptr %get_count_ty, !95, !DIExpression(), !202)
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !203
  %a.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !203
  %call97 = call i64 @get_or_declare_test_fn(ptr %a.ptr96, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !203
  %i64_to_str_fn = alloca i64, align 8, !dbg !203
  store i64 %call97, ptr %i64_to_str_fn, align 8, !dbg !203
    #dbg_declare(ptr %i64_to_str_fn, !96, !DIExpression(), !204)
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !205
  %a.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !205
  %call100 = call i64 @codegen_target_ty_size(ptr %a.ptr99), !dbg !205
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !205
  %a.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !205
  %call103 = call i64 @codegen_target_ty_size(ptr %a.ptr102), !dbg !205
  %call104 = call i64 @vela_make_fn_type_i64(i64 %call100, i64 %call103, i64 1, i64 0), !dbg !205
  %i64_to_str_ty = alloca i64, align 8, !dbg !205
  store i64 %call104, ptr %i64_to_str_ty, align 8, !dbg !205
    #dbg_declare(ptr %i64_to_str_ty, !97, !DIExpression(), !206)
  %ctx105 = load i64, ptr %ctx, align 8, !dbg !207
  %a.ptr106 = inttoptr i64 %ctx105 to ptr, !dbg !207
  %call107 = call i64 @get_or_declare_test_fn(ptr %a.ptr106, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !207
  %concat_fn = alloca i64, align 8, !dbg !207
  store i64 %call107, ptr %concat_fn, align 8, !dbg !207
    #dbg_declare(ptr %concat_fn, !98, !DIExpression(), !208)
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !209
  %a.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !209
  %call110 = call i64 @codegen_target_ty_size(ptr %a.ptr109), !dbg !209
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !209
  %a.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !209
  %call113 = call i64 @codegen_target_ty_size(ptr %a.ptr112), !dbg !209
  %call114 = call i64 @vela_make_fn_type_i64(i64 %call110, i64 %call113, i64 2, i64 0), !dbg !209
  %concat_ty = alloca i64, align 8, !dbg !209
  store i64 %call114, ptr %concat_ty, align 8, !dbg !209
    #dbg_declare(ptr %concat_ty, !99, !DIExpression(), !210)
  %emit_count115 = load i64, ptr %emit_count, align 8, !dbg !211
  %call116 = call ptr @i64_to_string(i64 %emit_count115), !dbg !211
  %r.nat = ptrtoint ptr %call116 to i64, !dbg !211
  %count_str = alloca i64, align 8, !dbg !211
  store i64 %r.nat, ptr %count_str, align 8, !dbg !211
    #dbg_declare(ptr %count_str, !100, !DIExpression(), !212)
  %a.ptr117 = inttoptr i64 %r.nat to ptr, !dbg !213
  %call118 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), ptr %a.ptr117, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !213
  %r.nat119 = ptrtoint ptr %call118 to i64, !dbg !213
  %header_text = alloca i64, align 8, !dbg !213
  store i64 %r.nat119, ptr %header_text, align 8, !dbg !213
    #dbg_declare(ptr %header_text, !101, !DIExpression(), !214)
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !215
  %xm.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !215
  %fget122 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr121), !dbg !215
  %a.ptr123 = inttoptr i64 %r.nat119 to ptr, !dbg !215
  %call124 = call i64 @LLVMBuildGlobalStringPtr(i64 %fget122, ptr %a.ptr123, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !215
  %header = alloca i64, align 8, !dbg !215
  store i64 %call124, ptr %header, align 8, !dbg !215
    #dbg_declare(ptr %header, !102, !DIExpression(), !216)
  %puts_args = alloca i64, align 8, !dbg !217
  %call125 = call i64 @List.new(), !dbg !217
  store i64 %call125, ptr %puts_args, align 8, !dbg !217
    #dbg_declare(ptr %puts_args, !103, !DIExpression(), !218)
  %puts_args126 = load i64, ptr %puts_args, align 8, !dbg !217
  %call127 = call i64 @List.push(i64 %puts_args126, i64 %call124), !dbg !217
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !217
  %xm.ptr129 = inttoptr i64 %ctx128 to ptr, !dbg !217
  %fget130 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr129), !dbg !217
  %puts_args131 = load i64, ptr %puts_args, align 8, !dbg !217
  %call132 = call i64 @vela_build_call(i64 %fget130, i64 %call50, i64 %call43, i64 %puts_args131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !217
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !219
  %xm.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !219
  %fget135 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr134), !dbg !219
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !219
  %a.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !219
  %call138 = call i64 @codegen_target_ty_size(ptr %a.ptr137), !dbg !219
  %call139 = call i64 @LLVMBuildAlloca(i64 %fget135, i64 %call138, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !219
  %fail_alloca = alloca i64, align 8, !dbg !219
  store i64 %call139, ptr %fail_alloca, align 8, !dbg !219
    #dbg_declare(ptr %fail_alloca, !104, !DIExpression(), !220)
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !219
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !219
  %fget142 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr141), !dbg !219
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !219
  %a.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !219
  %call145 = call i64 @codegen_target_ty_size(ptr %a.ptr144), !dbg !219
  %call146 = call i64 @LLVMConstInt(i64 %call145, i64 0, i64 0), !dbg !219
  %call147 = call i64 @LLVMBuildStore(i64 %fget142, i64 %call146, i64 %call139), !dbg !219
  %i148 = alloca i64, align 8, !dbg !221
  store i64 0, ptr %i148, align 8, !dbg !221
  br label %for.cond149, !dbg !221

then12:                                           ; preds = %for.body
  %emit_count15 = load i64, ptr %emit_count, align 8, !dbg !165
  %add = add i64 %emit_count15, 1, !dbg !165
  store i64 %add, ptr %emit_count, align 8, !dbg !165
  br label %merge14, !dbg !165

else13:                                           ; preds = %for.body
  br label %merge14, !dbg !165

merge14:                                          ; preds = %else13, %then12
  %ifval = phi i64 [ %add, %then12 ], [ 0, %else13 ], !dbg !165
  br label %for.inc, !dbg !165

for.cond149:                                      ; preds = %for.inc151, %for.end
  %i153 = load i64, ptr %i148, align 8, !dbg !221
  %cmp154 = icmp slt i64 %i153, %call, !dbg !221
  br i1 %cmp154, label %for.body150, label %for.end152, !dbg !221

for.body150:                                      ; preds = %for.cond149
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !222
  %xm.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !222
  %fget157 = call i64 @CodegenCtx.__field_get_test_names(ptr %xm.ptr156), !dbg !222
  %i158 = load i64, ptr %i148, align 8, !dbg !222
  %idx159 = call i64 @List.__index(i64 %fget157, i64 %i158), !dbg !222
  %test_name = alloca i64, align 8, !dbg !222
  store i64 %idx159, ptr %test_name, align 8, !dbg !222
    #dbg_declare(ptr %test_name, !105, !DIExpression(), !223)
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !224
  %fget162 = call i64 @CodegenCtx.__field_get_test_fn_names(ptr %xm.ptr161), !dbg !224
  %i163 = load i64, ptr %i148, align 8, !dbg !224
  %idx164 = call i64 @List.__index(i64 %fget162, i64 %i163), !dbg !224
  %test_fn_name = alloca i64, align 8, !dbg !224
  store i64 %idx164, ptr %test_fn_name, align 8, !dbg !224
    #dbg_declare(ptr %test_fn_name, !106, !DIExpression(), !225)
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !226
  %fget167 = call i64 @CodegenCtx.__field_get_test_filter(ptr %xm.ptr166), !dbg !226
  %a.ptr168 = inttoptr i64 %fget167 to ptr, !dbg !226
  %a.ptr169 = inttoptr i64 %idx159 to ptr, !dbg !226
  %call170 = call i1 @test_should_emit(ptr %a.ptr168, ptr %a.ptr169), !dbg !226
  %p.nat171 = zext i1 %call170 to i64, !dbg !226
  %should_emit = alloca i64, align 8, !dbg !226
  store i64 %p.nat171, ptr %should_emit, align 8, !dbg !226
    #dbg_declare(ptr %should_emit, !107, !DIExpression(), !227)
  %cond172 = trunc i64 %p.nat171 to i1, !dbg !226
  br i1 %cond172, label %then173, label %else174, !dbg !226

for.inc151:                                       ; preds = %merge175
  %i.cur345 = load i64, ptr %i148, align 8, !dbg !228
  %i.next346 = add i64 %i.cur345, 1, !dbg !228
  store i64 %i.next346, ptr %i148, align 8, !dbg !228
  br label %for.cond149, !dbg !228

for.end152:                                       ; preds = %for.cond149
  %no_args5 = alloca i64, align 8, !dbg !229
  %call347 = call i64 @List.new(), !dbg !229
  store i64 %call347, ptr %no_args5, align 8, !dbg !229
    #dbg_declare(ptr %no_args5, !134, !DIExpression(), !230)
  %ctx348 = load i64, ptr %ctx, align 8, !dbg !231
  %xm.ptr349 = inttoptr i64 %ctx348 to ptr, !dbg !231
  %fget350 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr349), !dbg !231
  %no_args5351 = load i64, ptr %no_args5, align 8, !dbg !231
  %call352 = call i64 @vela_build_call(i64 %fget350, i64 %call94, i64 %call87, i64 %no_args5351, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !231
  %pass_count = alloca i64, align 8, !dbg !231
  store i64 %call352, ptr %pass_count, align 8, !dbg !231
    #dbg_declare(ptr %pass_count, !135, !DIExpression(), !232)
  %no_args6 = alloca i64, align 8, !dbg !233
  %call353 = call i64 @List.new(), !dbg !233
  store i64 %call353, ptr %no_args6, align 8, !dbg !233
    #dbg_declare(ptr %no_args6, !136, !DIExpression(), !234)
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !235
  %xm.ptr355 = inttoptr i64 %ctx354 to ptr, !dbg !235
  %fget356 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr355), !dbg !235
  %no_args6357 = load i64, ptr %no_args6, align 8, !dbg !235
  %call358 = call i64 @vela_build_call(i64 %fget356, i64 %call94, i64 %call90, i64 %no_args6357, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !235
  %fail_count_val = alloca i64, align 8, !dbg !235
  store i64 %call358, ptr %fail_count_val, align 8, !dbg !235
    #dbg_declare(ptr %fail_count_val, !137, !DIExpression(), !236)
  %pc_args = alloca i64, align 8, !dbg !237
  %call359 = call i64 @List.new(), !dbg !237
  store i64 %call359, ptr %pc_args, align 8, !dbg !237
    #dbg_declare(ptr %pc_args, !138, !DIExpression(), !238)
  %pc_args360 = load i64, ptr %pc_args, align 8, !dbg !237
  %call361 = call i64 @List.push(i64 %pc_args360, i64 %call352), !dbg !237
  %ctx362 = load i64, ptr %ctx, align 8, !dbg !239
  %xm.ptr363 = inttoptr i64 %ctx362 to ptr, !dbg !239
  %fget364 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr363), !dbg !239
  %pc_args365 = load i64, ptr %pc_args, align 8, !dbg !239
  %call366 = call i64 @vela_build_call(i64 %fget364, i64 %call104, i64 %call97, i64 %pc_args365, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !239
  %pass_str = alloca i64, align 8, !dbg !239
  store i64 %call366, ptr %pass_str, align 8, !dbg !239
    #dbg_declare(ptr %pass_str, !139, !DIExpression(), !240)
  %fc_args = alloca i64, align 8, !dbg !241
  %call367 = call i64 @List.new(), !dbg !241
  store i64 %call367, ptr %fc_args, align 8, !dbg !241
    #dbg_declare(ptr %fc_args, !140, !DIExpression(), !242)
  %fc_args368 = load i64, ptr %fc_args, align 8, !dbg !241
  %call369 = call i64 @List.push(i64 %fc_args368, i64 %call358), !dbg !241
  %ctx370 = load i64, ptr %ctx, align 8, !dbg !243
  %xm.ptr371 = inttoptr i64 %ctx370 to ptr, !dbg !243
  %fget372 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr371), !dbg !243
  %fc_args373 = load i64, ptr %fc_args, align 8, !dbg !243
  %call374 = call i64 @vela_build_call(i64 %fget372, i64 %call104, i64 %call97, i64 %fc_args373, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !243
  %fail_str = alloca i64, align 8, !dbg !243
  store i64 %call374, ptr %fail_str, align 8, !dbg !243
    #dbg_declare(ptr %fail_str, !141, !DIExpression(), !244)
  %ctx375 = load i64, ptr %ctx, align 8, !dbg !245
  %xm.ptr376 = inttoptr i64 %ctx375 to ptr, !dbg !245
  %fget377 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr376), !dbg !245
  %ctx378 = load i64, ptr %ctx, align 8, !dbg !245
  %xm.ptr379 = inttoptr i64 %ctx378 to ptr, !dbg !245
  %fget380 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr379), !dbg !245
  %ctx381 = load i64, ptr %ctx, align 8, !dbg !245
  %xm.ptr382 = inttoptr i64 %ctx381 to ptr, !dbg !245
  %fget383 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr382), !dbg !245
  %call384 = call i64 @vela_make_lps_global(i64 %fget377, i64 %fget380, i64 %fget383, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), i64 8), !dbg !245
  %summary_prefix = alloca i64, align 8, !dbg !245
  store i64 %call384, ptr %summary_prefix, align 8, !dbg !245
    #dbg_declare(ptr %summary_prefix, !142, !DIExpression(), !246)
  %c1_args = alloca i64, align 8, !dbg !247
  %call385 = call i64 @List.new(), !dbg !247
  store i64 %call385, ptr %c1_args, align 8, !dbg !247
    #dbg_declare(ptr %c1_args, !143, !DIExpression(), !248)
  %c1_args386 = load i64, ptr %c1_args, align 8, !dbg !247
  %call387 = call i64 @List.push(i64 %c1_args386, i64 %call384), !dbg !247
  %c1_args388 = load i64, ptr %c1_args, align 8, !dbg !247
  %call389 = call i64 @List.push(i64 %c1_args388, i64 %call366), !dbg !247
  %ctx390 = load i64, ptr %ctx, align 8, !dbg !249
  %xm.ptr391 = inttoptr i64 %ctx390 to ptr, !dbg !249
  %fget392 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr391), !dbg !249
  %c1_args393 = load i64, ptr %c1_args, align 8, !dbg !249
  %call394 = call i64 @vela_build_call(i64 %fget392, i64 %call114, i64 %call107, i64 %c1_args393, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !249
  %s1 = alloca i64, align 8, !dbg !249
  store i64 %call394, ptr %s1, align 8, !dbg !249
    #dbg_declare(ptr %s1, !144, !DIExpression(), !250)
  %ctx395 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr396 = inttoptr i64 %ctx395 to ptr, !dbg !251
  %fget397 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr396), !dbg !251
  %ctx398 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr399 = inttoptr i64 %ctx398 to ptr, !dbg !251
  %fget400 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr399), !dbg !251
  %ctx401 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr402 = inttoptr i64 %ctx401 to ptr, !dbg !251
  %fget403 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr402), !dbg !251
  %call404 = call i64 @vela_make_lps_global(i64 %fget397, i64 %fget400, i64 %fget403, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), i64 10), !dbg !251
  %mid = alloca i64, align 8, !dbg !251
  store i64 %call404, ptr %mid, align 8, !dbg !251
    #dbg_declare(ptr %mid, !145, !DIExpression(), !252)
  %c2_args = alloca i64, align 8, !dbg !253
  %call405 = call i64 @List.new(), !dbg !253
  store i64 %call405, ptr %c2_args, align 8, !dbg !253
    #dbg_declare(ptr %c2_args, !146, !DIExpression(), !254)
  %c2_args406 = load i64, ptr %c2_args, align 8, !dbg !253
  %call407 = call i64 @List.push(i64 %c2_args406, i64 %call394), !dbg !253
  %c2_args408 = load i64, ptr %c2_args, align 8, !dbg !253
  %call409 = call i64 @List.push(i64 %c2_args408, i64 %call404), !dbg !253
  %ctx410 = load i64, ptr %ctx, align 8, !dbg !255
  %xm.ptr411 = inttoptr i64 %ctx410 to ptr, !dbg !255
  %fget412 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr411), !dbg !255
  %c2_args413 = load i64, ptr %c2_args, align 8, !dbg !255
  %call414 = call i64 @vela_build_call(i64 %fget412, i64 %call114, i64 %call107, i64 %c2_args413, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !255
  %s2 = alloca i64, align 8, !dbg !255
  store i64 %call414, ptr %s2, align 8, !dbg !255
    #dbg_declare(ptr %s2, !147, !DIExpression(), !256)
  %c3_args = alloca i64, align 8, !dbg !257
  %call415 = call i64 @List.new(), !dbg !257
  store i64 %call415, ptr %c3_args, align 8, !dbg !257
    #dbg_declare(ptr %c3_args, !148, !DIExpression(), !258)
  %c3_args416 = load i64, ptr %c3_args, align 8, !dbg !257
  %call417 = call i64 @List.push(i64 %c3_args416, i64 %call414), !dbg !257
  %c3_args418 = load i64, ptr %c3_args, align 8, !dbg !257
  %call419 = call i64 @List.push(i64 %c3_args418, i64 %call374), !dbg !257
  %ctx420 = load i64, ptr %ctx, align 8, !dbg !259
  %xm.ptr421 = inttoptr i64 %ctx420 to ptr, !dbg !259
  %fget422 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr421), !dbg !259
  %c3_args423 = load i64, ptr %c3_args, align 8, !dbg !259
  %call424 = call i64 @vela_build_call(i64 %fget422, i64 %call114, i64 %call107, i64 %c3_args423, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !259
  %summary = alloca i64, align 8, !dbg !259
  store i64 %call424, ptr %summary, align 8, !dbg !259
    #dbg_declare(ptr %summary, !149, !DIExpression(), !260)
  %ctx425 = load i64, ptr %ctx, align 8, !dbg !261
  %a.ptr426 = inttoptr i64 %ctx425 to ptr, !dbg !261
  %call427 = call i64 @get_or_declare_test_fn(ptr %a.ptr426, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !261
  %raw_cstr_fn = alloca i64, align 8, !dbg !261
  store i64 %call427, ptr %raw_cstr_fn, align 8, !dbg !261
    #dbg_declare(ptr %raw_cstr_fn, !150, !DIExpression(), !262)
  %ctx428 = load i64, ptr %ctx, align 8, !dbg !263
  %a.ptr429 = inttoptr i64 %ctx428 to ptr, !dbg !263
  %call430 = call i64 @codegen_target_ty_size(ptr %a.ptr429), !dbg !263
  %ctx431 = load i64, ptr %ctx, align 8, !dbg !263
  %a.ptr432 = inttoptr i64 %ctx431 to ptr, !dbg !263
  %call433 = call i64 @codegen_target_ty_size(ptr %a.ptr432), !dbg !263
  %call434 = call i64 @vela_make_fn_type_i64(i64 %call430, i64 %call433, i64 1, i64 0), !dbg !263
  %raw_cstr_ty = alloca i64, align 8, !dbg !263
  store i64 %call434, ptr %raw_cstr_ty, align 8, !dbg !263
    #dbg_declare(ptr %raw_cstr_ty, !151, !DIExpression(), !264)
  %raw_args = alloca i64, align 8, !dbg !265
  %call435 = call i64 @List.new(), !dbg !265
  store i64 %call435, ptr %raw_args, align 8, !dbg !265
    #dbg_declare(ptr %raw_args, !152, !DIExpression(), !266)
  %raw_args436 = load i64, ptr %raw_args, align 8, !dbg !265
  %call437 = call i64 @List.push(i64 %raw_args436, i64 %call424), !dbg !265
  %ctx438 = load i64, ptr %ctx, align 8, !dbg !267
  %xm.ptr439 = inttoptr i64 %ctx438 to ptr, !dbg !267
  %fget440 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr439), !dbg !267
  %raw_args441 = load i64, ptr %raw_args, align 8, !dbg !267
  %call442 = call i64 @vela_build_call(i64 %fget440, i64 %call434, i64 %call427, i64 %raw_args441, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !267
  %summary_cstr = alloca i64, align 8, !dbg !267
  store i64 %call442, ptr %summary_cstr, align 8, !dbg !267
    #dbg_declare(ptr %summary_cstr, !153, !DIExpression(), !268)
  %sum_args = alloca i64, align 8, !dbg !269
  %call443 = call i64 @List.new(), !dbg !269
  store i64 %call443, ptr %sum_args, align 8, !dbg !269
    #dbg_declare(ptr %sum_args, !154, !DIExpression(), !270)
  %sum_args444 = load i64, ptr %sum_args, align 8, !dbg !269
  %call445 = call i64 @List.push(i64 %sum_args444, i64 %call442), !dbg !269
  %ctx446 = load i64, ptr %ctx, align 8, !dbg !269
  %xm.ptr447 = inttoptr i64 %ctx446 to ptr, !dbg !269
  %fget448 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr447), !dbg !269
  %sum_args449 = load i64, ptr %sum_args, align 8, !dbg !269
  %call450 = call i64 @vela_build_call(i64 %fget448, i64 %call50, i64 %call43, i64 %sum_args449, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !269
  %ctx451 = load i64, ptr %ctx, align 8, !dbg !271
  %xm.ptr452 = inttoptr i64 %ctx451 to ptr, !dbg !271
  %fget453 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr452), !dbg !271
  %ctx454 = load i64, ptr %ctx, align 8, !dbg !271
  %a.ptr455 = inttoptr i64 %ctx454 to ptr, !dbg !271
  %call456 = call i64 @codegen_target_ty_size(ptr %a.ptr455), !dbg !271
  %call457 = call i64 @LLVMBuildLoad2(i64 %fget453, i64 %call456, i64 %call139, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !271
  %final_fail = alloca i64, align 8, !dbg !271
  store i64 %call457, ptr %final_fail, align 8, !dbg !271
    #dbg_declare(ptr %final_fail, !155, !DIExpression(), !272)
  %ctx458 = load i64, ptr %ctx, align 8, !dbg !273
  %xm.ptr459 = inttoptr i64 %ctx458 to ptr, !dbg !273
  %fget460 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr459), !dbg !273
  %ctx461 = load i64, ptr %ctx, align 8, !dbg !273
  %a.ptr462 = inttoptr i64 %ctx461 to ptr, !dbg !273
  %call463 = call i64 @codegen_target_ty_size(ptr %a.ptr462), !dbg !273
  %call464 = call i64 @LLVMConstInt(i64 %call463, i64 0, i64 0), !dbg !273
  %call465 = call i64 @LLVMBuildICmp(i64 %fget460, i64 33, i64 %call457, i64 %call464, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !273
  %has_fail = alloca i64, align 8, !dbg !273
  store i64 %call465, ptr %has_fail, align 8, !dbg !273
    #dbg_declare(ptr %has_fail, !156, !DIExpression(), !274)
  %ctx466 = load i64, ptr %ctx, align 8, !dbg !275
  %xm.ptr467 = inttoptr i64 %ctx466 to ptr, !dbg !275
  %fget468 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr467), !dbg !275
  %call469 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget468, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !275
  %ret_fail_bb = alloca i64, align 8, !dbg !275
  store i64 %call469, ptr %ret_fail_bb, align 8, !dbg !275
    #dbg_declare(ptr %ret_fail_bb, !157, !DIExpression(), !276)
  %ctx470 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr471 = inttoptr i64 %ctx470 to ptr, !dbg !277
  %fget472 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr471), !dbg !277
  %call473 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget472, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !277
  %ret_pass_bb = alloca i64, align 8, !dbg !277
  store i64 %call473, ptr %ret_pass_bb, align 8, !dbg !277
    #dbg_declare(ptr %ret_pass_bb, !158, !DIExpression(), !278)
  %ctx474 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr475 = inttoptr i64 %ctx474 to ptr, !dbg !277
  %fget476 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr475), !dbg !277
  %call477 = call i64 @LLVMBuildCondBr(i64 %fget476, i64 %call465, i64 %call469, i64 %call473), !dbg !277
  %ctx478 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr479 = inttoptr i64 %ctx478 to ptr, !dbg !277
  %fget480 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr479), !dbg !277
  %call481 = call i64 @LLVMPositionBuilderAtEnd(i64 %fget480, i64 %call469), !dbg !277
  %ctx482 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr483 = inttoptr i64 %ctx482 to ptr, !dbg !277
  %fget484 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr483), !dbg !277
  %ctx485 = load i64, ptr %ctx, align 8, !dbg !277
  %a.ptr486 = inttoptr i64 %ctx485 to ptr, !dbg !277
  %call487 = call i64 @codegen_target_ty_size(ptr %a.ptr486), !dbg !277
  %call488 = call i64 @LLVMConstInt(i64 %call487, i64 1, i64 0), !dbg !277
  %call489 = call i64 @LLVMBuildRet(i64 %fget484, i64 %call488), !dbg !277
  %ctx490 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr491 = inttoptr i64 %ctx490 to ptr, !dbg !277
  %fget492 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr491), !dbg !277
  %call493 = call i64 @LLVMPositionBuilderAtEnd(i64 %fget492, i64 %call473), !dbg !277
  %ctx494 = load i64, ptr %ctx, align 8, !dbg !277
  %xm.ptr495 = inttoptr i64 %ctx494 to ptr, !dbg !277
  %fget496 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr495), !dbg !277
  %ctx497 = load i64, ptr %ctx, align 8, !dbg !277
  %a.ptr498 = inttoptr i64 %ctx497 to ptr, !dbg !277
  %call499 = call i64 @codegen_target_ty_size(ptr %a.ptr498), !dbg !277
  %call500 = call i64 @LLVMConstInt(i64 %call499, i64 0, i64 0), !dbg !277
  %call501 = call i64 @LLVMBuildRet(i64 %fget496, i64 %call500), !dbg !277
  %ctx502 = load i64, ptr %ctx, align 8, !dbg !279
  %fset503 = call i64 @CodegenCtx.__field_set_current_fn(i64 %ctx502, i64 %fget28), !dbg !279
  ret void, !dbg !279

then173:                                          ; preds = %for.body150
  %no_args = alloca i64, align 8, !dbg !280
  %call176 = call i64 @List.new(), !dbg !280
  store i64 %call176, ptr %no_args, align 8, !dbg !280
    #dbg_declare(ptr %no_args, !108, !DIExpression(), !281)
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !280
  %xm.ptr178 = inttoptr i64 %ctx177 to ptr, !dbg !280
  %fget179 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr178), !dbg !280
  %no_args180 = load i64, ptr %no_args, align 8, !dbg !280
  %call181 = call i64 @vela_build_call(i64 %fget179, i64 %call57, i64 %call53, i64 %no_args180, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !280
  %ctx182 = load i64, ptr %ctx, align 8, !dbg !282
  %xm.ptr183 = inttoptr i64 %ctx182 to ptr, !dbg !282
  %fget184 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr183), !dbg !282
  %a.ptr185 = inttoptr i64 %idx159 to ptr, !dbg !282
  %call186 = call i64 @LLVMBuildGlobalStringPtr(i64 %fget184, ptr %a.ptr185, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !282
  %name_ptr = alloca i64, align 8, !dbg !282
  store i64 %call186, ptr %name_ptr, align 8, !dbg !282
    #dbg_declare(ptr %name_ptr, !109, !DIExpression(), !283)
  %name_args = alloca i64, align 8, !dbg !284
  %call187 = call i64 @List.new(), !dbg !284
  store i64 %call187, ptr %name_args, align 8, !dbg !284
    #dbg_declare(ptr %name_args, !110, !DIExpression(), !285)
  %name_args188 = load i64, ptr %name_args, align 8, !dbg !284
  %call189 = call i64 @List.push(i64 %name_args188, i64 %call186), !dbg !284
  %ctx190 = load i64, ptr %ctx, align 8, !dbg !284
  %xm.ptr191 = inttoptr i64 %ctx190 to ptr, !dbg !284
  %fget192 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr191), !dbg !284
  %name_args193 = load i64, ptr %name_args, align 8, !dbg !284
  %call194 = call i64 @vela_build_call(i64 %fget192, i64 %call67, i64 %call60, i64 %name_args193, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !284
  %a.ptr195 = inttoptr i64 %idx159 to ptr, !dbg !286
  %call196 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr195, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !286
  %r.nat197 = ptrtoint ptr %call196 to i64, !dbg !286
  %test_label = alloca i64, align 8, !dbg !286
  store i64 %r.nat197, ptr %test_label, align 8, !dbg !286
    #dbg_declare(ptr %test_label, !111, !DIExpression(), !287)
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !288
  %xm.ptr199 = inttoptr i64 %ctx198 to ptr, !dbg !288
  %fget200 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr199), !dbg !288
  %a.ptr201 = inttoptr i64 %r.nat197 to ptr, !dbg !288
  %call202 = call i64 @LLVMBuildGlobalStringPtr(i64 %fget200, ptr %a.ptr201, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !288
  %label_ptr = alloca i64, align 8, !dbg !288
  store i64 %call202, ptr %label_ptr, align 8, !dbg !288
    #dbg_declare(ptr %label_ptr, !112, !DIExpression(), !289)
  %label_args = alloca i64, align 8, !dbg !290
  %call203 = call i64 @List.new(), !dbg !290
  store i64 %call203, ptr %label_args, align 8, !dbg !290
    #dbg_declare(ptr %label_args, !113, !DIExpression(), !291)
  %label_args204 = load i64, ptr %label_args, align 8, !dbg !290
  %call205 = call i64 @List.push(i64 %label_args204, i64 %call202), !dbg !290
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !290
  %xm.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !290
  %fget208 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr207), !dbg !290
  %label_args209 = load i64, ptr %label_args, align 8, !dbg !290
  %call210 = call i64 @vela_build_call(i64 %fget208, i64 %call50, i64 %call43, i64 %label_args209, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !290
  %ctx211 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr212 = inttoptr i64 %ctx211 to ptr, !dbg !292
  %fget213 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr212), !dbg !292
  %a.ptr214 = inttoptr i64 %idx164 to ptr, !dbg !292
  %call215 = call i64 @LLVMGetNamedFunction(i64 %fget213, ptr %a.ptr214), !dbg !292
  %test_fn = alloca i64, align 8, !dbg !292
  store i64 %call215, ptr %test_fn, align 8, !dbg !292
    #dbg_declare(ptr %test_fn, !114, !DIExpression(), !293)
  %ne = icmp ne i64 %call215, 0, !dbg !292
  %ne.i64 = zext i1 %ne to i64, !dbg !292
  %cond216 = trunc i64 %ne.i64 to i1, !dbg !292
  br i1 %cond216, label %then217, label %else218, !dbg !292

else174:                                          ; preds = %for.body150
  br label %merge175, !dbg !228

merge175:                                         ; preds = %else174, %merge219
  %ifval344 = phi i64 [ %call343, %merge219 ], [ 0, %else174 ], !dbg !228
  br label %for.inc151, !dbg !228

then217:                                          ; preds = %then173
  %ctx220 = load i64, ptr %ctx, align 8, !dbg !294
  %a.ptr221 = inttoptr i64 %ctx220 to ptr, !dbg !294
  %call222 = call i64 @codegen_target_ty_size(ptr %a.ptr221), !dbg !294
  %call223 = call i64 @LLVMFunctionType(i64 %call222, i64 0, i64 0, i64 0), !dbg !294
  %test_fn_ty = alloca i64, align 8, !dbg !294
  store i64 %call223, ptr %test_fn_ty, align 8, !dbg !294
    #dbg_declare(ptr %test_fn_ty, !115, !DIExpression(), !295)
  %test_args = alloca i64, align 8, !dbg !296
  %call224 = call i64 @List.new(), !dbg !296
  store i64 %call224, ptr %test_args, align 8, !dbg !296
    #dbg_declare(ptr %test_args, !116, !DIExpression(), !297)
  %ctx225 = load i64, ptr %ctx, align 8, !dbg !296
  %xm.ptr226 = inttoptr i64 %ctx225 to ptr, !dbg !296
  %fget227 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr226), !dbg !296
  %test_args228 = load i64, ptr %test_args, align 8, !dbg !296
  %call229 = call i64 @vela_build_call(i64 %fget227, i64 %call223, i64 %call215, i64 %test_args228, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !296
  br label %merge219, !dbg !296

else218:                                          ; preds = %then173
  br label %merge219, !dbg !296

merge219:                                         ; preds = %else218, %then217
  %ifval230 = phi i64 [ %call229, %then217 ], [ 0, %else218 ], !dbg !296
  %no_args2 = alloca i64, align 8, !dbg !298
  %call231 = call i64 @List.new(), !dbg !298
  store i64 %call231, ptr %no_args2, align 8, !dbg !298
    #dbg_declare(ptr %no_args2, !117, !DIExpression(), !299)
  %ctx232 = load i64, ptr %ctx, align 8, !dbg !300
  %xm.ptr233 = inttoptr i64 %ctx232 to ptr, !dbg !300
  %fget234 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr233), !dbg !300
  %no_args2235 = load i64, ptr %no_args2, align 8, !dbg !300
  %call236 = call i64 @vela_build_call(i64 %fget234, i64 %call74, i64 %call70, i64 %no_args2235, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !300
  %failed = alloca i64, align 8, !dbg !300
  store i64 %call236, ptr %failed, align 8, !dbg !300
    #dbg_declare(ptr %failed, !118, !DIExpression(), !301)
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !302
  %xm.ptr238 = inttoptr i64 %ctx237 to ptr, !dbg !302
  %fget239 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr238), !dbg !302
  %ctx240 = load i64, ptr %ctx, align 8, !dbg !302
  %a.ptr241 = inttoptr i64 %ctx240 to ptr, !dbg !302
  %call242 = call i64 @codegen_target_ty_size(ptr %a.ptr241), !dbg !302
  %call243 = call i64 @LLVMConstInt(i64 %call242, i64 0, i64 0), !dbg !302
  %call244 = call i64 @LLVMBuildICmp(i64 %fget239, i64 33, i64 %call236, i64 %call243, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !302
  %is_fail = alloca i64, align 8, !dbg !302
  store i64 %call244, ptr %is_fail, align 8, !dbg !302
    #dbg_declare(ptr %is_fail, !119, !DIExpression(), !303)
  %ctx245 = load i64, ptr %ctx, align 8, !dbg !304
  %xm.ptr246 = inttoptr i64 %ctx245 to ptr, !dbg !304
  %fget247 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr246), !dbg !304
  %call248 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget247, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !304
  %fail_bb = alloca i64, align 8, !dbg !304
  store i64 %call248, ptr %fail_bb, align 8, !dbg !304
    #dbg_declare(ptr %fail_bb, !120, !DIExpression(), !305)
  %ctx249 = load i64, ptr %ctx, align 8, !dbg !306
  %xm.ptr250 = inttoptr i64 %ctx249 to ptr, !dbg !306
  %fget251 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr250), !dbg !306
  %call252 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget251, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !306
  %pass_bb = alloca i64, align 8, !dbg !306
  store i64 %call252, ptr %pass_bb, align 8, !dbg !306
    #dbg_declare(ptr %pass_bb, !121, !DIExpression(), !307)
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr254 = inttoptr i64 %ctx253 to ptr, !dbg !308
  %fget255 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr254), !dbg !308
  %call256 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget255, i64 %call25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !308
  %cont_bb = alloca i64, align 8, !dbg !308
  store i64 %call256, ptr %cont_bb, align 8, !dbg !308
    #dbg_declare(ptr %cont_bb, !122, !DIExpression(), !309)
  %ctx257 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr258 = inttoptr i64 %ctx257 to ptr, !dbg !308
  %fget259 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr258), !dbg !308
  %call260 = call i64 @LLVMBuildCondBr(i64 %fget259, i64 %call244, i64 %call248, i64 %call252), !dbg !308
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !308
  %xm.ptr262 = inttoptr i64 %ctx261 to ptr, !dbg !308
  %fget263 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr262), !dbg !308
  %call264 = call i64 @LLVMPositionBuilderAtEnd(i64 %fget263, i64 %call248), !dbg !308
  %a.ptr265 = inttoptr i64 %idx159 to ptr, !dbg !310
  %call266 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), ptr %a.ptr265, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !310
  %r.nat267 = ptrtoint ptr %call266 to i64, !dbg !310
  %fail_msg = alloca i64, align 8, !dbg !310
  store i64 %r.nat267, ptr %fail_msg, align 8, !dbg !310
    #dbg_declare(ptr %fail_msg, !123, !DIExpression(), !311)
  %ctx268 = load i64, ptr %ctx, align 8, !dbg !312
  %xm.ptr269 = inttoptr i64 %ctx268 to ptr, !dbg !312
  %fget270 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr269), !dbg !312
  %a.ptr271 = inttoptr i64 %r.nat267 to ptr, !dbg !312
  %call272 = call i64 @LLVMBuildGlobalStringPtr(i64 %fget270, ptr %a.ptr271, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !312
  %fail_ptr = alloca i64, align 8, !dbg !312
  store i64 %call272, ptr %fail_ptr, align 8, !dbg !312
    #dbg_declare(ptr %fail_ptr, !124, !DIExpression(), !313)
  %fail_args = alloca i64, align 8, !dbg !314
  %call273 = call i64 @List.new(), !dbg !314
  store i64 %call273, ptr %fail_args, align 8, !dbg !314
    #dbg_declare(ptr %fail_args, !125, !DIExpression(), !315)
  %fail_args274 = load i64, ptr %fail_args, align 8, !dbg !314
  %call275 = call i64 @List.push(i64 %fail_args274, i64 %call272), !dbg !314
  %ctx276 = load i64, ptr %ctx, align 8, !dbg !314
  %xm.ptr277 = inttoptr i64 %ctx276 to ptr, !dbg !314
  %fget278 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr277), !dbg !314
  %fail_args279 = load i64, ptr %fail_args, align 8, !dbg !314
  %call280 = call i64 @vela_build_call(i64 %fget278, i64 %call50, i64 %call43, i64 %fail_args279, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !314
  %no_args3 = alloca i64, align 8, !dbg !316
  %call281 = call i64 @List.new(), !dbg !316
  store i64 %call281, ptr %no_args3, align 8, !dbg !316
    #dbg_declare(ptr %no_args3, !126, !DIExpression(), !317)
  %ctx282 = load i64, ptr %ctx, align 8, !dbg !316
  %xm.ptr283 = inttoptr i64 %ctx282 to ptr, !dbg !316
  %fget284 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr283), !dbg !316
  %no_args3285 = load i64, ptr %no_args3, align 8, !dbg !316
  %call286 = call i64 @vela_build_call(i64 %fget284, i64 %call84, i64 %call80, i64 %no_args3285, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !316
  %ctx287 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr288 = inttoptr i64 %ctx287 to ptr, !dbg !318
  %fget289 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr288), !dbg !318
  %ctx290 = load i64, ptr %ctx, align 8, !dbg !318
  %a.ptr291 = inttoptr i64 %ctx290 to ptr, !dbg !318
  %call292 = call i64 @codegen_target_ty_size(ptr %a.ptr291), !dbg !318
  %call293 = call i64 @LLVMBuildLoad2(i64 %fget289, i64 %call292, i64 %call139, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !318
  %cur_fail = alloca i64, align 8, !dbg !318
  store i64 %call293, ptr %cur_fail, align 8, !dbg !318
    #dbg_declare(ptr %cur_fail, !127, !DIExpression(), !319)
  %ctx294 = load i64, ptr %ctx, align 8, !dbg !320
  %a.ptr295 = inttoptr i64 %ctx294 to ptr, !dbg !320
  %call296 = call i64 @codegen_target_ty_size(ptr %a.ptr295), !dbg !320
  %call297 = call i64 @LLVMConstInt(i64 %call296, i64 1, i64 0), !dbg !320
  %one = alloca i64, align 8, !dbg !320
  store i64 %call297, ptr %one, align 8, !dbg !320
    #dbg_declare(ptr %one, !128, !DIExpression(), !321)
  %ctx298 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr299 = inttoptr i64 %ctx298 to ptr, !dbg !322
  %fget300 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr299), !dbg !322
  %call301 = call i64 @LLVMBuildAdd(i64 %fget300, i64 %call293, i64 %call297, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !322
  %new_fail = alloca i64, align 8, !dbg !322
  store i64 %call301, ptr %new_fail, align 8, !dbg !322
    #dbg_declare(ptr %new_fail, !129, !DIExpression(), !323)
  %ctx302 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr303 = inttoptr i64 %ctx302 to ptr, !dbg !322
  %fget304 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr303), !dbg !322
  %call305 = call i64 @LLVMBuildStore(i64 %fget304, i64 %call301, i64 %call139), !dbg !322
  %ctx306 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr307 = inttoptr i64 %ctx306 to ptr, !dbg !322
  %fget308 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr307), !dbg !322
  %call309 = call i64 @LLVMBuildBr(i64 %fget308, i64 %call256), !dbg !322
  %ctx310 = load i64, ptr %ctx, align 8, !dbg !322
  %xm.ptr311 = inttoptr i64 %ctx310 to ptr, !dbg !322
  %fget312 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr311), !dbg !322
  %call313 = call i64 @LLVMPositionBuilderAtEnd(i64 %fget312, i64 %call252), !dbg !322
  %a.ptr314 = inttoptr i64 %idx159 to ptr, !dbg !324
  %call315 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), ptr %a.ptr314, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !324
  %r.nat316 = ptrtoint ptr %call315 to i64, !dbg !324
  %pass_msg = alloca i64, align 8, !dbg !324
  store i64 %r.nat316, ptr %pass_msg, align 8, !dbg !324
    #dbg_declare(ptr %pass_msg, !130, !DIExpression(), !325)
  %ctx317 = load i64, ptr %ctx, align 8, !dbg !326
  %xm.ptr318 = inttoptr i64 %ctx317 to ptr, !dbg !326
  %fget319 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr318), !dbg !326
  %a.ptr320 = inttoptr i64 %r.nat316 to ptr, !dbg !326
  %call321 = call i64 @LLVMBuildGlobalStringPtr(i64 %fget319, ptr %a.ptr320, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !326
  %pass_ptr = alloca i64, align 8, !dbg !326
  store i64 %call321, ptr %pass_ptr, align 8, !dbg !326
    #dbg_declare(ptr %pass_ptr, !131, !DIExpression(), !327)
  %pass_args = alloca i64, align 8, !dbg !328
  %call322 = call i64 @List.new(), !dbg !328
  store i64 %call322, ptr %pass_args, align 8, !dbg !328
    #dbg_declare(ptr %pass_args, !132, !DIExpression(), !329)
  %pass_args323 = load i64, ptr %pass_args, align 8, !dbg !328
  %call324 = call i64 @List.push(i64 %pass_args323, i64 %call321), !dbg !328
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !328
  %xm.ptr326 = inttoptr i64 %ctx325 to ptr, !dbg !328
  %fget327 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr326), !dbg !328
  %pass_args328 = load i64, ptr %pass_args, align 8, !dbg !328
  %call329 = call i64 @vela_build_call(i64 %fget327, i64 %call50, i64 %call43, i64 %pass_args328, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !328
  %no_args4 = alloca i64, align 8, !dbg !228
  %call330 = call i64 @List.new(), !dbg !228
  store i64 %call330, ptr %no_args4, align 8, !dbg !228
    #dbg_declare(ptr %no_args4, !133, !DIExpression(), !330)
  %ctx331 = load i64, ptr %ctx, align 8, !dbg !228
  %xm.ptr332 = inttoptr i64 %ctx331 to ptr, !dbg !228
  %fget333 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr332), !dbg !228
  %no_args4334 = load i64, ptr %no_args4, align 8, !dbg !228
  %call335 = call i64 @vela_build_call(i64 %fget333, i64 %call84, i64 %call77, i64 %no_args4334, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !228
  %ctx336 = load i64, ptr %ctx, align 8, !dbg !228
  %xm.ptr337 = inttoptr i64 %ctx336 to ptr, !dbg !228
  %fget338 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr337), !dbg !228
  %call339 = call i64 @LLVMBuildBr(i64 %fget338, i64 %call256), !dbg !228
  %ctx340 = load i64, ptr %ctx, align 8, !dbg !228
  %xm.ptr341 = inttoptr i64 %ctx340 to ptr, !dbg !228
  %fget342 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr341), !dbg !228
  %call343 = call i64 @LLVMPositionBuilderAtEnd(i64 %fget342, i64 %call256), !dbg !228
  br label %merge175, !dbg !228
}

declare i64 @List.len(i64)

define internal i1 @test_should_emit(ptr %0, ptr %1) !dbg !331 {
entry:
  %filter = alloca ptr, align 8, !dbg !73
  store ptr %0, ptr %filter, align 8, !dbg !73
  %name = alloca ptr, align 8, !dbg !73
  store ptr %1, ptr %name, align 8, !dbg !73
  %filter1 = load ptr, ptr %filter, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %filter1 to i64, !dbg !73
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !73
  %cond = trunc i64 %streq to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  ret i1 true, !dbg !332

else:                                             ; preds = %entry
  br label %merge, !dbg !332

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !333
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !333
  %filter4 = load ptr, ptr %filter, align 8, !dbg !333
  %v.i645 = ptrtoint ptr %filter4 to i64, !dbg !333
  %a.ptr = inttoptr i64 %v.i643 to ptr, !dbg !333
  %a.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !333
  %call = call i1 @test_name_contains(ptr %a.ptr, ptr %a.ptr6), !dbg !333
  %p.nat = zext i1 %call to i64, !dbg !333
  %r.i1 = trunc i64 %p.nat to i1, !dbg !333
  ret i1 %r.i1, !dbg !333
}

declare i64 @CodegenCtx.__field_get_test_filter(i64)

declare i64 @List.__index(i64, i64)

define internal void @declare_test_runtime(ptr %0) !dbg !334 {
entry:
  %ctx = alloca ptr, align 8, !dbg !44
  store ptr %0, ptr %ctx, align 8, !dbg !44
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !44
  %call = call i64 @get_or_declare_test_fn(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !44
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !44
  %call4 = call i64 @get_or_declare_test_fn(ptr %a.ptr3, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !44
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !44
  %call7 = call i64 @get_or_declare_test_fn(ptr %a.ptr6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !44
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !44
  %call10 = call i64 @get_or_declare_test_fn(ptr %a.ptr9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !44
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !44
  %call13 = call i64 @get_or_declare_test_fn(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !44
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !44
  %call16 = call i64 @get_or_declare_test_fn(ptr %a.ptr15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !44
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !44
  %call19 = call i64 @get_or_declare_test_fn(ptr %a.ptr18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), i64 0), !dbg !44
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !44
  %call22 = call i64 @get_or_declare_test_fn(ptr %a.ptr21, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !44
  %call25 = call i64 @get_or_declare_test_fn(ptr %a.ptr24, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !44
  %call28 = call i64 @get_or_declare_test_fn(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !44
  %call31 = call i64 @get_or_declare_test_fn(ptr %a.ptr30, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !44
  %call34 = call i64 @get_or_declare_test_fn(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !44
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !44
  %call37 = call i64 @get_or_declare_test_fn(ptr %a.ptr36, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !44
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !44
  %call40 = call i64 @get_or_declare_test_fn(ptr %a.ptr39, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !44
  %call43 = call i64 @get_or_declare_test_fn(ptr %a.ptr42, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !44
  %call46 = call i64 @get_or_declare_test_fn(ptr %a.ptr45, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !44
  %call49 = call i64 @get_or_declare_test_fn(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !44
  %call52 = call i64 @get_or_declare_test_fn(ptr %a.ptr51, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), i64 2), !dbg !44
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !44
  %call55 = call i64 @get_or_declare_test_fn(ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !44
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !44
  %a.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !44
  %call58 = call i64 @get_or_declare_test_fn(ptr %a.ptr57, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), i64 1), !dbg !44
  ret void, !dbg !44
}

define internal i64 @get_or_declare_test_fn(ptr %0, ptr %1, i64 %2) !dbg !45 {
entry:
  %ctx = alloca ptr, align 8, !dbg !279
  store ptr %0, ptr %ctx, align 8, !dbg !279
  %name = alloca ptr, align 8, !dbg !279
  store ptr %1, ptr %name, align 8, !dbg !279
  %arg_count = alloca i64, align 8, !dbg !279
  store i64 %2, ptr %arg_count, align 8, !dbg !279
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !335
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !335
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !335
  %name2 = load ptr, ptr %name, align 8, !dbg !335
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !335
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !335
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !335
  %existing = alloca i64, align 8, !dbg !335
  store i64 %call, ptr %existing, align 8, !dbg !335
    #dbg_declare(ptr %existing, !47, !DIExpression(), !336)
  %ne = icmp ne i64 %call, 0, !dbg !335
  %ne.i64 = zext i1 %ne to i64, !dbg !335
  %cond = trunc i64 %ne.i64 to i1, !dbg !335
  br i1 %cond, label %then, label %else, !dbg !335

then:                                             ; preds = %entry
  ret i64 %call, !dbg !337

else:                                             ; preds = %entry
  br label %merge, !dbg !337

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !338
  %a.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !338
  %call5 = call i64 @codegen_target_ty_size(ptr %a.ptr4), !dbg !338
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !338
  %a.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !338
  %call8 = call i64 @codegen_target_ty_size(ptr %a.ptr7), !dbg !338
  %arg_count9 = load i64, ptr %arg_count, align 8, !dbg !338
  %call10 = call i64 @vela_make_fn_type_i64(i64 %call5, i64 %call8, i64 %arg_count9, i64 0), !dbg !338
  %fn_ty = alloca i64, align 8, !dbg !338
  store i64 %call10, ptr %fn_ty, align 8, !dbg !338
    #dbg_declare(ptr %fn_ty, !48, !DIExpression(), !339)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !44
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !44
  %fget13 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr12), !dbg !44
  %name14 = load ptr, ptr %name, align 8, !dbg !44
  %v.i6415 = ptrtoint ptr %name14 to i64, !dbg !44
  %a.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !44
  %call17 = call i64 @LLVMAddFunction(i64 %fget13, ptr %a.ptr16, i64 %call10), !dbg !44
  ret i64 %call17, !dbg !44
}

declare i64 @List.new()

declare i64 @str_eq(ptr, ptr)

define internal i1 @test_name_contains(ptr %0, ptr %1) !dbg !340 {
entry:
  %haystack = alloca ptr, align 8, !dbg !333
  store ptr %0, ptr %haystack, align 8, !dbg !333
  %needle = alloca ptr, align 8, !dbg !333
  store ptr %1, ptr %needle, align 8, !dbg !333
  %haystack1 = load ptr, ptr %haystack, align 8, !dbg !348
  %v.i64 = ptrtoint ptr %haystack1 to i64, !dbg !348
  %call = call i64 @len(i64 %v.i64), !dbg !348
  %hlen = alloca i64, align 8, !dbg !348
  store i64 %call, ptr %hlen, align 8, !dbg !348
    #dbg_declare(ptr %hlen, !342, !DIExpression(), !349)
  %needle2 = load ptr, ptr %needle, align 8, !dbg !350
  %v.i643 = ptrtoint ptr %needle2 to i64, !dbg !350
  %call4 = call i64 @len(i64 %v.i643), !dbg !350
  %nlen = alloca i64, align 8, !dbg !350
  store i64 %call4, ptr %nlen, align 8, !dbg !350
    #dbg_declare(ptr %nlen, !343, !DIExpression(), !351)
  %eq = icmp eq i64 %call4, 0, !dbg !350
  %eq.i64 = zext i1 %eq to i64, !dbg !350
  %cond = trunc i64 %eq.i64 to i1, !dbg !350
  br i1 %cond, label %then, label %else, !dbg !350

then:                                             ; preds = %entry
  ret i1 true, !dbg !352

else:                                             ; preds = %entry
  br label %merge, !dbg !352

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call4, %call, !dbg !352
  %gt.i64 = zext i1 %gt to i64, !dbg !352
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !352
  br i1 %cond5, label %then6, label %else7, !dbg !352

then6:                                            ; preds = %merge
  ret i1 false, !dbg !353

else7:                                            ; preds = %merge
  br label %merge8, !dbg !353

merge8:                                           ; preds = %else7
  %sub = sub i64 %call, %call4, !dbg !354
  %limit = alloca i64, align 8, !dbg !354
  store i64 %sub, ptr %limit, align 8, !dbg !354
    #dbg_declare(ptr %limit, !344, !DIExpression(), !355)
  %i = alloca i64, align 8, !dbg !356
  store i64 0, ptr %i, align 8, !dbg !356
    #dbg_declare(ptr %i, !345, !DIExpression(), !357)
  br label %while.cond, !dbg !358

while.cond:                                       ; preds = %merge35, %merge8
  %i9 = load i64, ptr %i, align 8, !dbg !358
  %le = icmp sle i64 %i9, %sub, !dbg !358
  %le.i64 = zext i1 %le to i64, !dbg !358
  %cond10 = trunc i64 %le.i64 to i1, !dbg !358
  br i1 %cond10, label %while.body, label %while.end, !dbg !358

while.body:                                       ; preds = %while.cond
  %found = alloca i64, align 8, !dbg !359
  store i64 1, ptr %found, align 8, !dbg !359
    #dbg_declare(ptr %found, !346, !DIExpression(), !360)
  %j = alloca i64, align 8, !dbg !361
  store i64 0, ptr %j, align 8, !dbg !361
    #dbg_declare(ptr %j, !347, !DIExpression(), !362)
  br label %while.cond11, !dbg !363

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !364

while.cond11:                                     ; preds = %merge28, %while.body
  %j14 = load i64, ptr %j, align 8, !dbg !363
  %lt = icmp slt i64 %j14, %call4, !dbg !363
  %lt.i64 = zext i1 %lt to i64, !dbg !363
  %cond15 = trunc i64 %lt.i64 to i1, !dbg !363
  br i1 %cond15, label %while.body12, label %while.end13, !dbg !363

while.body12:                                     ; preds = %while.cond11
  %haystack16 = load ptr, ptr %haystack, align 8, !dbg !363
  %v.i6417 = ptrtoint ptr %haystack16 to i64, !dbg !363
  %i18 = load i64, ptr %i, align 8, !dbg !363
  %j19 = load i64, ptr %j, align 8, !dbg !363
  %add = add i64 %i18, %j19, !dbg !363
  %call20 = call i64 @byte_at(i64 %v.i6417, i64 %add), !dbg !363
  %needle21 = load ptr, ptr %needle, align 8, !dbg !363
  %v.i6422 = ptrtoint ptr %needle21 to i64, !dbg !363
  %j23 = load i64, ptr %j, align 8, !dbg !363
  %call24 = call i64 @byte_at(i64 %v.i6422, i64 %j23), !dbg !363
  %ne = icmp ne i64 %call20, %call24, !dbg !363
  %ne.i64 = zext i1 %ne to i64, !dbg !363
  %cond25 = trunc i64 %ne.i64 to i1, !dbg !363
  br i1 %cond25, label %then26, label %else27, !dbg !363

while.end13:                                      ; preds = %while.cond11
  %found31 = load i64, ptr %found, align 8, !dbg !365
  %cond32 = trunc i64 %found31 to i1, !dbg !365
  br i1 %cond32, label %then33, label %else34, !dbg !365

then26:                                           ; preds = %while.body12
  store i64 0, ptr %found, align 8, !dbg !366
  store i64 %call4, ptr %j, align 8, !dbg !367
  br label %merge28, !dbg !367

else27:                                           ; preds = %while.body12
  %j29 = load i64, ptr %j, align 8, !dbg !365
  %add30 = add i64 %j29, 1, !dbg !365
  store i64 %add30, ptr %j, align 8, !dbg !365
  br label %merge28, !dbg !365

merge28:                                          ; preds = %else27, %then26
  %ifval = phi i64 [ %call4, %then26 ], [ %add30, %else27 ], !dbg !365
  br label %while.cond11, !dbg !365

then33:                                           ; preds = %while.end13
  ret i1 true, !dbg !368

else34:                                           ; preds = %while.end13
  br label %merge35, !dbg !368

merge35:                                          ; preds = %else34
  %i36 = load i64, ptr %i, align 8, !dbg !369
  %add37 = add i64 %i36, 1, !dbg !369
  store i64 %add37, ptr %i, align 8, !dbg !369
  br label %while.cond, !dbg !369
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/test_gen.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_test_decl", linkageName: "codegen_test_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15}
!6 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 63, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 66, type: !7)
!9 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 67, type: !7)
!10 = !DILocalVariable(name: "prev_fn", scope: !2, file: !1, line: 71, type: !7)
!11 = !DILocalVariable(name: "entry", scope: !2, file: !1, line: 75, type: !7)
!12 = !DILocalVariable(name: "body", scope: !2, file: !1, line: 83, type: !7)
!13 = !DILocalVariable(name: "bb", scope: !2, file: !1, line: 87, type: !7)
!14 = !DILocalVariable(name: "term", scope: !2, file: !1, line: 89, type: !7)
!15 = !DILocalVariable(name: "zero", scope: !2, file: !1, line: 91, type: !7)
!16 = !DILocation(line: 63, column: 5, scope: !2)
!17 = !DILocation(line: 63, scope: !2)
!18 = !DILocation(line: 66, column: 5, scope: !2)
!19 = !DILocation(line: 66, scope: !2)
!20 = !DILocation(line: 67, column: 5, scope: !2)
!21 = !DILocation(line: 67, scope: !2)
!22 = !DILocation(line: 71, column: 5, scope: !2)
!23 = !DILocation(line: 71, scope: !2)
!24 = !DILocation(line: 72, column: 20, scope: !2)
!25 = !DILocation(line: 75, column: 5, scope: !2)
!26 = !DILocation(line: 75, scope: !2)
!27 = !DILocation(line: 83, column: 5, scope: !2)
!28 = !DILocation(line: 83, scope: !2)
!29 = !DILocation(line: 87, column: 5, scope: !2)
!30 = !DILocation(line: 87, scope: !2)
!31 = !DILocation(line: 89, column: 9, scope: !2)
!32 = !DILocation(line: 89, scope: !2)
!33 = !DILocation(line: 91, column: 13, scope: !2)
!34 = !DILocation(line: 98, column: 20, scope: !2)
!35 = !DILocation(line: 91, scope: !2)
!36 = distinct !DISubprogram(name: "i64_to_string", linkageName: "i64_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39, !40, !41, !42, !43}
!38 = !DILocalVariable(name: "tens", scope: !36, file: !1, line: 383, type: !7)
!39 = !DILocalVariable(name: "ones", scope: !36, file: !1, line: 384, type: !7)
!40 = !DILocalVariable(name: "hundreds", scope: !36, file: !1, line: 388, type: !7)
!41 = !DILocalVariable(name: "rest", scope: !36, file: !1, line: 389, type: !7)
!42 = !DILocalVariable(name: "thousands", scope: !36, file: !1, line: 393, type: !7)
!43 = !DILocalVariable(name: "rest", scope: !36, file: !1, line: 394, type: !7)
!44 = !DILocation(line: 339, column: 5, scope: !45)
!45 = distinct !DISubprogram(name: "get_or_declare_test_fn", linkageName: "get_or_declare_test_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47, !48}
!47 = !DILocalVariable(name: "existing", scope: !45, file: !1, line: 336, type: !7)
!48 = !DILocalVariable(name: "fn_ty", scope: !45, file: !1, line: 338, type: !7)
!49 = !DILocation(line: 370, column: 17, scope: !36)
!50 = !DILocation(line: 371, column: 17, scope: !36)
!51 = !DILocation(line: 372, column: 17, scope: !36)
!52 = !DILocation(line: 373, column: 17, scope: !36)
!53 = !DILocation(line: 374, column: 17, scope: !36)
!54 = !DILocation(line: 375, column: 17, scope: !36)
!55 = !DILocation(line: 376, column: 17, scope: !36)
!56 = !DILocation(line: 377, column: 17, scope: !36)
!57 = !DILocation(line: 378, column: 17, scope: !36)
!58 = !DILocation(line: 379, column: 17, scope: !36)
!59 = !DILocation(line: 383, column: 9, scope: !36)
!60 = !DILocation(line: 383, scope: !36)
!61 = !DILocation(line: 384, column: 9, scope: !36)
!62 = !DILocation(line: 384, scope: !36)
!63 = !DILocation(line: 385, column: 9, scope: !36)
!64 = !DILocation(line: 388, column: 9, scope: !36)
!65 = !DILocation(line: 388, scope: !36)
!66 = !DILocation(line: 389, column: 9, scope: !36)
!67 = !DILocation(line: 389, scope: !36)
!68 = !DILocation(line: 390, column: 9, scope: !36)
!69 = !DILocation(line: 393, column: 5, scope: !36)
!70 = !DILocation(line: 393, scope: !36)
!71 = !DILocation(line: 394, column: 5, scope: !36)
!72 = !DILocation(line: 394, scope: !36)
!73 = !DILocation(line: 395, column: 5, scope: !36)
!74 = distinct !DISubprogram(name: "codegen_test_harness", linkageName: "codegen_test_harness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158}
!76 = !DILocalVariable(name: "test_count", scope: !74, file: !1, line: 110, type: !7)
!77 = !DILocalVariable(name: "emit_count", scope: !74, file: !1, line: 117, type: !7)
!78 = !DILocalVariable(name: "fn_ty", scope: !74, file: !1, line: 128, type: !7)
!79 = !DILocalVariable(name: "fn_val", scope: !74, file: !1, line: 129, type: !7)
!80 = !DILocalVariable(name: "prev_fn", scope: !74, file: !1, line: 132, type: !7)
!81 = !DILocalVariable(name: "entry", scope: !74, file: !1, line: 135, type: !7)
!82 = !DILocalVariable(name: "puts_fn", scope: !74, file: !1, line: 144, type: !7)
!83 = !DILocalVariable(name: "puts_ty", scope: !74, file: !1, line: 145, type: !7)
!84 = !DILocalVariable(name: "reset_fn", scope: !74, file: !1, line: 148, type: !7)
!85 = !DILocalVariable(name: "reset_ty", scope: !74, file: !1, line: 149, type: !7)
!86 = !DILocalVariable(name: "set_name_fn", scope: !74, file: !1, line: 152, type: !7)
!87 = !DILocalVariable(name: "set_name_ty", scope: !74, file: !1, line: 153, type: !7)
!88 = !DILocalVariable(name: "did_fail_fn", scope: !74, file: !1, line: 156, type: !7)
!89 = !DILocalVariable(name: "did_fail_ty", scope: !74, file: !1, line: 157, type: !7)
!90 = !DILocalVariable(name: "record_pass_fn", scope: !74, file: !1, line: 160, type: !7)
!91 = !DILocalVariable(name: "record_fail_fn", scope: !74, file: !1, line: 161, type: !7)
!92 = !DILocalVariable(name: "record_ty", scope: !74, file: !1, line: 162, type: !7)
!93 = !DILocalVariable(name: "get_pass_fn", scope: !74, file: !1, line: 165, type: !7)
!94 = !DILocalVariable(name: "get_fail_fn", scope: !74, file: !1, line: 166, type: !7)
!95 = !DILocalVariable(name: "get_count_ty", scope: !74, file: !1, line: 167, type: !7)
!96 = !DILocalVariable(name: "i64_to_str_fn", scope: !74, file: !1, line: 170, type: !7)
!97 = !DILocalVariable(name: "i64_to_str_ty", scope: !74, file: !1, line: 171, type: !7)
!98 = !DILocalVariable(name: "concat_fn", scope: !74, file: !1, line: 174, type: !7)
!99 = !DILocalVariable(name: "concat_ty", scope: !74, file: !1, line: 175, type: !7)
!100 = !DILocalVariable(name: "count_str", scope: !74, file: !1, line: 178, type: !7)
!101 = !DILocalVariable(name: "header_text", scope: !74, file: !1, line: 179, type: !7)
!102 = !DILocalVariable(name: "header", scope: !74, file: !1, line: 180, type: !7)
!103 = !DILocalVariable(name: "puts_args", scope: !74, file: !1, line: 181, type: !7)
!104 = !DILocalVariable(name: "fail_alloca", scope: !74, file: !1, line: 186, type: !7)
!105 = !DILocalVariable(name: "test_name", scope: !74, file: !1, line: 191, type: !7)
!106 = !DILocalVariable(name: "test_fn_name", scope: !74, file: !1, line: 192, type: !7)
!107 = !DILocalVariable(name: "should_emit", scope: !74, file: !1, line: 195, type: !7)
!108 = !DILocalVariable(name: "no_args", scope: !74, file: !1, line: 199, type: !7)
!109 = !DILocalVariable(name: "name_ptr", scope: !74, file: !1, line: 203, type: !7)
!110 = !DILocalVariable(name: "name_args", scope: !74, file: !1, line: 204, type: !7)
!111 = !DILocalVariable(name: "test_label", scope: !74, file: !1, line: 209, type: !7)
!112 = !DILocalVariable(name: "label_ptr", scope: !74, file: !1, line: 210, type: !7)
!113 = !DILocalVariable(name: "label_args", scope: !74, file: !1, line: 211, type: !7)
!114 = !DILocalVariable(name: "test_fn", scope: !74, file: !1, line: 216, type: !7)
!115 = !DILocalVariable(name: "test_fn_ty", scope: !74, file: !1, line: 218, type: !7)
!116 = !DILocalVariable(name: "test_args", scope: !74, file: !1, line: 219, type: !7)
!117 = !DILocalVariable(name: "no_args2", scope: !74, file: !1, line: 224, type: !7)
!118 = !DILocalVariable(name: "failed", scope: !74, file: !1, line: 225, type: !7)
!119 = !DILocalVariable(name: "is_fail", scope: !74, file: !1, line: 226, type: !7)
!120 = !DILocalVariable(name: "fail_bb", scope: !74, file: !1, line: 229, type: !7)
!121 = !DILocalVariable(name: "pass_bb", scope: !74, file: !1, line: 230, type: !7)
!122 = !DILocalVariable(name: "cont_bb", scope: !74, file: !1, line: 231, type: !7)
!123 = !DILocalVariable(name: "fail_msg", scope: !74, file: !1, line: 236, type: !7)
!124 = !DILocalVariable(name: "fail_ptr", scope: !74, file: !1, line: 237, type: !7)
!125 = !DILocalVariable(name: "fail_args", scope: !74, file: !1, line: 238, type: !7)
!126 = !DILocalVariable(name: "no_args3", scope: !74, file: !1, line: 241, type: !7)
!127 = !DILocalVariable(name: "cur_fail", scope: !74, file: !1, line: 244, type: !7)
!128 = !DILocalVariable(name: "one", scope: !74, file: !1, line: 245, type: !7)
!129 = !DILocalVariable(name: "new_fail", scope: !74, file: !1, line: 246, type: !7)
!130 = !DILocalVariable(name: "pass_msg", scope: !74, file: !1, line: 252, type: !7)
!131 = !DILocalVariable(name: "pass_ptr", scope: !74, file: !1, line: 253, type: !7)
!132 = !DILocalVariable(name: "pass_args", scope: !74, file: !1, line: 254, type: !7)
!133 = !DILocalVariable(name: "no_args4", scope: !74, file: !1, line: 257, type: !7)
!134 = !DILocalVariable(name: "no_args5", scope: !74, file: !1, line: 268, type: !7)
!135 = !DILocalVariable(name: "pass_count", scope: !74, file: !1, line: 269, type: !7)
!136 = !DILocalVariable(name: "no_args6", scope: !74, file: !1, line: 270, type: !7)
!137 = !DILocalVariable(name: "fail_count_val", scope: !74, file: !1, line: 271, type: !7)
!138 = !DILocalVariable(name: "pc_args", scope: !74, file: !1, line: 274, type: !7)
!139 = !DILocalVariable(name: "pass_str", scope: !74, file: !1, line: 276, type: !7)
!140 = !DILocalVariable(name: "fc_args", scope: !74, file: !1, line: 278, type: !7)
!141 = !DILocalVariable(name: "fail_str", scope: !74, file: !1, line: 280, type: !7)
!142 = !DILocalVariable(name: "summary_prefix", scope: !74, file: !1, line: 285, type: !7)
!143 = !DILocalVariable(name: "c1_args", scope: !74, file: !1, line: 286, type: !7)
!144 = !DILocalVariable(name: "s1", scope: !74, file: !1, line: 289, type: !7)
!145 = !DILocalVariable(name: "mid", scope: !74, file: !1, line: 291, type: !7)
!146 = !DILocalVariable(name: "c2_args", scope: !74, file: !1, line: 292, type: !7)
!147 = !DILocalVariable(name: "s2", scope: !74, file: !1, line: 295, type: !7)
!148 = !DILocalVariable(name: "c3_args", scope: !74, file: !1, line: 297, type: !7)
!149 = !DILocalVariable(name: "summary", scope: !74, file: !1, line: 300, type: !7)
!150 = !DILocalVariable(name: "raw_cstr_fn", scope: !74, file: !1, line: 304, type: !7)
!151 = !DILocalVariable(name: "raw_cstr_ty", scope: !74, file: !1, line: 305, type: !7)
!152 = !DILocalVariable(name: "raw_args", scope: !74, file: !1, line: 306, type: !7)
!153 = !DILocalVariable(name: "summary_cstr", scope: !74, file: !1, line: 308, type: !7)
!154 = !DILocalVariable(name: "sum_args", scope: !74, file: !1, line: 310, type: !7)
!155 = !DILocalVariable(name: "final_fail", scope: !74, file: !1, line: 315, type: !7)
!156 = !DILocalVariable(name: "has_fail", scope: !74, file: !1, line: 316, type: !7)
!157 = !DILocalVariable(name: "ret_fail_bb", scope: !74, file: !1, line: 318, type: !7)
!158 = !DILocalVariable(name: "ret_pass_bb", scope: !74, file: !1, line: 319, type: !7)
!159 = !DILocation(line: 110, column: 5, scope: !74)
!160 = !DILocation(line: 110, scope: !74)
!161 = !DILocation(line: 113, column: 9, scope: !74)
!162 = !DILocation(line: 117, column: 5, scope: !74)
!163 = !DILocation(line: 117, scope: !74)
!164 = !DILocation(line: 118, column: 5, scope: !74)
!165 = !DILocation(line: 120, column: 24, scope: !74)
!166 = !DILocation(line: 128, column: 5, scope: !74)
!167 = !DILocation(line: 128, scope: !74)
!168 = !DILocation(line: 129, column: 5, scope: !74)
!169 = !DILocation(line: 129, scope: !74)
!170 = !DILocation(line: 132, column: 5, scope: !74)
!171 = !DILocation(line: 132, scope: !74)
!172 = !DILocation(line: 133, column: 20, scope: !74)
!173 = !DILocation(line: 135, column: 5, scope: !74)
!174 = !DILocation(line: 135, scope: !74)
!175 = !DILocation(line: 144, column: 5, scope: !74)
!176 = !DILocation(line: 144, scope: !74)
!177 = !DILocation(line: 145, column: 5, scope: !74)
!178 = !DILocation(line: 145, scope: !74)
!179 = !DILocation(line: 148, column: 5, scope: !74)
!180 = !DILocation(line: 148, scope: !74)
!181 = !DILocation(line: 149, column: 5, scope: !74)
!182 = !DILocation(line: 149, scope: !74)
!183 = !DILocation(line: 152, column: 5, scope: !74)
!184 = !DILocation(line: 152, scope: !74)
!185 = !DILocation(line: 153, column: 5, scope: !74)
!186 = !DILocation(line: 153, scope: !74)
!187 = !DILocation(line: 156, column: 5, scope: !74)
!188 = !DILocation(line: 156, scope: !74)
!189 = !DILocation(line: 157, column: 5, scope: !74)
!190 = !DILocation(line: 157, scope: !74)
!191 = !DILocation(line: 160, column: 5, scope: !74)
!192 = !DILocation(line: 160, scope: !74)
!193 = !DILocation(line: 161, column: 5, scope: !74)
!194 = !DILocation(line: 161, scope: !74)
!195 = !DILocation(line: 162, column: 5, scope: !74)
!196 = !DILocation(line: 162, scope: !74)
!197 = !DILocation(line: 165, column: 5, scope: !74)
!198 = !DILocation(line: 165, scope: !74)
!199 = !DILocation(line: 166, column: 5, scope: !74)
!200 = !DILocation(line: 166, scope: !74)
!201 = !DILocation(line: 167, column: 5, scope: !74)
!202 = !DILocation(line: 167, scope: !74)
!203 = !DILocation(line: 170, column: 5, scope: !74)
!204 = !DILocation(line: 170, scope: !74)
!205 = !DILocation(line: 171, column: 5, scope: !74)
!206 = !DILocation(line: 171, scope: !74)
!207 = !DILocation(line: 174, column: 5, scope: !74)
!208 = !DILocation(line: 174, scope: !74)
!209 = !DILocation(line: 175, column: 5, scope: !74)
!210 = !DILocation(line: 175, scope: !74)
!211 = !DILocation(line: 178, column: 5, scope: !74)
!212 = !DILocation(line: 178, scope: !74)
!213 = !DILocation(line: 179, column: 5, scope: !74)
!214 = !DILocation(line: 179, scope: !74)
!215 = !DILocation(line: 180, column: 5, scope: !74)
!216 = !DILocation(line: 180, scope: !74)
!217 = !DILocation(line: 181, column: 5, scope: !74)
!218 = !DILocation(line: 181, scope: !74)
!219 = !DILocation(line: 186, column: 5, scope: !74)
!220 = !DILocation(line: 186, scope: !74)
!221 = !DILocation(line: 190, column: 5, scope: !74)
!222 = !DILocation(line: 191, column: 9, scope: !74)
!223 = !DILocation(line: 191, scope: !74)
!224 = !DILocation(line: 192, column: 9, scope: !74)
!225 = !DILocation(line: 192, scope: !74)
!226 = !DILocation(line: 195, column: 9, scope: !74)
!227 = !DILocation(line: 195, scope: !74)
!228 = !DILocation(line: 257, column: 9, scope: !74)
!229 = !DILocation(line: 268, column: 5, scope: !74)
!230 = !DILocation(line: 268, scope: !74)
!231 = !DILocation(line: 269, column: 5, scope: !74)
!232 = !DILocation(line: 269, scope: !74)
!233 = !DILocation(line: 270, column: 5, scope: !74)
!234 = !DILocation(line: 270, scope: !74)
!235 = !DILocation(line: 271, column: 5, scope: !74)
!236 = !DILocation(line: 271, scope: !74)
!237 = !DILocation(line: 274, column: 5, scope: !74)
!238 = !DILocation(line: 274, scope: !74)
!239 = !DILocation(line: 276, column: 5, scope: !74)
!240 = !DILocation(line: 276, scope: !74)
!241 = !DILocation(line: 278, column: 5, scope: !74)
!242 = !DILocation(line: 278, scope: !74)
!243 = !DILocation(line: 280, column: 5, scope: !74)
!244 = !DILocation(line: 280, scope: !74)
!245 = !DILocation(line: 285, column: 5, scope: !74)
!246 = !DILocation(line: 285, scope: !74)
!247 = !DILocation(line: 286, column: 5, scope: !74)
!248 = !DILocation(line: 286, scope: !74)
!249 = !DILocation(line: 289, column: 5, scope: !74)
!250 = !DILocation(line: 289, scope: !74)
!251 = !DILocation(line: 291, column: 5, scope: !74)
!252 = !DILocation(line: 291, scope: !74)
!253 = !DILocation(line: 292, column: 5, scope: !74)
!254 = !DILocation(line: 292, scope: !74)
!255 = !DILocation(line: 295, column: 5, scope: !74)
!256 = !DILocation(line: 295, scope: !74)
!257 = !DILocation(line: 297, column: 5, scope: !74)
!258 = !DILocation(line: 297, scope: !74)
!259 = !DILocation(line: 300, column: 5, scope: !74)
!260 = !DILocation(line: 300, scope: !74)
!261 = !DILocation(line: 304, column: 5, scope: !74)
!262 = !DILocation(line: 304, scope: !74)
!263 = !DILocation(line: 305, column: 5, scope: !74)
!264 = !DILocation(line: 305, scope: !74)
!265 = !DILocation(line: 306, column: 5, scope: !74)
!266 = !DILocation(line: 306, scope: !74)
!267 = !DILocation(line: 308, column: 5, scope: !74)
!268 = !DILocation(line: 308, scope: !74)
!269 = !DILocation(line: 310, column: 5, scope: !74)
!270 = !DILocation(line: 310, scope: !74)
!271 = !DILocation(line: 315, column: 5, scope: !74)
!272 = !DILocation(line: 315, scope: !74)
!273 = !DILocation(line: 316, column: 5, scope: !74)
!274 = !DILocation(line: 316, scope: !74)
!275 = !DILocation(line: 318, column: 5, scope: !74)
!276 = !DILocation(line: 318, scope: !74)
!277 = !DILocation(line: 319, column: 5, scope: !74)
!278 = !DILocation(line: 319, scope: !74)
!279 = !DILocation(line: 328, column: 20, scope: !74)
!280 = !DILocation(line: 199, column: 9, scope: !74)
!281 = !DILocation(line: 199, scope: !74)
!282 = !DILocation(line: 203, column: 9, scope: !74)
!283 = !DILocation(line: 203, scope: !74)
!284 = !DILocation(line: 204, column: 9, scope: !74)
!285 = !DILocation(line: 204, scope: !74)
!286 = !DILocation(line: 209, column: 9, scope: !74)
!287 = !DILocation(line: 209, scope: !74)
!288 = !DILocation(line: 210, column: 9, scope: !74)
!289 = !DILocation(line: 210, scope: !74)
!290 = !DILocation(line: 211, column: 9, scope: !74)
!291 = !DILocation(line: 211, scope: !74)
!292 = !DILocation(line: 216, column: 9, scope: !74)
!293 = !DILocation(line: 216, scope: !74)
!294 = !DILocation(line: 218, column: 13, scope: !74)
!295 = !DILocation(line: 218, scope: !74)
!296 = !DILocation(line: 219, column: 13, scope: !74)
!297 = !DILocation(line: 219, scope: !74)
!298 = !DILocation(line: 224, column: 9, scope: !74)
!299 = !DILocation(line: 224, scope: !74)
!300 = !DILocation(line: 225, column: 9, scope: !74)
!301 = !DILocation(line: 225, scope: !74)
!302 = !DILocation(line: 226, column: 9, scope: !74)
!303 = !DILocation(line: 226, scope: !74)
!304 = !DILocation(line: 229, column: 9, scope: !74)
!305 = !DILocation(line: 229, scope: !74)
!306 = !DILocation(line: 230, column: 9, scope: !74)
!307 = !DILocation(line: 230, scope: !74)
!308 = !DILocation(line: 231, column: 9, scope: !74)
!309 = !DILocation(line: 231, scope: !74)
!310 = !DILocation(line: 236, column: 9, scope: !74)
!311 = !DILocation(line: 236, scope: !74)
!312 = !DILocation(line: 237, column: 9, scope: !74)
!313 = !DILocation(line: 237, scope: !74)
!314 = !DILocation(line: 238, column: 9, scope: !74)
!315 = !DILocation(line: 238, scope: !74)
!316 = !DILocation(line: 241, column: 9, scope: !74)
!317 = !DILocation(line: 241, scope: !74)
!318 = !DILocation(line: 244, column: 9, scope: !74)
!319 = !DILocation(line: 244, scope: !74)
!320 = !DILocation(line: 245, column: 9, scope: !74)
!321 = !DILocation(line: 245, scope: !74)
!322 = !DILocation(line: 246, column: 9, scope: !74)
!323 = !DILocation(line: 246, scope: !74)
!324 = !DILocation(line: 252, column: 9, scope: !74)
!325 = !DILocation(line: 252, scope: !74)
!326 = !DILocation(line: 253, column: 9, scope: !74)
!327 = !DILocation(line: 253, scope: !74)
!328 = !DILocation(line: 254, column: 9, scope: !74)
!329 = !DILocation(line: 254, scope: !74)
!330 = !DILocation(line: 257, scope: !74)
!331 = distinct !DISubprogram(name: "test_should_emit", linkageName: "test_should_emit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!332 = !DILocation(line: 400, column: 23, scope: !331)
!333 = !DILocation(line: 401, column: 5, scope: !331)
!334 = distinct !DISubprogram(name: "declare_test_runtime", linkageName: "declare_test_runtime", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!335 = !DILocation(line: 336, column: 5, scope: !45)
!336 = !DILocation(line: 336, scope: !45)
!337 = !DILocation(line: 337, column: 24, scope: !45)
!338 = !DILocation(line: 338, column: 5, scope: !45)
!339 = !DILocation(line: 338, scope: !45)
!340 = distinct !DISubprogram(name: "test_name_contains", linkageName: "test_name_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !341)
!341 = !{!342, !343, !344, !345, !346, !347}
!342 = !DILocalVariable(name: "hlen", scope: !340, file: !1, line: 406, type: !7)
!343 = !DILocalVariable(name: "nlen", scope: !340, file: !1, line: 407, type: !7)
!344 = !DILocalVariable(name: "limit", scope: !340, file: !1, line: 410, type: !7)
!345 = !DILocalVariable(name: "i", scope: !340, file: !1, line: 411, type: !7)
!346 = !DILocalVariable(name: "found", scope: !340, file: !1, line: 413, type: !7)
!347 = !DILocalVariable(name: "j", scope: !340, file: !1, line: 414, type: !7)
!348 = !DILocation(line: 406, column: 5, scope: !340)
!349 = !DILocation(line: 406, scope: !340)
!350 = !DILocation(line: 407, column: 5, scope: !340)
!351 = !DILocation(line: 407, scope: !340)
!352 = !DILocation(line: 408, column: 20, scope: !340)
!353 = !DILocation(line: 409, column: 22, scope: !340)
!354 = !DILocation(line: 410, column: 5, scope: !340)
!355 = !DILocation(line: 410, scope: !340)
!356 = !DILocation(line: 411, column: 5, scope: !340)
!357 = !DILocation(line: 411, scope: !340)
!358 = !DILocation(line: 412, column: 5, scope: !340)
!359 = !DILocation(line: 413, column: 9, scope: !340)
!360 = !DILocation(line: 413, scope: !340)
!361 = !DILocation(line: 414, column: 9, scope: !340)
!362 = !DILocation(line: 414, scope: !340)
!363 = !DILocation(line: 415, column: 9, scope: !340)
!364 = !DILocation(line: 426, column: 5, scope: !340)
!365 = !DILocation(line: 420, column: 19, scope: !340)
!366 = !DILocation(line: 417, column: 23, scope: !340)
!367 = !DILocation(line: 418, column: 19, scope: !340)
!368 = !DILocation(line: 423, column: 20, scope: !340)
!369 = !DILocation(line: 424, column: 11, scope: !340)
