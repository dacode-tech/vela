; ModuleID = 'bootstrap/stage2/src/codegen/expr_match.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_match.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.res\00" }>
@.vstr.1 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.val\00" }>
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"enum.\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"is.null\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.gep\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"tag.null\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"tag.done\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"subj.ptr\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.ptr\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"tag.i8\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.ext\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"tag.mask\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.19 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.end\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.24 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.arm\00" }>
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ctor.ptr\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"ctag.ptr\00" }>
@.vstr.31 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"ctag.i8\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"ctag\00" }>
@.vstr.33 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"tag.val\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.cmp\00" }>
@.vstr.35 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"match.next\00" }>
@.vstr.36 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"subj.ptr2\00" }>
@.vstr.37 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pay.ptr\00" }>
@.vstr.38 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"payload\00" }>
@.vstr.39 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"payload\00" }>
@.vstr.40 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"match.val\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.43 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.is.null\00" }>
@.vstr.44 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.tag.gep\00" }>
@.vstr.45 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"prop.tag.null\00" }>
@.vstr.46 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"prop.tag.done\00" }>
@.vstr.47 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.ptr\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.tag.ptr\00" }>
@.vstr.49 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"prop.tag.i8\00" }>
@.vstr.50 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.tag.ext\00" }>
@.vstr.51 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"prop.tag.mask\00" }>
@.vstr.52 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.tag\00" }>
@.vstr.53 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"prop.ptr2\00" }>
@.vstr.54 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"prop.is_ok\00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"prop.ok\00" }>
@.vstr.56 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.err\00" }>
@.vstr.57 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.pay.ptr\00" }>
@.vstr.58 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.payload\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.tag\00" }>
@.vstr.60 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"prop.is_ok\00" }>
@.vstr.61 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"prop.ok\00" }>
@.vstr.62 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"prop.err\00" }>
@.vstr.63 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"prop.payload\00" }>
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Option\00" }>
@.vstr.66 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.is.null\00" }>
@.vstr.67 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.gep\00" }>
@.vstr.68 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.null\00" }>
@.vstr.69 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.done\00" }>
@.vstr.70 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.ptr\00" }>
@.vstr.71 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.ptr\00" }>
@.vstr.72 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"fb.tag.i8\00" }>
@.vstr.73 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.tag.ext\00" }>
@.vstr.74 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.tag.mask\00" }>
@.vstr.75 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.tag\00" }>
@.vstr.76 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"fb.ptr2\00" }>
@.vstr.77 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.is_ok\00" }>
@.vstr.78 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fb.ok\00" }>
@.vstr.79 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.fallback\00" }>
@.vstr.80 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.merge\00" }>
@.vstr.81 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.pay.ptr\00" }>
@.vstr.82 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.payload\00" }>
@.vstr.83 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.val\00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.tag\00" }>
@.vstr.85 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.is_ok\00" }>
@.vstr.86 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"fb.ok\00" }>
@.vstr.87 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"fb.fallback\00" }>
@.vstr.88 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fb.merge\00" }>
@.vstr.89 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"fb.payload\00" }>
@.vstr.90 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"fb.val\00" }>
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.92 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"loc\00" }>
@.vstr.93 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__vela_test_set_loc\00" }>
@.vstr.94 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sl\00" }>
@.vstr.95 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sl\00" }>
@.vstr.96 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_eq\00" }>
@.vstr.97 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_eq_str\00" }>
@.vstr.98 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqs\00" }>
@.vstr.99 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqs\00" }>
@.vstr.100 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_eq\00" }>
@.vstr.101 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"aeq\00" }>
@.vstr.102 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_ne\00" }>
@.vstr.103 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"__vela_test_assert_ne_str\00" }>
@.vstr.104 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"anes\00" }>
@.vstr.105 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"anes\00" }>
@.vstr.106 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_ne\00" }>
@.vstr.107 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ane\00" }>
@.vstr.108 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"assert\00" }>
@.vstr.109 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_assert\00" }>
@.vstr.110 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"asrt\00" }>
@.vstr.111 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"expect\00" }>
@.vstr.112 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_expect\00" }>
@.vstr.113 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"exp\00" }>
@.vstr.114 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"assert_eq_i64\00" }>
@.vstr.115 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_eq\00" }>
@.vstr.116 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"aeqi\00" }>
@.vstr.117 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"assert_true\00" }>
@.vstr.118 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"__vela_test_assert\00" }>
@.vstr.119 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"at\00" }>
@.vstr.120 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"assert_contains\00" }>
@.vstr.121 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"__vela_test_assert_contains\00" }>
@.vstr.122 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"acnt\00" }>
@.vstr.123 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"acnt\00" }>
@.vstr.124 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_gt\00" }>
@.vstr.125 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_gt\00" }>
@.vstr.126 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"agt\00" }>
@.vstr.127 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_lt\00" }>
@.vstr.128 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_lt\00" }>
@.vstr.129 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"alt\00" }>
@.vstr.130 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_ge\00" }>
@.vstr.131 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_ge\00" }>
@.vstr.132 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"age\00" }>
@.vstr.133 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"assert_le\00" }>
@.vstr.134 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"__vela_test_assert_le\00" }>
@.vstr.135 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ale\00" }>
@.vstr.136 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fail\00" }>
@.vstr.137 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"__vela_test_fail\00" }>
@.vstr.138 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.139 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>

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

define i64 @codegen_match(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %e = alloca ptr, align 8
  store ptr %1, ptr %e, align 8
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !78
  %e2 = load i64, ptr %e, align 8, !dbg !78
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !78
  %fget = call i64 @MatchExpr.__field_get_subject(ptr %xm.ptr), !dbg !78
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !78
  %subject = alloca i64, align 8, !dbg !78
  store i64 %call, ptr %subject, align 8, !dbg !78
    #dbg_declare(ptr %subject, !6, !DIExpression(), !79)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !80
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !80
  %fget5 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr4), !dbg !80
  %fn_val = alloca i64, align 8, !dbg !80
  store i64 %fget5, ptr %fn_val, align 8, !dbg !80
    #dbg_declare(ptr %fn_val, !8, !DIExpression(), !81)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !82
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !82
  %fget8 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr7), !dbg !82
  %b = alloca i64, align 8, !dbg !82
  store i64 %fget8, ptr %b, align 8, !dbg !82
    #dbg_declare(ptr %b, !9, !DIExpression(), !83)
  %e9 = load i64, ptr %e, align 8, !dbg !84
  %xm.ptr10 = inttoptr i64 %e9 to ptr, !dbg !84
  %fget11 = call i64 @MatchExpr.__field_get_arms(ptr %xm.ptr10), !dbg !84
  %arms = alloca i64, align 8, !dbg !84
  store i64 %fget11, ptr %arms, align 8, !dbg !84
    #dbg_declare(ptr %arms, !10, !DIExpression(), !85)
  %call12 = call i64 @List.len(i64 %fget11), !dbg !86
  %arm_count = alloca i64, align 8, !dbg !86
  store i64 %call12, ptr %arm_count, align 8, !dbg !86
    #dbg_declare(ptr %arm_count, !11, !DIExpression(), !87)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !88
  %xm.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !88
  %fget15 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr14), !dbg !88
  %call16 = call i64 @LLVMBuildAlloca(i64 %fget8, i64 %fget15, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !88
  %result_ptr = alloca i64, align 8, !dbg !88
  store i64 %call16, ptr %result_ptr, align 8, !dbg !88
    #dbg_declare(ptr %result_ptr, !12, !DIExpression(), !89)
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !88
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !88
  %fget19 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr18), !dbg !88
  %call20 = call i64 @LLVMConstInt(i64 %fget19, i64 0, i64 0), !dbg !88
  %call21 = call i64 @LLVMBuildStore(i64 %fget8, i64 %call20, i64 %call16), !dbg !88
  %eq = icmp eq i64 %call12, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !90
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !90
  %fget24 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr23), !dbg !90
  %call25 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %fget24, i64 %call16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !90
  ret i64 %call25, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %match_enum_type = alloca ptr, align 8, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %match_enum_type, align 8, !dbg !91
    #dbg_declare(ptr %match_enum_type, !13, !DIExpression(), !92)
  %si = alloca i64, align 8, !dbg !93
  store i64 0, ptr %si, align 8, !dbg !93
  br label %for.cond, !dbg !93

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %si, align 8, !dbg !93
  %cmp = icmp slt i64 %i, %call12, !dbg !93
  br i1 %cmp, label %for.body, label %for.end, !dbg !93

for.body:                                         ; preds = %for.cond
  %match_enum_type26 = load ptr, ptr %match_enum_type, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %match_enum_type26 to i64, !dbg !93
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !93
  %cond27 = trunc i64 %streq to i1, !dbg !93
  br i1 %cond27, label %then28, label %else29, !dbg !93

for.inc:                                          ; preds = %merge30
  %i.cur = load i64, ptr %si, align 8, !dbg !94
  %i.next = add i64 %i.cur, 1, !dbg !94
  store i64 %i.next, ptr %si, align 8, !dbg !94
  br label %for.cond, !dbg !94

for.end:                                          ; preds = %for.cond
  %tag121 = alloca i64, align 8, !dbg !95
  store i64 0, ptr %tag121, align 8, !dbg !95
    #dbg_declare(ptr %tag121, !16, !DIExpression(), !96)
  %is_payload_enum = alloca i64, align 8, !dbg !97
  store i64 0, ptr %is_payload_enum, align 8, !dbg !97
    #dbg_declare(ptr %is_payload_enum, !17, !DIExpression(), !98)
  %call122 = call i64 @abi_is_typed(), !dbg !97
  %ne = icmp ne i64 %call122, 0, !dbg !97
  %ne.i64 = zext i1 %ne to i64, !dbg !97
  %and.l = trunc i64 %ne.i64 to i1, !dbg !97
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !97

then28:                                           ; preds = %for.body
  %si31 = load i64, ptr %si, align 8, !dbg !99
  %idx = call i64 @List.__index(i64 %fget11, i64 %si31), !dbg !99
  %scan_arm = alloca i64, align 8, !dbg !99
  store i64 %idx, ptr %scan_arm, align 8, !dbg !99
    #dbg_declare(ptr %scan_arm, !14, !DIExpression(), !100)
  %call32 = call i64 @MatchArm.__field_get_pattern(i64 %idx), !dbg !101
  %scan_pat = alloca i64, align 8, !dbg !101
  store i64 %call32, ptr %scan_pat, align 8, !dbg !101
    #dbg_declare(ptr %scan_pat, !15, !DIExpression(), !102)
  %match.res = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res, align 8, !dbg !101
  %is.null = icmp eq i64 %call32, 0, !dbg !101
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !101

else29:                                           ; preds = %for.body
  br label %merge30, !dbg !94

merge30:                                          ; preds = %else29, %match.end
  %ifval = phi i64 [ %match.val120, %match.end ], [ 0, %else29 ], !dbg !94
  br label %for.inc, !dbg !94

tag.gep:                                          ; preds = %then28
  %subj.ptr = inttoptr i64 %call32 to ptr, !dbg !101
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !101
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !101
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !101
  br label %tag.done, !dbg !101

tag.null:                                         ; preds = %then28
  %tag.mask = and i64 %call32, 255, !dbg !101
  br label %tag.done, !dbg !101

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !101
  %ctor.ptr = call ptr @Expr.Call(), !dbg !101
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !101
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !101
  %ctag = zext i8 %ctag.i8 to i64, !dbg !101
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !101
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !101

match.end:                                        ; preds = %match.arm119, %match.end105, %match.end45
  %match.val120 = load i64, ptr %match.res, align 8, !dbg !94
  br label %merge30, !dbg !94

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call32 to ptr, !dbg !101
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !101
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !101
  %call33 = call i64 @CallExpr.__field_get_func(i64 %payload), !dbg !101
  %match.res34 = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res34, align 8, !dbg !101
  %is.null35 = icmp eq i64 %call33, 0, !dbg !101
  br i1 %is.null35, label %tag.null37, label %tag.gep36, !dbg !101

match.next:                                       ; preds = %tag.done
  %ctor.ptr84 = call ptr @Expr.Field(), !dbg !103
  %ctag.ptr85 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr84, i32 0, i32 0, !dbg !103
  %ctag.i886 = load i8, ptr %ctag.ptr85, align 1, !dbg !103
  %ctag87 = zext i8 %ctag.i886 to i64, !dbg !103
  %match.cmp88 = icmp eq i64 %tag, %ctag87, !dbg !103
  br i1 %match.cmp88, label %match.arm83, label %match.next89, !dbg !103

tag.gep36:                                        ; preds = %match.arm
  %subj.ptr39 = inttoptr i64 %call33 to ptr, !dbg !101
  %tag.ptr40 = getelementptr inbounds nuw %Expr, ptr %subj.ptr39, i32 0, i32 0, !dbg !101
  %tag.i841 = load i8, ptr %tag.ptr40, align 1, !dbg !101
  %tag.ext42 = zext i8 %tag.i841 to i64, !dbg !101
  br label %tag.done38, !dbg !101

tag.null37:                                       ; preds = %match.arm
  %tag.mask43 = and i64 %call33, 255, !dbg !101
  br label %tag.done38, !dbg !101

tag.done38:                                       ; preds = %tag.null37, %tag.gep36
  %tag44 = phi i64 [ %tag.ext42, %tag.gep36 ], [ %tag.mask43, %tag.null37 ], !dbg !101
  %ctor.ptr47 = call ptr @Expr.Field(), !dbg !101
  %ctag.ptr48 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr47, i32 0, i32 0, !dbg !101
  %ctag.i849 = load i8, ptr %ctag.ptr48, align 1, !dbg !101
  %ctag50 = zext i8 %ctag.i849 to i64, !dbg !101
  %match.cmp51 = icmp eq i64 %tag44, %ctag50, !dbg !101
  br i1 %match.cmp51, label %match.arm46, label %match.next52, !dbg !101

match.end45:                                      ; preds = %match.arm81, %match.end68
  %match.val82 = load i64, ptr %match.res34, align 8, !dbg !103
  store i64 %match.val82, ptr %match.res, align 8, !dbg !103
  br label %match.end, !dbg !103

match.arm46:                                      ; preds = %tag.done38
  %subj.ptr253 = inttoptr i64 %call33 to ptr, !dbg !101
  %pay.ptr54 = getelementptr inbounds nuw %Expr, ptr %subj.ptr253, i32 0, i32 1, !dbg !101
  %payload55 = load i64, ptr %pay.ptr54, align 8, !dbg !101
  %call56 = call i64 @FieldExpr.__field_get_x(i64 %payload55), !dbg !101
  %match.res57 = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res57, align 8, !dbg !101
  %is.null58 = icmp eq i64 %call56, 0, !dbg !101
  br i1 %is.null58, label %tag.null60, label %tag.gep59, !dbg !101

match.next52:                                     ; preds = %tag.done38
  br label %match.arm81, !dbg !103

tag.gep59:                                        ; preds = %match.arm46
  %subj.ptr62 = inttoptr i64 %call56 to ptr, !dbg !101
  %tag.ptr63 = getelementptr inbounds nuw %Expr, ptr %subj.ptr62, i32 0, i32 0, !dbg !101
  %tag.i864 = load i8, ptr %tag.ptr63, align 1, !dbg !101
  %tag.ext65 = zext i8 %tag.i864 to i64, !dbg !101
  br label %tag.done61, !dbg !101

tag.null60:                                       ; preds = %match.arm46
  %tag.mask66 = and i64 %call56, 255, !dbg !101
  br label %tag.done61, !dbg !101

tag.done61:                                       ; preds = %tag.null60, %tag.gep59
  %tag67 = phi i64 [ %tag.ext65, %tag.gep59 ], [ %tag.mask66, %tag.null60 ], !dbg !101
  %ctor.ptr70 = call ptr @Expr.Ident(), !dbg !101
  %ctag.ptr71 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr70, i32 0, i32 0, !dbg !101
  %ctag.i872 = load i8, ptr %ctag.ptr71, align 1, !dbg !101
  %ctag73 = zext i8 %ctag.i872 to i64, !dbg !101
  %match.cmp74 = icmp eq i64 %tag67, %ctag73, !dbg !101
  br i1 %match.cmp74, label %match.arm69, label %match.next75, !dbg !101

match.end68:                                      ; preds = %match.arm80, %match.arm69
  %match.val = load i64, ptr %match.res57, align 8, !dbg !103
  store i64 %match.val, ptr %match.res34, align 8, !dbg !103
  br label %match.end45, !dbg !103

match.arm69:                                      ; preds = %tag.done61
  %subj.ptr276 = inttoptr i64 %call56 to ptr, !dbg !101
  %pay.ptr77 = getelementptr inbounds nuw %Expr, ptr %subj.ptr276, i32 0, i32 1, !dbg !101
  %payload78 = load i64, ptr %pay.ptr77, align 8, !dbg !101
  %call79 = call i64 @IdentExpr.__field_get_name(i64 %payload78), !dbg !103
  store i64 %call79, ptr %match_enum_type, align 8, !dbg !103
  store i64 %call79, ptr %match.res57, align 8, !dbg !103
  br label %match.end68, !dbg !103

match.next75:                                     ; preds = %tag.done61
  br label %match.arm80, !dbg !103

match.arm80:                                      ; preds = %match.next75
  br label %match.end68, !dbg !103

match.arm81:                                      ; preds = %match.next52
  br label %match.end45, !dbg !103

match.arm83:                                      ; preds = %match.next
  %subj.ptr290 = inttoptr i64 %call32 to ptr, !dbg !103
  %pay.ptr91 = getelementptr inbounds nuw %Expr, ptr %subj.ptr290, i32 0, i32 1, !dbg !103
  %payload92 = load i64, ptr %pay.ptr91, align 8, !dbg !103
  %call93 = call i64 @FieldExpr.__field_get_x(i64 %payload92), !dbg !103
  %match.res94 = alloca i64, align 8, !dbg !103
  store i64 0, ptr %match.res94, align 8, !dbg !103
  %is.null95 = icmp eq i64 %call93, 0, !dbg !103
  br i1 %is.null95, label %tag.null97, label %tag.gep96, !dbg !103

match.next89:                                     ; preds = %match.next
  br label %match.arm119, !dbg !94

tag.gep96:                                        ; preds = %match.arm83
  %subj.ptr99 = inttoptr i64 %call93 to ptr, !dbg !103
  %tag.ptr100 = getelementptr inbounds nuw %Expr, ptr %subj.ptr99, i32 0, i32 0, !dbg !103
  %tag.i8101 = load i8, ptr %tag.ptr100, align 1, !dbg !103
  %tag.ext102 = zext i8 %tag.i8101 to i64, !dbg !103
  br label %tag.done98, !dbg !103

tag.null97:                                       ; preds = %match.arm83
  %tag.mask103 = and i64 %call93, 255, !dbg !103
  br label %tag.done98, !dbg !103

tag.done98:                                       ; preds = %tag.null97, %tag.gep96
  %tag104 = phi i64 [ %tag.ext102, %tag.gep96 ], [ %tag.mask103, %tag.null97 ], !dbg !103
  %ctor.ptr107 = call ptr @Expr.Ident(), !dbg !103
  %ctag.ptr108 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr107, i32 0, i32 0, !dbg !103
  %ctag.i8109 = load i8, ptr %ctag.ptr108, align 1, !dbg !103
  %ctag110 = zext i8 %ctag.i8109 to i64, !dbg !103
  %match.cmp111 = icmp eq i64 %tag104, %ctag110, !dbg !103
  br i1 %match.cmp111, label %match.arm106, label %match.next112, !dbg !103

match.end105:                                     ; preds = %match.arm117, %match.arm106
  %match.val118 = load i64, ptr %match.res94, align 8, !dbg !94
  store i64 %match.val118, ptr %match.res, align 8, !dbg !94
  br label %match.end, !dbg !94

match.arm106:                                     ; preds = %tag.done98
  %subj.ptr2113 = inttoptr i64 %call93 to ptr, !dbg !103
  %pay.ptr114 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2113, i32 0, i32 1, !dbg !103
  %payload115 = load i64, ptr %pay.ptr114, align 8, !dbg !103
  %call116 = call i64 @IdentExpr.__field_get_name(i64 %payload115), !dbg !94
  store i64 %call116, ptr %match_enum_type, align 8, !dbg !94
  store i64 %call116, ptr %match.res94, align 8, !dbg !94
  br label %match.end105, !dbg !94

match.next112:                                    ; preds = %tag.done98
  br label %match.arm117, !dbg !94

match.arm117:                                     ; preds = %match.next112
  br label %match.end105, !dbg !94

match.arm119:                                     ; preds = %match.next89
  br label %match.end, !dbg !94

and.rhs:                                          ; preds = %for.end
  %match_enum_type123 = load ptr, ptr %match_enum_type, align 8, !dbg !97
  %v.i64124 = ptrtoint ptr %match_enum_type123 to i64, !dbg !97
  %streq125 = call i64 @str_eq(i64 %v.i64124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !97
  %strne.cmp = icmp eq i64 %streq125, 0, !dbg !97
  %strne = zext i1 %strne.cmp to i64, !dbg !97
  %and.r = trunc i64 %strne to i1, !dbg !97
  br label %and.merge, !dbg !97

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !97
  %cond126 = trunc i64 %and to i1, !dbg !97
  br i1 %cond126, label %then127, label %else128, !dbg !97

then127:                                          ; preds = %and.merge
  %enum_ty = alloca i64, align 8, !dbg !104
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !104
  %match_enum_type131 = load ptr, ptr %match_enum_type, align 8, !dbg !104
  %v.i64132 = ptrtoint ptr %match_enum_type131 to i64, !dbg !104
  %call133 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx130, i64 %v.i64132), !dbg !104
  store i64 %call133, ptr %enum_ty, align 8, !dbg !104
    #dbg_declare(ptr %enum_ty, !18, !DIExpression(), !105)
  %enum_ty134 = load i64, ptr %enum_ty, align 8, !dbg !104
  %eq135 = icmp eq i64 %enum_ty134, 0, !dbg !104
  %eq.i64136 = zext i1 %eq135 to i64, !dbg !104
  %and.l137 = trunc i64 %eq.i64136 to i1, !dbg !104
  br i1 %and.l137, label %and.rhs138, label %and.merge139, !dbg !104

else128:                                          ; preds = %and.merge
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !106
  %xm.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !106
  %fget243 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr242), !dbg !106
  %call244 = call i64 @LLVMConstInt(i64 %fget243, i64 255, i64 0), !dbg !106
  %mask245 = alloca i64, align 8, !dbg !106
  store i64 %call244, ptr %mask245, align 8, !dbg !106
    #dbg_declare(ptr %mask245, !33, !DIExpression(), !107)
  %call246 = call i64 @LLVMBuildAnd(i64 %fget8, i64 %call, i64 %call244, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !108
  store i64 %call246, ptr %tag121, align 8, !dbg !108
  br label %merge129, !dbg !108

merge129:                                         ; preds = %else128, %merge190
  %ifval247 = phi i64 [ %ifval240, %merge190 ], [ %call246, %else128 ], !dbg !108
  %ctx248 = load i64, ptr %ctx, align 8, !dbg !109
  %xm.ptr249 = inttoptr i64 %ctx248 to ptr, !dbg !109
  %fget250 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr249), !dbg !109
  %call251 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget250, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !109
  %merge_bb = alloca i64, align 8, !dbg !109
  store i64 %call251, ptr %merge_bb, align 8, !dbg !109
    #dbg_declare(ptr %merge_bb, !34, !DIExpression(), !110)
  %done = alloca i64, align 8, !dbg !111
  store i64 0, ptr %done, align 8, !dbg !111
    #dbg_declare(ptr %done, !35, !DIExpression(), !112)
  %ai = alloca i64, align 8, !dbg !113
  store i64 0, ptr %ai, align 8, !dbg !113
  br label %for.cond252, !dbg !113

and.rhs138:                                       ; preds = %then127
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !104
  %match_enum_type141 = load ptr, ptr %match_enum_type, align 8, !dbg !104
  %v.i64142 = ptrtoint ptr %match_enum_type141 to i64, !dbg !104
  %call143 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx140, i64 %v.i64142), !dbg !104
  %and.r144 = trunc i64 %call143 to i1, !dbg !104
  br label %and.merge139, !dbg !104

and.merge139:                                     ; preds = %and.rhs138, %then127
  %and145 = phi i64 [ 0, %then127 ], [ %call143, %and.rhs138 ], !dbg !104
  %cond146 = trunc i64 %and145 to i1, !dbg !104
  br i1 %cond146, label %then147, label %else148, !dbg !104

then147:                                          ; preds = %and.merge139
  %match_enum_type150 = load ptr, ptr %match_enum_type, align 8, !dbg !114
  %v.i64151 = ptrtoint ptr %match_enum_type150 to i64, !dbg !114
  %a.ptr = inttoptr i64 %v.i64151 to ptr, !dbg !114
  %call152 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !114
  %r.i64 = ptrtoint ptr %call152 to i64, !dbg !114
  %ename = alloca i64, align 8, !dbg !114
  store i64 %r.i64, ptr %ename, align 8, !dbg !114
    #dbg_declare(ptr %ename, !19, !DIExpression(), !115)
  %etypes = alloca i64, align 8, !dbg !116
  %call153 = call i64 @List.new(), !dbg !116
  store i64 %call153, ptr %etypes, align 8, !dbg !116
    #dbg_declare(ptr %etypes, !20, !DIExpression(), !117)
  %etypes154 = load i64, ptr %etypes, align 8, !dbg !116
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !116
  %xm.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !116
  %fget157 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr156), !dbg !116
  %call158 = call i64 @List.push(i64 %etypes154, i64 %fget157), !dbg !116
  %etypes159 = load i64, ptr %etypes, align 8, !dbg !116
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !116
  %xm.ptr161 = inttoptr i64 %ctx160 to ptr, !dbg !116
  %fget162 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr161), !dbg !116
  %call163 = call i64 @List.push(i64 %etypes159, i64 %fget162), !dbg !116
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !118
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !118
  %fget166 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr165), !dbg !118
  %etypes167 = load i64, ptr %etypes, align 8, !dbg !118
  %call168 = call i64 @vela_make_named_struct_typed(i64 %fget166, i64 %r.i64, i64 %etypes167, i64 0), !dbg !118
  store i64 %call168, ptr %enum_ty, align 8, !dbg !118
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !118
  %match_enum_type170 = load ptr, ptr %match_enum_type, align 8, !dbg !118
  %v.i64171 = ptrtoint ptr %match_enum_type170 to i64, !dbg !118
  %enum_ty172 = load i64, ptr %enum_ty, align 8, !dbg !118
  %call173 = call i64 @CodegenCtx.register_enum_llvm_type(i64 %ctx169, i64 %v.i64171, i64 %enum_ty172), !dbg !118
  br label %merge149, !dbg !118

else148:                                          ; preds = %and.merge139
  br label %merge149, !dbg !118

merge149:                                         ; preds = %else148, %then147
  %ifval174 = phi i64 [ %call173, %then147 ], [ 0, %else148 ], !dbg !118
  %enum_ty175 = load i64, ptr %enum_ty, align 8, !dbg !118
  %ne176 = icmp ne i64 %enum_ty175, 0, !dbg !118
  %ne.i64177 = zext i1 %ne176 to i64, !dbg !118
  %and.l178 = trunc i64 %ne.i64177 to i1, !dbg !118
  br i1 %and.l178, label %and.rhs179, label %and.merge180, !dbg !118

and.rhs179:                                       ; preds = %merge149
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !118
  %match_enum_type182 = load ptr, ptr %match_enum_type, align 8, !dbg !118
  %v.i64183 = ptrtoint ptr %match_enum_type182 to i64, !dbg !118
  %call184 = call i64 @CodegenCtx.enum_type_has_payload(i64 %ctx181, i64 %v.i64183), !dbg !118
  %and.r185 = trunc i64 %call184 to i1, !dbg !118
  br label %and.merge180, !dbg !118

and.merge180:                                     ; preds = %and.rhs179, %merge149
  %and186 = phi i64 [ 0, %merge149 ], [ %call184, %and.rhs179 ], !dbg !118
  %cond187 = trunc i64 %and186 to i1, !dbg !118
  br i1 %cond187, label %then188, label %else189, !dbg !118

then188:                                          ; preds = %and.merge180
  store i64 1, ptr %is_payload_enum, align 8, !dbg !119
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !120
  %xm.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !120
  %fget193 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr192), !dbg !120
  %call194 = call i64 @LLVMConstInt(i64 %fget193, i64 0, i64 0), !dbg !120
  %zero_val = alloca i64, align 8, !dbg !120
  store i64 %call194, ptr %zero_val, align 8, !dbg !120
    #dbg_declare(ptr %zero_val, !21, !DIExpression(), !121)
  %call195 = call i64 @LLVMBuildICmp(i64 %fget8, i64 32, i64 %call, i64 %call194, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !122
  %is_null = alloca i64, align 8, !dbg !122
  store i64 %call195, ptr %is_null, align 8, !dbg !122
    #dbg_declare(ptr %is_null, !22, !DIExpression(), !123)
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !124
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !124
  %fget198 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr197), !dbg !124
  %call199 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget198, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !124
  %gep_bb = alloca i64, align 8, !dbg !124
  store i64 %call199, ptr %gep_bb, align 8, !dbg !124
    #dbg_declare(ptr %gep_bb, !23, !DIExpression(), !125)
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !126
  %xm.ptr201 = inttoptr i64 %ctx200 to ptr, !dbg !126
  %fget202 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr201), !dbg !126
  %call203 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget202, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %null_bb = alloca i64, align 8, !dbg !126
  store i64 %call203, ptr %null_bb, align 8, !dbg !126
    #dbg_declare(ptr %null_bb, !24, !DIExpression(), !127)
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !128
  %xm.ptr205 = inttoptr i64 %ctx204 to ptr, !dbg !128
  %fget206 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr205), !dbg !128
  %call207 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget206, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !128
  %done_bb = alloca i64, align 8, !dbg !128
  store i64 %call207, ptr %done_bb, align 8, !dbg !128
    #dbg_declare(ptr %done_bb, !25, !DIExpression(), !129)
  %call208 = call i64 @LLVMBuildCondBr(i64 %fget8, i64 %call195, i64 %call203, i64 %call199), !dbg !128
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call199), !dbg !128
  %ctx209 = load i64, ptr %ctx, align 8, !dbg !130
  %xm.ptr210 = inttoptr i64 %ctx209 to ptr, !dbg !130
  %fget211 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr210), !dbg !130
  %call212 = call i64 @LLVMBuildIntToPtr(i64 %fget8, i64 %call, i64 %fget211, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !130
  %subject_ptr = alloca i64, align 8, !dbg !130
  store i64 %call212, ptr %subject_ptr, align 8, !dbg !130
    #dbg_declare(ptr %subject_ptr, !26, !DIExpression(), !131)
  %enum_ty213 = load i64, ptr %enum_ty, align 8, !dbg !132
  %call214 = call i64 @vela_build_struct_gep(i64 %fget8, i64 %enum_ty213, i64 %call212, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !132
  %tag_gep = alloca i64, align 8, !dbg !132
  store i64 %call214, ptr %tag_gep, align 8, !dbg !132
    #dbg_declare(ptr %tag_gep, !27, !DIExpression(), !133)
  %ctx215 = load i64, ptr %ctx, align 8, !dbg !134
  %xm.ptr216 = inttoptr i64 %ctx215 to ptr, !dbg !134
  %fget217 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr216), !dbg !134
  %call218 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %fget217, i64 %call214, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !134
  %tag_i8 = alloca i64, align 8, !dbg !134
  store i64 %call218, ptr %tag_i8, align 8, !dbg !134
    #dbg_declare(ptr %tag_i8, !28, !DIExpression(), !135)
  %ctx219 = load i64, ptr %ctx, align 8, !dbg !136
  %xm.ptr220 = inttoptr i64 %ctx219 to ptr, !dbg !136
  %fget221 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr220), !dbg !136
  %call222 = call i64 @LLVMBuildZExt(i64 %fget8, i64 %call218, i64 %fget221, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !136
  %tag_from_gep = alloca i64, align 8, !dbg !136
  store i64 %call222, ptr %tag_from_gep, align 8, !dbg !136
    #dbg_declare(ptr %tag_from_gep, !29, !DIExpression(), !137)
  %call223 = call i64 @LLVMBuildBr(i64 %fget8, i64 %call207), !dbg !136
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call203), !dbg !136
  %ctx224 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr225 = inttoptr i64 %ctx224 to ptr, !dbg !138
  %fget226 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr225), !dbg !138
  %call227 = call i64 @LLVMConstInt(i64 %fget226, i64 255, i64 0), !dbg !138
  %mask_val = alloca i64, align 8, !dbg !138
  store i64 %call227, ptr %mask_val, align 8, !dbg !138
    #dbg_declare(ptr %mask_val, !30, !DIExpression(), !139)
  %call228 = call i64 @LLVMBuildAnd(i64 %fget8, i64 %call, i64 %call227, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !140
  %tag_from_mask = alloca i64, align 8, !dbg !140
  store i64 %call228, ptr %tag_from_mask, align 8, !dbg !140
    #dbg_declare(ptr %tag_from_mask, !31, !DIExpression(), !141)
  %call229 = call i64 @LLVMBuildBr(i64 %fget8, i64 %call207), !dbg !140
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call207), !dbg !140
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !142
  %xm.ptr231 = inttoptr i64 %ctx230 to ptr, !dbg !142
  %fget232 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr231), !dbg !142
  %call233 = call i64 @LLVMBuildPhi(i64 %fget8, i64 %fget232, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !142
  store i64 %call233, ptr %tag121, align 8, !dbg !142
  %tag234 = load i64, ptr %tag121, align 8, !dbg !142
  call void @vela_phi_add_incoming2(i64 %tag234, i64 %call222, i64 %call199, i64 %call228, i64 %call203), !dbg !142
  br label %merge190, !dbg !142

else189:                                          ; preds = %and.merge180
  %ctx235 = load i64, ptr %ctx, align 8, !dbg !143
  %xm.ptr236 = inttoptr i64 %ctx235 to ptr, !dbg !143
  %fget237 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr236), !dbg !143
  %call238 = call i64 @LLVMConstInt(i64 %fget237, i64 255, i64 0), !dbg !143
  %mask = alloca i64, align 8, !dbg !143
  store i64 %call238, ptr %mask, align 8, !dbg !143
    #dbg_declare(ptr %mask, !32, !DIExpression(), !144)
  %call239 = call i64 @LLVMBuildAnd(i64 %fget8, i64 %call, i64 %call238, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !145
  store i64 %call239, ptr %tag121, align 8, !dbg !145
  br label %merge190, !dbg !145

merge190:                                         ; preds = %else189, %then188
  %ifval240 = phi i64 [ 0, %then188 ], [ %call239, %else189 ], !dbg !145
  br label %merge129, !dbg !145

for.cond252:                                      ; preds = %for.inc254, %merge129
  %i256 = load i64, ptr %ai, align 8, !dbg !113
  %cmp257 = icmp slt i64 %i256, %call12, !dbg !113
  br i1 %cmp257, label %for.body253, label %for.end255, !dbg !113

for.body253:                                      ; preds = %for.cond252
  %done258 = load i64, ptr %done, align 8, !dbg !113
  %not.cmp = icmp eq i64 %done258, 0, !dbg !113
  %not = zext i1 %not.cmp to i64, !dbg !113
  %cond259 = trunc i64 %not to i1, !dbg !113
  br i1 %cond259, label %then260, label %else261, !dbg !113

for.inc254:                                       ; preds = %merge262
  %i.cur755 = load i64, ptr %ai, align 8, !dbg !146
  %i.next756 = add i64 %i.cur755, 1, !dbg !146
  store i64 %i.next756, ptr %ai, align 8, !dbg !146
  br label %for.cond252, !dbg !146

for.end255:                                       ; preds = %for.cond252
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call251), !dbg !146
  %ctx757 = load i64, ptr %ctx, align 8, !dbg !147
  %xm.ptr758 = inttoptr i64 %ctx757 to ptr, !dbg !147
  %fget759 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr758), !dbg !147
  %call760 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %fget759, i64 %call16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !147
  ret i64 %call760, !dbg !147

