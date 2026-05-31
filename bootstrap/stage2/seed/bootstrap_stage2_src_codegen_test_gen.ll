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

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @clear_defers(i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMBuildGlobalStringPtr(i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @vela_make_lps_global(i64, i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_block(i64, i64)

declare i64 @codegen_decl(i64, i64)

declare i64 @emit_isolated_module_registration(i64)

declare i64 @push_scope(i64)

declare i64 @pop_scope(i64)

define i64 @codegen_test_decl(i64 %0, i64 %1, i64 %2) !dbg !2 {
entry:
  %ctx = alloca i64, align 8
  store i64 %0, ptr %ctx, align 8
  %td = alloca i64, align 8
  store i64 %1, ptr %td, align 8
  %index = alloca i64, align 8
  store i64 %2, ptr %index, align 8
  %index1 = load i64, ptr %index, align 8, !dbg !16, !tbaa !17
  %call = call i64 @i64_to_string(i64 %index1), !dbg !16
  %call2 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !16
  %fn_name = alloca i64, align 8, !dbg !16
  store i64 %call2, ptr %fn_name, align 8, !dbg !16
    #dbg_declare(ptr %fn_name, !6, !DIExpression(), !21)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !17
  %call4 = call i64 @codegen_target_ty_size(i64 %ctx3), !dbg !22
  %call5 = call i64 @LLVMFunctionType(i64 %call4, i64 0, i64 0, i64 0), !dbg !22
  %fn_ty = alloca i64, align 8, !dbg !22
  store i64 %call5, ptr %fn_ty, align 8, !dbg !22
    #dbg_declare(ptr %fn_ty, !8, !DIExpression(), !23)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !17
  %s.ptr = inttoptr i64 %ctx6 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !24
  %module = load i64, ptr %field, align 8, !dbg !24
  %call7 = call i64 @LLVMAddFunction(i64 %module, i64 %call2, i64 %call5), !dbg !24
  %fn_val = alloca i64, align 8, !dbg !24
  store i64 %call7, ptr %fn_val, align 8, !dbg !24
    #dbg_declare(ptr %fn_val, !9, !DIExpression(), !25)
  %call8 = call i64 @LLVMSetLinkage(i64 %call7, i64 0), !dbg !24
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !26, !tbaa !17
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !26
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 22, !dbg !26
  %current_fn = load i64, ptr %field11, align 8, !dbg !26
  %prev_fn = alloca i64, align 8, !dbg !26
  store i64 %current_fn, ptr %prev_fn, align 8, !dbg !26
    #dbg_declare(ptr %prev_fn, !10, !DIExpression(), !27)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !28, !tbaa !17
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !28
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 22, !dbg !28
  store i64 %call7, ptr %field14, align 8, !dbg !28
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !29, !tbaa !17
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !29
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !29
  %llvm_ctx = load i64, ptr %field17, align 8, !dbg !29
  %call18 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !29
  %entry19 = alloca i64, align 8, !dbg !29
  store i64 %call18, ptr %entry19, align 8, !dbg !29
    #dbg_declare(ptr %entry19, !11, !DIExpression(), !30)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !29, !tbaa !17
  %s.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !29
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !29
  %builder = load i64, ptr %field22, align 8, !dbg !29
  %call23 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call18), !dbg !29
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !29, !tbaa !17
  %call25 = call i64 @push_scope(i64 %ctx24), !dbg !29
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !29, !tbaa !17
  %call27 = call i64 @clear_defers(i64 %ctx26), !dbg !29
  %td28 = load i64, ptr %td, align 8, !dbg !31, !tbaa !17
  %s.ptr29 = inttoptr i64 %td28 to ptr, !dbg !31
  %field30 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !31
  %body = load i64, ptr %field30, align 8, !dbg !31
  %body31 = alloca i64, align 8, !dbg !31
  store i64 %body, ptr %body31, align 8, !dbg !31
    #dbg_declare(ptr %body31, !12, !DIExpression(), !32)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !31, !tbaa !17
  %call33 = call i64 @codegen_block(i64 %ctx32, i64 %body), !dbg !31
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !33, !tbaa !17
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !33
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !33
  %builder37 = load i64, ptr %field36, align 8, !dbg !33
  %call38 = call i64 @LLVMGetInsertBlock(i64 %builder37), !dbg !33
  %bb = alloca i64, align 8, !dbg !33
  store i64 %call38, ptr %bb, align 8, !dbg !33
    #dbg_declare(ptr %bb, !13, !DIExpression(), !34)
  %ne = icmp ne i64 %call38, 0, !dbg !33
  %ne.i64 = zext i1 %ne to i64, !dbg !33
  %cond = trunc i64 %ne.i64 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  %call39 = call i64 @LLVMGetBasicBlockTerminator(i64 %call38), !dbg !35
  %term = alloca i64, align 8, !dbg !35
  store i64 %call39, ptr %term, align 8, !dbg !35
    #dbg_declare(ptr %term, !14, !DIExpression(), !36)
  %eq = icmp eq i64 %call39, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond40 = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond40, label %then41, label %else42, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %merge43
  %ifval52 = phi i64 [ %ifval, %merge43 ], [ 0, %else ], !dbg !37
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !17
  %call54 = call i64 @pop_scope(i64 %ctx53), !dbg !37
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !38, !tbaa !17
  %s.ptr56 = inttoptr i64 %ctx55 to ptr, !dbg !38
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 22, !dbg !38
  store i64 %current_fn, ptr %field57, align 8, !dbg !38
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !38, !tbaa !17
  %s.ptr59 = inttoptr i64 %ctx58 to ptr, !dbg !38
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 72, !dbg !38
  %test_names = load i64, ptr %field60, align 8, !dbg !38
  %td61 = load i64, ptr %td, align 8, !dbg !38, !tbaa !17
  %s.ptr62 = inttoptr i64 %td61 to ptr, !dbg !38
  %field63 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 1, !dbg !38
  %description = load i64, ptr %field63, align 8, !dbg !38
  %call64 = call i64 @List.push(i64 %test_names, i64 %description), !dbg !38
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !38, !tbaa !17
  %s.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !38
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 73, !dbg !38
  %test_fn_names = load i64, ptr %field67, align 8, !dbg !38
  %call68 = call i64 @List.push(i64 %test_fn_names, i64 %call2), !dbg !38
  ret i64 %call68, !dbg !38

then41:                                           ; preds = %then
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !17
  %call45 = call i64 @codegen_target_ty_size(i64 %ctx44), !dbg !37
  %call46 = call i64 @LLVMConstInt(i64 %call45, i64 0, i64 0), !dbg !37
  %zero = alloca i64, align 8, !dbg !37
  store i64 %call46, ptr %zero, align 8, !dbg !37
    #dbg_declare(ptr %zero, !15, !DIExpression(), !39)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !17
  %s.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !37
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !37
  %builder50 = load i64, ptr %field49, align 8, !dbg !37
  %call51 = call i64 @LLVMBuildRet(i64 %builder50, i64 %call46), !dbg !37
  br label %merge43, !dbg !37

else42:                                           ; preds = %then
  br label %merge43, !dbg !37

merge43:                                          ; preds = %else42, %then41
  %ifval = phi i64 [ %call51, %then41 ], [ 0, %else42 ], !dbg !37
  br label %merge, !dbg !37
}

define internal i64 @i64_to_string(i64 %0) !dbg !40 {
entry:
  %n = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %n, align 8, !dbg !48
  %n1 = load i64, ptr %n, align 8, !dbg !48, !tbaa !17
  %eq = icmp eq i64 %n1, 0, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %n2 = load i64, ptr %n, align 8, !dbg !53, !tbaa !17
  %eq3 = icmp eq i64 %n2, 1, !dbg !53
  %eq.i644 = zext i1 %eq3 to i64, !dbg !53
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !53
  br i1 %cond5, label %then6, label %else7, !dbg !53

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !54

else7:                                            ; preds = %merge
  br label %merge8, !dbg !54

merge8:                                           ; preds = %else7
  %n9 = load i64, ptr %n, align 8, !dbg !54, !tbaa !17
  %eq10 = icmp eq i64 %n9, 2, !dbg !54
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !54
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !54
  br i1 %cond12, label %then13, label %else14, !dbg !54

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !55

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !55

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !55, !tbaa !17
  %eq17 = icmp eq i64 %n16, 3, !dbg !55
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !55
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !55
  br i1 %cond19, label %then20, label %else21, !dbg !55

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !56

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !56

merge22:                                          ; preds = %else21
  %n23 = load i64, ptr %n, align 8, !dbg !56, !tbaa !17
  %eq24 = icmp eq i64 %n23, 4, !dbg !56
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !56
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !56
  br i1 %cond26, label %then27, label %else28, !dbg !56

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !57

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !57

merge29:                                          ; preds = %else28
  %n30 = load i64, ptr %n, align 8, !dbg !57, !tbaa !17
  %eq31 = icmp eq i64 %n30, 5, !dbg !57
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !57
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !57
  br i1 %cond33, label %then34, label %else35, !dbg !57

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !58

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !58

merge36:                                          ; preds = %else35
  %n37 = load i64, ptr %n, align 8, !dbg !58, !tbaa !17
  %eq38 = icmp eq i64 %n37, 6, !dbg !58
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !58
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !58
  br i1 %cond40, label %then41, label %else42, !dbg !58

then41:                                           ; preds = %merge36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !59

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !59

merge43:                                          ; preds = %else42
  %n44 = load i64, ptr %n, align 8, !dbg !59, !tbaa !17
  %eq45 = icmp eq i64 %n44, 7, !dbg !59
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !59
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !59
  br i1 %cond47, label %then48, label %else49, !dbg !59

then48:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !60

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !60

merge50:                                          ; preds = %else49
  %n51 = load i64, ptr %n, align 8, !dbg !60, !tbaa !17
  %eq52 = icmp eq i64 %n51, 8, !dbg !60
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !60
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !60
  br i1 %cond54, label %then55, label %else56, !dbg !60

then55:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !61

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !61

merge57:                                          ; preds = %else56
  %n58 = load i64, ptr %n, align 8, !dbg !61, !tbaa !17
  %eq59 = icmp eq i64 %n58, 9, !dbg !61
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !61
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !61
  br i1 %cond61, label %then62, label %else63, !dbg !61

then62:                                           ; preds = %merge57
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), !dbg !62

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !62

merge64:                                          ; preds = %else63
  %n65 = load i64, ptr %n, align 8, !dbg !62, !tbaa !17
  %lt = icmp slt i64 %n65, 100, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond66 = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond66, label %then67, label %else68, !dbg !62

then67:                                           ; preds = %merge64
  %n70 = load i64, ptr %n, align 8, !dbg !63, !tbaa !17
  %div = sdiv i64 %n70, 10, !dbg !63
  %tens = alloca i64, align 8, !dbg !63
  store i64 %div, ptr %tens, align 8, !dbg !63
    #dbg_declare(ptr %tens, !42, !DIExpression(), !64)
  %n71 = load i64, ptr %n, align 8, !dbg !65, !tbaa !17
  %rem = srem i64 %n71, 10, !dbg !65
  %ones = alloca i64, align 8, !dbg !65
  store i64 %rem, ptr %ones, align 8, !dbg !65
    #dbg_declare(ptr %ones, !43, !DIExpression(), !66)
  %call = call i64 @i64_to_string(i64 %div), !dbg !67
  %call72 = call i64 @i64_to_string(i64 %rem), !dbg !67
  %call73 = call i64 @vela_str_concat3(i64 %call, i64 %call72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !67
  ret i64 %call73, !dbg !67

else68:                                           ; preds = %merge64
  br label %merge69, !dbg !67

merge69:                                          ; preds = %else68
  %n74 = load i64, ptr %n, align 8, !dbg !67, !tbaa !17
  %lt75 = icmp slt i64 %n74, 1000, !dbg !67
  %lt.i6476 = zext i1 %lt75 to i64, !dbg !67
  %cond77 = trunc i64 %lt.i6476 to i1, !dbg !67
  br i1 %cond77, label %then78, label %else79, !dbg !67

then78:                                           ; preds = %merge69
  %n81 = load i64, ptr %n, align 8, !dbg !68, !tbaa !17
  %div82 = sdiv i64 %n81, 100, !dbg !68
  %hundreds = alloca i64, align 8, !dbg !68
  store i64 %div82, ptr %hundreds, align 8, !dbg !68
    #dbg_declare(ptr %hundreds, !44, !DIExpression(), !69)
  %n83 = load i64, ptr %n, align 8, !dbg !70, !tbaa !17
  %rem84 = srem i64 %n83, 100, !dbg !70
  %rest = alloca i64, align 8, !dbg !70
  store i64 %rem84, ptr %rest, align 8, !dbg !70
    #dbg_declare(ptr %rest, !45, !DIExpression(), !71)
  %call85 = call i64 @i64_to_string(i64 %div82), !dbg !72
  %call86 = call i64 @i64_to_string(i64 %rem84), !dbg !72
  %call87 = call i64 @vela_str_concat3(i64 %call85, i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !72
  ret i64 %call87, !dbg !72

else79:                                           ; preds = %merge69
  br label %merge80, !dbg !72

merge80:                                          ; preds = %else79
  %n88 = load i64, ptr %n, align 8, !dbg !73, !tbaa !17
  %div89 = sdiv i64 %n88, 1000, !dbg !73
  %thousands = alloca i64, align 8, !dbg !73
  store i64 %div89, ptr %thousands, align 8, !dbg !73
    #dbg_declare(ptr %thousands, !46, !DIExpression(), !74)
  %n90 = load i64, ptr %n, align 8, !dbg !75, !tbaa !17
  %rem91 = srem i64 %n90, 1000, !dbg !75
  %rest92 = alloca i64, align 8, !dbg !75
  store i64 %rem91, ptr %rest92, align 8, !dbg !75
    #dbg_declare(ptr %rest92, !47, !DIExpression(), !76)
  %call93 = call i64 @i64_to_string(i64 %div89), !dbg !77
  %call94 = call i64 @i64_to_string(i64 %rem91), !dbg !77
  %call95 = call i64 @vela_str_concat3(i64 %call93, i64 %call94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !77
  ret i64 %call95, !dbg !77
}

declare i64 @List.push(i64, i64)

define i64 @codegen_test_harness(i64 %0) !dbg !78 {
entry:
  %ctx = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %ctx, align 8, !dbg !38
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !163, !tbaa !17
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 72, !dbg !163
  %test_names = load i64, ptr %field, align 8, !dbg !163
  %call = call i64 @List.len(i64 %test_names), !dbg !163
  %test_count = alloca i64, align 8, !dbg !163
  store i64 %call, ptr %test_count, align 8, !dbg !163
    #dbg_declare(ptr %test_count, !80, !DIExpression(), !164)
  %eq = icmp eq i64 %call, 0, !dbg !163
  %eq.i64 = zext i1 %eq to i64, !dbg !163
  %cond = trunc i64 %eq.i64 to i1, !dbg !163
  br i1 %cond, label %then, label %else, !dbg !163

then:                                             ; preds = %entry
  %call2 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !163
  ret i64 0, !dbg !165

else:                                             ; preds = %entry
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %emit_count = alloca i64, align 8, !dbg !166
  store i64 0, ptr %emit_count, align 8, !dbg !166, !tbaa !17
    #dbg_declare(ptr %emit_count, !81, !DIExpression(), !167)
  %ci = alloca i64, align 8, !dbg !168
  store i64 0, ptr %ci, align 8, !dbg !168
  br label %for.cond, !dbg !168

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ci, align 8, !dbg !168
  %cmp = icmp slt i64 %i, %call, !dbg !168
  br i1 %cmp, label %for.body, label %for.end, !dbg !168

for.body:                                         ; preds = %for.cond
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !168, !tbaa !17
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !168
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 71, !dbg !168
  %test_filter = load i64, ptr %field5, align 8, !dbg !168
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !168, !tbaa !17
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !168
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 72, !dbg !168
  %test_names9 = load i64, ptr %field8, align 8, !dbg !168
  %ci10 = load i64, ptr %ci, align 8, !dbg !168, !tbaa !17
  %idx = call i64 @List.__index(i64 %test_names9, i64 %ci10), !dbg !168
  %call11 = call i64 @test_should_emit(i64 %test_filter, i64 %idx), !dbg !168
  %cond12 = trunc i64 %call11 to i1, !dbg !168
  br i1 %cond12, label %then13, label %else14, !dbg !168

for.inc:                                          ; preds = %merge15
  %i.cur = load i64, ptr %ci, align 8, !dbg !169
  %i.next = add i64 %i.cur, 1, !dbg !169
  store i64 %i.next, ptr %ci, align 8, !dbg !169
  br label %for.cond, !dbg !169

for.end:                                          ; preds = %for.cond
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !169, !tbaa !17
  %call18 = call i64 @declare_test_runtime(i64 %ctx17), !dbg !169
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !170, !tbaa !17
  %call20 = call i64 @codegen_target_ty_size(i64 %ctx19), !dbg !170
  %call21 = call i64 @LLVMFunctionType(i64 %call20, i64 0, i64 0, i64 0), !dbg !170
  %fn_ty = alloca i64, align 8, !dbg !170
  store i64 %call21, ptr %fn_ty, align 8, !dbg !170
    #dbg_declare(ptr %fn_ty, !82, !DIExpression(), !171)
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !172, !tbaa !17
  %s.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !172
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !172
  %module = load i64, ptr %field24, align 8, !dbg !172
  %call25 = call i64 @LLVMAddFunction(i64 %module, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %call21), !dbg !172
  %fn_val = alloca i64, align 8, !dbg !172
  store i64 %call25, ptr %fn_val, align 8, !dbg !172
    #dbg_declare(ptr %fn_val, !83, !DIExpression(), !173)
  %call26 = call i64 @LLVMSetLinkage(i64 %call25, i64 0), !dbg !172
  %ctx27 = load i64, ptr %ctx, align 8, !dbg !174, !tbaa !17
  %s.ptr28 = inttoptr i64 %ctx27 to ptr, !dbg !174
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 22, !dbg !174
  %current_fn = load i64, ptr %field29, align 8, !dbg !174
  %prev_fn = alloca i64, align 8, !dbg !174
  store i64 %current_fn, ptr %prev_fn, align 8, !dbg !174
    #dbg_declare(ptr %prev_fn, !84, !DIExpression(), !175)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !176, !tbaa !17
  %s.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !176
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 22, !dbg !176
  store i64 %call25, ptr %field32, align 8, !dbg !176
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !177, !tbaa !17
  %s.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !177
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !177
  %llvm_ctx = load i64, ptr %field35, align 8, !dbg !177
  %call36 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !177
  %entry37 = alloca i64, align 8, !dbg !177
  store i64 %call36, ptr %entry37, align 8, !dbg !177
    #dbg_declare(ptr %entry37, !85, !DIExpression(), !178)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !177, !tbaa !17
  %s.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !177
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !177
  %builder = load i64, ptr %field40, align 8, !dbg !177
  %call41 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call36), !dbg !177
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !177, !tbaa !17
  %call43 = call i64 @emit_isolated_module_registration(i64 %ctx42), !dbg !177
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !179, !tbaa !17
  %call45 = call i64 @get_or_declare_test_fn(i64 %ctx44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 1), !dbg !179
  %puts_fn = alloca i64, align 8, !dbg !179
  store i64 %call45, ptr %puts_fn, align 8, !dbg !179
    #dbg_declare(ptr %puts_fn, !86, !DIExpression(), !180)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !181, !tbaa !17
  %call47 = call i64 @codegen_target_ty_size(i64 %ctx46), !dbg !181
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !181, !tbaa !17
  %call49 = call i64 @codegen_target_ty_size(i64 %ctx48), !dbg !181
  %call50 = call i64 @vela_make_fn_type_i64(i64 %call47, i64 %call49, i64 1, i64 0), !dbg !181
  %puts_ty = alloca i64, align 8, !dbg !181
  store i64 %call50, ptr %puts_ty, align 8, !dbg !181
    #dbg_declare(ptr %puts_ty, !87, !DIExpression(), !182)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !183, !tbaa !17
  %call52 = call i64 @get_or_declare_test_fn(i64 %ctx51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), i64 0), !dbg !183
  %reset_fn = alloca i64, align 8, !dbg !183
  store i64 %call52, ptr %reset_fn, align 8, !dbg !183
    #dbg_declare(ptr %reset_fn, !88, !DIExpression(), !184)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !185, !tbaa !17
  %call54 = call i64 @codegen_target_ty_size(i64 %ctx53), !dbg !185
  %call55 = call i64 @LLVMFunctionType(i64 %call54, i64 0, i64 0, i64 0), !dbg !185
  %reset_ty = alloca i64, align 8, !dbg !185
  store i64 %call55, ptr %reset_ty, align 8, !dbg !185
    #dbg_declare(ptr %reset_ty, !89, !DIExpression(), !186)
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !187, !tbaa !17
  %call57 = call i64 @get_or_declare_test_fn(i64 %ctx56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 1), !dbg !187
  %set_name_fn = alloca i64, align 8, !dbg !187
  store i64 %call57, ptr %set_name_fn, align 8, !dbg !187
    #dbg_declare(ptr %set_name_fn, !90, !DIExpression(), !188)
  %ctx58 = load i64, ptr %ctx, align 8, !dbg !189, !tbaa !17
  %call59 = call i64 @codegen_target_ty_size(i64 %ctx58), !dbg !189
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !189, !tbaa !17
  %call61 = call i64 @codegen_target_ty_size(i64 %ctx60), !dbg !189
  %call62 = call i64 @vela_make_fn_type_i64(i64 %call59, i64 %call61, i64 1, i64 0), !dbg !189
  %set_name_ty = alloca i64, align 8, !dbg !189
  store i64 %call62, ptr %set_name_ty, align 8, !dbg !189
    #dbg_declare(ptr %set_name_ty, !91, !DIExpression(), !190)
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !191, !tbaa !17
  %call64 = call i64 @get_or_declare_test_fn(i64 %ctx63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 0), !dbg !191
  %did_fail_fn = alloca i64, align 8, !dbg !191
  store i64 %call64, ptr %did_fail_fn, align 8, !dbg !191
    #dbg_declare(ptr %did_fail_fn, !92, !DIExpression(), !192)
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !193, !tbaa !17
  %call66 = call i64 @codegen_target_ty_size(i64 %ctx65), !dbg !193
  %call67 = call i64 @LLVMFunctionType(i64 %call66, i64 0, i64 0, i64 0), !dbg !193
  %did_fail_ty = alloca i64, align 8, !dbg !193
  store i64 %call67, ptr %did_fail_ty, align 8, !dbg !193
    #dbg_declare(ptr %did_fail_ty, !93, !DIExpression(), !194)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !195, !tbaa !17
  %call69 = call i64 @get_or_declare_test_fn(i64 %ctx68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 0), !dbg !195
  %record_pass_fn = alloca i64, align 8, !dbg !195
  store i64 %call69, ptr %record_pass_fn, align 8, !dbg !195
    #dbg_declare(ptr %record_pass_fn, !94, !DIExpression(), !196)
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !197, !tbaa !17
  %call71 = call i64 @get_or_declare_test_fn(i64 %ctx70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 0), !dbg !197
  %record_fail_fn = alloca i64, align 8, !dbg !197
  store i64 %call71, ptr %record_fail_fn, align 8, !dbg !197
    #dbg_declare(ptr %record_fail_fn, !95, !DIExpression(), !198)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !17
  %call73 = call i64 @codegen_target_ty_size(i64 %ctx72), !dbg !199
  %call74 = call i64 @LLVMFunctionType(i64 %call73, i64 0, i64 0, i64 0), !dbg !199
  %record_ty = alloca i64, align 8, !dbg !199
  store i64 %call74, ptr %record_ty, align 8, !dbg !199
    #dbg_declare(ptr %record_ty, !96, !DIExpression(), !200)
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !201, !tbaa !17
  %call76 = call i64 @get_or_declare_test_fn(i64 %ctx75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 0), !dbg !201
  %get_pass_fn = alloca i64, align 8, !dbg !201
  store i64 %call76, ptr %get_pass_fn, align 8, !dbg !201
    #dbg_declare(ptr %get_pass_fn, !97, !DIExpression(), !202)
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !203, !tbaa !17
  %call78 = call i64 @get_or_declare_test_fn(i64 %ctx77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 0), !dbg !203
  %get_fail_fn = alloca i64, align 8, !dbg !203
  store i64 %call78, ptr %get_fail_fn, align 8, !dbg !203
    #dbg_declare(ptr %get_fail_fn, !98, !DIExpression(), !204)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !205, !tbaa !17
  %call80 = call i64 @codegen_target_ty_size(i64 %ctx79), !dbg !205
  %call81 = call i64 @LLVMFunctionType(i64 %call80, i64 0, i64 0, i64 0), !dbg !205
  %get_count_ty = alloca i64, align 8, !dbg !205
  store i64 %call81, ptr %get_count_ty, align 8, !dbg !205
    #dbg_declare(ptr %get_count_ty, !99, !DIExpression(), !206)
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !207, !tbaa !17
  %call83 = call i64 @get_or_declare_test_fn(i64 %ctx82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 1), !dbg !207
  %i64_to_str_fn = alloca i64, align 8, !dbg !207
  store i64 %call83, ptr %i64_to_str_fn, align 8, !dbg !207
    #dbg_declare(ptr %i64_to_str_fn, !100, !DIExpression(), !208)
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !209, !tbaa !17
  %call85 = call i64 @codegen_target_ty_size(i64 %ctx84), !dbg !209
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !209, !tbaa !17
  %call87 = call i64 @codegen_target_ty_size(i64 %ctx86), !dbg !209
  %call88 = call i64 @vela_make_fn_type_i64(i64 %call85, i64 %call87, i64 1, i64 0), !dbg !209
  %i64_to_str_ty = alloca i64, align 8, !dbg !209
  store i64 %call88, ptr %i64_to_str_ty, align 8, !dbg !209
    #dbg_declare(ptr %i64_to_str_ty, !101, !DIExpression(), !210)
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !17
  %call90 = call i64 @get_or_declare_test_fn(i64 %ctx89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 2), !dbg !211
  %concat_fn = alloca i64, align 8, !dbg !211
  store i64 %call90, ptr %concat_fn, align 8, !dbg !211
    #dbg_declare(ptr %concat_fn, !102, !DIExpression(), !212)
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !17
  %call92 = call i64 @codegen_target_ty_size(i64 %ctx91), !dbg !213
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !17
  %call94 = call i64 @codegen_target_ty_size(i64 %ctx93), !dbg !213
  %call95 = call i64 @vela_make_fn_type_i64(i64 %call92, i64 %call94, i64 2, i64 0), !dbg !213
  %concat_ty = alloca i64, align 8, !dbg !213
  store i64 %call95, ptr %concat_ty, align 8, !dbg !213
    #dbg_declare(ptr %concat_ty, !103, !DIExpression(), !214)
  %emit_count96 = load i64, ptr %emit_count, align 8, !dbg !215, !tbaa !17
  %call97 = call i64 @i64_to_string(i64 %emit_count96), !dbg !215
  %count_str = alloca i64, align 8, !dbg !215
  store i64 %call97, ptr %count_str, align 8, !dbg !215
    #dbg_declare(ptr %count_str, !104, !DIExpression(), !216)
  %call98 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %call97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !217
  %header_text = alloca i64, align 8, !dbg !217
  store i64 %call98, ptr %header_text, align 8, !dbg !217
    #dbg_declare(ptr %header_text, !105, !DIExpression(), !218)
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !219, !tbaa !17
  %s.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !219
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 2, !dbg !219
  %builder102 = load i64, ptr %field101, align 8, !dbg !219
  %call103 = call i64 @LLVMBuildGlobalStringPtr(i64 %builder102, i64 %call98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !219
  %header = alloca i64, align 8, !dbg !219
  store i64 %call103, ptr %header, align 8, !dbg !219
    #dbg_declare(ptr %header, !106, !DIExpression(), !220)
  %puts_args = alloca i64, align 8, !dbg !221
  %call104 = call i64 @List.new(), !dbg !221
  store i64 %call104, ptr %puts_args, align 8, !dbg !221, !tbaa !17
    #dbg_declare(ptr %puts_args, !107, !DIExpression(), !222)
  %puts_args105 = load i64, ptr %puts_args, align 8, !dbg !221, !tbaa !17
  %call106 = call i64 @List.push(i64 %puts_args105, i64 %call103), !dbg !221
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !221, !tbaa !17
  %s.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !221
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !221
  %builder110 = load i64, ptr %field109, align 8, !dbg !221
  %puts_args111 = load i64, ptr %puts_args, align 8, !dbg !221, !tbaa !17
  %call112 = call i64 @vela_build_call(i64 %builder110, i64 %call50, i64 %call45, i64 %puts_args111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !221
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !17
  %s.ptr114 = inttoptr i64 %ctx113 to ptr, !dbg !223
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 2, !dbg !223
  %builder116 = load i64, ptr %field115, align 8, !dbg !223
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !17
  %call118 = call i64 @codegen_target_ty_size(i64 %ctx117), !dbg !223
  %call119 = call i64 @LLVMBuildAlloca(i64 %builder116, i64 %call118, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !223
  %fail_alloca = alloca i64, align 8, !dbg !223
  store i64 %call119, ptr %fail_alloca, align 8, !dbg !223
    #dbg_declare(ptr %fail_alloca, !108, !DIExpression(), !224)
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !17
  %s.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !223
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 2, !dbg !223
  %builder123 = load i64, ptr %field122, align 8, !dbg !223
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !17
  %call125 = call i64 @codegen_target_ty_size(i64 %ctx124), !dbg !223
  %call126 = call i64 @LLVMConstInt(i64 %call125, i64 0, i64 0), !dbg !223
  %call127 = call i64 @LLVMBuildStore(i64 %builder123, i64 %call126, i64 %call119), !dbg !223
  %i128 = alloca i64, align 8, !dbg !225
  store i64 0, ptr %i128, align 8, !dbg !225
  br label %for.cond129, !dbg !225

then13:                                           ; preds = %for.body
  %emit_count16 = load i64, ptr %emit_count, align 8, !dbg !169, !tbaa !17
  %add = add i64 %emit_count16, 1, !dbg !169
  store i64 %add, ptr %emit_count, align 8, !dbg !169, !tbaa !17
  br label %merge15, !dbg !169

else14:                                           ; preds = %for.body
  br label %merge15, !dbg !169

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ %add, %then13 ], [ 0, %else14 ], !dbg !169
  br label %for.inc, !dbg !169

for.cond129:                                      ; preds = %for.inc131, %for.end
  %i133 = load i64, ptr %i128, align 8, !dbg !225
  %cmp134 = icmp slt i64 %i133, %call, !dbg !225
  br i1 %cmp134, label %for.body130, label %for.end132, !dbg !225

for.body130:                                      ; preds = %for.cond129
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !17
  %s.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !226
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 72, !dbg !226
  %test_names138 = load i64, ptr %field137, align 8, !dbg !226
  %i139 = load i64, ptr %i128, align 8, !dbg !226, !tbaa !17
  %idx140 = call i64 @List.__index(i64 %test_names138, i64 %i139), !dbg !226
  %test_name = alloca i64, align 8, !dbg !226
  store i64 %idx140, ptr %test_name, align 8, !dbg !226
    #dbg_declare(ptr %test_name, !109, !DIExpression(), !227)
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !17
  %s.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !228
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 73, !dbg !228
  %test_fn_names = load i64, ptr %field143, align 8, !dbg !228
  %i144 = load i64, ptr %i128, align 8, !dbg !228, !tbaa !17
  %idx145 = call i64 @List.__index(i64 %test_fn_names, i64 %i144), !dbg !228
  %test_fn_name = alloca i64, align 8, !dbg !228
  store i64 %idx145, ptr %test_fn_name, align 8, !dbg !228
    #dbg_declare(ptr %test_fn_name, !110, !DIExpression(), !229)
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !17
  %s.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !230
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 71, !dbg !230
  %test_filter149 = load i64, ptr %field148, align 8, !dbg !230
  %call150 = call i64 @test_should_emit(i64 %test_filter149, i64 %idx140), !dbg !230
  %should_emit = alloca i64, align 8, !dbg !230
  store i64 %call150, ptr %should_emit, align 8, !dbg !230
    #dbg_declare(ptr %should_emit, !111, !DIExpression(), !231)
  %cond151 = trunc i64 %call150 to i1, !dbg !230
  br i1 %cond151, label %then152, label %else153, !dbg !230

for.inc131:                                       ; preds = %merge154
  %i.cur336 = load i64, ptr %i128, align 8, !dbg !232
  %i.next337 = add i64 %i.cur336, 1, !dbg !232
  store i64 %i.next337, ptr %i128, align 8, !dbg !232
  br label %for.cond129, !dbg !232

for.end132:                                       ; preds = %for.cond129
  %no_args5 = alloca i64, align 8, !dbg !233
  %call338 = call i64 @List.new(), !dbg !233
  store i64 %call338, ptr %no_args5, align 8, !dbg !233, !tbaa !17
    #dbg_declare(ptr %no_args5, !138, !DIExpression(), !234)
  %ctx339 = load i64, ptr %ctx, align 8, !dbg !235, !tbaa !17
  %s.ptr340 = inttoptr i64 %ctx339 to ptr, !dbg !235
  %field341 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr340, i32 0, i32 2, !dbg !235
  %builder342 = load i64, ptr %field341, align 8, !dbg !235
  %no_args5343 = load i64, ptr %no_args5, align 8, !dbg !235, !tbaa !17
  %call344 = call i64 @vela_build_call(i64 %builder342, i64 %call81, i64 %call76, i64 %no_args5343, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !235
  %pass_count = alloca i64, align 8, !dbg !235
  store i64 %call344, ptr %pass_count, align 8, !dbg !235
    #dbg_declare(ptr %pass_count, !139, !DIExpression(), !236)
  %no_args6 = alloca i64, align 8, !dbg !237
  %call345 = call i64 @List.new(), !dbg !237
  store i64 %call345, ptr %no_args6, align 8, !dbg !237, !tbaa !17
    #dbg_declare(ptr %no_args6, !140, !DIExpression(), !238)
  %ctx346 = load i64, ptr %ctx, align 8, !dbg !239, !tbaa !17
  %s.ptr347 = inttoptr i64 %ctx346 to ptr, !dbg !239
  %field348 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr347, i32 0, i32 2, !dbg !239
  %builder349 = load i64, ptr %field348, align 8, !dbg !239
  %no_args6350 = load i64, ptr %no_args6, align 8, !dbg !239, !tbaa !17
  %call351 = call i64 @vela_build_call(i64 %builder349, i64 %call81, i64 %call78, i64 %no_args6350, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !239
  %fail_count_val = alloca i64, align 8, !dbg !239
  store i64 %call351, ptr %fail_count_val, align 8, !dbg !239
    #dbg_declare(ptr %fail_count_val, !141, !DIExpression(), !240)
  %pc_args = alloca i64, align 8, !dbg !241
  %call352 = call i64 @List.new(), !dbg !241
  store i64 %call352, ptr %pc_args, align 8, !dbg !241, !tbaa !17
    #dbg_declare(ptr %pc_args, !142, !DIExpression(), !242)
  %pc_args353 = load i64, ptr %pc_args, align 8, !dbg !241, !tbaa !17
  %call354 = call i64 @List.push(i64 %pc_args353, i64 %call344), !dbg !241
  %ctx355 = load i64, ptr %ctx, align 8, !dbg !243, !tbaa !17
  %s.ptr356 = inttoptr i64 %ctx355 to ptr, !dbg !243
  %field357 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr356, i32 0, i32 2, !dbg !243
  %builder358 = load i64, ptr %field357, align 8, !dbg !243
  %pc_args359 = load i64, ptr %pc_args, align 8, !dbg !243, !tbaa !17
  %call360 = call i64 @vela_build_call(i64 %builder358, i64 %call88, i64 %call83, i64 %pc_args359, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !243
  %pass_str = alloca i64, align 8, !dbg !243
  store i64 %call360, ptr %pass_str, align 8, !dbg !243
    #dbg_declare(ptr %pass_str, !143, !DIExpression(), !244)
  %fc_args = alloca i64, align 8, !dbg !245
  %call361 = call i64 @List.new(), !dbg !245
  store i64 %call361, ptr %fc_args, align 8, !dbg !245, !tbaa !17
    #dbg_declare(ptr %fc_args, !144, !DIExpression(), !246)
  %fc_args362 = load i64, ptr %fc_args, align 8, !dbg !245, !tbaa !17
  %call363 = call i64 @List.push(i64 %fc_args362, i64 %call351), !dbg !245
  %ctx364 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !17
  %s.ptr365 = inttoptr i64 %ctx364 to ptr, !dbg !247
  %field366 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr365, i32 0, i32 2, !dbg !247
  %builder367 = load i64, ptr %field366, align 8, !dbg !247
  %fc_args368 = load i64, ptr %fc_args, align 8, !dbg !247, !tbaa !17
  %call369 = call i64 @vela_build_call(i64 %builder367, i64 %call88, i64 %call83, i64 %fc_args368, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !247
  %fail_str = alloca i64, align 8, !dbg !247
  store i64 %call369, ptr %fail_str, align 8, !dbg !247
    #dbg_declare(ptr %fail_str, !145, !DIExpression(), !248)
  %ctx370 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !17
  %s.ptr371 = inttoptr i64 %ctx370 to ptr, !dbg !249
  %field372 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr371, i32 0, i32 0, !dbg !249
  %llvm_ctx373 = load i64, ptr %field372, align 8, !dbg !249
  %ctx374 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !17
  %s.ptr375 = inttoptr i64 %ctx374 to ptr, !dbg !249
  %field376 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr375, i32 0, i32 1, !dbg !249
  %module377 = load i64, ptr %field376, align 8, !dbg !249
  %ctx378 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !17
  %s.ptr379 = inttoptr i64 %ctx378 to ptr, !dbg !249
  %field380 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr379, i32 0, i32 2, !dbg !249
  %builder381 = load i64, ptr %field380, align 8, !dbg !249
  %call382 = call i64 @vela_make_lps_global(i64 %llvm_ctx373, i64 %module377, i64 %builder381, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 8), !dbg !249
  %summary_prefix = alloca i64, align 8, !dbg !249
  store i64 %call382, ptr %summary_prefix, align 8, !dbg !249
    #dbg_declare(ptr %summary_prefix, !146, !DIExpression(), !250)
  %c1_args = alloca i64, align 8, !dbg !251
  %call383 = call i64 @List.new(), !dbg !251
  store i64 %call383, ptr %c1_args, align 8, !dbg !251, !tbaa !17
    #dbg_declare(ptr %c1_args, !147, !DIExpression(), !252)
  %c1_args384 = load i64, ptr %c1_args, align 8, !dbg !251, !tbaa !17
  %call385 = call i64 @List.push(i64 %c1_args384, i64 %call382), !dbg !251
  %c1_args386 = load i64, ptr %c1_args, align 8, !dbg !251, !tbaa !17
  %call387 = call i64 @List.push(i64 %c1_args386, i64 %call360), !dbg !251
  %ctx388 = load i64, ptr %ctx, align 8, !dbg !253, !tbaa !17
  %s.ptr389 = inttoptr i64 %ctx388 to ptr, !dbg !253
  %field390 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr389, i32 0, i32 2, !dbg !253
  %builder391 = load i64, ptr %field390, align 8, !dbg !253
  %c1_args392 = load i64, ptr %c1_args, align 8, !dbg !253, !tbaa !17
  %call393 = call i64 @vela_build_call(i64 %builder391, i64 %call95, i64 %call90, i64 %c1_args392, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !253
  %s1 = alloca i64, align 8, !dbg !253
  store i64 %call393, ptr %s1, align 8, !dbg !253
    #dbg_declare(ptr %s1, !148, !DIExpression(), !254)
  %ctx394 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !17
  %s.ptr395 = inttoptr i64 %ctx394 to ptr, !dbg !255
  %field396 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr395, i32 0, i32 0, !dbg !255
  %llvm_ctx397 = load i64, ptr %field396, align 8, !dbg !255
  %ctx398 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !17
  %s.ptr399 = inttoptr i64 %ctx398 to ptr, !dbg !255
  %field400 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr399, i32 0, i32 1, !dbg !255
  %module401 = load i64, ptr %field400, align 8, !dbg !255
  %ctx402 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !17
  %s.ptr403 = inttoptr i64 %ctx402 to ptr, !dbg !255
  %field404 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr403, i32 0, i32 2, !dbg !255
  %builder405 = load i64, ptr %field404, align 8, !dbg !255
  %call406 = call i64 @vela_make_lps_global(i64 %llvm_ctx397, i64 %module401, i64 %builder405, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 10), !dbg !255
  %mid = alloca i64, align 8, !dbg !255
  store i64 %call406, ptr %mid, align 8, !dbg !255
    #dbg_declare(ptr %mid, !149, !DIExpression(), !256)
  %c2_args = alloca i64, align 8, !dbg !257
  %call407 = call i64 @List.new(), !dbg !257
  store i64 %call407, ptr %c2_args, align 8, !dbg !257, !tbaa !17
    #dbg_declare(ptr %c2_args, !150, !DIExpression(), !258)
  %c2_args408 = load i64, ptr %c2_args, align 8, !dbg !257, !tbaa !17
  %call409 = call i64 @List.push(i64 %c2_args408, i64 %call393), !dbg !257
  %c2_args410 = load i64, ptr %c2_args, align 8, !dbg !257, !tbaa !17
  %call411 = call i64 @List.push(i64 %c2_args410, i64 %call406), !dbg !257
  %ctx412 = load i64, ptr %ctx, align 8, !dbg !259, !tbaa !17
  %s.ptr413 = inttoptr i64 %ctx412 to ptr, !dbg !259
  %field414 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr413, i32 0, i32 2, !dbg !259
  %builder415 = load i64, ptr %field414, align 8, !dbg !259
  %c2_args416 = load i64, ptr %c2_args, align 8, !dbg !259, !tbaa !17
  %call417 = call i64 @vela_build_call(i64 %builder415, i64 %call95, i64 %call90, i64 %c2_args416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !259
  %s2 = alloca i64, align 8, !dbg !259
  store i64 %call417, ptr %s2, align 8, !dbg !259
    #dbg_declare(ptr %s2, !151, !DIExpression(), !260)
  %c3_args = alloca i64, align 8, !dbg !261
  %call418 = call i64 @List.new(), !dbg !261
  store i64 %call418, ptr %c3_args, align 8, !dbg !261, !tbaa !17
    #dbg_declare(ptr %c3_args, !152, !DIExpression(), !262)
  %c3_args419 = load i64, ptr %c3_args, align 8, !dbg !261, !tbaa !17
  %call420 = call i64 @List.push(i64 %c3_args419, i64 %call417), !dbg !261
  %c3_args421 = load i64, ptr %c3_args, align 8, !dbg !261, !tbaa !17
  %call422 = call i64 @List.push(i64 %c3_args421, i64 %call369), !dbg !261
  %ctx423 = load i64, ptr %ctx, align 8, !dbg !263, !tbaa !17
  %s.ptr424 = inttoptr i64 %ctx423 to ptr, !dbg !263
  %field425 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr424, i32 0, i32 2, !dbg !263
  %builder426 = load i64, ptr %field425, align 8, !dbg !263
  %c3_args427 = load i64, ptr %c3_args, align 8, !dbg !263, !tbaa !17
  %call428 = call i64 @vela_build_call(i64 %builder426, i64 %call95, i64 %call90, i64 %c3_args427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !263
  %summary = alloca i64, align 8, !dbg !263
  store i64 %call428, ptr %summary, align 8, !dbg !263
    #dbg_declare(ptr %summary, !153, !DIExpression(), !264)
  %ctx429 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !17
  %call430 = call i64 @get_or_declare_test_fn(i64 %ctx429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 1), !dbg !265
  %raw_cstr_fn = alloca i64, align 8, !dbg !265
  store i64 %call430, ptr %raw_cstr_fn, align 8, !dbg !265
    #dbg_declare(ptr %raw_cstr_fn, !154, !DIExpression(), !266)
  %ctx431 = load i64, ptr %ctx, align 8, !dbg !267, !tbaa !17
  %call432 = call i64 @codegen_target_ty_size(i64 %ctx431), !dbg !267
  %ctx433 = load i64, ptr %ctx, align 8, !dbg !267, !tbaa !17
  %call434 = call i64 @codegen_target_ty_size(i64 %ctx433), !dbg !267
  %call435 = call i64 @vela_make_fn_type_i64(i64 %call432, i64 %call434, i64 1, i64 0), !dbg !267
  %raw_cstr_ty = alloca i64, align 8, !dbg !267
  store i64 %call435, ptr %raw_cstr_ty, align 8, !dbg !267
    #dbg_declare(ptr %raw_cstr_ty, !155, !DIExpression(), !268)
  %raw_args = alloca i64, align 8, !dbg !269
  %call436 = call i64 @List.new(), !dbg !269
  store i64 %call436, ptr %raw_args, align 8, !dbg !269, !tbaa !17
    #dbg_declare(ptr %raw_args, !156, !DIExpression(), !270)
  %raw_args437 = load i64, ptr %raw_args, align 8, !dbg !269, !tbaa !17
  %call438 = call i64 @List.push(i64 %raw_args437, i64 %call428), !dbg !269
  %ctx439 = load i64, ptr %ctx, align 8, !dbg !271, !tbaa !17
  %s.ptr440 = inttoptr i64 %ctx439 to ptr, !dbg !271
  %field441 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr440, i32 0, i32 2, !dbg !271
  %builder442 = load i64, ptr %field441, align 8, !dbg !271
  %raw_args443 = load i64, ptr %raw_args, align 8, !dbg !271, !tbaa !17
  %call444 = call i64 @vela_build_call(i64 %builder442, i64 %call435, i64 %call430, i64 %raw_args443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !271
  %summary_cstr = alloca i64, align 8, !dbg !271
  store i64 %call444, ptr %summary_cstr, align 8, !dbg !271
    #dbg_declare(ptr %summary_cstr, !157, !DIExpression(), !272)
  %sum_args = alloca i64, align 8, !dbg !273
  %call445 = call i64 @List.new(), !dbg !273
  store i64 %call445, ptr %sum_args, align 8, !dbg !273, !tbaa !17
    #dbg_declare(ptr %sum_args, !158, !DIExpression(), !274)
  %sum_args446 = load i64, ptr %sum_args, align 8, !dbg !273, !tbaa !17
  %call447 = call i64 @List.push(i64 %sum_args446, i64 %call444), !dbg !273
  %ctx448 = load i64, ptr %ctx, align 8, !dbg !273, !tbaa !17
  %s.ptr449 = inttoptr i64 %ctx448 to ptr, !dbg !273
  %field450 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr449, i32 0, i32 2, !dbg !273
  %builder451 = load i64, ptr %field450, align 8, !dbg !273
  %sum_args452 = load i64, ptr %sum_args, align 8, !dbg !273, !tbaa !17
  %call453 = call i64 @vela_build_call(i64 %builder451, i64 %call50, i64 %call45, i64 %sum_args452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !273
  %ctx454 = load i64, ptr %ctx, align 8, !dbg !275, !tbaa !17
  %s.ptr455 = inttoptr i64 %ctx454 to ptr, !dbg !275
  %field456 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr455, i32 0, i32 2, !dbg !275
  %builder457 = load i64, ptr %field456, align 8, !dbg !275
  %ctx458 = load i64, ptr %ctx, align 8, !dbg !275, !tbaa !17
  %call459 = call i64 @codegen_target_ty_size(i64 %ctx458), !dbg !275
  %call460 = call i64 @LLVMBuildLoad2(i64 %builder457, i64 %call459, i64 %call119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !275
  %final_fail = alloca i64, align 8, !dbg !275
  store i64 %call460, ptr %final_fail, align 8, !dbg !275
    #dbg_declare(ptr %final_fail, !159, !DIExpression(), !276)
  %ctx461 = load i64, ptr %ctx, align 8, !dbg !277, !tbaa !17
  %s.ptr462 = inttoptr i64 %ctx461 to ptr, !dbg !277
  %field463 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr462, i32 0, i32 2, !dbg !277
  %builder464 = load i64, ptr %field463, align 8, !dbg !277
  %ctx465 = load i64, ptr %ctx, align 8, !dbg !277, !tbaa !17
  %call466 = call i64 @codegen_target_ty_size(i64 %ctx465), !dbg !277
  %call467 = call i64 @LLVMConstInt(i64 %call466, i64 0, i64 0), !dbg !277
  %call468 = call i64 @LLVMBuildICmp(i64 %builder464, i64 33, i64 %call460, i64 %call467, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !277
  %has_fail = alloca i64, align 8, !dbg !277
  store i64 %call468, ptr %has_fail, align 8, !dbg !277
    #dbg_declare(ptr %has_fail, !160, !DIExpression(), !278)
  %ctx469 = load i64, ptr %ctx, align 8, !dbg !279, !tbaa !17
  %s.ptr470 = inttoptr i64 %ctx469 to ptr, !dbg !279
  %field471 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr470, i32 0, i32 0, !dbg !279
  %llvm_ctx472 = load i64, ptr %field471, align 8, !dbg !279
  %call473 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx472, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !279
  %ret_fail_bb = alloca i64, align 8, !dbg !279
  store i64 %call473, ptr %ret_fail_bb, align 8, !dbg !279
    #dbg_declare(ptr %ret_fail_bb, !161, !DIExpression(), !280)
  %ctx474 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !17
  %s.ptr475 = inttoptr i64 %ctx474 to ptr, !dbg !281
  %field476 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr475, i32 0, i32 0, !dbg !281
  %llvm_ctx477 = load i64, ptr %field476, align 8, !dbg !281
  %call478 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx477, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !281
  %ret_pass_bb = alloca i64, align 8, !dbg !281
  store i64 %call478, ptr %ret_pass_bb, align 8, !dbg !281
    #dbg_declare(ptr %ret_pass_bb, !162, !DIExpression(), !282)
  %ctx479 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !17
  %s.ptr480 = inttoptr i64 %ctx479 to ptr, !dbg !281
  %field481 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr480, i32 0, i32 2, !dbg !281
  %builder482 = load i64, ptr %field481, align 8, !dbg !281
  %call483 = call i64 @LLVMBuildCondBr(i64 %builder482, i64 %call468, i64 %call473, i64 %call478), !dbg !281
  %ctx484 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !17
  %s.ptr485 = inttoptr i64 %ctx484 to ptr, !dbg !281
  %field486 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr485, i32 0, i32 2, !dbg !281
  %builder487 = load i64, ptr %field486, align 8, !dbg !281
  %call488 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder487, i64 %call473), !dbg !281
  %ctx489 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !17
  %s.ptr490 = inttoptr i64 %ctx489 to ptr, !dbg !281
  %field491 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr490, i32 0, i32 2, !dbg !281
  %builder492 = load i64, ptr %field491, align 8, !dbg !281
  %ctx493 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !17
  %call494 = call i64 @codegen_target_ty_size(i64 %ctx493), !dbg !281
  %call495 = call i64 @LLVMConstInt(i64 %call494, i64 1, i64 0), !dbg !281
  %call496 = call i64 @LLVMBuildRet(i64 %builder492, i64 %call495), !dbg !281
  %ctx497 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !17
  %s.ptr498 = inttoptr i64 %ctx497 to ptr, !dbg !281
  %field499 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr498, i32 0, i32 2, !dbg !281
  %builder500 = load i64, ptr %field499, align 8, !dbg !281
  %call501 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder500, i64 %call478), !dbg !281
  %ctx502 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !17
  %s.ptr503 = inttoptr i64 %ctx502 to ptr, !dbg !281
  %field504 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr503, i32 0, i32 2, !dbg !281
  %builder505 = load i64, ptr %field504, align 8, !dbg !281
  %ctx506 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !17
  %call507 = call i64 @codegen_target_ty_size(i64 %ctx506), !dbg !281
  %call508 = call i64 @LLVMConstInt(i64 %call507, i64 0, i64 0), !dbg !281
  %call509 = call i64 @LLVMBuildRet(i64 %builder505, i64 %call508), !dbg !281
  %ctx510 = load i64, ptr %ctx, align 8, !dbg !283, !tbaa !17
  %s.ptr511 = inttoptr i64 %ctx510 to ptr, !dbg !283
  %field512 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr511, i32 0, i32 22, !dbg !283
  store i64 %current_fn, ptr %field512, align 8, !dbg !283
  ret i64 %current_fn, !dbg !283

then152:                                          ; preds = %for.body130
  %no_args = alloca i64, align 8, !dbg !284
  %call155 = call i64 @List.new(), !dbg !284
  store i64 %call155, ptr %no_args, align 8, !dbg !284, !tbaa !17
    #dbg_declare(ptr %no_args, !112, !DIExpression(), !285)
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !284, !tbaa !17
  %s.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !284
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 2, !dbg !284
  %builder159 = load i64, ptr %field158, align 8, !dbg !284
  %no_args160 = load i64, ptr %no_args, align 8, !dbg !284, !tbaa !17
  %call161 = call i64 @vela_build_call(i64 %builder159, i64 %call55, i64 %call52, i64 %no_args160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !284
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !286, !tbaa !17
  %s.ptr163 = inttoptr i64 %ctx162 to ptr, !dbg !286
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 2, !dbg !286
  %builder165 = load i64, ptr %field164, align 8, !dbg !286
  %call166 = call i64 @LLVMBuildGlobalStringPtr(i64 %builder165, i64 %idx140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !286
  %name_ptr = alloca i64, align 8, !dbg !286
  store i64 %call166, ptr %name_ptr, align 8, !dbg !286
    #dbg_declare(ptr %name_ptr, !113, !DIExpression(), !287)
  %name_args = alloca i64, align 8, !dbg !288
  %call167 = call i64 @List.new(), !dbg !288
  store i64 %call167, ptr %name_args, align 8, !dbg !288, !tbaa !17
    #dbg_declare(ptr %name_args, !114, !DIExpression(), !289)
  %name_args168 = load i64, ptr %name_args, align 8, !dbg !288, !tbaa !17
  %call169 = call i64 @List.push(i64 %name_args168, i64 %call166), !dbg !288
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !288, !tbaa !17
  %s.ptr171 = inttoptr i64 %ctx170 to ptr, !dbg !288
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 2, !dbg !288
  %builder173 = load i64, ptr %field172, align 8, !dbg !288
  %name_args174 = load i64, ptr %name_args, align 8, !dbg !288, !tbaa !17
  %call175 = call i64 @vela_build_call(i64 %builder173, i64 %call62, i64 %call57, i64 %name_args174, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !288
  %call176 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %idx140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !290
  %test_label = alloca i64, align 8, !dbg !290
  store i64 %call176, ptr %test_label, align 8, !dbg !290
    #dbg_declare(ptr %test_label, !115, !DIExpression(), !291)
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !292, !tbaa !17
  %s.ptr178 = inttoptr i64 %ctx177 to ptr, !dbg !292
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 2, !dbg !292
  %builder180 = load i64, ptr %field179, align 8, !dbg !292
  %call181 = call i64 @LLVMBuildGlobalStringPtr(i64 %builder180, i64 %call176, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !292
  %label_ptr = alloca i64, align 8, !dbg !292
  store i64 %call181, ptr %label_ptr, align 8, !dbg !292
    #dbg_declare(ptr %label_ptr, !116, !DIExpression(), !293)
  %label_args = alloca i64, align 8, !dbg !294
  %call182 = call i64 @List.new(), !dbg !294
  store i64 %call182, ptr %label_args, align 8, !dbg !294, !tbaa !17
    #dbg_declare(ptr %label_args, !117, !DIExpression(), !295)
  %label_args183 = load i64, ptr %label_args, align 8, !dbg !294, !tbaa !17
  %call184 = call i64 @List.push(i64 %label_args183, i64 %call181), !dbg !294
  %ctx185 = load i64, ptr %ctx, align 8, !dbg !294, !tbaa !17
  %s.ptr186 = inttoptr i64 %ctx185 to ptr, !dbg !294
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 2, !dbg !294
  %builder188 = load i64, ptr %field187, align 8, !dbg !294
  %label_args189 = load i64, ptr %label_args, align 8, !dbg !294, !tbaa !17
  %call190 = call i64 @vela_build_call(i64 %builder188, i64 %call50, i64 %call45, i64 %label_args189, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !294
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !296, !tbaa !17
  %s.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !296
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr192, i32 0, i32 1, !dbg !296
  %module194 = load i64, ptr %field193, align 8, !dbg !296
  %call195 = call i64 @LLVMGetNamedFunction(i64 %module194, i64 %idx145), !dbg !296
  %test_fn = alloca i64, align 8, !dbg !296
  store i64 %call195, ptr %test_fn, align 8, !dbg !296
    #dbg_declare(ptr %test_fn, !118, !DIExpression(), !297)
  %ne = icmp ne i64 %call195, 0, !dbg !296
  %ne.i64 = zext i1 %ne to i64, !dbg !296
  %cond196 = trunc i64 %ne.i64 to i1, !dbg !296
  br i1 %cond196, label %then197, label %else198, !dbg !296

else153:                                          ; preds = %for.body130
  br label %merge154, !dbg !232

merge154:                                         ; preds = %else153, %merge199
  %ifval335 = phi i64 [ %call334, %merge199 ], [ 0, %else153 ], !dbg !232
  br label %for.inc131, !dbg !232

then197:                                          ; preds = %then152
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !298, !tbaa !17
  %call201 = call i64 @codegen_target_ty_size(i64 %ctx200), !dbg !298
  %call202 = call i64 @LLVMFunctionType(i64 %call201, i64 0, i64 0, i64 0), !dbg !298
  %test_fn_ty = alloca i64, align 8, !dbg !298
  store i64 %call202, ptr %test_fn_ty, align 8, !dbg !298
    #dbg_declare(ptr %test_fn_ty, !119, !DIExpression(), !299)
  %test_args = alloca i64, align 8, !dbg !300
  %call203 = call i64 @List.new(), !dbg !300
  store i64 %call203, ptr %test_args, align 8, !dbg !300, !tbaa !17
    #dbg_declare(ptr %test_args, !120, !DIExpression(), !301)
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !300, !tbaa !17
  %s.ptr205 = inttoptr i64 %ctx204 to ptr, !dbg !300
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 2, !dbg !300
  %builder207 = load i64, ptr %field206, align 8, !dbg !300
  %test_args208 = load i64, ptr %test_args, align 8, !dbg !300, !tbaa !17
  %call209 = call i64 @vela_build_call(i64 %builder207, i64 %call202, i64 %call195, i64 %test_args208, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !300
  br label %merge199, !dbg !300

else198:                                          ; preds = %then152
  br label %merge199, !dbg !300

merge199:                                         ; preds = %else198, %then197
  %ifval210 = phi i64 [ %call209, %then197 ], [ 0, %else198 ], !dbg !300
  %no_args2 = alloca i64, align 8, !dbg !302
  %call211 = call i64 @List.new(), !dbg !302
  store i64 %call211, ptr %no_args2, align 8, !dbg !302, !tbaa !17
    #dbg_declare(ptr %no_args2, !121, !DIExpression(), !303)
  %ctx212 = load i64, ptr %ctx, align 8, !dbg !304, !tbaa !17
  %s.ptr213 = inttoptr i64 %ctx212 to ptr, !dbg !304
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr213, i32 0, i32 2, !dbg !304
  %builder215 = load i64, ptr %field214, align 8, !dbg !304
  %no_args2216 = load i64, ptr %no_args2, align 8, !dbg !304, !tbaa !17
  %call217 = call i64 @vela_build_call(i64 %builder215, i64 %call67, i64 %call64, i64 %no_args2216, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !304
  %failed = alloca i64, align 8, !dbg !304
  store i64 %call217, ptr %failed, align 8, !dbg !304
    #dbg_declare(ptr %failed, !122, !DIExpression(), !305)
  %ctx218 = load i64, ptr %ctx, align 8, !dbg !306, !tbaa !17
  %s.ptr219 = inttoptr i64 %ctx218 to ptr, !dbg !306
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr219, i32 0, i32 2, !dbg !306
  %builder221 = load i64, ptr %field220, align 8, !dbg !306
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !306, !tbaa !17
  %call223 = call i64 @codegen_target_ty_size(i64 %ctx222), !dbg !306
  %call224 = call i64 @LLVMConstInt(i64 %call223, i64 0, i64 0), !dbg !306
  %call225 = call i64 @LLVMBuildICmp(i64 %builder221, i64 33, i64 %call217, i64 %call224, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !306
  %is_fail = alloca i64, align 8, !dbg !306
  store i64 %call225, ptr %is_fail, align 8, !dbg !306
    #dbg_declare(ptr %is_fail, !123, !DIExpression(), !307)
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !17
  %s.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !308
  %field228 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr227, i32 0, i32 0, !dbg !308
  %llvm_ctx229 = load i64, ptr %field228, align 8, !dbg !308
  %call230 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx229, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !308
  %fail_bb = alloca i64, align 8, !dbg !308
  store i64 %call230, ptr %fail_bb, align 8, !dbg !308
    #dbg_declare(ptr %fail_bb, !124, !DIExpression(), !309)
  %ctx231 = load i64, ptr %ctx, align 8, !dbg !310, !tbaa !17
  %s.ptr232 = inttoptr i64 %ctx231 to ptr, !dbg !310
  %field233 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr232, i32 0, i32 0, !dbg !310
  %llvm_ctx234 = load i64, ptr %field233, align 8, !dbg !310
  %call235 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx234, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !310
  %pass_bb = alloca i64, align 8, !dbg !310
  store i64 %call235, ptr %pass_bb, align 8, !dbg !310
    #dbg_declare(ptr %pass_bb, !125, !DIExpression(), !311)
  %ctx236 = load i64, ptr %ctx, align 8, !dbg !312, !tbaa !17
  %s.ptr237 = inttoptr i64 %ctx236 to ptr, !dbg !312
  %field238 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr237, i32 0, i32 0, !dbg !312
  %llvm_ctx239 = load i64, ptr %field238, align 8, !dbg !312
  %call240 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx239, i64 %call25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !312
  %cont_bb = alloca i64, align 8, !dbg !312
  store i64 %call240, ptr %cont_bb, align 8, !dbg !312
    #dbg_declare(ptr %cont_bb, !126, !DIExpression(), !313)
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !312, !tbaa !17
  %s.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !312
  %field243 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr242, i32 0, i32 2, !dbg !312
  %builder244 = load i64, ptr %field243, align 8, !dbg !312
  %call245 = call i64 @LLVMBuildCondBr(i64 %builder244, i64 %call225, i64 %call230, i64 %call235), !dbg !312
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !312, !tbaa !17
  %s.ptr247 = inttoptr i64 %ctx246 to ptr, !dbg !312
  %field248 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr247, i32 0, i32 2, !dbg !312
  %builder249 = load i64, ptr %field248, align 8, !dbg !312
  %call250 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder249, i64 %call230), !dbg !312
  %call251 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %idx140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !314
  %fail_msg = alloca i64, align 8, !dbg !314
  store i64 %call251, ptr %fail_msg, align 8, !dbg !314
    #dbg_declare(ptr %fail_msg, !127, !DIExpression(), !315)
  %ctx252 = load i64, ptr %ctx, align 8, !dbg !316, !tbaa !17
  %s.ptr253 = inttoptr i64 %ctx252 to ptr, !dbg !316
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 2, !dbg !316
  %builder255 = load i64, ptr %field254, align 8, !dbg !316
  %call256 = call i64 @LLVMBuildGlobalStringPtr(i64 %builder255, i64 %call251, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !316
  %fail_ptr = alloca i64, align 8, !dbg !316
  store i64 %call256, ptr %fail_ptr, align 8, !dbg !316
    #dbg_declare(ptr %fail_ptr, !128, !DIExpression(), !317)
  %fail_args = alloca i64, align 8, !dbg !318
  %call257 = call i64 @List.new(), !dbg !318
  store i64 %call257, ptr %fail_args, align 8, !dbg !318, !tbaa !17
    #dbg_declare(ptr %fail_args, !129, !DIExpression(), !319)
  %fail_args258 = load i64, ptr %fail_args, align 8, !dbg !318, !tbaa !17
  %call259 = call i64 @List.push(i64 %fail_args258, i64 %call256), !dbg !318
  %ctx260 = load i64, ptr %ctx, align 8, !dbg !318, !tbaa !17
  %s.ptr261 = inttoptr i64 %ctx260 to ptr, !dbg !318
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 2, !dbg !318
  %builder263 = load i64, ptr %field262, align 8, !dbg !318
  %fail_args264 = load i64, ptr %fail_args, align 8, !dbg !318, !tbaa !17
  %call265 = call i64 @vela_build_call(i64 %builder263, i64 %call50, i64 %call45, i64 %fail_args264, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !318
  %no_args3 = alloca i64, align 8, !dbg !320
  %call266 = call i64 @List.new(), !dbg !320
  store i64 %call266, ptr %no_args3, align 8, !dbg !320, !tbaa !17
    #dbg_declare(ptr %no_args3, !130, !DIExpression(), !321)
  %ctx267 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !17
  %s.ptr268 = inttoptr i64 %ctx267 to ptr, !dbg !320
  %field269 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr268, i32 0, i32 2, !dbg !320
  %builder270 = load i64, ptr %field269, align 8, !dbg !320
  %no_args3271 = load i64, ptr %no_args3, align 8, !dbg !320, !tbaa !17
  %call272 = call i64 @vela_build_call(i64 %builder270, i64 %call74, i64 %call71, i64 %no_args3271, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !320
  %ctx273 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !17
  %s.ptr274 = inttoptr i64 %ctx273 to ptr, !dbg !322
  %field275 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr274, i32 0, i32 2, !dbg !322
  %builder276 = load i64, ptr %field275, align 8, !dbg !322
  %ctx277 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !17
  %call278 = call i64 @codegen_target_ty_size(i64 %ctx277), !dbg !322
  %call279 = call i64 @LLVMBuildLoad2(i64 %builder276, i64 %call278, i64 %call119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !322
  %cur_fail = alloca i64, align 8, !dbg !322
  store i64 %call279, ptr %cur_fail, align 8, !dbg !322
    #dbg_declare(ptr %cur_fail, !131, !DIExpression(), !323)
  %ctx280 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !17
  %call281 = call i64 @codegen_target_ty_size(i64 %ctx280), !dbg !324
  %call282 = call i64 @LLVMConstInt(i64 %call281, i64 1, i64 0), !dbg !324
  %one = alloca i64, align 8, !dbg !324
  store i64 %call282, ptr %one, align 8, !dbg !324
    #dbg_declare(ptr %one, !132, !DIExpression(), !325)
  %ctx283 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !17
  %s.ptr284 = inttoptr i64 %ctx283 to ptr, !dbg !326
  %field285 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr284, i32 0, i32 2, !dbg !326
  %builder286 = load i64, ptr %field285, align 8, !dbg !326
  %call287 = call i64 @LLVMBuildAdd(i64 %builder286, i64 %call279, i64 %call282, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !326
  %new_fail = alloca i64, align 8, !dbg !326
  store i64 %call287, ptr %new_fail, align 8, !dbg !326
    #dbg_declare(ptr %new_fail, !133, !DIExpression(), !327)
  %ctx288 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !17
  %s.ptr289 = inttoptr i64 %ctx288 to ptr, !dbg !326
  %field290 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr289, i32 0, i32 2, !dbg !326
  %builder291 = load i64, ptr %field290, align 8, !dbg !326
  %call292 = call i64 @LLVMBuildStore(i64 %builder291, i64 %call287, i64 %call119), !dbg !326
  %ctx293 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !17
  %s.ptr294 = inttoptr i64 %ctx293 to ptr, !dbg !326
  %field295 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr294, i32 0, i32 2, !dbg !326
  %builder296 = load i64, ptr %field295, align 8, !dbg !326
  %call297 = call i64 @LLVMBuildBr(i64 %builder296, i64 %call240), !dbg !326
  %ctx298 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !17
  %s.ptr299 = inttoptr i64 %ctx298 to ptr, !dbg !326
  %field300 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr299, i32 0, i32 2, !dbg !326
  %builder301 = load i64, ptr %field300, align 8, !dbg !326
  %call302 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder301, i64 %call235), !dbg !326
  %call303 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %idx140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !328
  %pass_msg = alloca i64, align 8, !dbg !328
  store i64 %call303, ptr %pass_msg, align 8, !dbg !328
    #dbg_declare(ptr %pass_msg, !134, !DIExpression(), !329)
  %ctx304 = load i64, ptr %ctx, align 8, !dbg !330, !tbaa !17
  %s.ptr305 = inttoptr i64 %ctx304 to ptr, !dbg !330
  %field306 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr305, i32 0, i32 2, !dbg !330
  %builder307 = load i64, ptr %field306, align 8, !dbg !330
  %call308 = call i64 @LLVMBuildGlobalStringPtr(i64 %builder307, i64 %call303, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !330
  %pass_ptr = alloca i64, align 8, !dbg !330
  store i64 %call308, ptr %pass_ptr, align 8, !dbg !330
    #dbg_declare(ptr %pass_ptr, !135, !DIExpression(), !331)
  %pass_args = alloca i64, align 8, !dbg !332
  %call309 = call i64 @List.new(), !dbg !332
  store i64 %call309, ptr %pass_args, align 8, !dbg !332, !tbaa !17
    #dbg_declare(ptr %pass_args, !136, !DIExpression(), !333)
  %pass_args310 = load i64, ptr %pass_args, align 8, !dbg !332, !tbaa !17
  %call311 = call i64 @List.push(i64 %pass_args310, i64 %call308), !dbg !332
  %ctx312 = load i64, ptr %ctx, align 8, !dbg !332, !tbaa !17
  %s.ptr313 = inttoptr i64 %ctx312 to ptr, !dbg !332
  %field314 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr313, i32 0, i32 2, !dbg !332
  %builder315 = load i64, ptr %field314, align 8, !dbg !332
  %pass_args316 = load i64, ptr %pass_args, align 8, !dbg !332, !tbaa !17
  %call317 = call i64 @vela_build_call(i64 %builder315, i64 %call50, i64 %call45, i64 %pass_args316, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !332
  %no_args4 = alloca i64, align 8, !dbg !232
  %call318 = call i64 @List.new(), !dbg !232
  store i64 %call318, ptr %no_args4, align 8, !dbg !232, !tbaa !17
    #dbg_declare(ptr %no_args4, !137, !DIExpression(), !334)
  %ctx319 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !17
  %s.ptr320 = inttoptr i64 %ctx319 to ptr, !dbg !232
  %field321 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr320, i32 0, i32 2, !dbg !232
  %builder322 = load i64, ptr %field321, align 8, !dbg !232
  %no_args4323 = load i64, ptr %no_args4, align 8, !dbg !232, !tbaa !17
  %call324 = call i64 @vela_build_call(i64 %builder322, i64 %call74, i64 %call69, i64 %no_args4323, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !232
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !17
  %s.ptr326 = inttoptr i64 %ctx325 to ptr, !dbg !232
  %field327 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr326, i32 0, i32 2, !dbg !232
  %builder328 = load i64, ptr %field327, align 8, !dbg !232
  %call329 = call i64 @LLVMBuildBr(i64 %builder328, i64 %call240), !dbg !232
  %ctx330 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !17
  %s.ptr331 = inttoptr i64 %ctx330 to ptr, !dbg !232
  %field332 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr331, i32 0, i32 2, !dbg !232
  %builder333 = load i64, ptr %field332, align 8, !dbg !232
  %call334 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder333, i64 %call240), !dbg !232
  br label %merge154, !dbg !232
}

declare i64 @List.len(i64)

define internal i64 @test_should_emit(i64 %0, i64 %1) !dbg !335 {
entry:
  %filter = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %filter, align 8, !dbg !77
  %name = alloca i64, align 8, !dbg !77
  store i64 %1, ptr %name, align 8, !dbg !77
  %filter1 = load i64, ptr %filter, align 8, !dbg !77, !tbaa !17
  %streq = call i64 @str_eq(i64 %filter1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !77
  %cond = trunc i64 %streq to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i64 1, !dbg !336

else:                                             ; preds = %entry
  br label %merge, !dbg !336

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !337, !tbaa !17
  %filter3 = load i64, ptr %filter, align 8, !dbg !337, !tbaa !17
  %call = call i64 @test_name_contains(i64 %name2, i64 %filter3), !dbg !337
  ret i64 %call, !dbg !337
}

declare i64 @List.__index(i64, i64)

define internal i64 @declare_test_runtime(i64 %0) !dbg !338 {
entry:
  %ctx = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %ctx, align 8, !dbg !48
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call = call i64 @get_or_declare_test_fn(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 0), !dbg !48
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call3 = call i64 @get_or_declare_test_fn(i64 %ctx2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 1), !dbg !48
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call5 = call i64 @get_or_declare_test_fn(i64 %ctx4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 0), !dbg !48
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call7 = call i64 @get_or_declare_test_fn(i64 %ctx6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 0), !dbg !48
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call9 = call i64 @get_or_declare_test_fn(i64 %ctx8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 0), !dbg !48
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call11 = call i64 @get_or_declare_test_fn(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 0), !dbg !48
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call13 = call i64 @get_or_declare_test_fn(i64 %ctx12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 0), !dbg !48
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call15 = call i64 @get_or_declare_test_fn(i64 %ctx14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call17 = call i64 @get_or_declare_test_fn(i64 %ctx16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call19 = call i64 @get_or_declare_test_fn(i64 %ctx18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call21 = call i64 @get_or_declare_test_fn(i64 %ctx20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call23 = call i64 @get_or_declare_test_fn(i64 %ctx22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 1), !dbg !48
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call25 = call i64 @get_or_declare_test_fn(i64 %ctx24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 1), !dbg !48
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call27 = call i64 @get_or_declare_test_fn(i64 %ctx26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call29 = call i64 @get_or_declare_test_fn(i64 %ctx28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call31 = call i64 @get_or_declare_test_fn(i64 %ctx30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call33 = call i64 @get_or_declare_test_fn(i64 %ctx32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call35 = call i64 @get_or_declare_test_fn(i64 %ctx34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 2), !dbg !48
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call37 = call i64 @get_or_declare_test_fn(i64 %ctx36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 1), !dbg !48
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %call39 = call i64 @get_or_declare_test_fn(i64 %ctx38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 1), !dbg !48
  ret i64 %call39, !dbg !48
}

define internal i64 @get_or_declare_test_fn(i64 %0, i64 %1, i64 %2) !dbg !49 {
entry:
  %ctx = alloca i64, align 8, !dbg !283
  store i64 %0, ptr %ctx, align 8, !dbg !283
  %name = alloca i64, align 8, !dbg !283
  store i64 %1, ptr %name, align 8, !dbg !283
  %arg_count = alloca i64, align 8, !dbg !283
  store i64 %2, ptr %arg_count, align 8, !dbg !283
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !339, !tbaa !17
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !339
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !339
  %module = load i64, ptr %field, align 8, !dbg !339
  %name2 = load i64, ptr %name, align 8, !dbg !339, !tbaa !17
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name2), !dbg !339
  %existing = alloca i64, align 8, !dbg !339
  store i64 %call, ptr %existing, align 8, !dbg !339
    #dbg_declare(ptr %existing, !51, !DIExpression(), !340)
  %ne = icmp ne i64 %call, 0, !dbg !339
  %ne.i64 = zext i1 %ne to i64, !dbg !339
  %cond = trunc i64 %ne.i64 to i1, !dbg !339
  br i1 %cond, label %then, label %else, !dbg !339

then:                                             ; preds = %entry
  ret i64 %call, !dbg !341

else:                                             ; preds = %entry
  br label %merge, !dbg !341

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !342, !tbaa !17
  %call4 = call i64 @codegen_target_ty_size(i64 %ctx3), !dbg !342
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !342, !tbaa !17
  %call6 = call i64 @codegen_target_ty_size(i64 %ctx5), !dbg !342
  %arg_count7 = load i64, ptr %arg_count, align 8, !dbg !342, !tbaa !17
  %call8 = call i64 @vela_make_fn_type_i64(i64 %call4, i64 %call6, i64 %arg_count7, i64 0), !dbg !342
  %fn_ty = alloca i64, align 8, !dbg !342
  store i64 %call8, ptr %fn_ty, align 8, !dbg !342
    #dbg_declare(ptr %fn_ty, !52, !DIExpression(), !343)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !17
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !48
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !48
  %module12 = load i64, ptr %field11, align 8, !dbg !48
  %name13 = load i64, ptr %name, align 8, !dbg !48, !tbaa !17
  %call14 = call i64 @LLVMAddFunction(i64 %module12, i64 %name13, i64 %call8), !dbg !48
  ret i64 %call14, !dbg !48
}

declare i64 @List.new()

declare i64 @str_eq(i64, i64)

define internal i64 @test_name_contains(i64 %0, i64 %1) !dbg !344 {
entry:
  %haystack = alloca i64, align 8, !dbg !337
  store i64 %0, ptr %haystack, align 8, !dbg !337
  %needle = alloca i64, align 8, !dbg !337
  store i64 %1, ptr %needle, align 8, !dbg !337
  %haystack1 = load i64, ptr %haystack, align 8, !dbg !352, !tbaa !17
  %call = call i64 @len(i64 %haystack1), !dbg !352
  %hlen = alloca i64, align 8, !dbg !352
  store i64 %call, ptr %hlen, align 8, !dbg !352
    #dbg_declare(ptr %hlen, !346, !DIExpression(), !353)
  %needle2 = load i64, ptr %needle, align 8, !dbg !354, !tbaa !17
  %call3 = call i64 @len(i64 %needle2), !dbg !354
  %nlen = alloca i64, align 8, !dbg !354
  store i64 %call3, ptr %nlen, align 8, !dbg !354
    #dbg_declare(ptr %nlen, !347, !DIExpression(), !355)
  %eq = icmp eq i64 %call3, 0, !dbg !354
  %eq.i64 = zext i1 %eq to i64, !dbg !354
  %cond = trunc i64 %eq.i64 to i1, !dbg !354
  br i1 %cond, label %then, label %else, !dbg !354

then:                                             ; preds = %entry
  ret i64 1, !dbg !356

else:                                             ; preds = %entry
  br label %merge, !dbg !356

merge:                                            ; preds = %else
  %gt = icmp sgt i64 %call3, %call, !dbg !356
  %gt.i64 = zext i1 %gt to i64, !dbg !356
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !356
  br i1 %cond4, label %then5, label %else6, !dbg !356

then5:                                            ; preds = %merge
  ret i64 0, !dbg !357

else6:                                            ; preds = %merge
  br label %merge7, !dbg !357

merge7:                                           ; preds = %else6
  %sub = sub i64 %call, %call3, !dbg !358
  %limit = alloca i64, align 8, !dbg !358
  store i64 %sub, ptr %limit, align 8, !dbg !358
    #dbg_declare(ptr %limit, !348, !DIExpression(), !359)
  %i = alloca i64, align 8, !dbg !360
  store i64 0, ptr %i, align 8, !dbg !360, !tbaa !17
    #dbg_declare(ptr %i, !349, !DIExpression(), !361)
  br label %while.cond, !dbg !362

while.cond:                                       ; preds = %merge32, %merge7
  %i8 = load i64, ptr %i, align 8, !dbg !362, !tbaa !17
  %le = icmp sle i64 %i8, %sub, !dbg !362
  %le.i64 = zext i1 %le to i64, !dbg !362
  %cond9 = trunc i64 %le.i64 to i1, !dbg !362
  br i1 %cond9, label %while.body, label %while.end, !dbg !362

while.body:                                       ; preds = %while.cond
  %found = alloca i64, align 8, !dbg !363
  store i64 1, ptr %found, align 8, !dbg !363, !tbaa !17
    #dbg_declare(ptr %found, !350, !DIExpression(), !364)
  %j = alloca i64, align 8, !dbg !365
  store i64 0, ptr %j, align 8, !dbg !365, !tbaa !17
    #dbg_declare(ptr %j, !351, !DIExpression(), !366)
  br label %while.cond10, !dbg !367

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !368

while.cond10:                                     ; preds = %merge25, %while.body
  %j13 = load i64, ptr %j, align 8, !dbg !367, !tbaa !17
  %lt = icmp slt i64 %j13, %call3, !dbg !367
  %lt.i64 = zext i1 %lt to i64, !dbg !367
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !367
  br i1 %cond14, label %while.body11, label %while.end12, !dbg !367

while.body11:                                     ; preds = %while.cond10
  %haystack15 = load i64, ptr %haystack, align 8, !dbg !367, !tbaa !17
  %i16 = load i64, ptr %i, align 8, !dbg !367, !tbaa !17
  %j17 = load i64, ptr %j, align 8, !dbg !367, !tbaa !17
  %add = add i64 %i16, %j17, !dbg !367
  %call18 = call i64 @byte_at(i64 %haystack15, i64 %add), !dbg !367
  %needle19 = load i64, ptr %needle, align 8, !dbg !367, !tbaa !17
  %j20 = load i64, ptr %j, align 8, !dbg !367, !tbaa !17
  %call21 = call i64 @byte_at(i64 %needle19, i64 %j20), !dbg !367
  %ne = icmp ne i64 %call18, %call21, !dbg !367
  %ne.i64 = zext i1 %ne to i64, !dbg !367
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !367
  br i1 %cond22, label %then23, label %else24, !dbg !367

while.end12:                                      ; preds = %while.cond10
  %found28 = load i64, ptr %found, align 8, !dbg !369, !tbaa !17
  %cond29 = trunc i64 %found28 to i1, !dbg !369
  br i1 %cond29, label %then30, label %else31, !dbg !369

then23:                                           ; preds = %while.body11
  store i64 0, ptr %found, align 8, !dbg !370, !tbaa !17
  store i64 %call3, ptr %j, align 8, !dbg !371, !tbaa !17
  br label %merge25, !dbg !371

else24:                                           ; preds = %while.body11
  %j26 = load i64, ptr %j, align 8, !dbg !369, !tbaa !17
  %add27 = add i64 %j26, 1, !dbg !369
  store i64 %add27, ptr %j, align 8, !dbg !369, !tbaa !17
  br label %merge25, !dbg !369

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call3, %then23 ], [ %add27, %else24 ], !dbg !369
  br label %while.cond10, !dbg !369

then30:                                           ; preds = %while.end12
  ret i64 1, !dbg !372

else31:                                           ; preds = %while.end12
  br label %merge32, !dbg !372

merge32:                                          ; preds = %else31
  %i33 = load i64, ptr %i, align 8, !dbg !373, !tbaa !17
  %add34 = add i64 %i33, 1, !dbg !373
  store i64 %add34, ptr %i, align 8, !dbg !373, !tbaa !17
  br label %while.cond, !dbg !373
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/test_gen.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_test_decl", linkageName: "codegen_test_decl", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15}
!6 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 71, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 74, type: !7)
!9 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 75, type: !7)
!10 = !DILocalVariable(name: "prev_fn", scope: !2, file: !1, line: 79, type: !7)
!11 = !DILocalVariable(name: "entry", scope: !2, file: !1, line: 83, type: !7)
!12 = !DILocalVariable(name: "body", scope: !2, file: !1, line: 91, type: !7)
!13 = !DILocalVariable(name: "bb", scope: !2, file: !1, line: 95, type: !7)
!14 = !DILocalVariable(name: "term", scope: !2, file: !1, line: 97, type: !7)
!15 = !DILocalVariable(name: "zero", scope: !2, file: !1, line: 99, type: !7)
!16 = !DILocation(line: 71, column: 5, scope: !2)
!17 = !{!18, !18, i64 0}
!18 = !{!"vela_i64", !19, i64 0}
!19 = !{!"omnipotent_char", !20, i64 0}
!20 = !{!"Vela TBAA"}
!21 = !DILocation(line: 71, scope: !2)
!22 = !DILocation(line: 74, column: 5, scope: !2)
!23 = !DILocation(line: 74, scope: !2)
!24 = !DILocation(line: 75, column: 5, scope: !2)
!25 = !DILocation(line: 75, scope: !2)
!26 = !DILocation(line: 79, column: 5, scope: !2)
!27 = !DILocation(line: 79, scope: !2)
!28 = !DILocation(line: 80, column: 20, scope: !2)
!29 = !DILocation(line: 83, column: 5, scope: !2)
!30 = !DILocation(line: 83, scope: !2)
!31 = !DILocation(line: 91, column: 5, scope: !2)
!32 = !DILocation(line: 91, scope: !2)
!33 = !DILocation(line: 95, column: 5, scope: !2)
!34 = !DILocation(line: 95, scope: !2)
!35 = !DILocation(line: 97, column: 9, scope: !2)
!36 = !DILocation(line: 97, scope: !2)
!37 = !DILocation(line: 99, column: 13, scope: !2)
!38 = !DILocation(line: 106, column: 20, scope: !2)
!39 = !DILocation(line: 99, scope: !2)
!40 = distinct !DISubprogram(name: "i64_to_string", linkageName: "i64_to_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43, !44, !45, !46, !47}
!42 = !DILocalVariable(name: "tens", scope: !40, file: !1, line: 391, type: !7)
!43 = !DILocalVariable(name: "ones", scope: !40, file: !1, line: 392, type: !7)
!44 = !DILocalVariable(name: "hundreds", scope: !40, file: !1, line: 396, type: !7)
!45 = !DILocalVariable(name: "rest", scope: !40, file: !1, line: 397, type: !7)
!46 = !DILocalVariable(name: "thousands", scope: !40, file: !1, line: 401, type: !7)
!47 = !DILocalVariable(name: "rest", scope: !40, file: !1, line: 402, type: !7)
!48 = !DILocation(line: 347, column: 5, scope: !49)
!49 = distinct !DISubprogram(name: "get_or_declare_test_fn", linkageName: "get_or_declare_test_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51, !52}
!51 = !DILocalVariable(name: "existing", scope: !49, file: !1, line: 344, type: !7)
!52 = !DILocalVariable(name: "fn_ty", scope: !49, file: !1, line: 346, type: !7)
!53 = !DILocation(line: 378, column: 17, scope: !40)
!54 = !DILocation(line: 379, column: 17, scope: !40)
!55 = !DILocation(line: 380, column: 17, scope: !40)
!56 = !DILocation(line: 381, column: 17, scope: !40)
!57 = !DILocation(line: 382, column: 17, scope: !40)
!58 = !DILocation(line: 383, column: 17, scope: !40)
!59 = !DILocation(line: 384, column: 17, scope: !40)
!60 = !DILocation(line: 385, column: 17, scope: !40)
!61 = !DILocation(line: 386, column: 17, scope: !40)
!62 = !DILocation(line: 387, column: 17, scope: !40)
!63 = !DILocation(line: 391, column: 9, scope: !40)
!64 = !DILocation(line: 391, scope: !40)
!65 = !DILocation(line: 392, column: 9, scope: !40)
!66 = !DILocation(line: 392, scope: !40)
!67 = !DILocation(line: 393, column: 9, scope: !40)
!68 = !DILocation(line: 396, column: 9, scope: !40)
!69 = !DILocation(line: 396, scope: !40)
!70 = !DILocation(line: 397, column: 9, scope: !40)
!71 = !DILocation(line: 397, scope: !40)
!72 = !DILocation(line: 398, column: 9, scope: !40)
!73 = !DILocation(line: 401, column: 5, scope: !40)
!74 = !DILocation(line: 401, scope: !40)
!75 = !DILocation(line: 402, column: 5, scope: !40)
!76 = !DILocation(line: 402, scope: !40)
!77 = !DILocation(line: 403, column: 5, scope: !40)
!78 = distinct !DISubprogram(name: "codegen_test_harness", linkageName: "codegen_test_harness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162}
!80 = !DILocalVariable(name: "test_count", scope: !78, file: !1, line: 118, type: !7)
!81 = !DILocalVariable(name: "emit_count", scope: !78, file: !1, line: 125, type: !7)
!82 = !DILocalVariable(name: "fn_ty", scope: !78, file: !1, line: 136, type: !7)
!83 = !DILocalVariable(name: "fn_val", scope: !78, file: !1, line: 137, type: !7)
!84 = !DILocalVariable(name: "prev_fn", scope: !78, file: !1, line: 140, type: !7)
!85 = !DILocalVariable(name: "entry", scope: !78, file: !1, line: 143, type: !7)
!86 = !DILocalVariable(name: "puts_fn", scope: !78, file: !1, line: 152, type: !7)
!87 = !DILocalVariable(name: "puts_ty", scope: !78, file: !1, line: 153, type: !7)
!88 = !DILocalVariable(name: "reset_fn", scope: !78, file: !1, line: 156, type: !7)
!89 = !DILocalVariable(name: "reset_ty", scope: !78, file: !1, line: 157, type: !7)
!90 = !DILocalVariable(name: "set_name_fn", scope: !78, file: !1, line: 160, type: !7)
!91 = !DILocalVariable(name: "set_name_ty", scope: !78, file: !1, line: 161, type: !7)
!92 = !DILocalVariable(name: "did_fail_fn", scope: !78, file: !1, line: 164, type: !7)
!93 = !DILocalVariable(name: "did_fail_ty", scope: !78, file: !1, line: 165, type: !7)
!94 = !DILocalVariable(name: "record_pass_fn", scope: !78, file: !1, line: 168, type: !7)
!95 = !DILocalVariable(name: "record_fail_fn", scope: !78, file: !1, line: 169, type: !7)
!96 = !DILocalVariable(name: "record_ty", scope: !78, file: !1, line: 170, type: !7)
!97 = !DILocalVariable(name: "get_pass_fn", scope: !78, file: !1, line: 173, type: !7)
!98 = !DILocalVariable(name: "get_fail_fn", scope: !78, file: !1, line: 174, type: !7)
!99 = !DILocalVariable(name: "get_count_ty", scope: !78, file: !1, line: 175, type: !7)
!100 = !DILocalVariable(name: "i64_to_str_fn", scope: !78, file: !1, line: 178, type: !7)
!101 = !DILocalVariable(name: "i64_to_str_ty", scope: !78, file: !1, line: 179, type: !7)
!102 = !DILocalVariable(name: "concat_fn", scope: !78, file: !1, line: 182, type: !7)
!103 = !DILocalVariable(name: "concat_ty", scope: !78, file: !1, line: 183, type: !7)
!104 = !DILocalVariable(name: "count_str", scope: !78, file: !1, line: 186, type: !7)
!105 = !DILocalVariable(name: "header_text", scope: !78, file: !1, line: 187, type: !7)
!106 = !DILocalVariable(name: "header", scope: !78, file: !1, line: 188, type: !7)
!107 = !DILocalVariable(name: "puts_args", scope: !78, file: !1, line: 189, type: !7)
!108 = !DILocalVariable(name: "fail_alloca", scope: !78, file: !1, line: 194, type: !7)
!109 = !DILocalVariable(name: "test_name", scope: !78, file: !1, line: 199, type: !7)
!110 = !DILocalVariable(name: "test_fn_name", scope: !78, file: !1, line: 200, type: !7)
!111 = !DILocalVariable(name: "should_emit", scope: !78, file: !1, line: 203, type: !7)
!112 = !DILocalVariable(name: "no_args", scope: !78, file: !1, line: 207, type: !7)
!113 = !DILocalVariable(name: "name_ptr", scope: !78, file: !1, line: 211, type: !7)
!114 = !DILocalVariable(name: "name_args", scope: !78, file: !1, line: 212, type: !7)
!115 = !DILocalVariable(name: "test_label", scope: !78, file: !1, line: 217, type: !7)
!116 = !DILocalVariable(name: "label_ptr", scope: !78, file: !1, line: 218, type: !7)
!117 = !DILocalVariable(name: "label_args", scope: !78, file: !1, line: 219, type: !7)
!118 = !DILocalVariable(name: "test_fn", scope: !78, file: !1, line: 224, type: !7)
!119 = !DILocalVariable(name: "test_fn_ty", scope: !78, file: !1, line: 226, type: !7)
!120 = !DILocalVariable(name: "test_args", scope: !78, file: !1, line: 227, type: !7)
!121 = !DILocalVariable(name: "no_args2", scope: !78, file: !1, line: 232, type: !7)
!122 = !DILocalVariable(name: "failed", scope: !78, file: !1, line: 233, type: !7)
!123 = !DILocalVariable(name: "is_fail", scope: !78, file: !1, line: 234, type: !7)
!124 = !DILocalVariable(name: "fail_bb", scope: !78, file: !1, line: 237, type: !7)
!125 = !DILocalVariable(name: "pass_bb", scope: !78, file: !1, line: 238, type: !7)
!126 = !DILocalVariable(name: "cont_bb", scope: !78, file: !1, line: 239, type: !7)
!127 = !DILocalVariable(name: "fail_msg", scope: !78, file: !1, line: 244, type: !7)
!128 = !DILocalVariable(name: "fail_ptr", scope: !78, file: !1, line: 245, type: !7)
!129 = !DILocalVariable(name: "fail_args", scope: !78, file: !1, line: 246, type: !7)
!130 = !DILocalVariable(name: "no_args3", scope: !78, file: !1, line: 249, type: !7)
!131 = !DILocalVariable(name: "cur_fail", scope: !78, file: !1, line: 252, type: !7)
!132 = !DILocalVariable(name: "one", scope: !78, file: !1, line: 253, type: !7)
!133 = !DILocalVariable(name: "new_fail", scope: !78, file: !1, line: 254, type: !7)
!134 = !DILocalVariable(name: "pass_msg", scope: !78, file: !1, line: 260, type: !7)
!135 = !DILocalVariable(name: "pass_ptr", scope: !78, file: !1, line: 261, type: !7)
!136 = !DILocalVariable(name: "pass_args", scope: !78, file: !1, line: 262, type: !7)
!137 = !DILocalVariable(name: "no_args4", scope: !78, file: !1, line: 265, type: !7)
!138 = !DILocalVariable(name: "no_args5", scope: !78, file: !1, line: 276, type: !7)
!139 = !DILocalVariable(name: "pass_count", scope: !78, file: !1, line: 277, type: !7)
!140 = !DILocalVariable(name: "no_args6", scope: !78, file: !1, line: 278, type: !7)
!141 = !DILocalVariable(name: "fail_count_val", scope: !78, file: !1, line: 279, type: !7)
!142 = !DILocalVariable(name: "pc_args", scope: !78, file: !1, line: 282, type: !7)
!143 = !DILocalVariable(name: "pass_str", scope: !78, file: !1, line: 284, type: !7)
!144 = !DILocalVariable(name: "fc_args", scope: !78, file: !1, line: 286, type: !7)
!145 = !DILocalVariable(name: "fail_str", scope: !78, file: !1, line: 288, type: !7)
!146 = !DILocalVariable(name: "summary_prefix", scope: !78, file: !1, line: 293, type: !7)
!147 = !DILocalVariable(name: "c1_args", scope: !78, file: !1, line: 294, type: !7)
!148 = !DILocalVariable(name: "s1", scope: !78, file: !1, line: 297, type: !7)
!149 = !DILocalVariable(name: "mid", scope: !78, file: !1, line: 299, type: !7)
!150 = !DILocalVariable(name: "c2_args", scope: !78, file: !1, line: 300, type: !7)
!151 = !DILocalVariable(name: "s2", scope: !78, file: !1, line: 303, type: !7)
!152 = !DILocalVariable(name: "c3_args", scope: !78, file: !1, line: 305, type: !7)
!153 = !DILocalVariable(name: "summary", scope: !78, file: !1, line: 308, type: !7)
!154 = !DILocalVariable(name: "raw_cstr_fn", scope: !78, file: !1, line: 312, type: !7)
!155 = !DILocalVariable(name: "raw_cstr_ty", scope: !78, file: !1, line: 313, type: !7)
!156 = !DILocalVariable(name: "raw_args", scope: !78, file: !1, line: 314, type: !7)
!157 = !DILocalVariable(name: "summary_cstr", scope: !78, file: !1, line: 316, type: !7)
!158 = !DILocalVariable(name: "sum_args", scope: !78, file: !1, line: 318, type: !7)
!159 = !DILocalVariable(name: "final_fail", scope: !78, file: !1, line: 323, type: !7)
!160 = !DILocalVariable(name: "has_fail", scope: !78, file: !1, line: 324, type: !7)
!161 = !DILocalVariable(name: "ret_fail_bb", scope: !78, file: !1, line: 326, type: !7)
!162 = !DILocalVariable(name: "ret_pass_bb", scope: !78, file: !1, line: 327, type: !7)
!163 = !DILocation(line: 118, column: 5, scope: !78)
!164 = !DILocation(line: 118, scope: !78)
!165 = !DILocation(line: 121, column: 9, scope: !78)
!166 = !DILocation(line: 125, column: 5, scope: !78)
!167 = !DILocation(line: 125, scope: !78)
!168 = !DILocation(line: 126, column: 5, scope: !78)
!169 = !DILocation(line: 128, column: 24, scope: !78)
!170 = !DILocation(line: 136, column: 5, scope: !78)
!171 = !DILocation(line: 136, scope: !78)
!172 = !DILocation(line: 137, column: 5, scope: !78)
!173 = !DILocation(line: 137, scope: !78)
!174 = !DILocation(line: 140, column: 5, scope: !78)
!175 = !DILocation(line: 140, scope: !78)
!176 = !DILocation(line: 141, column: 20, scope: !78)
!177 = !DILocation(line: 143, column: 5, scope: !78)
!178 = !DILocation(line: 143, scope: !78)
!179 = !DILocation(line: 152, column: 5, scope: !78)
!180 = !DILocation(line: 152, scope: !78)
!181 = !DILocation(line: 153, column: 5, scope: !78)
!182 = !DILocation(line: 153, scope: !78)
!183 = !DILocation(line: 156, column: 5, scope: !78)
!184 = !DILocation(line: 156, scope: !78)
!185 = !DILocation(line: 157, column: 5, scope: !78)
!186 = !DILocation(line: 157, scope: !78)
!187 = !DILocation(line: 160, column: 5, scope: !78)
!188 = !DILocation(line: 160, scope: !78)
!189 = !DILocation(line: 161, column: 5, scope: !78)
!190 = !DILocation(line: 161, scope: !78)
!191 = !DILocation(line: 164, column: 5, scope: !78)
!192 = !DILocation(line: 164, scope: !78)
!193 = !DILocation(line: 165, column: 5, scope: !78)
!194 = !DILocation(line: 165, scope: !78)
!195 = !DILocation(line: 168, column: 5, scope: !78)
!196 = !DILocation(line: 168, scope: !78)
!197 = !DILocation(line: 169, column: 5, scope: !78)
!198 = !DILocation(line: 169, scope: !78)
!199 = !DILocation(line: 170, column: 5, scope: !78)
!200 = !DILocation(line: 170, scope: !78)
!201 = !DILocation(line: 173, column: 5, scope: !78)
!202 = !DILocation(line: 173, scope: !78)
!203 = !DILocation(line: 174, column: 5, scope: !78)
!204 = !DILocation(line: 174, scope: !78)
!205 = !DILocation(line: 175, column: 5, scope: !78)
!206 = !DILocation(line: 175, scope: !78)
!207 = !DILocation(line: 178, column: 5, scope: !78)
!208 = !DILocation(line: 178, scope: !78)
!209 = !DILocation(line: 179, column: 5, scope: !78)
!210 = !DILocation(line: 179, scope: !78)
!211 = !DILocation(line: 182, column: 5, scope: !78)
!212 = !DILocation(line: 182, scope: !78)
!213 = !DILocation(line: 183, column: 5, scope: !78)
!214 = !DILocation(line: 183, scope: !78)
!215 = !DILocation(line: 186, column: 5, scope: !78)
!216 = !DILocation(line: 186, scope: !78)
!217 = !DILocation(line: 187, column: 5, scope: !78)
!218 = !DILocation(line: 187, scope: !78)
!219 = !DILocation(line: 188, column: 5, scope: !78)
!220 = !DILocation(line: 188, scope: !78)
!221 = !DILocation(line: 189, column: 5, scope: !78)
!222 = !DILocation(line: 189, scope: !78)
!223 = !DILocation(line: 194, column: 5, scope: !78)
!224 = !DILocation(line: 194, scope: !78)
!225 = !DILocation(line: 198, column: 5, scope: !78)
!226 = !DILocation(line: 199, column: 9, scope: !78)
!227 = !DILocation(line: 199, scope: !78)
!228 = !DILocation(line: 200, column: 9, scope: !78)
!229 = !DILocation(line: 200, scope: !78)
!230 = !DILocation(line: 203, column: 9, scope: !78)
!231 = !DILocation(line: 203, scope: !78)
!232 = !DILocation(line: 265, column: 9, scope: !78)
!233 = !DILocation(line: 276, column: 5, scope: !78)
!234 = !DILocation(line: 276, scope: !78)
!235 = !DILocation(line: 277, column: 5, scope: !78)
!236 = !DILocation(line: 277, scope: !78)
!237 = !DILocation(line: 278, column: 5, scope: !78)
!238 = !DILocation(line: 278, scope: !78)
!239 = !DILocation(line: 279, column: 5, scope: !78)
!240 = !DILocation(line: 279, scope: !78)
!241 = !DILocation(line: 282, column: 5, scope: !78)
!242 = !DILocation(line: 282, scope: !78)
!243 = !DILocation(line: 284, column: 5, scope: !78)
!244 = !DILocation(line: 284, scope: !78)
!245 = !DILocation(line: 286, column: 5, scope: !78)
!246 = !DILocation(line: 286, scope: !78)
!247 = !DILocation(line: 288, column: 5, scope: !78)
!248 = !DILocation(line: 288, scope: !78)
!249 = !DILocation(line: 293, column: 5, scope: !78)
!250 = !DILocation(line: 293, scope: !78)
!251 = !DILocation(line: 294, column: 5, scope: !78)
!252 = !DILocation(line: 294, scope: !78)
!253 = !DILocation(line: 297, column: 5, scope: !78)
!254 = !DILocation(line: 297, scope: !78)
!255 = !DILocation(line: 299, column: 5, scope: !78)
!256 = !DILocation(line: 299, scope: !78)
!257 = !DILocation(line: 300, column: 5, scope: !78)
!258 = !DILocation(line: 300, scope: !78)
!259 = !DILocation(line: 303, column: 5, scope: !78)
!260 = !DILocation(line: 303, scope: !78)
!261 = !DILocation(line: 305, column: 5, scope: !78)
!262 = !DILocation(line: 305, scope: !78)
!263 = !DILocation(line: 308, column: 5, scope: !78)
!264 = !DILocation(line: 308, scope: !78)
!265 = !DILocation(line: 312, column: 5, scope: !78)
!266 = !DILocation(line: 312, scope: !78)
!267 = !DILocation(line: 313, column: 5, scope: !78)
!268 = !DILocation(line: 313, scope: !78)
!269 = !DILocation(line: 314, column: 5, scope: !78)
!270 = !DILocation(line: 314, scope: !78)
!271 = !DILocation(line: 316, column: 5, scope: !78)
!272 = !DILocation(line: 316, scope: !78)
!273 = !DILocation(line: 318, column: 5, scope: !78)
!274 = !DILocation(line: 318, scope: !78)
!275 = !DILocation(line: 323, column: 5, scope: !78)
!276 = !DILocation(line: 323, scope: !78)
!277 = !DILocation(line: 324, column: 5, scope: !78)
!278 = !DILocation(line: 324, scope: !78)
!279 = !DILocation(line: 326, column: 5, scope: !78)
!280 = !DILocation(line: 326, scope: !78)
!281 = !DILocation(line: 327, column: 5, scope: !78)
!282 = !DILocation(line: 327, scope: !78)
!283 = !DILocation(line: 336, column: 20, scope: !78)
!284 = !DILocation(line: 207, column: 9, scope: !78)
!285 = !DILocation(line: 207, scope: !78)
!286 = !DILocation(line: 211, column: 9, scope: !78)
!287 = !DILocation(line: 211, scope: !78)
!288 = !DILocation(line: 212, column: 9, scope: !78)
!289 = !DILocation(line: 212, scope: !78)
!290 = !DILocation(line: 217, column: 9, scope: !78)
!291 = !DILocation(line: 217, scope: !78)
!292 = !DILocation(line: 218, column: 9, scope: !78)
!293 = !DILocation(line: 218, scope: !78)
!294 = !DILocation(line: 219, column: 9, scope: !78)
!295 = !DILocation(line: 219, scope: !78)
!296 = !DILocation(line: 224, column: 9, scope: !78)
!297 = !DILocation(line: 224, scope: !78)
!298 = !DILocation(line: 226, column: 13, scope: !78)
!299 = !DILocation(line: 226, scope: !78)
!300 = !DILocation(line: 227, column: 13, scope: !78)
!301 = !DILocation(line: 227, scope: !78)
!302 = !DILocation(line: 232, column: 9, scope: !78)
!303 = !DILocation(line: 232, scope: !78)
!304 = !DILocation(line: 233, column: 9, scope: !78)
!305 = !DILocation(line: 233, scope: !78)
!306 = !DILocation(line: 234, column: 9, scope: !78)
!307 = !DILocation(line: 234, scope: !78)
!308 = !DILocation(line: 237, column: 9, scope: !78)
!309 = !DILocation(line: 237, scope: !78)
!310 = !DILocation(line: 238, column: 9, scope: !78)
!311 = !DILocation(line: 238, scope: !78)
!312 = !DILocation(line: 239, column: 9, scope: !78)
!313 = !DILocation(line: 239, scope: !78)
!314 = !DILocation(line: 244, column: 9, scope: !78)
!315 = !DILocation(line: 244, scope: !78)
!316 = !DILocation(line: 245, column: 9, scope: !78)
!317 = !DILocation(line: 245, scope: !78)
!318 = !DILocation(line: 246, column: 9, scope: !78)
!319 = !DILocation(line: 246, scope: !78)
!320 = !DILocation(line: 249, column: 9, scope: !78)
!321 = !DILocation(line: 249, scope: !78)
!322 = !DILocation(line: 252, column: 9, scope: !78)
!323 = !DILocation(line: 252, scope: !78)
!324 = !DILocation(line: 253, column: 9, scope: !78)
!325 = !DILocation(line: 253, scope: !78)
!326 = !DILocation(line: 254, column: 9, scope: !78)
!327 = !DILocation(line: 254, scope: !78)
!328 = !DILocation(line: 260, column: 9, scope: !78)
!329 = !DILocation(line: 260, scope: !78)
!330 = !DILocation(line: 261, column: 9, scope: !78)
!331 = !DILocation(line: 261, scope: !78)
!332 = !DILocation(line: 262, column: 9, scope: !78)
!333 = !DILocation(line: 262, scope: !78)
!334 = !DILocation(line: 265, scope: !78)
!335 = distinct !DISubprogram(name: "test_should_emit", linkageName: "test_should_emit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!336 = !DILocation(line: 408, column: 23, scope: !335)
!337 = !DILocation(line: 409, column: 5, scope: !335)
!338 = distinct !DISubprogram(name: "declare_test_runtime", linkageName: "declare_test_runtime", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!339 = !DILocation(line: 344, column: 5, scope: !49)
!340 = !DILocation(line: 344, scope: !49)
!341 = !DILocation(line: 345, column: 24, scope: !49)
!342 = !DILocation(line: 346, column: 5, scope: !49)
!343 = !DILocation(line: 346, scope: !49)
!344 = distinct !DISubprogram(name: "test_name_contains", linkageName: "test_name_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !345)
!345 = !{!346, !347, !348, !349, !350, !351}
!346 = !DILocalVariable(name: "hlen", scope: !344, file: !1, line: 414, type: !7)
!347 = !DILocalVariable(name: "nlen", scope: !344, file: !1, line: 415, type: !7)
!348 = !DILocalVariable(name: "limit", scope: !344, file: !1, line: 418, type: !7)
!349 = !DILocalVariable(name: "i", scope: !344, file: !1, line: 419, type: !7)
!350 = !DILocalVariable(name: "found", scope: !344, file: !1, line: 421, type: !7)
!351 = !DILocalVariable(name: "j", scope: !344, file: !1, line: 422, type: !7)
!352 = !DILocation(line: 414, column: 5, scope: !344)
!353 = !DILocation(line: 414, scope: !344)
!354 = !DILocation(line: 415, column: 5, scope: !344)
!355 = !DILocation(line: 415, scope: !344)
!356 = !DILocation(line: 416, column: 20, scope: !344)
!357 = !DILocation(line: 417, column: 22, scope: !344)
!358 = !DILocation(line: 418, column: 5, scope: !344)
!359 = !DILocation(line: 418, scope: !344)
!360 = !DILocation(line: 419, column: 5, scope: !344)
!361 = !DILocation(line: 419, scope: !344)
!362 = !DILocation(line: 420, column: 5, scope: !344)
!363 = !DILocation(line: 421, column: 9, scope: !344)
!364 = !DILocation(line: 421, scope: !344)
!365 = !DILocation(line: 422, column: 9, scope: !344)
!366 = !DILocation(line: 422, scope: !344)
!367 = !DILocation(line: 423, column: 9, scope: !344)
!368 = !DILocation(line: 434, column: 5, scope: !344)
!369 = !DILocation(line: 428, column: 19, scope: !344)
!370 = !DILocation(line: 425, column: 23, scope: !344)
!371 = !DILocation(line: 426, column: 19, scope: !344)
!372 = !DILocation(line: 431, column: 20, scope: !344)
!373 = !DILocation(line: 432, column: 11, scope: !344)