then260:                                          ; preds = %for.body253
  %ai263 = load i64, ptr %ai, align 8, !dbg !148
  %idx264 = call i64 @List.__index(i64 %fget11, i64 %ai263), !dbg !148
  %arm = alloca i64, align 8, !dbg !148
  store i64 %idx264, ptr %arm, align 8, !dbg !148
    #dbg_declare(ptr %arm, !36, !DIExpression(), !149)
  %call265 = call i64 @MatchArm.__field_get_pattern(i64 %idx264), !dbg !150
  %pat = alloca i64, align 8, !dbg !150
  store i64 %call265, ptr %pat, align 8, !dbg !150
    #dbg_declare(ptr %pat, !37, !DIExpression(), !151)
  %call266 = call i64 @MatchArm.__field_get_body(i64 %idx264), !dbg !152
  %arm_body = alloca i64, align 8, !dbg !152
  store i64 %call266, ptr %arm_body, align 8, !dbg !152
    #dbg_declare(ptr %arm_body, !38, !DIExpression(), !153)
  %is_wildcard = alloca i64, align 8, !dbg !154
  store i64 0, ptr %is_wildcard, align 8, !dbg !154
    #dbg_declare(ptr %is_wildcard, !39, !DIExpression(), !155)
  %arm_tag_val = alloca i64, align 8, !dbg !156
  store i64 -1, ptr %arm_tag_val, align 8, !dbg !156
    #dbg_declare(ptr %arm_tag_val, !40, !DIExpression(), !157)
  %has_payload = alloca i64, align 8, !dbg !158
  store i64 0, ptr %has_payload, align 8, !dbg !158
    #dbg_declare(ptr %has_payload, !41, !DIExpression(), !159)
  %payload_name = alloca ptr, align 8, !dbg !160
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), ptr %payload_name, align 8, !dbg !160
    #dbg_declare(ptr %payload_name, !42, !DIExpression(), !161)
  %pat_enum_type = alloca ptr, align 8, !dbg !162
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), ptr %pat_enum_type, align 8, !dbg !162
    #dbg_declare(ptr %pat_enum_type, !43, !DIExpression(), !163)
  %pat_variant_name = alloca ptr, align 8, !dbg !164
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %pat_variant_name, align 8, !dbg !164
    #dbg_declare(ptr %pat_variant_name, !44, !DIExpression(), !165)
  %match.res267 = alloca i64, align 8, !dbg !164
  store i64 0, ptr %match.res267, align 8, !dbg !164
  %is.null268 = icmp eq i64 %call265, 0, !dbg !164
  br i1 %is.null268, label %tag.null270, label %tag.gep269, !dbg !164

else261:                                          ; preds = %for.body253
  br label %merge262, !dbg !146

merge262:                                         ; preds = %else261, %merge743
  %ifval754 = phi i64 [ %ifval753, %merge743 ], [ 0, %else261 ], !dbg !146
  br label %for.inc254, !dbg !146

tag.gep269:                                       ; preds = %then260
  %subj.ptr272 = inttoptr i64 %call265 to ptr, !dbg !164
  %tag.ptr273 = getelementptr inbounds nuw %Expr, ptr %subj.ptr272, i32 0, i32 0, !dbg !164
  %tag.i8274 = load i8, ptr %tag.ptr273, align 1, !dbg !164
  %tag.ext275 = zext i8 %tag.i8274 to i64, !dbg !164
  br label %tag.done271, !dbg !164

tag.null270:                                      ; preds = %then260
  %tag.mask276 = and i64 %call265, 255, !dbg !164
  br label %tag.done271, !dbg !164

tag.done271:                                      ; preds = %tag.null270, %tag.gep269
  %tag277 = phi i64 [ %tag.ext275, %tag.gep269 ], [ %tag.mask276, %tag.null270 ], !dbg !164
  %ctor.ptr280 = call ptr @Expr.Ident(), !dbg !164
  %ctag.ptr281 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr280, i32 0, i32 0, !dbg !164
  %ctag.i8282 = load i8, ptr %ctag.ptr281, align 1, !dbg !164
  %ctag283 = zext i8 %ctag.i8282 to i64, !dbg !164
  %match.cmp284 = icmp eq i64 %tag277, %ctag283, !dbg !164
  br i1 %match.cmp284, label %match.arm279, label %match.next285, !dbg !164

match.end278:                                     ; preds = %match.arm434, %match.end417, %merge365, %merge294
  %match.val435 = load i64, ptr %match.res267, align 8, !dbg !166
  %ctx436 = load i64, ptr %ctx, align 8, !dbg !167
  %xm.ptr437 = inttoptr i64 %ctx436 to ptr, !dbg !167
  %fget438 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr437), !dbg !167
  %call439 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget438, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !167
  %body_bb = alloca i64, align 8, !dbg !167
  store i64 %call439, ptr %body_bb, align 8, !dbg !167
    #dbg_declare(ptr %body_bb, !50, !DIExpression(), !168)
  %next_check = alloca i64, align 8, !dbg !169
  store i64 0, ptr %next_check, align 8, !dbg !169
    #dbg_declare(ptr %next_check, !51, !DIExpression(), !170)
  %is_wildcard440 = load i64, ptr %is_wildcard, align 8, !dbg !169
  %cond441 = trunc i64 %is_wildcard440 to i1, !dbg !169
  br i1 %cond441, label %then442, label %else443, !dbg !169

match.arm279:                                     ; preds = %tag.done271
  %subj.ptr2286 = inttoptr i64 %call265 to ptr, !dbg !164
  %pay.ptr287 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2286, i32 0, i32 1, !dbg !164
  %payload288 = load i64, ptr %pay.ptr287, align 8, !dbg !164
  %call289 = call i64 @IdentExpr.__field_get_name(i64 %payload288), !dbg !164
  %streq290 = call i64 @str_eq(i64 %call289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !164
  %cond291 = trunc i64 %streq290 to i1, !dbg !164
  br i1 %cond291, label %then292, label %else293, !dbg !164

match.next285:                                    ; preds = %tag.done271
  %ctor.ptr297 = call ptr @Expr.Call(), !dbg !171
  %ctag.ptr298 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr297, i32 0, i32 0, !dbg !171
  %ctag.i8299 = load i8, ptr %ctag.ptr298, align 1, !dbg !171
  %ctag300 = zext i8 %ctag.i8299 to i64, !dbg !171
  %match.cmp301 = icmp eq i64 %tag277, %ctag300, !dbg !171
  br i1 %match.cmp301, label %match.arm296, label %match.next302, !dbg !171

then292:                                          ; preds = %match.arm279
  store i64 1, ptr %is_wildcard, align 8, !dbg !171
  br label %merge294, !dbg !171

else293:                                          ; preds = %match.arm279
  br label %merge294, !dbg !171

merge294:                                         ; preds = %else293, %then292
  %ifval295 = phi i64 [ 1, %then292 ], [ 0, %else293 ], !dbg !171
  store i64 %ifval295, ptr %match.res267, align 8, !dbg !171
  br label %match.end278, !dbg !171

match.arm296:                                     ; preds = %match.next285
  %subj.ptr2303 = inttoptr i64 %call265 to ptr, !dbg !171
  %pay.ptr304 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2303, i32 0, i32 1, !dbg !171
  %payload305 = load i64, ptr %pay.ptr304, align 8, !dbg !171
  %call306 = call i64 @CallExpr.__field_get_func(i64 %payload305), !dbg !171
  %match.res307 = alloca i64, align 8, !dbg !171
  store i64 0, ptr %match.res307, align 8, !dbg !171
  %is.null308 = icmp eq i64 %call306, 0, !dbg !171
  br i1 %is.null308, label %tag.null310, label %tag.gep309, !dbg !171

match.next302:                                    ; preds = %match.next285
  %ctor.ptr394 = call ptr @Expr.Field(), !dbg !172
  %ctag.ptr395 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr394, i32 0, i32 0, !dbg !172
  %ctag.i8396 = load i8, ptr %ctag.ptr395, align 1, !dbg !172
  %ctag397 = zext i8 %ctag.i8396 to i64, !dbg !172
  %match.cmp398 = icmp eq i64 %tag277, %ctag397, !dbg !172
  br i1 %match.cmp398, label %match.arm393, label %match.next399, !dbg !172

tag.gep309:                                       ; preds = %match.arm296
  %subj.ptr312 = inttoptr i64 %call306 to ptr, !dbg !171
  %tag.ptr313 = getelementptr inbounds nuw %Expr, ptr %subj.ptr312, i32 0, i32 0, !dbg !171
  %tag.i8314 = load i8, ptr %tag.ptr313, align 1, !dbg !171
  %tag.ext315 = zext i8 %tag.i8314 to i64, !dbg !171
  br label %tag.done311, !dbg !171

tag.null310:                                      ; preds = %match.arm296
  %tag.mask316 = and i64 %call306, 255, !dbg !171
  br label %tag.done311, !dbg !171

tag.done311:                                      ; preds = %tag.null310, %tag.gep309
  %tag317 = phi i64 [ %tag.ext315, %tag.gep309 ], [ %tag.mask316, %tag.null310 ], !dbg !171
  %ctor.ptr320 = call ptr @Expr.Field(), !dbg !171
  %ctag.ptr321 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr320, i32 0, i32 0, !dbg !171
  %ctag.i8322 = load i8, ptr %ctag.ptr321, align 1, !dbg !171
  %ctag323 = zext i8 %ctag.i8322 to i64, !dbg !171
  %match.cmp324 = icmp eq i64 %tag317, %ctag323, !dbg !171
  br i1 %match.cmp324, label %match.arm319, label %match.next325, !dbg !171

match.end318:                                     ; preds = %match.arm358, %match.end342
  %match.val359 = load i64, ptr %match.res307, align 8, !dbg !173
  %call360 = call i64 @CallExpr.__field_get_args(i64 %payload305), !dbg !174
  %call_args = alloca i64, align 8, !dbg !174
  store i64 %call360, ptr %call_args, align 8, !dbg !174
    #dbg_declare(ptr %call_args, !47, !DIExpression(), !175)
  %call361 = call i64 @List.len(i64 %call360), !dbg !174
  %gt = icmp sgt i64 %call361, 0, !dbg !174
  %gt.i64 = zext i1 %gt to i64, !dbg !174
  %cond362 = trunc i64 %gt.i64 to i1, !dbg !174
  br i1 %cond362, label %then363, label %else364, !dbg !174

match.arm319:                                     ; preds = %tag.done311
  %subj.ptr2326 = inttoptr i64 %call306 to ptr, !dbg !171
  %pay.ptr327 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2326, i32 0, i32 1, !dbg !171
  %payload328 = load i64, ptr %pay.ptr327, align 8, !dbg !171
  %call329 = call i64 @FieldExpr.__field_get_field(i64 %payload328), !dbg !176
  %vname = alloca i64, align 8, !dbg !176
  store i64 %call329, ptr %vname, align 8, !dbg !176
    #dbg_declare(ptr %vname, !45, !DIExpression(), !177)
  %call330 = call i64 @FieldExpr.__field_get_x(i64 %payload328), !dbg !176
  %match.res331 = alloca i64, align 8, !dbg !176
  store i64 0, ptr %match.res331, align 8, !dbg !176
  %is.null332 = icmp eq i64 %call330, 0, !dbg !176
  br i1 %is.null332, label %tag.null334, label %tag.gep333, !dbg !176

match.next325:                                    ; preds = %tag.done311
  br label %match.arm358, !dbg !173

tag.gep333:                                       ; preds = %match.arm319
  %subj.ptr336 = inttoptr i64 %call330 to ptr, !dbg !176
  %tag.ptr337 = getelementptr inbounds nuw %Expr, ptr %subj.ptr336, i32 0, i32 0, !dbg !176
  %tag.i8338 = load i8, ptr %tag.ptr337, align 1, !dbg !176
  %tag.ext339 = zext i8 %tag.i8338 to i64, !dbg !176
  br label %tag.done335, !dbg !176

tag.null334:                                      ; preds = %match.arm319
  %tag.mask340 = and i64 %call330, 255, !dbg !176
  br label %tag.done335, !dbg !176

tag.done335:                                      ; preds = %tag.null334, %tag.gep333
  %tag341 = phi i64 [ %tag.ext339, %tag.gep333 ], [ %tag.mask340, %tag.null334 ], !dbg !176
  %ctor.ptr344 = call ptr @Expr.Ident(), !dbg !176
  %ctag.ptr345 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr344, i32 0, i32 0, !dbg !176
  %ctag.i8346 = load i8, ptr %ctag.ptr345, align 1, !dbg !176
  %ctag347 = zext i8 %ctag.i8346 to i64, !dbg !176
  %match.cmp348 = icmp eq i64 %tag341, %ctag347, !dbg !176
  br i1 %match.cmp348, label %match.arm343, label %match.next349, !dbg !176

match.end342:                                     ; preds = %match.arm356, %match.arm343
  %match.val357 = load i64, ptr %match.res331, align 8, !dbg !173
  store i64 %match.val357, ptr %match.res307, align 8, !dbg !173
  br label %match.end318, !dbg !173

match.arm343:                                     ; preds = %tag.done335
  %subj.ptr2350 = inttoptr i64 %call330 to ptr, !dbg !176
  %pay.ptr351 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2350, i32 0, i32 1, !dbg !176
  %payload352 = load i64, ptr %pay.ptr351, align 8, !dbg !176
  %call353 = call i64 @IdentExpr.__field_get_name(i64 %payload352), !dbg !178
  %tname = alloca i64, align 8, !dbg !178
  store i64 %call353, ptr %tname, align 8, !dbg !178
    #dbg_declare(ptr %tname, !46, !DIExpression(), !179)
  %ctx354 = load i64, ptr %ctx, align 8, !dbg !180
  %call355 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx354, i64 %call353, i64 %call329), !dbg !180
  store i64 %call355, ptr %arm_tag_val, align 8, !dbg !180
  store i64 %call353, ptr %pat_enum_type, align 8, !dbg !181
  store i64 %call329, ptr %pat_variant_name, align 8, !dbg !173
  store i64 %call329, ptr %match.res331, align 8, !dbg !173
  br label %match.end342, !dbg !173

match.next349:                                    ; preds = %tag.done335
  br label %match.arm356, !dbg !173

match.arm356:                                     ; preds = %match.next349
  br label %match.end342, !dbg !173

match.arm358:                                     ; preds = %match.next325
  br label %match.end318, !dbg !173

then363:                                          ; preds = %match.end318
  %idx366 = call i64 @List.__index(i64 %call360, i64 0), !dbg !174
  %match.res367 = alloca i64, align 8, !dbg !174
  store i64 0, ptr %match.res367, align 8, !dbg !174
  %is.null368 = icmp eq i64 %idx366, 0, !dbg !174
  br i1 %is.null368, label %tag.null370, label %tag.gep369, !dbg !174

else364:                                          ; preds = %match.end318
  br label %merge365, !dbg !172

merge365:                                         ; preds = %else364, %match.end378
  %ifval392 = phi i64 [ %match.val391, %match.end378 ], [ 0, %else364 ], !dbg !172
  store i64 %ifval392, ptr %match.res267, align 8, !dbg !172
  br label %match.end278, !dbg !172

tag.gep369:                                       ; preds = %then363
  %subj.ptr372 = inttoptr i64 %idx366 to ptr, !dbg !174
  %tag.ptr373 = getelementptr inbounds nuw %Expr, ptr %subj.ptr372, i32 0, i32 0, !dbg !174
  %tag.i8374 = load i8, ptr %tag.ptr373, align 1, !dbg !174
  %tag.ext375 = zext i8 %tag.i8374 to i64, !dbg !174
  br label %tag.done371, !dbg !174

tag.null370:                                      ; preds = %then363
  %tag.mask376 = and i64 %idx366, 255, !dbg !174
  br label %tag.done371, !dbg !174

tag.done371:                                      ; preds = %tag.null370, %tag.gep369
  %tag377 = phi i64 [ %tag.ext375, %tag.gep369 ], [ %tag.mask376, %tag.null370 ], !dbg !174
  %ctor.ptr380 = call ptr @Expr.Ident(), !dbg !174
  %ctag.ptr381 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr380, i32 0, i32 0, !dbg !174
  %ctag.i8382 = load i8, ptr %ctag.ptr381, align 1, !dbg !174
  %ctag383 = zext i8 %ctag.i8382 to i64, !dbg !174
  %match.cmp384 = icmp eq i64 %tag377, %ctag383, !dbg !174
  br i1 %match.cmp384, label %match.arm379, label %match.next385, !dbg !174

match.end378:                                     ; preds = %match.arm390, %match.arm379
  %match.val391 = load i64, ptr %match.res367, align 8, !dbg !172
  br label %merge365, !dbg !172

match.arm379:                                     ; preds = %tag.done371
  %subj.ptr2386 = inttoptr i64 %idx366 to ptr, !dbg !174
  %pay.ptr387 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2386, i32 0, i32 1, !dbg !174
  %payload388 = load i64, ptr %pay.ptr387, align 8, !dbg !174
  %call389 = call i64 @IdentExpr.__field_get_name(i64 %payload388), !dbg !182
  store i64 %call389, ptr %payload_name, align 8, !dbg !182
  store i64 1, ptr %has_payload, align 8, !dbg !172
  store i64 1, ptr %match.res367, align 8, !dbg !172
  br label %match.end378, !dbg !172

match.next385:                                    ; preds = %tag.done371
  br label %match.arm390, !dbg !172

match.arm390:                                     ; preds = %match.next385
  br label %match.end378, !dbg !172

match.arm393:                                     ; preds = %match.next302
  %subj.ptr2400 = inttoptr i64 %call265 to ptr, !dbg !172
  %pay.ptr401 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2400, i32 0, i32 1, !dbg !172
  %payload402 = load i64, ptr %pay.ptr401, align 8, !dbg !172
  %call403 = call i64 @FieldExpr.__field_get_field(i64 %payload402), !dbg !183
  %vname404 = alloca i64, align 8, !dbg !183
  store i64 %call403, ptr %vname404, align 8, !dbg !183
    #dbg_declare(ptr %vname404, !48, !DIExpression(), !184)
  %call405 = call i64 @FieldExpr.__field_get_x(i64 %payload402), !dbg !183
  %match.res406 = alloca i64, align 8, !dbg !183
  store i64 0, ptr %match.res406, align 8, !dbg !183
  %is.null407 = icmp eq i64 %call405, 0, !dbg !183
  br i1 %is.null407, label %tag.null409, label %tag.gep408, !dbg !183

match.next399:                                    ; preds = %match.next302
  br label %match.arm434, !dbg !185

tag.gep408:                                       ; preds = %match.arm393
  %subj.ptr411 = inttoptr i64 %call405 to ptr, !dbg !183
  %tag.ptr412 = getelementptr inbounds nuw %Expr, ptr %subj.ptr411, i32 0, i32 0, !dbg !183
  %tag.i8413 = load i8, ptr %tag.ptr412, align 1, !dbg !183
  %tag.ext414 = zext i8 %tag.i8413 to i64, !dbg !183
  br label %tag.done410, !dbg !183

tag.null409:                                      ; preds = %match.arm393
  %tag.mask415 = and i64 %call405, 255, !dbg !183
  br label %tag.done410, !dbg !183

tag.done410:                                      ; preds = %tag.null409, %tag.gep408
  %tag416 = phi i64 [ %tag.ext414, %tag.gep408 ], [ %tag.mask415, %tag.null409 ], !dbg !183
  %ctor.ptr419 = call ptr @Expr.Ident(), !dbg !183
  %ctag.ptr420 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr419, i32 0, i32 0, !dbg !183
  %ctag.i8421 = load i8, ptr %ctag.ptr420, align 1, !dbg !183
  %ctag422 = zext i8 %ctag.i8421 to i64, !dbg !183
  %match.cmp423 = icmp eq i64 %tag416, %ctag422, !dbg !183
  br i1 %match.cmp423, label %match.arm418, label %match.next424, !dbg !183

match.end417:                                     ; preds = %match.arm432, %match.arm418
  %match.val433 = load i64, ptr %match.res406, align 8, !dbg !185
  store i64 %match.val433, ptr %match.res267, align 8, !dbg !185
  br label %match.end278, !dbg !185

match.arm418:                                     ; preds = %tag.done410
  %subj.ptr2425 = inttoptr i64 %call405 to ptr, !dbg !183
  %pay.ptr426 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2425, i32 0, i32 1, !dbg !183
  %payload427 = load i64, ptr %pay.ptr426, align 8, !dbg !183
  %call428 = call i64 @IdentExpr.__field_get_name(i64 %payload427), !dbg !186
  %tname429 = alloca i64, align 8, !dbg !186
  store i64 %call428, ptr %tname429, align 8, !dbg !186
    #dbg_declare(ptr %tname429, !49, !DIExpression(), !187)
  %ctx430 = load i64, ptr %ctx, align 8, !dbg !185
  %call431 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx430, i64 %call428, i64 %call403), !dbg !185
  store i64 %call431, ptr %arm_tag_val, align 8, !dbg !185
  store i64 %call431, ptr %match.res406, align 8, !dbg !185
  br label %match.end417, !dbg !185

match.next424:                                    ; preds = %tag.done410
  br label %match.arm432, !dbg !185

match.arm432:                                     ; preds = %match.next424
  br label %match.end417, !dbg !185

match.arm434:                                     ; preds = %match.next399
  store i64 1, ptr %is_wildcard, align 8, !dbg !166
  store i64 1, ptr %match.res267, align 8, !dbg !166
  br label %match.end278, !dbg !166

then442:                                          ; preds = %match.end278
  %call445 = call i64 @LLVMBuildBr(i64 %fget8, i64 %call439), !dbg !169
  br label %merge444, !dbg !169

else443:                                          ; preds = %match.end278
  %tag_const = alloca i64, align 8, !dbg !188
  store i64 0, ptr %tag_const, align 8, !dbg !188
    #dbg_declare(ptr %tag_const, !52, !DIExpression(), !189)
  %arm_tag_val446 = load i64, ptr %arm_tag_val, align 8, !dbg !188
  %eq447 = icmp eq i64 %arm_tag_val446, -1, !dbg !188
  %eq.i64448 = zext i1 %eq447 to i64, !dbg !188
  %cond449 = trunc i64 %eq.i64448 to i1, !dbg !188
  br i1 %cond449, label %then450, label %else451, !dbg !188

merge444:                                         ; preds = %merge648, %then442
  %ifval657 = phi i64 [ %call445, %then442 ], [ %ifval656, %merge648 ], !dbg !190
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %call439), !dbg !190
  %ctx658 = load i64, ptr %ctx, align 8, !dbg !190
  %call659 = call i64 @CodegenCtx.push_scope(i64 %ctx658), !dbg !190
  %has_payload660 = load i64, ptr %has_payload, align 8, !dbg !190
  %cond661 = trunc i64 %has_payload660 to i1, !dbg !190
  br i1 %cond661, label %then662, label %else663, !dbg !190

then450:                                          ; preds = %else443
  %ctor_name = alloca ptr, align 8, !dbg !191
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), ptr %ctor_name, align 8, !dbg !191
    #dbg_declare(ptr %ctor_name, !53, !DIExpression(), !192)
  %match.res453 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %match.res453, align 8, !dbg !191
  %is.null454 = icmp eq i64 %call265, 0, !dbg !191
  br i1 %is.null454, label %tag.null456, label %tag.gep455, !dbg !191

else451:                                          ; preds = %else443
  %ctx634 = load i64, ptr %ctx, align 8, !dbg !193
  %xm.ptr635 = inttoptr i64 %ctx634 to ptr, !dbg !193
  %fget636 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr635), !dbg !193
  %arm_tag_val637 = load i64, ptr %arm_tag_val, align 8, !dbg !193
  %call638 = call i64 @LLVMConstInt(i64 %fget636, i64 %arm_tag_val637, i64 0), !dbg !193
  store i64 %call638, ptr %tag_const, align 8, !dbg !193
  br label %merge452, !dbg !193

merge452:                                         ; preds = %else451, %merge583
  %ifval639 = phi i64 [ %ifval633, %merge583 ], [ %call638, %else451 ], !dbg !193
  %tag640 = load i64, ptr %tag121, align 8, !dbg !194
  %tag_const641 = load i64, ptr %tag_const, align 8, !dbg !194
  %call642 = call i64 @LLVMBuildICmp(i64 %fget8, i64 32, i64 %tag640, i64 %tag_const641, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !194
  %cmp643 = alloca i64, align 8, !dbg !194
  store i64 %call642, ptr %cmp643, align 8, !dbg !194
    #dbg_declare(ptr %cmp643, !66, !DIExpression(), !195)
  %ai644 = load i64, ptr %ai, align 8, !dbg !194
  %add = add i64 %ai644, 1, !dbg !194
  %lt = icmp slt i64 %add, %call12, !dbg !194
  %lt.i64 = zext i1 %lt to i64, !dbg !194
  %cond645 = trunc i64 %lt.i64 to i1, !dbg !194
  br i1 %cond645, label %then646, label %else647, !dbg !194

tag.gep455:                                       ; preds = %then450
  %subj.ptr458 = inttoptr i64 %call265 to ptr, !dbg !191
  %tag.ptr459 = getelementptr inbounds nuw %Expr, ptr %subj.ptr458, i32 0, i32 0, !dbg !191
  %tag.i8460 = load i8, ptr %tag.ptr459, align 1, !dbg !191
  %tag.ext461 = zext i8 %tag.i8460 to i64, !dbg !191
  br label %tag.done457, !dbg !191

tag.null456:                                      ; preds = %then450
  %tag.mask462 = and i64 %call265, 255, !dbg !191
  br label %tag.done457, !dbg !191

tag.done457:                                      ; preds = %tag.null456, %tag.gep455
  %tag463 = phi i64 [ %tag.ext461, %tag.gep455 ], [ %tag.mask462, %tag.null456 ], !dbg !191
  %ctor.ptr466 = call ptr @Expr.Call(), !dbg !191
  %ctag.ptr467 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr466, i32 0, i32 0, !dbg !191
  %ctag.i8468 = load i8, ptr %ctag.ptr467, align 1, !dbg !191
  %ctag469 = zext i8 %ctag.i8468 to i64, !dbg !191
  %match.cmp470 = icmp eq i64 %tag463, %ctag469, !dbg !191
  br i1 %match.cmp470, label %match.arm465, label %match.next471, !dbg !191

match.end464:                                     ; preds = %match.arm573, %match.end555, %match.end487
  %match.val574 = load i64, ptr %match.res453, align 8, !dbg !196
  %ctor_name575 = load ptr, ptr %ctor_name, align 8, !dbg !196
  %v.i64576 = ptrtoint ptr %ctor_name575 to i64, !dbg !196
  %streq577 = call i64 @str_eq(i64 %v.i64576, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !196
  %strne.cmp578 = icmp eq i64 %streq577, 0, !dbg !196
  %strne579 = zext i1 %strne.cmp578 to i64, !dbg !196
  %cond580 = trunc i64 %strne579 to i1, !dbg !196
  br i1 %cond580, label %then581, label %else582, !dbg !196

match.arm465:                                     ; preds = %tag.done457
  %subj.ptr2472 = inttoptr i64 %call265 to ptr, !dbg !191
  %pay.ptr473 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2472, i32 0, i32 1, !dbg !191
  %payload474 = load i64, ptr %pay.ptr473, align 8, !dbg !191
  %call475 = call i64 @CallExpr.__field_get_func(i64 %payload474), !dbg !191
  %match.res476 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %match.res476, align 8, !dbg !191
  %is.null477 = icmp eq i64 %call475, 0, !dbg !191
  br i1 %is.null477, label %tag.null479, label %tag.gep478, !dbg !191

match.next471:                                    ; preds = %tag.done457
  %ctor.ptr532 = call ptr @Expr.Field(), !dbg !197
  %ctag.ptr533 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr532, i32 0, i32 0, !dbg !197
  %ctag.i8534 = load i8, ptr %ctag.ptr533, align 1, !dbg !197
  %ctag535 = zext i8 %ctag.i8534 to i64, !dbg !197
  %match.cmp536 = icmp eq i64 %tag463, %ctag535, !dbg !197
  br i1 %match.cmp536, label %match.arm531, label %match.next537, !dbg !197

tag.gep478:                                       ; preds = %match.arm465
  %subj.ptr481 = inttoptr i64 %call475 to ptr, !dbg !191
  %tag.ptr482 = getelementptr inbounds nuw %Expr, ptr %subj.ptr481, i32 0, i32 0, !dbg !191
  %tag.i8483 = load i8, ptr %tag.ptr482, align 1, !dbg !191
  %tag.ext484 = zext i8 %tag.i8483 to i64, !dbg !191
  br label %tag.done480, !dbg !191

tag.null479:                                      ; preds = %match.arm465
  %tag.mask485 = and i64 %call475, 255, !dbg !191
  br label %tag.done480, !dbg !191

tag.done480:                                      ; preds = %tag.null479, %tag.gep478
  %tag486 = phi i64 [ %tag.ext484, %tag.gep478 ], [ %tag.mask485, %tag.null479 ], !dbg !191
  %ctor.ptr489 = call ptr @Expr.Field(), !dbg !191
  %ctag.ptr490 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr489, i32 0, i32 0, !dbg !191
  %ctag.i8491 = load i8, ptr %ctag.ptr490, align 1, !dbg !191
  %ctag492 = zext i8 %ctag.i8491 to i64, !dbg !191
  %match.cmp493 = icmp eq i64 %tag486, %ctag492, !dbg !191
  br i1 %match.cmp493, label %match.arm488, label %match.next494, !dbg !191

match.end487:                                     ; preds = %match.arm529, %match.end511
  %match.val530 = load i64, ptr %match.res476, align 8, !dbg !197
  store i64 %match.val530, ptr %match.res453, align 8, !dbg !197
  br label %match.end464, !dbg !197

match.arm488:                                     ; preds = %tag.done480
  %subj.ptr2495 = inttoptr i64 %call475 to ptr, !dbg !191
  %pay.ptr496 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2495, i32 0, i32 1, !dbg !191
  %payload497 = load i64, ptr %pay.ptr496, align 8, !dbg !191
  %call498 = call i64 @FieldExpr.__field_get_field(i64 %payload497), !dbg !198
  %pvn = alloca i64, align 8, !dbg !198
  store i64 %call498, ptr %pvn, align 8, !dbg !198
    #dbg_declare(ptr %pvn, !54, !DIExpression(), !199)
  %call499 = call i64 @FieldExpr.__field_get_x(i64 %payload497), !dbg !198
  %match.res500 = alloca i64, align 8, !dbg !198
  store i64 0, ptr %match.res500, align 8, !dbg !198
  %is.null501 = icmp eq i64 %call499, 0, !dbg !198
  br i1 %is.null501, label %tag.null503, label %tag.gep502, !dbg !198

match.next494:                                    ; preds = %tag.done480
  br label %match.arm529, !dbg !197

tag.gep502:                                       ; preds = %match.arm488
  %subj.ptr505 = inttoptr i64 %call499 to ptr, !dbg !198
  %tag.ptr506 = getelementptr inbounds nuw %Expr, ptr %subj.ptr505, i32 0, i32 0, !dbg !198
  %tag.i8507 = load i8, ptr %tag.ptr506, align 1, !dbg !198
  %tag.ext508 = zext i8 %tag.i8507 to i64, !dbg !198
  br label %tag.done504, !dbg !198

tag.null503:                                      ; preds = %match.arm488
  %tag.mask509 = and i64 %call499, 255, !dbg !198
  br label %tag.done504, !dbg !198

tag.done504:                                      ; preds = %tag.null503, %tag.gep502
  %tag510 = phi i64 [ %tag.ext508, %tag.gep502 ], [ %tag.mask509, %tag.null503 ], !dbg !198
  %ctor.ptr513 = call ptr @Expr.Ident(), !dbg !198
  %ctag.ptr514 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr513, i32 0, i32 0, !dbg !198
  %ctag.i8515 = load i8, ptr %ctag.ptr514, align 1, !dbg !198
  %ctag516 = zext i8 %ctag.i8515 to i64, !dbg !198
  %match.cmp517 = icmp eq i64 %tag510, %ctag516, !dbg !198
  br i1 %match.cmp517, label %match.arm512, label %match.next518, !dbg !198

match.end511:                                     ; preds = %match.arm527, %match.arm512
  %match.val528 = load i64, ptr %match.res500, align 8, !dbg !197
  store i64 %match.val528, ptr %match.res476, align 8, !dbg !197
  br label %match.end487, !dbg !197

match.arm512:                                     ; preds = %tag.done504
  %subj.ptr2519 = inttoptr i64 %call499 to ptr, !dbg !198
  %pay.ptr520 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2519, i32 0, i32 1, !dbg !198
  %payload521 = load i64, ptr %pay.ptr520, align 8, !dbg !198
  %call522 = call i64 @IdentExpr.__field_get_name(i64 %payload521), !dbg !197
  %a.ptr523 = inttoptr i64 %call522 to ptr, !dbg !197
  %a.ptr524 = inttoptr i64 %call498 to ptr, !dbg !197
  %call525 = call ptr @vela_str_concat3(ptr %a.ptr523, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), ptr %a.ptr524), !dbg !197
  %r.i64526 = ptrtoint ptr %call525 to i64, !dbg !197
  store i64 %r.i64526, ptr %ctor_name, align 8, !dbg !197
  store i64 %r.i64526, ptr %match.res500, align 8, !dbg !197
  br label %match.end511, !dbg !197

match.next518:                                    ; preds = %tag.done504
  br label %match.arm527, !dbg !197

match.arm527:                                     ; preds = %match.next518
  br label %match.end511, !dbg !197

match.arm529:                                     ; preds = %match.next494
  br label %match.end487, !dbg !197

match.arm531:                                     ; preds = %match.next471
  %subj.ptr2538 = inttoptr i64 %call265 to ptr, !dbg !197
  %pay.ptr539 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2538, i32 0, i32 1, !dbg !197
  %payload540 = load i64, ptr %pay.ptr539, align 8, !dbg !197
  %call541 = call i64 @FieldExpr.__field_get_field(i64 %payload540), !dbg !200
  %pvn542 = alloca i64, align 8, !dbg !200
  store i64 %call541, ptr %pvn542, align 8, !dbg !200
    #dbg_declare(ptr %pvn542, !55, !DIExpression(), !201)
  %call543 = call i64 @FieldExpr.__field_get_x(i64 %payload540), !dbg !200
  %match.res544 = alloca i64, align 8, !dbg !200
  store i64 0, ptr %match.res544, align 8, !dbg !200
  %is.null545 = icmp eq i64 %call543, 0, !dbg !200
  br i1 %is.null545, label %tag.null547, label %tag.gep546, !dbg !200

match.next537:                                    ; preds = %match.next471
  br label %match.arm573, !dbg !196

tag.gep546:                                       ; preds = %match.arm531
  %subj.ptr549 = inttoptr i64 %call543 to ptr, !dbg !200
  %tag.ptr550 = getelementptr inbounds nuw %Expr, ptr %subj.ptr549, i32 0, i32 0, !dbg !200
  %tag.i8551 = load i8, ptr %tag.ptr550, align 1, !dbg !200
  %tag.ext552 = zext i8 %tag.i8551 to i64, !dbg !200
  br label %tag.done548, !dbg !200

tag.null547:                                      ; preds = %match.arm531
  %tag.mask553 = and i64 %call543, 255, !dbg !200
  br label %tag.done548, !dbg !200

tag.done548:                                      ; preds = %tag.null547, %tag.gep546
  %tag554 = phi i64 [ %tag.ext552, %tag.gep546 ], [ %tag.mask553, %tag.null547 ], !dbg !200
  %ctor.ptr557 = call ptr @Expr.Ident(), !dbg !200
  %ctag.ptr558 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr557, i32 0, i32 0, !dbg !200
  %ctag.i8559 = load i8, ptr %ctag.ptr558, align 1, !dbg !200
  %ctag560 = zext i8 %ctag.i8559 to i64, !dbg !200
  %match.cmp561 = icmp eq i64 %tag554, %ctag560, !dbg !200
  br i1 %match.cmp561, label %match.arm556, label %match.next562, !dbg !200

match.end555:                                     ; preds = %match.arm571, %match.arm556
  %match.val572 = load i64, ptr %match.res544, align 8, !dbg !196
  store i64 %match.val572, ptr %match.res453, align 8, !dbg !196
  br label %match.end464, !dbg !196

match.arm556:                                     ; preds = %tag.done548
  %subj.ptr2563 = inttoptr i64 %call543 to ptr, !dbg !200
  %pay.ptr564 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2563, i32 0, i32 1, !dbg !200
  %payload565 = load i64, ptr %pay.ptr564, align 8, !dbg !200
  %call566 = call i64 @IdentExpr.__field_get_name(i64 %payload565), !dbg !196
  %a.ptr567 = inttoptr i64 %call566 to ptr, !dbg !196
  %a.ptr568 = inttoptr i64 %call541 to ptr, !dbg !196
  %call569 = call ptr @vela_str_concat3(ptr %a.ptr567, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), ptr %a.ptr568), !dbg !196
  %r.i64570 = ptrtoint ptr %call569 to i64, !dbg !196
  store i64 %r.i64570, ptr %ctor_name, align 8, !dbg !196
  store i64 %r.i64570, ptr %match.res544, align 8, !dbg !196
  br label %match.end555, !dbg !196

match.next562:                                    ; preds = %tag.done548
  br label %match.arm571, !dbg !196

match.arm571:                                     ; preds = %match.next562
  br label %match.end555, !dbg !196

match.arm573:                                     ; preds = %match.next537
  br label %match.end464, !dbg !196

then581:                                          ; preds = %match.end464
  %is_payload_enum584 = load i64, ptr %is_payload_enum, align 8, !dbg !196
  %cond585 = trunc i64 %is_payload_enum584 to i1, !dbg !196
  br i1 %cond585, label %then586, label %else587, !dbg !196

else582:                                          ; preds = %match.end464
  %ctx628 = load i64, ptr %ctx, align 8, !dbg !202
  %xm.ptr629 = inttoptr i64 %ctx628 to ptr, !dbg !202
  %fget630 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr629), !dbg !202
  %arm_tag_val631 = load i64, ptr %arm_tag_val, align 8, !dbg !202
  %call632 = call i64 @LLVMConstInt(i64 %fget630, i64 %arm_tag_val631, i64 0), !dbg !202
  store i64 %call632, ptr %tag_const, align 8, !dbg !202
  br label %merge583, !dbg !202

merge583:                                         ; preds = %else582, %merge588
  %ifval633 = phi i64 [ %ifval627, %merge588 ], [ %call632, %else582 ], !dbg !202
  br label %merge452, !dbg !202

then586:                                          ; preds = %then581
  %ctx589 = load i64, ptr %ctx, align 8, !dbg !203
  %ctor_name590 = load ptr, ptr %ctor_name, align 8, !dbg !203
  %v.i64591 = ptrtoint ptr %ctor_name590 to i64, !dbg !203
  %call592 = call i64 @get_or_declare_fn(i64 %ctx589, i64 %v.i64591, i64 0), !dbg !203
  %ctor_fn = alloca i64, align 8, !dbg !203
  store i64 %call592, ptr %ctor_fn, align 8, !dbg !203
    #dbg_declare(ptr %ctor_fn, !56, !DIExpression(), !204)
  %ctx593 = load i64, ptr %ctx, align 8, !dbg !205
  %xm.ptr594 = inttoptr i64 %ctx593 to ptr, !dbg !205
  %fget595 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr594), !dbg !205
  %call596 = call i64 @LLVMFunctionType(i64 %fget595, i64 0, i64 0, i64 0), !dbg !205
  %ctor_ty = alloca i64, align 8, !dbg !205
  store i64 %call596, ptr %ctor_ty, align 8, !dbg !205
    #dbg_declare(ptr %ctor_ty, !57, !DIExpression(), !206)
  %no_args = alloca i64, align 8, !dbg !207
  %call597 = call i64 @List.new(), !dbg !207
  store i64 %call597, ptr %no_args, align 8, !dbg !207
    #dbg_declare(ptr %no_args, !58, !DIExpression(), !208)
  %no_args598 = load i64, ptr %no_args, align 8, !dbg !209
  %call599 = call i64 @vela_build_call(i64 %fget8, i64 %call596, i64 %call592, i64 %no_args598, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !209
  %ctor_result = alloca i64, align 8, !dbg !209
  store i64 %call599, ptr %ctor_result, align 8, !dbg !209
    #dbg_declare(ptr %ctor_result, !59, !DIExpression(), !210)
  %ctx600 = load i64, ptr %ctx, align 8, !dbg !211
  %match_enum_type601 = load ptr, ptr %match_enum_type, align 8, !dbg !211
  %v.i64602 = ptrtoint ptr %match_enum_type601 to i64, !dbg !211
  %call603 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx600, i64 %v.i64602), !dbg !211
  %c_enum_ty = alloca i64, align 8, !dbg !211
  store i64 %call603, ptr %c_enum_ty, align 8, !dbg !211
    #dbg_declare(ptr %c_enum_ty, !60, !DIExpression(), !212)
  %call604 = call i64 @vela_build_struct_gep(i64 %fget8, i64 %call603, i64 %call599, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !213
  %ctag_gep = alloca i64, align 8, !dbg !213
  store i64 %call604, ptr %ctag_gep, align 8, !dbg !213
    #dbg_declare(ptr %ctag_gep, !61, !DIExpression(), !214)
  %ctx605 = load i64, ptr %ctx, align 8, !dbg !215
  %xm.ptr606 = inttoptr i64 %ctx605 to ptr, !dbg !215
  %fget607 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr606), !dbg !215
  %call608 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %fget607, i64 %call604, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !215
  %ctag_i8 = alloca i64, align 8, !dbg !215
  store i64 %call608, ptr %ctag_i8, align 8, !dbg !215
    #dbg_declare(ptr %ctag_i8, !62, !DIExpression(), !216)
  %ctx609 = load i64, ptr %ctx, align 8, !dbg !217
  %xm.ptr610 = inttoptr i64 %ctx609 to ptr, !dbg !217
  %fget611 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr610), !dbg !217
  %call612 = call i64 @LLVMBuildZExt(i64 %fget8, i64 %call608, i64 %fget611, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !217
  store i64 %call612, ptr %tag_const, align 8, !dbg !217
  br label %merge588, !dbg !217

else587:                                          ; preds = %then581
  %ctx613 = load i64, ptr %ctx, align 8, !dbg !218
  %ctor_name614 = load ptr, ptr %ctor_name, align 8, !dbg !218
  %v.i64615 = ptrtoint ptr %ctor_name614 to i64, !dbg !218
  %call616 = call i64 @get_or_declare_fn(i64 %ctx613, i64 %v.i64615, i64 0), !dbg !218
  %ctor_fn617 = alloca i64, align 8, !dbg !218
  store i64 %call616, ptr %ctor_fn617, align 8, !dbg !218
    #dbg_declare(ptr %ctor_fn617, !63, !DIExpression(), !219)
  %ctx618 = load i64, ptr %ctx, align 8, !dbg !220
  %xm.ptr619 = inttoptr i64 %ctx618 to ptr, !dbg !220
  %fget620 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr619), !dbg !220
  %call621 = call i64 @LLVMFunctionType(i64 %fget620, i64 0, i64 0, i64 0), !dbg !220
  %ctor_ty622 = alloca i64, align 8, !dbg !220
  store i64 %call621, ptr %ctor_ty622, align 8, !dbg !220
    #dbg_declare(ptr %ctor_ty622, !64, !DIExpression(), !221)
  %no_args623 = alloca i64, align 8, !dbg !222
  %call624 = call i64 @List.new(), !dbg !222
  store i64 %call624, ptr %no_args623, align 8, !dbg !222
    #dbg_declare(ptr %no_args623, !65, !DIExpression(), !223)
  %no_args625 = load i64, ptr %no_args623, align 8, !dbg !224
  %call626 = call i64 @vela_build_call(i64 %fget8, i64 %call621, i64 %call616, i64 %no_args625, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !224
  store i64 %call626, ptr %tag_const, align 8, !dbg !224
  br label %merge588, !dbg !224

merge588:                                         ; preds = %else587, %then586
  %ifval627 = phi i64 [ %call612, %then586 ], [ %call626, %else587 ], !dbg !224
  br label %merge583, !dbg !224

then646:                                          ; preds = %merge452
  %ctx649 = load i64, ptr %ctx, align 8, !dbg !190
  %xm.ptr650 = inttoptr i64 %ctx649 to ptr, !dbg !190
  %fget651 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr650), !dbg !190
  %call652 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget651, i64 %fget5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !190
  store i64 %call652, ptr %next_check, align 8, !dbg !190
  %next_check653 = load i64, ptr %next_check, align 8, !dbg !190
  %call654 = call i64 @LLVMBuildCondBr(i64 %fget8, i64 %call642, i64 %call439, i64 %next_check653), !dbg !190
  br label %merge648, !dbg !190

else647:                                          ; preds = %merge452
  %call655 = call i64 @LLVMBuildCondBr(i64 %fget8, i64 %call642, i64 %call439, i64 %call251), !dbg !190
  br label %merge648, !dbg !190

merge648:                                         ; preds = %else647, %then646
  %ifval656 = phi i64 [ %call654, %then646 ], [ %call655, %else647 ], !dbg !190
  br label %merge444, !dbg !190

then662:                                          ; preds = %merge444
  %is_payload_enum665 = load i64, ptr %is_payload_enum, align 8, !dbg !190
  %cond666 = trunc i64 %is_payload_enum665 to i1, !dbg !190
  br i1 %cond666, label %then667, label %else668, !dbg !190

else663:                                          ; preds = %merge444
  br label %merge664, !dbg !225

merge664:                                         ; preds = %else663, %merge669
  %ifval714 = phi i64 [ %ifval713, %merge669 ], [ 0, %else663 ], !dbg !225
  %ctx715 = load i64, ptr %ctx, align 8, !dbg !226
  %call716 = call i64 @codegen_expr(i64 %ctx715, i64 %call266), !dbg !226
  %body_val = alloca i64, align 8, !dbg !226
  store i64 %call716, ptr %body_val, align 8, !dbg !226
    #dbg_declare(ptr %body_val, !75, !DIExpression(), !227)
  %call717 = call i64 @LLVMGetInsertBlock(i64 %fget8), !dbg !228
  %exit_bb = alloca i64, align 8, !dbg !228
  store i64 %call717, ptr %exit_bb, align 8, !dbg !228
    #dbg_declare(ptr %exit_bb, !76, !DIExpression(), !229)
  %call718 = call i64 @LLVMGetBasicBlockTerminator(i64 %call717), !dbg !230
  %ne719 = icmp ne i64 %call718, 0, !dbg !230
  %ne.i64720 = zext i1 %ne719 to i64, !dbg !230
  %has_term = alloca i64, align 8, !dbg !230
  store i64 %ne.i64720, ptr %has_term, align 8, !dbg !230
    #dbg_declare(ptr %has_term, !77, !DIExpression(), !231)
  %ctx721 = load i64, ptr %ctx, align 8, !dbg !230
  %call722 = call i64 @CodegenCtx.pop_scope(i64 %ctx721), !dbg !230
  %not.cmp723 = icmp eq i64 %ne.i64720, 0, !dbg !230
  %not724 = zext i1 %not.cmp723 to i64, !dbg !230
  %cond725 = trunc i64 %not724 to i1, !dbg !230
  br i1 %cond725, label %then726, label %else727, !dbg !230

then667:                                          ; preds = %then662
  %ctx670 = load i64, ptr %ctx, align 8, !dbg !232
  %pat_enum_type671 = load ptr, ptr %pat_enum_type, align 8, !dbg !232
  %v.i64672 = ptrtoint ptr %pat_enum_type671 to i64, !dbg !232
  %call673 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx670, i64 %v.i64672), !dbg !232
  %e_ty = alloca i64, align 8, !dbg !232
  store i64 %call673, ptr %e_ty, align 8, !dbg !232
    #dbg_declare(ptr %e_ty, !67, !DIExpression(), !233)
  %ctx674 = load i64, ptr %ctx, align 8, !dbg !234
  %xm.ptr675 = inttoptr i64 %ctx674 to ptr, !dbg !234
  %fget676 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr675), !dbg !234
  %call677 = call i64 @LLVMBuildIntToPtr(i64 %fget8, i64 %call, i64 %fget676, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !234
  %subj_ptr = alloca i64, align 8, !dbg !234
  store i64 %call677, ptr %subj_ptr, align 8, !dbg !234
    #dbg_declare(ptr %subj_ptr, !68, !DIExpression(), !235)
  %call678 = call i64 @vela_build_struct_gep(i64 %fget8, i64 %call673, i64 %call677, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !236
  %pay_gep = alloca i64, align 8, !dbg !236
  store i64 %call678, ptr %pay_gep, align 8, !dbg !236
    #dbg_declare(ptr %pay_gep, !69, !DIExpression(), !237)
  %ctx679 = load i64, ptr %ctx, align 8, !dbg !238
  %xm.ptr680 = inttoptr i64 %ctx679 to ptr, !dbg !238
  %fget681 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr680), !dbg !238
  %call682 = call i64 @LLVMBuildLoad2(i64 %fget8, i64 %fget681, i64 %call678, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !238
  %payload683 = alloca i64, align 8, !dbg !238
  store i64 %call682, ptr %payload683, align 8, !dbg !238
    #dbg_declare(ptr %payload683, !70, !DIExpression(), !239)
  %pt = alloca i64, align 8, !dbg !240
  %ctx684 = load i64, ptr %ctx, align 8, !dbg !240
  %pat_enum_type685 = load ptr, ptr %pat_enum_type, align 8, !dbg !240
  %v.i64686 = ptrtoint ptr %pat_enum_type685 to i64, !dbg !240
  %pat_variant_name687 = load ptr, ptr %pat_variant_name, align 8, !dbg !240
  %v.i64688 = ptrtoint ptr %pat_variant_name687 to i64, !dbg !240
  %call689 = call i64 @CodegenCtx.lookup_enum_payload_type(i64 %ctx684, i64 %v.i64686, i64 %v.i64688), !dbg !240
  store i64 %call689, ptr %pt, align 8, !dbg !240
    #dbg_declare(ptr %pt, !71, !DIExpression(), !241)
  %ctx690 = load i64, ptr %ctx, align 8, !dbg !240
  %payload_name691 = load ptr, ptr %payload_name, align 8, !dbg !240
  %v.i64692 = ptrtoint ptr %payload_name691 to i64, !dbg !240
  %pt693 = load i64, ptr %pt, align 8, !dbg !240
  %call694 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx690, i64 %v.i64692, i64 %call682, i64 0, i64 %pt693), !dbg !240
  br label %merge669, !dbg !240

else668:                                          ; preds = %then662
  %ctx695 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr696 = inttoptr i64 %ctx695 to ptr, !dbg !242
  %fget697 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr696), !dbg !242
  %call698 = call i64 @LLVMConstInt(i64 %fget697, i64 8, i64 0), !dbg !242
  %eight = alloca i64, align 8, !dbg !242
  store i64 %call698, ptr %eight, align 8, !dbg !242
    #dbg_declare(ptr %eight, !72, !DIExpression(), !243)
  %call699 = call i64 @LLVMBuildAShr(i64 %fget8, i64 %call, i64 %call698, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !244
  %payload700 = alloca i64, align 8, !dbg !244
  store i64 %call699, ptr %payload700, align 8, !dbg !244
    #dbg_declare(ptr %payload700, !73, !DIExpression(), !245)
  %pt701 = alloca i64, align 8, !dbg !225
  %ctx702 = load i64, ptr %ctx, align 8, !dbg !225
  %pat_enum_type703 = load ptr, ptr %pat_enum_type, align 8, !dbg !225
  %v.i64704 = ptrtoint ptr %pat_enum_type703 to i64, !dbg !225
  %pat_variant_name705 = load ptr, ptr %pat_variant_name, align 8, !dbg !225
  %v.i64706 = ptrtoint ptr %pat_variant_name705 to i64, !dbg !225
  %call707 = call i64 @CodegenCtx.lookup_enum_payload_type(i64 %ctx702, i64 %v.i64704, i64 %v.i64706), !dbg !225
  store i64 %call707, ptr %pt701, align 8, !dbg !225
    #dbg_declare(ptr %pt701, !74, !DIExpression(), !246)
  %ctx708 = load i64, ptr %ctx, align 8, !dbg !225
  %payload_name709 = load ptr, ptr %payload_name, align 8, !dbg !225
  %v.i64710 = ptrtoint ptr %payload_name709 to i64, !dbg !225
  %pt711 = load i64, ptr %pt701, align 8, !dbg !225
  %call712 = call i64 @CodegenCtx.define_sym_typed(i64 %ctx708, i64 %v.i64710, i64 %call699, i64 0, i64 %pt711), !dbg !225
  br label %merge669, !dbg !225

merge669:                                         ; preds = %else668, %then667
  %ifval713 = phi i64 [ %call694, %then667 ], [ %call712, %else668 ], !dbg !225
  br label %merge664, !dbg !225

then726:                                          ; preds = %merge664
  %ne729 = icmp ne i64 %call716, 0, !dbg !230
  %ne.i64730 = zext i1 %ne729 to i64, !dbg !230
  %cond731 = trunc i64 %ne.i64730 to i1, !dbg !230
  br i1 %cond731, label %then732, label %else733, !dbg !230

else727:                                          ; preds = %merge664
  br label %merge728, !dbg !230

merge728:                                         ; preds = %else727, %merge734
  %ifval738 = phi i64 [ %call737, %merge734 ], [ 0, %else727 ], !dbg !230
  %is_wildcard739 = load i64, ptr %is_wildcard, align 8, !dbg !230
  %cond740 = trunc i64 %is_wildcard739 to i1, !dbg !230
  br i1 %cond740, label %then741, label %else742, !dbg !230

then732:                                          ; preds = %then726
  %call735 = call i64 @LLVMBuildStore(i64 %fget8, i64 %call716, i64 %call16), !dbg !230
  br label %merge734, !dbg !230

else733:                                          ; preds = %then726
  br label %merge734, !dbg !230

merge734:                                         ; preds = %else733, %then732
  %ifval736 = phi i64 [ %call735, %then732 ], [ 0, %else733 ], !dbg !230
  %call737 = call i64 @LLVMBuildBr(i64 %fget8, i64 %call251), !dbg !230
  br label %merge728, !dbg !230

then741:                                          ; preds = %merge728
  store i64 1, ptr %done, align 8, !dbg !146
  br label %merge743, !dbg !146

else742:                                          ; preds = %merge728
  %next_check744 = load i64, ptr %next_check, align 8, !dbg !146
  %ne745 = icmp ne i64 %next_check744, 0, !dbg !146
  %ne.i64746 = zext i1 %ne745 to i64, !dbg !146
  %cond747 = trunc i64 %ne.i64746 to i1, !dbg !146
  br i1 %cond747, label %then748, label %else749, !dbg !146

merge743:                                         ; preds = %merge750, %then741
  %ifval753 = phi i64 [ 1, %then741 ], [ %ifval752, %merge750 ], !dbg !146
  br label %merge262, !dbg !146

then748:                                          ; preds = %else742
  %next_check751 = load i64, ptr %next_check, align 8, !dbg !146
  call void @LLVMPositionBuilderAtEnd(i64 %fget8, i64 %next_check751), !dbg !146
  br label %merge750, !dbg !146

else749:                                          ; preds = %else742
  br label %merge750, !dbg !146

merge750:                                         ; preds = %else749, %then748
  %ifval752 = phi i64 [ 0, %then748 ], [ 0, %else749 ], !dbg !146
  br label %merge743, !dbg !146
}

declare i64 @codegen_expr(i64, i64)

declare i64 @MatchExpr.__field_get_subject(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @MatchExpr.__field_get_arms(i64)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @str_eq(ptr, ptr)

declare i64 @List.__index(i64, i64)

declare i64 @MatchArm.__field_get_pattern(i64)

declare i64 @Expr.Call()

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @Expr.Ident()

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

declare i64 @CodegenCtx.enum_type_has_payload(i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @vela_make_named_struct_typed(i64, i64, i64, i64)

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

declare i64 @CodegenCtx.register_enum_llvm_type(i64, i64, i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @MatchArm.__field_get_body(i64)

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @CodegenCtx.push_scope(i64)

declare i64 @CodegenCtx.lookup_enum_payload_type(i64, i64, i64)

declare i64 @CodegenCtx.define_sym_typed(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.pop_scope(i64)

define i64 @parse_int_value(ptr %0) !dbg !247 {
entry:
  %s = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %s, align 8, !dbg !147
  %s1 = load ptr, ptr %s, align 8, !dbg !258
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !258
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !258
  %call = call i64 @strlen(ptr %a.ptr), !dbg !258
  %len = alloca i64, align 8, !dbg !258
  store i64 %call, ptr %len, align 8, !dbg !258
    #dbg_declare(ptr %len, !249, !DIExpression(), !259)
  %eq = icmp eq i64 %call, 0, !dbg !258
  %eq.i64 = zext i1 %eq to i64, !dbg !258
  %cond = trunc i64 %eq.i64 to i1, !dbg !258
  br i1 %cond, label %then, label %else, !dbg !258

then:                                             ; preds = %entry
  ret i64 0, !dbg !260

else:                                             ; preds = %entry
  br label %merge, !dbg !260

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !261
  store i64 0, ptr %i, align 8, !dbg !261
    #dbg_declare(ptr %i, !250, !DIExpression(), !262)
  %ge = icmp sge i64 %call, 2, !dbg !261
  %ge.i64 = zext i1 %ge to i64, !dbg !261
  %and.l = trunc i64 %ge.i64 to i1, !dbg !261
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !261

and.rhs:                                          ; preds = %merge
  %s2 = load ptr, ptr %s, align 8, !dbg !261
  %v.i643 = ptrtoint ptr %s2 to i64, !dbg !261
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !261
  %call5 = call i64 @byte_at(ptr %a.ptr4, i64 0), !dbg !261
  %eq6 = icmp eq i64 %call5, 48, !dbg !261
  %eq.i647 = zext i1 %eq6 to i64, !dbg !261
  %and.r = trunc i64 %eq.i647 to i1, !dbg !261
  br label %and.merge, !dbg !261

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %eq.i647, %and.rhs ], !dbg !261
  %cond8 = trunc i64 %and to i1, !dbg !261
  br i1 %cond8, label %then9, label %else10, !dbg !261

then9:                                            ; preds = %and.merge
  %s12 = load ptr, ptr %s, align 8, !dbg !263
  %v.i6413 = ptrtoint ptr %s12 to i64, !dbg !263
  %a.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !263
  %call15 = call i64 @byte_at(ptr %a.ptr14, i64 1), !dbg !263
  %prefix = alloca i64, align 8, !dbg !263
  store i64 %call15, ptr %prefix, align 8, !dbg !263
    #dbg_declare(ptr %prefix, !251, !DIExpression(), !264)
  %eq16 = icmp eq i64 %call15, 120, !dbg !263
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !263
  %or.l = trunc i64 %eq.i6417 to i1, !dbg !263
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !263

else10:                                           ; preds = %and.merge
  br label %merge11, !dbg !265

merge11:                                          ; preds = %else10, %merge100
  %ifval144 = phi i64 [ 0, %merge100 ], [ 0, %else10 ], !dbg !265
  %result145 = alloca i64, align 8, !dbg !266
  store i64 0, ptr %result145, align 8, !dbg !266
    #dbg_declare(ptr %result145, !256, !DIExpression(), !267)
  br label %while.cond146, !dbg !268

or.rhs:                                           ; preds = %then9
  %eq18 = icmp eq i64 %call15, 88, !dbg !263
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !263
  br label %or.merge, !dbg !263

or.merge:                                         ; preds = %or.rhs, %then9
  %or = phi i64 [ 1, %then9 ], [ %eq.i6419, %or.rhs ], !dbg !263
  %cond20 = trunc i64 %or to i1, !dbg !263
  br i1 %cond20, label %then21, label %else22, !dbg !263

then21:                                           ; preds = %or.merge
  store i64 2, ptr %i, align 8, !dbg !269
  %result = alloca i64, align 8, !dbg !270
  store i64 0, ptr %result, align 8, !dbg !270
    #dbg_declare(ptr %result, !252, !DIExpression(), !271)
  br label %while.cond, !dbg !272

else22:                                           ; preds = %or.merge
  br label %merge23, !dbg !273

merge23:                                          ; preds = %else22
  %eq89 = icmp eq i64 %call15, 98, !dbg !273
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !273
  %or.l91 = trunc i64 %eq.i6490 to i1, !dbg !273
  br i1 %or.l91, label %or.merge93, label %or.rhs92, !dbg !273

while.cond:                                       ; preds = %merge34, %then21
  %i24 = load i64, ptr %i, align 8, !dbg !272
  %lt = icmp slt i64 %i24, %call, !dbg !272
  %lt.i64 = zext i1 %lt to i64, !dbg !272
  %cond25 = trunc i64 %lt.i64 to i1, !dbg !272
  br i1 %cond25, label %while.body, label %while.end, !dbg !272

while.body:                                       ; preds = %while.cond
  %s26 = load ptr, ptr %s, align 8, !dbg !274
  %v.i6427 = ptrtoint ptr %s26 to i64, !dbg !274
  %i28 = load i64, ptr %i, align 8, !dbg !274
  %a.ptr29 = inttoptr i64 %v.i6427 to ptr, !dbg !274
  %call30 = call i64 @byte_at(ptr %a.ptr29, i64 %i28), !dbg !274
  %c = alloca i64, align 8, !dbg !274
  store i64 %call30, ptr %c, align 8, !dbg !274
    #dbg_declare(ptr %c, !253, !DIExpression(), !275)
  %ne = icmp ne i64 %call30, 95, !dbg !274
  %ne.i64 = zext i1 %ne to i64, !dbg !274
  %cond31 = trunc i64 %ne.i64 to i1, !dbg !274
  br i1 %cond31, label %then32, label %else33, !dbg !274

while.end:                                        ; preds = %while.cond
  %result88 = load i64, ptr %result, align 8, !dbg !273
  ret i64 %result88, !dbg !273

then32:                                           ; preds = %while.body
  %ge35 = icmp sge i64 %call30, 48, !dbg !274
  %ge.i6436 = zext i1 %ge35 to i64, !dbg !274
  %and.l37 = trunc i64 %ge.i6436 to i1, !dbg !274
  br i1 %and.l37, label %and.rhs38, label %and.merge39, !dbg !274

else33:                                           ; preds = %while.body
  br label %merge34, !dbg !276

merge34:                                          ; preds = %else33, %merge45
  %ifval85 = phi i64 [ %ifval84, %merge45 ], [ 0, %else33 ], !dbg !276
  %i86 = load i64, ptr %i, align 8, !dbg !277
  %add87 = add i64 %i86, 1, !dbg !277
  store i64 %add87, ptr %i, align 8, !dbg !277
  br label %while.cond, !dbg !277

and.rhs38:                                        ; preds = %then32
  %le = icmp sle i64 %call30, 57, !dbg !274
  %le.i64 = zext i1 %le to i64, !dbg !274
  %and.r40 = trunc i64 %le.i64 to i1, !dbg !274
  br label %and.merge39, !dbg !274

and.merge39:                                      ; preds = %and.rhs38, %then32
  %and41 = phi i64 [ 0, %then32 ], [ %le.i64, %and.rhs38 ], !dbg !274
  %cond42 = trunc i64 %and41 to i1, !dbg !274
  br i1 %cond42, label %then43, label %else44, !dbg !274

then43:                                           ; preds = %and.merge39
  %result46 = load i64, ptr %result, align 8, !dbg !278
  %mul = mul i64 %result46, 16, !dbg !278
  %sub = sub i64 %call30, 48, !dbg !278
  %add = add i64 %mul, %sub, !dbg !278
  store i64 %add, ptr %result, align 8, !dbg !278
  br label %merge45, !dbg !278

else44:                                           ; preds = %and.merge39
  %ge47 = icmp sge i64 %call30, 97, !dbg !278
  %ge.i6448 = zext i1 %ge47 to i64, !dbg !278
  %and.l49 = trunc i64 %ge.i6448 to i1, !dbg !278
  br i1 %and.l49, label %and.rhs50, label %and.merge51, !dbg !278

merge45:                                          ; preds = %merge59, %then43
  %ifval84 = phi i64 [ %add, %then43 ], [ %ifval83, %merge59 ], !dbg !276
  br label %merge34, !dbg !276

and.rhs50:                                        ; preds = %else44
  %le52 = icmp sle i64 %call30, 102, !dbg !278
  %le.i6453 = zext i1 %le52 to i64, !dbg !278
  %and.r54 = trunc i64 %le.i6453 to i1, !dbg !278
  br label %and.merge51, !dbg !278

and.merge51:                                      ; preds = %and.rhs50, %else44
  %and55 = phi i64 [ 0, %else44 ], [ %le.i6453, %and.rhs50 ], !dbg !278
  %cond56 = trunc i64 %and55 to i1, !dbg !278
  br i1 %cond56, label %then57, label %else58, !dbg !278

then57:                                           ; preds = %and.merge51
  %result60 = load i64, ptr %result, align 8, !dbg !279
  %mul61 = mul i64 %result60, 16, !dbg !279
  %sub62 = sub i64 %call30, 97, !dbg !279
  %add63 = add i64 %sub62, 10, !dbg !279
  %add64 = add i64 %mul61, %add63, !dbg !279
  store i64 %add64, ptr %result, align 8, !dbg !279
  br label %merge59, !dbg !279

else58:                                           ; preds = %and.merge51
  %ge65 = icmp sge i64 %call30, 65, !dbg !279
  %ge.i6466 = zext i1 %ge65 to i64, !dbg !279
  %and.l67 = trunc i64 %ge.i6466 to i1, !dbg !279
  br i1 %and.l67, label %and.rhs68, label %and.merge69, !dbg !279

merge59:                                          ; preds = %merge77, %then57
  %ifval83 = phi i64 [ %add64, %then57 ], [ %ifval, %merge77 ], !dbg !276
  br label %merge45, !dbg !276

and.rhs68:                                        ; preds = %else58
  %le70 = icmp sle i64 %call30, 70, !dbg !279
  %le.i6471 = zext i1 %le70 to i64, !dbg !279
  %and.r72 = trunc i64 %le.i6471 to i1, !dbg !279
  br label %and.merge69, !dbg !279

and.merge69:                                      ; preds = %and.rhs68, %else58
  %and73 = phi i64 [ 0, %else58 ], [ %le.i6471, %and.rhs68 ], !dbg !279
  %cond74 = trunc i64 %and73 to i1, !dbg !279
  br i1 %cond74, label %then75, label %else76, !dbg !279

then75:                                           ; preds = %and.merge69
  %result78 = load i64, ptr %result, align 8, !dbg !276
  %mul79 = mul i64 %result78, 16, !dbg !276
  %sub80 = sub i64 %call30, 65, !dbg !276
  %add81 = add i64 %sub80, 10, !dbg !276
  %add82 = add i64 %mul79, %add81, !dbg !276
  store i64 %add82, ptr %result, align 8, !dbg !276
  br label %merge77, !dbg !276

else76:                                           ; preds = %and.merge69
  br label %merge77, !dbg !276

merge77:                                          ; preds = %else76, %then75
  %ifval = phi i64 [ %add82, %then75 ], [ 0, %else76 ], !dbg !276
  br label %merge59, !dbg !276

or.rhs92:                                         ; preds = %merge23
  %eq94 = icmp eq i64 %call15, 66, !dbg !273
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !273
  br label %or.merge93, !dbg !273

or.merge93:                                       ; preds = %or.rhs92, %merge23
  %or96 = phi i64 [ 1, %merge23 ], [ %eq.i6495, %or.rhs92 ], !dbg !273
  %cond97 = trunc i64 %or96 to i1, !dbg !273
  br i1 %cond97, label %then98, label %else99, !dbg !273

then98:                                           ; preds = %or.merge93
  store i64 2, ptr %i, align 8, !dbg !280
  %result101 = alloca i64, align 8, !dbg !281
  store i64 0, ptr %result101, align 8, !dbg !281
    #dbg_declare(ptr %result101, !254, !DIExpression(), !282)
  br label %while.cond102, !dbg !283

else99:                                           ; preds = %or.merge93
  br label %merge100, !dbg !265

merge100:                                         ; preds = %else99
  br label %merge11, !dbg !265

while.cond102:                                    ; preds = %merge120, %then98
  %i105 = load i64, ptr %i, align 8, !dbg !283
  %lt106 = icmp slt i64 %i105, %call, !dbg !283
  %lt.i64107 = zext i1 %lt106 to i64, !dbg !283
  %cond108 = trunc i64 %lt.i64107 to i1, !dbg !283
  br i1 %cond108, label %while.body103, label %while.end104, !dbg !283

while.body103:                                    ; preds = %while.cond102
  %s109 = load ptr, ptr %s, align 8, !dbg !284
  %v.i64110 = ptrtoint ptr %s109 to i64, !dbg !284
  %i111 = load i64, ptr %i, align 8, !dbg !284
  %a.ptr112 = inttoptr i64 %v.i64110 to ptr, !dbg !284
  %call113 = call i64 @byte_at(ptr %a.ptr112, i64 %i111), !dbg !284
  %c114 = alloca i64, align 8, !dbg !284
  store i64 %call113, ptr %c114, align 8, !dbg !284
    #dbg_declare(ptr %c114, !255, !DIExpression(), !285)
  %ne115 = icmp ne i64 %call113, 95, !dbg !284
  %ne.i64116 = zext i1 %ne115 to i64, !dbg !284
  %cond117 = trunc i64 %ne.i64116 to i1, !dbg !284
  br i1 %cond117, label %then118, label %else119, !dbg !284

while.end104:                                     ; preds = %while.cond102
  %result143 = load i64, ptr %result101, align 8, !dbg !265
  ret i64 %result143, !dbg !265

then118:                                          ; preds = %while.body103
  %eq121 = icmp eq i64 %call113, 48, !dbg !284
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !284
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !284
  br i1 %cond123, label %then124, label %else125, !dbg !284

else119:                                          ; preds = %while.body103
  br label %merge120, !dbg !286

merge120:                                         ; preds = %else119, %merge126
  %ifval140 = phi i64 [ %ifval139, %merge126 ], [ 0, %else119 ], !dbg !286
  %i141 = load i64, ptr %i, align 8, !dbg !287
  %add142 = add i64 %i141, 1, !dbg !287
  store i64 %add142, ptr %i, align 8, !dbg !287
  br label %while.cond102, !dbg !287

then124:                                          ; preds = %then118
  %result127 = load i64, ptr %result101, align 8, !dbg !288
  %mul128 = mul i64 %result127, 2, !dbg !288
  store i64 %mul128, ptr %result101, align 8, !dbg !288
  br label %merge126, !dbg !288

else125:                                          ; preds = %then118
  %eq129 = icmp eq i64 %call113, 49, !dbg !288
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !288
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !288
  br i1 %cond131, label %then132, label %else133, !dbg !288

merge126:                                         ; preds = %merge134, %then124
  %ifval139 = phi i64 [ %mul128, %then124 ], [ %ifval138, %merge134 ], !dbg !286
  br label %merge120, !dbg !286

then132:                                          ; preds = %else125
  %result135 = load i64, ptr %result101, align 8, !dbg !286
  %mul136 = mul i64 %result135, 2, !dbg !286
  %add137 = add i64 %mul136, 1, !dbg !286
  store i64 %add137, ptr %result101, align 8, !dbg !286
  br label %merge134, !dbg !286

else133:                                          ; preds = %else125
  br label %merge134, !dbg !286

merge134:                                         ; preds = %else133, %then132
  %ifval138 = phi i64 [ %add137, %then132 ], [ 0, %else133 ], !dbg !286
  br label %merge126, !dbg !286

while.cond146:                                    ; preds = %merge164, %merge11
  %i149 = load i64, ptr %i, align 8, !dbg !268
  %lt150 = icmp slt i64 %i149, %call, !dbg !268
  %lt.i64151 = zext i1 %lt150 to i64, !dbg !268
  %cond152 = trunc i64 %lt.i64151 to i1, !dbg !268
  br i1 %cond152, label %while.body147, label %while.end148, !dbg !268

while.body147:                                    ; preds = %while.cond146
  %s153 = load ptr, ptr %s, align 8, !dbg !289
  %v.i64154 = ptrtoint ptr %s153 to i64, !dbg !289
  %i155 = load i64, ptr %i, align 8, !dbg !289
  %a.ptr156 = inttoptr i64 %v.i64154 to ptr, !dbg !289
  %call157 = call i64 @byte_at(ptr %a.ptr156, i64 %i155), !dbg !289
  %c158 = alloca i64, align 8, !dbg !289
  store i64 %call157, ptr %c158, align 8, !dbg !289
    #dbg_declare(ptr %c158, !257, !DIExpression(), !290)
  %ne159 = icmp ne i64 %call157, 95, !dbg !289
  %ne.i64160 = zext i1 %ne159 to i64, !dbg !289
  %cond161 = trunc i64 %ne.i64160 to i1, !dbg !289
  br i1 %cond161, label %then162, label %else163, !dbg !289

while.end148:                                     ; preds = %while.cond146
  %result186 = load i64, ptr %result145, align 8, !dbg !291
  ret i64 %result186, !dbg !291

then162:                                          ; preds = %while.body147
  %ge165 = icmp sge i64 %call157, 48, !dbg !289
  %ge.i64166 = zext i1 %ge165 to i64, !dbg !289
  %and.l167 = trunc i64 %ge.i64166 to i1, !dbg !289
  br i1 %and.l167, label %and.rhs168, label %and.merge169, !dbg !289

else163:                                          ; preds = %while.body147
  br label %merge164, !dbg !292

merge164:                                         ; preds = %else163, %merge177
  %ifval183 = phi i64 [ %ifval182, %merge177 ], [ 0, %else163 ], !dbg !292
  %i184 = load i64, ptr %i, align 8, !dbg !293
  %add185 = add i64 %i184, 1, !dbg !293
  store i64 %add185, ptr %i, align 8, !dbg !293
  br label %while.cond146, !dbg !293

and.rhs168:                                       ; preds = %then162
  %le170 = icmp sle i64 %call157, 57, !dbg !289
  %le.i64171 = zext i1 %le170 to i64, !dbg !289
  %and.r172 = trunc i64 %le.i64171 to i1, !dbg !289
  br label %and.merge169, !dbg !289

and.merge169:                                     ; preds = %and.rhs168, %then162
  %and173 = phi i64 [ 0, %then162 ], [ %le.i64171, %and.rhs168 ], !dbg !289
  %cond174 = trunc i64 %and173 to i1, !dbg !289
  br i1 %cond174, label %then175, label %else176, !dbg !289

then175:                                          ; preds = %and.merge169
  %result178 = load i64, ptr %result145, align 8, !dbg !292
  %mul179 = mul i64 %result178, 10, !dbg !292
  %sub180 = sub i64 %call157, 48, !dbg !292
  %add181 = add i64 %mul179, %sub180, !dbg !292
  store i64 %add181, ptr %result145, align 8, !dbg !292
  br label %merge177, !dbg !292

else176:                                          ; preds = %and.merge169
  br label %merge177, !dbg !292

merge177:                                         ; preds = %else176, %then175
  %ifval182 = phi i64 [ %add181, %then175 ], [ 0, %else176 ], !dbg !292
  br label %merge164, !dbg !292
}

define i64 @codegen_propagate(ptr %0, ptr %1) !dbg !294 {
entry:
  %ctx = alloca ptr, align 8, !dbg !291
  store ptr %0, ptr %ctx, align 8, !dbg !291
  %e = alloca ptr, align 8, !dbg !291
  store ptr %1, ptr %e, align 8, !dbg !291
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !328
  %e2 = load i64, ptr %e, align 8, !dbg !328
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !328
  %fget = call i64 @PropagateExpr.__field_get_x(ptr %xm.ptr), !dbg !328
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !328
  %val = alloca i64, align 8, !dbg !328
  store i64 %call, ptr %val, align 8, !dbg !328
    #dbg_declare(ptr %val, !296, !DIExpression(), !329)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !330
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !330
  %fget5 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr4), !dbg !330
  %b = alloca i64, align 8, !dbg !330
  store i64 %fget5, ptr %b, align 8, !dbg !330
    #dbg_declare(ptr %b, !297, !DIExpression(), !331)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !332
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !332
  %fget8 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr7), !dbg !332
  %fn_val = alloca i64, align 8, !dbg !332
  store i64 %fget8, ptr %fn_val, align 8, !dbg !332
    #dbg_declare(ptr %fn_val, !298, !DIExpression(), !333)
  %call9 = call i64 @abi_is_typed(), !dbg !332
  %ne = icmp ne i64 %call9, 0, !dbg !332
  %ne.i64 = zext i1 %ne to i64, !dbg !332
  %cond = trunc i64 %ne.i64 to i1, !dbg !332
  br i1 %cond, label %then, label %else, !dbg !332

then:                                             ; preds = %entry
  %enum_ty = alloca i64, align 8, !dbg !334
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !334
  %call11 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !334
  store i64 %call11, ptr %enum_ty, align 8, !dbg !334
    #dbg_declare(ptr %enum_ty, !299, !DIExpression(), !335)
  %enum_ty12 = load i64, ptr %enum_ty, align 8, !dbg !334
  %eq = icmp eq i64 %enum_ty12, 0, !dbg !334
  %eq.i64 = zext i1 %eq to i64, !dbg !334
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !334
  br i1 %cond13, label %then14, label %else15, !dbg !334

else:                                             ; preds = %entry
  br label %merge, !dbg !336

merge:                                            ; preds = %else, %merge25
  %ifval107 = phi i64 [ 0, %merge25 ], [ 0, %else ], !dbg !336
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !337
  %fget110 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr109), !dbg !337
  %call111 = call i64 @LLVMConstInt(i64 %fget110, i64 255, i64 0), !dbg !337
  %mask = alloca i64, align 8, !dbg !337
  store i64 %call111, ptr %mask, align 8, !dbg !337
    #dbg_declare(ptr %mask, !320, !DIExpression(), !338)
  %call112 = call i64 @LLVMBuildAnd(i64 %fget5, i64 %call, i64 %call111, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !339
  %tag = alloca i64, align 8, !dbg !339
  store i64 %call112, ptr %tag, align 8, !dbg !339
    #dbg_declare(ptr %tag, !321, !DIExpression(), !340)
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !341
  %xm.ptr114 = inttoptr i64 %ctx113 to ptr, !dbg !341
  %fget115 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr114), !dbg !341
  %call116 = call i64 @LLVMConstInt(i64 %fget115, i64 0, i64 0), !dbg !341
  %zero117 = alloca i64, align 8, !dbg !341
  store i64 %call116, ptr %zero117, align 8, !dbg !341
    #dbg_declare(ptr %zero117, !322, !DIExpression(), !342)
  %call118 = call i64 @LLVMBuildICmp(i64 %fget5, i64 32, i64 %call112, i64 %call116, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !343
  %cmp119 = alloca i64, align 8, !dbg !343
  store i64 %call118, ptr %cmp119, align 8, !dbg !343
    #dbg_declare(ptr %cmp119, !323, !DIExpression(), !344)
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !345
  %fget122 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr121), !dbg !345
  %call123 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget122, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !345
  %ok_bb124 = alloca i64, align 8, !dbg !345
  store i64 %call123, ptr %ok_bb124, align 8, !dbg !345
    #dbg_declare(ptr %ok_bb124, !324, !DIExpression(), !346)
  %ctx125 = load i64, ptr %ctx, align 8, !dbg !347
  %xm.ptr126 = inttoptr i64 %ctx125 to ptr, !dbg !347
  %fget127 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr126), !dbg !347
  %call128 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget127, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %err_bb129 = alloca i64, align 8, !dbg !347
  store i64 %call128, ptr %err_bb129, align 8, !dbg !347
    #dbg_declare(ptr %err_bb129, !325, !DIExpression(), !348)
  %call130 = call i64 @LLVMBuildCondBr(i64 %fget5, i64 %call118, i64 %call123, i64 %call128), !dbg !347
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call128), !dbg !347
  %call131 = call i64 @LLVMBuildRet(i64 %fget5, i64 %call), !dbg !347
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call123), !dbg !347
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !349
  %xm.ptr133 = inttoptr i64 %ctx132 to ptr, !dbg !349
  %fget134 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr133), !dbg !349
  %call135 = call i64 @LLVMConstInt(i64 %fget134, i64 8, i64 0), !dbg !349
  %eight = alloca i64, align 8, !dbg !349
  store i64 %call135, ptr %eight, align 8, !dbg !349
    #dbg_declare(ptr %eight, !326, !DIExpression(), !350)
  %call136 = call i64 @LLVMBuildAShr(i64 %fget5, i64 %call, i64 %call135, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %payload = alloca i64, align 8, !dbg !351
  store i64 %call136, ptr %payload, align 8, !dbg !351
    #dbg_declare(ptr %payload, !327, !DIExpression(), !352)
  ret i64 %call136, !dbg !353

then14:                                           ; preds = %then
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !354
  %call18 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !354
  store i64 %call18, ptr %enum_ty, align 8, !dbg !354
  br label %merge16, !dbg !354

else15:                                           ; preds = %then
  br label %merge16, !dbg !354

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call18, %then14 ], [ 0, %else15 ], !dbg !354
  %enum_ty19 = load i64, ptr %enum_ty, align 8, !dbg !354
  %ne20 = icmp ne i64 %enum_ty19, 0, !dbg !354
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !354
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !354
  br i1 %cond22, label %then23, label %else24, !dbg !354

then23:                                           ; preds = %merge16
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !355
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !355
  %fget28 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr27), !dbg !355
  %call29 = call i64 @LLVMConstInt(i64 %fget28, i64 0, i64 0), !dbg !355
  %null_zero = alloca i64, align 8, !dbg !355
  store i64 %call29, ptr %null_zero, align 8, !dbg !355
    #dbg_declare(ptr %null_zero, !300, !DIExpression(), !356)
  %call30 = call i64 @LLVMBuildICmp(i64 %fget5, i64 32, i64 %call, i64 %call29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !357
  %is_null = alloca i64, align 8, !dbg !357
  store i64 %call30, ptr %is_null, align 8, !dbg !357
    #dbg_declare(ptr %is_null, !301, !DIExpression(), !358)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !359
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !359
  %fget33 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr32), !dbg !359
  %call34 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget33, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !359
  %gep_bb = alloca i64, align 8, !dbg !359
  store i64 %call34, ptr %gep_bb, align 8, !dbg !359
    #dbg_declare(ptr %gep_bb, !302, !DIExpression(), !360)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !361
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !361
  %fget37 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr36), !dbg !361
  %call38 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget37, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %null_bb = alloca i64, align 8, !dbg !361
  store i64 %call38, ptr %null_bb, align 8, !dbg !361
    #dbg_declare(ptr %null_bb, !303, !DIExpression(), !362)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !363
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !363
  %fget41 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr40), !dbg !363
  %call42 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget41, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %tag_done_bb = alloca i64, align 8, !dbg !363
  store i64 %call42, ptr %tag_done_bb, align 8, !dbg !363
    #dbg_declare(ptr %tag_done_bb, !304, !DIExpression(), !364)
  %call43 = call i64 @LLVMBuildCondBr(i64 %fget5, i64 %call30, i64 %call38, i64 %call34), !dbg !363
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call34), !dbg !363
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !365
  %fget46 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr45), !dbg !365
  %call47 = call i64 @LLVMBuildIntToPtr(i64 %fget5, i64 %call, i64 %fget46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !365
  %val_ptr = alloca i64, align 8, !dbg !365
  store i64 %call47, ptr %val_ptr, align 8, !dbg !365
    #dbg_declare(ptr %val_ptr, !305, !DIExpression(), !366)
  %enum_ty48 = load i64, ptr %enum_ty, align 8, !dbg !367
  %call49 = call i64 @vela_build_struct_gep(i64 %fget5, i64 %enum_ty48, i64 %call47, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !367
  %tag_gep = alloca i64, align 8, !dbg !367
  store i64 %call49, ptr %tag_gep, align 8, !dbg !367
    #dbg_declare(ptr %tag_gep, !306, !DIExpression(), !368)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !369
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !369
  %fget52 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr51), !dbg !369
  %call53 = call i64 @LLVMBuildLoad2(i64 %fget5, i64 %fget52, i64 %call49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !369
  %tag_i8 = alloca i64, align 8, !dbg !369
  store i64 %call53, ptr %tag_i8, align 8, !dbg !369
    #dbg_declare(ptr %tag_i8, !307, !DIExpression(), !370)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !371
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !371
  %fget56 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr55), !dbg !371
  %call57 = call i64 @LLVMBuildZExt(i64 %fget5, i64 %call53, i64 %fget56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !371
  %tag_from_gep = alloca i64, align 8, !dbg !371
  store i64 %call57, ptr %tag_from_gep, align 8, !dbg !371
    #dbg_declare(ptr %tag_from_gep, !308, !DIExpression(), !372)
  %call58 = call i64 @LLVMBuildBr(i64 %fget5, i64 %call42), !dbg !371
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call38), !dbg !371
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !373
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !373
  %fget61 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr60), !dbg !373
  %call62 = call i64 @LLVMConstInt(i64 %fget61, i64 255, i64 0), !dbg !373
  %prop_mask = alloca i64, align 8, !dbg !373
  store i64 %call62, ptr %prop_mask, align 8, !dbg !373
    #dbg_declare(ptr %prop_mask, !309, !DIExpression(), !374)
  %call63 = call i64 @LLVMBuildAnd(i64 %fget5, i64 %call, i64 %call62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !375
  %tag_from_mask = alloca i64, align 8, !dbg !375
  store i64 %call63, ptr %tag_from_mask, align 8, !dbg !375
    #dbg_declare(ptr %tag_from_mask, !310, !DIExpression(), !376)
  %call64 = call i64 @LLVMBuildBr(i64 %fget5, i64 %call42), !dbg !375
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call42), !dbg !375
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !377
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !377
  %fget67 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr66), !dbg !377
  %call68 = call i64 @LLVMBuildPhi(i64 %fget5, i64 %fget67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !377
  %ptag = alloca i64, align 8, !dbg !377
  store i64 %call68, ptr %ptag, align 8, !dbg !377
    #dbg_declare(ptr %ptag, !311, !DIExpression(), !378)
  call void @vela_phi_add_incoming2(i64 %call68, i64 %call57, i64 %call34, i64 %call63, i64 %call38), !dbg !377
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !379
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !379
  %fget71 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr70), !dbg !379
  %call72 = call i64 @LLVMBuildIntToPtr(i64 %fget5, i64 %call, i64 %fget71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !379
  %val_ptr2 = alloca i64, align 8, !dbg !379
  store i64 %call72, ptr %val_ptr2, align 8, !dbg !379
    #dbg_declare(ptr %val_ptr2, !312, !DIExpression(), !380)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !381
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !381
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr74), !dbg !381
  %call76 = call i64 @LLVMConstInt(i64 %fget75, i64 0, i64 0), !dbg !381
  %zero = alloca i64, align 8, !dbg !381
  store i64 %call76, ptr %zero, align 8, !dbg !381
    #dbg_declare(ptr %zero, !313, !DIExpression(), !382)
  %call77 = call i64 @LLVMBuildICmp(i64 %fget5, i64 32, i64 %call68, i64 %call76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !383
  %cmp = alloca i64, align 8, !dbg !383
  store i64 %call77, ptr %cmp, align 8, !dbg !383
    #dbg_declare(ptr %cmp, !314, !DIExpression(), !384)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !385
  %xm.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !385
  %fget80 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr79), !dbg !385
  %call81 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget80, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !385
  %ok_bb = alloca i64, align 8, !dbg !385
  store i64 %call81, ptr %ok_bb, align 8, !dbg !385
    #dbg_declare(ptr %ok_bb, !315, !DIExpression(), !386)
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !387
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !387
  %fget84 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr83), !dbg !387
  %call85 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget84, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !387
  %err_bb = alloca i64, align 8, !dbg !387
  store i64 %call85, ptr %err_bb, align 8, !dbg !387
    #dbg_declare(ptr %err_bb, !316, !DIExpression(), !388)
  %call86 = call i64 @LLVMBuildCondBr(i64 %fget5, i64 %call77, i64 %call81, i64 %call85), !dbg !387
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call85), !dbg !387
  %call87 = call i64 @LLVMGlobalGetValueType(i64 %fget8), !dbg !389
  %fn_llvm_ty = alloca i64, align 8, !dbg !389
  store i64 %call87, ptr %fn_llvm_ty, align 8, !dbg !389
    #dbg_declare(ptr %fn_llvm_ty, !317, !DIExpression(), !390)
  %call88 = call i64 @LLVMGetReturnType(i64 %call87), !dbg !391
  %fn_ret_ty = alloca i64, align 8, !dbg !391
  store i64 %call88, ptr %fn_ret_ty, align 8, !dbg !391
    #dbg_declare(ptr %fn_ret_ty, !318, !DIExpression(), !392)
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !391
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !391
  %fget91 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr90), !dbg !391
  %eq92 = icmp eq i64 %call88, %fget91, !dbg !391
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !391
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !391
  br i1 %cond94, label %then95, label %else96, !dbg !391

else24:                                           ; preds = %merge16
  br label %merge25, !dbg !336

merge25:                                          ; preds = %else24
  br label %merge, !dbg !336

then95:                                           ; preds = %then23
  %call98 = call i64 @LLVMBuildRet(i64 %fget5, i64 %call72), !dbg !391
  br label %merge97, !dbg !391

else96:                                           ; preds = %then23
  %call99 = call i64 @LLVMBuildRet(i64 %fget5, i64 %call), !dbg !391
  br label %merge97, !dbg !391

merge97:                                          ; preds = %else96, %then95
  %ifval100 = phi i64 [ %call98, %then95 ], [ %call99, %else96 ], !dbg !391
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call81), !dbg !391
  %enum_ty101 = load i64, ptr %enum_ty, align 8, !dbg !393
  %call102 = call i64 @vela_build_struct_gep(i64 %fget5, i64 %enum_ty101, i64 %call72, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !393
  %pay_gep = alloca i64, align 8, !dbg !393
  store i64 %call102, ptr %pay_gep, align 8, !dbg !393
    #dbg_declare(ptr %pay_gep, !319, !DIExpression(), !394)
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !336
  %xm.ptr104 = inttoptr i64 %ctx103 to ptr, !dbg !336
  %fget105 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr104), !dbg !336
  %call106 = call i64 @LLVMBuildLoad2(i64 %fget5, i64 %fget105, i64 %call102, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !336
  ret i64 %call106, !dbg !336
}

declare i64 @PropagateExpr.__field_get_x(i64)

define i64 @codegen_fallback(ptr %0, ptr %1) !dbg !395 {
entry:
  %ctx = alloca ptr, align 8, !dbg !353
  store ptr %0, ptr %ctx, align 8, !dbg !353
  %e = alloca ptr, align 8, !dbg !353
  store ptr %1, ptr %e, align 8, !dbg !353
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !440
  %e2 = load i64, ptr %e, align 8, !dbg !440
  %xm.ptr = inttoptr i64 %e2 to ptr, !dbg !440
  %fget = call i64 @FallbackExpr.__field_get_x(ptr %xm.ptr), !dbg !440
  %call = call i64 @codegen_expr(i64 %ctx1, i64 %fget), !dbg !440
  %val = alloca i64, align 8, !dbg !440
  store i64 %call, ptr %val, align 8, !dbg !440
    #dbg_declare(ptr %val, !397, !DIExpression(), !441)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !442
  %xm.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !442
  %fget5 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr4), !dbg !442
  %b = alloca i64, align 8, !dbg !442
  store i64 %fget5, ptr %b, align 8, !dbg !442
    #dbg_declare(ptr %b, !398, !DIExpression(), !443)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !444
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !444
  %fget8 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr7), !dbg !444
  %fn_val = alloca i64, align 8, !dbg !444
  store i64 %fget8, ptr %fn_val, align 8, !dbg !444
    #dbg_declare(ptr %fn_val, !399, !DIExpression(), !445)
  %call9 = call i64 @abi_is_typed(), !dbg !444
  %ne = icmp ne i64 %call9, 0, !dbg !444
  %ne.i64 = zext i1 %ne to i64, !dbg !444
  %cond = trunc i64 %ne.i64 to i1, !dbg !444
  br i1 %cond, label %then, label %else, !dbg !444

then:                                             ; preds = %entry
  %enum_ty = alloca i64, align 8, !dbg !446
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !446
  %call11 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !446
  store i64 %call11, ptr %enum_ty, align 8, !dbg !446
    #dbg_declare(ptr %enum_ty, !400, !DIExpression(), !447)
  %enum_ty12 = load i64, ptr %enum_ty, align 8, !dbg !446
  %eq = icmp eq i64 %enum_ty12, 0, !dbg !446
  %eq.i64 = zext i1 %eq to i64, !dbg !446
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !446
  br i1 %cond13, label %then14, label %else15, !dbg !446

else:                                             ; preds = %entry
  br label %merge, !dbg !448

merge:                                            ; preds = %else, %merge25
  %ifval122 = phi i64 [ 0, %merge25 ], [ 0, %else ], !dbg !448
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !449
  %xm.ptr124 = inttoptr i64 %ctx123 to ptr, !dbg !449
  %fget125 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr124), !dbg !449
  %call126 = call i64 @LLVMConstInt(i64 %fget125, i64 255, i64 0), !dbg !449
  %mask = alloca i64, align 8, !dbg !449
  store i64 %call126, ptr %mask, align 8, !dbg !449
    #dbg_declare(ptr %mask, !426, !DIExpression(), !450)
  %call127 = call i64 @LLVMBuildAnd(i64 %fget5, i64 %call, i64 %call126, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !451
  %tag = alloca i64, align 8, !dbg !451
  store i64 %call127, ptr %tag, align 8, !dbg !451
    #dbg_declare(ptr %tag, !427, !DIExpression(), !452)
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !453
  %xm.ptr129 = inttoptr i64 %ctx128 to ptr, !dbg !453
  %fget130 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr129), !dbg !453
  %call131 = call i64 @LLVMConstInt(i64 %fget130, i64 0, i64 0), !dbg !453
  %zero132 = alloca i64, align 8, !dbg !453
  store i64 %call131, ptr %zero132, align 8, !dbg !453
    #dbg_declare(ptr %zero132, !428, !DIExpression(), !454)
  %call133 = call i64 @LLVMBuildICmp(i64 %fget5, i64 32, i64 %call127, i64 %call131, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !455
  %cmp134 = alloca i64, align 8, !dbg !455
  store i64 %call133, ptr %cmp134, align 8, !dbg !455
    #dbg_declare(ptr %cmp134, !429, !DIExpression(), !456)
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !457
  %xm.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !457
  %fget137 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr136), !dbg !457
  %call138 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget137, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr)), !dbg !457
  %ok_bb139 = alloca i64, align 8, !dbg !457
  store i64 %call138, ptr %ok_bb139, align 8, !dbg !457
    #dbg_declare(ptr %ok_bb139, !430, !DIExpression(), !458)
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !459
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !459
  %fget142 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr141), !dbg !459
  %call143 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget142, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !459
  %fallback_bb144 = alloca i64, align 8, !dbg !459
  store i64 %call143, ptr %fallback_bb144, align 8, !dbg !459
    #dbg_declare(ptr %fallback_bb144, !431, !DIExpression(), !460)
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !461
  %xm.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !461
  %fget147 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr146), !dbg !461
  %call148 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget147, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !461
  %merge_bb149 = alloca i64, align 8, !dbg !461
  store i64 %call148, ptr %merge_bb149, align 8, !dbg !461
    #dbg_declare(ptr %merge_bb149, !432, !DIExpression(), !462)
  %call150 = call i64 @LLVMBuildCondBr(i64 %fget5, i64 %call133, i64 %call138, i64 %call143), !dbg !461
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call138), !dbg !461
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !463
  %xm.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !463
  %fget153 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr152), !dbg !463
  %call154 = call i64 @LLVMConstInt(i64 %fget153, i64 8, i64 0), !dbg !463
  %eight = alloca i64, align 8, !dbg !463
  store i64 %call154, ptr %eight, align 8, !dbg !463
    #dbg_declare(ptr %eight, !433, !DIExpression(), !464)
  %call155 = call i64 @LLVMBuildAShr(i64 %fget5, i64 %call, i64 %call154, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !465
  %payload156 = alloca i64, align 8, !dbg !465
  store i64 %call155, ptr %payload156, align 8, !dbg !465
    #dbg_declare(ptr %payload156, !434, !DIExpression(), !466)
  %call157 = call i64 @LLVMGetInsertBlock(i64 %fget5), !dbg !467
  %ok_exit158 = alloca i64, align 8, !dbg !467
  store i64 %call157, ptr %ok_exit158, align 8, !dbg !467
    #dbg_declare(ptr %ok_exit158, !435, !DIExpression(), !468)
  %call159 = call i64 @LLVMBuildBr(i64 %fget5, i64 %call148), !dbg !467
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call143), !dbg !467
  %ctx160 = load i64, ptr %ctx, align 8, !dbg !469
  %e161 = load i64, ptr %e, align 8, !dbg !469
  %xm.ptr162 = inttoptr i64 %e161 to ptr, !dbg !469
  %fget163 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr162), !dbg !469
  %call164 = call i64 @codegen_expr(i64 %ctx160, i64 %fget163), !dbg !469
  %default_val165 = alloca i64, align 8, !dbg !469
  store i64 %call164, ptr %default_val165, align 8, !dbg !469
    #dbg_declare(ptr %default_val165, !436, !DIExpression(), !470)
  %call166 = call i64 @LLVMGetInsertBlock(i64 %fget5), !dbg !471
  %fb_exit167 = alloca i64, align 8, !dbg !471
  store i64 %call166, ptr %fb_exit167, align 8, !dbg !471
    #dbg_declare(ptr %fb_exit167, !437, !DIExpression(), !472)
  %call168 = call i64 @LLVMGetBasicBlockTerminator(i64 %call166), !dbg !473
  %ne169 = icmp ne i64 %call168, 0, !dbg !473
  %ne.i64170 = zext i1 %ne169 to i64, !dbg !473
  %fb_has_term171 = alloca i64, align 8, !dbg !473
  store i64 %ne.i64170, ptr %fb_has_term171, align 8, !dbg !473
    #dbg_declare(ptr %fb_has_term171, !438, !DIExpression(), !474)
  %not.cmp172 = icmp eq i64 %ne.i64170, 0, !dbg !473
  %not173 = zext i1 %not.cmp172 to i64, !dbg !473
  %cond174 = trunc i64 %not173 to i1, !dbg !473
  br i1 %cond174, label %then175, label %else176, !dbg !473

then14:                                           ; preds = %then
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !475
  %call18 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !475
  store i64 %call18, ptr %enum_ty, align 8, !dbg !475
  br label %merge16, !dbg !475

else15:                                           ; preds = %then
  br label %merge16, !dbg !475

merge16:                                          ; preds = %else15, %then14
  %ifval = phi i64 [ %call18, %then14 ], [ 0, %else15 ], !dbg !475
  %enum_ty19 = load i64, ptr %enum_ty, align 8, !dbg !475
  %ne20 = icmp ne i64 %enum_ty19, 0, !dbg !475
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !475
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !475
  br i1 %cond22, label %then23, label %else24, !dbg !475

then23:                                           ; preds = %merge16
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !476
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !476
  %fget28 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr27), !dbg !476
  %call29 = call i64 @LLVMConstInt(i64 %fget28, i64 0, i64 0), !dbg !476
  %null_zero = alloca i64, align 8, !dbg !476
  store i64 %call29, ptr %null_zero, align 8, !dbg !476
    #dbg_declare(ptr %null_zero, !401, !DIExpression(), !477)
  %call30 = call i64 @LLVMBuildICmp(i64 %fget5, i64 32, i64 %call, i64 %call29, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !478
  %is_null = alloca i64, align 8, !dbg !478
  store i64 %call30, ptr %is_null, align 8, !dbg !478
    #dbg_declare(ptr %is_null, !402, !DIExpression(), !479)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !480
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !480
  %fget33 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr32), !dbg !480
  %call34 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget33, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !480
  %gep_bb = alloca i64, align 8, !dbg !480
  store i64 %call34, ptr %gep_bb, align 8, !dbg !480
    #dbg_declare(ptr %gep_bb, !403, !DIExpression(), !481)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !482
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !482
  %fget37 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr36), !dbg !482
  %call38 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget37, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr)), !dbg !482
  %null_bb = alloca i64, align 8, !dbg !482
  store i64 %call38, ptr %null_bb, align 8, !dbg !482
    #dbg_declare(ptr %null_bb, !404, !DIExpression(), !483)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !484
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !484
  %fget41 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr40), !dbg !484
  %call42 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget41, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !484
  %tag_done_bb = alloca i64, align 8, !dbg !484
  store i64 %call42, ptr %tag_done_bb, align 8, !dbg !484
    #dbg_declare(ptr %tag_done_bb, !405, !DIExpression(), !485)
  %call43 = call i64 @LLVMBuildCondBr(i64 %fget5, i64 %call30, i64 %call38, i64 %call34), !dbg !484
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call34), !dbg !484
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !486
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !486
  %fget46 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr45), !dbg !486
  %call47 = call i64 @LLVMBuildIntToPtr(i64 %fget5, i64 %call, i64 %fget46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr)), !dbg !486
  %val_ptr = alloca i64, align 8, !dbg !486
  store i64 %call47, ptr %val_ptr, align 8, !dbg !486
    #dbg_declare(ptr %val_ptr, !406, !DIExpression(), !487)
  %enum_ty48 = load i64, ptr %enum_ty, align 8, !dbg !488
  %call49 = call i64 @vela_build_struct_gep(i64 %fget5, i64 %enum_ty48, i64 %call47, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !488
  %tag_gep = alloca i64, align 8, !dbg !488
  store i64 %call49, ptr %tag_gep, align 8, !dbg !488
    #dbg_declare(ptr %tag_gep, !407, !DIExpression(), !489)
  %ctx50 = load i64, ptr %ctx, align 8, !dbg !490
  %xm.ptr51 = inttoptr i64 %ctx50 to ptr, !dbg !490
  %fget52 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr51), !dbg !490
  %call53 = call i64 @LLVMBuildLoad2(i64 %fget5, i64 %fget52, i64 %call49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr)), !dbg !490
  %tag_i8 = alloca i64, align 8, !dbg !490
  store i64 %call53, ptr %tag_i8, align 8, !dbg !490
    #dbg_declare(ptr %tag_i8, !408, !DIExpression(), !491)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !492
  %xm.ptr55 = inttoptr i64 %ctx54 to ptr, !dbg !492
  %fget56 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr55), !dbg !492
  %call57 = call i64 @LLVMBuildZExt(i64 %fget5, i64 %call53, i64 %fget56, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !492
  %tag_from_gep = alloca i64, align 8, !dbg !492
  store i64 %call57, ptr %tag_from_gep, align 8, !dbg !492
    #dbg_declare(ptr %tag_from_gep, !409, !DIExpression(), !493)
  %call58 = call i64 @LLVMBuildBr(i64 %fget5, i64 %call42), !dbg !492
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call38), !dbg !492
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !494
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !494
  %fget61 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr60), !dbg !494
  %call62 = call i64 @LLVMConstInt(i64 %fget61, i64 255, i64 0), !dbg !494
  %fb_mask_val = alloca i64, align 8, !dbg !494
  store i64 %call62, ptr %fb_mask_val, align 8, !dbg !494
    #dbg_declare(ptr %fb_mask_val, !410, !DIExpression(), !495)
  %call63 = call i64 @LLVMBuildAnd(i64 %fget5, i64 %call, i64 %call62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr)), !dbg !496
  %tag_from_mask = alloca i64, align 8, !dbg !496
  store i64 %call63, ptr %tag_from_mask, align 8, !dbg !496
    #dbg_declare(ptr %tag_from_mask, !411, !DIExpression(), !497)
  %call64 = call i64 @LLVMBuildBr(i64 %fget5, i64 %call42), !dbg !496
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call42), !dbg !496
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !498
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !498
  %fget67 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr66), !dbg !498
  %call68 = call i64 @LLVMBuildPhi(i64 %fget5, i64 %fget67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr)), !dbg !498
  %ftag = alloca i64, align 8, !dbg !498
  store i64 %call68, ptr %ftag, align 8, !dbg !498
    #dbg_declare(ptr %ftag, !412, !DIExpression(), !499)
  call void @vela_phi_add_incoming2(i64 %call68, i64 %call57, i64 %call34, i64 %call63, i64 %call38), !dbg !498
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !500
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !500
  %fget71 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr70), !dbg !500
  %call72 = call i64 @LLVMBuildIntToPtr(i64 %fget5, i64 %call, i64 %fget71, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr)), !dbg !500
  %val_ptr2 = alloca i64, align 8, !dbg !500
  store i64 %call72, ptr %val_ptr2, align 8, !dbg !500
    #dbg_declare(ptr %val_ptr2, !413, !DIExpression(), !501)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !502
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !502
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr74), !dbg !502
  %call76 = call i64 @LLVMConstInt(i64 %fget75, i64 0, i64 0), !dbg !502
  %zero = alloca i64, align 8, !dbg !502
  store i64 %call76, ptr %zero, align 8, !dbg !502
    #dbg_declare(ptr %zero, !414, !DIExpression(), !503)
  %call77 = call i64 @LLVMBuildICmp(i64 %fget5, i64 32, i64 %call68, i64 %call76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !504
  %cmp = alloca i64, align 8, !dbg !504
  store i64 %call77, ptr %cmp, align 8, !dbg !504
    #dbg_declare(ptr %cmp, !415, !DIExpression(), !505)
  %ctx78 = load i64, ptr %ctx, align 8, !dbg !506
  %xm.ptr79 = inttoptr i64 %ctx78 to ptr, !dbg !506
  %fget80 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr79), !dbg !506
  %call81 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget80, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !506
  %ok_bb = alloca i64, align 8, !dbg !506
  store i64 %call81, ptr %ok_bb, align 8, !dbg !506
    #dbg_declare(ptr %ok_bb, !416, !DIExpression(), !507)
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !508
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !508
  %fget84 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr83), !dbg !508
  %call85 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget84, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !508
  %fallback_bb = alloca i64, align 8, !dbg !508
  store i64 %call85, ptr %fallback_bb, align 8, !dbg !508
    #dbg_declare(ptr %fallback_bb, !417, !DIExpression(), !509)
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !510
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !510
  %fget88 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr87), !dbg !510
  %call89 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget88, i64 %fget8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !510
  %merge_bb = alloca i64, align 8, !dbg !510
  store i64 %call89, ptr %merge_bb, align 8, !dbg !510
    #dbg_declare(ptr %merge_bb, !418, !DIExpression(), !511)
  %call90 = call i64 @LLVMBuildCondBr(i64 %fget5, i64 %call77, i64 %call81, i64 %call85), !dbg !510
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call81), !dbg !510
  %enum_ty91 = load i64, ptr %enum_ty, align 8, !dbg !512
  %call92 = call i64 @vela_build_struct_gep(i64 %fget5, i64 %enum_ty91, i64 %call72, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !512
  %pay_gep = alloca i64, align 8, !dbg !512
  store i64 %call92, ptr %pay_gep, align 8, !dbg !512
    #dbg_declare(ptr %pay_gep, !419, !DIExpression(), !513)
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !514
  %xm.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !514
  %fget95 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr94), !dbg !514
  %call96 = call i64 @LLVMBuildLoad2(i64 %fget5, i64 %fget95, i64 %call92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !514
  %payload = alloca i64, align 8, !dbg !514
  store i64 %call96, ptr %payload, align 8, !dbg !514
    #dbg_declare(ptr %payload, !420, !DIExpression(), !515)
  %call97 = call i64 @LLVMGetInsertBlock(i64 %fget5), !dbg !516
  %ok_exit = alloca i64, align 8, !dbg !516
  store i64 %call97, ptr %ok_exit, align 8, !dbg !516
    #dbg_declare(ptr %ok_exit, !421, !DIExpression(), !517)
  %call98 = call i64 @LLVMBuildBr(i64 %fget5, i64 %call89), !dbg !516
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call85), !dbg !516
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !518
  %e100 = load i64, ptr %e, align 8, !dbg !518
  %xm.ptr101 = inttoptr i64 %e100 to ptr, !dbg !518
  %fget102 = call i64 @FallbackExpr.__field_get_default(ptr %xm.ptr101), !dbg !518
  %call103 = call i64 @codegen_expr(i64 %ctx99, i64 %fget102), !dbg !518
  %default_val = alloca i64, align 8, !dbg !518
  store i64 %call103, ptr %default_val, align 8, !dbg !518
    #dbg_declare(ptr %default_val, !422, !DIExpression(), !519)
  %call104 = call i64 @LLVMGetInsertBlock(i64 %fget5), !dbg !520
  %fb_exit = alloca i64, align 8, !dbg !520
  store i64 %call104, ptr %fb_exit, align 8, !dbg !520
    #dbg_declare(ptr %fb_exit, !423, !DIExpression(), !521)
  %call105 = call i64 @LLVMGetBasicBlockTerminator(i64 %call104), !dbg !522
  %ne106 = icmp ne i64 %call105, 0, !dbg !522
  %ne.i64107 = zext i1 %ne106 to i64, !dbg !522
  %fb_has_term = alloca i64, align 8, !dbg !522
  store i64 %ne.i64107, ptr %fb_has_term, align 8, !dbg !522
    #dbg_declare(ptr %fb_has_term, !424, !DIExpression(), !523)
  %not.cmp = icmp eq i64 %ne.i64107, 0, !dbg !522
  %not = zext i1 %not.cmp to i64, !dbg !522
  %cond108 = trunc i64 %not to i1, !dbg !522
  br i1 %cond108, label %then109, label %else110, !dbg !522

else24:                                           ; preds = %merge16
  br label %merge25, !dbg !448

merge25:                                          ; preds = %else24
  br label %merge, !dbg !448

then109:                                          ; preds = %then23
  %call112 = call i64 @LLVMBuildBr(i64 %fget5, i64 %call89), !dbg !522
  br label %merge111, !dbg !522

else110:                                          ; preds = %then23
  br label %merge111, !dbg !522

merge111:                                         ; preds = %else110, %then109
  %ifval113 = phi i64 [ %call112, %then109 ], [ 0, %else110 ], !dbg !522
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call89), !dbg !522
  %cond114 = trunc i64 %ne.i64107 to i1, !dbg !522
  br i1 %cond114, label %then115, label %else116, !dbg !522

then115:                                          ; preds = %merge111
  ret i64 %call96, !dbg !524

else116:                                          ; preds = %merge111
  br label %merge117, !dbg !524

merge117:                                         ; preds = %else116
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !525
  %xm.ptr119 = inttoptr i64 %ctx118 to ptr, !dbg !525
  %fget120 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr119), !dbg !525
  %call121 = call i64 @LLVMBuildPhi(i64 %fget5, i64 %fget120, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !525
  %phi = alloca i64, align 8, !dbg !525
  store i64 %call121, ptr %phi, align 8, !dbg !525
    #dbg_declare(ptr %phi, !425, !DIExpression(), !526)
  call void @vela_phi_add_incoming2(i64 %call121, i64 %call96, i64 %call97, i64 %call103, i64 %call104), !dbg !525
  ret i64 %call121, !dbg !448

then175:                                          ; preds = %merge
  %call178 = call i64 @LLVMBuildBr(i64 %fget5, i64 %call148), !dbg !473
  br label %merge177, !dbg !473

else176:                                          ; preds = %merge
  br label %merge177, !dbg !473

merge177:                                         ; preds = %else176, %then175
  %ifval179 = phi i64 [ %call178, %then175 ], [ 0, %else176 ], !dbg !473
  call void @LLVMPositionBuilderAtEnd(i64 %fget5, i64 %call148), !dbg !473
  %cond180 = trunc i64 %ne.i64170 to i1, !dbg !473
  br i1 %cond180, label %then181, label %else182, !dbg !473

then181:                                          ; preds = %merge177
  ret i64 %call155, !dbg !527

else182:                                          ; preds = %merge177
  br label %merge183, !dbg !527

merge183:                                         ; preds = %else182
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !528
  %xm.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !528
  %fget186 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr185), !dbg !528
  %call187 = call i64 @LLVMBuildPhi(i64 %fget5, i64 %fget186, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr)), !dbg !528
  %phi188 = alloca i64, align 8, !dbg !528
  store i64 %call187, ptr %phi188, align 8, !dbg !528
    #dbg_declare(ptr %phi188, !439, !DIExpression(), !529)
  call void @vela_phi_add_incoming2(i64 %call187, i64 %call155, i64 %call157, i64 %call164, i64 %call166), !dbg !528
  ret i64 %call187, !dbg !530
}

declare i64 @FallbackExpr.__field_get_x(i64)

declare i64 @FallbackExpr.__field_get_default(i64)

define void @emit_test_loc(ptr %0, ptr %1) !dbg !531 {
entry:
  %ctx = alloca ptr, align 8, !dbg !530
  store ptr %0, ptr %ctx, align 8, !dbg !530
  %e = alloca ptr, align 8, !dbg !530
  store ptr %1, ptr %e, align 8, !dbg !530
  %e1 = load i64, ptr %e, align 8, !dbg !542
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !542
  %fget = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr), !dbg !542
  %call = call i64 @pos_file(i64 %fget), !dbg !542
  %file = alloca i64, align 8, !dbg !542
  store i64 %call, ptr %file, align 8, !dbg !542
    #dbg_declare(ptr %file, !533, !DIExpression(), !543)
  %e2 = load i64, ptr %e, align 8, !dbg !544
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !544
  %fget4 = call i64 @CallExpr.__field_get_lp_pos(ptr %xm.ptr3), !dbg !544
  %call5 = call i64 @pos_line(i64 %fget4), !dbg !544
  %line = alloca i64, align 8, !dbg !544
  store i64 %call5, ptr %line, align 8, !dbg !544
    #dbg_declare(ptr %line, !534, !DIExpression(), !545)
  %call6 = call i64 @loc_num_str(i64 %call5), !dbg !546
  %a.ptr = inttoptr i64 %call to ptr, !dbg !546
  %a.ptr7 = inttoptr i64 %call6 to ptr, !dbg !546
  %call8 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), ptr %a.ptr7), !dbg !546
  %r.i64 = ptrtoint ptr %call8 to i64, !dbg !546
  %loc_str = alloca i64, align 8, !dbg !546
  store i64 %r.i64, ptr %loc_str, align 8, !dbg !546
    #dbg_declare(ptr %loc_str, !535, !DIExpression(), !547)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !548
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !548
  %fget11 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr10), !dbg !548
  %a.ptr12 = inttoptr i64 %r.i64 to ptr, !dbg !548
  %call13 = call i64 @LLVMBuildGlobalStringPtr(i64 %fget11, ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !548
  %loc_ptr = alloca i64, align 8, !dbg !548
  store i64 %call13, ptr %loc_ptr, align 8, !dbg !548
    #dbg_declare(ptr %loc_ptr, !536, !DIExpression(), !549)
  %loc_args = alloca i64, align 8, !dbg !550
  %call14 = call i64 @List.new(), !dbg !550
  store i64 %call14, ptr %loc_args, align 8, !dbg !550
    #dbg_declare(ptr %loc_args, !537, !DIExpression(), !551)
  %loc_args15 = load i64, ptr %loc_args, align 8, !dbg !550
  %call16 = call i64 @List.push(i64 %loc_args15, i64 %call13), !dbg !550
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !552
  %call18 = call i64 @get_or_declare_fn(i64 %ctx17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), i64 1), !dbg !552
  %set_loc = alloca i64, align 8, !dbg !552
  store i64 %call18, ptr %set_loc, align 8, !dbg !552
    #dbg_declare(ptr %set_loc, !538, !DIExpression(), !553)
  %call19 = call i64 @abi_is_typed(), !dbg !552
  %ne = icmp ne i64 %call19, 0, !dbg !552
  %ne.i64 = zext i1 %ne to i64, !dbg !552
  %cond = trunc i64 %ne.i64 to i1, !dbg !552
  br i1 %cond, label %then, label %else, !dbg !552

then:                                             ; preds = %entry
  %ptypes = alloca i64, align 8, !dbg !554
  %call20 = call i64 @List.new(), !dbg !554
  store i64 %call20, ptr %ptypes, align 8, !dbg !554
    #dbg_declare(ptr %ptypes, !539, !DIExpression(), !555)
  %ptypes21 = load i64, ptr %ptypes, align 8, !dbg !554
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !554
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !554
  %fget24 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr23), !dbg !554
  %call25 = call i64 @List.push(i64 %ptypes21, i64 %fget24), !dbg !554
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !556
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !556
  %fget28 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr27), !dbg !556
  %ptypes29 = load i64, ptr %ptypes, align 8, !dbg !556
  %call30 = call i64 @vela_make_fn_type_typed(i64 %fget28, i64 %ptypes29, i64 0), !dbg !556
  %ft = alloca i64, align 8, !dbg !556
  store i64 %call30, ptr %ft, align 8, !dbg !556
    #dbg_declare(ptr %ft, !540, !DIExpression(), !557)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !556
  %xm.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !556
  %fget33 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr32), !dbg !556
  %loc_args34 = load i64, ptr %loc_args, align 8, !dbg !556
  %call35 = call i64 @vela_build_call(i64 %fget33, i64 %call30, i64 %call18, i64 %loc_args34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !556
  br label %merge, !dbg !556

else:                                             ; preds = %entry
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !558
  %xm.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !558
  %fget38 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr37), !dbg !558
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !558
  %xm.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !558
  %fget41 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr40), !dbg !558
  %call42 = call i64 @vela_make_fn_type_i64(i64 %fget38, i64 %fget41, i64 1, i64 0), !dbg !558
  %fn_ty = alloca i64, align 8, !dbg !558
  store i64 %call42, ptr %fn_ty, align 8, !dbg !558
    #dbg_declare(ptr %fn_ty, !541, !DIExpression(), !559)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !558
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !558
  %fget45 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr44), !dbg !558
  %loc_args46 = load i64, ptr %loc_args, align 8, !dbg !558
  %call47 = call i64 @vela_build_call(i64 %fget45, i64 %call42, i64 %call18, i64 %loc_args46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !558
  br label %merge, !dbg !558

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call35, %then ], [ %call47, %else ], !dbg !558
  ret void, !dbg !558
}

declare i64 @pos_file(i64)

declare i64 @CallExpr.__field_get_lp_pos(i64)

declare i64 @pos_line(i64)

declare i64 @loc_num_str(i64)

define i64 @try_rewrite_test_assert(ptr %0, ptr %1) !dbg !560 {
entry:
  %ctx = alloca ptr, align 8, !dbg !558
  store ptr %0, ptr %ctx, align 8, !dbg !558
  %e = alloca ptr, align 8, !dbg !558
  store ptr %1, ptr %e, align 8, !dbg !558
  %NOT_TEST_ASSERT = alloca i64, align 8, !dbg !636
  store i64 -2, ptr %NOT_TEST_ASSERT, align 8, !dbg !636
    #dbg_declare(ptr %NOT_TEST_ASSERT, !562, !DIExpression(), !637)
  %e1 = load i64, ptr %e, align 8, !dbg !636
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !636
  %fget = call i64 @CallExpr.__field_get_func(ptr %xm.ptr), !dbg !636
  %match.res = alloca i64, align 8, !dbg !636
  store i64 0, ptr %match.res, align 8, !dbg !636
  %is.null = icmp eq i64 %fget, 0, !dbg !636
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !636

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %fget to ptr, !dbg !636
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !636
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !636
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !636
  br label %tag.done, !dbg !636

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %fget, 255, !dbg !636
  br label %tag.done, !dbg !636

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !636
  %ctor.ptr = call ptr @Expr.Ident(), !dbg !636
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !636
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !636
  %ctag = zext i8 %ctag.i8 to i64, !dbg !636
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !636
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !636

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !638
  ret i64 -2, !dbg !639

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget to ptr, !dbg !636
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !636
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !636
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !640
  %fn_name = alloca i64, align 8, !dbg !640
  store i64 %call, ptr %fn_name, align 8, !dbg !640
    #dbg_declare(ptr %fn_name, !563, !DIExpression(), !641)
  %e2 = load i64, ptr %e, align 8, !dbg !642
  %xm.ptr3 = inttoptr i64 %e2 to ptr, !dbg !642
  %fget4 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr3), !dbg !642
  %args = alloca i64, align 8, !dbg !642
  store i64 %fget4, ptr %args, align 8, !dbg !642
    #dbg_declare(ptr %args, !564, !DIExpression(), !643)
  %call5 = call i64 @List.len(i64 %fget4), !dbg !644
  %arg_count = alloca i64, align 8, !dbg !644
  store i64 %call5, ptr %arg_count, align 8, !dbg !644
    #dbg_declare(ptr %arg_count, !565, !DIExpression(), !645)
  %streq = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !644
  %and.l = trunc i64 %streq to i1, !dbg !644
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !644

match.next:                                       ; preds = %tag.done
  br label %match.arm680, !dbg !646

and.rhs:                                          ; preds = %match.arm
  %eq = icmp eq i64 %call5, 2, !dbg !644
  %eq.i64 = zext i1 %eq to i64, !dbg !644
  %and.r = trunc i64 %eq.i64 to i1, !dbg !644
  br label %and.merge, !dbg !644

and.merge:                                        ; preds = %and.rhs, %match.arm
  %and = phi i64 [ 0, %match.arm ], [ %eq.i64, %and.rhs ], !dbg !644
  %cond = trunc i64 %and to i1, !dbg !644
  br i1 %cond, label %then, label %else, !dbg !644

then:                                             ; preds = %and.merge
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !647
  %idx = call i64 @List.__index(i64 %fget4, i64 0), !dbg !647
  %call7 = call i64 @expr_is_string(i64 %ctx6, i64 %idx), !dbg !647
  %or.l = trunc i64 %call7 to i1, !dbg !647
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !647

else:                                             ; preds = %and.merge
  br label %merge, !dbg !648

merge:                                            ; preds = %else
  %streq85 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !648
  %and.l86 = trunc i64 %streq85 to i1, !dbg !648
  br i1 %and.l86, label %and.rhs87, label %and.merge88, !dbg !648

or.rhs:                                           ; preds = %then
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !647
  %idx9 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !647
  %call10 = call i64 @expr_is_string(i64 %ctx8, i64 %idx9), !dbg !647
  br label %or.merge, !dbg !647

or.merge:                                         ; preds = %or.rhs, %then
  %or = phi i64 [ 1, %then ], [ %call10, %or.rhs ], !dbg !647
  %is_str = alloca i64, align 8, !dbg !647
  store i64 %or, ptr %is_str, align 8, !dbg !647
    #dbg_declare(ptr %is_str, !566, !DIExpression(), !649)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !650
  %idx12 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !650
  %call13 = call i64 @codegen_expr(i64 %ctx11, i64 %idx12), !dbg !650
  %a = alloca i64, align 8, !dbg !650
  store i64 %call13, ptr %a, align 8, !dbg !650
    #dbg_declare(ptr %a, !567, !DIExpression(), !651)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !652
  %idx15 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !652
  %call16 = call i64 @codegen_expr(i64 %ctx14, i64 %idx15), !dbg !652
  %b = alloca i64, align 8, !dbg !652
  store i64 %call16, ptr %b, align 8, !dbg !652
    #dbg_declare(ptr %b, !568, !DIExpression(), !653)
  %avals = alloca i64, align 8, !dbg !654
  %call17 = call i64 @List.new(), !dbg !654
  store i64 %call17, ptr %avals, align 8, !dbg !654
    #dbg_declare(ptr %avals, !569, !DIExpression(), !655)
  %avals18 = load i64, ptr %avals, align 8, !dbg !654
  %call19 = call i64 @List.push(i64 %avals18, i64 %call13), !dbg !654
  %avals20 = load i64, ptr %avals, align 8, !dbg !654
  %call21 = call i64 @List.push(i64 %avals20, i64 %call16), !dbg !654
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !654
  %e23 = load i64, ptr %e, align 8, !dbg !654
  %a.ptr = inttoptr i64 %ctx22 to ptr, !dbg !654
  %a.ptr24 = inttoptr i64 %e23 to ptr, !dbg !654
  call void @emit_test_loc(ptr %a.ptr, ptr %a.ptr24), !dbg !654
  %cond25 = trunc i64 %or to i1, !dbg !654
  br i1 %cond25, label %then26, label %else27, !dbg !654

then26:                                           ; preds = %or.merge
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !656
  %call30 = call i64 @get_or_declare_fn(i64 %ctx29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), i64 2), !dbg !656
  %rt = alloca i64, align 8, !dbg !656
  store i64 %call30, ptr %rt, align 8, !dbg !656
    #dbg_declare(ptr %rt, !570, !DIExpression(), !657)
  %call31 = call i64 @abi_is_typed(), !dbg !656
  %ne = icmp ne i64 %call31, 0, !dbg !656
  %ne.i64 = zext i1 %ne to i64, !dbg !656
  %cond32 = trunc i64 %ne.i64 to i1, !dbg !656
  br i1 %cond32, label %then33, label %else34, !dbg !656

else27:                                           ; preds = %or.merge
  br label %merge28, !dbg !658

merge28:                                          ; preds = %else27
  %ctx69 = load i64, ptr %ctx, align 8, !dbg !659
  %xm.ptr70 = inttoptr i64 %ctx69 to ptr, !dbg !659
  %fget71 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr70), !dbg !659
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !659
  %xm.ptr73 = inttoptr i64 %ctx72 to ptr, !dbg !659
  %fget74 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr73), !dbg !659
  %call75 = call i64 @vela_make_fn_type_i64(i64 %fget71, i64 %fget74, i64 2, i64 0), !dbg !659
  %fn_ty76 = alloca i64, align 8, !dbg !659
  store i64 %call75, ptr %fn_ty76, align 8, !dbg !659
    #dbg_declare(ptr %fn_ty76, !574, !DIExpression(), !660)
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !661
  %call78 = call i64 @get_or_declare_fn(i64 %ctx77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), i64 2), !dbg !661
  %rt79 = alloca i64, align 8, !dbg !661
  store i64 %call78, ptr %rt79, align 8, !dbg !661
    #dbg_declare(ptr %rt79, !575, !DIExpression(), !662)
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !648
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !648
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !648
  %avals83 = load i64, ptr %avals, align 8, !dbg !648
  %call84 = call i64 @vela_build_call(i64 %fget82, i64 %call75, i64 %call78, i64 %avals83, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !648
  ret i64 %call84, !dbg !648

then33:                                           ; preds = %then26
  %str_ptypes = alloca i64, align 8, !dbg !663
  %call36 = call i64 @List.new(), !dbg !663
  store i64 %call36, ptr %str_ptypes, align 8, !dbg !663
    #dbg_declare(ptr %str_ptypes, !571, !DIExpression(), !664)
  %str_ptypes37 = load i64, ptr %str_ptypes, align 8, !dbg !663
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !663
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !663
  %fget40 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr39), !dbg !663
  %call41 = call i64 @List.push(i64 %str_ptypes37, i64 %fget40), !dbg !663
  %str_ptypes42 = load i64, ptr %str_ptypes, align 8, !dbg !663
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !663
  %xm.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !663
  %fget45 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr44), !dbg !663
  %call46 = call i64 @List.push(i64 %str_ptypes42, i64 %fget45), !dbg !663
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !665
  %xm.ptr48 = inttoptr i64 %ctx47 to ptr, !dbg !665
  %fget49 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr48), !dbg !665
  %str_ptypes50 = load i64, ptr %str_ptypes, align 8, !dbg !665
  %call51 = call i64 @vela_make_fn_type_typed(i64 %fget49, i64 %str_ptypes50, i64 0), !dbg !665
  %str_fn_ty = alloca i64, align 8, !dbg !665
  store i64 %call51, ptr %str_fn_ty, align 8, !dbg !665
    #dbg_declare(ptr %str_fn_ty, !572, !DIExpression(), !666)
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !667
  %xm.ptr53 = inttoptr i64 %ctx52 to ptr, !dbg !667
  %fget54 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr53), !dbg !667
  %avals55 = load i64, ptr %avals, align 8, !dbg !667
  %call56 = call i64 @vela_build_call(i64 %fget54, i64 %call51, i64 %call30, i64 %avals55, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !667
  ret i64 %call56, !dbg !667

else34:                                           ; preds = %then26
  br label %merge35, !dbg !667

merge35:                                          ; preds = %else34
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !668
  %xm.ptr58 = inttoptr i64 %ctx57 to ptr, !dbg !668
  %fget59 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr58), !dbg !668
  %ctx60 = load i64, ptr %ctx, align 8, !dbg !668
  %xm.ptr61 = inttoptr i64 %ctx60 to ptr, !dbg !668
  %fget62 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr61), !dbg !668
  %call63 = call i64 @vela_make_fn_type_i64(i64 %fget59, i64 %fget62, i64 2, i64 0), !dbg !668
  %fn_ty = alloca i64, align 8, !dbg !668
  store i64 %call63, ptr %fn_ty, align 8, !dbg !668
    #dbg_declare(ptr %fn_ty, !573, !DIExpression(), !669)
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !658
  %xm.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !658
  %fget66 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr65), !dbg !658
  %avals67 = load i64, ptr %avals, align 8, !dbg !658
  %call68 = call i64 @vela_build_call(i64 %fget66, i64 %call63, i64 %call30, i64 %avals67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !658
  ret i64 %call68, !dbg !658

and.rhs87:                                        ; preds = %merge
  %eq89 = icmp eq i64 %call5, 2, !dbg !648
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !648
  %and.r91 = trunc i64 %eq.i6490 to i1, !dbg !648
  br label %and.merge88, !dbg !648

and.merge88:                                      ; preds = %and.rhs87, %merge
  %and92 = phi i64 [ 0, %merge ], [ %eq.i6490, %and.rhs87 ], !dbg !648
  %cond93 = trunc i64 %and92 to i1, !dbg !648
  br i1 %cond93, label %then94, label %else95, !dbg !648

then94:                                           ; preds = %and.merge88
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !670
  %idx98 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !670
  %call99 = call i64 @expr_is_string(i64 %ctx97, i64 %idx98), !dbg !670
  %or.l100 = trunc i64 %call99 to i1, !dbg !670
  br i1 %or.l100, label %or.merge102, label %or.rhs101, !dbg !670

else95:                                           ; preds = %and.merge88
  br label %merge96, !dbg !671

merge96:                                          ; preds = %else95
  %streq192 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !671
  %and.l193 = trunc i64 %streq192 to i1, !dbg !671
  br i1 %and.l193, label %and.rhs194, label %and.merge195, !dbg !671

or.rhs101:                                        ; preds = %then94
  %ctx103 = load i64, ptr %ctx, align 8, !dbg !670
  %idx104 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !670
  %call105 = call i64 @expr_is_string(i64 %ctx103, i64 %idx104), !dbg !670
  br label %or.merge102, !dbg !670

or.merge102:                                      ; preds = %or.rhs101, %then94
  %or106 = phi i64 [ 1, %then94 ], [ %call105, %or.rhs101 ], !dbg !670
  %is_str107 = alloca i64, align 8, !dbg !670
  store i64 %or106, ptr %is_str107, align 8, !dbg !670
    #dbg_declare(ptr %is_str107, !576, !DIExpression(), !672)
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !673
  %idx109 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !673
  %call110 = call i64 @codegen_expr(i64 %ctx108, i64 %idx109), !dbg !673
  %a111 = alloca i64, align 8, !dbg !673
  store i64 %call110, ptr %a111, align 8, !dbg !673
    #dbg_declare(ptr %a111, !577, !DIExpression(), !674)
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !675
  %idx113 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !675
  %call114 = call i64 @codegen_expr(i64 %ctx112, i64 %idx113), !dbg !675
  %b115 = alloca i64, align 8, !dbg !675
  store i64 %call114, ptr %b115, align 8, !dbg !675
    #dbg_declare(ptr %b115, !578, !DIExpression(), !676)
  %avals116 = alloca i64, align 8, !dbg !677
  %call117 = call i64 @List.new(), !dbg !677
  store i64 %call117, ptr %avals116, align 8, !dbg !677
    #dbg_declare(ptr %avals116, !579, !DIExpression(), !678)
  %avals118 = load i64, ptr %avals116, align 8, !dbg !677
  %call119 = call i64 @List.push(i64 %avals118, i64 %call110), !dbg !677
  %avals120 = load i64, ptr %avals116, align 8, !dbg !677
  %call121 = call i64 @List.push(i64 %avals120, i64 %call114), !dbg !677
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !677
  %e123 = load i64, ptr %e, align 8, !dbg !677
  %a.ptr124 = inttoptr i64 %ctx122 to ptr, !dbg !677
  %a.ptr125 = inttoptr i64 %e123 to ptr, !dbg !677
  call void @emit_test_loc(ptr %a.ptr124, ptr %a.ptr125), !dbg !677
  %cond126 = trunc i64 %or106 to i1, !dbg !677
  br i1 %cond126, label %then127, label %else128, !dbg !677

then127:                                          ; preds = %or.merge102
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !679
  %call131 = call i64 @get_or_declare_fn(i64 %ctx130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), i64 2), !dbg !679
  %rt132 = alloca i64, align 8, !dbg !679
  store i64 %call131, ptr %rt132, align 8, !dbg !679
    #dbg_declare(ptr %rt132, !580, !DIExpression(), !680)
  %call133 = call i64 @abi_is_typed(), !dbg !679
  %ne134 = icmp ne i64 %call133, 0, !dbg !679
  %ne.i64135 = zext i1 %ne134 to i64, !dbg !679
  %cond136 = trunc i64 %ne.i64135 to i1, !dbg !679
  br i1 %cond136, label %then137, label %else138, !dbg !679

else128:                                          ; preds = %or.merge102
  br label %merge129, !dbg !681

merge129:                                         ; preds = %else128
  %ctx176 = load i64, ptr %ctx, align 8, !dbg !682
  %xm.ptr177 = inttoptr i64 %ctx176 to ptr, !dbg !682
  %fget178 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr177), !dbg !682
  %ctx179 = load i64, ptr %ctx, align 8, !dbg !682
  %xm.ptr180 = inttoptr i64 %ctx179 to ptr, !dbg !682
  %fget181 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr180), !dbg !682
  %call182 = call i64 @vela_make_fn_type_i64(i64 %fget178, i64 %fget181, i64 2, i64 0), !dbg !682
  %fn_ty183 = alloca i64, align 8, !dbg !682
  store i64 %call182, ptr %fn_ty183, align 8, !dbg !682
    #dbg_declare(ptr %fn_ty183, !584, !DIExpression(), !683)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !684
  %call185 = call i64 @get_or_declare_fn(i64 %ctx184, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), i64 2), !dbg !684
  %rt186 = alloca i64, align 8, !dbg !684
  store i64 %call185, ptr %rt186, align 8, !dbg !684
    #dbg_declare(ptr %rt186, !585, !DIExpression(), !685)
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !671
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !671
  %fget189 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr188), !dbg !671
  %avals190 = load i64, ptr %avals116, align 8, !dbg !671
  %call191 = call i64 @vela_build_call(i64 %fget189, i64 %call182, i64 %call185, i64 %avals190, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr)), !dbg !671
  ret i64 %call191, !dbg !671

then137:                                          ; preds = %then127
  %str_ptypes140 = alloca i64, align 8, !dbg !686
  %call141 = call i64 @List.new(), !dbg !686
  store i64 %call141, ptr %str_ptypes140, align 8, !dbg !686
    #dbg_declare(ptr %str_ptypes140, !581, !DIExpression(), !687)
  %str_ptypes142 = load i64, ptr %str_ptypes140, align 8, !dbg !686
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !686
  %xm.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !686
  %fget145 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr144), !dbg !686
  %call146 = call i64 @List.push(i64 %str_ptypes142, i64 %fget145), !dbg !686
  %str_ptypes147 = load i64, ptr %str_ptypes140, align 8, !dbg !686
  %ctx148 = load i64, ptr %ctx, align 8, !dbg !686
  %xm.ptr149 = inttoptr i64 %ctx148 to ptr, !dbg !686
  %fget150 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr149), !dbg !686
  %call151 = call i64 @List.push(i64 %str_ptypes147, i64 %fget150), !dbg !686
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !688
  %xm.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !688
  %fget154 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr153), !dbg !688
  %str_ptypes155 = load i64, ptr %str_ptypes140, align 8, !dbg !688
  %call156 = call i64 @vela_make_fn_type_typed(i64 %fget154, i64 %str_ptypes155, i64 0), !dbg !688
  %str_fn_ty157 = alloca i64, align 8, !dbg !688
  store i64 %call156, ptr %str_fn_ty157, align 8, !dbg !688
    #dbg_declare(ptr %str_fn_ty157, !582, !DIExpression(), !689)
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !690
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !690
  %fget160 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr159), !dbg !690
  %avals161 = load i64, ptr %avals116, align 8, !dbg !690
  %call162 = call i64 @vela_build_call(i64 %fget160, i64 %call156, i64 %call131, i64 %avals161, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr)), !dbg !690
  ret i64 %call162, !dbg !690

else138:                                          ; preds = %then127
  br label %merge139, !dbg !690

merge139:                                         ; preds = %else138
  %ctx163 = load i64, ptr %ctx, align 8, !dbg !691
  %xm.ptr164 = inttoptr i64 %ctx163 to ptr, !dbg !691
  %fget165 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr164), !dbg !691
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !691
  %xm.ptr167 = inttoptr i64 %ctx166 to ptr, !dbg !691
  %fget168 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr167), !dbg !691
  %call169 = call i64 @vela_make_fn_type_i64(i64 %fget165, i64 %fget168, i64 2, i64 0), !dbg !691
  %fn_ty170 = alloca i64, align 8, !dbg !691
  store i64 %call169, ptr %fn_ty170, align 8, !dbg !691
    #dbg_declare(ptr %fn_ty170, !583, !DIExpression(), !692)
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !681
  %xm.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !681
  %fget173 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr172), !dbg !681
  %avals174 = load i64, ptr %avals116, align 8, !dbg !681
  %call175 = call i64 @vela_build_call(i64 %fget173, i64 %call169, i64 %call131, i64 %avals174, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr)), !dbg !681
  ret i64 %call175, !dbg !681

and.rhs194:                                       ; preds = %merge96
  %eq196 = icmp eq i64 %call5, 1, !dbg !671
  %eq.i64197 = zext i1 %eq196 to i64, !dbg !671
  %and.r198 = trunc i64 %eq.i64197 to i1, !dbg !671
  br label %and.merge195, !dbg !671

and.merge195:                                     ; preds = %and.rhs194, %merge96
  %and199 = phi i64 [ 0, %merge96 ], [ %eq.i64197, %and.rhs194 ], !dbg !671
  %cond200 = trunc i64 %and199 to i1, !dbg !671
  br i1 %cond200, label %then201, label %else202, !dbg !671

then201:                                          ; preds = %and.merge195
  %ctx204 = load i64, ptr %ctx, align 8, !dbg !693
  %idx205 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !693
  %call206 = call i64 @codegen_expr(i64 %ctx204, i64 %idx205), !dbg !693
  %cond207 = alloca i64, align 8, !dbg !693
  store i64 %call206, ptr %cond207, align 8, !dbg !693
    #dbg_declare(ptr %cond207, !586, !DIExpression(), !694)
  %avals208 = alloca i64, align 8, !dbg !695
  %call209 = call i64 @List.new(), !dbg !695
  store i64 %call209, ptr %avals208, align 8, !dbg !695
    #dbg_declare(ptr %avals208, !587, !DIExpression(), !696)
  %avals210 = load i64, ptr %avals208, align 8, !dbg !695
  %call211 = call i64 @List.push(i64 %avals210, i64 %call206), !dbg !695
  %ctx212 = load i64, ptr %ctx, align 8, !dbg !695
  %e213 = load i64, ptr %e, align 8, !dbg !695
  %a.ptr214 = inttoptr i64 %ctx212 to ptr, !dbg !695
  %a.ptr215 = inttoptr i64 %e213 to ptr, !dbg !695
  call void @emit_test_loc(ptr %a.ptr214, ptr %a.ptr215), !dbg !695
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !697
  %xm.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !697
  %fget218 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr217), !dbg !697
  %ctx219 = load i64, ptr %ctx, align 8, !dbg !697
  %xm.ptr220 = inttoptr i64 %ctx219 to ptr, !dbg !697
  %fget221 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr220), !dbg !697
  %call222 = call i64 @vela_make_fn_type_i64(i64 %fget218, i64 %fget221, i64 1, i64 0), !dbg !697
  %fn_ty223 = alloca i64, align 8, !dbg !697
  store i64 %call222, ptr %fn_ty223, align 8, !dbg !697
    #dbg_declare(ptr %fn_ty223, !588, !DIExpression(), !698)
  %ctx224 = load i64, ptr %ctx, align 8, !dbg !699
  %call225 = call i64 @get_or_declare_fn(i64 %ctx224, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), i64 1), !dbg !699
  %rt226 = alloca i64, align 8, !dbg !699
  store i64 %call225, ptr %rt226, align 8, !dbg !699
    #dbg_declare(ptr %rt226, !589, !DIExpression(), !700)
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !701
  %xm.ptr228 = inttoptr i64 %ctx227 to ptr, !dbg !701
  %fget229 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr228), !dbg !701
  %avals230 = load i64, ptr %avals208, align 8, !dbg !701
  %call231 = call i64 @vela_build_call(i64 %fget229, i64 %call222, i64 %call225, i64 %avals230, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr)), !dbg !701
  ret i64 %call231, !dbg !701

else202:                                          ; preds = %and.merge195
  br label %merge203, !dbg !701

merge203:                                         ; preds = %else202
  %streq232 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !701
  %and.l233 = trunc i64 %streq232 to i1, !dbg !701
  br i1 %and.l233, label %and.rhs234, label %and.merge235, !dbg !701

and.rhs234:                                       ; preds = %merge203
  %eq236 = icmp eq i64 %call5, 1, !dbg !701
  %eq.i64237 = zext i1 %eq236 to i64, !dbg !701
  %and.r238 = trunc i64 %eq.i64237 to i1, !dbg !701
  br label %and.merge235, !dbg !701

and.merge235:                                     ; preds = %and.rhs234, %merge203
  %and239 = phi i64 [ 0, %merge203 ], [ %eq.i64237, %and.rhs234 ], !dbg !701
  %cond240 = trunc i64 %and239 to i1, !dbg !701
  br i1 %cond240, label %then241, label %else242, !dbg !701

then241:                                          ; preds = %and.merge235
  %ctx244 = load i64, ptr %ctx, align 8, !dbg !702
  %idx245 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !702
  %call246 = call i64 @codegen_expr(i64 %ctx244, i64 %idx245), !dbg !702
  %cond247 = alloca i64, align 8, !dbg !702
  store i64 %call246, ptr %cond247, align 8, !dbg !702
    #dbg_declare(ptr %cond247, !590, !DIExpression(), !703)
  %avals248 = alloca i64, align 8, !dbg !704
  %call249 = call i64 @List.new(), !dbg !704
  store i64 %call249, ptr %avals248, align 8, !dbg !704
    #dbg_declare(ptr %avals248, !591, !DIExpression(), !705)
  %avals250 = load i64, ptr %avals248, align 8, !dbg !704
  %call251 = call i64 @List.push(i64 %avals250, i64 %call246), !dbg !704
  %ctx252 = load i64, ptr %ctx, align 8, !dbg !704
  %e253 = load i64, ptr %e, align 8, !dbg !704
  %a.ptr254 = inttoptr i64 %ctx252 to ptr, !dbg !704
  %a.ptr255 = inttoptr i64 %e253 to ptr, !dbg !704
  call void @emit_test_loc(ptr %a.ptr254, ptr %a.ptr255), !dbg !704
  %ctx256 = load i64, ptr %ctx, align 8, !dbg !706
  %xm.ptr257 = inttoptr i64 %ctx256 to ptr, !dbg !706
  %fget258 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr257), !dbg !706
  %ctx259 = load i64, ptr %ctx, align 8, !dbg !706
  %xm.ptr260 = inttoptr i64 %ctx259 to ptr, !dbg !706
  %fget261 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr260), !dbg !706
  %call262 = call i64 @vela_make_fn_type_i64(i64 %fget258, i64 %fget261, i64 1, i64 0), !dbg !706
  %fn_ty263 = alloca i64, align 8, !dbg !706
  store i64 %call262, ptr %fn_ty263, align 8, !dbg !706
    #dbg_declare(ptr %fn_ty263, !592, !DIExpression(), !707)
  %ctx264 = load i64, ptr %ctx, align 8, !dbg !708
  %call265 = call i64 @get_or_declare_fn(i64 %ctx264, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), i64 1), !dbg !708
  %rt266 = alloca i64, align 8, !dbg !708
  store i64 %call265, ptr %rt266, align 8, !dbg !708
    #dbg_declare(ptr %rt266, !593, !DIExpression(), !709)
  %ctx267 = load i64, ptr %ctx, align 8, !dbg !710
  %xm.ptr268 = inttoptr i64 %ctx267 to ptr, !dbg !710
  %fget269 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr268), !dbg !710
  %avals270 = load i64, ptr %avals248, align 8, !dbg !710
  %call271 = call i64 @vela_build_call(i64 %fget269, i64 %call262, i64 %call265, i64 %avals270, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr)), !dbg !710
  ret i64 %call271, !dbg !710

else242:                                          ; preds = %and.merge235
  br label %merge243, !dbg !710

merge243:                                         ; preds = %else242
  %streq272 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !710
  %and.l273 = trunc i64 %streq272 to i1, !dbg !710
  br i1 %and.l273, label %and.rhs274, label %and.merge275, !dbg !710

and.rhs274:                                       ; preds = %merge243
  %eq276 = icmp eq i64 %call5, 2, !dbg !710
  %eq.i64277 = zext i1 %eq276 to i64, !dbg !710
  %and.r278 = trunc i64 %eq.i64277 to i1, !dbg !710
  br label %and.merge275, !dbg !710

and.merge275:                                     ; preds = %and.rhs274, %merge243
  %and279 = phi i64 [ 0, %merge243 ], [ %eq.i64277, %and.rhs274 ], !dbg !710
  %cond280 = trunc i64 %and279 to i1, !dbg !710
  br i1 %cond280, label %then281, label %else282, !dbg !710

then281:                                          ; preds = %and.merge275
  %ctx284 = load i64, ptr %ctx, align 8, !dbg !711
  %idx285 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !711
  %call286 = call i64 @codegen_expr(i64 %ctx284, i64 %idx285), !dbg !711
  %a287 = alloca i64, align 8, !dbg !711
  store i64 %call286, ptr %a287, align 8, !dbg !711
    #dbg_declare(ptr %a287, !594, !DIExpression(), !712)
  %ctx288 = load i64, ptr %ctx, align 8, !dbg !713
  %idx289 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !713
  %call290 = call i64 @codegen_expr(i64 %ctx288, i64 %idx289), !dbg !713
  %b291 = alloca i64, align 8, !dbg !713
  store i64 %call290, ptr %b291, align 8, !dbg !713
    #dbg_declare(ptr %b291, !595, !DIExpression(), !714)
  %avals292 = alloca i64, align 8, !dbg !715
  %call293 = call i64 @List.new(), !dbg !715
  store i64 %call293, ptr %avals292, align 8, !dbg !715
    #dbg_declare(ptr %avals292, !596, !DIExpression(), !716)
  %avals294 = load i64, ptr %avals292, align 8, !dbg !715
  %call295 = call i64 @List.push(i64 %avals294, i64 %call286), !dbg !715
  %avals296 = load i64, ptr %avals292, align 8, !dbg !715
  %call297 = call i64 @List.push(i64 %avals296, i64 %call290), !dbg !715
  %ctx298 = load i64, ptr %ctx, align 8, !dbg !715
  %e299 = load i64, ptr %e, align 8, !dbg !715
  %a.ptr300 = inttoptr i64 %ctx298 to ptr, !dbg !715
  %a.ptr301 = inttoptr i64 %e299 to ptr, !dbg !715
  call void @emit_test_loc(ptr %a.ptr300, ptr %a.ptr301), !dbg !715
  %ctx302 = load i64, ptr %ctx, align 8, !dbg !717
  %xm.ptr303 = inttoptr i64 %ctx302 to ptr, !dbg !717
  %fget304 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr303), !dbg !717
  %ctx305 = load i64, ptr %ctx, align 8, !dbg !717
  %xm.ptr306 = inttoptr i64 %ctx305 to ptr, !dbg !717
  %fget307 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr306), !dbg !717
  %call308 = call i64 @vela_make_fn_type_i64(i64 %fget304, i64 %fget307, i64 2, i64 0), !dbg !717
  %fn_ty309 = alloca i64, align 8, !dbg !717
  store i64 %call308, ptr %fn_ty309, align 8, !dbg !717
    #dbg_declare(ptr %fn_ty309, !597, !DIExpression(), !718)
  %ctx310 = load i64, ptr %ctx, align 8, !dbg !719
  %call311 = call i64 @get_or_declare_fn(i64 %ctx310, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), i64 2), !dbg !719
  %rt312 = alloca i64, align 8, !dbg !719
  store i64 %call311, ptr %rt312, align 8, !dbg !719
    #dbg_declare(ptr %rt312, !598, !DIExpression(), !720)
  %ctx313 = load i64, ptr %ctx, align 8, !dbg !721
  %xm.ptr314 = inttoptr i64 %ctx313 to ptr, !dbg !721
  %fget315 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr314), !dbg !721
  %avals316 = load i64, ptr %avals292, align 8, !dbg !721
  %call317 = call i64 @vela_build_call(i64 %fget315, i64 %call308, i64 %call311, i64 %avals316, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr)), !dbg !721
  ret i64 %call317, !dbg !721

else282:                                          ; preds = %and.merge275
  br label %merge283, !dbg !721

merge283:                                         ; preds = %else282
  %streq318 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !721
  %and.l319 = trunc i64 %streq318 to i1, !dbg !721
  br i1 %and.l319, label %and.rhs320, label %and.merge321, !dbg !721

and.rhs320:                                       ; preds = %merge283
  %eq322 = icmp eq i64 %call5, 1, !dbg !721
  %eq.i64323 = zext i1 %eq322 to i64, !dbg !721
  %and.r324 = trunc i64 %eq.i64323 to i1, !dbg !721
  br label %and.merge321, !dbg !721

and.merge321:                                     ; preds = %and.rhs320, %merge283
  %and325 = phi i64 [ 0, %merge283 ], [ %eq.i64323, %and.rhs320 ], !dbg !721
  %cond326 = trunc i64 %and325 to i1, !dbg !721
  br i1 %cond326, label %then327, label %else328, !dbg !721

then327:                                          ; preds = %and.merge321
  %ctx330 = load i64, ptr %ctx, align 8, !dbg !722
  %idx331 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !722
  %call332 = call i64 @codegen_expr(i64 %ctx330, i64 %idx331), !dbg !722
  %cond333 = alloca i64, align 8, !dbg !722
  store i64 %call332, ptr %cond333, align 8, !dbg !722
    #dbg_declare(ptr %cond333, !599, !DIExpression(), !723)
  %avals334 = alloca i64, align 8, !dbg !724
  %call335 = call i64 @List.new(), !dbg !724
  store i64 %call335, ptr %avals334, align 8, !dbg !724
    #dbg_declare(ptr %avals334, !600, !DIExpression(), !725)
  %avals336 = load i64, ptr %avals334, align 8, !dbg !724
  %call337 = call i64 @List.push(i64 %avals336, i64 %call332), !dbg !724
  %ctx338 = load i64, ptr %ctx, align 8, !dbg !724
  %e339 = load i64, ptr %e, align 8, !dbg !724
  %a.ptr340 = inttoptr i64 %ctx338 to ptr, !dbg !724
  %a.ptr341 = inttoptr i64 %e339 to ptr, !dbg !724
  call void @emit_test_loc(ptr %a.ptr340, ptr %a.ptr341), !dbg !724
  %ctx342 = load i64, ptr %ctx, align 8, !dbg !726
  %xm.ptr343 = inttoptr i64 %ctx342 to ptr, !dbg !726
  %fget344 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr343), !dbg !726
  %ctx345 = load i64, ptr %ctx, align 8, !dbg !726
  %xm.ptr346 = inttoptr i64 %ctx345 to ptr, !dbg !726
  %fget347 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr346), !dbg !726
  %call348 = call i64 @vela_make_fn_type_i64(i64 %fget344, i64 %fget347, i64 1, i64 0), !dbg !726
  %fn_ty349 = alloca i64, align 8, !dbg !726
  store i64 %call348, ptr %fn_ty349, align 8, !dbg !726
    #dbg_declare(ptr %fn_ty349, !601, !DIExpression(), !727)
  %ctx350 = load i64, ptr %ctx, align 8, !dbg !728
  %call351 = call i64 @get_or_declare_fn(i64 %ctx350, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), i64 1), !dbg !728
  %rt352 = alloca i64, align 8, !dbg !728
  store i64 %call351, ptr %rt352, align 8, !dbg !728
    #dbg_declare(ptr %rt352, !602, !DIExpression(), !729)
  %ctx353 = load i64, ptr %ctx, align 8, !dbg !730
  %xm.ptr354 = inttoptr i64 %ctx353 to ptr, !dbg !730
  %fget355 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr354), !dbg !730
  %avals356 = load i64, ptr %avals334, align 8, !dbg !730
  %call357 = call i64 @vela_build_call(i64 %fget355, i64 %call348, i64 %call351, i64 %avals356, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr)), !dbg !730
  ret i64 %call357, !dbg !730

else328:                                          ; preds = %and.merge321
  br label %merge329, !dbg !730

merge329:                                         ; preds = %else328
  %streq358 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !730
  %and.l359 = trunc i64 %streq358 to i1, !dbg !730
  br i1 %and.l359, label %and.rhs360, label %and.merge361, !dbg !730

and.rhs360:                                       ; preds = %merge329
  %eq362 = icmp eq i64 %call5, 2, !dbg !730
  %eq.i64363 = zext i1 %eq362 to i64, !dbg !730
  %and.r364 = trunc i64 %eq.i64363 to i1, !dbg !730
  br label %and.merge361, !dbg !730

and.merge361:                                     ; preds = %and.rhs360, %merge329
  %and365 = phi i64 [ 0, %merge329 ], [ %eq.i64363, %and.rhs360 ], !dbg !730
  %cond366 = trunc i64 %and365 to i1, !dbg !730
  br i1 %cond366, label %then367, label %else368, !dbg !730

then367:                                          ; preds = %and.merge361
  %ctx370 = load i64, ptr %ctx, align 8, !dbg !731
  %idx371 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !731
  %call372 = call i64 @codegen_expr(i64 %ctx370, i64 %idx371), !dbg !731
  %a373 = alloca i64, align 8, !dbg !731
  store i64 %call372, ptr %a373, align 8, !dbg !731
    #dbg_declare(ptr %a373, !603, !DIExpression(), !732)
  %ctx374 = load i64, ptr %ctx, align 8, !dbg !733
  %idx375 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !733
  %call376 = call i64 @codegen_expr(i64 %ctx374, i64 %idx375), !dbg !733
  %b377 = alloca i64, align 8, !dbg !733
  store i64 %call376, ptr %b377, align 8, !dbg !733
    #dbg_declare(ptr %b377, !604, !DIExpression(), !734)
  %avals378 = alloca i64, align 8, !dbg !735
  %call379 = call i64 @List.new(), !dbg !735
  store i64 %call379, ptr %avals378, align 8, !dbg !735
    #dbg_declare(ptr %avals378, !605, !DIExpression(), !736)
  %avals380 = load i64, ptr %avals378, align 8, !dbg !735
  %call381 = call i64 @List.push(i64 %avals380, i64 %call372), !dbg !735
  %avals382 = load i64, ptr %avals378, align 8, !dbg !735
  %call383 = call i64 @List.push(i64 %avals382, i64 %call376), !dbg !735
  %ctx384 = load i64, ptr %ctx, align 8, !dbg !735
  %e385 = load i64, ptr %e, align 8, !dbg !735
  %a.ptr386 = inttoptr i64 %ctx384 to ptr, !dbg !735
  %a.ptr387 = inttoptr i64 %e385 to ptr, !dbg !735
  call void @emit_test_loc(ptr %a.ptr386, ptr %a.ptr387), !dbg !735
  %ctx388 = load i64, ptr %ctx, align 8, !dbg !737
  %call389 = call i64 @get_or_declare_fn(i64 %ctx388, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64), i64 2), !dbg !737
  %rt390 = alloca i64, align 8, !dbg !737
  store i64 %call389, ptr %rt390, align 8, !dbg !737
    #dbg_declare(ptr %rt390, !606, !DIExpression(), !738)
  %call391 = call i64 @abi_is_typed(), !dbg !737
  %ne392 = icmp ne i64 %call391, 0, !dbg !737
  %ne.i64393 = zext i1 %ne392 to i64, !dbg !737
  %cond394 = trunc i64 %ne.i64393 to i1, !dbg !737
  br i1 %cond394, label %then395, label %else396, !dbg !737

else368:                                          ; preds = %and.merge361
  br label %merge369, !dbg !739

merge369:                                         ; preds = %else368
  %streq432 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !739
  %and.l433 = trunc i64 %streq432 to i1, !dbg !739
  br i1 %and.l433, label %and.rhs434, label %and.merge435, !dbg !739

then395:                                          ; preds = %then367
  %ptypes = alloca i64, align 8, !dbg !740
  %call398 = call i64 @List.new(), !dbg !740
  store i64 %call398, ptr %ptypes, align 8, !dbg !740
    #dbg_declare(ptr %ptypes, !607, !DIExpression(), !741)
  %ptypes399 = load i64, ptr %ptypes, align 8, !dbg !740
  %ctx400 = load i64, ptr %ctx, align 8, !dbg !740
  %xm.ptr401 = inttoptr i64 %ctx400 to ptr, !dbg !740
  %fget402 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr401), !dbg !740
  %call403 = call i64 @List.push(i64 %ptypes399, i64 %fget402), !dbg !740
  %ptypes404 = load i64, ptr %ptypes, align 8, !dbg !740
  %ctx405 = load i64, ptr %ctx, align 8, !dbg !740
  %xm.ptr406 = inttoptr i64 %ctx405 to ptr, !dbg !740
  %fget407 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr406), !dbg !740
  %call408 = call i64 @List.push(i64 %ptypes404, i64 %fget407), !dbg !740
  %ctx409 = load i64, ptr %ctx, align 8, !dbg !742
  %xm.ptr410 = inttoptr i64 %ctx409 to ptr, !dbg !742
  %fget411 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr410), !dbg !742
  %ptypes412 = load i64, ptr %ptypes, align 8, !dbg !742
  %call413 = call i64 @vela_make_fn_type_typed(i64 %fget411, i64 %ptypes412, i64 0), !dbg !742
  %ft = alloca i64, align 8, !dbg !742
  store i64 %call413, ptr %ft, align 8, !dbg !742
    #dbg_declare(ptr %ft, !608, !DIExpression(), !743)
  %ctx414 = load i64, ptr %ctx, align 8, !dbg !744
  %xm.ptr415 = inttoptr i64 %ctx414 to ptr, !dbg !744
  %fget416 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr415), !dbg !744
  %avals417 = load i64, ptr %avals378, align 8, !dbg !744
  %call418 = call i64 @vela_build_call(i64 %fget416, i64 %call413, i64 %call389, i64 %avals417, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr)), !dbg !744
  ret i64 %call418, !dbg !744

else396:                                          ; preds = %then367
  br label %merge397, !dbg !744

merge397:                                         ; preds = %else396
  %ctx419 = load i64, ptr %ctx, align 8, !dbg !745
  %xm.ptr420 = inttoptr i64 %ctx419 to ptr, !dbg !745
  %fget421 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr420), !dbg !745
  %ctx422 = load i64, ptr %ctx, align 8, !dbg !745
  %xm.ptr423 = inttoptr i64 %ctx422 to ptr, !dbg !745
  %fget424 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr423), !dbg !745
  %call425 = call i64 @vela_make_fn_type_i64(i64 %fget421, i64 %fget424, i64 2, i64 0), !dbg !745
  %fn_ty426 = alloca i64, align 8, !dbg !745
  store i64 %call425, ptr %fn_ty426, align 8, !dbg !745
    #dbg_declare(ptr %fn_ty426, !609, !DIExpression(), !746)
  %ctx427 = load i64, ptr %ctx, align 8, !dbg !739
  %xm.ptr428 = inttoptr i64 %ctx427 to ptr, !dbg !739
  %fget429 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr428), !dbg !739
  %avals430 = load i64, ptr %avals378, align 8, !dbg !739
  %call431 = call i64 @vela_build_call(i64 %fget429, i64 %call425, i64 %call389, i64 %avals430, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr)), !dbg !739
  ret i64 %call431, !dbg !739

and.rhs434:                                       ; preds = %merge369
  %eq436 = icmp eq i64 %call5, 2, !dbg !739
  %eq.i64437 = zext i1 %eq436 to i64, !dbg !739
  %and.r438 = trunc i64 %eq.i64437 to i1, !dbg !739
  br label %and.merge435, !dbg !739

and.merge435:                                     ; preds = %and.rhs434, %merge369
  %and439 = phi i64 [ 0, %merge369 ], [ %eq.i64437, %and.rhs434 ], !dbg !739
  %cond440 = trunc i64 %and439 to i1, !dbg !739
  br i1 %cond440, label %then441, label %else442, !dbg !739

then441:                                          ; preds = %and.merge435
  %ctx444 = load i64, ptr %ctx, align 8, !dbg !747
  %idx445 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !747
  %call446 = call i64 @codegen_expr(i64 %ctx444, i64 %idx445), !dbg !747
  %a447 = alloca i64, align 8, !dbg !747
  store i64 %call446, ptr %a447, align 8, !dbg !747
    #dbg_declare(ptr %a447, !610, !DIExpression(), !748)
  %ctx448 = load i64, ptr %ctx, align 8, !dbg !749
  %idx449 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !749
  %call450 = call i64 @codegen_expr(i64 %ctx448, i64 %idx449), !dbg !749
  %b451 = alloca i64, align 8, !dbg !749
  store i64 %call450, ptr %b451, align 8, !dbg !749
    #dbg_declare(ptr %b451, !611, !DIExpression(), !750)
  %avals452 = alloca i64, align 8, !dbg !751
  %call453 = call i64 @List.new(), !dbg !751
  store i64 %call453, ptr %avals452, align 8, !dbg !751
    #dbg_declare(ptr %avals452, !612, !DIExpression(), !752)
  %avals454 = load i64, ptr %avals452, align 8, !dbg !751
  %call455 = call i64 @List.push(i64 %avals454, i64 %call446), !dbg !751
  %avals456 = load i64, ptr %avals452, align 8, !dbg !751
  %call457 = call i64 @List.push(i64 %avals456, i64 %call450), !dbg !751
  %ctx458 = load i64, ptr %ctx, align 8, !dbg !751
  %e459 = load i64, ptr %e, align 8, !dbg !751
  %a.ptr460 = inttoptr i64 %ctx458 to ptr, !dbg !751
  %a.ptr461 = inttoptr i64 %e459 to ptr, !dbg !751
  call void @emit_test_loc(ptr %a.ptr460, ptr %a.ptr461), !dbg !751
  %ctx462 = load i64, ptr %ctx, align 8, !dbg !753
  %xm.ptr463 = inttoptr i64 %ctx462 to ptr, !dbg !753
  %fget464 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr463), !dbg !753
  %ctx465 = load i64, ptr %ctx, align 8, !dbg !753
  %xm.ptr466 = inttoptr i64 %ctx465 to ptr, !dbg !753
  %fget467 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr466), !dbg !753
  %call468 = call i64 @vela_make_fn_type_i64(i64 %fget464, i64 %fget467, i64 2, i64 0), !dbg !753
  %fn_ty469 = alloca i64, align 8, !dbg !753
  store i64 %call468, ptr %fn_ty469, align 8, !dbg !753
    #dbg_declare(ptr %fn_ty469, !613, !DIExpression(), !754)
  %ctx470 = load i64, ptr %ctx, align 8, !dbg !755
  %call471 = call i64 @get_or_declare_fn(i64 %ctx470, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64), i64 2), !dbg !755
  %rt472 = alloca i64, align 8, !dbg !755
  store i64 %call471, ptr %rt472, align 8, !dbg !755
    #dbg_declare(ptr %rt472, !614, !DIExpression(), !756)
  %ctx473 = load i64, ptr %ctx, align 8, !dbg !757
  %xm.ptr474 = inttoptr i64 %ctx473 to ptr, !dbg !757
  %fget475 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr474), !dbg !757
  %avals476 = load i64, ptr %avals452, align 8, !dbg !757
  %call477 = call i64 @vela_build_call(i64 %fget475, i64 %call468, i64 %call471, i64 %avals476, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr)), !dbg !757
  ret i64 %call477, !dbg !757

else442:                                          ; preds = %and.merge435
  br label %merge443, !dbg !757

merge443:                                         ; preds = %else442
  %streq478 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !757
  %and.l479 = trunc i64 %streq478 to i1, !dbg !757
  br i1 %and.l479, label %and.rhs480, label %and.merge481, !dbg !757

and.rhs480:                                       ; preds = %merge443
  %eq482 = icmp eq i64 %call5, 2, !dbg !757
  %eq.i64483 = zext i1 %eq482 to i64, !dbg !757
  %and.r484 = trunc i64 %eq.i64483 to i1, !dbg !757
  br label %and.merge481, !dbg !757

and.merge481:                                     ; preds = %and.rhs480, %merge443
  %and485 = phi i64 [ 0, %merge443 ], [ %eq.i64483, %and.rhs480 ], !dbg !757
  %cond486 = trunc i64 %and485 to i1, !dbg !757
  br i1 %cond486, label %then487, label %else488, !dbg !757

then487:                                          ; preds = %and.merge481
  %ctx490 = load i64, ptr %ctx, align 8, !dbg !758
  %idx491 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !758
  %call492 = call i64 @codegen_expr(i64 %ctx490, i64 %idx491), !dbg !758
  %a493 = alloca i64, align 8, !dbg !758
  store i64 %call492, ptr %a493, align 8, !dbg !758
    #dbg_declare(ptr %a493, !615, !DIExpression(), !759)
  %ctx494 = load i64, ptr %ctx, align 8, !dbg !760
  %idx495 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !760
  %call496 = call i64 @codegen_expr(i64 %ctx494, i64 %idx495), !dbg !760
  %b497 = alloca i64, align 8, !dbg !760
  store i64 %call496, ptr %b497, align 8, !dbg !760
    #dbg_declare(ptr %b497, !616, !DIExpression(), !761)
  %avals498 = alloca i64, align 8, !dbg !762
  %call499 = call i64 @List.new(), !dbg !762
  store i64 %call499, ptr %avals498, align 8, !dbg !762
    #dbg_declare(ptr %avals498, !617, !DIExpression(), !763)
  %avals500 = load i64, ptr %avals498, align 8, !dbg !762
  %call501 = call i64 @List.push(i64 %avals500, i64 %call492), !dbg !762
  %avals502 = load i64, ptr %avals498, align 8, !dbg !762
  %call503 = call i64 @List.push(i64 %avals502, i64 %call496), !dbg !762
  %ctx504 = load i64, ptr %ctx, align 8, !dbg !762
  %e505 = load i64, ptr %e, align 8, !dbg !762
  %a.ptr506 = inttoptr i64 %ctx504 to ptr, !dbg !762
  %a.ptr507 = inttoptr i64 %e505 to ptr, !dbg !762
  call void @emit_test_loc(ptr %a.ptr506, ptr %a.ptr507), !dbg !762
  %ctx508 = load i64, ptr %ctx, align 8, !dbg !764
  %xm.ptr509 = inttoptr i64 %ctx508 to ptr, !dbg !764
  %fget510 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr509), !dbg !764
  %ctx511 = load i64, ptr %ctx, align 8, !dbg !764
  %xm.ptr512 = inttoptr i64 %ctx511 to ptr, !dbg !764
  %fget513 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr512), !dbg !764
  %call514 = call i64 @vela_make_fn_type_i64(i64 %fget510, i64 %fget513, i64 2, i64 0), !dbg !764
  %fn_ty515 = alloca i64, align 8, !dbg !764
  store i64 %call514, ptr %fn_ty515, align 8, !dbg !764
    #dbg_declare(ptr %fn_ty515, !618, !DIExpression(), !765)
  %ctx516 = load i64, ptr %ctx, align 8, !dbg !766
  %call517 = call i64 @get_or_declare_fn(i64 %ctx516, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), i64 2), !dbg !766
  %rt518 = alloca i64, align 8, !dbg !766
  store i64 %call517, ptr %rt518, align 8, !dbg !766
    #dbg_declare(ptr %rt518, !619, !DIExpression(), !767)
  %ctx519 = load i64, ptr %ctx, align 8, !dbg !768
  %xm.ptr520 = inttoptr i64 %ctx519 to ptr, !dbg !768
  %fget521 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr520), !dbg !768
  %avals522 = load i64, ptr %avals498, align 8, !dbg !768
  %call523 = call i64 @vela_build_call(i64 %fget521, i64 %call514, i64 %call517, i64 %avals522, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64) to ptr)), !dbg !768
  ret i64 %call523, !dbg !768

else488:                                          ; preds = %and.merge481
  br label %merge489, !dbg !768

merge489:                                         ; preds = %else488
  %streq524 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !768
  %and.l525 = trunc i64 %streq524 to i1, !dbg !768
  br i1 %and.l525, label %and.rhs526, label %and.merge527, !dbg !768

and.rhs526:                                       ; preds = %merge489
  %eq528 = icmp eq i64 %call5, 2, !dbg !768
  %eq.i64529 = zext i1 %eq528 to i64, !dbg !768
  %and.r530 = trunc i64 %eq.i64529 to i1, !dbg !768
  br label %and.merge527, !dbg !768

and.merge527:                                     ; preds = %and.rhs526, %merge489
  %and531 = phi i64 [ 0, %merge489 ], [ %eq.i64529, %and.rhs526 ], !dbg !768
  %cond532 = trunc i64 %and531 to i1, !dbg !768
  br i1 %cond532, label %then533, label %else534, !dbg !768

then533:                                          ; preds = %and.merge527
  %ctx536 = load i64, ptr %ctx, align 8, !dbg !769
  %idx537 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !769
  %call538 = call i64 @codegen_expr(i64 %ctx536, i64 %idx537), !dbg !769
  %a539 = alloca i64, align 8, !dbg !769
  store i64 %call538, ptr %a539, align 8, !dbg !769
    #dbg_declare(ptr %a539, !620, !DIExpression(), !770)
  %ctx540 = load i64, ptr %ctx, align 8, !dbg !771
  %idx541 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !771
  %call542 = call i64 @codegen_expr(i64 %ctx540, i64 %idx541), !dbg !771
  %b543 = alloca i64, align 8, !dbg !771
  store i64 %call542, ptr %b543, align 8, !dbg !771
    #dbg_declare(ptr %b543, !621, !DIExpression(), !772)
  %avals544 = alloca i64, align 8, !dbg !773
  %call545 = call i64 @List.new(), !dbg !773
  store i64 %call545, ptr %avals544, align 8, !dbg !773
    #dbg_declare(ptr %avals544, !622, !DIExpression(), !774)
  %avals546 = load i64, ptr %avals544, align 8, !dbg !773
  %call547 = call i64 @List.push(i64 %avals546, i64 %call538), !dbg !773
  %avals548 = load i64, ptr %avals544, align 8, !dbg !773
  %call549 = call i64 @List.push(i64 %avals548, i64 %call542), !dbg !773
  %ctx550 = load i64, ptr %ctx, align 8, !dbg !773
  %e551 = load i64, ptr %e, align 8, !dbg !773
  %a.ptr552 = inttoptr i64 %ctx550 to ptr, !dbg !773
  %a.ptr553 = inttoptr i64 %e551 to ptr, !dbg !773
  call void @emit_test_loc(ptr %a.ptr552, ptr %a.ptr553), !dbg !773
  %ctx554 = load i64, ptr %ctx, align 8, !dbg !775
  %xm.ptr555 = inttoptr i64 %ctx554 to ptr, !dbg !775
  %fget556 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr555), !dbg !775
  %ctx557 = load i64, ptr %ctx, align 8, !dbg !775
  %xm.ptr558 = inttoptr i64 %ctx557 to ptr, !dbg !775
  %fget559 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr558), !dbg !775
  %call560 = call i64 @vela_make_fn_type_i64(i64 %fget556, i64 %fget559, i64 2, i64 0), !dbg !775
  %fn_ty561 = alloca i64, align 8, !dbg !775
  store i64 %call560, ptr %fn_ty561, align 8, !dbg !775
    #dbg_declare(ptr %fn_ty561, !623, !DIExpression(), !776)
  %ctx562 = load i64, ptr %ctx, align 8, !dbg !777
  %call563 = call i64 @get_or_declare_fn(i64 %ctx562, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64), i64 2), !dbg !777
  %rt564 = alloca i64, align 8, !dbg !777
  store i64 %call563, ptr %rt564, align 8, !dbg !777
    #dbg_declare(ptr %rt564, !624, !DIExpression(), !778)
  %ctx565 = load i64, ptr %ctx, align 8, !dbg !779
  %xm.ptr566 = inttoptr i64 %ctx565 to ptr, !dbg !779
  %fget567 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr566), !dbg !779
  %avals568 = load i64, ptr %avals544, align 8, !dbg !779
  %call569 = call i64 @vela_build_call(i64 %fget567, i64 %call560, i64 %call563, i64 %avals568, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64) to ptr)), !dbg !779
  ret i64 %call569, !dbg !779

else534:                                          ; preds = %and.merge527
  br label %merge535, !dbg !779

merge535:                                         ; preds = %else534
  %streq570 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !779
  %and.l571 = trunc i64 %streq570 to i1, !dbg !779
  br i1 %and.l571, label %and.rhs572, label %and.merge573, !dbg !779

and.rhs572:                                       ; preds = %merge535
  %eq574 = icmp eq i64 %call5, 2, !dbg !779
  %eq.i64575 = zext i1 %eq574 to i64, !dbg !779
  %and.r576 = trunc i64 %eq.i64575 to i1, !dbg !779
  br label %and.merge573, !dbg !779

and.merge573:                                     ; preds = %and.rhs572, %merge535
  %and577 = phi i64 [ 0, %merge535 ], [ %eq.i64575, %and.rhs572 ], !dbg !779
  %cond578 = trunc i64 %and577 to i1, !dbg !779
  br i1 %cond578, label %then579, label %else580, !dbg !779

then579:                                          ; preds = %and.merge573
  %ctx582 = load i64, ptr %ctx, align 8, !dbg !780
  %idx583 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !780
  %call584 = call i64 @codegen_expr(i64 %ctx582, i64 %idx583), !dbg !780
  %a585 = alloca i64, align 8, !dbg !780
  store i64 %call584, ptr %a585, align 8, !dbg !780
    #dbg_declare(ptr %a585, !625, !DIExpression(), !781)
  %ctx586 = load i64, ptr %ctx, align 8, !dbg !782
  %idx587 = call i64 @List.__index(i64 %fget4, i64 1), !dbg !782
  %call588 = call i64 @codegen_expr(i64 %ctx586, i64 %idx587), !dbg !782
  %b589 = alloca i64, align 8, !dbg !782
  store i64 %call588, ptr %b589, align 8, !dbg !782
    #dbg_declare(ptr %b589, !626, !DIExpression(), !783)
  %avals590 = alloca i64, align 8, !dbg !784
  %call591 = call i64 @List.new(), !dbg !784
  store i64 %call591, ptr %avals590, align 8, !dbg !784
    #dbg_declare(ptr %avals590, !627, !DIExpression(), !785)
  %avals592 = load i64, ptr %avals590, align 8, !dbg !784
  %call593 = call i64 @List.push(i64 %avals592, i64 %call584), !dbg !784
  %avals594 = load i64, ptr %avals590, align 8, !dbg !784
  %call595 = call i64 @List.push(i64 %avals594, i64 %call588), !dbg !784
  %ctx596 = load i64, ptr %ctx, align 8, !dbg !784
  %e597 = load i64, ptr %e, align 8, !dbg !784
  %a.ptr598 = inttoptr i64 %ctx596 to ptr, !dbg !784
  %a.ptr599 = inttoptr i64 %e597 to ptr, !dbg !784
  call void @emit_test_loc(ptr %a.ptr598, ptr %a.ptr599), !dbg !784
  %ctx600 = load i64, ptr %ctx, align 8, !dbg !786
  %xm.ptr601 = inttoptr i64 %ctx600 to ptr, !dbg !786
  %fget602 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr601), !dbg !786
  %ctx603 = load i64, ptr %ctx, align 8, !dbg !786
  %xm.ptr604 = inttoptr i64 %ctx603 to ptr, !dbg !786
  %fget605 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr604), !dbg !786
  %call606 = call i64 @vela_make_fn_type_i64(i64 %fget602, i64 %fget605, i64 2, i64 0), !dbg !786
  %fn_ty607 = alloca i64, align 8, !dbg !786
  store i64 %call606, ptr %fn_ty607, align 8, !dbg !786
    #dbg_declare(ptr %fn_ty607, !628, !DIExpression(), !787)
  %ctx608 = load i64, ptr %ctx, align 8, !dbg !788
  %call609 = call i64 @get_or_declare_fn(i64 %ctx608, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64), i64 2), !dbg !788
  %rt610 = alloca i64, align 8, !dbg !788
  store i64 %call609, ptr %rt610, align 8, !dbg !788
    #dbg_declare(ptr %rt610, !629, !DIExpression(), !789)
  %ctx611 = load i64, ptr %ctx, align 8, !dbg !790
  %xm.ptr612 = inttoptr i64 %ctx611 to ptr, !dbg !790
  %fget613 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr612), !dbg !790
  %avals614 = load i64, ptr %avals590, align 8, !dbg !790
  %call615 = call i64 @vela_build_call(i64 %fget613, i64 %call606, i64 %call609, i64 %avals614, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64) to ptr)), !dbg !790
  ret i64 %call615, !dbg !790

else580:                                          ; preds = %and.merge573
  br label %merge581, !dbg !790

merge581:                                         ; preds = %else580
  %streq616 = call i64 @str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !790
  %and.l617 = trunc i64 %streq616 to i1, !dbg !790
  br i1 %and.l617, label %and.rhs618, label %and.merge619, !dbg !790

and.rhs618:                                       ; preds = %merge581
  %eq620 = icmp eq i64 %call5, 1, !dbg !790
  %eq.i64621 = zext i1 %eq620 to i64, !dbg !790
  %and.r622 = trunc i64 %eq.i64621 to i1, !dbg !790
  br label %and.merge619, !dbg !790

and.merge619:                                     ; preds = %and.rhs618, %merge581
  %and623 = phi i64 [ 0, %merge581 ], [ %eq.i64621, %and.rhs618 ], !dbg !790
  %cond624 = trunc i64 %and623 to i1, !dbg !790
  br i1 %cond624, label %then625, label %else626, !dbg !790

then625:                                          ; preds = %and.merge619
  %ctx628 = load i64, ptr %ctx, align 8, !dbg !791
  %idx629 = call i64 @List.__index(i64 %fget4, i64 0), !dbg !791
  %call630 = call i64 @codegen_expr(i64 %ctx628, i64 %idx629), !dbg !791
  %msg = alloca i64, align 8, !dbg !791
  store i64 %call630, ptr %msg, align 8, !dbg !791
    #dbg_declare(ptr %msg, !630, !DIExpression(), !792)
  %avals631 = alloca i64, align 8, !dbg !793
  %call632 = call i64 @List.new(), !dbg !793
  store i64 %call632, ptr %avals631, align 8, !dbg !793
    #dbg_declare(ptr %avals631, !631, !DIExpression(), !794)
  %avals633 = load i64, ptr %avals631, align 8, !dbg !793
  %call634 = call i64 @List.push(i64 %avals633, i64 %call630), !dbg !793
  %ctx635 = load i64, ptr %ctx, align 8, !dbg !793
  %e636 = load i64, ptr %e, align 8, !dbg !793
  %a.ptr637 = inttoptr i64 %ctx635 to ptr, !dbg !793
  %a.ptr638 = inttoptr i64 %e636 to ptr, !dbg !793
  call void @emit_test_loc(ptr %a.ptr637, ptr %a.ptr638), !dbg !793
  %ctx639 = load i64, ptr %ctx, align 8, !dbg !795
  %call640 = call i64 @get_or_declare_fn(i64 %ctx639, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64), i64 1), !dbg !795
  %rt641 = alloca i64, align 8, !dbg !795
  store i64 %call640, ptr %rt641, align 8, !dbg !795
    #dbg_declare(ptr %rt641, !632, !DIExpression(), !796)
  %call642 = call i64 @abi_is_typed(), !dbg !795
  %ne643 = icmp ne i64 %call642, 0, !dbg !795
  %ne.i64644 = zext i1 %ne643 to i64, !dbg !795
  %cond645 = trunc i64 %ne.i64644 to i1, !dbg !795
  br i1 %cond645, label %then646, label %else647, !dbg !795

else626:                                          ; preds = %and.merge619
  br label %merge627, !dbg !797

merge627:                                         ; preds = %else626
  ret i64 -2, !dbg !646

then646:                                          ; preds = %then625
  %ptypes649 = alloca i64, align 8, !dbg !798
  %call650 = call i64 @List.new(), !dbg !798
  store i64 %call650, ptr %ptypes649, align 8, !dbg !798
    #dbg_declare(ptr %ptypes649, !633, !DIExpression(), !799)
  %ptypes651 = load i64, ptr %ptypes649, align 8, !dbg !798
  %ctx652 = load i64, ptr %ctx, align 8, !dbg !798
  %xm.ptr653 = inttoptr i64 %ctx652 to ptr, !dbg !798
  %fget654 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr653), !dbg !798
  %call655 = call i64 @List.push(i64 %ptypes651, i64 %fget654), !dbg !798
  %ctx656 = load i64, ptr %ctx, align 8, !dbg !800
  %xm.ptr657 = inttoptr i64 %ctx656 to ptr, !dbg !800
  %fget658 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr657), !dbg !800
  %ptypes659 = load i64, ptr %ptypes649, align 8, !dbg !800
  %call660 = call i64 @vela_make_fn_type_typed(i64 %fget658, i64 %ptypes659, i64 0), !dbg !800
  %ft661 = alloca i64, align 8, !dbg !800
  store i64 %call660, ptr %ft661, align 8, !dbg !800
    #dbg_declare(ptr %ft661, !634, !DIExpression(), !801)
  %ctx662 = load i64, ptr %ctx, align 8, !dbg !802
  %xm.ptr663 = inttoptr i64 %ctx662 to ptr, !dbg !802
  %fget664 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr663), !dbg !802
  %avals665 = load i64, ptr %avals631, align 8, !dbg !802
  %call666 = call i64 @vela_build_call(i64 %fget664, i64 %call660, i64 %call640, i64 %avals665, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64) to ptr)), !dbg !802
  ret i64 %call666, !dbg !802

else647:                                          ; preds = %then625
  br label %merge648, !dbg !802

merge648:                                         ; preds = %else647
  %ctx667 = load i64, ptr %ctx, align 8, !dbg !803
  %xm.ptr668 = inttoptr i64 %ctx667 to ptr, !dbg !803
  %fget669 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr668), !dbg !803
  %ctx670 = load i64, ptr %ctx, align 8, !dbg !803
  %xm.ptr671 = inttoptr i64 %ctx670 to ptr, !dbg !803
  %fget672 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr671), !dbg !803
  %call673 = call i64 @vela_make_fn_type_i64(i64 %fget669, i64 %fget672, i64 1, i64 0), !dbg !803
  %fn_ty674 = alloca i64, align 8, !dbg !803
  store i64 %call673, ptr %fn_ty674, align 8, !dbg !803
    #dbg_declare(ptr %fn_ty674, !635, !DIExpression(), !804)
  %ctx675 = load i64, ptr %ctx, align 8, !dbg !797
  %xm.ptr676 = inttoptr i64 %ctx675 to ptr, !dbg !797
  %fget677 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr676), !dbg !797
  %avals678 = load i64, ptr %avals631, align 8, !dbg !797
  %call679 = call i64 @vela_build_call(i64 %fget677, i64 %call673, i64 %call640, i64 %avals678, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64) to ptr)), !dbg !797
  ret i64 %call679, !dbg !797

match.arm680:                                     ; preds = %match.next
  ret i64 -2, !dbg !638
}

declare i64 @expr_is_string(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_match.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_match", linkageName: "codegen_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77}
!6 = !DILocalVariable(name: "subject", scope: !2, file: !1, line: 107, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fn_val", scope: !2, file: !1, line: 108, type: !7)
!9 = !DILocalVariable(name: "b", scope: !2, file: !1, line: 109, type: !7)
!10 = !DILocalVariable(name: "arms", scope: !2, file: !1, line: 111, type: !7)
!11 = !DILocalVariable(name: "arm_count", scope: !2, file: !1, line: 112, type: !7)
!12 = !DILocalVariable(name: "result_ptr", scope: !2, file: !1, line: 115, type: !7)
!13 = !DILocalVariable(name: "match_enum_type", scope: !2, file: !1, line: 123, type: !7)
!14 = !DILocalVariable(name: "scan_arm", scope: !2, file: !1, line: 126, type: !7)
!15 = !DILocalVariable(name: "scan_pat", scope: !2, file: !1, line: 127, type: !7)
!16 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 156, type: !7)
!17 = !DILocalVariable(name: "is_payload_enum", scope: !2, file: !1, line: 157, type: !7)
!18 = !DILocalVariable(name: "enum_ty", scope: !2, file: !1, line: 160, type: !7)
!19 = !DILocalVariable(name: "ename", scope: !2, file: !1, line: 163, type: !7)
!20 = !DILocalVariable(name: "etypes", scope: !2, file: !1, line: 164, type: !7)
!21 = !DILocalVariable(name: "zero_val", scope: !2, file: !1, line: 176, type: !7)
!22 = !DILocalVariable(name: "is_null", scope: !2, file: !1, line: 177, type: !7)
!23 = !DILocalVariable(name: "gep_bb", scope: !2, file: !1, line: 178, type: !7)
!24 = !DILocalVariable(name: "null_bb", scope: !2, file: !1, line: 179, type: !7)
!25 = !DILocalVariable(name: "done_bb", scope: !2, file: !1, line: 180, type: !7)
!26 = !DILocalVariable(name: "subject_ptr", scope: !2, file: !1, line: 185, type: !7)
!27 = !DILocalVariable(name: "tag_gep", scope: !2, file: !1, line: 186, type: !7)
!28 = !DILocalVariable(name: "tag_i8", scope: !2, file: !1, line: 187, type: !7)
!29 = !DILocalVariable(name: "tag_from_gep", scope: !2, file: !1, line: 188, type: !7)
!30 = !DILocalVariable(name: "mask_val", scope: !2, file: !1, line: 193, type: !7)
!31 = !DILocalVariable(name: "tag_from_mask", scope: !2, file: !1, line: 194, type: !7)
!32 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 203, type: !7)
!33 = !DILocalVariable(name: "mask", scope: !2, file: !1, line: 208, type: !7)
!34 = !DILocalVariable(name: "merge_bb", scope: !2, file: !1, line: 212, type: !7)
!35 = !DILocalVariable(name: "done", scope: !2, file: !1, line: 214, type: !7)
!36 = !DILocalVariable(name: "arm", scope: !2, file: !1, line: 217, type: !7)
!37 = !DILocalVariable(name: "pat", scope: !2, file: !1, line: 218, type: !7)
!38 = !DILocalVariable(name: "arm_body", scope: !2, file: !1, line: 219, type: !7)
!39 = !DILocalVariable(name: "is_wildcard", scope: !2, file: !1, line: 222, type: !7)
!40 = !DILocalVariable(name: "arm_tag_val", scope: !2, file: !1, line: 223, type: !7)
!41 = !DILocalVariable(name: "has_payload", scope: !2, file: !1, line: 224, type: !7)
!42 = !DILocalVariable(name: "payload_name", scope: !2, file: !1, line: 225, type: !7)
!43 = !DILocalVariable(name: "pat_enum_type", scope: !2, file: !1, line: 226, type: !7)
!44 = !DILocalVariable(name: "pat_variant_name", scope: !2, file: !1, line: 227, type: !7)
!45 = !DILocalVariable(name: "vname", scope: !2, file: !1, line: 239, type: !7)
!46 = !DILocalVariable(name: "tname", scope: !2, file: !1, line: 242, type: !7)
!47 = !DILocalVariable(name: "call_args", scope: !2, file: !1, line: 252, type: !7)
!48 = !DILocalVariable(name: "vname", scope: !2, file: !1, line: 265, type: !7)
!49 = !DILocalVariable(name: "tname", scope: !2, file: !1, line: 268, type: !7)
!50 = !DILocalVariable(name: "body_bb", scope: !2, file: !1, line: 278, type: !7)
!51 = !DILocalVariable(name: "next_check", scope: !2, file: !1, line: 279, type: !7)
!52 = !DILocalVariable(name: "tag_const", scope: !2, file: !1, line: 285, type: !7)
!53 = !DILocalVariable(name: "ctor_name", scope: !2, file: !1, line: 289, type: !7)
!54 = !DILocalVariable(name: "pvn", scope: !2, file: !1, line: 294, type: !7)
!55 = !DILocalVariable(name: "pvn", scope: !2, file: !1, line: 306, type: !7)
!56 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 319, type: !7)
!57 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 320, type: !7)
!58 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 321, type: !7)
!59 = !DILocalVariable(name: "ctor_result", scope: !2, file: !1, line: 322, type: !7)
!60 = !DILocalVariable(name: "c_enum_ty", scope: !2, file: !1, line: 323, type: !7)
!61 = !DILocalVariable(name: "ctag_gep", scope: !2, file: !1, line: 324, type: !7)
!62 = !DILocalVariable(name: "ctag_i8", scope: !2, file: !1, line: 325, type: !7)
!63 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 328, type: !7)
!64 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 329, type: !7)
!65 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 330, type: !7)
!66 = !DILocalVariable(name: "cmp", scope: !2, file: !1, line: 339, type: !7)
!67 = !DILocalVariable(name: "e_ty", scope: !2, file: !1, line: 355, type: !7)
!68 = !DILocalVariable(name: "subj_ptr", scope: !2, file: !1, line: 357, type: !7)
!69 = !DILocalVariable(name: "pay_gep", scope: !2, file: !1, line: 358, type: !7)
!70 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 359, type: !7)
!71 = !DILocalVariable(name: "pt", scope: !2, file: !1, line: 360, type: !7)
!72 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 364, type: !7)
!73 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 365, type: !7)
!74 = !DILocalVariable(name: "pt", scope: !2, file: !1, line: 366, type: !7)
!75 = !DILocalVariable(name: "body_val", scope: !2, file: !1, line: 371, type: !7)
!76 = !DILocalVariable(name: "exit_bb", scope: !2, file: !1, line: 372, type: !7)
!77 = !DILocalVariable(name: "has_term", scope: !2, file: !1, line: 373, type: !7)
!78 = !DILocation(line: 107, column: 5, scope: !2)
!79 = !DILocation(line: 107, scope: !2)
!80 = !DILocation(line: 108, column: 5, scope: !2)
!81 = !DILocation(line: 108, scope: !2)
!82 = !DILocation(line: 109, column: 5, scope: !2)
!83 = !DILocation(line: 109, scope: !2)
!84 = !DILocation(line: 111, column: 5, scope: !2)
!85 = !DILocation(line: 111, scope: !2)
!86 = !DILocation(line: 112, column: 5, scope: !2)
!87 = !DILocation(line: 112, scope: !2)
!88 = !DILocation(line: 115, column: 5, scope: !2)
!89 = !DILocation(line: 115, scope: !2)
!90 = !DILocation(line: 119, column: 9, scope: !2)
!91 = !DILocation(line: 123, column: 5, scope: !2)
!92 = !DILocation(line: 123, scope: !2)
!93 = !DILocation(line: 124, column: 5, scope: !2)
!94 = !DILocation(line: 145, column: 45, scope: !2)
!95 = !DILocation(line: 156, column: 5, scope: !2)
!96 = !DILocation(line: 156, scope: !2)
!97 = !DILocation(line: 157, column: 5, scope: !2)
!98 = !DILocation(line: 157, scope: !2)
!99 = !DILocation(line: 126, column: 13, scope: !2)
!100 = !DILocation(line: 126, scope: !2)
!101 = !DILocation(line: 127, column: 13, scope: !2)
!102 = !DILocation(line: 127, scope: !2)
!103 = !DILocation(line: 134, column: 53, scope: !2)
!104 = !DILocation(line: 160, column: 9, scope: !2)
!105 = !DILocation(line: 160, scope: !2)
!106 = !DILocation(line: 208, column: 9, scope: !2)
!107 = !DILocation(line: 208, scope: !2)
!108 = !DILocation(line: 209, column: 13, scope: !2)
!109 = !DILocation(line: 212, column: 5, scope: !2)
!110 = !DILocation(line: 212, scope: !2)
!111 = !DILocation(line: 214, column: 5, scope: !2)
!112 = !DILocation(line: 214, scope: !2)
!113 = !DILocation(line: 215, column: 5, scope: !2)
!114 = !DILocation(line: 163, column: 13, scope: !2)
!115 = !DILocation(line: 163, scope: !2)
!116 = !DILocation(line: 164, column: 13, scope: !2)
!117 = !DILocation(line: 164, scope: !2)
!118 = !DILocation(line: 167, column: 21, scope: !2)
!119 = !DILocation(line: 171, column: 29, scope: !2)
!120 = !DILocation(line: 176, column: 13, scope: !2)
!121 = !DILocation(line: 176, scope: !2)
!122 = !DILocation(line: 177, column: 13, scope: !2)
!123 = !DILocation(line: 177, scope: !2)
!124 = !DILocation(line: 178, column: 13, scope: !2)
!125 = !DILocation(line: 178, scope: !2)
!126 = !DILocation(line: 179, column: 13, scope: !2)
!127 = !DILocation(line: 179, scope: !2)
!128 = !DILocation(line: 180, column: 13, scope: !2)
!129 = !DILocation(line: 180, scope: !2)
!130 = !DILocation(line: 185, column: 13, scope: !2)
!131 = !DILocation(line: 185, scope: !2)
!132 = !DILocation(line: 186, column: 13, scope: !2)
!133 = !DILocation(line: 186, scope: !2)
!134 = !DILocation(line: 187, column: 13, scope: !2)
!135 = !DILocation(line: 187, scope: !2)
!136 = !DILocation(line: 188, column: 13, scope: !2)
!137 = !DILocation(line: 188, scope: !2)
!138 = !DILocation(line: 193, column: 13, scope: !2)
!139 = !DILocation(line: 193, scope: !2)
!140 = !DILocation(line: 194, column: 13, scope: !2)
!141 = !DILocation(line: 194, scope: !2)
!142 = !DILocation(line: 199, column: 17, scope: !2)
!143 = !DILocation(line: 203, column: 13, scope: !2)
!144 = !DILocation(line: 203, scope: !2)
!145 = !DILocation(line: 204, column: 17, scope: !2)
!146 = !DILocation(line: 386, column: 22, scope: !2)
!147 = !DILocation(line: 396, column: 5, scope: !2)
!148 = !DILocation(line: 217, column: 13, scope: !2)
!149 = !DILocation(line: 217, scope: !2)
!150 = !DILocation(line: 218, column: 13, scope: !2)
!151 = !DILocation(line: 218, scope: !2)
!152 = !DILocation(line: 219, column: 13, scope: !2)
!153 = !DILocation(line: 219, scope: !2)
!154 = !DILocation(line: 222, column: 13, scope: !2)
!155 = !DILocation(line: 222, scope: !2)
!156 = !DILocation(line: 223, column: 13, scope: !2)
!157 = !DILocation(line: 223, scope: !2)
!158 = !DILocation(line: 224, column: 13, scope: !2)
!159 = !DILocation(line: 224, scope: !2)
!160 = !DILocation(line: 225, column: 13, scope: !2)
!161 = !DILocation(line: 225, scope: !2)
!162 = !DILocation(line: 226, column: 13, scope: !2)
!163 = !DILocation(line: 226, scope: !2)
!164 = !DILocation(line: 227, column: 13, scope: !2)
!165 = !DILocation(line: 227, scope: !2)
!166 = !DILocation(line: 274, column: 36, scope: !2)
!167 = !DILocation(line: 278, column: 13, scope: !2)
!168 = !DILocation(line: 278, scope: !2)
!169 = !DILocation(line: 279, column: 13, scope: !2)
!170 = !DILocation(line: 279, scope: !2)
!171 = !DILocation(line: 232, column: 37, scope: !2)
!172 = !DILocation(line: 257, column: 45, scope: !2)
!173 = !DILocation(line: 245, column: 54, scope: !2)
!174 = !DILocation(line: 252, column: 21, scope: !2)
!175 = !DILocation(line: 252, scope: !2)
!176 = !DILocation(line: 239, column: 29, scope: !2)
!177 = !DILocation(line: 239, scope: !2)
!178 = !DILocation(line: 242, column: 37, scope: !2)
!179 = !DILocation(line: 242, scope: !2)
!180 = !DILocation(line: 243, column: 49, scope: !2)
!181 = !DILocation(line: 244, column: 51, scope: !2)
!182 = !DILocation(line: 256, column: 46, scope: !2)
!183 = !DILocation(line: 265, column: 21, scope: !2)
!184 = !DILocation(line: 265, scope: !2)
!185 = !DILocation(line: 269, column: 41, scope: !2)
!186 = !DILocation(line: 268, column: 29, scope: !2)
!187 = !DILocation(line: 268, scope: !2)
!188 = !DILocation(line: 285, column: 17, scope: !2)
!189 = !DILocation(line: 285, scope: !2)
!190 = !DILocation(line: 341, column: 32, scope: !2)
!191 = !DILocation(line: 289, column: 21, scope: !2)
!192 = !DILocation(line: 289, scope: !2)
!193 = !DILocation(line: 337, column: 31, scope: !2)
!194 = !DILocation(line: 339, column: 17, scope: !2)
!195 = !DILocation(line: 339, scope: !2)
!196 = !DILocation(line: 309, column: 47, scope: !2)
!197 = !DILocation(line: 297, column: 55, scope: !2)
!198 = !DILocation(line: 294, column: 37, scope: !2)
!199 = !DILocation(line: 294, scope: !2)
!200 = !DILocation(line: 306, column: 29, scope: !2)
!201 = !DILocation(line: 306, scope: !2)
!202 = !DILocation(line: 334, column: 35, scope: !2)
!203 = !DILocation(line: 319, column: 29, scope: !2)
!204 = !DILocation(line: 319, scope: !2)
!205 = !DILocation(line: 320, column: 29, scope: !2)
!206 = !DILocation(line: 320, scope: !2)
!207 = !DILocation(line: 321, column: 29, scope: !2)
!208 = !DILocation(line: 321, scope: !2)
!209 = !DILocation(line: 322, column: 29, scope: !2)
!210 = !DILocation(line: 322, scope: !2)
!211 = !DILocation(line: 323, column: 29, scope: !2)
!212 = !DILocation(line: 323, scope: !2)
!213 = !DILocation(line: 324, column: 29, scope: !2)
!214 = !DILocation(line: 324, scope: !2)
!215 = !DILocation(line: 325, column: 29, scope: !2)
!216 = !DILocation(line: 325, scope: !2)
!217 = !DILocation(line: 326, column: 39, scope: !2)
!218 = !DILocation(line: 328, column: 29, scope: !2)
!219 = !DILocation(line: 328, scope: !2)
!220 = !DILocation(line: 329, column: 29, scope: !2)
!221 = !DILocation(line: 329, scope: !2)
!222 = !DILocation(line: 330, column: 29, scope: !2)
!223 = !DILocation(line: 330, scope: !2)
!224 = !DILocation(line: 331, column: 39, scope: !2)
!225 = !DILocation(line: 366, column: 21, scope: !2)
!226 = !DILocation(line: 371, column: 13, scope: !2)
!227 = !DILocation(line: 371, scope: !2)
!228 = !DILocation(line: 372, column: 13, scope: !2)
!229 = !DILocation(line: 372, scope: !2)
!230 = !DILocation(line: 373, column: 13, scope: !2)
!231 = !DILocation(line: 373, scope: !2)
!232 = !DILocation(line: 355, column: 21, scope: !2)
!233 = !DILocation(line: 355, scope: !2)
!234 = !DILocation(line: 357, column: 21, scope: !2)
!235 = !DILocation(line: 357, scope: !2)
!236 = !DILocation(line: 358, column: 21, scope: !2)
!237 = !DILocation(line: 358, scope: !2)
!238 = !DILocation(line: 359, column: 21, scope: !2)
!239 = !DILocation(line: 359, scope: !2)
!240 = !DILocation(line: 360, column: 21, scope: !2)
!241 = !DILocation(line: 360, scope: !2)
!242 = !DILocation(line: 364, column: 21, scope: !2)
!243 = !DILocation(line: 364, scope: !2)
!244 = !DILocation(line: 365, column: 21, scope: !2)
!245 = !DILocation(line: 365, scope: !2)
!246 = !DILocation(line: 366, scope: !2)
!247 = distinct !DISubprogram(name: "parse_int_value", linkageName: "parse_int_value", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250, !251, !252, !253, !254, !255, !256, !257}
!249 = !DILocalVariable(name: "len", scope: !247, file: !1, line: 404, type: !7)
!250 = !DILocalVariable(name: "i", scope: !247, file: !1, line: 407, type: !7)
!251 = !DILocalVariable(name: "prefix", scope: !247, file: !1, line: 411, type: !7)
!252 = !DILocalVariable(name: "result", scope: !247, file: !1, line: 415, type: !7)
!253 = !DILocalVariable(name: "c", scope: !247, file: !1, line: 417, type: !7)
!254 = !DILocalVariable(name: "result", scope: !247, file: !1, line: 434, type: !7)
!255 = !DILocalVariable(name: "c", scope: !247, file: !1, line: 436, type: !7)
!256 = !DILocalVariable(name: "result", scope: !247, file: !1, line: 451, type: !7)
!257 = !DILocalVariable(name: "c", scope: !247, file: !1, line: 453, type: !7)
!258 = !DILocation(line: 404, column: 5, scope: !247)
!259 = !DILocation(line: 404, scope: !247)
!260 = !DILocation(line: 405, column: 19, scope: !247)
!261 = !DILocation(line: 407, column: 5, scope: !247)
!262 = !DILocation(line: 407, scope: !247)
!263 = !DILocation(line: 411, column: 9, scope: !247)
!264 = !DILocation(line: 411, scope: !247)
!265 = !DILocation(line: 446, column: 13, scope: !247)
!266 = !DILocation(line: 451, column: 5, scope: !247)
!267 = !DILocation(line: 451, scope: !247)
!268 = !DILocation(line: 452, column: 5, scope: !247)
!269 = !DILocation(line: 414, column: 15, scope: !247)
!270 = !DILocation(line: 415, column: 13, scope: !247)
!271 = !DILocation(line: 415, scope: !247)
!272 = !DILocation(line: 416, column: 13, scope: !247)
!273 = !DILocation(line: 429, column: 13, scope: !247)
!274 = !DILocation(line: 417, column: 17, scope: !247)
!275 = !DILocation(line: 417, scope: !247)
!276 = !DILocation(line: 424, column: 32, scope: !247)
!277 = !DILocation(line: 427, column: 19, scope: !247)
!278 = !DILocation(line: 420, column: 32, scope: !247)
!279 = !DILocation(line: 422, column: 32, scope: !247)
!280 = !DILocation(line: 433, column: 15, scope: !247)
!281 = !DILocation(line: 434, column: 13, scope: !247)
!282 = !DILocation(line: 434, scope: !247)
!283 = !DILocation(line: 435, column: 13, scope: !247)
!284 = !DILocation(line: 436, column: 17, scope: !247)
!285 = !DILocation(line: 436, scope: !247)
!286 = !DILocation(line: 441, column: 32, scope: !247)
!287 = !DILocation(line: 444, column: 19, scope: !247)
!288 = !DILocation(line: 439, column: 32, scope: !247)
!289 = !DILocation(line: 453, column: 9, scope: !247)
!290 = !DILocation(line: 453, scope: !247)
!291 = !DILocation(line: 461, column: 5, scope: !247)
!292 = !DILocation(line: 456, column: 24, scope: !247)
!293 = !DILocation(line: 459, column: 11, scope: !247)
!294 = distinct !DISubprogram(name: "codegen_propagate", linkageName: "codegen_propagate", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !295)
!295 = !{!296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327}
!296 = !DILocalVariable(name: "val", scope: !294, file: !1, line: 469, type: !7)
!297 = !DILocalVariable(name: "b", scope: !294, file: !1, line: 470, type: !7)
!298 = !DILocalVariable(name: "fn_val", scope: !294, file: !1, line: 471, type: !7)
!299 = !DILocalVariable(name: "enum_ty", scope: !294, file: !1, line: 475, type: !7)
!300 = !DILocalVariable(name: "null_zero", scope: !294, file: !1, line: 479, type: !7)
!301 = !DILocalVariable(name: "is_null", scope: !294, file: !1, line: 480, type: !7)
!302 = !DILocalVariable(name: "gep_bb", scope: !294, file: !1, line: 481, type: !7)
!303 = !DILocalVariable(name: "null_bb", scope: !294, file: !1, line: 482, type: !7)
!304 = !DILocalVariable(name: "tag_done_bb", scope: !294, file: !1, line: 483, type: !7)
!305 = !DILocalVariable(name: "val_ptr", scope: !294, file: !1, line: 488, type: !7)
!306 = !DILocalVariable(name: "tag_gep", scope: !294, file: !1, line: 489, type: !7)
!307 = !DILocalVariable(name: "tag_i8", scope: !294, file: !1, line: 490, type: !7)
!308 = !DILocalVariable(name: "tag_from_gep", scope: !294, file: !1, line: 491, type: !7)
!309 = !DILocalVariable(name: "prop_mask", scope: !294, file: !1, line: 496, type: !7)
!310 = !DILocalVariable(name: "tag_from_mask", scope: !294, file: !1, line: 497, type: !7)
!311 = !DILocalVariable(name: "ptag", scope: !294, file: !1, line: 502, type: !7)
!312 = !DILocalVariable(name: "val_ptr2", scope: !294, file: !1, line: 504, type: !7)
!313 = !DILocalVariable(name: "zero", scope: !294, file: !1, line: 506, type: !7)
!314 = !DILocalVariable(name: "cmp", scope: !294, file: !1, line: 507, type: !7)
!315 = !DILocalVariable(name: "ok_bb", scope: !294, file: !1, line: 508, type: !7)
!316 = !DILocalVariable(name: "err_bb", scope: !294, file: !1, line: 509, type: !7)
!317 = !DILocalVariable(name: "fn_llvm_ty", scope: !294, file: !1, line: 513, type: !7)
!318 = !DILocalVariable(name: "fn_ret_ty", scope: !294, file: !1, line: 514, type: !7)
!319 = !DILocalVariable(name: "pay_gep", scope: !294, file: !1, line: 521, type: !7)
!320 = !DILocalVariable(name: "mask", scope: !294, file: !1, line: 527, type: !7)
!321 = !DILocalVariable(name: "tag", scope: !294, file: !1, line: 528, type: !7)
!322 = !DILocalVariable(name: "zero", scope: !294, file: !1, line: 531, type: !7)
!323 = !DILocalVariable(name: "cmp", scope: !294, file: !1, line: 532, type: !7)
!324 = !DILocalVariable(name: "ok_bb", scope: !294, file: !1, line: 533, type: !7)
!325 = !DILocalVariable(name: "err_bb", scope: !294, file: !1, line: 534, type: !7)
!326 = !DILocalVariable(name: "eight", scope: !294, file: !1, line: 543, type: !7)
!327 = !DILocalVariable(name: "payload", scope: !294, file: !1, line: 544, type: !7)
!328 = !DILocation(line: 469, column: 5, scope: !294)
!329 = !DILocation(line: 469, scope: !294)
!330 = !DILocation(line: 470, column: 5, scope: !294)
!331 = !DILocation(line: 470, scope: !294)
!332 = !DILocation(line: 471, column: 5, scope: !294)
!333 = !DILocation(line: 471, scope: !294)
!334 = !DILocation(line: 475, column: 9, scope: !294)
!335 = !DILocation(line: 475, scope: !294)
!336 = !DILocation(line: 522, column: 13, scope: !294)
!337 = !DILocation(line: 527, column: 5, scope: !294)
!338 = !DILocation(line: 527, scope: !294)
!339 = !DILocation(line: 528, column: 5, scope: !294)
!340 = !DILocation(line: 528, scope: !294)
!341 = !DILocation(line: 531, column: 5, scope: !294)
!342 = !DILocation(line: 531, scope: !294)
!343 = !DILocation(line: 532, column: 5, scope: !294)
!344 = !DILocation(line: 532, scope: !294)
!345 = !DILocation(line: 533, column: 5, scope: !294)
!346 = !DILocation(line: 533, scope: !294)
!347 = !DILocation(line: 534, column: 5, scope: !294)
!348 = !DILocation(line: 534, scope: !294)
!349 = !DILocation(line: 543, column: 5, scope: !294)
!350 = !DILocation(line: 543, scope: !294)
!351 = !DILocation(line: 544, column: 5, scope: !294)
!352 = !DILocation(line: 544, scope: !294)
!353 = !DILocation(line: 545, column: 5, scope: !294)
!354 = !DILocation(line: 476, column: 35, scope: !294)
!355 = !DILocation(line: 479, column: 13, scope: !294)
!356 = !DILocation(line: 479, scope: !294)
!357 = !DILocation(line: 480, column: 13, scope: !294)
!358 = !DILocation(line: 480, scope: !294)
!359 = !DILocation(line: 481, column: 13, scope: !294)
!360 = !DILocation(line: 481, scope: !294)
!361 = !DILocation(line: 482, column: 13, scope: !294)
!362 = !DILocation(line: 482, scope: !294)
!363 = !DILocation(line: 483, column: 13, scope: !294)
!364 = !DILocation(line: 483, scope: !294)
!365 = !DILocation(line: 488, column: 13, scope: !294)
!366 = !DILocation(line: 488, scope: !294)
!367 = !DILocation(line: 489, column: 13, scope: !294)
!368 = !DILocation(line: 489, scope: !294)
!369 = !DILocation(line: 490, column: 13, scope: !294)
!370 = !DILocation(line: 490, scope: !294)
!371 = !DILocation(line: 491, column: 13, scope: !294)
!372 = !DILocation(line: 491, scope: !294)
!373 = !DILocation(line: 496, column: 13, scope: !294)
!374 = !DILocation(line: 496, scope: !294)
!375 = !DILocation(line: 497, column: 13, scope: !294)
!376 = !DILocation(line: 497, scope: !294)
!377 = !DILocation(line: 502, column: 13, scope: !294)
!378 = !DILocation(line: 502, scope: !294)
!379 = !DILocation(line: 504, column: 13, scope: !294)
!380 = !DILocation(line: 504, scope: !294)
!381 = !DILocation(line: 506, column: 13, scope: !294)
!382 = !DILocation(line: 506, scope: !294)
!383 = !DILocation(line: 507, column: 13, scope: !294)
!384 = !DILocation(line: 507, scope: !294)
!385 = !DILocation(line: 508, column: 13, scope: !294)
!386 = !DILocation(line: 508, scope: !294)
!387 = !DILocation(line: 509, column: 13, scope: !294)
!388 = !DILocation(line: 509, scope: !294)
!389 = !DILocation(line: 513, column: 13, scope: !294)
!390 = !DILocation(line: 513, scope: !294)
!391 = !DILocation(line: 514, column: 13, scope: !294)
!392 = !DILocation(line: 514, scope: !294)
!393 = !DILocation(line: 521, column: 13, scope: !294)
!394 = !DILocation(line: 521, scope: !294)
!395 = distinct !DISubprogram(name: "codegen_fallback", linkageName: "codegen_fallback", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !396)
!396 = !{!397, !398, !399, !400, !401, !402, !403, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415, !416, !417, !418, !419, !420, !421, !422, !423, !424, !425, !426, !427, !428, !429, !430, !431, !432, !433, !434, !435, !436, !437, !438, !439}
!397 = !DILocalVariable(name: "val", scope: !395, file: !1, line: 549, type: !7)
!398 = !DILocalVariable(name: "b", scope: !395, file: !1, line: 550, type: !7)
!399 = !DILocalVariable(name: "fn_val", scope: !395, file: !1, line: 551, type: !7)
!400 = !DILocalVariable(name: "enum_ty", scope: !395, file: !1, line: 555, type: !7)
!401 = !DILocalVariable(name: "null_zero", scope: !395, file: !1, line: 559, type: !7)
!402 = !DILocalVariable(name: "is_null", scope: !395, file: !1, line: 560, type: !7)
!403 = !DILocalVariable(name: "gep_bb", scope: !395, file: !1, line: 561, type: !7)
!404 = !DILocalVariable(name: "null_bb", scope: !395, file: !1, line: 562, type: !7)
!405 = !DILocalVariable(name: "tag_done_bb", scope: !395, file: !1, line: 563, type: !7)
!406 = !DILocalVariable(name: "val_ptr", scope: !395, file: !1, line: 568, type: !7)
!407 = !DILocalVariable(name: "tag_gep", scope: !395, file: !1, line: 569, type: !7)
!408 = !DILocalVariable(name: "tag_i8", scope: !395, file: !1, line: 570, type: !7)
!409 = !DILocalVariable(name: "tag_from_gep", scope: !395, file: !1, line: 571, type: !7)
!410 = !DILocalVariable(name: "fb_mask_val", scope: !395, file: !1, line: 576, type: !7)
!411 = !DILocalVariable(name: "tag_from_mask", scope: !395, file: !1, line: 577, type: !7)
!412 = !DILocalVariable(name: "ftag", scope: !395, file: !1, line: 582, type: !7)
!413 = !DILocalVariable(name: "val_ptr2", scope: !395, file: !1, line: 584, type: !7)
!414 = !DILocalVariable(name: "zero", scope: !395, file: !1, line: 586, type: !7)
!415 = !DILocalVariable(name: "cmp", scope: !395, file: !1, line: 587, type: !7)
!416 = !DILocalVariable(name: "ok_bb", scope: !395, file: !1, line: 588, type: !7)
!417 = !DILocalVariable(name: "fallback_bb", scope: !395, file: !1, line: 589, type: !7)
!418 = !DILocalVariable(name: "merge_bb", scope: !395, file: !1, line: 590, type: !7)
!419 = !DILocalVariable(name: "pay_gep", scope: !395, file: !1, line: 593, type: !7)
!420 = !DILocalVariable(name: "payload", scope: !395, file: !1, line: 594, type: !7)
!421 = !DILocalVariable(name: "ok_exit", scope: !395, file: !1, line: 595, type: !7)
!422 = !DILocalVariable(name: "default_val", scope: !395, file: !1, line: 598, type: !7)
!423 = !DILocalVariable(name: "fb_exit", scope: !395, file: !1, line: 599, type: !7)
!424 = !DILocalVariable(name: "fb_has_term", scope: !395, file: !1, line: 600, type: !7)
!425 = !DILocalVariable(name: "phi", scope: !395, file: !1, line: 608, type: !7)
!426 = !DILocalVariable(name: "mask", scope: !395, file: !1, line: 615, type: !7)
!427 = !DILocalVariable(name: "tag", scope: !395, file: !1, line: 616, type: !7)
!428 = !DILocalVariable(name: "zero", scope: !395, file: !1, line: 619, type: !7)
!429 = !DILocalVariable(name: "cmp", scope: !395, file: !1, line: 620, type: !7)
!430 = !DILocalVariable(name: "ok_bb", scope: !395, file: !1, line: 621, type: !7)
!431 = !DILocalVariable(name: "fallback_bb", scope: !395, file: !1, line: 622, type: !7)
!432 = !DILocalVariable(name: "merge_bb", scope: !395, file: !1, line: 623, type: !7)
!433 = !DILocalVariable(name: "eight", scope: !395, file: !1, line: 628, type: !7)
!434 = !DILocalVariable(name: "payload", scope: !395, file: !1, line: 629, type: !7)
!435 = !DILocalVariable(name: "ok_exit", scope: !395, file: !1, line: 630, type: !7)
!436 = !DILocalVariable(name: "default_val", scope: !395, file: !1, line: 635, type: !7)
!437 = !DILocalVariable(name: "fb_exit", scope: !395, file: !1, line: 636, type: !7)
!438 = !DILocalVariable(name: "fb_has_term", scope: !395, file: !1, line: 637, type: !7)
!439 = !DILocalVariable(name: "phi", scope: !395, file: !1, line: 648, type: !7)
!440 = !DILocation(line: 549, column: 5, scope: !395)
!441 = !DILocation(line: 549, scope: !395)
!442 = !DILocation(line: 550, column: 5, scope: !395)
!443 = !DILocation(line: 550, scope: !395)
!444 = !DILocation(line: 551, column: 5, scope: !395)
!445 = !DILocation(line: 551, scope: !395)
!446 = !DILocation(line: 555, column: 9, scope: !395)
!447 = !DILocation(line: 555, scope: !395)
!448 = !DILocation(line: 610, column: 13, scope: !395)
!449 = !DILocation(line: 615, column: 5, scope: !395)
!450 = !DILocation(line: 615, scope: !395)
!451 = !DILocation(line: 616, column: 5, scope: !395)
!452 = !DILocation(line: 616, scope: !395)
!453 = !DILocation(line: 619, column: 5, scope: !395)
!454 = !DILocation(line: 619, scope: !395)
!455 = !DILocation(line: 620, column: 5, scope: !395)
!456 = !DILocation(line: 620, scope: !395)
!457 = !DILocation(line: 621, column: 5, scope: !395)
!458 = !DILocation(line: 621, scope: !395)
!459 = !DILocation(line: 622, column: 5, scope: !395)
!460 = !DILocation(line: 622, scope: !395)
!461 = !DILocation(line: 623, column: 5, scope: !395)
!462 = !DILocation(line: 623, scope: !395)
!463 = !DILocation(line: 628, column: 5, scope: !395)
!464 = !DILocation(line: 628, scope: !395)
!465 = !DILocation(line: 629, column: 5, scope: !395)
!466 = !DILocation(line: 629, scope: !395)
!467 = !DILocation(line: 630, column: 5, scope: !395)
!468 = !DILocation(line: 630, scope: !395)
!469 = !DILocation(line: 635, column: 5, scope: !395)
!470 = !DILocation(line: 635, scope: !395)
!471 = !DILocation(line: 636, column: 5, scope: !395)
!472 = !DILocation(line: 636, scope: !395)
!473 = !DILocation(line: 637, column: 5, scope: !395)
!474 = !DILocation(line: 637, scope: !395)
!475 = !DILocation(line: 556, column: 35, scope: !395)
!476 = !DILocation(line: 559, column: 13, scope: !395)
!477 = !DILocation(line: 559, scope: !395)
!478 = !DILocation(line: 560, column: 13, scope: !395)
!479 = !DILocation(line: 560, scope: !395)
!480 = !DILocation(line: 561, column: 13, scope: !395)
!481 = !DILocation(line: 561, scope: !395)
!482 = !DILocation(line: 562, column: 13, scope: !395)
!483 = !DILocation(line: 562, scope: !395)
!484 = !DILocation(line: 563, column: 13, scope: !395)
!485 = !DILocation(line: 563, scope: !395)
!486 = !DILocation(line: 568, column: 13, scope: !395)
!487 = !DILocation(line: 568, scope: !395)
!488 = !DILocation(line: 569, column: 13, scope: !395)
!489 = !DILocation(line: 569, scope: !395)
!490 = !DILocation(line: 570, column: 13, scope: !395)
!491 = !DILocation(line: 570, scope: !395)
!492 = !DILocation(line: 571, column: 13, scope: !395)
!493 = !DILocation(line: 571, scope: !395)
!494 = !DILocation(line: 576, column: 13, scope: !395)
!495 = !DILocation(line: 576, scope: !395)
!496 = !DILocation(line: 577, column: 13, scope: !395)
!497 = !DILocation(line: 577, scope: !395)
!498 = !DILocation(line: 582, column: 13, scope: !395)
!499 = !DILocation(line: 582, scope: !395)
!500 = !DILocation(line: 584, column: 13, scope: !395)
!501 = !DILocation(line: 584, scope: !395)
!502 = !DILocation(line: 586, column: 13, scope: !395)
!503 = !DILocation(line: 586, scope: !395)
!504 = !DILocation(line: 587, column: 13, scope: !395)
!505 = !DILocation(line: 587, scope: !395)
!506 = !DILocation(line: 588, column: 13, scope: !395)
!507 = !DILocation(line: 588, scope: !395)
!508 = !DILocation(line: 589, column: 13, scope: !395)
!509 = !DILocation(line: 589, scope: !395)
!510 = !DILocation(line: 590, column: 13, scope: !395)
!511 = !DILocation(line: 590, scope: !395)
!512 = !DILocation(line: 593, column: 13, scope: !395)
!513 = !DILocation(line: 593, scope: !395)
!514 = !DILocation(line: 594, column: 13, scope: !395)
!515 = !DILocation(line: 594, scope: !395)
!516 = !DILocation(line: 595, column: 13, scope: !395)
!517 = !DILocation(line: 595, scope: !395)
!518 = !DILocation(line: 598, column: 13, scope: !395)
!519 = !DILocation(line: 598, scope: !395)
!520 = !DILocation(line: 599, column: 13, scope: !395)
!521 = !DILocation(line: 599, scope: !395)
!522 = !DILocation(line: 600, column: 13, scope: !395)
!523 = !DILocation(line: 600, scope: !395)
!524 = !DILocation(line: 606, column: 17, scope: !395)
!525 = !DILocation(line: 608, column: 13, scope: !395)
!526 = !DILocation(line: 608, scope: !395)
!527 = !DILocation(line: 646, column: 9, scope: !395)
!528 = !DILocation(line: 648, column: 5, scope: !395)
!529 = !DILocation(line: 648, scope: !395)
!530 = !DILocation(line: 650, column: 5, scope: !395)
!531 = distinct !DISubprogram(name: "emit_test_loc", linkageName: "emit_test_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !532)
!532 = !{!533, !534, !535, !536, !537, !538, !539, !540, !541}
!533 = !DILocalVariable(name: "file", scope: !531, file: !1, line: 659, type: !7)
!534 = !DILocalVariable(name: "line", scope: !531, file: !1, line: 660, type: !7)
!535 = !DILocalVariable(name: "loc_str", scope: !531, file: !1, line: 661, type: !7)
!536 = !DILocalVariable(name: "loc_ptr", scope: !531, file: !1, line: 662, type: !7)
!537 = !DILocalVariable(name: "loc_args", scope: !531, file: !1, line: 663, type: !7)
!538 = !DILocalVariable(name: "set_loc", scope: !531, file: !1, line: 665, type: !7)
!539 = !DILocalVariable(name: "ptypes", scope: !531, file: !1, line: 667, type: !7)
!540 = !DILocalVariable(name: "ft", scope: !531, file: !1, line: 669, type: !7)
!541 = !DILocalVariable(name: "fn_ty", scope: !531, file: !1, line: 672, type: !7)
!542 = !DILocation(line: 659, column: 5, scope: !531)
!543 = !DILocation(line: 659, scope: !531)
!544 = !DILocation(line: 660, column: 5, scope: !531)
!545 = !DILocation(line: 660, scope: !531)
!546 = !DILocation(line: 661, column: 5, scope: !531)
!547 = !DILocation(line: 661, scope: !531)
!548 = !DILocation(line: 662, column: 5, scope: !531)
!549 = !DILocation(line: 662, scope: !531)
!550 = !DILocation(line: 663, column: 5, scope: !531)
!551 = !DILocation(line: 663, scope: !531)
!552 = !DILocation(line: 665, column: 5, scope: !531)
!553 = !DILocation(line: 665, scope: !531)
!554 = !DILocation(line: 667, column: 9, scope: !531)
!555 = !DILocation(line: 667, scope: !531)
!556 = !DILocation(line: 669, column: 9, scope: !531)
!557 = !DILocation(line: 669, scope: !531)
!558 = !DILocation(line: 672, column: 9, scope: !531)
!559 = !DILocation(line: 672, scope: !531)
!560 = distinct !DISubprogram(name: "try_rewrite_test_assert", linkageName: "try_rewrite_test_assert", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !561)
!561 = !{!562, !563, !564, !565, !566, !567, !568, !569, !570, !571, !572, !573, !574, !575, !576, !577, !578, !579, !580, !581, !582, !583, !584, !585, !586, !587, !588, !589, !590, !591, !592, !593, !594, !595, !596, !597, !598, !599, !600, !601, !602, !603, !604, !605, !606, !607, !608, !609, !610, !611, !612, !613, !614, !615, !616, !617, !618, !619, !620, !621, !622, !623, !624, !625, !626, !627, !628, !629, !630, !631, !632, !633, !634, !635}
!562 = !DILocalVariable(name: "NOT_TEST_ASSERT", scope: !560, file: !1, line: 680, type: !7)
!563 = !DILocalVariable(name: "fn_name", scope: !560, file: !1, line: 685, type: !7)
!564 = !DILocalVariable(name: "args", scope: !560, file: !1, line: 686, type: !7)
!565 = !DILocalVariable(name: "arg_count", scope: !560, file: !1, line: 687, type: !7)
!566 = !DILocalVariable(name: "is_str", scope: !560, file: !1, line: 691, type: !7)
!567 = !DILocalVariable(name: "a", scope: !560, file: !1, line: 692, type: !7)
!568 = !DILocalVariable(name: "b", scope: !560, file: !1, line: 693, type: !7)
!569 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 694, type: !7)
!570 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 699, type: !7)
!571 = !DILocalVariable(name: "str_ptypes", scope: !560, file: !1, line: 701, type: !7)
!572 = !DILocalVariable(name: "str_fn_ty", scope: !560, file: !1, line: 704, type: !7)
!573 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 707, type: !7)
!574 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 710, type: !7)
!575 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 711, type: !7)
!576 = !DILocalVariable(name: "is_str", scope: !560, file: !1, line: 715, type: !7)
!577 = !DILocalVariable(name: "a", scope: !560, file: !1, line: 716, type: !7)
!578 = !DILocalVariable(name: "b", scope: !560, file: !1, line: 717, type: !7)
!579 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 718, type: !7)
!580 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 723, type: !7)
!581 = !DILocalVariable(name: "str_ptypes", scope: !560, file: !1, line: 725, type: !7)
!582 = !DILocalVariable(name: "str_fn_ty", scope: !560, file: !1, line: 728, type: !7)
!583 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 731, type: !7)
!584 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 734, type: !7)
!585 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 735, type: !7)
!586 = !DILocalVariable(name: "cond", scope: !560, file: !1, line: 739, type: !7)
!587 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 740, type: !7)
!588 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 743, type: !7)
!589 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 744, type: !7)
!590 = !DILocalVariable(name: "cond", scope: !560, file: !1, line: 748, type: !7)
!591 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 749, type: !7)
!592 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 752, type: !7)
!593 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 753, type: !7)
!594 = !DILocalVariable(name: "a", scope: !560, file: !1, line: 758, type: !7)
!595 = !DILocalVariable(name: "b", scope: !560, file: !1, line: 759, type: !7)
!596 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 760, type: !7)
!597 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 764, type: !7)
!598 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 765, type: !7)
!599 = !DILocalVariable(name: "cond", scope: !560, file: !1, line: 769, type: !7)
!600 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 770, type: !7)
!601 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 773, type: !7)
!602 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 774, type: !7)
!603 = !DILocalVariable(name: "a", scope: !560, file: !1, line: 779, type: !7)
!604 = !DILocalVariable(name: "b", scope: !560, file: !1, line: 780, type: !7)
!605 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 781, type: !7)
!606 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 785, type: !7)
!607 = !DILocalVariable(name: "ptypes", scope: !560, file: !1, line: 787, type: !7)
!608 = !DILocalVariable(name: "ft", scope: !560, file: !1, line: 790, type: !7)
!609 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 793, type: !7)
!610 = !DILocalVariable(name: "a", scope: !560, file: !1, line: 798, type: !7)
!611 = !DILocalVariable(name: "b", scope: !560, file: !1, line: 799, type: !7)
!612 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 800, type: !7)
!613 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 804, type: !7)
!614 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 805, type: !7)
!615 = !DILocalVariable(name: "a", scope: !560, file: !1, line: 809, type: !7)
!616 = !DILocalVariable(name: "b", scope: !560, file: !1, line: 810, type: !7)
!617 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 811, type: !7)
!618 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 815, type: !7)
!619 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 816, type: !7)
!620 = !DILocalVariable(name: "a", scope: !560, file: !1, line: 820, type: !7)
!621 = !DILocalVariable(name: "b", scope: !560, file: !1, line: 821, type: !7)
!622 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 822, type: !7)
!623 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 826, type: !7)
!624 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 827, type: !7)
!625 = !DILocalVariable(name: "a", scope: !560, file: !1, line: 831, type: !7)
!626 = !DILocalVariable(name: "b", scope: !560, file: !1, line: 832, type: !7)
!627 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 833, type: !7)
!628 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 837, type: !7)
!629 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 838, type: !7)
!630 = !DILocalVariable(name: "msg", scope: !560, file: !1, line: 843, type: !7)
!631 = !DILocalVariable(name: "avals", scope: !560, file: !1, line: 844, type: !7)
!632 = !DILocalVariable(name: "rt", scope: !560, file: !1, line: 847, type: !7)
!633 = !DILocalVariable(name: "ptypes", scope: !560, file: !1, line: 849, type: !7)
!634 = !DILocalVariable(name: "ft", scope: !560, file: !1, line: 851, type: !7)
!635 = !DILocalVariable(name: "fn_ty", scope: !560, file: !1, line: 854, type: !7)
!636 = !DILocation(line: 680, column: 5, scope: !560)
!637 = !DILocation(line: 680, scope: !560)
!638 = !DILocation(line: 859, column: 16, scope: !560)
!639 = !DILocation(line: 861, column: 5, scope: !560)
!640 = !DILocation(line: 685, column: 13, scope: !560)
!641 = !DILocation(line: 685, scope: !560)
!642 = !DILocation(line: 686, column: 13, scope: !560)
!643 = !DILocation(line: 686, scope: !560)
!644 = !DILocation(line: 687, column: 13, scope: !560)
!645 = !DILocation(line: 687, scope: !560)
!646 = !DILocation(line: 857, column: 13, scope: !560)
!647 = !DILocation(line: 691, column: 17, scope: !560)
!648 = !DILocation(line: 712, column: 17, scope: !560)
!649 = !DILocation(line: 691, scope: !560)
!650 = !DILocation(line: 692, column: 17, scope: !560)
!651 = !DILocation(line: 692, scope: !560)
!652 = !DILocation(line: 693, column: 17, scope: !560)
!653 = !DILocation(line: 693, scope: !560)
!654 = !DILocation(line: 694, column: 17, scope: !560)
!655 = !DILocation(line: 694, scope: !560)
!656 = !DILocation(line: 699, column: 21, scope: !560)
!657 = !DILocation(line: 699, scope: !560)
!658 = !DILocation(line: 708, column: 21, scope: !560)
!659 = !DILocation(line: 710, column: 17, scope: !560)
!660 = !DILocation(line: 710, scope: !560)
!661 = !DILocation(line: 711, column: 17, scope: !560)
!662 = !DILocation(line: 711, scope: !560)
!663 = !DILocation(line: 701, column: 25, scope: !560)
!664 = !DILocation(line: 701, scope: !560)
!665 = !DILocation(line: 704, column: 25, scope: !560)
!666 = !DILocation(line: 704, scope: !560)
!667 = !DILocation(line: 705, column: 25, scope: !560)
!668 = !DILocation(line: 707, column: 21, scope: !560)
!669 = !DILocation(line: 707, scope: !560)
!670 = !DILocation(line: 715, column: 17, scope: !560)
!671 = !DILocation(line: 736, column: 17, scope: !560)
!672 = !DILocation(line: 715, scope: !560)
!673 = !DILocation(line: 716, column: 17, scope: !560)
!674 = !DILocation(line: 716, scope: !560)
!675 = !DILocation(line: 717, column: 17, scope: !560)
!676 = !DILocation(line: 717, scope: !560)
!677 = !DILocation(line: 718, column: 17, scope: !560)
!678 = !DILocation(line: 718, scope: !560)
!679 = !DILocation(line: 723, column: 21, scope: !560)
!680 = !DILocation(line: 723, scope: !560)
!681 = !DILocation(line: 732, column: 21, scope: !560)
!682 = !DILocation(line: 734, column: 17, scope: !560)
!683 = !DILocation(line: 734, scope: !560)
!684 = !DILocation(line: 735, column: 17, scope: !560)
!685 = !DILocation(line: 735, scope: !560)
!686 = !DILocation(line: 725, column: 25, scope: !560)
!687 = !DILocation(line: 725, scope: !560)
!688 = !DILocation(line: 728, column: 25, scope: !560)
!689 = !DILocation(line: 728, scope: !560)
!690 = !DILocation(line: 729, column: 25, scope: !560)
!691 = !DILocation(line: 731, column: 21, scope: !560)
!692 = !DILocation(line: 731, scope: !560)
!693 = !DILocation(line: 739, column: 17, scope: !560)
!694 = !DILocation(line: 739, scope: !560)
!695 = !DILocation(line: 740, column: 17, scope: !560)
!696 = !DILocation(line: 740, scope: !560)
!697 = !DILocation(line: 743, column: 17, scope: !560)
!698 = !DILocation(line: 743, scope: !560)
!699 = !DILocation(line: 744, column: 17, scope: !560)
!700 = !DILocation(line: 744, scope: !560)
!701 = !DILocation(line: 745, column: 17, scope: !560)
!702 = !DILocation(line: 748, column: 17, scope: !560)
!703 = !DILocation(line: 748, scope: !560)
!704 = !DILocation(line: 749, column: 17, scope: !560)
!705 = !DILocation(line: 749, scope: !560)
!706 = !DILocation(line: 752, column: 17, scope: !560)
!707 = !DILocation(line: 752, scope: !560)
!708 = !DILocation(line: 753, column: 17, scope: !560)
!709 = !DILocation(line: 753, scope: !560)
!710 = !DILocation(line: 754, column: 17, scope: !560)
!711 = !DILocation(line: 758, column: 17, scope: !560)
!712 = !DILocation(line: 758, scope: !560)
!713 = !DILocation(line: 759, column: 17, scope: !560)
!714 = !DILocation(line: 759, scope: !560)
!715 = !DILocation(line: 760, column: 17, scope: !560)
!716 = !DILocation(line: 760, scope: !560)
!717 = !DILocation(line: 764, column: 17, scope: !560)
!718 = !DILocation(line: 764, scope: !560)
!719 = !DILocation(line: 765, column: 17, scope: !560)
!720 = !DILocation(line: 765, scope: !560)
!721 = !DILocation(line: 766, column: 17, scope: !560)
!722 = !DILocation(line: 769, column: 17, scope: !560)
!723 = !DILocation(line: 769, scope: !560)
!724 = !DILocation(line: 770, column: 17, scope: !560)
!725 = !DILocation(line: 770, scope: !560)
!726 = !DILocation(line: 773, column: 17, scope: !560)
!727 = !DILocation(line: 773, scope: !560)
!728 = !DILocation(line: 774, column: 17, scope: !560)
!729 = !DILocation(line: 774, scope: !560)
!730 = !DILocation(line: 775, column: 17, scope: !560)
!731 = !DILocation(line: 779, column: 17, scope: !560)
!732 = !DILocation(line: 779, scope: !560)
!733 = !DILocation(line: 780, column: 17, scope: !560)
!734 = !DILocation(line: 780, scope: !560)
!735 = !DILocation(line: 781, column: 17, scope: !560)
!736 = !DILocation(line: 781, scope: !560)
!737 = !DILocation(line: 785, column: 17, scope: !560)
!738 = !DILocation(line: 785, scope: !560)
!739 = !DILocation(line: 794, column: 17, scope: !560)
!740 = !DILocation(line: 787, column: 21, scope: !560)
!741 = !DILocation(line: 787, scope: !560)
!742 = !DILocation(line: 790, column: 21, scope: !560)
!743 = !DILocation(line: 790, scope: !560)
!744 = !DILocation(line: 791, column: 21, scope: !560)
!745 = !DILocation(line: 793, column: 17, scope: !560)
!746 = !DILocation(line: 793, scope: !560)
!747 = !DILocation(line: 798, column: 17, scope: !560)
!748 = !DILocation(line: 798, scope: !560)
!749 = !DILocation(line: 799, column: 17, scope: !560)
!750 = !DILocation(line: 799, scope: !560)
!751 = !DILocation(line: 800, column: 17, scope: !560)
!752 = !DILocation(line: 800, scope: !560)
!753 = !DILocation(line: 804, column: 17, scope: !560)
!754 = !DILocation(line: 804, scope: !560)
!755 = !DILocation(line: 805, column: 17, scope: !560)
!756 = !DILocation(line: 805, scope: !560)
!757 = !DILocation(line: 806, column: 17, scope: !560)
!758 = !DILocation(line: 809, column: 17, scope: !560)
!759 = !DILocation(line: 809, scope: !560)
!760 = !DILocation(line: 810, column: 17, scope: !560)
!761 = !DILocation(line: 810, scope: !560)
!762 = !DILocation(line: 811, column: 17, scope: !560)
!763 = !DILocation(line: 811, scope: !560)
!764 = !DILocation(line: 815, column: 17, scope: !560)
!765 = !DILocation(line: 815, scope: !560)
!766 = !DILocation(line: 816, column: 17, scope: !560)
!767 = !DILocation(line: 816, scope: !560)
!768 = !DILocation(line: 817, column: 17, scope: !560)
!769 = !DILocation(line: 820, column: 17, scope: !560)
!770 = !DILocation(line: 820, scope: !560)
!771 = !DILocation(line: 821, column: 17, scope: !560)
!772 = !DILocation(line: 821, scope: !560)
!773 = !DILocation(line: 822, column: 17, scope: !560)
!774 = !DILocation(line: 822, scope: !560)
!775 = !DILocation(line: 826, column: 17, scope: !560)
!776 = !DILocation(line: 826, scope: !560)
!777 = !DILocation(line: 827, column: 17, scope: !560)
!778 = !DILocation(line: 827, scope: !560)
!779 = !DILocation(line: 828, column: 17, scope: !560)
!780 = !DILocation(line: 831, column: 17, scope: !560)
!781 = !DILocation(line: 831, scope: !560)
!782 = !DILocation(line: 832, column: 17, scope: !560)
!783 = !DILocation(line: 832, scope: !560)
!784 = !DILocation(line: 833, column: 17, scope: !560)
!785 = !DILocation(line: 833, scope: !560)
!786 = !DILocation(line: 837, column: 17, scope: !560)
!787 = !DILocation(line: 837, scope: !560)
!788 = !DILocation(line: 838, column: 17, scope: !560)
!789 = !DILocation(line: 838, scope: !560)
!790 = !DILocation(line: 839, column: 17, scope: !560)
!791 = !DILocation(line: 843, column: 17, scope: !560)
!792 = !DILocation(line: 843, scope: !560)
!793 = !DILocation(line: 844, column: 17, scope: !560)
!794 = !DILocation(line: 844, scope: !560)
!795 = !DILocation(line: 847, column: 17, scope: !560)
!796 = !DILocation(line: 847, scope: !560)
!797 = !DILocation(line: 855, column: 17, scope: !560)
!798 = !DILocation(line: 849, column: 21, scope: !560)
!799 = !DILocation(line: 849, scope: !560)
!800 = !DILocation(line: 851, column: 21, scope: !560)
!801 = !DILocation(line: 851, scope: !560)
!802 = !DILocation(line: 852, column: 21, scope: !560)
!803 = !DILocation(line: 854, column: 17, scope: !560)
!804 = !DILocation(line: 854, scope: !560)
