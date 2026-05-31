; ModuleID = 'bootstrap/stage2/src/codegen/expr.vl'
source_filename = "bootstrap/stage2/src/codegen/expr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"cmp.l\00" }>
@.vstr.1 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"cmp.r\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.i64\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.4 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela_str_concat3\00" }>
@.vstr.5 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"__vela_string_concat\00" }>
@.vstr.6 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.9 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trim\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_upper\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_lower\00" }>
@.vstr.12 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"replace\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"substr\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"type_name\00" }>
@.vstr.15 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"digit_str\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"lexeme\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"name\00" }>
@.vstr.21 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"value\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.32 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.33 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.36 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fr\00" }>
@.vstr.40 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fadd\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fsub\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fmul\00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fdiv\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"f.i64\00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fl\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fr\00" }>
@.vstr.47 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fcmp\00" }>
@.vstr.48 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fcmp.i64\00" }>
@.vstr.49 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"and.l\00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"and.rhs\00" }>
@.vstr.51 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"and.merge\00" }>
@.vstr.52 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"and.r\00" }>
@.vstr.53 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"and\00" }>
@.vstr.54 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"or.l\00" }>
@.vstr.55 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"or.rhs\00" }>
@.vstr.56 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"or.merge\00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"or\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"add\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"sub\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mul\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"div\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"rem\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"and\00" }>
@.vstr.64 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"or\00" }>
@.vstr.65 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"xor\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.67 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shr\00" }>
@.vstr.68 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.69 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.70 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.71 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.72 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.73 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"eq\00" }>
@.vstr.75 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"eq.i64\00" }>
@.vstr.76 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.77 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.78 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.79 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.80 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.81 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.82 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.83 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"str_eq\00" }>
@.vstr.84 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.85 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.86 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.87 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"streq\00" }>
@.vstr.88 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"strne.cmp\00" }>
@.vstr.89 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"strne\00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ne\00" }>
@.vstr.91 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ne.i64\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"lt\00" }>
@.vstr.93 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"lt.i64\00" }>
@.vstr.94 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"le\00" }>
@.vstr.95 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"le.i64\00" }>
@.vstr.96 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"gt\00" }>
@.vstr.97 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"gt.i64\00" }>
@.vstr.98 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ge\00" }>
@.vstr.99 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ge.i64\00" }>
@.vstr.100 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"unsupported binary operator in codegen\00" }>
@.vstr.101 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"bitnot\00" }>
@.vstr.102 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fv\00" }>
@.vstr.103 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fneg\00" }>
@.vstr.104 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"fneg.i64\00" }>
@.vstr.105 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"neg\00" }>
@.vstr.106 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"not.cmp\00" }>
@.vstr.107 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"not\00" }>
@.vstr.108 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ref\00" }>
@.vstr.109 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"deref.p\00" }>
@.vstr.110 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"deref\00" }>
@.vstr.111 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"unsupported unary operator in codegen\00" }>
@.vstr.112 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.113 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f32\00" }>
@.vstr.114 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"cast.f\00" }>
@.vstr.115 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cast.fp2i\00" }>
@.vstr.116 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cast.p2i\00" }>
@.vstr.117 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cast.i2fp\00" }>
@.vstr.118 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cast.f2i\00" }>
@.vstr.119 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cast.p2i\00" }>
@.vstr.120 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cast.i2p\00" }>
@.vstr.121 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"cast.trunc\00" }>
@.vstr.122 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cast.zext\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMConstRealOfStringAndSize(i64, i64, i64)

declare i64 @LLVMBuildAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildSub(i64, i64, i64, i64)

declare i64 @LLVMBuildMul(i64, i64, i64, i64)

declare i64 @LLVMBuildSDiv(i64, i64, i64, i64)

declare i64 @LLVMBuildSRem(i64, i64, i64, i64)

declare i64 @LLVMBuildAnd(i64, i64, i64, i64)

declare i64 @LLVMBuildOr(i64, i64, i64, i64)

declare i64 @LLVMBuildXor(i64, i64, i64, i64)

declare i64 @LLVMBuildShl(i64, i64, i64, i64)

declare i64 @LLVMBuildAShr(i64, i64, i64, i64)

declare i64 @LLVMBuildLShr(i64, i64, i64, i64)

declare i64 @LLVMBuildNeg(i64, i64, i64)

declare i64 @LLVMBuildNot(i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildFAdd(i64, i64, i64, i64)

declare i64 @LLVMBuildFSub(i64, i64, i64, i64)

declare i64 @LLVMBuildFMul(i64, i64, i64, i64)

declare i64 @LLVMBuildFDiv(i64, i64, i64, i64)

declare i64 @LLVMBuildFNeg(i64, i64, i64)

declare i64 @LLVMBuildFCmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildCall2(i64, i64, i64, i64, i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @LLVMBuildMalloc(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildGEP2(i64, i64, i64, i64, i64, i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildPhi(i64, i64, i64)

declare i64 @LLVMAddIncoming(i64, i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_i64(i64, i64, i64, i64)

declare i64 @vela_phi_add_incoming2(i64, i64, i64, i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @LLVMGetInsertBlock(i64)

declare i64 @LLVMGetBasicBlockTerminator(i64)

declare i64 @LLVMAddGlobal(i64, i64, i64)

declare i64 @LLVMSetInitializer(i64, i64)

declare i64 @LLVMSetGlobalConstant(i64, i64)

declare i64 @LLVMConstStringInContext(i64, i64, i64, i64)

declare i64 @LLVMArrayType2(i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMConstNull(i64)

declare i64 @LLVMBuildBitCast(i64, i64, i64, i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildSExt(i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @LLVMBuildFPToSI(i64, i64, i64, i64)

declare i64 @LLVMBuildSIToFP(i64, i64, i64, i64)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @LLVMBuildGlobalStringPtr(i64, i64, i64)

declare i64 @byte_at(i64, i64)

declare i64 @strlen(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__vela_string_from_ptr_len(i64, i64)

declare i64 @memset(i64, i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMFunctionType(i64, i64, i64, i64)

declare i64 @LLVMCountParams(i64)

declare i64 @LLVMCountBasicBlocks(i64)

declare i64 @LLVMBuildRet(i64, i64)

declare i64 @LLVMGetParam(i64, i64)

declare i64 @LLVMSetLinkage(i64, i64)

declare i64 @LLVMGlobalGetValueType(i64)

declare i64 @LLVMGetReturnType(i64)

declare i64 @LLVMTypeOf(i64)

declare i64 @lookup_sym_list_elem_type(i64, i64)

declare i64 @lookup_struct_field_list_elem_type(i64, i64, i64)

declare i64 @lookup_fn_ret_list_elem_type(i64, i64)

declare i64 @vela_fn_type_get_param_type(i64, i64)

declare i64 @abi_is_typed()

declare i64 @is_ptr_type(i64)

declare i64 @resolve_type_expr_to_llvm(i64, i64)

declare i64 @abi_set_fn_ret(i64)

declare i64 @abi_get_fn_ret()

declare i64 @typed_result_to_i64(i64, i64, i64, i64, i64, i64)

declare i64 @tbaa_tag_load_i64(i64)

declare i64 @tbaa_tag_load_ptr(i64)

declare i64 @i64_to_typed_arg(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @digit_str(i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @lookup_sym(i64, i64)

declare i64 @sym_needs_load(i64, i64)

declare i64 @lookup_sym_type(i64, i64)

define i64 @__expr_str_eq(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @str_eq(i64 %a1, i64 %b2), !dbg !5
  %ne = icmp ne i64 %call, 0, !dbg !5
  %ne.i64 = zext i1 %ne to i64, !dbg !5
  ret i64 %ne.i64, !dbg !5
}

declare i64 @str_eq(i64, i64)

define internal i64 @icmp_ensure_lhs_int(i64 %0, i64 %1) !dbg !10 {
entry:
  %ctx = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %ctx, align 8, !dbg !5
  %lhs = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %lhs, align 8, !dbg !5
  %lhs1 = load i64, ptr %lhs, align 8, !dbg !5, !tbaa !6
  %call = call i64 @LLVMTypeOf(i64 %lhs1), !dbg !5
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !5, !tbaa !6
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !5
  %ty_ptr = load i64, ptr %field, align 8, !dbg !5
  %eq = icmp eq i64 %call, %ty_ptr, !dbg !5
  %eq.i64 = zext i1 %eq to i64, !dbg !5
  %cond = trunc i64 %eq.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !11, !tbaa !6
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !11
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !11
  %builder = load i64, ptr %field5, align 8, !dbg !11
  %lhs6 = load i64, ptr %lhs, align 8, !dbg !11, !tbaa !6
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !11, !tbaa !6
  %call8 = call i64 @codegen_target_ty_size(i64 %ctx7), !dbg !11
  %call9 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %lhs6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !11
  ret i64 %call9, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %lhs10 = load i64, ptr %lhs, align 8, !dbg !12, !tbaa !6
  ret i64 %lhs10, !dbg !12
}

define internal i64 @icmp_ensure_rhs_int(i64 %0, i64 %1) !dbg !13 {
entry:
  %ctx = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %ctx, align 8, !dbg !12
  %rhs = alloca i64, align 8, !dbg !12
  store i64 %1, ptr %rhs, align 8, !dbg !12
  %rhs1 = load i64, ptr %rhs, align 8, !dbg !12, !tbaa !6
  %call = call i64 @LLVMTypeOf(i64 %rhs1), !dbg !12
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !12, !tbaa !6
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !12
  %ty_ptr = load i64, ptr %field, align 8, !dbg !12
  %eq = icmp eq i64 %call, %ty_ptr, !dbg !12
  %eq.i64 = zext i1 %eq to i64, !dbg !12
  %cond = trunc i64 %eq.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !14, !tbaa !6
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !14
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !14
  %builder = load i64, ptr %field5, align 8, !dbg !14
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !14, !tbaa !6
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !14, !tbaa !6
  %call8 = call i64 @codegen_target_ty_size(i64 %ctx7), !dbg !14
  %call9 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %rhs6, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !14
  ret i64 %call9, !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %rhs10 = load i64, ptr %rhs, align 8, !dbg !15, !tbaa !6
  ret i64 %rhs10, !dbg !15
}

define i64 @codegen_expr(i64 %0, i64 %1) !dbg !16 {
entry:
  %ctx = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %ctx, align 8, !dbg !15
  %expr = alloca i64, align 8, !dbg !15
  store i64 %1, ptr %expr, align 8, !dbg !15
  %expr1 = load i64, ptr %expr, align 8, !dbg !15, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %expr1, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 1, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next146
  %match.val = load i64, ptr %match.res, align 8, !dbg !21
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !22, !tbaa !6
  %call157 = call i64 @codegen_target_ty_size(i64 %ctx156), !dbg !22
  %call158 = call i64 @LLVMConstInt(i64 %call157, i64 0, i64 0), !dbg !22
  ret i64 %call158, !dbg !22

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8, !dbg !15
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !23, !tbaa !6
  %call = call i64 @codegen_int_lit(i64 %ctx2, i64 %payload), !dbg !23
  ret i64 %call, !dbg !23

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 2, !dbg !23
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !23

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %expr1, 8, !dbg !23
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !24, !tbaa !6
  %call8 = call i64 @codegen_float_lit(i64 %ctx7, i64 %payload6), !dbg !24
  ret i64 %call8, !dbg !24

match.next5:                                      ; preds = %match.next
  %match.cmp10 = icmp eq i64 %tag, 4, !dbg !24
  br i1 %match.cmp10, label %match.arm9, label %match.next11, !dbg !24

match.arm9:                                       ; preds = %match.next5
  %payload12 = ashr i64 %expr1, 8, !dbg !24
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !25, !tbaa !6
  %call14 = call i64 @codegen_bool_lit(i64 %ctx13, i64 %payload12), !dbg !25
  ret i64 %call14, !dbg !25

match.next11:                                     ; preds = %match.next5
  %match.cmp16 = icmp eq i64 %tag, 3, !dbg !25
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !25

match.arm15:                                      ; preds = %match.next11
  %payload18 = ashr i64 %expr1, 8, !dbg !25
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !26, !tbaa !6
  %call20 = call i64 @codegen_string_lit(i64 %ctx19, i64 %payload18), !dbg !26
  ret i64 %call20, !dbg !26

match.next17:                                     ; preds = %match.next11
  %match.cmp22 = icmp eq i64 %tag, 24, !dbg !26
  br i1 %match.cmp22, label %match.arm21, label %match.next23, !dbg !26

match.arm21:                                      ; preds = %match.next17
  %payload24 = ashr i64 %expr1, 8, !dbg !26
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !27, !tbaa !6
  %call26 = call i64 @codegen_interpolated_string_expr(i64 %ctx25, i64 %payload24), !dbg !27
  ret i64 %call26, !dbg !27

match.next23:                                     ; preds = %match.next17
  %match.cmp28 = icmp eq i64 %tag, 0, !dbg !27
  br i1 %match.cmp28, label %match.arm27, label %match.next29, !dbg !27

match.arm27:                                      ; preds = %match.next23
  %payload30 = ashr i64 %expr1, 8, !dbg !27
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !28, !tbaa !6
  %call32 = call i64 @codegen_ident(i64 %ctx31, i64 %payload30), !dbg !28
  ret i64 %call32, !dbg !28

match.next29:                                     ; preds = %match.next23
  %match.cmp34 = icmp eq i64 %tag, 5, !dbg !28
  br i1 %match.cmp34, label %match.arm33, label %match.next35, !dbg !28

match.arm33:                                      ; preds = %match.next29
  %payload36 = ashr i64 %expr1, 8, !dbg !28
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !29, !tbaa !6
  %call38 = call i64 @codegen_binary(i64 %ctx37, i64 %payload36), !dbg !29
  ret i64 %call38, !dbg !29

match.next35:                                     ; preds = %match.next29
  %match.cmp40 = icmp eq i64 %tag, 6, !dbg !29
  br i1 %match.cmp40, label %match.arm39, label %match.next41, !dbg !29

match.arm39:                                      ; preds = %match.next35
  %payload42 = ashr i64 %expr1, 8, !dbg !29
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !30, !tbaa !6
  %call44 = call i64 @codegen_unary(i64 %ctx43, i64 %payload42), !dbg !30
  ret i64 %call44, !dbg !30

match.next41:                                     ; preds = %match.next35
  %match.cmp46 = icmp eq i64 %tag, 7, !dbg !30
  br i1 %match.cmp46, label %match.arm45, label %match.next47, !dbg !30

match.arm45:                                      ; preds = %match.next41
  %payload48 = ashr i64 %expr1, 8, !dbg !30
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !31, !tbaa !6
  %call50 = call i64 @codegen_call(i64 %ctx49, i64 %payload48), !dbg !31
  ret i64 %call50, !dbg !31

match.next47:                                     ; preds = %match.next41
  %match.cmp52 = icmp eq i64 %tag, 16, !dbg !31
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !31

match.arm51:                                      ; preds = %match.next47
  %payload54 = ashr i64 %expr1, 8, !dbg !31
  %ctx55 = load i64, ptr %ctx, align 8, !dbg !32, !tbaa !6
  %call56 = call i64 @codegen_if(i64 %ctx55, i64 %payload54), !dbg !32
  ret i64 %call56, !dbg !32

match.next53:                                     ; preds = %match.next47
  %match.cmp58 = icmp eq i64 %tag, 18, !dbg !32
  br i1 %match.cmp58, label %match.arm57, label %match.next59, !dbg !32

match.arm57:                                      ; preds = %match.next53
  %payload60 = ashr i64 %expr1, 8, !dbg !32
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !33, !tbaa !6
  %call62 = call i64 @codegen_block(i64 %ctx61, i64 %payload60), !dbg !33
  ret i64 %call62, !dbg !33

match.next59:                                     ; preds = %match.next53
  %match.cmp64 = icmp eq i64 %tag, 22, !dbg !33
  br i1 %match.cmp64, label %match.arm63, label %match.next65, !dbg !33

match.arm63:                                      ; preds = %match.next59
  %payload66 = ashr i64 %expr1, 8, !dbg !33
  %call67 = call i64 @UnsafeExpr.__field_get_body(i64 %payload66), !dbg !34
  %body = alloca i64, align 8, !dbg !34
  store i64 %call67, ptr %body, align 8, !dbg !34
    #dbg_declare(ptr %body, !18, !DIExpression(), !35)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !36, !tbaa !6
  %call69 = call i64 @codegen_block(i64 %ctx68, i64 %call67), !dbg !36
  ret i64 %call69, !dbg !36

match.next65:                                     ; preds = %match.next59
  %match.cmp71 = icmp eq i64 %tag, 8, !dbg !36
  br i1 %match.cmp71, label %match.arm70, label %match.next72, !dbg !36

match.arm70:                                      ; preds = %match.next65
  %payload73 = ashr i64 %expr1, 8, !dbg !36
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !37, !tbaa !6
  %call75 = call i64 @codegen_field(i64 %ctx74, i64 %payload73), !dbg !37
  ret i64 %call75, !dbg !37

match.next72:                                     ; preds = %match.next65
  %match.cmp77 = icmp eq i64 %tag, 9, !dbg !37
  br i1 %match.cmp77, label %match.arm76, label %match.next78, !dbg !37

match.arm76:                                      ; preds = %match.next72
  %payload79 = ashr i64 %expr1, 8, !dbg !37
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !38, !tbaa !6
  %call81 = call i64 @codegen_index(i64 %ctx80, i64 %payload79), !dbg !38
  ret i64 %call81, !dbg !38

match.next78:                                     ; preds = %match.next72
  %match.cmp83 = icmp eq i64 %tag, 14, !dbg !38
  br i1 %match.cmp83, label %match.arm82, label %match.next84, !dbg !38

match.arm82:                                      ; preds = %match.next78
  %payload85 = ashr i64 %expr1, 8, !dbg !38
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !39, !tbaa !6
  %call87 = call i64 @codegen_struct_lit(i64 %ctx86, i64 %payload85), !dbg !39
  ret i64 %call87, !dbg !39

match.next84:                                     ; preds = %match.next78
  %match.cmp89 = icmp eq i64 %tag, 15, !dbg !39
  br i1 %match.cmp89, label %match.arm88, label %match.next90, !dbg !39

match.arm88:                                      ; preds = %match.next84
  %payload91 = ashr i64 %expr1, 8, !dbg !39
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !40, !tbaa !6
  %call93 = call i64 @codegen_array_lit(i64 %ctx92, i64 %payload91), !dbg !40
  ret i64 %call93, !dbg !40

match.next90:                                     ; preds = %match.next84
  %match.cmp95 = icmp eq i64 %tag, 17, !dbg !40
  br i1 %match.cmp95, label %match.arm94, label %match.next96, !dbg !40

match.arm94:                                      ; preds = %match.next90
  %payload97 = ashr i64 %expr1, 8, !dbg !40
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !41, !tbaa !6
  %call99 = call i64 @codegen_match(i64 %ctx98, i64 %payload97), !dbg !41
  ret i64 %call99, !dbg !41

match.next96:                                     ; preds = %match.next90
  %match.cmp101 = icmp eq i64 %tag, 12, !dbg !41
  br i1 %match.cmp101, label %match.arm100, label %match.next102, !dbg !41

match.arm100:                                     ; preds = %match.next96
  %payload103 = ashr i64 %expr1, 8, !dbg !41
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !42, !tbaa !6
  %call105 = call i64 @codegen_propagate(i64 %ctx104, i64 %payload103), !dbg !42
  ret i64 %call105, !dbg !42

match.next102:                                    ; preds = %match.next96
  %match.cmp107 = icmp eq i64 %tag, 13, !dbg !42
  br i1 %match.cmp107, label %match.arm106, label %match.next108, !dbg !42

match.arm106:                                     ; preds = %match.next102
  %payload109 = ashr i64 %expr1, 8, !dbg !42
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !43, !tbaa !6
  %call111 = call i64 @codegen_fallback(i64 %ctx110, i64 %payload109), !dbg !43
  ret i64 %call111, !dbg !43

match.next108:                                    ; preds = %match.next102
  %match.cmp113 = icmp eq i64 %tag, 19, !dbg !43
  br i1 %match.cmp113, label %match.arm112, label %match.next114, !dbg !43

match.arm112:                                     ; preds = %match.next108
  %payload115 = ashr i64 %expr1, 8, !dbg !43
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !44, !tbaa !6
  %call117 = call i64 @codegen_target_ty_size(i64 %ctx116), !dbg !44
  %call118 = call i64 @LLVMConstInt(i64 %call117, i64 0, i64 0), !dbg !44
  ret i64 %call118, !dbg !44

match.next114:                                    ; preds = %match.next108
  %match.cmp120 = icmp eq i64 %tag, 20, !dbg !44
  br i1 %match.cmp120, label %match.arm119, label %match.next121, !dbg !44

match.arm119:                                     ; preds = %match.next114
  %payload122 = ashr i64 %expr1, 8, !dbg !44
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !45, !tbaa !6
  %call124 = call i64 @codegen_closure(i64 %ctx123, i64 %payload122), !dbg !45
  ret i64 %call124, !dbg !45

match.next121:                                    ; preds = %match.next114
  %match.cmp126 = icmp eq i64 %tag, 21, !dbg !45
  br i1 %match.cmp126, label %match.arm125, label %match.next127, !dbg !45

match.arm125:                                     ; preds = %match.next121
  %payload128 = ashr i64 %expr1, 8, !dbg !45
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !46, !tbaa !6
  %call130 = call i64 @codegen_target_ty_size(i64 %ctx129), !dbg !46
  %call131 = call i64 @LLVMConstInt(i64 %call130, i64 0, i64 0), !dbg !46
  ret i64 %call131, !dbg !46

match.next127:                                    ; preds = %match.next121
  %match.cmp133 = icmp eq i64 %tag, 10, !dbg !46
  br i1 %match.cmp133, label %match.arm132, label %match.next134, !dbg !46

match.arm132:                                     ; preds = %match.next127
  %payload135 = ashr i64 %expr1, 8, !dbg !46
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !47, !tbaa !6
  %call137 = call i64 @codegen_slice(i64 %ctx136, i64 %payload135), !dbg !47
  ret i64 %call137, !dbg !47

match.next134:                                    ; preds = %match.next127
  %match.cmp139 = icmp eq i64 %tag, 11, !dbg !47
  br i1 %match.cmp139, label %match.arm138, label %match.next140, !dbg !47

match.arm138:                                     ; preds = %match.next134
  %payload141 = ashr i64 %expr1, 8, !dbg !47
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !48, !tbaa !6
  %call143 = call i64 @codegen_bitslice(i64 %ctx142, i64 %payload141), !dbg !48
  ret i64 %call143, !dbg !48

match.next140:                                    ; preds = %match.next134
  %match.cmp145 = icmp eq i64 %tag, 23, !dbg !48
  br i1 %match.cmp145, label %match.arm144, label %match.next146, !dbg !48

match.arm144:                                     ; preds = %match.next140
  %payload147 = ashr i64 %expr1, 8, !dbg !48
  %call148 = call i64 @AwaitExpr.__field_get_inner(i64 %payload147), !dbg !49
  %inner = alloca i64, align 8, !dbg !49
  store i64 %call148, ptr %inner, align 8, !dbg !49
    #dbg_declare(ptr %inner, !20, !DIExpression(), !50)
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !51, !tbaa !6
  %call150 = call i64 @codegen_expr(i64 %ctx149, i64 %call148), !dbg !51
  ret i64 %call150, !dbg !51

match.next146:                                    ; preds = %match.next140
  %match.cmp152 = icmp eq i64 %tag, 25, !dbg !51
  br i1 %match.cmp152, label %match.arm151, label %match.end, !dbg !51

match.arm151:                                     ; preds = %match.next146
  %payload153 = ashr i64 %expr1, 8, !dbg !51
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !21, !tbaa !6
  %call155 = call i64 @codegen_cast(i64 %ctx154, i64 %payload153), !dbg !21
  ret i64 %call155, !dbg !21
}

define internal i64 @codegen_int_lit(i64 %0, i64 %1) !dbg !52 {
entry:
  %ctx = alloca i64, align 8, !dbg !22
  store i64 %0, ptr %ctx, align 8, !dbg !22
  %e = alloca i64, align 8, !dbg !22
  store i64 %1, ptr %e, align 8, !dbg !22
  %e1 = load i64, ptr %e, align 8, !dbg !55, !tbaa !6
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !55
  %value = load i64, ptr %field, align 8, !dbg !55
  %call = call i64 @parse_int_value(i64 %value), !dbg !55
  %val = alloca i64, align 8, !dbg !55
  store i64 %call, ptr %val, align 8, !dbg !55
    #dbg_declare(ptr %val, !54, !DIExpression(), !56)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !57, !tbaa !6
  %call3 = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !57
  %call4 = call i64 @LLVMConstInt(i64 %call3, i64 %call, i64 0), !dbg !57
  ret i64 %call4, !dbg !57
}

define internal i64 @codegen_float_lit(i64 %0, i64 %1) !dbg !58 {
entry:
  %ctx = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %ctx, align 8, !dbg !57
  %e = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %e, align 8, !dbg !57
  %e1 = load i64, ptr %e, align 8, !dbg !62, !tbaa !6
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !62
  %value = load i64, ptr %field, align 8, !dbg !62
  %call = call i64 @strlen(i64 %value), !dbg !62
  %len = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %len, align 8, !dbg !62
    #dbg_declare(ptr %len, !60, !DIExpression(), !63)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !64, !tbaa !6
  %s.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !64
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 12, !dbg !64
  %ty_f64 = load i64, ptr %field4, align 8, !dbg !64
  %e5 = load i64, ptr %e, align 8, !dbg !64, !tbaa !6
  %s.ptr6 = inttoptr i64 %e5 to ptr, !dbg !64
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !64
  %value8 = load i64, ptr %field7, align 8, !dbg !64
  %call9 = call i64 @LLVMConstRealOfStringAndSize(i64 %ty_f64, i64 %value8, i64 %call), !dbg !64
  %float_val = alloca i64, align 8, !dbg !64
  store i64 %call9, ptr %float_val, align 8, !dbg !64
    #dbg_declare(ptr %float_val, !61, !DIExpression(), !65)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !66, !tbaa !6
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !66
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !66
  %builder = load i64, ptr %field12, align 8, !dbg !66
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !66, !tbaa !6
  %call14 = call i64 @codegen_target_ty_size(i64 %ctx13), !dbg !66
  %call15 = call i64 @LLVMBuildBitCast(i64 %builder, i64 %call9, i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !66
  ret i64 %call15, !dbg !66
}

define internal i64 @codegen_bool_lit(i64 %0, i64 %1) !dbg !67 {
entry:
  %ctx = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %ctx, align 8, !dbg !66
  %e = alloca i64, align 8, !dbg !66
  store i64 %1, ptr %e, align 8, !dbg !66
  %e1 = load i64, ptr %e, align 8, !dbg !66, !tbaa !6
  %s.ptr = inttoptr i64 %e1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !66
  %value = load i64, ptr %field, align 8, !dbg !66
  %cond = trunc i64 %value to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !68, !tbaa !6
  %call = call i64 @codegen_target_ty_size(i64 %ctx2), !dbg !68
  %call3 = call i64 @LLVMConstInt(i64 %call, i64 1, i64 0), !dbg !68
  ret i64 %call3, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !69, !tbaa !6
  %call5 = call i64 @codegen_target_ty_size(i64 %ctx4), !dbg !69
  %call6 = call i64 @LLVMConstInt(i64 %call5, i64 0, i64 0), !dbg !69
  ret i64 %call6, !dbg !69
}

declare i64 @codegen_string_lit(i64, i64)

declare i64 @codegen_interpolated_string_expr(i64, i64)

define i64 @codegen_ident(i64 %0, i64 %1) !dbg !70 {
entry:
  %ctx = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %ctx, align 8, !dbg !69
  %e = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %e, align 8, !dbg !69
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !77, !tbaa !6
  %e2 = load i64, ptr %e, align 8, !dbg !77, !tbaa !6
  %s.ptr = inttoptr i64 %e2 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !77
  %name = load i64, ptr %field, align 8, !dbg !77
  %call = call i64 @lookup_sym(i64 %ctx1, i64 %name), !dbg !77
  %val = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %val, align 8, !dbg !77
    #dbg_declare(ptr %val, !72, !DIExpression(), !78)
  %ne = icmp ne i64 %call, 0, !dbg !77
  %ne.i64 = zext i1 %ne to i64, !dbg !77
  %cond = trunc i64 %ne.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !77, !tbaa !6
  %e4 = load i64, ptr %e, align 8, !dbg !77, !tbaa !6
  %s.ptr5 = inttoptr i64 %e4 to ptr, !dbg !77
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !77
  %name7 = load i64, ptr %field6, align 8, !dbg !77
  %call8 = call i64 @sym_needs_load(i64 %ctx3, i64 %name7), !dbg !77
  %cond9 = trunc i64 %call8 to i1, !dbg !77
  br i1 %cond9, label %then10, label %else11, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !80, !tbaa !6
  %s.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !80
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 1, !dbg !80
  %module = load i64, ptr %field58, align 8, !dbg !80
  %e59 = load i64, ptr %e, align 8, !dbg !80, !tbaa !6
  %s.ptr60 = inttoptr i64 %e59 to ptr, !dbg !80
  %field61 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr60, i32 0, i32 0, !dbg !80
  %name62 = load i64, ptr %field61, align 8, !dbg !80
  %call63 = call i64 @LLVMGetNamedFunction(i64 %module, i64 %name62), !dbg !80
  %fn_val = alloca i64, align 8, !dbg !80
  store i64 %call63, ptr %fn_val, align 8, !dbg !80
    #dbg_declare(ptr %fn_val, !76, !DIExpression(), !81)
  %ne64 = icmp ne i64 %call63, 0, !dbg !80
  %ne.i6465 = zext i1 %ne64 to i64, !dbg !80
  %cond66 = trunc i64 %ne.i6465 to i1, !dbg !80
  br i1 %cond66, label %then67, label %else68, !dbg !80

then10:                                           ; preds = %then
  %call13 = call i64 @abi_is_typed(), !dbg !77
  %ne14 = icmp ne i64 %call13, 0, !dbg !77
  %ne.i6415 = zext i1 %ne14 to i64, !dbg !77
  %cond16 = trunc i64 %ne.i6415 to i1, !dbg !77
  br i1 %cond16, label %then17, label %else18, !dbg !77

else11:                                           ; preds = %then
  br label %merge12, !dbg !82

merge12:                                          ; preds = %else11
  ret i64 %call, !dbg !79

then17:                                           ; preds = %then10
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !83, !tbaa !6
  %e21 = load i64, ptr %e, align 8, !dbg !83, !tbaa !6
  %s.ptr22 = inttoptr i64 %e21 to ptr, !dbg !83
  %field23 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !83
  %name24 = load i64, ptr %field23, align 8, !dbg !83
  %call25 = call i64 @lookup_sym_type(i64 %ctx20, i64 %name24), !dbg !83
  %sym_type = alloca i64, align 8, !dbg !83
  store i64 %call25, ptr %sym_type, align 8, !dbg !83
    #dbg_declare(ptr %sym_type, !73, !DIExpression(), !84)
  %call26 = call i64 @is_ptr_type(i64 %call25), !dbg !83
  %cond27 = trunc i64 %call26 to i1, !dbg !83
  br i1 %cond27, label %then28, label %else29, !dbg !83

else18:                                           ; preds = %then10
  br label %merge19, !dbg !85

merge19:                                          ; preds = %else18, %merge30
  %ifval = phi i64 [ 0, %merge30 ], [ 0, %else18 ], !dbg !85
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !86, !tbaa !6
  %s.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !86
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !86
  %builder46 = load i64, ptr %field45, align 8, !dbg !86
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !86, !tbaa !6
  %call48 = call i64 @codegen_target_ty_size(i64 %ctx47), !dbg !86
  %e49 = load i64, ptr %e, align 8, !dbg !86, !tbaa !6
  %s.ptr50 = inttoptr i64 %e49 to ptr, !dbg !86
  %field51 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr50, i32 0, i32 0, !dbg !86
  %name52 = load i64, ptr %field51, align 8, !dbg !86
  %call53 = call i64 @LLVMBuildLoad2(i64 %builder46, i64 %call48, i64 %call, i64 %name52), !dbg !86
  %ld54 = alloca i64, align 8, !dbg !86
  store i64 %call53, ptr %ld54, align 8, !dbg !86
    #dbg_declare(ptr %ld54, !75, !DIExpression(), !87)
  %call55 = call i64 @tbaa_tag_load_i64(i64 %call53), !dbg !86
  ret i64 %call53, !dbg !82

then28:                                           ; preds = %then17
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !88, !tbaa !6
  %s.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !88
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 2, !dbg !88
  %builder = load i64, ptr %field33, align 8, !dbg !88
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !88, !tbaa !6
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !88
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 13, !dbg !88
  %ty_ptr = load i64, ptr %field36, align 8, !dbg !88
  %e37 = load i64, ptr %e, align 8, !dbg !88, !tbaa !6
  %s.ptr38 = inttoptr i64 %e37 to ptr, !dbg !88
  %field39 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !88
  %name40 = load i64, ptr %field39, align 8, !dbg !88
  %call41 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_ptr, i64 %call, i64 %name40), !dbg !88
  %ld = alloca i64, align 8, !dbg !88
  store i64 %call41, ptr %ld, align 8, !dbg !88
    #dbg_declare(ptr %ld, !74, !DIExpression(), !89)
  %call42 = call i64 @tbaa_tag_load_ptr(i64 %call41), !dbg !88
  ret i64 %call41, !dbg !85

else29:                                           ; preds = %then17
  br label %merge30, !dbg !85

merge30:                                          ; preds = %else29
  br label %merge19, !dbg !85

then67:                                           ; preds = %merge
  ret i64 %call63, !dbg !90

else68:                                           ; preds = %merge
  br label %merge69, !dbg !90

merge69:                                          ; preds = %else68
  ret i64 0, !dbg !91
}

define internal i64 @codegen_binary(i64 %0, i64 %1) !dbg !92 {
entry:
  %ctx = alloca i64, align 8, !dbg !158
  store i64 %0, ptr %ctx, align 8, !dbg !158
  %e = alloca i64, align 8, !dbg !158
  store i64 %1, ptr %e, align 8, !dbg !158
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !165, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !165
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !165
  %builder = load i64, ptr %field, align 8, !dbg !165
  %b = alloca i64, align 8, !dbg !165
  store i64 %builder, ptr %b, align 8, !dbg !165
    #dbg_declare(ptr %b, !94, !DIExpression(), !166)
  %e2 = load i64, ptr %e, align 8, !dbg !165, !tbaa !6
  %s.ptr3 = inttoptr i64 %e2 to ptr, !dbg !165
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !165
  %op = load i64, ptr %field4, align 8, !dbg !165
  %match.res = alloca i64, align 8, !dbg !165
  store i64 0, ptr %match.res, align 8, !dbg !165
  %tag = and i64 %op, 255, !dbg !165
  %match.cmp = icmp eq i64 %tag, 30, !dbg !165
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !165

match.end:                                        ; preds = %match.arm116
  %match.val = load i64, ptr %match.res, align 8, !dbg !167
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !168, !tbaa !6
  %e118 = load i64, ptr %e, align 8, !dbg !168, !tbaa !6
  %s.ptr119 = inttoptr i64 %e118 to ptr, !dbg !168
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 0, !dbg !168
  %left121 = load i64, ptr %field120, align 8, !dbg !168
  %call122 = call i64 @codegen_expr(i64 %ctx117, i64 %left121), !dbg !168
  %lhs123 = alloca i64, align 8, !dbg !168
  store i64 %call122, ptr %lhs123, align 8, !dbg !168
    #dbg_declare(ptr %lhs123, !114, !DIExpression(), !169)
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !170, !tbaa !6
  %e125 = load i64, ptr %e, align 8, !dbg !170, !tbaa !6
  %s.ptr126 = inttoptr i64 %e125 to ptr, !dbg !170
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 3, !dbg !170
  %right128 = load i64, ptr %field127, align 8, !dbg !170
  %call129 = call i64 @codegen_expr(i64 %ctx124, i64 %right128), !dbg !170
  %rhs130 = alloca i64, align 8, !dbg !170
  store i64 %call129, ptr %rhs130, align 8, !dbg !170
    #dbg_declare(ptr %rhs130, !115, !DIExpression(), !171)
  %eq131 = icmp eq i64 %call122, 0, !dbg !170
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !170
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !170
  br i1 %cond133, label %then134, label %else135, !dbg !170

match.arm:                                        ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !172, !tbaa !6
  %e6 = load i64, ptr %e, align 8, !dbg !172, !tbaa !6
  %s.ptr7 = inttoptr i64 %e6 to ptr, !dbg !172
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 0, !dbg !172
  %left = load i64, ptr %field8, align 8, !dbg !172
  %call = call i64 @codegen_expr(i64 %ctx5, i64 %left), !dbg !172
  %lhs = alloca i64, align 8, !dbg !172
  store i64 %call, ptr %lhs, align 8, !dbg !172
    #dbg_declare(ptr %lhs, !95, !DIExpression(), !173)
  %eq = icmp eq i64 %call, 0, !dbg !172
  %eq.i64 = zext i1 %eq to i64, !dbg !172
  %cond = trunc i64 %eq.i64 to i1, !dbg !172
  br i1 %cond, label %then, label %else, !dbg !172

match.next:                                       ; preds = %entry
  %match.cmp52 = icmp eq i64 %tag, 31, !dbg !174
  br i1 %match.cmp52, label %match.arm51, label %match.next53, !dbg !174

then:                                             ; preds = %match.arm
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !175, !tbaa !6
  %call10 = call i64 @codegen_target_ty_size(i64 %ctx9), !dbg !175
  %call11 = call i64 @LLVMConstInt(i64 %call10, i64 0, i64 0), !dbg !175
  ret i64 %call11, !dbg !175

else:                                             ; preds = %match.arm
  br label %merge, !dbg !175

merge:                                            ; preds = %else
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !176, !tbaa !6
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !176
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !176
  %ty_i1 = load i64, ptr %field14, align 8, !dbg !176
  %call15 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %call, i64 %ty_i1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !176
  %lhs_i1 = alloca i64, align 8, !dbg !176
  store i64 %call15, ptr %lhs_i1, align 8, !dbg !176
    #dbg_declare(ptr %lhs_i1, !96, !DIExpression(), !177)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !178, !tbaa !6
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !178
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 22, !dbg !178
  %current_fn = load i64, ptr %field18, align 8, !dbg !178
  %fn_val = alloca i64, align 8, !dbg !178
  store i64 %current_fn, ptr %fn_val, align 8, !dbg !178
    #dbg_declare(ptr %fn_val, !97, !DIExpression(), !179)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !180, !tbaa !6
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !180
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !180
  %llvm_ctx = load i64, ptr %field21, align 8, !dbg !180
  %call22 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !180
  %rhs_bb = alloca i64, align 8, !dbg !180
  store i64 %call22, ptr %rhs_bb, align 8, !dbg !180
    #dbg_declare(ptr %rhs_bb, !98, !DIExpression(), !181)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !182, !tbaa !6
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !182
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !182
  %llvm_ctx26 = load i64, ptr %field25, align 8, !dbg !182
  %call27 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx26, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !182
  %merge_bb = alloca i64, align 8, !dbg !182
  store i64 %call27, ptr %merge_bb, align 8, !dbg !182
    #dbg_declare(ptr %merge_bb, !99, !DIExpression(), !183)
  %call28 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call15, i64 %call22, i64 %call27), !dbg !182
  %call29 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !184
  %lhs_bb = alloca i64, align 8, !dbg !184
  store i64 %call29, ptr %lhs_bb, align 8, !dbg !184
    #dbg_declare(ptr %lhs_bb, !100, !DIExpression(), !185)
  %call30 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call22), !dbg !184
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !186, !tbaa !6
  %e32 = load i64, ptr %e, align 8, !dbg !186, !tbaa !6
  %s.ptr33 = inttoptr i64 %e32 to ptr, !dbg !186
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !186
  %right = load i64, ptr %field34, align 8, !dbg !186
  %call35 = call i64 @codegen_expr(i64 %ctx31, i64 %right), !dbg !186
  %rhs = alloca i64, align 8, !dbg !186
  store i64 %call35, ptr %rhs, align 8, !dbg !186
    #dbg_declare(ptr %rhs, !101, !DIExpression(), !187)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !188, !tbaa !6
  %s.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !188
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 6, !dbg !188
  %ty_i139 = load i64, ptr %field38, align 8, !dbg !188
  %call40 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %call35, i64 %ty_i139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !188
  %rhs_i1 = alloca i64, align 8, !dbg !188
  store i64 %call40, ptr %rhs_i1, align 8, !dbg !188
    #dbg_declare(ptr %rhs_i1, !102, !DIExpression(), !189)
  %call41 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !190
  %rhs_exit = alloca i64, align 8, !dbg !190
  store i64 %call41, ptr %rhs_exit, align 8, !dbg !190
    #dbg_declare(ptr %rhs_exit, !103, !DIExpression(), !191)
  %call42 = call i64 @LLVMBuildBr(i64 %builder, i64 %call27), !dbg !190
  %call43 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call27), !dbg !190
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !6
  %call45 = call i64 @codegen_target_ty_size(i64 %ctx44), !dbg !192
  %call46 = call i64 @LLVMBuildPhi(i64 %builder, i64 %call45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !192
  %phi = alloca i64, align 8, !dbg !192
  store i64 %call46, ptr %phi, align 8, !dbg !192
    #dbg_declare(ptr %phi, !104, !DIExpression(), !193)
  %ctx47 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !6
  %call48 = call i64 @codegen_target_ty_size(i64 %ctx47), !dbg !192
  %call49 = call i64 @LLVMConstInt(i64 %call48, i64 0, i64 0), !dbg !192
  %call50 = call i64 @vela_phi_add_incoming2(i64 %call46, i64 %call49, i64 %call29, i64 %call35, i64 %call41), !dbg !192
  ret i64 %call46, !dbg !174

match.arm51:                                      ; preds = %match.next
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !194, !tbaa !6
  %e55 = load i64, ptr %e, align 8, !dbg !194, !tbaa !6
  %s.ptr56 = inttoptr i64 %e55 to ptr, !dbg !194
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 0, !dbg !194
  %left58 = load i64, ptr %field57, align 8, !dbg !194
  %call59 = call i64 @codegen_expr(i64 %ctx54, i64 %left58), !dbg !194
  %lhs60 = alloca i64, align 8, !dbg !194
  store i64 %call59, ptr %lhs60, align 8, !dbg !194
    #dbg_declare(ptr %lhs60, !105, !DIExpression(), !195)
  %eq61 = icmp eq i64 %call59, 0, !dbg !194
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !194
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !194
  br i1 %cond63, label %then64, label %else65, !dbg !194

match.next53:                                     ; preds = %match.next
  br label %match.arm116, !dbg !167

then64:                                           ; preds = %match.arm51
  %ctx67 = load i64, ptr %ctx, align 8, !dbg !196, !tbaa !6
  %call68 = call i64 @codegen_target_ty_size(i64 %ctx67), !dbg !196
  %call69 = call i64 @LLVMConstInt(i64 %call68, i64 0, i64 0), !dbg !196
  ret i64 %call69, !dbg !196

else65:                                           ; preds = %match.arm51
  br label %merge66, !dbg !196

merge66:                                          ; preds = %else65
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !197, !tbaa !6
  %s.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !197
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 6, !dbg !197
  %ty_i173 = load i64, ptr %field72, align 8, !dbg !197
  %call74 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %call59, i64 %ty_i173, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !197
  %lhs_i175 = alloca i64, align 8, !dbg !197
  store i64 %call74, ptr %lhs_i175, align 8, !dbg !197
    #dbg_declare(ptr %lhs_i175, !106, !DIExpression(), !198)
  %ctx76 = load i64, ptr %ctx, align 8, !dbg !199, !tbaa !6
  %s.ptr77 = inttoptr i64 %ctx76 to ptr, !dbg !199
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 22, !dbg !199
  %current_fn79 = load i64, ptr %field78, align 8, !dbg !199
  %fn_val80 = alloca i64, align 8, !dbg !199
  store i64 %current_fn79, ptr %fn_val80, align 8, !dbg !199
    #dbg_declare(ptr %fn_val80, !107, !DIExpression(), !200)
  %ctx81 = load i64, ptr %ctx, align 8, !dbg !201, !tbaa !6
  %s.ptr82 = inttoptr i64 %ctx81 to ptr, !dbg !201
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 0, !dbg !201
  %llvm_ctx84 = load i64, ptr %field83, align 8, !dbg !201
  %call85 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx84, i64 %current_fn79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !201
  %rhs_bb86 = alloca i64, align 8, !dbg !201
  store i64 %call85, ptr %rhs_bb86, align 8, !dbg !201
    #dbg_declare(ptr %rhs_bb86, !108, !DIExpression(), !202)
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !203, !tbaa !6
  %s.ptr88 = inttoptr i64 %ctx87 to ptr, !dbg !203
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 0, !dbg !203
  %llvm_ctx90 = load i64, ptr %field89, align 8, !dbg !203
  %call91 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx90, i64 %current_fn79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !203
  %merge_bb92 = alloca i64, align 8, !dbg !203
  store i64 %call91, ptr %merge_bb92, align 8, !dbg !203
    #dbg_declare(ptr %merge_bb92, !109, !DIExpression(), !204)
  %call93 = call i64 @LLVMBuildCondBr(i64 %builder, i64 %call74, i64 %call91, i64 %call85), !dbg !203
  %call94 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !205
  %lhs_bb95 = alloca i64, align 8, !dbg !205
  store i64 %call94, ptr %lhs_bb95, align 8, !dbg !205
    #dbg_declare(ptr %lhs_bb95, !110, !DIExpression(), !206)
  %call96 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call85), !dbg !205
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !207, !tbaa !6
  %e98 = load i64, ptr %e, align 8, !dbg !207, !tbaa !6
  %s.ptr99 = inttoptr i64 %e98 to ptr, !dbg !207
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 3, !dbg !207
  %right101 = load i64, ptr %field100, align 8, !dbg !207
  %call102 = call i64 @codegen_expr(i64 %ctx97, i64 %right101), !dbg !207
  %rhs103 = alloca i64, align 8, !dbg !207
  store i64 %call102, ptr %rhs103, align 8, !dbg !207
    #dbg_declare(ptr %rhs103, !111, !DIExpression(), !208)
  %call104 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !209
  %rhs_exit105 = alloca i64, align 8, !dbg !209
  store i64 %call104, ptr %rhs_exit105, align 8, !dbg !209
    #dbg_declare(ptr %rhs_exit105, !112, !DIExpression(), !210)
  %call106 = call i64 @LLVMBuildBr(i64 %builder, i64 %call91), !dbg !209
  %call107 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder, i64 %call91), !dbg !209
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !6
  %call109 = call i64 @codegen_target_ty_size(i64 %ctx108), !dbg !211
  %call110 = call i64 @LLVMBuildPhi(i64 %builder, i64 %call109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !211
  %phi111 = alloca i64, align 8, !dbg !211
  store i64 %call110, ptr %phi111, align 8, !dbg !211
    #dbg_declare(ptr %phi111, !113, !DIExpression(), !212)
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !211, !tbaa !6
  %call113 = call i64 @codegen_target_ty_size(i64 %ctx112), !dbg !211
  %call114 = call i64 @LLVMConstInt(i64 %call113, i64 1, i64 0), !dbg !211
  %call115 = call i64 @vela_phi_add_incoming2(i64 %call110, i64 %call114, i64 %call94, i64 %call102, i64 %call104), !dbg !211
  ret i64 %call110, !dbg !167

match.arm116:                                     ; preds = %match.next53
  br label %match.end, !dbg !167

then134:                                          ; preds = %match.end
  %ctx137 = load i64, ptr %ctx, align 8, !dbg !213, !tbaa !6
  %call138 = call i64 @codegen_target_ty_size(i64 %ctx137), !dbg !213
  %call139 = call i64 @LLVMConstInt(i64 %call138, i64 0, i64 0), !dbg !213
  ret i64 %call139, !dbg !213

else135:                                          ; preds = %match.end
  br label %merge136, !dbg !213

merge136:                                         ; preds = %else135
  %eq140 = icmp eq i64 %call129, 0, !dbg !213
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !213
  %cond142 = trunc i64 %eq.i64141 to i1, !dbg !213
  br i1 %cond142, label %then143, label %else144, !dbg !213

then143:                                          ; preds = %merge136
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !214, !tbaa !6
  %call147 = call i64 @codegen_target_ty_size(i64 %ctx146), !dbg !214
  %call148 = call i64 @LLVMConstInt(i64 %call147, i64 0, i64 0), !dbg !214
  ret i64 %call148, !dbg !214

else144:                                          ; preds = %merge136
  br label %merge145, !dbg !214

merge145:                                         ; preds = %else144
  %e149 = load i64, ptr %e, align 8, !dbg !214, !tbaa !6
  %s.ptr150 = inttoptr i64 %e149 to ptr, !dbg !214
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 1, !dbg !214
  %op152 = load i64, ptr %field151, align 8, !dbg !214
  %match.res153 = alloca i64, align 8, !dbg !214
  store i64 0, ptr %match.res153, align 8, !dbg !214
  %tag154 = and i64 %op152, 255, !dbg !214
  %match.cmp157 = icmp eq i64 %tag154, 73, !dbg !214
  br i1 %match.cmp157, label %match.arm156, label %match.next158, !dbg !214

match.end155:                                     ; No predecessors!
  %match.val797 = load i64, ptr %match.res153, align 8, !dbg !215
  %ctx798 = load i64, ptr %ctx, align 8, !dbg !216, !tbaa !6
  %call799 = call i64 @codegen_target_ty_size(i64 %ctx798), !dbg !216
  %call800 = call i64 @LLVMConstInt(i64 %call799, i64 0, i64 0), !dbg !216
  ret i64 %call800, !dbg !216

match.arm156:                                     ; preds = %merge145
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !214, !tbaa !6
  %e160 = load i64, ptr %e, align 8, !dbg !214, !tbaa !6
  %s.ptr161 = inttoptr i64 %e160 to ptr, !dbg !214
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 0, !dbg !214
  %left163 = load i64, ptr %field162, align 8, !dbg !214
  %call164 = call i64 @expr_is_string(i64 %ctx159, i64 %left163), !dbg !214
  %or.l = trunc i64 %call164 to i1, !dbg !214
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !214

match.next158:                                    ; preds = %merge145
  %match.cmp205 = icmp eq i64 %tag154, 74, !dbg !217
  br i1 %match.cmp205, label %match.arm204, label %match.next206, !dbg !217

or.rhs:                                           ; preds = %match.arm156
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !214, !tbaa !6
  %e166 = load i64, ptr %e, align 8, !dbg !214, !tbaa !6
  %s.ptr167 = inttoptr i64 %e166 to ptr, !dbg !214
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 3, !dbg !214
  %right169 = load i64, ptr %field168, align 8, !dbg !214
  %call170 = call i64 @expr_is_string(i64 %ctx165, i64 %right169), !dbg !214
  br label %or.merge, !dbg !214

or.merge:                                         ; preds = %or.rhs, %match.arm156
  %or = phi i64 [ 1, %match.arm156 ], [ %call170, %or.rhs ], !dbg !214
  %cond171 = trunc i64 %or to i1, !dbg !214
  br i1 %cond171, label %then172, label %else173, !dbg !214

then172:                                          ; preds = %or.merge
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !218, !tbaa !6
  %call176 = call i64 @interp_concat(i64 %ctx175, i64 %call122, i64 %call129), !dbg !218
  ret i64 %call176, !dbg !218

else173:                                          ; preds = %or.merge
  br label %merge174, !dbg !218

merge174:                                         ; preds = %else173
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !218, !tbaa !6
  %e178 = load i64, ptr %e, align 8, !dbg !218, !tbaa !6
  %s.ptr179 = inttoptr i64 %e178 to ptr, !dbg !218
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 0, !dbg !218
  %left181 = load i64, ptr %field180, align 8, !dbg !218
  %call182 = call i64 @expr_is_float(i64 %ctx177, i64 %left181), !dbg !218
  %or.l183 = trunc i64 %call182 to i1, !dbg !218
  br i1 %or.l183, label %or.merge185, label %or.rhs184, !dbg !218

or.rhs184:                                        ; preds = %merge174
  %ctx186 = load i64, ptr %ctx, align 8, !dbg !218, !tbaa !6
  %e187 = load i64, ptr %e, align 8, !dbg !218, !tbaa !6
  %s.ptr188 = inttoptr i64 %e187 to ptr, !dbg !218
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 3, !dbg !218
  %right190 = load i64, ptr %field189, align 8, !dbg !218
  %call191 = call i64 @expr_is_float(i64 %ctx186, i64 %right190), !dbg !218
  br label %or.merge185, !dbg !218

or.merge185:                                      ; preds = %or.rhs184, %merge174
  %or192 = phi i64 [ 1, %merge174 ], [ %call191, %or.rhs184 ], !dbg !218
  %cond193 = trunc i64 %or192 to i1, !dbg !218
  br i1 %cond193, label %then194, label %else195, !dbg !218

then194:                                          ; preds = %or.merge185
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !219, !tbaa !6
  %call198 = call i64 @float_binop(i64 %ctx197, i64 %call122, i64 %call129, i64 0), !dbg !219
  ret i64 %call198, !dbg !219

else195:                                          ; preds = %or.merge185
  br label %merge196, !dbg !219

merge196:                                         ; preds = %else195
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !6
  %call200 = call i64 @icmp_ensure_lhs_int(i64 %ctx199, i64 %call122), !dbg !217
  %ctx201 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !6
  %call202 = call i64 @icmp_ensure_rhs_int(i64 %ctx201, i64 %call129), !dbg !217
  %call203 = call i64 @LLVMBuildAdd(i64 %builder, i64 %call200, i64 %call202, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !217
  ret i64 %call203, !dbg !217

match.arm204:                                     ; preds = %match.next158
  %ctx207 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !6
  %e208 = load i64, ptr %e, align 8, !dbg !217, !tbaa !6
  %s.ptr209 = inttoptr i64 %e208 to ptr, !dbg !217
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr209, i32 0, i32 0, !dbg !217
  %left211 = load i64, ptr %field210, align 8, !dbg !217
  %call212 = call i64 @expr_is_float(i64 %ctx207, i64 %left211), !dbg !217
  %or.l213 = trunc i64 %call212 to i1, !dbg !217
  br i1 %or.l213, label %or.merge215, label %or.rhs214, !dbg !217

match.next206:                                    ; preds = %match.next158
  %match.cmp235 = icmp eq i64 %tag154, 75, !dbg !220
  br i1 %match.cmp235, label %match.arm234, label %match.next236, !dbg !220

or.rhs214:                                        ; preds = %match.arm204
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !217, !tbaa !6
  %e217 = load i64, ptr %e, align 8, !dbg !217, !tbaa !6
  %s.ptr218 = inttoptr i64 %e217 to ptr, !dbg !217
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr218, i32 0, i32 3, !dbg !217
  %right220 = load i64, ptr %field219, align 8, !dbg !217
  %call221 = call i64 @expr_is_float(i64 %ctx216, i64 %right220), !dbg !217
  br label %or.merge215, !dbg !217

or.merge215:                                      ; preds = %or.rhs214, %match.arm204
  %or222 = phi i64 [ 1, %match.arm204 ], [ %call221, %or.rhs214 ], !dbg !217
  %cond223 = trunc i64 %or222 to i1, !dbg !217
  br i1 %cond223, label %then224, label %else225, !dbg !217

then224:                                          ; preds = %or.merge215
  %ctx227 = load i64, ptr %ctx, align 8, !dbg !221, !tbaa !6
  %call228 = call i64 @float_binop(i64 %ctx227, i64 %call122, i64 %call129, i64 1), !dbg !221
  ret i64 %call228, !dbg !221

else225:                                          ; preds = %or.merge215
  br label %merge226, !dbg !221

merge226:                                         ; preds = %else225
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !220, !tbaa !6
  %call230 = call i64 @icmp_ensure_lhs_int(i64 %ctx229, i64 %call122), !dbg !220
  %ctx231 = load i64, ptr %ctx, align 8, !dbg !220, !tbaa !6
  %call232 = call i64 @icmp_ensure_rhs_int(i64 %ctx231, i64 %call129), !dbg !220
  %call233 = call i64 @LLVMBuildSub(i64 %builder, i64 %call230, i64 %call232, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !220
  ret i64 %call233, !dbg !220

match.arm234:                                     ; preds = %match.next206
  %ctx237 = load i64, ptr %ctx, align 8, !dbg !220, !tbaa !6
  %e238 = load i64, ptr %e, align 8, !dbg !220, !tbaa !6
  %s.ptr239 = inttoptr i64 %e238 to ptr, !dbg !220
  %field240 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr239, i32 0, i32 0, !dbg !220
  %left241 = load i64, ptr %field240, align 8, !dbg !220
  %call242 = call i64 @expr_is_float(i64 %ctx237, i64 %left241), !dbg !220
  %or.l243 = trunc i64 %call242 to i1, !dbg !220
  br i1 %or.l243, label %or.merge245, label %or.rhs244, !dbg !220

match.next236:                                    ; preds = %match.next206
  %match.cmp265 = icmp eq i64 %tag154, 76, !dbg !222
  br i1 %match.cmp265, label %match.arm264, label %match.next266, !dbg !222

or.rhs244:                                        ; preds = %match.arm234
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !220, !tbaa !6
  %e247 = load i64, ptr %e, align 8, !dbg !220, !tbaa !6
  %s.ptr248 = inttoptr i64 %e247 to ptr, !dbg !220
  %field249 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr248, i32 0, i32 3, !dbg !220
  %right250 = load i64, ptr %field249, align 8, !dbg !220
  %call251 = call i64 @expr_is_float(i64 %ctx246, i64 %right250), !dbg !220
  br label %or.merge245, !dbg !220

or.merge245:                                      ; preds = %or.rhs244, %match.arm234
  %or252 = phi i64 [ 1, %match.arm234 ], [ %call251, %or.rhs244 ], !dbg !220
  %cond253 = trunc i64 %or252 to i1, !dbg !220
  br i1 %cond253, label %then254, label %else255, !dbg !220

then254:                                          ; preds = %or.merge245
  %ctx257 = load i64, ptr %ctx, align 8, !dbg !223, !tbaa !6
  %call258 = call i64 @float_binop(i64 %ctx257, i64 %call122, i64 %call129, i64 2), !dbg !223
  ret i64 %call258, !dbg !223

else255:                                          ; preds = %or.merge245
  br label %merge256, !dbg !223

merge256:                                         ; preds = %else255
  %ctx259 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !6
  %call260 = call i64 @icmp_ensure_lhs_int(i64 %ctx259, i64 %call122), !dbg !222
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !6
  %call262 = call i64 @icmp_ensure_rhs_int(i64 %ctx261, i64 %call129), !dbg !222
  %call263 = call i64 @LLVMBuildMul(i64 %builder, i64 %call260, i64 %call262, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !222
  ret i64 %call263, !dbg !222

match.arm264:                                     ; preds = %match.next236
  %ctx267 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !6
  %e268 = load i64, ptr %e, align 8, !dbg !222, !tbaa !6
  %s.ptr269 = inttoptr i64 %e268 to ptr, !dbg !222
  %field270 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr269, i32 0, i32 0, !dbg !222
  %left271 = load i64, ptr %field270, align 8, !dbg !222
  %call272 = call i64 @expr_is_float(i64 %ctx267, i64 %left271), !dbg !222
  %or.l273 = trunc i64 %call272 to i1, !dbg !222
  br i1 %or.l273, label %or.merge275, label %or.rhs274, !dbg !222

match.next266:                                    ; preds = %match.next236
  %match.cmp295 = icmp eq i64 %tag154, 77, !dbg !224
  br i1 %match.cmp295, label %match.arm294, label %match.next296, !dbg !224

or.rhs274:                                        ; preds = %match.arm264
  %ctx276 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !6
  %e277 = load i64, ptr %e, align 8, !dbg !222, !tbaa !6
  %s.ptr278 = inttoptr i64 %e277 to ptr, !dbg !222
  %field279 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr278, i32 0, i32 3, !dbg !222
  %right280 = load i64, ptr %field279, align 8, !dbg !222
  %call281 = call i64 @expr_is_float(i64 %ctx276, i64 %right280), !dbg !222
  br label %or.merge275, !dbg !222

or.merge275:                                      ; preds = %or.rhs274, %match.arm264
  %or282 = phi i64 [ 1, %match.arm264 ], [ %call281, %or.rhs274 ], !dbg !222
  %cond283 = trunc i64 %or282 to i1, !dbg !222
  br i1 %cond283, label %then284, label %else285, !dbg !222

then284:                                          ; preds = %or.merge275
  %ctx287 = load i64, ptr %ctx, align 8, !dbg !225, !tbaa !6
  %call288 = call i64 @float_binop(i64 %ctx287, i64 %call122, i64 %call129, i64 3), !dbg !225
  ret i64 %call288, !dbg !225

else285:                                          ; preds = %or.merge275
  br label %merge286, !dbg !225

merge286:                                         ; preds = %else285
  %ctx289 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !6
  %call290 = call i64 @icmp_ensure_lhs_int(i64 %ctx289, i64 %call122), !dbg !224
  %ctx291 = load i64, ptr %ctx, align 8, !dbg !224, !tbaa !6
  %call292 = call i64 @icmp_ensure_rhs_int(i64 %ctx291, i64 %call129), !dbg !224
  %call293 = call i64 @LLVMBuildSDiv(i64 %builder, i64 %call290, i64 %call292, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !224
  ret i64 %call293, !dbg !224

match.arm294:                                     ; preds = %match.next266
  %ctx297 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !6
  %call298 = call i64 @icmp_ensure_lhs_int(i64 %ctx297, i64 %call122), !dbg !226
  %ctx299 = load i64, ptr %ctx, align 8, !dbg !226, !tbaa !6
  %call300 = call i64 @icmp_ensure_rhs_int(i64 %ctx299, i64 %call129), !dbg !226
  %call301 = call i64 @LLVMBuildSRem(i64 %builder, i64 %call298, i64 %call300, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !226
  ret i64 %call301, !dbg !226

match.next296:                                    ; preds = %match.next266
  %match.cmp303 = icmp eq i64 %tag154, 78, !dbg !226
  br i1 %match.cmp303, label %match.arm302, label %match.next304, !dbg !226

match.arm302:                                     ; preds = %match.next296
  %ctx305 = load i64, ptr %ctx, align 8, !dbg !227, !tbaa !6
  %call306 = call i64 @icmp_ensure_lhs_int(i64 %ctx305, i64 %call122), !dbg !227
  %ctx307 = load i64, ptr %ctx, align 8, !dbg !227, !tbaa !6
  %call308 = call i64 @icmp_ensure_rhs_int(i64 %ctx307, i64 %call129), !dbg !227
  %call309 = call i64 @LLVMBuildAnd(i64 %builder, i64 %call306, i64 %call308, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !227
  ret i64 %call309, !dbg !227

match.next304:                                    ; preds = %match.next296
  %match.cmp311 = icmp eq i64 %tag154, 79, !dbg !227
  br i1 %match.cmp311, label %match.arm310, label %match.next312, !dbg !227

match.arm310:                                     ; preds = %match.next304
  %ctx313 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !6
  %call314 = call i64 @icmp_ensure_lhs_int(i64 %ctx313, i64 %call122), !dbg !228
  %ctx315 = load i64, ptr %ctx, align 8, !dbg !228, !tbaa !6
  %call316 = call i64 @icmp_ensure_rhs_int(i64 %ctx315, i64 %call129), !dbg !228
  %call317 = call i64 @LLVMBuildOr(i64 %builder, i64 %call314, i64 %call316, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !228
  ret i64 %call317, !dbg !228

match.next312:                                    ; preds = %match.next304
  %match.cmp319 = icmp eq i64 %tag154, 80, !dbg !228
  br i1 %match.cmp319, label %match.arm318, label %match.next320, !dbg !228

match.arm318:                                     ; preds = %match.next312
  %ctx321 = load i64, ptr %ctx, align 8, !dbg !229, !tbaa !6
  %call322 = call i64 @icmp_ensure_lhs_int(i64 %ctx321, i64 %call122), !dbg !229
  %ctx323 = load i64, ptr %ctx, align 8, !dbg !229, !tbaa !6
  %call324 = call i64 @icmp_ensure_rhs_int(i64 %ctx323, i64 %call129), !dbg !229
  %call325 = call i64 @LLVMBuildXor(i64 %builder, i64 %call322, i64 %call324, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !229
  ret i64 %call325, !dbg !229

match.next320:                                    ; preds = %match.next312
  %match.cmp327 = icmp eq i64 %tag154, 82, !dbg !229
  br i1 %match.cmp327, label %match.arm326, label %match.next328, !dbg !229

match.arm326:                                     ; preds = %match.next320
  %ctx329 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !6
  %call330 = call i64 @icmp_ensure_lhs_int(i64 %ctx329, i64 %call122), !dbg !230
  %ctx331 = load i64, ptr %ctx, align 8, !dbg !230, !tbaa !6
  %call332 = call i64 @icmp_ensure_rhs_int(i64 %ctx331, i64 %call129), !dbg !230
  %call333 = call i64 @LLVMBuildShl(i64 %builder, i64 %call330, i64 %call332, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !230
  ret i64 %call333, !dbg !230

match.next328:                                    ; preds = %match.next320
  %match.cmp335 = icmp eq i64 %tag154, 83, !dbg !230
  br i1 %match.cmp335, label %match.arm334, label %match.next336, !dbg !230

match.arm334:                                     ; preds = %match.next328
  %ctx337 = load i64, ptr %ctx, align 8, !dbg !231, !tbaa !6
  %call338 = call i64 @icmp_ensure_lhs_int(i64 %ctx337, i64 %call122), !dbg !231
  %ctx339 = load i64, ptr %ctx, align 8, !dbg !231, !tbaa !6
  %call340 = call i64 @icmp_ensure_rhs_int(i64 %ctx339, i64 %call129), !dbg !231
  %call341 = call i64 @LLVMBuildAShr(i64 %builder, i64 %call338, i64 %call340, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !231
  ret i64 %call341, !dbg !231

match.next336:                                    ; preds = %match.next328
  %match.cmp343 = icmp eq i64 %tag154, 67, !dbg !231
  br i1 %match.cmp343, label %match.arm342, label %match.next344, !dbg !231

match.arm342:                                     ; preds = %match.next336
  %ctx345 = load i64, ptr %ctx, align 8, !dbg !231, !tbaa !6
  %e346 = load i64, ptr %e, align 8, !dbg !231, !tbaa !6
  %s.ptr347 = inttoptr i64 %e346 to ptr, !dbg !231
  %field348 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr347, i32 0, i32 0, !dbg !231
  %left349 = load i64, ptr %field348, align 8, !dbg !231
  %call350 = call i64 @expr_is_string(i64 %ctx345, i64 %left349), !dbg !231
  %cond351 = trunc i64 %call350 to i1, !dbg !231
  br i1 %cond351, label %then352, label %else353, !dbg !231

match.next344:                                    ; preds = %match.next336
  %match.cmp479 = icmp eq i64 %tag154, 68, !dbg !232
  br i1 %match.cmp479, label %match.arm478, label %match.next480, !dbg !232

then352:                                          ; preds = %match.arm342
  %ctx355 = load i64, ptr %ctx, align 8, !dbg !233, !tbaa !6
  %call356 = call i64 @get_or_declare_fn(i64 %ctx355, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 2), !dbg !233
  %seq_fn = alloca i64, align 8, !dbg !233
  store i64 %call356, ptr %seq_fn, align 8, !dbg !233
    #dbg_declare(ptr %seq_fn, !116, !DIExpression(), !234)
  %seq_args = alloca i64, align 8, !dbg !235
  %call357 = call i64 @List.new(), !dbg !235
  store i64 %call357, ptr %seq_args, align 8, !dbg !235, !tbaa !6
    #dbg_declare(ptr %seq_args, !117, !DIExpression(), !236)
  %seq_args358 = load i64, ptr %seq_args, align 8, !dbg !235, !tbaa !6
  %call359 = call i64 @List.push(i64 %seq_args358, i64 %call122), !dbg !235
  %seq_args360 = load i64, ptr %seq_args, align 8, !dbg !235, !tbaa !6
  %call361 = call i64 @List.push(i64 %seq_args360, i64 %call129), !dbg !235
  %call362 = call i64 @abi_is_typed(), !dbg !235
  %ne = icmp ne i64 %call362, 0, !dbg !235
  %ne.i64 = zext i1 %ne to i64, !dbg !235
  %cond363 = trunc i64 %ne.i64 to i1, !dbg !235
  br i1 %cond363, label %then364, label %else365, !dbg !235

else353:                                          ; preds = %match.arm342
  br label %merge354, !dbg !237

merge354:                                         ; preds = %else353
  %ctx393 = load i64, ptr %ctx, align 8, !dbg !237, !tbaa !6
  %e394 = load i64, ptr %e, align 8, !dbg !237, !tbaa !6
  %s.ptr395 = inttoptr i64 %e394 to ptr, !dbg !237
  %field396 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr395, i32 0, i32 3, !dbg !237
  %right397 = load i64, ptr %field396, align 8, !dbg !237
  %call398 = call i64 @expr_is_string(i64 %ctx393, i64 %right397), !dbg !237
  %cond399 = trunc i64 %call398 to i1, !dbg !237
  br i1 %cond399, label %then400, label %else401, !dbg !237

then364:                                          ; preds = %then352
  %seq_ptypes = alloca i64, align 8, !dbg !238
  %call367 = call i64 @List.new(), !dbg !238
  store i64 %call367, ptr %seq_ptypes, align 8, !dbg !238, !tbaa !6
    #dbg_declare(ptr %seq_ptypes, !118, !DIExpression(), !239)
  %seq_ptypes368 = load i64, ptr %seq_ptypes, align 8, !dbg !238, !tbaa !6
  %ctx369 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !6
  %s.ptr370 = inttoptr i64 %ctx369 to ptr, !dbg !238
  %field371 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr370, i32 0, i32 13, !dbg !238
  %ty_ptr = load i64, ptr %field371, align 8, !dbg !238
  %call372 = call i64 @List.push(i64 %seq_ptypes368, i64 %ty_ptr), !dbg !238
  %seq_ptypes373 = load i64, ptr %seq_ptypes, align 8, !dbg !238, !tbaa !6
  %ctx374 = load i64, ptr %ctx, align 8, !dbg !238, !tbaa !6
  %s.ptr375 = inttoptr i64 %ctx374 to ptr, !dbg !238
  %field376 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr375, i32 0, i32 13, !dbg !238
  %ty_ptr377 = load i64, ptr %field376, align 8, !dbg !238
  %call378 = call i64 @List.push(i64 %seq_ptypes373, i64 %ty_ptr377), !dbg !238
  %ctx379 = load i64, ptr %ctx, align 8, !dbg !240, !tbaa !6
  %call380 = call i64 @codegen_target_ty_size(i64 %ctx379), !dbg !240
  %seq_ptypes381 = load i64, ptr %seq_ptypes, align 8, !dbg !240, !tbaa !6
  %call382 = call i64 @vela_make_fn_type_typed(i64 %call380, i64 %seq_ptypes381, i64 0), !dbg !240
  %seq_ty = alloca i64, align 8, !dbg !240
  store i64 %call382, ptr %seq_ty, align 8, !dbg !240
    #dbg_declare(ptr %seq_ty, !119, !DIExpression(), !241)
  %seq_args383 = load i64, ptr %seq_args, align 8, !dbg !242, !tbaa !6
  %call384 = call i64 @vela_build_call(i64 %builder, i64 %call382, i64 %call356, i64 %seq_args383, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !242
  ret i64 %call384, !dbg !242

else365:                                          ; preds = %then352
  br label %merge366, !dbg !242

merge366:                                         ; preds = %else365
  %ctx385 = load i64, ptr %ctx, align 8, !dbg !243, !tbaa !6
  %call386 = call i64 @codegen_target_ty_size(i64 %ctx385), !dbg !243
  %ctx387 = load i64, ptr %ctx, align 8, !dbg !243, !tbaa !6
  %call388 = call i64 @codegen_target_ty_size(i64 %ctx387), !dbg !243
  %call389 = call i64 @vela_make_fn_type_i64(i64 %call386, i64 %call388, i64 2, i64 0), !dbg !243
  %seq_ty390 = alloca i64, align 8, !dbg !243
  store i64 %call389, ptr %seq_ty390, align 8, !dbg !243
    #dbg_declare(ptr %seq_ty390, !120, !DIExpression(), !244)
  %seq_args391 = load i64, ptr %seq_args, align 8, !dbg !237, !tbaa !6
  %call392 = call i64 @vela_build_call(i64 %builder, i64 %call389, i64 %call356, i64 %seq_args391, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !237
  ret i64 %call392, !dbg !237

then400:                                          ; preds = %merge354
  %ctx403 = load i64, ptr %ctx, align 8, !dbg !245, !tbaa !6
  %call404 = call i64 @get_or_declare_fn(i64 %ctx403, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 2), !dbg !245
  %seq_fn405 = alloca i64, align 8, !dbg !245
  store i64 %call404, ptr %seq_fn405, align 8, !dbg !245
    #dbg_declare(ptr %seq_fn405, !121, !DIExpression(), !246)
  %seq_args406 = alloca i64, align 8, !dbg !247
  %call407 = call i64 @List.new(), !dbg !247
  store i64 %call407, ptr %seq_args406, align 8, !dbg !247, !tbaa !6
    #dbg_declare(ptr %seq_args406, !122, !DIExpression(), !248)
  %seq_args408 = load i64, ptr %seq_args406, align 8, !dbg !247, !tbaa !6
  %call409 = call i64 @List.push(i64 %seq_args408, i64 %call122), !dbg !247
  %seq_args410 = load i64, ptr %seq_args406, align 8, !dbg !247, !tbaa !6
  %call411 = call i64 @List.push(i64 %seq_args410, i64 %call129), !dbg !247
  %call412 = call i64 @abi_is_typed(), !dbg !247
  %ne413 = icmp ne i64 %call412, 0, !dbg !247
  %ne.i64414 = zext i1 %ne413 to i64, !dbg !247
  %cond415 = trunc i64 %ne.i64414 to i1, !dbg !247
  br i1 %cond415, label %then416, label %else417, !dbg !247

else401:                                          ; preds = %merge354
  br label %merge402, !dbg !249

merge402:                                         ; preds = %else401
  %ctx448 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !6
  %e449 = load i64, ptr %e, align 8, !dbg !249, !tbaa !6
  %s.ptr450 = inttoptr i64 %e449 to ptr, !dbg !249
  %field451 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr450, i32 0, i32 0, !dbg !249
  %left452 = load i64, ptr %field451, align 8, !dbg !249
  %call453 = call i64 @expr_is_float(i64 %ctx448, i64 %left452), !dbg !249
  %or.l454 = trunc i64 %call453 to i1, !dbg !249
  br i1 %or.l454, label %or.merge456, label %or.rhs455, !dbg !249

then416:                                          ; preds = %then400
  %seq_ptypes419 = alloca i64, align 8, !dbg !250
  %call420 = call i64 @List.new(), !dbg !250
  store i64 %call420, ptr %seq_ptypes419, align 8, !dbg !250, !tbaa !6
    #dbg_declare(ptr %seq_ptypes419, !123, !DIExpression(), !251)
  %seq_ptypes421 = load i64, ptr %seq_ptypes419, align 8, !dbg !250, !tbaa !6
  %ctx422 = load i64, ptr %ctx, align 8, !dbg !250, !tbaa !6
  %s.ptr423 = inttoptr i64 %ctx422 to ptr, !dbg !250
  %field424 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr423, i32 0, i32 13, !dbg !250
  %ty_ptr425 = load i64, ptr %field424, align 8, !dbg !250
  %call426 = call i64 @List.push(i64 %seq_ptypes421, i64 %ty_ptr425), !dbg !250
  %seq_ptypes427 = load i64, ptr %seq_ptypes419, align 8, !dbg !250, !tbaa !6
  %ctx428 = load i64, ptr %ctx, align 8, !dbg !250, !tbaa !6
  %s.ptr429 = inttoptr i64 %ctx428 to ptr, !dbg !250
  %field430 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr429, i32 0, i32 13, !dbg !250
  %ty_ptr431 = load i64, ptr %field430, align 8, !dbg !250
  %call432 = call i64 @List.push(i64 %seq_ptypes427, i64 %ty_ptr431), !dbg !250
  %ctx433 = load i64, ptr %ctx, align 8, !dbg !252, !tbaa !6
  %call434 = call i64 @codegen_target_ty_size(i64 %ctx433), !dbg !252
  %seq_ptypes435 = load i64, ptr %seq_ptypes419, align 8, !dbg !252, !tbaa !6
  %call436 = call i64 @vela_make_fn_type_typed(i64 %call434, i64 %seq_ptypes435, i64 0), !dbg !252
  %seq_ty437 = alloca i64, align 8, !dbg !252
  store i64 %call436, ptr %seq_ty437, align 8, !dbg !252
    #dbg_declare(ptr %seq_ty437, !124, !DIExpression(), !253)
  %seq_args438 = load i64, ptr %seq_args406, align 8, !dbg !254, !tbaa !6
  %call439 = call i64 @vela_build_call(i64 %builder, i64 %call436, i64 %call404, i64 %seq_args438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !254
  ret i64 %call439, !dbg !254

else417:                                          ; preds = %then400
  br label %merge418, !dbg !254

merge418:                                         ; preds = %else417
  %ctx440 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !6
  %call441 = call i64 @codegen_target_ty_size(i64 %ctx440), !dbg !255
  %ctx442 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !6
  %call443 = call i64 @codegen_target_ty_size(i64 %ctx442), !dbg !255
  %call444 = call i64 @vela_make_fn_type_i64(i64 %call441, i64 %call443, i64 2, i64 0), !dbg !255
  %seq_ty445 = alloca i64, align 8, !dbg !255
  store i64 %call444, ptr %seq_ty445, align 8, !dbg !255
    #dbg_declare(ptr %seq_ty445, !125, !DIExpression(), !256)
  %seq_args446 = load i64, ptr %seq_args406, align 8, !dbg !249, !tbaa !6
  %call447 = call i64 @vela_build_call(i64 %builder, i64 %call444, i64 %call404, i64 %seq_args446, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !249
  ret i64 %call447, !dbg !249

or.rhs455:                                        ; preds = %merge402
  %ctx457 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !6
  %e458 = load i64, ptr %e, align 8, !dbg !249, !tbaa !6
  %s.ptr459 = inttoptr i64 %e458 to ptr, !dbg !249
  %field460 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr459, i32 0, i32 3, !dbg !249
  %right461 = load i64, ptr %field460, align 8, !dbg !249
  %call462 = call i64 @expr_is_float(i64 %ctx457, i64 %right461), !dbg !249
  br label %or.merge456, !dbg !249

or.merge456:                                      ; preds = %or.rhs455, %merge402
  %or463 = phi i64 [ 1, %merge402 ], [ %call462, %or.rhs455 ], !dbg !249
  %cond464 = trunc i64 %or463 to i1, !dbg !249
  br i1 %cond464, label %then465, label %else466, !dbg !249

then465:                                          ; preds = %or.merge456
  %ctx468 = load i64, ptr %ctx, align 8, !dbg !257, !tbaa !6
  %call469 = call i64 @float_cmp(i64 %ctx468, i64 %call122, i64 %call129, i64 1), !dbg !257
  ret i64 %call469, !dbg !257

else466:                                          ; preds = %or.merge456
  br label %merge467, !dbg !257

merge467:                                         ; preds = %else466
  %ctx470 = load i64, ptr %ctx, align 8, !dbg !258, !tbaa !6
  %call471 = call i64 @icmp_ensure_lhs_int(i64 %ctx470, i64 %call122), !dbg !258
  %eq_l = alloca i64, align 8, !dbg !258
  store i64 %call471, ptr %eq_l, align 8, !dbg !258
    #dbg_declare(ptr %eq_l, !126, !DIExpression(), !259)
  %ctx472 = load i64, ptr %ctx, align 8, !dbg !260, !tbaa !6
  %call473 = call i64 @icmp_ensure_rhs_int(i64 %ctx472, i64 %call129), !dbg !260
  %eq_r = alloca i64, align 8, !dbg !260
  store i64 %call473, ptr %eq_r, align 8, !dbg !260
    #dbg_declare(ptr %eq_r, !127, !DIExpression(), !261)
  %call474 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call471, i64 %call473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !262
  %cmp = alloca i64, align 8, !dbg !262
  store i64 %call474, ptr %cmp, align 8, !dbg !262
    #dbg_declare(ptr %cmp, !128, !DIExpression(), !263)
  %ctx475 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !6
  %call476 = call i64 @codegen_target_ty_size(i64 %ctx475), !dbg !232
  %call477 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call474, i64 %call476, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !232
  ret i64 %call477, !dbg !232

match.arm478:                                     ; preds = %match.next344
  %ctx481 = load i64, ptr %ctx, align 8, !dbg !232, !tbaa !6
  %e482 = load i64, ptr %e, align 8, !dbg !232, !tbaa !6
  %s.ptr483 = inttoptr i64 %e482 to ptr, !dbg !232
  %field484 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr483, i32 0, i32 0, !dbg !232
  %left485 = load i64, ptr %field484, align 8, !dbg !232
  %call486 = call i64 @expr_is_string(i64 %ctx481, i64 %left485), !dbg !232
  %cond487 = trunc i64 %call486 to i1, !dbg !232
  br i1 %cond487, label %then488, label %else489, !dbg !232

match.next480:                                    ; preds = %match.next344
  %match.cmp656 = icmp eq i64 %tag154, 69, !dbg !264
  br i1 %match.cmp656, label %match.arm655, label %match.next657, !dbg !264

then488:                                          ; preds = %match.arm478
  %ctx491 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !6
  %call492 = call i64 @get_or_declare_fn(i64 %ctx491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 2), !dbg !265
  %sne_fn = alloca i64, align 8, !dbg !265
  store i64 %call492, ptr %sne_fn, align 8, !dbg !265
    #dbg_declare(ptr %sne_fn, !129, !DIExpression(), !266)
  %sne_args = alloca i64, align 8, !dbg !267
  %call493 = call i64 @List.new(), !dbg !267
  store i64 %call493, ptr %sne_args, align 8, !dbg !267, !tbaa !6
    #dbg_declare(ptr %sne_args, !130, !DIExpression(), !268)
  %sne_args494 = load i64, ptr %sne_args, align 8, !dbg !267, !tbaa !6
  %call495 = call i64 @List.push(i64 %sne_args494, i64 %call122), !dbg !267
  %sne_args496 = load i64, ptr %sne_args, align 8, !dbg !267, !tbaa !6
  %call497 = call i64 @List.push(i64 %sne_args496, i64 %call129), !dbg !267
  %call498 = call i64 @abi_is_typed(), !dbg !267
  %ne499 = icmp ne i64 %call498, 0, !dbg !267
  %ne.i64500 = zext i1 %ne499 to i64, !dbg !267
  %cond501 = trunc i64 %ne.i64500 to i1, !dbg !267
  br i1 %cond501, label %then502, label %else503, !dbg !267

else489:                                          ; preds = %match.arm478
  br label %merge490, !dbg !269

merge490:                                         ; preds = %else489
  %ctx549 = load i64, ptr %ctx, align 8, !dbg !269, !tbaa !6
  %e550 = load i64, ptr %e, align 8, !dbg !269, !tbaa !6
  %s.ptr551 = inttoptr i64 %e550 to ptr, !dbg !269
  %field552 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr551, i32 0, i32 3, !dbg !269
  %right553 = load i64, ptr %field552, align 8, !dbg !269
  %call554 = call i64 @expr_is_string(i64 %ctx549, i64 %right553), !dbg !269
  %cond555 = trunc i64 %call554 to i1, !dbg !269
  br i1 %cond555, label %then556, label %else557, !dbg !269

then502:                                          ; preds = %then488
  %sne_ptypes = alloca i64, align 8, !dbg !270
  %call505 = call i64 @List.new(), !dbg !270
  store i64 %call505, ptr %sne_ptypes, align 8, !dbg !270, !tbaa !6
    #dbg_declare(ptr %sne_ptypes, !131, !DIExpression(), !271)
  %sne_ptypes506 = load i64, ptr %sne_ptypes, align 8, !dbg !270, !tbaa !6
  %ctx507 = load i64, ptr %ctx, align 8, !dbg !270, !tbaa !6
  %s.ptr508 = inttoptr i64 %ctx507 to ptr, !dbg !270
  %field509 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr508, i32 0, i32 13, !dbg !270
  %ty_ptr510 = load i64, ptr %field509, align 8, !dbg !270
  %call511 = call i64 @List.push(i64 %sne_ptypes506, i64 %ty_ptr510), !dbg !270
  %sne_ptypes512 = load i64, ptr %sne_ptypes, align 8, !dbg !270, !tbaa !6
  %ctx513 = load i64, ptr %ctx, align 8, !dbg !270, !tbaa !6
  %s.ptr514 = inttoptr i64 %ctx513 to ptr, !dbg !270
  %field515 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr514, i32 0, i32 13, !dbg !270
  %ty_ptr516 = load i64, ptr %field515, align 8, !dbg !270
  %call517 = call i64 @List.push(i64 %sne_ptypes512, i64 %ty_ptr516), !dbg !270
  %ctx518 = load i64, ptr %ctx, align 8, !dbg !272, !tbaa !6
  %call519 = call i64 @codegen_target_ty_size(i64 %ctx518), !dbg !272
  %sne_ptypes520 = load i64, ptr %sne_ptypes, align 8, !dbg !272, !tbaa !6
  %call521 = call i64 @vela_make_fn_type_typed(i64 %call519, i64 %sne_ptypes520, i64 0), !dbg !272
  %sne_ty = alloca i64, align 8, !dbg !272
  store i64 %call521, ptr %sne_ty, align 8, !dbg !272
    #dbg_declare(ptr %sne_ty, !132, !DIExpression(), !273)
  %sne_args522 = load i64, ptr %sne_args, align 8, !dbg !274, !tbaa !6
  %call523 = call i64 @vela_build_call(i64 %builder, i64 %call521, i64 %call492, i64 %sne_args522, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !274
  %eq_result = alloca i64, align 8, !dbg !274
  store i64 %call523, ptr %eq_result, align 8, !dbg !274
    #dbg_declare(ptr %eq_result, !133, !DIExpression(), !275)
  %ctx524 = load i64, ptr %ctx, align 8, !dbg !276, !tbaa !6
  %call525 = call i64 @codegen_target_ty_size(i64 %ctx524), !dbg !276
  %call526 = call i64 @LLVMConstInt(i64 %call525, i64 0, i64 0), !dbg !276
  %zero = alloca i64, align 8, !dbg !276
  store i64 %call526, ptr %zero, align 8, !dbg !276
    #dbg_declare(ptr %zero, !134, !DIExpression(), !277)
  %call527 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call523, i64 %call526, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !278
  %neq = alloca i64, align 8, !dbg !278
  store i64 %call527, ptr %neq, align 8, !dbg !278
    #dbg_declare(ptr %neq, !135, !DIExpression(), !279)
  %ctx528 = load i64, ptr %ctx, align 8, !dbg !280, !tbaa !6
  %call529 = call i64 @codegen_target_ty_size(i64 %ctx528), !dbg !280
  %call530 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call527, i64 %call529, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !280
  ret i64 %call530, !dbg !280

else503:                                          ; preds = %then488
  br label %merge504, !dbg !280

merge504:                                         ; preds = %else503
  %ctx531 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !6
  %call532 = call i64 @codegen_target_ty_size(i64 %ctx531), !dbg !281
  %ctx533 = load i64, ptr %ctx, align 8, !dbg !281, !tbaa !6
  %call534 = call i64 @codegen_target_ty_size(i64 %ctx533), !dbg !281
  %call535 = call i64 @vela_make_fn_type_i64(i64 %call532, i64 %call534, i64 2, i64 0), !dbg !281
  %sne_ty536 = alloca i64, align 8, !dbg !281
  store i64 %call535, ptr %sne_ty536, align 8, !dbg !281
    #dbg_declare(ptr %sne_ty536, !136, !DIExpression(), !282)
  %sne_args537 = load i64, ptr %sne_args, align 8, !dbg !283, !tbaa !6
  %call538 = call i64 @vela_build_call(i64 %builder, i64 %call535, i64 %call492, i64 %sne_args537, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !283
  %eq_result539 = alloca i64, align 8, !dbg !283
  store i64 %call538, ptr %eq_result539, align 8, !dbg !283
    #dbg_declare(ptr %eq_result539, !137, !DIExpression(), !284)
  %ctx540 = load i64, ptr %ctx, align 8, !dbg !285, !tbaa !6
  %call541 = call i64 @codegen_target_ty_size(i64 %ctx540), !dbg !285
  %call542 = call i64 @LLVMConstInt(i64 %call541, i64 0, i64 0), !dbg !285
  %zero543 = alloca i64, align 8, !dbg !285
  store i64 %call542, ptr %zero543, align 8, !dbg !285
    #dbg_declare(ptr %zero543, !138, !DIExpression(), !286)
  %call544 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call538, i64 %call542, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !287
  %neq545 = alloca i64, align 8, !dbg !287
  store i64 %call544, ptr %neq545, align 8, !dbg !287
    #dbg_declare(ptr %neq545, !139, !DIExpression(), !288)
  %ctx546 = load i64, ptr %ctx, align 8, !dbg !269, !tbaa !6
  %call547 = call i64 @codegen_target_ty_size(i64 %ctx546), !dbg !269
  %call548 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call544, i64 %call547, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !269
  ret i64 %call548, !dbg !269

then556:                                          ; preds = %merge490
  %ctx559 = load i64, ptr %ctx, align 8, !dbg !289, !tbaa !6
  %call560 = call i64 @get_or_declare_fn(i64 %ctx559, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 2), !dbg !289
  %sne_fn561 = alloca i64, align 8, !dbg !289
  store i64 %call560, ptr %sne_fn561, align 8, !dbg !289
    #dbg_declare(ptr %sne_fn561, !140, !DIExpression(), !290)
  %sne_args562 = alloca i64, align 8, !dbg !291
  %call563 = call i64 @List.new(), !dbg !291
  store i64 %call563, ptr %sne_args562, align 8, !dbg !291, !tbaa !6
    #dbg_declare(ptr %sne_args562, !141, !DIExpression(), !292)
  %sne_args564 = load i64, ptr %sne_args562, align 8, !dbg !291, !tbaa !6
  %call565 = call i64 @List.push(i64 %sne_args564, i64 %call122), !dbg !291
  %sne_args566 = load i64, ptr %sne_args562, align 8, !dbg !291, !tbaa !6
  %call567 = call i64 @List.push(i64 %sne_args566, i64 %call129), !dbg !291
  %call568 = call i64 @abi_is_typed(), !dbg !291
  %ne569 = icmp ne i64 %call568, 0, !dbg !291
  %ne.i64570 = zext i1 %ne569 to i64, !dbg !291
  %cond571 = trunc i64 %ne.i64570 to i1, !dbg !291
  br i1 %cond571, label %then572, label %else573, !dbg !291

else557:                                          ; preds = %merge490
  br label %merge558, !dbg !293

merge558:                                         ; preds = %else557
  %ctx624 = load i64, ptr %ctx, align 8, !dbg !293, !tbaa !6
  %e625 = load i64, ptr %e, align 8, !dbg !293, !tbaa !6
  %s.ptr626 = inttoptr i64 %e625 to ptr, !dbg !293
  %field627 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr626, i32 0, i32 0, !dbg !293
  %left628 = load i64, ptr %field627, align 8, !dbg !293
  %call629 = call i64 @expr_is_float(i64 %ctx624, i64 %left628), !dbg !293
  %or.l630 = trunc i64 %call629 to i1, !dbg !293
  br i1 %or.l630, label %or.merge632, label %or.rhs631, !dbg !293

then572:                                          ; preds = %then556
  %sne_ptypes575 = alloca i64, align 8, !dbg !294
  %call576 = call i64 @List.new(), !dbg !294
  store i64 %call576, ptr %sne_ptypes575, align 8, !dbg !294, !tbaa !6
    #dbg_declare(ptr %sne_ptypes575, !142, !DIExpression(), !295)
  %sne_ptypes577 = load i64, ptr %sne_ptypes575, align 8, !dbg !294, !tbaa !6
  %ctx578 = load i64, ptr %ctx, align 8, !dbg !294, !tbaa !6
  %s.ptr579 = inttoptr i64 %ctx578 to ptr, !dbg !294
  %field580 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr579, i32 0, i32 13, !dbg !294
  %ty_ptr581 = load i64, ptr %field580, align 8, !dbg !294
  %call582 = call i64 @List.push(i64 %sne_ptypes577, i64 %ty_ptr581), !dbg !294
  %sne_ptypes583 = load i64, ptr %sne_ptypes575, align 8, !dbg !294, !tbaa !6
  %ctx584 = load i64, ptr %ctx, align 8, !dbg !294, !tbaa !6
  %s.ptr585 = inttoptr i64 %ctx584 to ptr, !dbg !294
  %field586 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr585, i32 0, i32 13, !dbg !294
  %ty_ptr587 = load i64, ptr %field586, align 8, !dbg !294
  %call588 = call i64 @List.push(i64 %sne_ptypes583, i64 %ty_ptr587), !dbg !294
  %ctx589 = load i64, ptr %ctx, align 8, !dbg !296, !tbaa !6
  %call590 = call i64 @codegen_target_ty_size(i64 %ctx589), !dbg !296
  %sne_ptypes591 = load i64, ptr %sne_ptypes575, align 8, !dbg !296, !tbaa !6
  %call592 = call i64 @vela_make_fn_type_typed(i64 %call590, i64 %sne_ptypes591, i64 0), !dbg !296
  %sne_ty593 = alloca i64, align 8, !dbg !296
  store i64 %call592, ptr %sne_ty593, align 8, !dbg !296
    #dbg_declare(ptr %sne_ty593, !143, !DIExpression(), !297)
  %sne_args594 = load i64, ptr %sne_args562, align 8, !dbg !298, !tbaa !6
  %call595 = call i64 @vela_build_call(i64 %builder, i64 %call592, i64 %call560, i64 %sne_args594, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !298
  %eq_result596 = alloca i64, align 8, !dbg !298
  store i64 %call595, ptr %eq_result596, align 8, !dbg !298
    #dbg_declare(ptr %eq_result596, !144, !DIExpression(), !299)
  %ctx597 = load i64, ptr %ctx, align 8, !dbg !300, !tbaa !6
  %call598 = call i64 @codegen_target_ty_size(i64 %ctx597), !dbg !300
  %call599 = call i64 @LLVMConstInt(i64 %call598, i64 0, i64 0), !dbg !300
  %zero600 = alloca i64, align 8, !dbg !300
  store i64 %call599, ptr %zero600, align 8, !dbg !300
    #dbg_declare(ptr %zero600, !145, !DIExpression(), !301)
  %call601 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call595, i64 %call599, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !302
  %neq602 = alloca i64, align 8, !dbg !302
  store i64 %call601, ptr %neq602, align 8, !dbg !302
    #dbg_declare(ptr %neq602, !146, !DIExpression(), !303)
  %ctx603 = load i64, ptr %ctx, align 8, !dbg !304, !tbaa !6
  %call604 = call i64 @codegen_target_ty_size(i64 %ctx603), !dbg !304
  %call605 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call601, i64 %call604, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !304
  ret i64 %call605, !dbg !304

else573:                                          ; preds = %then556
  br label %merge574, !dbg !304

merge574:                                         ; preds = %else573
  %ctx606 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !6
  %call607 = call i64 @codegen_target_ty_size(i64 %ctx606), !dbg !305
  %ctx608 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !6
  %call609 = call i64 @codegen_target_ty_size(i64 %ctx608), !dbg !305
  %call610 = call i64 @vela_make_fn_type_i64(i64 %call607, i64 %call609, i64 2, i64 0), !dbg !305
  %sne_ty611 = alloca i64, align 8, !dbg !305
  store i64 %call610, ptr %sne_ty611, align 8, !dbg !305
    #dbg_declare(ptr %sne_ty611, !147, !DIExpression(), !306)
  %sne_args612 = load i64, ptr %sne_args562, align 8, !dbg !307, !tbaa !6
  %call613 = call i64 @vela_build_call(i64 %builder, i64 %call610, i64 %call560, i64 %sne_args612, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !307
  %eq_result614 = alloca i64, align 8, !dbg !307
  store i64 %call613, ptr %eq_result614, align 8, !dbg !307
    #dbg_declare(ptr %eq_result614, !148, !DIExpression(), !308)
  %ctx615 = load i64, ptr %ctx, align 8, !dbg !309, !tbaa !6
  %call616 = call i64 @codegen_target_ty_size(i64 %ctx615), !dbg !309
  %call617 = call i64 @LLVMConstInt(i64 %call616, i64 0, i64 0), !dbg !309
  %zero618 = alloca i64, align 8, !dbg !309
  store i64 %call617, ptr %zero618, align 8, !dbg !309
    #dbg_declare(ptr %zero618, !149, !DIExpression(), !310)
  %call619 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call613, i64 %call617, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !311
  %neq620 = alloca i64, align 8, !dbg !311
  store i64 %call619, ptr %neq620, align 8, !dbg !311
    #dbg_declare(ptr %neq620, !150, !DIExpression(), !312)
  %ctx621 = load i64, ptr %ctx, align 8, !dbg !293, !tbaa !6
  %call622 = call i64 @codegen_target_ty_size(i64 %ctx621), !dbg !293
  %call623 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call619, i64 %call622, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !293
  ret i64 %call623, !dbg !293

or.rhs631:                                        ; preds = %merge558
  %ctx633 = load i64, ptr %ctx, align 8, !dbg !293, !tbaa !6
  %e634 = load i64, ptr %e, align 8, !dbg !293, !tbaa !6
  %s.ptr635 = inttoptr i64 %e634 to ptr, !dbg !293
  %field636 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr635, i32 0, i32 3, !dbg !293
  %right637 = load i64, ptr %field636, align 8, !dbg !293
  %call638 = call i64 @expr_is_float(i64 %ctx633, i64 %right637), !dbg !293
  br label %or.merge632, !dbg !293

or.merge632:                                      ; preds = %or.rhs631, %merge558
  %or639 = phi i64 [ 1, %merge558 ], [ %call638, %or.rhs631 ], !dbg !293
  %cond640 = trunc i64 %or639 to i1, !dbg !293
  br i1 %cond640, label %then641, label %else642, !dbg !293

then641:                                          ; preds = %or.merge632
  %ctx644 = load i64, ptr %ctx, align 8, !dbg !313, !tbaa !6
  %call645 = call i64 @float_cmp(i64 %ctx644, i64 %call122, i64 %call129, i64 6), !dbg !313
  ret i64 %call645, !dbg !313

else642:                                          ; preds = %or.merge632
  br label %merge643, !dbg !313

merge643:                                         ; preds = %else642
  %ctx646 = load i64, ptr %ctx, align 8, !dbg !314, !tbaa !6
  %call647 = call i64 @icmp_ensure_lhs_int(i64 %ctx646, i64 %call122), !dbg !314
  %ne_l = alloca i64, align 8, !dbg !314
  store i64 %call647, ptr %ne_l, align 8, !dbg !314
    #dbg_declare(ptr %ne_l, !151, !DIExpression(), !315)
  %ctx648 = load i64, ptr %ctx, align 8, !dbg !316, !tbaa !6
  %call649 = call i64 @icmp_ensure_rhs_int(i64 %ctx648, i64 %call129), !dbg !316
  %ne_r = alloca i64, align 8, !dbg !316
  store i64 %call649, ptr %ne_r, align 8, !dbg !316
    #dbg_declare(ptr %ne_r, !152, !DIExpression(), !317)
  %call650 = call i64 @LLVMBuildICmp(i64 %builder, i64 33, i64 %call647, i64 %call649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !318
  %cmp651 = alloca i64, align 8, !dbg !318
  store i64 %call650, ptr %cmp651, align 8, !dbg !318
    #dbg_declare(ptr %cmp651, !153, !DIExpression(), !319)
  %ctx652 = load i64, ptr %ctx, align 8, !dbg !264, !tbaa !6
  %call653 = call i64 @codegen_target_ty_size(i64 %ctx652), !dbg !264
  %call654 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call650, i64 %call653, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !264
  ret i64 %call654, !dbg !264

match.arm655:                                     ; preds = %match.next480
  %ctx658 = load i64, ptr %ctx, align 8, !dbg !264, !tbaa !6
  %e659 = load i64, ptr %e, align 8, !dbg !264, !tbaa !6
  %s.ptr660 = inttoptr i64 %e659 to ptr, !dbg !264
  %field661 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr660, i32 0, i32 0, !dbg !264
  %left662 = load i64, ptr %field661, align 8, !dbg !264
  %call663 = call i64 @expr_is_float(i64 %ctx658, i64 %left662), !dbg !264
  %or.l664 = trunc i64 %call663 to i1, !dbg !264
  br i1 %or.l664, label %or.merge666, label %or.rhs665, !dbg !264

match.next657:                                    ; preds = %match.next480
  %match.cmp690 = icmp eq i64 %tag154, 71, !dbg !320
  br i1 %match.cmp690, label %match.arm689, label %match.next691, !dbg !320

or.rhs665:                                        ; preds = %match.arm655
  %ctx667 = load i64, ptr %ctx, align 8, !dbg !264, !tbaa !6
  %e668 = load i64, ptr %e, align 8, !dbg !264, !tbaa !6
  %s.ptr669 = inttoptr i64 %e668 to ptr, !dbg !264
  %field670 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr669, i32 0, i32 3, !dbg !264
  %right671 = load i64, ptr %field670, align 8, !dbg !264
  %call672 = call i64 @expr_is_float(i64 %ctx667, i64 %right671), !dbg !264
  br label %or.merge666, !dbg !264

or.merge666:                                      ; preds = %or.rhs665, %match.arm655
  %or673 = phi i64 [ 1, %match.arm655 ], [ %call672, %or.rhs665 ], !dbg !264
  %cond674 = trunc i64 %or673 to i1, !dbg !264
  br i1 %cond674, label %then675, label %else676, !dbg !264

then675:                                          ; preds = %or.merge666
  %ctx678 = load i64, ptr %ctx, align 8, !dbg !321, !tbaa !6
  %call679 = call i64 @float_cmp(i64 %ctx678, i64 %call122, i64 %call129, i64 4), !dbg !321
  ret i64 %call679, !dbg !321

else676:                                          ; preds = %or.merge666
  br label %merge677, !dbg !321

merge677:                                         ; preds = %else676
  %ctx680 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !6
  %call681 = call i64 @icmp_ensure_lhs_int(i64 %ctx680, i64 %call122), !dbg !322
  %ctx682 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !6
  %call683 = call i64 @icmp_ensure_rhs_int(i64 %ctx682, i64 %call129), !dbg !322
  %call684 = call i64 @LLVMBuildICmp(i64 %builder, i64 40, i64 %call681, i64 %call683, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !322
  %cmp685 = alloca i64, align 8, !dbg !322
  store i64 %call684, ptr %cmp685, align 8, !dbg !322
    #dbg_declare(ptr %cmp685, !154, !DIExpression(), !323)
  %ctx686 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !6
  %call687 = call i64 @codegen_target_ty_size(i64 %ctx686), !dbg !320
  %call688 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call684, i64 %call687, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !320
  ret i64 %call688, !dbg !320

match.arm689:                                     ; preds = %match.next657
  %ctx692 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !6
  %e693 = load i64, ptr %e, align 8, !dbg !320, !tbaa !6
  %s.ptr694 = inttoptr i64 %e693 to ptr, !dbg !320
  %field695 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr694, i32 0, i32 0, !dbg !320
  %left696 = load i64, ptr %field695, align 8, !dbg !320
  %call697 = call i64 @expr_is_float(i64 %ctx692, i64 %left696), !dbg !320
  %or.l698 = trunc i64 %call697 to i1, !dbg !320
  br i1 %or.l698, label %or.merge700, label %or.rhs699, !dbg !320

match.next691:                                    ; preds = %match.next657
  %match.cmp724 = icmp eq i64 %tag154, 70, !dbg !324
  br i1 %match.cmp724, label %match.arm723, label %match.next725, !dbg !324

or.rhs699:                                        ; preds = %match.arm689
  %ctx701 = load i64, ptr %ctx, align 8, !dbg !320, !tbaa !6
  %e702 = load i64, ptr %e, align 8, !dbg !320, !tbaa !6
  %s.ptr703 = inttoptr i64 %e702 to ptr, !dbg !320
  %field704 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr703, i32 0, i32 3, !dbg !320
  %right705 = load i64, ptr %field704, align 8, !dbg !320
  %call706 = call i64 @expr_is_float(i64 %ctx701, i64 %right705), !dbg !320
  br label %or.merge700, !dbg !320

or.merge700:                                      ; preds = %or.rhs699, %match.arm689
  %or707 = phi i64 [ 1, %match.arm689 ], [ %call706, %or.rhs699 ], !dbg !320
  %cond708 = trunc i64 %or707 to i1, !dbg !320
  br i1 %cond708, label %then709, label %else710, !dbg !320

then709:                                          ; preds = %or.merge700
  %ctx712 = load i64, ptr %ctx, align 8, !dbg !325, !tbaa !6
  %call713 = call i64 @float_cmp(i64 %ctx712, i64 %call122, i64 %call129, i64 5), !dbg !325
  ret i64 %call713, !dbg !325

else710:                                          ; preds = %or.merge700
  br label %merge711, !dbg !325

merge711:                                         ; preds = %else710
  %ctx714 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !6
  %call715 = call i64 @icmp_ensure_lhs_int(i64 %ctx714, i64 %call122), !dbg !326
  %ctx716 = load i64, ptr %ctx, align 8, !dbg !326, !tbaa !6
  %call717 = call i64 @icmp_ensure_rhs_int(i64 %ctx716, i64 %call129), !dbg !326
  %call718 = call i64 @LLVMBuildICmp(i64 %builder, i64 41, i64 %call715, i64 %call717, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !326
  %cmp719 = alloca i64, align 8, !dbg !326
  store i64 %call718, ptr %cmp719, align 8, !dbg !326
    #dbg_declare(ptr %cmp719, !155, !DIExpression(), !327)
  %ctx720 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !6
  %call721 = call i64 @codegen_target_ty_size(i64 %ctx720), !dbg !324
  %call722 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call718, i64 %call721, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !324
  ret i64 %call722, !dbg !324

match.arm723:                                     ; preds = %match.next691
  %ctx726 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !6
  %e727 = load i64, ptr %e, align 8, !dbg !324, !tbaa !6
  %s.ptr728 = inttoptr i64 %e727 to ptr, !dbg !324
  %field729 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr728, i32 0, i32 0, !dbg !324
  %left730 = load i64, ptr %field729, align 8, !dbg !324
  %call731 = call i64 @expr_is_float(i64 %ctx726, i64 %left730), !dbg !324
  %or.l732 = trunc i64 %call731 to i1, !dbg !324
  br i1 %or.l732, label %or.merge734, label %or.rhs733, !dbg !324

match.next725:                                    ; preds = %match.next691
  %match.cmp758 = icmp eq i64 %tag154, 72, !dbg !328
  br i1 %match.cmp758, label %match.arm757, label %match.next759, !dbg !328

or.rhs733:                                        ; preds = %match.arm723
  %ctx735 = load i64, ptr %ctx, align 8, !dbg !324, !tbaa !6
  %e736 = load i64, ptr %e, align 8, !dbg !324, !tbaa !6
  %s.ptr737 = inttoptr i64 %e736 to ptr, !dbg !324
  %field738 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr737, i32 0, i32 3, !dbg !324
  %right739 = load i64, ptr %field738, align 8, !dbg !324
  %call740 = call i64 @expr_is_float(i64 %ctx735, i64 %right739), !dbg !324
  br label %or.merge734, !dbg !324

or.merge734:                                      ; preds = %or.rhs733, %match.arm723
  %or741 = phi i64 [ 1, %match.arm723 ], [ %call740, %or.rhs733 ], !dbg !324
  %cond742 = trunc i64 %or741 to i1, !dbg !324
  br i1 %cond742, label %then743, label %else744, !dbg !324

then743:                                          ; preds = %or.merge734
  %ctx746 = load i64, ptr %ctx, align 8, !dbg !329, !tbaa !6
  %call747 = call i64 @float_cmp(i64 %ctx746, i64 %call122, i64 %call129, i64 2), !dbg !329
  ret i64 %call747, !dbg !329

else744:                                          ; preds = %or.merge734
  br label %merge745, !dbg !329

merge745:                                         ; preds = %else744
  %ctx748 = load i64, ptr %ctx, align 8, !dbg !330, !tbaa !6
  %call749 = call i64 @icmp_ensure_lhs_int(i64 %ctx748, i64 %call122), !dbg !330
  %ctx750 = load i64, ptr %ctx, align 8, !dbg !330, !tbaa !6
  %call751 = call i64 @icmp_ensure_rhs_int(i64 %ctx750, i64 %call129), !dbg !330
  %call752 = call i64 @LLVMBuildICmp(i64 %builder, i64 38, i64 %call749, i64 %call751, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !330
  %cmp753 = alloca i64, align 8, !dbg !330
  store i64 %call752, ptr %cmp753, align 8, !dbg !330
    #dbg_declare(ptr %cmp753, !156, !DIExpression(), !331)
  %ctx754 = load i64, ptr %ctx, align 8, !dbg !328, !tbaa !6
  %call755 = call i64 @codegen_target_ty_size(i64 %ctx754), !dbg !328
  %call756 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call752, i64 %call755, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !328
  ret i64 %call756, !dbg !328

match.arm757:                                     ; preds = %match.next725
  %ctx760 = load i64, ptr %ctx, align 8, !dbg !328, !tbaa !6
  %e761 = load i64, ptr %e, align 8, !dbg !328, !tbaa !6
  %s.ptr762 = inttoptr i64 %e761 to ptr, !dbg !328
  %field763 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr762, i32 0, i32 0, !dbg !328
  %left764 = load i64, ptr %field763, align 8, !dbg !328
  %call765 = call i64 @expr_is_float(i64 %ctx760, i64 %left764), !dbg !328
  %or.l766 = trunc i64 %call765 to i1, !dbg !328
  br i1 %or.l766, label %or.merge768, label %or.rhs767, !dbg !328

match.next759:                                    ; preds = %match.next725
  br label %match.arm791, !dbg !332

or.rhs767:                                        ; preds = %match.arm757
  %ctx769 = load i64, ptr %ctx, align 8, !dbg !328, !tbaa !6
  %e770 = load i64, ptr %e, align 8, !dbg !328, !tbaa !6
  %s.ptr771 = inttoptr i64 %e770 to ptr, !dbg !328
  %field772 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr771, i32 0, i32 3, !dbg !328
  %right773 = load i64, ptr %field772, align 8, !dbg !328
  %call774 = call i64 @expr_is_float(i64 %ctx769, i64 %right773), !dbg !328
  br label %or.merge768, !dbg !328

or.merge768:                                      ; preds = %or.rhs767, %match.arm757
  %or775 = phi i64 [ 1, %match.arm757 ], [ %call774, %or.rhs767 ], !dbg !328
  %cond776 = trunc i64 %or775 to i1, !dbg !328
  br i1 %cond776, label %then777, label %else778, !dbg !328

then777:                                          ; preds = %or.merge768
  %ctx780 = load i64, ptr %ctx, align 8, !dbg !333, !tbaa !6
  %call781 = call i64 @float_cmp(i64 %ctx780, i64 %call122, i64 %call129, i64 3), !dbg !333
  ret i64 %call781, !dbg !333

else778:                                          ; preds = %or.merge768
  br label %merge779, !dbg !333

merge779:                                         ; preds = %else778
  %ctx782 = load i64, ptr %ctx, align 8, !dbg !334, !tbaa !6
  %call783 = call i64 @icmp_ensure_lhs_int(i64 %ctx782, i64 %call122), !dbg !334
  %ctx784 = load i64, ptr %ctx, align 8, !dbg !334, !tbaa !6
  %call785 = call i64 @icmp_ensure_rhs_int(i64 %ctx784, i64 %call129), !dbg !334
  %call786 = call i64 @LLVMBuildICmp(i64 %builder, i64 39, i64 %call783, i64 %call785, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !334
  %cmp787 = alloca i64, align 8, !dbg !334
  store i64 %call786, ptr %cmp787, align 8, !dbg !334
    #dbg_declare(ptr %cmp787, !157, !DIExpression(), !335)
  %ctx788 = load i64, ptr %ctx, align 8, !dbg !332, !tbaa !6
  %call789 = call i64 @codegen_target_ty_size(i64 %ctx788), !dbg !332
  %call790 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call786, i64 %call789, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !332
  ret i64 %call790, !dbg !332

match.arm791:                                     ; preds = %match.next759
  %ctx792 = load i64, ptr %ctx, align 8, !dbg !332, !tbaa !6
  %call793 = call i64 @CodegenCtx.error(i64 %ctx792, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !332
  %ctx794 = load i64, ptr %ctx, align 8, !dbg !215, !tbaa !6
  %call795 = call i64 @codegen_target_ty_size(i64 %ctx794), !dbg !215
  %call796 = call i64 @LLVMConstInt(i64 %call795, i64 0, i64 0), !dbg !215
  ret i64 %call796, !dbg !215
}

define internal i64 @codegen_unary(i64 %0, i64 %1) !dbg !336 {
entry:
  %ctx = alloca i64, align 8, !dbg !216
  store i64 %0, ptr %ctx, align 8, !dbg !216
  %e = alloca i64, align 8, !dbg !216
  store i64 %1, ptr %e, align 8, !dbg !216
  %e1 = load i64, ptr %e, align 8, !dbg !350, !tbaa !6
  %call = call i64 @UnaryExpr.__field_get_x(i64 %e1), !dbg !350
  %e_x = alloca i64, align 8, !dbg !350
  store i64 %call, ptr %e_x, align 8, !dbg !350
    #dbg_declare(ptr %e_x, !338, !DIExpression(), !351)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !352, !tbaa !6
  %call3 = call i64 @codegen_expr(i64 %ctx2, i64 %call), !dbg !352
  %operand = alloca i64, align 8, !dbg !352
  store i64 %call3, ptr %operand, align 8, !dbg !352
    #dbg_declare(ptr %operand, !339, !DIExpression(), !353)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !354, !tbaa !6
  %s.ptr = inttoptr i64 %ctx4 to ptr, !dbg !354
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !354
  %builder = load i64, ptr %field, align 8, !dbg !354
  %b = alloca i64, align 8, !dbg !354
  store i64 %builder, ptr %b, align 8, !dbg !354
    #dbg_declare(ptr %b, !340, !DIExpression(), !355)
  %e5 = load i64, ptr %e, align 8, !dbg !354, !tbaa !6
  %call6 = call i64 @UnaryExpr.__field_get_op(i64 %e5), !dbg !354
  %match.res = alloca i64, align 8, !dbg !354
  store i64 0, ptr %match.res, align 8, !dbg !354
  %tag = and i64 %call6, 255, !dbg !354
  %match.cmp = icmp eq i64 %tag, 81, !dbg !354
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !354

match.end:                                        ; No predecessors!
  %match.val102 = load i64, ptr %match.res, align 8, !dbg !356
  ret i64 %call3, !dbg !357

match.arm:                                        ; preds = %entry
  %call7 = call i64 @LLVMBuildNot(i64 %builder, i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !358
  ret i64 %call7, !dbg !358

match.next:                                       ; preds = %entry
  %match.cmp9 = icmp eq i64 %tag, 74, !dbg !358
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !358

match.arm8:                                       ; preds = %match.next
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !358, !tbaa !6
  %call12 = call i64 @expr_is_float(i64 %ctx11, i64 %call), !dbg !358
  %cond = trunc i64 %call12 to i1, !dbg !358
  br i1 %cond, label %then, label %else, !dbg !358

match.next10:                                     ; preds = %match.next
  %match.cmp23 = icmp eq i64 %tag, 32, !dbg !359
  br i1 %match.cmp23, label %match.arm22, label %match.next24, !dbg !359

then:                                             ; preds = %match.arm8
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !360, !tbaa !6
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !360
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 12, !dbg !360
  %ty_f64 = load i64, ptr %field15, align 8, !dbg !360
  %call16 = call i64 @LLVMBuildBitCast(i64 %builder, i64 %call3, i64 %ty_f64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !360
  %fv = alloca i64, align 8, !dbg !360
  store i64 %call16, ptr %fv, align 8, !dbg !360
    #dbg_declare(ptr %fv, !341, !DIExpression(), !361)
  %call17 = call i64 @LLVMBuildFNeg(i64 %builder, i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !362
  %neg = alloca i64, align 8, !dbg !362
  store i64 %call17, ptr %neg, align 8, !dbg !362
    #dbg_declare(ptr %neg, !342, !DIExpression(), !363)
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !364, !tbaa !6
  %call19 = call i64 @codegen_target_ty_size(i64 %ctx18), !dbg !364
  %call20 = call i64 @LLVMBuildBitCast(i64 %builder, i64 %call17, i64 %call19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !364
  ret i64 %call20, !dbg !364

else:                                             ; preds = %match.arm8
  br label %merge, !dbg !364

merge:                                            ; preds = %else
  %call21 = call i64 @LLVMBuildNeg(i64 %builder, i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !359
  ret i64 %call21, !dbg !359

match.arm22:                                      ; preds = %match.next10
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !365, !tbaa !6
  %call26 = call i64 @codegen_target_ty_size(i64 %ctx25), !dbg !365
  %call27 = call i64 @LLVMConstInt(i64 %call26, i64 0, i64 0), !dbg !365
  %zero = alloca i64, align 8, !dbg !365
  store i64 %call27, ptr %zero, align 8, !dbg !365
    #dbg_declare(ptr %zero, !343, !DIExpression(), !366)
  %call28 = call i64 @LLVMBuildICmp(i64 %builder, i64 32, i64 %call3, i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !367
  %cmp = alloca i64, align 8, !dbg !367
  store i64 %call28, ptr %cmp, align 8, !dbg !367
    #dbg_declare(ptr %cmp, !344, !DIExpression(), !368)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !369, !tbaa !6
  %call30 = call i64 @codegen_target_ty_size(i64 %ctx29), !dbg !369
  %call31 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call28, i64 %call30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !369
  ret i64 %call31, !dbg !369

match.next24:                                     ; preds = %match.next10
  %match.cmp33 = icmp eq i64 %tag, 78, !dbg !369
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !369

match.arm32:                                      ; preds = %match.next24
  %match.res35 = alloca i64, align 8, !dbg !369
  store i64 0, ptr %match.res35, align 8, !dbg !369
  %tag36 = and i64 %call, 255, !dbg !369
  %match.cmp39 = icmp eq i64 %tag36, 0, !dbg !369
  br i1 %match.cmp39, label %match.arm38, label %match.next40, !dbg !369

match.next34:                                     ; preds = %match.next24
  %match.cmp71 = icmp eq i64 %tag, 75, !dbg !370
  br i1 %match.cmp71, label %match.arm70, label %match.next72, !dbg !370

match.end37:                                      ; preds = %match.arm69, %merge47
  %match.val = load i64, ptr %match.res35, align 8, !dbg !371
  ret i64 %call3, !dbg !370

match.arm38:                                      ; preds = %match.arm32
  %payload = ashr i64 %call, 8, !dbg !369
  %call41 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !372
  %id_name = alloca i64, align 8, !dbg !372
  store i64 %call41, ptr %id_name, align 8, !dbg !372
    #dbg_declare(ptr %id_name, !345, !DIExpression(), !373)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !374, !tbaa !6
  %call43 = call i64 @lookup_sym(i64 %ctx42, i64 %call41), !dbg !374
  %alloca_ptr = alloca i64, align 8, !dbg !374
  store i64 %call43, ptr %alloca_ptr, align 8, !dbg !374
    #dbg_declare(ptr %alloca_ptr, !346, !DIExpression(), !375)
  %ne = icmp ne i64 %call43, 0, !dbg !374
  %ne.i64 = zext i1 %ne to i64, !dbg !374
  %cond44 = trunc i64 %ne.i64 to i1, !dbg !374
  br i1 %cond44, label %then45, label %else46, !dbg !374

match.next40:                                     ; preds = %match.arm32
  br label %match.arm69, !dbg !371

then45:                                           ; preds = %match.arm38
  %call48 = call i64 @abi_is_typed(), !dbg !374
  %ne49 = icmp ne i64 %call48, 0, !dbg !374
  %ne.i6450 = zext i1 %ne49 to i64, !dbg !374
  %and.l = trunc i64 %ne.i6450 to i1, !dbg !374
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !374

else46:                                           ; preds = %match.arm38
  br label %merge47, !dbg !371

merge47:                                          ; preds = %else46
  store i64 0, ptr %match.res35, align 8, !dbg !371
  br label %match.end37, !dbg !371

and.rhs:                                          ; preds = %then45
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !374, !tbaa !6
  %call52 = call i64 @sym_needs_load(i64 %ctx51, i64 %call41), !dbg !374
  %and.r = trunc i64 %call52 to i1, !dbg !374
  br label %and.merge, !dbg !374

and.merge:                                        ; preds = %and.rhs, %then45
  %and = phi i64 [ 0, %then45 ], [ %call52, %and.rhs ], !dbg !374
  %cond53 = trunc i64 %and to i1, !dbg !374
  br i1 %cond53, label %then54, label %else55, !dbg !374

then54:                                           ; preds = %and.merge
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !376, !tbaa !6
  %call58 = call i64 @lookup_sym_type(i64 %ctx57, i64 %call41), !dbg !376
  %sym_type = alloca i64, align 8, !dbg !376
  store i64 %call58, ptr %sym_type, align 8, !dbg !376
    #dbg_declare(ptr %sym_type, !347, !DIExpression(), !377)
  %call59 = call i64 @is_ptr_type(i64 %call58), !dbg !376
  %cond60 = trunc i64 %call59 to i1, !dbg !376
  br i1 %cond60, label %then61, label %else62, !dbg !376

else55:                                           ; preds = %and.merge
  br label %merge56, !dbg !378

merge56:                                          ; preds = %else55, %merge63
  %ifval = phi i64 [ 0, %merge63 ], [ 0, %else55 ], !dbg !378
  ret i64 %call43, !dbg !371

then61:                                           ; preds = %then54
  %ctx64 = load i64, ptr %ctx, align 8, !dbg !379, !tbaa !6
  %s.ptr65 = inttoptr i64 %ctx64 to ptr, !dbg !379
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 13, !dbg !379
  %ty_ptr = load i64, ptr %field66, align 8, !dbg !379
  %call67 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %ty_ptr, i64 %call43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !379
  %ld = alloca i64, align 8, !dbg !379
  store i64 %call67, ptr %ld, align 8, !dbg !379
    #dbg_declare(ptr %ld, !348, !DIExpression(), !380)
  %call68 = call i64 @tbaa_tag_load_ptr(i64 %call67), !dbg !379
  ret i64 %call67, !dbg !378

else62:                                           ; preds = %then54
  br label %merge63, !dbg !378

merge63:                                          ; preds = %else62
  br label %merge56, !dbg !378

match.arm69:                                      ; preds = %match.next40
  br label %match.end37, !dbg !371

match.arm70:                                      ; preds = %match.next34
  %ptr_val = alloca i64, align 8, !dbg !381
  store i64 %call3, ptr %ptr_val, align 8, !dbg !381, !tbaa !6
    #dbg_declare(ptr %ptr_val, !349, !DIExpression(), !382)
  %ptr_val73 = load i64, ptr %ptr_val, align 8, !dbg !381, !tbaa !6
  %call74 = call i64 @LLVMTypeOf(i64 %ptr_val73), !dbg !381
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !381, !tbaa !6
  %s.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !381
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 13, !dbg !381
  %ty_ptr78 = load i64, ptr %field77, align 8, !dbg !381
  %ne79 = icmp ne i64 %call74, %ty_ptr78, !dbg !381
  %ne.i6480 = zext i1 %ne79 to i64, !dbg !381
  %cond81 = trunc i64 %ne.i6480 to i1, !dbg !381
  br i1 %cond81, label %then82, label %else83, !dbg !381

match.next72:                                     ; preds = %match.next34
  br label %match.arm96, !dbg !383

then82:                                           ; preds = %match.arm70
  %ptr_val85 = load i64, ptr %ptr_val, align 8, !dbg !384, !tbaa !6
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !384, !tbaa !6
  %s.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !384
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 13, !dbg !384
  %ty_ptr89 = load i64, ptr %field88, align 8, !dbg !384
  %call90 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %ptr_val85, i64 %ty_ptr89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !384
  store i64 %call90, ptr %ptr_val, align 8, !dbg !384, !tbaa !6
  br label %merge84, !dbg !384

else83:                                           ; preds = %match.arm70
  br label %merge84, !dbg !384

merge84:                                          ; preds = %else83, %then82
  %ifval91 = phi i64 [ %call90, %then82 ], [ 0, %else83 ], !dbg !384
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !383, !tbaa !6
  %call93 = call i64 @codegen_target_ty_size(i64 %ctx92), !dbg !383
  %ptr_val94 = load i64, ptr %ptr_val, align 8, !dbg !383, !tbaa !6
  %call95 = call i64 @LLVMBuildLoad2(i64 %builder, i64 %call93, i64 %ptr_val94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !383
  ret i64 %call95, !dbg !383

match.arm96:                                      ; preds = %match.next72
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !383, !tbaa !6
  %call98 = call i64 @CodegenCtx.error(i64 %ctx97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !383
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !356, !tbaa !6
  %call100 = call i64 @codegen_target_ty_size(i64 %ctx99), !dbg !356
  %call101 = call i64 @LLVMConstInt(i64 %call100, i64 0, i64 0), !dbg !356
  ret i64 %call101, !dbg !356
}

declare i64 @codegen_call(i64, i64)

declare i64 @codegen_if(i64, i64)

declare i64 @codegen_block(i64, i64)

declare i64 @UnsafeExpr.__field_get_body(i64)

declare i64 @codegen_field(i64, i64)

declare i64 @codegen_index(i64, i64)

declare i64 @codegen_struct_lit(i64, i64)

declare i64 @codegen_array_lit(i64, i64)

declare i64 @codegen_match(i64, i64)

declare i64 @codegen_propagate(i64, i64)

declare i64 @codegen_fallback(i64, i64)

declare i64 @codegen_closure(i64, i64)

declare i64 @codegen_slice(i64, i64)

declare i64 @codegen_bitslice(i64, i64)

declare i64 @AwaitExpr.__field_get_inner(i64)

define internal i64 @codegen_cast(i64 %0, i64 %1) !dbg !385 {
entry:
  %ctx = alloca i64, align 8, !dbg !357
  store i64 %0, ptr %ctx, align 8, !dbg !357
  %e = alloca i64, align 8, !dbg !357
  store i64 %1, ptr %e, align 8, !dbg !357
  %e1 = load i64, ptr %e, align 8, !dbg !402, !tbaa !6
  %call = call i64 @CastExpr.__field_get_expr(i64 %e1), !dbg !402
  %inner = alloca i64, align 8, !dbg !402
  store i64 %call, ptr %inner, align 8, !dbg !402
    #dbg_declare(ptr %inner, !387, !DIExpression(), !403)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !404, !tbaa !6
  %call3 = call i64 @codegen_expr(i64 %ctx2, i64 %call), !dbg !404
  %src_val = alloca i64, align 8, !dbg !404
  store i64 %call3, ptr %src_val, align 8, !dbg !404
    #dbg_declare(ptr %src_val, !388, !DIExpression(), !405)
  %e4 = load i64, ptr %e, align 8, !dbg !406, !tbaa !6
  %call5 = call i64 @CastExpr.__field_get_target_type(i64 %e4), !dbg !406
  %target_ty = alloca i64, align 8, !dbg !406
  store i64 %call5, ptr %target_ty, align 8, !dbg !406
    #dbg_declare(ptr %target_ty, !389, !DIExpression(), !407)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !408, !tbaa !6
  %call7 = call i64 @resolve_type_expr_to_llvm(i64 %ctx6, i64 %call5), !dbg !408
  %dest_llvm_ty = alloca i64, align 8, !dbg !408
  store i64 %call7, ptr %dest_llvm_ty, align 8, !dbg !408
    #dbg_declare(ptr %dest_llvm_ty, !390, !DIExpression(), !409)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !410, !tbaa !6
  %s.ptr = inttoptr i64 %ctx8 to ptr, !dbg !410
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !410
  %builder = load i64, ptr %field, align 8, !dbg !410
  %b = alloca i64, align 8, !dbg !410
  store i64 %builder, ptr %b, align 8, !dbg !410
    #dbg_declare(ptr %b, !391, !DIExpression(), !411)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !412, !tbaa !6
  %call10 = call i64 @expr_is_float(i64 %ctx9, i64 %call), !dbg !412
  %src_is_float = alloca i64, align 8, !dbg !412
  store i64 %call10, ptr %src_is_float, align 8, !dbg !412
    #dbg_declare(ptr %src_is_float, !392, !DIExpression(), !413)
  %call11 = call i64 @LLVMTypeOf(i64 %call3), !dbg !414
  %src_llvm_ty = alloca i64, align 8, !dbg !414
  store i64 %call11, ptr %src_llvm_ty, align 8, !dbg !414
    #dbg_declare(ptr %src_llvm_ty, !393, !DIExpression(), !415)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !416, !tbaa !6
  %s.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !416
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 13, !dbg !416
  %ty_ptr = load i64, ptr %field14, align 8, !dbg !416
  %eq = icmp eq i64 %call7, %ty_ptr, !dbg !416
  %eq.i64 = zext i1 %eq to i64, !dbg !416
  %dest_is_ptr = alloca i64, align 8, !dbg !416
  store i64 %eq.i64, ptr %dest_is_ptr, align 8, !dbg !416
    #dbg_declare(ptr %dest_is_ptr, !394, !DIExpression(), !417)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !418, !tbaa !6
  %s.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !418
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 13, !dbg !418
  %ty_ptr18 = load i64, ptr %field17, align 8, !dbg !418
  %eq19 = icmp eq i64 %call11, %ty_ptr18, !dbg !418
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !418
  %src_is_ptr = alloca i64, align 8, !dbg !418
  store i64 %eq.i6420, ptr %src_is_ptr, align 8, !dbg !418
    #dbg_declare(ptr %src_is_ptr, !395, !DIExpression(), !419)
  %dest_is_float = alloca i64, align 8, !dbg !420
  store i64 0, ptr %dest_is_float, align 8, !dbg !420, !tbaa !6
    #dbg_declare(ptr %dest_is_float, !396, !DIExpression(), !421)
  %match.res = alloca i64, align 8, !dbg !420
  store i64 0, ptr %match.res, align 8, !dbg !420
  %tag = and i64 %call5, 255, !dbg !420
  %match.cmp = icmp eq i64 %tag, 0, !dbg !420
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !420

match.end:                                        ; preds = %match.arm28, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !422
  %and.l = trunc i64 %call10 to i1, !dbg !422
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !422

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call5, 8, !dbg !420
  %s.ptr21 = inttoptr i64 %payload to ptr, !dbg !420
  %field22 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr21, i32 0, i32 0, !dbg !420
  %name = load i64, ptr %field22, align 8, !dbg !420
  %call23 = call i64 @__expr_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !420
  %or.l = trunc i64 %call23 to i1, !dbg !420
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !420

match.next:                                       ; preds = %entry
  br label %match.arm28, !dbg !422

or.rhs:                                           ; preds = %match.arm
  %s.ptr24 = inttoptr i64 %payload to ptr, !dbg !420
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !420
  %name26 = load i64, ptr %field25, align 8, !dbg !420
  %call27 = call i64 @__expr_str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !420
  br label %or.merge, !dbg !420

or.merge:                                         ; preds = %or.rhs, %match.arm
  %or = phi i64 [ 1, %match.arm ], [ %call27, %or.rhs ], !dbg !420
  %cond = trunc i64 %or to i1, !dbg !420
  br i1 %cond, label %then, label %else, !dbg !420

then:                                             ; preds = %or.merge
  store i64 1, ptr %dest_is_float, align 8, !dbg !422, !tbaa !6
  br label %merge, !dbg !422

else:                                             ; preds = %or.merge
  br label %merge, !dbg !422

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !422
  store i64 %ifval, ptr %match.res, align 8, !dbg !422
  br label %match.end, !dbg !422

match.arm28:                                      ; preds = %match.next
  br label %match.end, !dbg !422

and.rhs:                                          ; preds = %match.end
  %dest_is_float29 = load i64, ptr %dest_is_float, align 8, !dbg !422, !tbaa !6
  %not.cmp = icmp eq i64 %dest_is_float29, 0, !dbg !422
  %not = zext i1 %not.cmp to i64, !dbg !422
  %and.r = trunc i64 %not to i1, !dbg !422
  br label %and.merge, !dbg !422

and.merge:                                        ; preds = %and.rhs, %match.end
  %and = phi i64 [ 0, %match.end ], [ %not, %and.rhs ], !dbg !422
  %and.l30 = trunc i64 %and to i1, !dbg !422
  br i1 %and.l30, label %and.rhs31, label %and.merge32, !dbg !422

and.rhs31:                                        ; preds = %and.merge
  %not.cmp33 = icmp eq i64 %eq.i64, 0, !dbg !422
  %not34 = zext i1 %not.cmp33 to i64, !dbg !422
  %and.r35 = trunc i64 %not34 to i1, !dbg !422
  br label %and.merge32, !dbg !422

and.merge32:                                      ; preds = %and.rhs31, %and.merge
  %and36 = phi i64 [ 0, %and.merge ], [ %not34, %and.rhs31 ], !dbg !422
  %cond37 = trunc i64 %and36 to i1, !dbg !422
  br i1 %cond37, label %then38, label %else39, !dbg !422

then38:                                           ; preds = %and.merge32
  %fval = alloca i64, align 8, !dbg !423
  store i64 %call3, ptr %fval, align 8, !dbg !423, !tbaa !6
    #dbg_declare(ptr %fval, !397, !DIExpression(), !424)
  %ctx41 = load i64, ptr %ctx, align 8, !dbg !423, !tbaa !6
  %s.ptr42 = inttoptr i64 %ctx41 to ptr, !dbg !423
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 12, !dbg !423
  %ty_f64 = load i64, ptr %field43, align 8, !dbg !423
  %ne = icmp ne i64 %call11, %ty_f64, !dbg !423
  %ne.i64 = zext i1 %ne to i64, !dbg !423
  %cond44 = trunc i64 %ne.i64 to i1, !dbg !423
  br i1 %cond44, label %then45, label %else46, !dbg !423

else39:                                           ; preds = %and.merge32
  br label %merge40, !dbg !425

merge40:                                          ; preds = %else39
  %not.cmp56 = icmp eq i64 %call10, 0, !dbg !425
  %not57 = zext i1 %not.cmp56 to i64, !dbg !425
  %and.l58 = trunc i64 %not57 to i1, !dbg !425
  br i1 %and.l58, label %and.rhs59, label %and.merge60, !dbg !425

then45:                                           ; preds = %then38
  %ctx48 = load i64, ptr %ctx, align 8, !dbg !426, !tbaa !6
  %s.ptr49 = inttoptr i64 %ctx48 to ptr, !dbg !426
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 12, !dbg !426
  %ty_f6451 = load i64, ptr %field50, align 8, !dbg !426
  %call52 = call i64 @LLVMBuildBitCast(i64 %builder, i64 %call3, i64 %ty_f6451, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !426
  store i64 %call52, ptr %fval, align 8, !dbg !426, !tbaa !6
  br label %merge47, !dbg !426

else46:                                           ; preds = %then38
  br label %merge47, !dbg !426

merge47:                                          ; preds = %else46, %then45
  %ifval53 = phi i64 [ %call52, %then45 ], [ 0, %else46 ], !dbg !426
  %fval54 = load i64, ptr %fval, align 8, !dbg !425, !tbaa !6
  %call55 = call i64 @LLVMBuildFPToSI(i64 %builder, i64 %fval54, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !425
  ret i64 %call55, !dbg !425

and.rhs59:                                        ; preds = %merge40
  %dest_is_float61 = load i64, ptr %dest_is_float, align 8, !dbg !425, !tbaa !6
  %and.r62 = trunc i64 %dest_is_float61 to i1, !dbg !425
  br label %and.merge60, !dbg !425

and.merge60:                                      ; preds = %and.rhs59, %merge40
  %and63 = phi i64 [ 0, %merge40 ], [ %dest_is_float61, %and.rhs59 ], !dbg !425
  %cond64 = trunc i64 %and63 to i1, !dbg !425
  br i1 %cond64, label %then65, label %else66, !dbg !425

then65:                                           ; preds = %and.merge60
  %ival = alloca i64, align 8, !dbg !427
  store i64 %call3, ptr %ival, align 8, !dbg !427, !tbaa !6
    #dbg_declare(ptr %ival, !398, !DIExpression(), !428)
  %cond68 = trunc i64 %eq.i6420 to i1, !dbg !427
  br i1 %cond68, label %then69, label %else70, !dbg !427

else66:                                           ; preds = %and.merge60
  br label %merge67, !dbg !429

merge67:                                          ; preds = %else66
  %and.l86 = trunc i64 %eq.i6420 to i1, !dbg !429
  br i1 %and.l86, label %and.rhs87, label %and.merge88, !dbg !429

then69:                                           ; preds = %then65
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !430, !tbaa !6
  %call73 = call i64 @codegen_target_ty_size(i64 %ctx72), !dbg !430
  %call74 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %call3, i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !430
  store i64 %call74, ptr %ival, align 8, !dbg !430, !tbaa !6
  br label %merge71, !dbg !430

else70:                                           ; preds = %then65
  br label %merge71, !dbg !430

merge71:                                          ; preds = %else70, %then69
  %ifval75 = phi i64 [ %call74, %then69 ], [ 0, %else70 ], !dbg !430
  %ival76 = load i64, ptr %ival, align 8, !dbg !431, !tbaa !6
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !431, !tbaa !6
  %s.ptr78 = inttoptr i64 %ctx77 to ptr, !dbg !431
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 12, !dbg !431
  %ty_f6480 = load i64, ptr %field79, align 8, !dbg !431
  %call81 = call i64 @LLVMBuildSIToFP(i64 %builder, i64 %ival76, i64 %ty_f6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !431
  %fval82 = alloca i64, align 8, !dbg !431
  store i64 %call81, ptr %fval82, align 8, !dbg !431
    #dbg_declare(ptr %fval82, !399, !DIExpression(), !432)
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !429, !tbaa !6
  %call84 = call i64 @codegen_target_ty_size(i64 %ctx83), !dbg !429
  %call85 = call i64 @LLVMBuildBitCast(i64 %builder, i64 %call81, i64 %call84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !429
  ret i64 %call85, !dbg !429

and.rhs87:                                        ; preds = %merge67
  %not.cmp89 = icmp eq i64 %eq.i64, 0, !dbg !429
  %not90 = zext i1 %not.cmp89 to i64, !dbg !429
  %and.r91 = trunc i64 %not90 to i1, !dbg !429
  br label %and.merge88, !dbg !429

and.merge88:                                      ; preds = %and.rhs87, %merge67
  %and92 = phi i64 [ 0, %merge67 ], [ %not90, %and.rhs87 ], !dbg !429
  %cond93 = trunc i64 %and92 to i1, !dbg !429
  br i1 %cond93, label %then94, label %else95, !dbg !429

then94:                                           ; preds = %and.merge88
  %call97 = call i64 @LLVMBuildPtrToInt(i64 %builder, i64 %call3, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !433
  ret i64 %call97, !dbg !433

else95:                                           ; preds = %and.merge88
  br label %merge96, !dbg !433

merge96:                                          ; preds = %else95
  %not.cmp98 = icmp eq i64 %eq.i6420, 0, !dbg !433
  %not99 = zext i1 %not.cmp98 to i64, !dbg !433
  %and.l100 = trunc i64 %not99 to i1, !dbg !433
  br i1 %and.l100, label %and.rhs101, label %and.merge102, !dbg !433

and.rhs101:                                       ; preds = %merge96
  %and.r103 = trunc i64 %eq.i64 to i1, !dbg !433
  br label %and.merge102, !dbg !433

and.merge102:                                     ; preds = %and.rhs101, %merge96
  %and104 = phi i64 [ 0, %merge96 ], [ %eq.i64, %and.rhs101 ], !dbg !433
  %cond105 = trunc i64 %and104 to i1, !dbg !433
  br i1 %cond105, label %then106, label %else107, !dbg !433

then106:                                          ; preds = %and.merge102
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !434, !tbaa !6
  %s.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !434
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 13, !dbg !434
  %ty_ptr112 = load i64, ptr %field111, align 8, !dbg !434
  %call113 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call3, i64 %ty_ptr112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !434
  ret i64 %call113, !dbg !434

else107:                                          ; preds = %and.merge102
  br label %merge108, !dbg !434

merge108:                                         ; preds = %else107
  %and.l114 = trunc i64 %eq.i6420 to i1, !dbg !434
  br i1 %and.l114, label %and.rhs115, label %and.merge116, !dbg !434

and.rhs115:                                       ; preds = %merge108
  %and.r117 = trunc i64 %eq.i64 to i1, !dbg !434
  br label %and.merge116, !dbg !434

and.merge116:                                     ; preds = %and.rhs115, %merge108
  %and118 = phi i64 [ 0, %merge108 ], [ %eq.i64, %and.rhs115 ], !dbg !434
  %cond119 = trunc i64 %and118 to i1, !dbg !434
  br i1 %cond119, label %then120, label %else121, !dbg !434

then120:                                          ; preds = %and.merge116
  ret i64 %call3, !dbg !435

else121:                                          ; preds = %and.merge116
  br label %merge122, !dbg !435

merge122:                                         ; preds = %else121
  %eq123 = icmp eq i64 %call11, %call7, !dbg !435
  %eq.i64124 = zext i1 %eq123 to i64, !dbg !435
  %cond125 = trunc i64 %eq.i64124 to i1, !dbg !435
  br i1 %cond125, label %then126, label %else127, !dbg !435

then126:                                          ; preds = %merge122
  ret i64 %call3, !dbg !436

else127:                                          ; preds = %merge122
  br label %merge128, !dbg !436

merge128:                                         ; preds = %else127
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !437, !tbaa !6
  %call130 = call i64 @llvm_int_type_width(i64 %call11, i64 %ctx129), !dbg !437
  %src_width = alloca i64, align 8, !dbg !437
  store i64 %call130, ptr %src_width, align 8, !dbg !437
    #dbg_declare(ptr %src_width, !400, !DIExpression(), !438)
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !439, !tbaa !6
  %call132 = call i64 @llvm_int_type_width(i64 %call7, i64 %ctx131), !dbg !439
  %dest_width = alloca i64, align 8, !dbg !439
  store i64 %call132, ptr %dest_width, align 8, !dbg !439
    #dbg_declare(ptr %dest_width, !401, !DIExpression(), !440)
  %lt = icmp slt i64 %call132, %call130, !dbg !439
  %lt.i64 = zext i1 %lt to i64, !dbg !439
  %cond133 = trunc i64 %lt.i64 to i1, !dbg !439
  br i1 %cond133, label %then134, label %else135, !dbg !439

then134:                                          ; preds = %merge128
  %call137 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %call3, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !441
  ret i64 %call137, !dbg !441

else135:                                          ; preds = %merge128
  br label %merge136, !dbg !441

merge136:                                         ; preds = %else135
  %gt = icmp sgt i64 %call132, %call130, !dbg !441
  %gt.i64 = zext i1 %gt to i64, !dbg !441
  %cond138 = trunc i64 %gt.i64 to i1, !dbg !441
  br i1 %cond138, label %then139, label %else140, !dbg !441

then139:                                          ; preds = %merge136
  %call142 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call3, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !442
  ret i64 %call142, !dbg !442

else140:                                          ; preds = %merge136
  br label %merge141, !dbg !442

merge141:                                         ; preds = %else140
  ret i64 %call3, !dbg !443
}

declare i64 @parse_int_value(i64)

declare i64 @LLVMInt1TypeInContext(i64)

define i64 @expr_is_string(i64 %0, i64 %1) !dbg !444 {
entry:
  %ctx = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %ctx, align 8, !dbg !91
  %expr = alloca i64, align 8, !dbg !91
  store i64 %1, ptr %expr, align 8, !dbg !91
  %expr1 = load i64, ptr %expr, align 8, !dbg !91, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !91
  store i64 0, ptr %match.res, align 8, !dbg !91
  %tag = and i64 %expr1, 255, !dbg !91
  %match.cmp = icmp eq i64 %tag, 3, !dbg !91
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !91

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !453
  ret i64 0, !dbg !454

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8, !dbg !91
  ret i64 1, !dbg !455

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 24, !dbg !455
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !455

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %expr1, 8, !dbg !455
  ret i64 1, !dbg !456

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 0, !dbg !456
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !456

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %expr1, 8, !dbg !456
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !457, !tbaa !6
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload9), !dbg !457
  %call11 = call i64 @lookup_sym_type(i64 %ctx10, i64 %call), !dbg !457
  %t = alloca i64, align 8, !dbg !457
  store i64 %call11, ptr %t, align 8, !dbg !457
    #dbg_declare(ptr %t, !446, !DIExpression(), !458)
  %call12 = call i64 @__expr_str_eq(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !457
  %cond = trunc i64 %call12 to i1, !dbg !457
  br i1 %cond, label %then, label %else, !dbg !457

match.next8:                                      ; preds = %match.next4
  %match.cmp14 = icmp eq i64 %tag, 7, !dbg !459
  br i1 %match.cmp14, label %match.arm13, label %match.next15, !dbg !459

then:                                             ; preds = %match.arm6
  ret i64 1, !dbg !460

else:                                             ; preds = %match.arm6
  br label %merge, !dbg !460

merge:                                            ; preds = %else
  ret i64 0, !dbg !459

match.arm13:                                      ; preds = %match.next8
  %payload16 = ashr i64 %expr1, 8, !dbg !459
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !461, !tbaa !6
  %call18 = call i64 @detect_callee_name(i64 %ctx17, i64 %payload16), !dbg !461
  %callee_name = alloca i64, align 8, !dbg !461
  store i64 %call18, ptr %callee_name, align 8, !dbg !461
    #dbg_declare(ptr %callee_name, !447, !DIExpression(), !462)
  %call19 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !461
  %cond20 = trunc i64 %call19 to i1, !dbg !461
  br i1 %cond20, label %then21, label %else22, !dbg !461

match.next15:                                     ; preds = %match.next8
  %match.cmp87 = icmp eq i64 %tag, 8, !dbg !463
  br i1 %match.cmp87, label %match.arm86, label %match.next88, !dbg !463

then21:                                           ; preds = %match.arm13
  ret i64 1, !dbg !464

else22:                                           ; preds = %match.arm13
  br label %merge23, !dbg !464

merge23:                                          ; preds = %else22
  %call24 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !464
  %cond25 = trunc i64 %call24 to i1, !dbg !464
  br i1 %cond25, label %then26, label %else27, !dbg !464

then26:                                           ; preds = %merge23
  ret i64 1, !dbg !465

else27:                                           ; preds = %merge23
  br label %merge28, !dbg !465

merge28:                                          ; preds = %else27
  %call29 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !465
  %cond30 = trunc i64 %call29 to i1, !dbg !465
  br i1 %cond30, label %then31, label %else32, !dbg !465

then31:                                           ; preds = %merge28
  ret i64 0, !dbg !466

else32:                                           ; preds = %merge28
  br label %merge33, !dbg !466

merge33:                                          ; preds = %else32
  %call34 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !466
  %cond35 = trunc i64 %call34 to i1, !dbg !466
  br i1 %cond35, label %then36, label %else37, !dbg !466

then36:                                           ; preds = %merge33
  ret i64 0, !dbg !467

else37:                                           ; preds = %merge33
  br label %merge38, !dbg !467

merge38:                                          ; preds = %else37
  %call39 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !467
  %cond40 = trunc i64 %call39 to i1, !dbg !467
  br i1 %cond40, label %then41, label %else42, !dbg !467

then41:                                           ; preds = %merge38
  ret i64 1, !dbg !468

else42:                                           ; preds = %merge38
  br label %merge43, !dbg !468

merge43:                                          ; preds = %else42
  %call44 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !468
  %cond45 = trunc i64 %call44 to i1, !dbg !468
  br i1 %cond45, label %then46, label %else47, !dbg !468

then46:                                           ; preds = %merge43
  ret i64 1, !dbg !469

else47:                                           ; preds = %merge43
  br label %merge48, !dbg !469

merge48:                                          ; preds = %else47
  %call49 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !469
  %cond50 = trunc i64 %call49 to i1, !dbg !469
  br i1 %cond50, label %then51, label %else52, !dbg !469

then51:                                           ; preds = %merge48
  ret i64 1, !dbg !470

else52:                                           ; preds = %merge48
  br label %merge53, !dbg !470

merge53:                                          ; preds = %else52
  %call54 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !470
  %cond55 = trunc i64 %call54 to i1, !dbg !470
  br i1 %cond55, label %then56, label %else57, !dbg !470

then56:                                           ; preds = %merge53
  ret i64 1, !dbg !471

else57:                                           ; preds = %merge53
  br label %merge58, !dbg !471

merge58:                                          ; preds = %else57
  %call59 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !471
  %cond60 = trunc i64 %call59 to i1, !dbg !471
  br i1 %cond60, label %then61, label %else62, !dbg !471

then61:                                           ; preds = %merge58
  ret i64 1, !dbg !472

else62:                                           ; preds = %merge58
  br label %merge63, !dbg !472

merge63:                                          ; preds = %else62
  %call64 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !472
  %cond65 = trunc i64 %call64 to i1, !dbg !472
  br i1 %cond65, label %then66, label %else67, !dbg !472

then66:                                           ; preds = %merge63
  ret i64 1, !dbg !473

else67:                                           ; preds = %merge63
  br label %merge68, !dbg !473

merge68:                                          ; preds = %else67
  %call69 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !473
  %cond70 = trunc i64 %call69 to i1, !dbg !473
  br i1 %cond70, label %then71, label %else72, !dbg !473

then71:                                           ; preds = %merge68
  ret i64 1, !dbg !474

else72:                                           ; preds = %merge68
  br label %merge73, !dbg !474

merge73:                                          ; preds = %else72
  %call74 = call i64 @__expr_str_eq(i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !474
  %cond75 = trunc i64 %call74 to i1, !dbg !474
  br i1 %cond75, label %then76, label %else77, !dbg !474

then76:                                           ; preds = %merge73
  ret i64 1, !dbg !475

else77:                                           ; preds = %merge73
  br label %merge78, !dbg !475

merge78:                                          ; preds = %else77
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !476, !tbaa !6
  %call80 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx79, i64 %call18), !dbg !476
  %ret_type = alloca i64, align 8, !dbg !476
  store i64 %call80, ptr %ret_type, align 8, !dbg !476
    #dbg_declare(ptr %ret_type, !448, !DIExpression(), !477)
  %call81 = call i64 @__expr_str_eq(i64 %call80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !476
  %cond82 = trunc i64 %call81 to i1, !dbg !476
  br i1 %cond82, label %then83, label %else84, !dbg !476

then83:                                           ; preds = %merge78
  ret i64 1, !dbg !478

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !478

merge85:                                          ; preds = %else84
  ret i64 0, !dbg !463

match.arm86:                                      ; preds = %match.next15
  %payload89 = ashr i64 %expr1, 8, !dbg !463
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !479, !tbaa !6
  %expr91 = load i64, ptr %expr, align 8, !dbg !479, !tbaa !6
  %call92 = call i64 @infer_field_expr_type(i64 %ctx90, i64 %expr91), !dbg !479
  %ft = alloca i64, align 8, !dbg !479
  store i64 %call92, ptr %ft, align 8, !dbg !479
    #dbg_declare(ptr %ft, !449, !DIExpression(), !480)
  %call93 = call i64 @__expr_str_eq(i64 %call92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !479
  %cond94 = trunc i64 %call93 to i1, !dbg !479
  br i1 %cond94, label %then95, label %else96, !dbg !479

match.next88:                                     ; preds = %match.next15
  %match.cmp120 = icmp eq i64 %tag, 5, !dbg !481
  br i1 %match.cmp120, label %match.arm119, label %match.next121, !dbg !481

then95:                                           ; preds = %match.arm86
  ret i64 1, !dbg !482

else96:                                           ; preds = %match.arm86
  br label %merge97, !dbg !482

merge97:                                          ; preds = %else96
  %call98 = call i64 @__expr_str_eq(i64 %call92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !482
  %not.cmp = icmp eq i64 %call98, 0, !dbg !482
  %not = zext i1 %not.cmp to i64, !dbg !482
  %cond99 = trunc i64 %not to i1, !dbg !482
  br i1 %cond99, label %then100, label %else101, !dbg !482

then100:                                          ; preds = %merge97
  ret i64 0, !dbg !483

else101:                                          ; preds = %merge97
  br label %merge102, !dbg !483

merge102:                                         ; preds = %else101
  %call103 = call i64 @FieldExpr.__field_get_field(i64 %payload89), !dbg !484
  %fname = alloca i64, align 8, !dbg !484
  store i64 %call103, ptr %fname, align 8, !dbg !484
    #dbg_declare(ptr %fname, !450, !DIExpression(), !485)
  %call104 = call i64 @__expr_str_eq(i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !484
  %cond105 = trunc i64 %call104 to i1, !dbg !484
  br i1 %cond105, label %then106, label %else107, !dbg !484

then106:                                          ; preds = %merge102
  ret i64 1, !dbg !486

else107:                                          ; preds = %merge102
  br label %merge108, !dbg !486

merge108:                                         ; preds = %else107
  %call109 = call i64 @__expr_str_eq(i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !486
  %cond110 = trunc i64 %call109 to i1, !dbg !486
  br i1 %cond110, label %then111, label %else112, !dbg !486

then111:                                          ; preds = %merge108
  ret i64 1, !dbg !487

else112:                                          ; preds = %merge108
  br label %merge113, !dbg !487

merge113:                                         ; preds = %else112
  %call114 = call i64 @__expr_str_eq(i64 %call103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !487
  %cond115 = trunc i64 %call114 to i1, !dbg !487
  br i1 %cond115, label %then116, label %else117, !dbg !487

then116:                                          ; preds = %merge113
  ret i64 1, !dbg !488

else117:                                          ; preds = %merge113
  br label %merge118, !dbg !488

merge118:                                         ; preds = %else117
  ret i64 0, !dbg !481

match.arm119:                                     ; preds = %match.next88
  %payload122 = ashr i64 %expr1, 8, !dbg !481
  %call123 = call i64 @BinaryExpr.__field_get_op(i64 %payload122), !dbg !481
  %eq = icmp eq i64 %call123, 73, !dbg !481
  %eq.i64 = zext i1 %eq to i64, !dbg !481
  %cond124 = trunc i64 %eq.i64 to i1, !dbg !481
  br i1 %cond124, label %then125, label %else126, !dbg !481

match.next121:                                    ; preds = %match.next88
  br label %match.arm142, !dbg !489

then125:                                          ; preds = %match.arm119
  %call128 = call i64 @BinaryExpr.__field_get_left(i64 %payload122), !dbg !490
  %left = alloca i64, align 8, !dbg !490
  store i64 %call128, ptr %left, align 8, !dbg !490
    #dbg_declare(ptr %left, !451, !DIExpression(), !491)
  %ctx129 = load i64, ptr %ctx, align 8, !dbg !490, !tbaa !6
  %call130 = call i64 @expr_is_string(i64 %ctx129, i64 %call128), !dbg !490
  %cond131 = trunc i64 %call130 to i1, !dbg !490
  br i1 %cond131, label %then132, label %else133, !dbg !490

else126:                                          ; preds = %match.arm119
  br label %merge127, !dbg !492

merge127:                                         ; preds = %else126, %merge141
  %ifval = phi i64 [ 0, %merge141 ], [ 0, %else126 ], !dbg !492
  ret i64 0, !dbg !489

then132:                                          ; preds = %then125
  ret i64 1, !dbg !493

else133:                                          ; preds = %then125
  br label %merge134, !dbg !493

merge134:                                         ; preds = %else133
  %call135 = call i64 @BinaryExpr.__field_get_right(i64 %payload122), !dbg !494
  %right = alloca i64, align 8, !dbg !494
  store i64 %call135, ptr %right, align 8, !dbg !494
    #dbg_declare(ptr %right, !452, !DIExpression(), !495)
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !494, !tbaa !6
  %call137 = call i64 @expr_is_string(i64 %ctx136, i64 %call135), !dbg !494
  %cond138 = trunc i64 %call137 to i1, !dbg !494
  br i1 %cond138, label %then139, label %else140, !dbg !494

then139:                                          ; preds = %merge134
  ret i64 1, !dbg !492

else140:                                          ; preds = %merge134
  br label %merge141, !dbg !492

merge141:                                         ; preds = %else140
  br label %merge127, !dbg !492

match.arm142:                                     ; preds = %match.next121
  ret i64 0, !dbg !453
}

declare i64 @IdentExpr.__field_get_name(i64)

define i64 @detect_callee_name(i64 %0, i64 %1) !dbg !496 {
entry:
  %ctx = alloca i64, align 8, !dbg !454
  store i64 %0, ptr %ctx, align 8, !dbg !454
  %ce = alloca i64, align 8, !dbg !454
  store i64 %1, ptr %ce, align 8, !dbg !454
  %ce1 = load i64, ptr %ce, align 8, !dbg !454, !tbaa !6
  %call = call i64 @CallExpr.__field_get_func(i64 %ce1), !dbg !454
  %match.res = alloca i64, align 8, !dbg !454
  store i64 0, ptr %match.res, align 8, !dbg !454
  %tag = and i64 %call, 255, !dbg !454
  %match.cmp = icmp eq i64 %tag, 0, !dbg !454
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !454

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !497
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !498

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !454
  %call2 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !499
  ret i64 %call2, !dbg !499

match.next:                                       ; preds = %entry
  %match.cmp4 = icmp eq i64 %tag, 8, !dbg !499
  br i1 %match.cmp4, label %match.arm3, label %match.next5, !dbg !499

match.arm3:                                       ; preds = %match.next
  %payload6 = ashr i64 %call, 8, !dbg !499
  %call7 = call i64 @FieldExpr.__field_get_field(i64 %payload6), !dbg !500
  ret i64 %call7, !dbg !500

match.next5:                                      ; preds = %match.next
  br label %match.arm8, !dbg !500

match.arm8:                                       ; preds = %match.next5
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !497
}

declare i64 @CodegenCtx.lookup_fn_ret_type(i64, i64)

define i64 @infer_field_expr_type(i64 %0, i64 %1) !dbg !501 {
entry:
  %ctx = alloca i64, align 8, !dbg !498
  store i64 %0, ptr %ctx, align 8, !dbg !498
  %expr = alloca i64, align 8, !dbg !498
  store i64 %1, ptr %expr, align 8, !dbg !498
  %expr1 = load i64, ptr %expr, align 8, !dbg !498, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !498
  store i64 0, ptr %match.res, align 8, !dbg !498
  %tag = and i64 %expr1, 255, !dbg !498
  %match.cmp = icmp eq i64 %tag, 0, !dbg !498
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !498

match.end:                                        ; preds = %match.arm36, %merge27, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !507
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !508

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8, !dbg !498
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !509, !tbaa !6
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !509
  %call3 = call i64 @lookup_sym_type(i64 %ctx2, i64 %call), !dbg !509
  ret i64 %call3, !dbg !509

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 8, !dbg !509
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !509

match.arm4:                                       ; preds = %match.next
  %payload7 = ashr i64 %expr1, 8, !dbg !509
  %call8 = call i64 @FieldExpr.__field_get_x(i64 %payload7), !dbg !510
  %fx = alloca i64, align 8, !dbg !510
  store i64 %call8, ptr %fx, align 8, !dbg !510
    #dbg_declare(ptr %fx, !503, !DIExpression(), !511)
  %call9 = call i64 @FieldExpr.__field_get_field(i64 %payload7), !dbg !512
  %ff = alloca i64, align 8, !dbg !512
  store i64 %call9, ptr %ff, align 8, !dbg !512
    #dbg_declare(ptr %ff, !504, !DIExpression(), !513)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !514, !tbaa !6
  %call11 = call i64 @infer_field_expr_type(i64 %ctx10, i64 %call8), !dbg !514
  %recv_type = alloca i64, align 8, !dbg !514
  store i64 %call11, ptr %recv_type, align 8, !dbg !514
    #dbg_declare(ptr %recv_type, !505, !DIExpression(), !515)
  %call12 = call i64 @__expr_str_eq(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !514
  %not.cmp = icmp eq i64 %call12, 0, !dbg !514
  %not = zext i1 %not.cmp to i64, !dbg !514
  %cond = trunc i64 %not to i1, !dbg !514
  br i1 %cond, label %then, label %else, !dbg !514

match.next6:                                      ; preds = %match.next
  %match.cmp16 = icmp eq i64 %tag, 7, !dbg !516
  br i1 %match.cmp16, label %match.arm15, label %match.next17, !dbg !516

then:                                             ; preds = %match.arm4
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !516, !tbaa !6
  %call14 = call i64 @CodegenCtx.lookup_struct_field_type(i64 %ctx13, i64 %call11, i64 %call9), !dbg !516
  ret i64 %call14, !dbg !516

else:                                             ; preds = %match.arm4
  br label %merge, !dbg !516

merge:                                            ; preds = %else
  store i64 0, ptr %match.res, align 8, !dbg !516
  br label %match.end, !dbg !516

match.arm15:                                      ; preds = %match.next6
  %payload18 = ashr i64 %expr1, 8, !dbg !516
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !517, !tbaa !6
  %call20 = call i64 @detect_callee_name(i64 %ctx19, i64 %payload18), !dbg !517
  %cn = alloca i64, align 8, !dbg !517
  store i64 %call20, ptr %cn, align 8, !dbg !517
    #dbg_declare(ptr %cn, !506, !DIExpression(), !518)
  %call21 = call i64 @__expr_str_eq(i64 %call20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !517
  %not.cmp22 = icmp eq i64 %call21, 0, !dbg !517
  %not23 = zext i1 %not.cmp22 to i64, !dbg !517
  %cond24 = trunc i64 %not23 to i1, !dbg !517
  br i1 %cond24, label %then25, label %else26, !dbg !517

match.next17:                                     ; preds = %match.next6
  %match.cmp31 = icmp eq i64 %tag, 9, !dbg !519
  br i1 %match.cmp31, label %match.arm30, label %match.next32, !dbg !519

then25:                                           ; preds = %match.arm15
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !519, !tbaa !6
  %call29 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx28, i64 %call20), !dbg !519
  ret i64 %call29, !dbg !519

else26:                                           ; preds = %match.arm15
  br label %merge27, !dbg !519

merge27:                                          ; preds = %else26
  store i64 0, ptr %match.res, align 8, !dbg !519
  br label %match.end, !dbg !519

match.arm30:                                      ; preds = %match.next17
  %payload33 = ashr i64 %expr1, 8, !dbg !519
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !507, !tbaa !6
  %call35 = call i64 @infer_index_elem_type(i64 %ctx34, i64 %payload33), !dbg !507
  ret i64 %call35, !dbg !507

match.next32:                                     ; preds = %match.next17
  br label %match.arm36, !dbg !507

match.arm36:                                      ; preds = %match.next32
  br label %match.end, !dbg !507
}

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @BinaryExpr.__field_get_op(i64)

declare i64 @BinaryExpr.__field_get_left(i64)

declare i64 @BinaryExpr.__field_get_right(i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @CodegenCtx.lookup_struct_field_type(i64, i64, i64)

define i64 @infer_index_elem_type(i64 %0, i64 %1) !dbg !520 {
entry:
  %ctx = alloca i64, align 8, !dbg !508
  store i64 %0, ptr %ctx, align 8, !dbg !508
  %ie = alloca i64, align 8, !dbg !508
  store i64 %1, ptr %ie, align 8, !dbg !508
  %ie1 = load i64, ptr %ie, align 8, !dbg !527, !tbaa !6
  %call = call i64 @IndexExpr.__field_get_x(i64 %ie1), !dbg !527
  %inner = alloca i64, align 8, !dbg !527
  store i64 %call, ptr %inner, align 8, !dbg !527
    #dbg_declare(ptr %inner, !522, !DIExpression(), !528)
  %match.res = alloca i64, align 8, !dbg !527
  store i64 0, ptr %match.res, align 8, !dbg !527
  %tag = and i64 %call, 255, !dbg !527
  %match.cmp = icmp eq i64 %tag, 0, !dbg !527
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !527

match.end:                                        ; preds = %match.arm31, %merge28, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !529
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !530

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %call, 8, !dbg !527
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !531, !tbaa !6
  %call3 = call i64 @IdentExpr.__field_get_name(i64 %payload), !dbg !531
  %call4 = call i64 @lookup_sym_list_elem_type(i64 %ctx2, i64 %call3), !dbg !531
  ret i64 %call4, !dbg !531

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 8, !dbg !531
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !531

match.arm5:                                       ; preds = %match.next
  %payload8 = ashr i64 %call, 8, !dbg !531
  %call9 = call i64 @FieldExpr.__field_get_x(i64 %payload8), !dbg !532
  %fx = alloca i64, align 8, !dbg !532
  store i64 %call9, ptr %fx, align 8, !dbg !532
    #dbg_declare(ptr %fx, !523, !DIExpression(), !533)
  %call10 = call i64 @FieldExpr.__field_get_field(i64 %payload8), !dbg !534
  %ff = alloca i64, align 8, !dbg !534
  store i64 %call10, ptr %ff, align 8, !dbg !534
    #dbg_declare(ptr %ff, !524, !DIExpression(), !535)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !536, !tbaa !6
  %call12 = call i64 @infer_field_expr_type(i64 %ctx11, i64 %call9), !dbg !536
  %recv_type = alloca i64, align 8, !dbg !536
  store i64 %call12, ptr %recv_type, align 8, !dbg !536
    #dbg_declare(ptr %recv_type, !525, !DIExpression(), !537)
  %call13 = call i64 @__expr_str_eq(i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !536
  %not.cmp = icmp eq i64 %call13, 0, !dbg !536
  %not = zext i1 %not.cmp to i64, !dbg !536
  %cond = trunc i64 %not to i1, !dbg !536
  br i1 %cond, label %then, label %else, !dbg !536

match.next7:                                      ; preds = %match.next
  %match.cmp17 = icmp eq i64 %tag, 7, !dbg !538
  br i1 %match.cmp17, label %match.arm16, label %match.next18, !dbg !538

then:                                             ; preds = %match.arm5
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !538, !tbaa !6
  %call15 = call i64 @lookup_struct_field_list_elem_type(i64 %ctx14, i64 %call12, i64 %call10), !dbg !538
  ret i64 %call15, !dbg !538

else:                                             ; preds = %match.arm5
  br label %merge, !dbg !538

merge:                                            ; preds = %else
  store i64 0, ptr %match.res, align 8, !dbg !538
  br label %match.end, !dbg !538

match.arm16:                                      ; preds = %match.next7
  %payload19 = ashr i64 %call, 8, !dbg !538
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !539, !tbaa !6
  %call21 = call i64 @detect_callee_name(i64 %ctx20, i64 %payload19), !dbg !539
  %cn = alloca i64, align 8, !dbg !539
  store i64 %call21, ptr %cn, align 8, !dbg !539
    #dbg_declare(ptr %cn, !526, !DIExpression(), !540)
  %call22 = call i64 @__expr_str_eq(i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !539
  %not.cmp23 = icmp eq i64 %call22, 0, !dbg !539
  %not24 = zext i1 %not.cmp23 to i64, !dbg !539
  %cond25 = trunc i64 %not24 to i1, !dbg !539
  br i1 %cond25, label %then26, label %else27, !dbg !539

match.next18:                                     ; preds = %match.next7
  br label %match.arm31, !dbg !529

then26:                                           ; preds = %match.arm16
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !529, !tbaa !6
  %call30 = call i64 @lookup_fn_ret_list_elem_type(i64 %ctx29, i64 %call21), !dbg !529
  ret i64 %call30, !dbg !529

else27:                                           ; preds = %match.arm16
  br label %merge28, !dbg !529

merge28:                                          ; preds = %else27
  store i64 0, ptr %match.res, align 8, !dbg !529
  br label %match.end, !dbg !529

match.arm31:                                      ; preds = %match.next18
  br label %match.end, !dbg !529
}

declare i64 @IndexExpr.__field_get_x(i64)

define i64 @expr_is_float(i64 %0, i64 %1) !dbg !541 {
entry:
  %ctx = alloca i64, align 8, !dbg !530
  store i64 %0, ptr %ctx, align 8, !dbg !530
  %expr = alloca i64, align 8, !dbg !530
  store i64 %1, ptr %expr, align 8, !dbg !530
  %expr1 = load i64, ptr %expr, align 8, !dbg !530, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !530
  store i64 0, ptr %match.res, align 8, !dbg !530
  %tag = and i64 %expr1, 255, !dbg !530
  %match.cmp = icmp eq i64 %tag, 2, !dbg !530
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !530

match.end:                                        ; No predecessors!
  %match.val99 = load i64, ptr %match.res, align 8, !dbg !552
  ret i64 0, !dbg !553

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %expr1, 8, !dbg !530
  ret i64 1, !dbg !554

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !554
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !554

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %expr1, 8, !dbg !554
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !555, !tbaa !6
  %call = call i64 @IdentExpr.__field_get_name(i64 %payload5), !dbg !555
  %call7 = call i64 @lookup_sym_type(i64 %ctx6, i64 %call), !dbg !555
  %t = alloca i64, align 8, !dbg !555
  store i64 %call7, ptr %t, align 8, !dbg !555
    #dbg_declare(ptr %t, !543, !DIExpression(), !556)
  %call8 = call i64 @__expr_str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !555
  %cond = trunc i64 %call8 to i1, !dbg !555
  br i1 %cond, label %then, label %else, !dbg !555

match.next4:                                      ; preds = %match.next
  %match.cmp15 = icmp eq i64 %tag, 7, !dbg !557
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !557

then:                                             ; preds = %match.arm2
  ret i64 1, !dbg !558

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !558

merge:                                            ; preds = %else
  %call9 = call i64 @__expr_str_eq(i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !558
  %cond10 = trunc i64 %call9 to i1, !dbg !558
  br i1 %cond10, label %then11, label %else12, !dbg !558

then11:                                           ; preds = %merge
  ret i64 1, !dbg !559

else12:                                           ; preds = %merge
  br label %merge13, !dbg !559

merge13:                                          ; preds = %else12
  ret i64 0, !dbg !557

match.arm14:                                      ; preds = %match.next4
  %payload17 = ashr i64 %expr1, 8, !dbg !557
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !560, !tbaa !6
  %call19 = call i64 @detect_callee_name(i64 %ctx18, i64 %payload17), !dbg !560
  %callee_name = alloca i64, align 8, !dbg !560
  store i64 %call19, ptr %callee_name, align 8, !dbg !560
    #dbg_declare(ptr %callee_name, !544, !DIExpression(), !561)
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !562, !tbaa !6
  %call21 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx20, i64 %call19), !dbg !562
  %ret_type = alloca i64, align 8, !dbg !562
  store i64 %call21, ptr %ret_type, align 8, !dbg !562
    #dbg_declare(ptr %ret_type, !545, !DIExpression(), !563)
  %call22 = call i64 @__expr_str_eq(i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !562
  %cond23 = trunc i64 %call22 to i1, !dbg !562
  br i1 %cond23, label %then24, label %else25, !dbg !562

match.next16:                                     ; preds = %match.next4
  %match.cmp33 = icmp eq i64 %tag, 8, !dbg !564
  br i1 %match.cmp33, label %match.arm32, label %match.next34, !dbg !564

then24:                                           ; preds = %match.arm14
  ret i64 1, !dbg !565

else25:                                           ; preds = %match.arm14
  br label %merge26, !dbg !565

merge26:                                          ; preds = %else25
  %call27 = call i64 @__expr_str_eq(i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !565
  %cond28 = trunc i64 %call27 to i1, !dbg !565
  br i1 %cond28, label %then29, label %else30, !dbg !565

then29:                                           ; preds = %merge26
  ret i64 1, !dbg !566

else30:                                           ; preds = %merge26
  br label %merge31, !dbg !566

merge31:                                          ; preds = %else30
  ret i64 0, !dbg !564

match.arm32:                                      ; preds = %match.next16
  %payload35 = ashr i64 %expr1, 8, !dbg !564
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !567, !tbaa !6
  %expr37 = load i64, ptr %expr, align 8, !dbg !567, !tbaa !6
  %call38 = call i64 @infer_field_expr_type(i64 %ctx36, i64 %expr37), !dbg !567
  %ft = alloca i64, align 8, !dbg !567
  store i64 %call38, ptr %ft, align 8, !dbg !567
    #dbg_declare(ptr %ft, !546, !DIExpression(), !568)
  %call39 = call i64 @__expr_str_eq(i64 %call38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !567
  %cond40 = trunc i64 %call39 to i1, !dbg !567
  br i1 %cond40, label %then41, label %else42, !dbg !567

match.next34:                                     ; preds = %match.next16
  %match.cmp50 = icmp eq i64 %tag, 6, !dbg !569
  br i1 %match.cmp50, label %match.arm49, label %match.next51, !dbg !569

then41:                                           ; preds = %match.arm32
  ret i64 1, !dbg !570

else42:                                           ; preds = %match.arm32
  br label %merge43, !dbg !570

merge43:                                          ; preds = %else42
  %call44 = call i64 @__expr_str_eq(i64 %call38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !570
  %cond45 = trunc i64 %call44 to i1, !dbg !570
  br i1 %cond45, label %then46, label %else47, !dbg !570

then46:                                           ; preds = %merge43
  ret i64 1, !dbg !571

else47:                                           ; preds = %merge43
  br label %merge48, !dbg !571

merge48:                                          ; preds = %else47
  ret i64 0, !dbg !569

match.arm49:                                      ; preds = %match.next34
  %payload52 = ashr i64 %expr1, 8, !dbg !569
  %call53 = call i64 @UnaryExpr.__field_get_x(i64 %payload52), !dbg !572
  %inner = alloca i64, align 8, !dbg !572
  store i64 %call53, ptr %inner, align 8, !dbg !572
    #dbg_declare(ptr %inner, !547, !DIExpression(), !573)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !574, !tbaa !6
  %call55 = call i64 @expr_is_float(i64 %ctx54, i64 %call53), !dbg !574
  ret i64 %call55, !dbg !574

match.next51:                                     ; preds = %match.next34
  %match.cmp57 = icmp eq i64 %tag, 5, !dbg !574
  br i1 %match.cmp57, label %match.arm56, label %match.next58, !dbg !574

match.arm56:                                      ; preds = %match.next51
  %payload59 = ashr i64 %expr1, 8, !dbg !574
  %call60 = call i64 @BinaryExpr.__field_get_left(i64 %payload59), !dbg !575
  %left = alloca i64, align 8, !dbg !575
  store i64 %call60, ptr %left, align 8, !dbg !575
    #dbg_declare(ptr %left, !548, !DIExpression(), !576)
  %ctx61 = load i64, ptr %ctx, align 8, !dbg !575, !tbaa !6
  %call62 = call i64 @expr_is_float(i64 %ctx61, i64 %call60), !dbg !575
  %cond63 = trunc i64 %call62 to i1, !dbg !575
  br i1 %cond63, label %then64, label %else65, !dbg !575

match.next58:                                     ; preds = %match.next51
  %match.cmp75 = icmp eq i64 %tag, 25, !dbg !577
  br i1 %match.cmp75, label %match.arm74, label %match.next76, !dbg !577

then64:                                           ; preds = %match.arm56
  ret i64 1, !dbg !578

else65:                                           ; preds = %match.arm56
  br label %merge66, !dbg !578

merge66:                                          ; preds = %else65
  %call67 = call i64 @BinaryExpr.__field_get_right(i64 %payload59), !dbg !579
  %right = alloca i64, align 8, !dbg !579
  store i64 %call67, ptr %right, align 8, !dbg !579
    #dbg_declare(ptr %right, !549, !DIExpression(), !580)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !579, !tbaa !6
  %call69 = call i64 @expr_is_float(i64 %ctx68, i64 %call67), !dbg !579
  %cond70 = trunc i64 %call69 to i1, !dbg !579
  br i1 %cond70, label %then71, label %else72, !dbg !579

then71:                                           ; preds = %merge66
  ret i64 1, !dbg !581

else72:                                           ; preds = %merge66
  br label %merge73, !dbg !581

merge73:                                          ; preds = %else72
  ret i64 0, !dbg !577

match.arm74:                                      ; preds = %match.next58
  %payload77 = ashr i64 %expr1, 8, !dbg !577
  %call78 = call i64 @CastExpr.__field_get_target_type(i64 %payload77), !dbg !582
  %target = alloca i64, align 8, !dbg !582
  store i64 %call78, ptr %target, align 8, !dbg !582
    #dbg_declare(ptr %target, !550, !DIExpression(), !583)
  %match.res79 = alloca i64, align 8, !dbg !582
  store i64 0, ptr %match.res79, align 8, !dbg !582
  %tag80 = and i64 %call78, 255, !dbg !582
  %match.cmp83 = icmp eq i64 %tag80, 0, !dbg !582
  br i1 %match.cmp83, label %match.arm82, label %match.next84, !dbg !582

match.next76:                                     ; preds = %match.next58
  br label %match.arm98, !dbg !584

match.end81:                                      ; preds = %match.arm97, %merge96
  %match.val = load i64, ptr %match.res79, align 8, !dbg !585
  ret i64 0, !dbg !584

match.arm82:                                      ; preds = %match.arm74
  %payload85 = ashr i64 %call78, 8, !dbg !582
  %call86 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload85), !dbg !586
  %tname = alloca i64, align 8, !dbg !586
  store i64 %call86, ptr %tname, align 8, !dbg !586
    #dbg_declare(ptr %tname, !551, !DIExpression(), !587)
  %call87 = call i64 @__expr_str_eq(i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !586
  %cond88 = trunc i64 %call87 to i1, !dbg !586
  br i1 %cond88, label %then89, label %else90, !dbg !586

match.next84:                                     ; preds = %match.arm74
  br label %match.arm97, !dbg !585

then89:                                           ; preds = %match.arm82
  ret i64 1, !dbg !588

else90:                                           ; preds = %match.arm82
  br label %merge91, !dbg !588

merge91:                                          ; preds = %else90
  %call92 = call i64 @__expr_str_eq(i64 %call86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !588
  %cond93 = trunc i64 %call92 to i1, !dbg !588
  br i1 %cond93, label %then94, label %else95, !dbg !588

then94:                                           ; preds = %merge91
  ret i64 1, !dbg !585

else95:                                           ; preds = %merge91
  br label %merge96, !dbg !585

merge96:                                          ; preds = %else95
  store i64 0, ptr %match.res79, align 8, !dbg !585
  br label %match.end81, !dbg !585

match.arm97:                                      ; preds = %match.next84
  br label %match.end81, !dbg !585

match.arm98:                                      ; preds = %match.next76
  ret i64 0, !dbg !552
}

declare i64 @UnaryExpr.__field_get_x(i64)

declare i64 @CastExpr.__field_get_target_type(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

define internal i64 @float_binop(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !589 {
entry:
  %ctx = alloca i64, align 8, !dbg !553
  store i64 %0, ptr %ctx, align 8, !dbg !553
  %lhs = alloca i64, align 8, !dbg !553
  store i64 %1, ptr %lhs, align 8, !dbg !553
  %rhs = alloca i64, align 8, !dbg !553
  store i64 %2, ptr %rhs, align 8, !dbg !553
  %op = alloca i64, align 8, !dbg !553
  store i64 %3, ptr %op, align 8, !dbg !553
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !595, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !595
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !595
  %builder = load i64, ptr %field, align 8, !dbg !595
  %b = alloca i64, align 8, !dbg !595
  store i64 %builder, ptr %b, align 8, !dbg !595
    #dbg_declare(ptr %b, !591, !DIExpression(), !596)
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !597, !tbaa !6
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !597, !tbaa !6
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !597
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 12, !dbg !597
  %ty_f64 = load i64, ptr %field5, align 8, !dbg !597
  %call = call i64 @LLVMBuildBitCast(i64 %builder, i64 %lhs2, i64 %ty_f64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !597
  %fl = alloca i64, align 8, !dbg !597
  store i64 %call, ptr %fl, align 8, !dbg !597
    #dbg_declare(ptr %fl, !592, !DIExpression(), !598)
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !599, !tbaa !6
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !599, !tbaa !6
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !599
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 12, !dbg !599
  %ty_f6410 = load i64, ptr %field9, align 8, !dbg !599
  %call11 = call i64 @LLVMBuildBitCast(i64 %builder, i64 %rhs6, i64 %ty_f6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !599
  %fr = alloca i64, align 8, !dbg !599
  store i64 %call11, ptr %fr, align 8, !dbg !599
    #dbg_declare(ptr %fr, !593, !DIExpression(), !600)
  %result = alloca i64, align 8, !dbg !601
  store i64 0, ptr %result, align 8, !dbg !601, !tbaa !6
    #dbg_declare(ptr %result, !594, !DIExpression(), !602)
  %op12 = load i64, ptr %op, align 8, !dbg !601, !tbaa !6
  %eq = icmp eq i64 %op12, 0, !dbg !601
  %eq.i64 = zext i1 %eq to i64, !dbg !601
  %cond = trunc i64 %eq.i64 to i1, !dbg !601
  br i1 %cond, label %then, label %else, !dbg !601

then:                                             ; preds = %entry
  %call13 = call i64 @LLVMBuildFAdd(i64 %builder, i64 %call, i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !603
  store i64 %call13, ptr %result, align 8, !dbg !603, !tbaa !6
  br label %merge, !dbg !603

else:                                             ; preds = %entry
  br label %merge, !dbg !603

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ], !dbg !603
  %op14 = load i64, ptr %op, align 8, !dbg !603, !tbaa !6
  %eq15 = icmp eq i64 %op14, 1, !dbg !603
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !603
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !603
  br i1 %cond17, label %then18, label %else19, !dbg !603

then18:                                           ; preds = %merge
  %call21 = call i64 @LLVMBuildFSub(i64 %builder, i64 %call, i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !604
  store i64 %call21, ptr %result, align 8, !dbg !604, !tbaa !6
  br label %merge20, !dbg !604

else19:                                           ; preds = %merge
  br label %merge20, !dbg !604

merge20:                                          ; preds = %else19, %then18
  %ifval22 = phi i64 [ %call21, %then18 ], [ 0, %else19 ], !dbg !604
  %op23 = load i64, ptr %op, align 8, !dbg !604, !tbaa !6
  %eq24 = icmp eq i64 %op23, 2, !dbg !604
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !604
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !604
  br i1 %cond26, label %then27, label %else28, !dbg !604

then27:                                           ; preds = %merge20
  %call30 = call i64 @LLVMBuildFMul(i64 %builder, i64 %call, i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !605
  store i64 %call30, ptr %result, align 8, !dbg !605, !tbaa !6
  br label %merge29, !dbg !605

else28:                                           ; preds = %merge20
  br label %merge29, !dbg !605

merge29:                                          ; preds = %else28, %then27
  %ifval31 = phi i64 [ %call30, %then27 ], [ 0, %else28 ], !dbg !605
  %op32 = load i64, ptr %op, align 8, !dbg !605, !tbaa !6
  %eq33 = icmp eq i64 %op32, 3, !dbg !605
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !605
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !605
  br i1 %cond35, label %then36, label %else37, !dbg !605

then36:                                           ; preds = %merge29
  %call39 = call i64 @LLVMBuildFDiv(i64 %builder, i64 %call, i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !606
  store i64 %call39, ptr %result, align 8, !dbg !606, !tbaa !6
  br label %merge38, !dbg !606

else37:                                           ; preds = %merge29
  br label %merge38, !dbg !606

merge38:                                          ; preds = %else37, %then36
  %ifval40 = phi i64 [ %call39, %then36 ], [ 0, %else37 ], !dbg !606
  %result41 = load i64, ptr %result, align 8, !dbg !607, !tbaa !6
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !607, !tbaa !6
  %call43 = call i64 @codegen_target_ty_size(i64 %ctx42), !dbg !607
  %call44 = call i64 @LLVMBuildBitCast(i64 %builder, i64 %result41, i64 %call43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !607
  ret i64 %call44, !dbg !607
}

define internal i64 @float_cmp(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !159 {
entry:
  %ctx = alloca i64, align 8, !dbg !607
  store i64 %0, ptr %ctx, align 8, !dbg !607
  %lhs = alloca i64, align 8, !dbg !607
  store i64 %1, ptr %lhs, align 8, !dbg !607
  %rhs = alloca i64, align 8, !dbg !607
  store i64 %2, ptr %rhs, align 8, !dbg !607
  %pred = alloca i64, align 8, !dbg !607
  store i64 %3, ptr %pred, align 8, !dbg !607
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !608, !tbaa !6
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !608
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !608
  %builder = load i64, ptr %field, align 8, !dbg !608
  %b = alloca i64, align 8, !dbg !608
  store i64 %builder, ptr %b, align 8, !dbg !608
    #dbg_declare(ptr %b, !161, !DIExpression(), !609)
  %lhs2 = load i64, ptr %lhs, align 8, !dbg !610, !tbaa !6
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !610, !tbaa !6
  %s.ptr4 = inttoptr i64 %ctx3 to ptr, !dbg !610
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 12, !dbg !610
  %ty_f64 = load i64, ptr %field5, align 8, !dbg !610
  %call = call i64 @LLVMBuildBitCast(i64 %builder, i64 %lhs2, i64 %ty_f64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !610
  %fl = alloca i64, align 8, !dbg !610
  store i64 %call, ptr %fl, align 8, !dbg !610
    #dbg_declare(ptr %fl, !162, !DIExpression(), !611)
  %rhs6 = load i64, ptr %rhs, align 8, !dbg !612, !tbaa !6
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !612, !tbaa !6
  %s.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !612
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 12, !dbg !612
  %ty_f6410 = load i64, ptr %field9, align 8, !dbg !612
  %call11 = call i64 @LLVMBuildBitCast(i64 %builder, i64 %rhs6, i64 %ty_f6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !612
  %fr = alloca i64, align 8, !dbg !612
  store i64 %call11, ptr %fr, align 8, !dbg !612
    #dbg_declare(ptr %fr, !163, !DIExpression(), !613)
  %pred12 = load i64, ptr %pred, align 8, !dbg !614, !tbaa !6
  %call13 = call i64 @LLVMBuildFCmp(i64 %builder, i64 %pred12, i64 %call, i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !614
  %cmp = alloca i64, align 8, !dbg !614
  store i64 %call13, ptr %cmp, align 8, !dbg !614
    #dbg_declare(ptr %cmp, !164, !DIExpression(), !615)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !158, !tbaa !6
  %call15 = call i64 @codegen_target_ty_size(i64 %ctx14), !dbg !158
  %call16 = call i64 @LLVMBuildZExt(i64 %builder, i64 %call13, i64 %call15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !158
  ret i64 %call16, !dbg !158
}

declare i64 @interp_concat(i64, i64, i64)

declare i64 @get_or_declare_fn(i64, i64, i64)

declare i64 @List.new()

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @UnaryExpr.__field_get_op(i64)

declare i64 @CastExpr.__field_get_expr(i64)

define internal i64 @llvm_int_type_width(i64 %0, i64 %1) !dbg !616 {
entry:
  %ty = alloca i64, align 8, !dbg !443
  store i64 %0, ptr %ty, align 8, !dbg !443
  %ctx = alloca i64, align 8, !dbg !443
  store i64 %1, ptr %ctx, align 8, !dbg !443
  %ty1 = load i64, ptr %ty, align 8, !dbg !443, !tbaa !6
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !443, !tbaa !6
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !443
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !443
  %ty_i64 = load i64, ptr %field, align 8, !dbg !443
  %eq = icmp eq i64 %ty1, %ty_i64, !dbg !443
  %eq.i64 = zext i1 %eq to i64, !dbg !443
  %cond = trunc i64 %eq.i64 to i1, !dbg !443
  br i1 %cond, label %then, label %else, !dbg !443

then:                                             ; preds = %entry
  ret i64 64, !dbg !617

else:                                             ; preds = %entry
  br label %merge, !dbg !617

merge:                                            ; preds = %else
  %ty3 = load i64, ptr %ty, align 8, !dbg !617, !tbaa !6
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !617, !tbaa !6
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !617
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 9, !dbg !617
  %ty_i32 = load i64, ptr %field6, align 8, !dbg !617
  %eq7 = icmp eq i64 %ty3, %ty_i32, !dbg !617
  %eq.i648 = zext i1 %eq7 to i64, !dbg !617
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !617
  br i1 %cond9, label %then10, label %else11, !dbg !617

then10:                                           ; preds = %merge
  ret i64 32, !dbg !618

else11:                                           ; preds = %merge
  br label %merge12, !dbg !618

merge12:                                          ; preds = %else11
  %ty13 = load i64, ptr %ty, align 8, !dbg !618, !tbaa !6
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !618, !tbaa !6
  %s.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !618
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 8, !dbg !618
  %ty_i16 = load i64, ptr %field16, align 8, !dbg !618
  %eq17 = icmp eq i64 %ty13, %ty_i16, !dbg !618
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !618
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !618
  br i1 %cond19, label %then20, label %else21, !dbg !618

then20:                                           ; preds = %merge12
  ret i64 16, !dbg !619

else21:                                           ; preds = %merge12
  br label %merge22, !dbg !619

merge22:                                          ; preds = %else21
  %ty23 = load i64, ptr %ty, align 8, !dbg !619, !tbaa !6
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !619, !tbaa !6
  %s.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !619
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 7, !dbg !619
  %ty_i8 = load i64, ptr %field26, align 8, !dbg !619
  %eq27 = icmp eq i64 %ty23, %ty_i8, !dbg !619
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !619
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !619
  br i1 %cond29, label %then30, label %else31, !dbg !619

then30:                                           ; preds = %merge22
  ret i64 8, !dbg !620

else31:                                           ; preds = %merge22
  br label %merge32, !dbg !620

merge32:                                          ; preds = %else31
  %ty33 = load i64, ptr %ty, align 8, !dbg !620, !tbaa !6
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !620, !tbaa !6
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !620
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 6, !dbg !620
  %ty_i1 = load i64, ptr %field36, align 8, !dbg !620
  %eq37 = icmp eq i64 %ty33, %ty_i1, !dbg !620
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !620
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !620
  br i1 %cond39, label %then40, label %else41, !dbg !620

then40:                                           ; preds = %merge32
  ret i64 1, !dbg !621

else41:                                           ; preds = %merge32
  br label %merge42, !dbg !621

merge42:                                          ; preds = %else41
  ret i64 64, !dbg !622
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__expr_str_eq", linkageName: "__expr_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 132, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "icmp_ensure_lhs_int", linkageName: "icmp_ensure_lhs_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 139, column: 9, scope: !10)
!12 = !DILocation(line: 141, column: 5, scope: !10)
!13 = distinct !DISubprogram(name: "icmp_ensure_rhs_int", linkageName: "icmp_ensure_rhs_int", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 147, column: 9, scope: !13)
!15 = !DILocation(line: 149, column: 5, scope: !13)
!16 = distinct !DISubprogram(name: "codegen_expr", linkageName: "codegen_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!17 = !{!18, !20}
!18 = !DILocalVariable(name: "body", scope: !16, file: !1, line: 173, type: !19)
!19 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!20 = !DILocalVariable(name: "inner", scope: !16, file: !1, line: 195, type: !19)
!21 = !DILocation(line: 199, column: 13, scope: !16)
!22 = !DILocation(line: 202, column: 5, scope: !16)
!23 = !DILocation(line: 161, column: 29, scope: !16)
!24 = !DILocation(line: 162, column: 31, scope: !16)
!25 = !DILocation(line: 163, column: 30, scope: !16)
!26 = !DILocation(line: 164, column: 32, scope: !16)
!27 = !DILocation(line: 165, column: 32, scope: !16)
!28 = !DILocation(line: 166, column: 28, scope: !16)
!29 = !DILocation(line: 167, column: 29, scope: !16)
!30 = !DILocation(line: 168, column: 28, scope: !16)
!31 = !DILocation(line: 169, column: 27, scope: !16)
!32 = !DILocation(line: 170, column: 25, scope: !16)
!33 = !DILocation(line: 171, column: 29, scope: !16)
!34 = !DILocation(line: 173, column: 13, scope: !16)
!35 = !DILocation(line: 173, scope: !16)
!36 = !DILocation(line: 174, column: 13, scope: !16)
!37 = !DILocation(line: 176, column: 28, scope: !16)
!38 = !DILocation(line: 177, column: 28, scope: !16)
!39 = !DILocation(line: 178, column: 36, scope: !16)
!40 = !DILocation(line: 179, column: 35, scope: !16)
!41 = !DILocation(line: 180, column: 28, scope: !16)
!42 = !DILocation(line: 181, column: 32, scope: !16)
!43 = !DILocation(line: 182, column: 31, scope: !16)
!44 = !DILocation(line: 184, column: 13, scope: !16)
!45 = !DILocation(line: 186, column: 30, scope: !16)
!46 = !DILocation(line: 188, column: 13, scope: !16)
!47 = !DILocation(line: 190, column: 28, scope: !16)
!48 = !DILocation(line: 191, column: 31, scope: !16)
!49 = !DILocation(line: 195, column: 13, scope: !16)
!50 = !DILocation(line: 195, scope: !16)
!51 = !DILocation(line: 196, column: 13, scope: !16)
!52 = distinct !DISubprogram(name: "codegen_int_lit", linkageName: "codegen_int_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54}
!54 = !DILocalVariable(name: "val", scope: !52, file: !1, line: 211, type: !19)
!55 = !DILocation(line: 211, column: 5, scope: !52)
!56 = !DILocation(line: 211, scope: !52)
!57 = !DILocation(line: 212, column: 5, scope: !52)
!58 = distinct !DISubprogram(name: "codegen_float_lit", linkageName: "codegen_float_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !59)
!59 = !{!60, !61}
!60 = !DILocalVariable(name: "len", scope: !58, file: !1, line: 216, type: !19)
!61 = !DILocalVariable(name: "float_val", scope: !58, file: !1, line: 217, type: !19)
!62 = !DILocation(line: 216, column: 5, scope: !58)
!63 = !DILocation(line: 216, scope: !58)
!64 = !DILocation(line: 217, column: 5, scope: !58)
!65 = !DILocation(line: 217, scope: !58)
!66 = !DILocation(line: 218, column: 5, scope: !58)
!67 = distinct !DISubprogram(name: "codegen_bool_lit", linkageName: "codegen_bool_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 223, column: 9, scope: !67)
!69 = !DILocation(line: 225, column: 5, scope: !67)
!70 = distinct !DISubprogram(name: "codegen_ident", linkageName: "codegen_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74, !75, !76}
!72 = !DILocalVariable(name: "val", scope: !70, file: !1, line: 235, type: !19)
!73 = !DILocalVariable(name: "sym_type", scope: !70, file: !1, line: 242, type: !19)
!74 = !DILocalVariable(name: "ld", scope: !70, file: !1, line: 244, type: !19)
!75 = !DILocalVariable(name: "ld", scope: !70, file: !1, line: 249, type: !19)
!76 = !DILocalVariable(name: "fn_val", scope: !70, file: !1, line: 256, type: !19)
!77 = !DILocation(line: 235, column: 5, scope: !70)
!78 = !DILocation(line: 235, scope: !70)
!79 = !DILocation(line: 253, column: 9, scope: !70)
!80 = !DILocation(line: 256, column: 5, scope: !70)
!81 = !DILocation(line: 256, scope: !70)
!82 = !DILocation(line: 251, column: 13, scope: !70)
!83 = !DILocation(line: 242, column: 17, scope: !70)
!84 = !DILocation(line: 242, scope: !70)
!85 = !DILocation(line: 246, column: 21, scope: !70)
!86 = !DILocation(line: 249, column: 13, scope: !70)
!87 = !DILocation(line: 249, scope: !70)
!88 = !DILocation(line: 244, column: 21, scope: !70)
!89 = !DILocation(line: 244, scope: !70)
!90 = !DILocation(line: 257, column: 22, scope: !70)
!91 = !DILocation(line: 258, column: 5, scope: !70)
!92 = distinct !DISubprogram(name: "codegen_binary", linkageName: "codegen_binary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157}
!94 = !DILocalVariable(name: "b", scope: !92, file: !1, line: 469, type: !19)
!95 = !DILocalVariable(name: "lhs", scope: !92, file: !1, line: 474, type: !19)
!96 = !DILocalVariable(name: "lhs_i1", scope: !92, file: !1, line: 476, type: !19)
!97 = !DILocalVariable(name: "fn_val", scope: !92, file: !1, line: 477, type: !19)
!98 = !DILocalVariable(name: "rhs_bb", scope: !92, file: !1, line: 478, type: !19)
!99 = !DILocalVariable(name: "merge_bb", scope: !92, file: !1, line: 479, type: !19)
!100 = !DILocalVariable(name: "lhs_bb", scope: !92, file: !1, line: 481, type: !19)
!101 = !DILocalVariable(name: "rhs", scope: !92, file: !1, line: 483, type: !19)
!102 = !DILocalVariable(name: "rhs_i1", scope: !92, file: !1, line: 484, type: !19)
!103 = !DILocalVariable(name: "rhs_exit", scope: !92, file: !1, line: 485, type: !19)
!104 = !DILocalVariable(name: "phi", scope: !92, file: !1, line: 488, type: !19)
!105 = !DILocalVariable(name: "lhs", scope: !92, file: !1, line: 493, type: !19)
!106 = !DILocalVariable(name: "lhs_i1", scope: !92, file: !1, line: 495, type: !19)
!107 = !DILocalVariable(name: "fn_val", scope: !92, file: !1, line: 496, type: !19)
!108 = !DILocalVariable(name: "rhs_bb", scope: !92, file: !1, line: 497, type: !19)
!109 = !DILocalVariable(name: "merge_bb", scope: !92, file: !1, line: 498, type: !19)
!110 = !DILocalVariable(name: "lhs_bb", scope: !92, file: !1, line: 500, type: !19)
!111 = !DILocalVariable(name: "rhs", scope: !92, file: !1, line: 502, type: !19)
!112 = !DILocalVariable(name: "rhs_exit", scope: !92, file: !1, line: 503, type: !19)
!113 = !DILocalVariable(name: "phi", scope: !92, file: !1, line: 506, type: !19)
!114 = !DILocalVariable(name: "lhs", scope: !92, file: !1, line: 513, type: !19)
!115 = !DILocalVariable(name: "rhs", scope: !92, file: !1, line: 514, type: !19)
!116 = !DILocalVariable(name: "seq_fn", scope: !92, file: !1, line: 557, type: !19)
!117 = !DILocalVariable(name: "seq_args", scope: !92, file: !1, line: 558, type: !19)
!118 = !DILocalVariable(name: "seq_ptypes", scope: !92, file: !1, line: 562, type: !19)
!119 = !DILocalVariable(name: "seq_ty", scope: !92, file: !1, line: 565, type: !19)
!120 = !DILocalVariable(name: "seq_ty", scope: !92, file: !1, line: 568, type: !19)
!121 = !DILocalVariable(name: "seq_fn", scope: !92, file: !1, line: 572, type: !19)
!122 = !DILocalVariable(name: "seq_args", scope: !92, file: !1, line: 573, type: !19)
!123 = !DILocalVariable(name: "seq_ptypes", scope: !92, file: !1, line: 577, type: !19)
!124 = !DILocalVariable(name: "seq_ty", scope: !92, file: !1, line: 580, type: !19)
!125 = !DILocalVariable(name: "seq_ty", scope: !92, file: !1, line: 583, type: !19)
!126 = !DILocalVariable(name: "eq_l", scope: !92, file: !1, line: 590, type: !19)
!127 = !DILocalVariable(name: "eq_r", scope: !92, file: !1, line: 591, type: !19)
!128 = !DILocalVariable(name: "cmp", scope: !92, file: !1, line: 592, type: !19)
!129 = !DILocalVariable(name: "sne_fn", scope: !92, file: !1, line: 598, type: !19)
!130 = !DILocalVariable(name: "sne_args", scope: !92, file: !1, line: 599, type: !19)
!131 = !DILocalVariable(name: "sne_ptypes", scope: !92, file: !1, line: 603, type: !19)
!132 = !DILocalVariable(name: "sne_ty", scope: !92, file: !1, line: 606, type: !19)
!133 = !DILocalVariable(name: "eq_result", scope: !92, file: !1, line: 607, type: !19)
!134 = !DILocalVariable(name: "zero", scope: !92, file: !1, line: 608, type: !19)
!135 = !DILocalVariable(name: "neq", scope: !92, file: !1, line: 609, type: !19)
!136 = !DILocalVariable(name: "sne_ty", scope: !92, file: !1, line: 612, type: !19)
!137 = !DILocalVariable(name: "eq_result", scope: !92, file: !1, line: 613, type: !19)
!138 = !DILocalVariable(name: "zero", scope: !92, file: !1, line: 614, type: !19)
!139 = !DILocalVariable(name: "neq", scope: !92, file: !1, line: 615, type: !19)
!140 = !DILocalVariable(name: "sne_fn", scope: !92, file: !1, line: 619, type: !19)
!141 = !DILocalVariable(name: "sne_args", scope: !92, file: !1, line: 620, type: !19)
!142 = !DILocalVariable(name: "sne_ptypes", scope: !92, file: !1, line: 624, type: !19)
!143 = !DILocalVariable(name: "sne_ty", scope: !92, file: !1, line: 627, type: !19)
!144 = !DILocalVariable(name: "eq_result", scope: !92, file: !1, line: 628, type: !19)
!145 = !DILocalVariable(name: "zero", scope: !92, file: !1, line: 629, type: !19)
!146 = !DILocalVariable(name: "neq", scope: !92, file: !1, line: 630, type: !19)
!147 = !DILocalVariable(name: "sne_ty", scope: !92, file: !1, line: 633, type: !19)
!148 = !DILocalVariable(name: "eq_result", scope: !92, file: !1, line: 634, type: !19)
!149 = !DILocalVariable(name: "zero", scope: !92, file: !1, line: 635, type: !19)
!150 = !DILocalVariable(name: "neq", scope: !92, file: !1, line: 636, type: !19)
!151 = !DILocalVariable(name: "ne_l", scope: !92, file: !1, line: 642, type: !19)
!152 = !DILocalVariable(name: "ne_r", scope: !92, file: !1, line: 643, type: !19)
!153 = !DILocalVariable(name: "cmp", scope: !92, file: !1, line: 644, type: !19)
!154 = !DILocalVariable(name: "cmp", scope: !92, file: !1, line: 651, type: !19)
!155 = !DILocalVariable(name: "cmp", scope: !92, file: !1, line: 658, type: !19)
!156 = !DILocalVariable(name: "cmp", scope: !92, file: !1, line: 665, type: !19)
!157 = !DILocalVariable(name: "cmp", scope: !92, file: !1, line: 672, type: !19)
!158 = !DILocation(line: 465, column: 5, scope: !159)
!159 = distinct !DISubprogram(name: "float_cmp", linkageName: "float_cmp", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163, !164}
!161 = !DILocalVariable(name: "b", scope: !159, file: !1, line: 461, type: !19)
!162 = !DILocalVariable(name: "fl", scope: !159, file: !1, line: 462, type: !19)
!163 = !DILocalVariable(name: "fr", scope: !159, file: !1, line: 463, type: !19)
!164 = !DILocalVariable(name: "cmp", scope: !159, file: !1, line: 464, type: !19)
!165 = !DILocation(line: 469, column: 5, scope: !92)
!166 = !DILocation(line: 469, scope: !92)
!167 = !DILocation(line: 508, column: 13, scope: !92)
!168 = !DILocation(line: 513, column: 5, scope: !92)
!169 = !DILocation(line: 513, scope: !92)
!170 = !DILocation(line: 514, column: 5, scope: !92)
!171 = !DILocation(line: 514, scope: !92)
!172 = !DILocation(line: 474, column: 13, scope: !92)
!173 = !DILocation(line: 474, scope: !92)
!174 = !DILocation(line: 490, column: 13, scope: !92)
!175 = !DILocation(line: 475, column: 27, scope: !92)
!176 = !DILocation(line: 476, column: 13, scope: !92)
!177 = !DILocation(line: 476, scope: !92)
!178 = !DILocation(line: 477, column: 13, scope: !92)
!179 = !DILocation(line: 477, scope: !92)
!180 = !DILocation(line: 478, column: 13, scope: !92)
!181 = !DILocation(line: 478, scope: !92)
!182 = !DILocation(line: 479, column: 13, scope: !92)
!183 = !DILocation(line: 479, scope: !92)
!184 = !DILocation(line: 481, column: 13, scope: !92)
!185 = !DILocation(line: 481, scope: !92)
!186 = !DILocation(line: 483, column: 13, scope: !92)
!187 = !DILocation(line: 483, scope: !92)
!188 = !DILocation(line: 484, column: 13, scope: !92)
!189 = !DILocation(line: 484, scope: !92)
!190 = !DILocation(line: 485, column: 13, scope: !92)
!191 = !DILocation(line: 485, scope: !92)
!192 = !DILocation(line: 488, column: 13, scope: !92)
!193 = !DILocation(line: 488, scope: !92)
!194 = !DILocation(line: 493, column: 13, scope: !92)
!195 = !DILocation(line: 493, scope: !92)
!196 = !DILocation(line: 494, column: 27, scope: !92)
!197 = !DILocation(line: 495, column: 13, scope: !92)
!198 = !DILocation(line: 495, scope: !92)
!199 = !DILocation(line: 496, column: 13, scope: !92)
!200 = !DILocation(line: 496, scope: !92)
!201 = !DILocation(line: 497, column: 13, scope: !92)
!202 = !DILocation(line: 497, scope: !92)
!203 = !DILocation(line: 498, column: 13, scope: !92)
!204 = !DILocation(line: 498, scope: !92)
!205 = !DILocation(line: 500, column: 13, scope: !92)
!206 = !DILocation(line: 500, scope: !92)
!207 = !DILocation(line: 502, column: 13, scope: !92)
!208 = !DILocation(line: 502, scope: !92)
!209 = !DILocation(line: 503, column: 13, scope: !92)
!210 = !DILocation(line: 503, scope: !92)
!211 = !DILocation(line: 506, column: 13, scope: !92)
!212 = !DILocation(line: 506, scope: !92)
!213 = !DILocation(line: 517, column: 19, scope: !92)
!214 = !DILocation(line: 518, column: 19, scope: !92)
!215 = !DILocation(line: 677, column: 13, scope: !92)
!216 = !DILocation(line: 680, column: 5, scope: !92)
!217 = !DILocation(line: 528, column: 13, scope: !92)
!218 = !DILocation(line: 523, column: 17, scope: !92)
!219 = !DILocation(line: 526, column: 17, scope: !92)
!220 = !DILocation(line: 534, column: 13, scope: !92)
!221 = !DILocation(line: 532, column: 17, scope: !92)
!222 = !DILocation(line: 540, column: 13, scope: !92)
!223 = !DILocation(line: 538, column: 17, scope: !92)
!224 = !DILocation(line: 546, column: 13, scope: !92)
!225 = !DILocation(line: 544, column: 17, scope: !92)
!226 = !DILocation(line: 548, column: 32, scope: !92)
!227 = !DILocation(line: 549, column: 28, scope: !92)
!228 = !DILocation(line: 550, column: 29, scope: !92)
!229 = !DILocation(line: 551, column: 30, scope: !92)
!230 = !DILocation(line: 552, column: 28, scope: !92)
!231 = !DILocation(line: 553, column: 28, scope: !92)
!232 = !DILocation(line: 593, column: 13, scope: !92)
!233 = !DILocation(line: 557, column: 17, scope: !92)
!234 = !DILocation(line: 557, scope: !92)
!235 = !DILocation(line: 558, column: 17, scope: !92)
!236 = !DILocation(line: 558, scope: !92)
!237 = !DILocation(line: 569, column: 17, scope: !92)
!238 = !DILocation(line: 562, column: 21, scope: !92)
!239 = !DILocation(line: 562, scope: !92)
!240 = !DILocation(line: 565, column: 21, scope: !92)
!241 = !DILocation(line: 565, scope: !92)
!242 = !DILocation(line: 566, column: 21, scope: !92)
!243 = !DILocation(line: 568, column: 17, scope: !92)
!244 = !DILocation(line: 568, scope: !92)
!245 = !DILocation(line: 572, column: 17, scope: !92)
!246 = !DILocation(line: 572, scope: !92)
!247 = !DILocation(line: 573, column: 17, scope: !92)
!248 = !DILocation(line: 573, scope: !92)
!249 = !DILocation(line: 584, column: 17, scope: !92)
!250 = !DILocation(line: 577, column: 21, scope: !92)
!251 = !DILocation(line: 577, scope: !92)
!252 = !DILocation(line: 580, column: 21, scope: !92)
!253 = !DILocation(line: 580, scope: !92)
!254 = !DILocation(line: 581, column: 21, scope: !92)
!255 = !DILocation(line: 583, column: 17, scope: !92)
!256 = !DILocation(line: 583, scope: !92)
!257 = !DILocation(line: 587, column: 17, scope: !92)
!258 = !DILocation(line: 590, column: 13, scope: !92)
!259 = !DILocation(line: 590, scope: !92)
!260 = !DILocation(line: 591, column: 13, scope: !92)
!261 = !DILocation(line: 591, scope: !92)
!262 = !DILocation(line: 592, column: 13, scope: !92)
!263 = !DILocation(line: 592, scope: !92)
!264 = !DILocation(line: 645, column: 13, scope: !92)
!265 = !DILocation(line: 598, column: 17, scope: !92)
!266 = !DILocation(line: 598, scope: !92)
!267 = !DILocation(line: 599, column: 17, scope: !92)
!268 = !DILocation(line: 599, scope: !92)
!269 = !DILocation(line: 616, column: 17, scope: !92)
!270 = !DILocation(line: 603, column: 21, scope: !92)
!271 = !DILocation(line: 603, scope: !92)
!272 = !DILocation(line: 606, column: 21, scope: !92)
!273 = !DILocation(line: 606, scope: !92)
!274 = !DILocation(line: 607, column: 21, scope: !92)
!275 = !DILocation(line: 607, scope: !92)
!276 = !DILocation(line: 608, column: 21, scope: !92)
!277 = !DILocation(line: 608, scope: !92)
!278 = !DILocation(line: 609, column: 21, scope: !92)
!279 = !DILocation(line: 609, scope: !92)
!280 = !DILocation(line: 610, column: 21, scope: !92)
!281 = !DILocation(line: 612, column: 17, scope: !92)
!282 = !DILocation(line: 612, scope: !92)
!283 = !DILocation(line: 613, column: 17, scope: !92)
!284 = !DILocation(line: 613, scope: !92)
!285 = !DILocation(line: 614, column: 17, scope: !92)
!286 = !DILocation(line: 614, scope: !92)
!287 = !DILocation(line: 615, column: 17, scope: !92)
!288 = !DILocation(line: 615, scope: !92)
!289 = !DILocation(line: 619, column: 17, scope: !92)
!290 = !DILocation(line: 619, scope: !92)
!291 = !DILocation(line: 620, column: 17, scope: !92)
!292 = !DILocation(line: 620, scope: !92)
!293 = !DILocation(line: 637, column: 17, scope: !92)
!294 = !DILocation(line: 624, column: 21, scope: !92)
!295 = !DILocation(line: 624, scope: !92)
!296 = !DILocation(line: 627, column: 21, scope: !92)
!297 = !DILocation(line: 627, scope: !92)
!298 = !DILocation(line: 628, column: 21, scope: !92)
!299 = !DILocation(line: 628, scope: !92)
!300 = !DILocation(line: 629, column: 21, scope: !92)
!301 = !DILocation(line: 629, scope: !92)
!302 = !DILocation(line: 630, column: 21, scope: !92)
!303 = !DILocation(line: 630, scope: !92)
!304 = !DILocation(line: 631, column: 21, scope: !92)
!305 = !DILocation(line: 633, column: 17, scope: !92)
!306 = !DILocation(line: 633, scope: !92)
!307 = !DILocation(line: 634, column: 17, scope: !92)
!308 = !DILocation(line: 634, scope: !92)
!309 = !DILocation(line: 635, column: 17, scope: !92)
!310 = !DILocation(line: 635, scope: !92)
!311 = !DILocation(line: 636, column: 17, scope: !92)
!312 = !DILocation(line: 636, scope: !92)
!313 = !DILocation(line: 640, column: 17, scope: !92)
!314 = !DILocation(line: 642, column: 13, scope: !92)
!315 = !DILocation(line: 642, scope: !92)
!316 = !DILocation(line: 643, column: 13, scope: !92)
!317 = !DILocation(line: 643, scope: !92)
!318 = !DILocation(line: 644, column: 13, scope: !92)
!319 = !DILocation(line: 644, scope: !92)
!320 = !DILocation(line: 652, column: 13, scope: !92)
!321 = !DILocation(line: 649, column: 17, scope: !92)
!322 = !DILocation(line: 651, column: 13, scope: !92)
!323 = !DILocation(line: 651, scope: !92)
!324 = !DILocation(line: 659, column: 13, scope: !92)
!325 = !DILocation(line: 656, column: 17, scope: !92)
!326 = !DILocation(line: 658, column: 13, scope: !92)
!327 = !DILocation(line: 658, scope: !92)
!328 = !DILocation(line: 666, column: 13, scope: !92)
!329 = !DILocation(line: 663, column: 17, scope: !92)
!330 = !DILocation(line: 665, column: 13, scope: !92)
!331 = !DILocation(line: 665, scope: !92)
!332 = !DILocation(line: 673, column: 13, scope: !92)
!333 = !DILocation(line: 670, column: 17, scope: !92)
!334 = !DILocation(line: 672, column: 13, scope: !92)
!335 = !DILocation(line: 672, scope: !92)
!336 = distinct !DISubprogram(name: "codegen_unary", linkageName: "codegen_unary", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !337)
!337 = !{!338, !339, !340, !341, !342, !343, !344, !345, !346, !347, !348, !349}
!338 = !DILocalVariable(name: "e_x", scope: !336, file: !1, line: 689, type: !19)
!339 = !DILocalVariable(name: "operand", scope: !336, file: !1, line: 690, type: !19)
!340 = !DILocalVariable(name: "b", scope: !336, file: !1, line: 691, type: !19)
!341 = !DILocalVariable(name: "fv", scope: !336, file: !1, line: 697, type: !19)
!342 = !DILocalVariable(name: "neg", scope: !336, file: !1, line: 698, type: !19)
!343 = !DILocalVariable(name: "zero", scope: !336, file: !1, line: 705, type: !19)
!344 = !DILocalVariable(name: "cmp", scope: !336, file: !1, line: 706, type: !19)
!345 = !DILocalVariable(name: "id_name", scope: !336, file: !1, line: 716, type: !19)
!346 = !DILocalVariable(name: "alloca_ptr", scope: !336, file: !1, line: 717, type: !19)
!347 = !DILocalVariable(name: "sym_type", scope: !336, file: !1, line: 720, type: !19)
!348 = !DILocalVariable(name: "ld", scope: !336, file: !1, line: 722, type: !19)
!349 = !DILocalVariable(name: "ptr_val", scope: !336, file: !1, line: 736, type: !19)
!350 = !DILocation(line: 689, column: 5, scope: !336)
!351 = !DILocation(line: 689, scope: !336)
!352 = !DILocation(line: 690, column: 5, scope: !336)
!353 = !DILocation(line: 690, scope: !336)
!354 = !DILocation(line: 691, column: 5, scope: !336)
!355 = !DILocation(line: 691, scope: !336)
!356 = !DILocation(line: 744, column: 13, scope: !336)
!357 = !DILocation(line: 747, column: 5, scope: !336)
!358 = !DILocation(line: 694, column: 30, scope: !336)
!359 = !DILocation(line: 701, column: 13, scope: !336)
!360 = !DILocation(line: 697, column: 17, scope: !336)
!361 = !DILocation(line: 697, scope: !336)
!362 = !DILocation(line: 698, column: 17, scope: !336)
!363 = !DILocation(line: 698, scope: !336)
!364 = !DILocation(line: 699, column: 17, scope: !336)
!365 = !DILocation(line: 705, column: 13, scope: !336)
!366 = !DILocation(line: 705, scope: !336)
!367 = !DILocation(line: 706, column: 13, scope: !336)
!368 = !DILocation(line: 706, scope: !336)
!369 = !DILocation(line: 707, column: 13, scope: !336)
!370 = !DILocation(line: 732, column: 13, scope: !336)
!371 = !DILocation(line: 727, column: 25, scope: !336)
!372 = !DILocation(line: 716, column: 21, scope: !336)
!373 = !DILocation(line: 716, scope: !336)
!374 = !DILocation(line: 717, column: 21, scope: !336)
!375 = !DILocation(line: 717, scope: !336)
!376 = !DILocation(line: 720, column: 29, scope: !336)
!377 = !DILocation(line: 720, scope: !336)
!378 = !DILocation(line: 724, column: 33, scope: !336)
!379 = !DILocation(line: 722, column: 33, scope: !336)
!380 = !DILocation(line: 722, scope: !336)
!381 = !DILocation(line: 736, column: 13, scope: !336)
!382 = !DILocation(line: 736, scope: !336)
!383 = !DILocation(line: 740, column: 13, scope: !336)
!384 = !DILocation(line: 738, column: 25, scope: !336)
!385 = distinct !DISubprogram(name: "codegen_cast", linkageName: "codegen_cast", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !386)
!386 = !{!387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398, !399, !400, !401}
!387 = !DILocalVariable(name: "inner", scope: !385, file: !1, line: 760, type: !19)
!388 = !DILocalVariable(name: "src_val", scope: !385, file: !1, line: 761, type: !19)
!389 = !DILocalVariable(name: "target_ty", scope: !385, file: !1, line: 762, type: !19)
!390 = !DILocalVariable(name: "dest_llvm_ty", scope: !385, file: !1, line: 763, type: !19)
!391 = !DILocalVariable(name: "b", scope: !385, file: !1, line: 764, type: !19)
!392 = !DILocalVariable(name: "src_is_float", scope: !385, file: !1, line: 767, type: !19)
!393 = !DILocalVariable(name: "src_llvm_ty", scope: !385, file: !1, line: 768, type: !19)
!394 = !DILocalVariable(name: "dest_is_ptr", scope: !385, file: !1, line: 769, type: !19)
!395 = !DILocalVariable(name: "src_is_ptr", scope: !385, file: !1, line: 770, type: !19)
!396 = !DILocalVariable(name: "dest_is_float", scope: !385, file: !1, line: 773, type: !19)
!397 = !DILocalVariable(name: "fval", scope: !385, file: !1, line: 786, type: !19)
!398 = !DILocalVariable(name: "ival", scope: !385, file: !1, line: 795, type: !19)
!399 = !DILocalVariable(name: "fval", scope: !385, file: !1, line: 799, type: !19)
!400 = !DILocalVariable(name: "src_width", scope: !385, file: !1, line: 824, type: !19)
!401 = !DILocalVariable(name: "dest_width", scope: !385, file: !1, line: 825, type: !19)
!402 = !DILocation(line: 760, column: 5, scope: !385)
!403 = !DILocation(line: 760, scope: !385)
!404 = !DILocation(line: 761, column: 5, scope: !385)
!405 = !DILocation(line: 761, scope: !385)
!406 = !DILocation(line: 762, column: 5, scope: !385)
!407 = !DILocation(line: 762, scope: !385)
!408 = !DILocation(line: 763, column: 5, scope: !385)
!409 = !DILocation(line: 763, scope: !385)
!410 = !DILocation(line: 764, column: 5, scope: !385)
!411 = !DILocation(line: 764, scope: !385)
!412 = !DILocation(line: 767, column: 5, scope: !385)
!413 = !DILocation(line: 767, scope: !385)
!414 = !DILocation(line: 768, column: 5, scope: !385)
!415 = !DILocation(line: 768, scope: !385)
!416 = !DILocation(line: 769, column: 5, scope: !385)
!417 = !DILocation(line: 769, scope: !385)
!418 = !DILocation(line: 770, column: 5, scope: !385)
!419 = !DILocation(line: 770, scope: !385)
!420 = !DILocation(line: 773, column: 5, scope: !385)
!421 = !DILocation(line: 773, scope: !385)
!422 = !DILocation(line: 777, column: 31, scope: !385)
!423 = !DILocation(line: 786, column: 9, scope: !385)
!424 = !DILocation(line: 786, scope: !385)
!425 = !DILocation(line: 790, column: 9, scope: !385)
!426 = !DILocation(line: 788, column: 18, scope: !385)
!427 = !DILocation(line: 795, column: 9, scope: !385)
!428 = !DILocation(line: 795, scope: !385)
!429 = !DILocation(line: 800, column: 9, scope: !385)
!430 = !DILocation(line: 797, column: 18, scope: !385)
!431 = !DILocation(line: 799, column: 9, scope: !385)
!432 = !DILocation(line: 799, scope: !385)
!433 = !DILocation(line: 805, column: 9, scope: !385)
!434 = !DILocation(line: 810, column: 9, scope: !385)
!435 = !DILocation(line: 815, column: 9, scope: !385)
!436 = !DILocation(line: 820, column: 9, scope: !385)
!437 = !DILocation(line: 824, column: 5, scope: !385)
!438 = !DILocation(line: 824, scope: !385)
!439 = !DILocation(line: 825, column: 5, scope: !385)
!440 = !DILocation(line: 825, scope: !385)
!441 = !DILocation(line: 827, column: 9, scope: !385)
!442 = !DILocation(line: 830, column: 9, scope: !385)
!443 = !DILocation(line: 833, column: 5, scope: !385)
!444 = distinct !DISubprogram(name: "expr_is_string", linkageName: "expr_is_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !445)
!445 = !{!446, !447, !448, !449, !450, !451, !452}
!446 = !DILocalVariable(name: "t", scope: !444, file: !1, line: 271, type: !19)
!447 = !DILocalVariable(name: "callee_name", scope: !444, file: !1, line: 276, type: !19)
!448 = !DILocalVariable(name: "ret_type", scope: !444, file: !1, line: 290, type: !19)
!449 = !DILocalVariable(name: "ft", scope: !444, file: !1, line: 296, type: !19)
!450 = !DILocalVariable(name: "fname", scope: !444, file: !1, line: 300, type: !19)
!451 = !DILocalVariable(name: "left", scope: !444, file: !1, line: 309, type: !19)
!452 = !DILocalVariable(name: "right", scope: !444, file: !1, line: 311, type: !19)
!453 = !DILocation(line: 316, column: 16, scope: !444)
!454 = !DILocation(line: 318, column: 5, scope: !444)
!455 = !DILocation(line: 268, column: 32, scope: !444)
!456 = !DILocation(line: 269, column: 32, scope: !444)
!457 = !DILocation(line: 271, column: 13, scope: !444)
!458 = !DILocation(line: 271, scope: !444)
!459 = !DILocation(line: 273, column: 13, scope: !444)
!460 = !DILocation(line: 272, column: 45, scope: !444)
!461 = !DILocation(line: 276, column: 13, scope: !444)
!462 = !DILocation(line: 276, scope: !444)
!463 = !DILocation(line: 292, column: 13, scope: !444)
!464 = !DILocation(line: 277, column: 65, scope: !444)
!465 = !DILocation(line: 278, column: 69, scope: !444)
!466 = !DILocation(line: 279, column: 56, scope: !444)
!467 = !DILocation(line: 280, column: 52, scope: !444)
!468 = !DILocation(line: 281, column: 54, scope: !444)
!469 = !DILocation(line: 282, column: 53, scope: !444)
!470 = !DILocation(line: 283, column: 57, scope: !444)
!471 = !DILocation(line: 284, column: 57, scope: !444)
!472 = !DILocation(line: 285, column: 56, scope: !444)
!473 = !DILocation(line: 286, column: 55, scope: !444)
!474 = !DILocation(line: 287, column: 58, scope: !444)
!475 = !DILocation(line: 288, column: 58, scope: !444)
!476 = !DILocation(line: 290, column: 13, scope: !444)
!477 = !DILocation(line: 290, scope: !444)
!478 = !DILocation(line: 291, column: 52, scope: !444)
!479 = !DILocation(line: 296, column: 13, scope: !444)
!480 = !DILocation(line: 296, scope: !444)
!481 = !DILocation(line: 304, column: 13, scope: !444)
!482 = !DILocation(line: 297, column: 46, scope: !444)
!483 = !DILocation(line: 298, column: 44, scope: !444)
!484 = !DILocation(line: 300, column: 13, scope: !444)
!485 = !DILocation(line: 300, scope: !444)
!486 = !DILocation(line: 301, column: 49, scope: !444)
!487 = !DILocation(line: 302, column: 47, scope: !444)
!488 = !DILocation(line: 303, column: 48, scope: !444)
!489 = !DILocation(line: 314, column: 13, scope: !444)
!490 = !DILocation(line: 309, column: 17, scope: !444)
!491 = !DILocation(line: 309, scope: !444)
!492 = !DILocation(line: 312, column: 50, scope: !444)
!493 = !DILocation(line: 310, column: 49, scope: !444)
!494 = !DILocation(line: 311, column: 17, scope: !444)
!495 = !DILocation(line: 311, scope: !444)
!496 = distinct !DISubprogram(name: "detect_callee_name", linkageName: "detect_callee_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!497 = !DILocation(line: 326, column: 16, scope: !496)
!498 = !DILocation(line: 328, column: 5, scope: !496)
!499 = !DILocation(line: 324, column: 29, scope: !496)
!500 = !DILocation(line: 325, column: 29, scope: !496)
!501 = distinct !DISubprogram(name: "infer_field_expr_type", linkageName: "infer_field_expr_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !502)
!502 = !{!503, !504, !505, !506}
!503 = !DILocalVariable(name: "fx", scope: !501, file: !1, line: 339, type: !19)
!504 = !DILocalVariable(name: "ff", scope: !501, file: !1, line: 340, type: !19)
!505 = !DILocalVariable(name: "recv_type", scope: !501, file: !1, line: 341, type: !19)
!506 = !DILocalVariable(name: "cn", scope: !501, file: !1, line: 347, type: !19)
!507 = !DILocation(line: 354, column: 13, scope: !501)
!508 = !DILocation(line: 358, column: 5, scope: !501)
!509 = !DILocation(line: 336, column: 13, scope: !501)
!510 = !DILocation(line: 339, column: 13, scope: !501)
!511 = !DILocation(line: 339, scope: !501)
!512 = !DILocation(line: 340, column: 13, scope: !501)
!513 = !DILocation(line: 340, scope: !501)
!514 = !DILocation(line: 341, column: 13, scope: !501)
!515 = !DILocation(line: 341, scope: !501)
!516 = !DILocation(line: 343, column: 17, scope: !501)
!517 = !DILocation(line: 347, column: 13, scope: !501)
!518 = !DILocation(line: 347, scope: !501)
!519 = !DILocation(line: 349, column: 17, scope: !501)
!520 = distinct !DISubprogram(name: "infer_index_elem_type", linkageName: "infer_index_elem_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !521)
!521 = !{!522, !523, !524, !525, !526}
!522 = !DILocalVariable(name: "inner", scope: !520, file: !1, line: 370, type: !19)
!523 = !DILocalVariable(name: "fx", scope: !520, file: !1, line: 376, type: !19)
!524 = !DILocalVariable(name: "ff", scope: !520, file: !1, line: 377, type: !19)
!525 = !DILocalVariable(name: "recv_type", scope: !520, file: !1, line: 378, type: !19)
!526 = !DILocalVariable(name: "cn", scope: !520, file: !1, line: 384, type: !19)
!527 = !DILocation(line: 370, column: 5, scope: !520)
!528 = !DILocation(line: 370, scope: !520)
!529 = !DILocation(line: 386, column: 17, scope: !520)
!530 = !DILocation(line: 391, column: 5, scope: !520)
!531 = !DILocation(line: 373, column: 13, scope: !520)
!532 = !DILocation(line: 376, column: 13, scope: !520)
!533 = !DILocation(line: 376, scope: !520)
!534 = !DILocation(line: 377, column: 13, scope: !520)
!535 = !DILocation(line: 377, scope: !520)
!536 = !DILocation(line: 378, column: 13, scope: !520)
!537 = !DILocation(line: 378, scope: !520)
!538 = !DILocation(line: 380, column: 17, scope: !520)
!539 = !DILocation(line: 384, column: 13, scope: !520)
!540 = !DILocation(line: 384, scope: !520)
!541 = distinct !DISubprogram(name: "expr_is_float", linkageName: "expr_is_float", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !542)
!542 = !{!543, !544, !545, !546, !547, !548, !549, !550, !551}
!543 = !DILocalVariable(name: "t", scope: !541, file: !1, line: 399, type: !19)
!544 = !DILocalVariable(name: "callee_name", scope: !541, file: !1, line: 405, type: !19)
!545 = !DILocalVariable(name: "ret_type", scope: !541, file: !1, line: 406, type: !19)
!546 = !DILocalVariable(name: "ft", scope: !541, file: !1, line: 412, type: !19)
!547 = !DILocalVariable(name: "inner", scope: !541, file: !1, line: 418, type: !19)
!548 = !DILocalVariable(name: "left", scope: !541, file: !1, line: 422, type: !19)
!549 = !DILocalVariable(name: "right", scope: !541, file: !1, line: 424, type: !19)
!550 = !DILocalVariable(name: "target", scope: !541, file: !1, line: 429, type: !19)
!551 = !DILocalVariable(name: "tname", scope: !541, file: !1, line: 432, type: !19)
!552 = !DILocation(line: 440, column: 16, scope: !541)
!553 = !DILocation(line: 442, column: 5, scope: !541)
!554 = !DILocation(line: 397, column: 31, scope: !541)
!555 = !DILocation(line: 399, column: 13, scope: !541)
!556 = !DILocation(line: 399, scope: !541)
!557 = !DILocation(line: 402, column: 13, scope: !541)
!558 = !DILocation(line: 400, column: 42, scope: !541)
!559 = !DILocation(line: 401, column: 42, scope: !541)
!560 = !DILocation(line: 405, column: 13, scope: !541)
!561 = !DILocation(line: 405, scope: !541)
!562 = !DILocation(line: 406, column: 13, scope: !541)
!563 = !DILocation(line: 406, scope: !541)
!564 = !DILocation(line: 409, column: 13, scope: !541)
!565 = !DILocation(line: 407, column: 49, scope: !541)
!566 = !DILocation(line: 408, column: 49, scope: !541)
!567 = !DILocation(line: 412, column: 13, scope: !541)
!568 = !DILocation(line: 412, scope: !541)
!569 = !DILocation(line: 415, column: 13, scope: !541)
!570 = !DILocation(line: 413, column: 43, scope: !541)
!571 = !DILocation(line: 414, column: 43, scope: !541)
!572 = !DILocation(line: 418, column: 13, scope: !541)
!573 = !DILocation(line: 418, scope: !541)
!574 = !DILocation(line: 419, column: 13, scope: !541)
!575 = !DILocation(line: 422, column: 13, scope: !541)
!576 = !DILocation(line: 422, scope: !541)
!577 = !DILocation(line: 426, column: 13, scope: !541)
!578 = !DILocation(line: 423, column: 44, scope: !541)
!579 = !DILocation(line: 424, column: 13, scope: !541)
!580 = !DILocation(line: 424, scope: !541)
!581 = !DILocation(line: 425, column: 45, scope: !541)
!582 = !DILocation(line: 429, column: 13, scope: !541)
!583 = !DILocation(line: 429, scope: !541)
!584 = !DILocation(line: 438, column: 13, scope: !541)
!585 = !DILocation(line: 434, column: 54, scope: !541)
!586 = !DILocation(line: 432, column: 21, scope: !541)
!587 = !DILocation(line: 432, scope: !541)
!588 = !DILocation(line: 433, column: 54, scope: !541)
!589 = distinct !DISubprogram(name: "float_binop", linkageName: "float_binop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !590)
!590 = !{!591, !592, !593, !594}
!591 = !DILocalVariable(name: "b", scope: !589, file: !1, line: 448, type: !19)
!592 = !DILocalVariable(name: "fl", scope: !589, file: !1, line: 449, type: !19)
!593 = !DILocalVariable(name: "fr", scope: !589, file: !1, line: 450, type: !19)
!594 = !DILocalVariable(name: "result", scope: !589, file: !1, line: 451, type: !19)
!595 = !DILocation(line: 448, column: 5, scope: !589)
!596 = !DILocation(line: 448, scope: !589)
!597 = !DILocation(line: 449, column: 5, scope: !589)
!598 = !DILocation(line: 449, scope: !589)
!599 = !DILocation(line: 450, column: 5, scope: !589)
!600 = !DILocation(line: 450, scope: !589)
!601 = !DILocation(line: 451, column: 5, scope: !589)
!602 = !DILocation(line: 451, scope: !589)
!603 = !DILocation(line: 452, column: 25, scope: !589)
!604 = !DILocation(line: 453, column: 25, scope: !589)
!605 = !DILocation(line: 454, column: 25, scope: !589)
!606 = !DILocation(line: 455, column: 25, scope: !589)
!607 = !DILocation(line: 456, column: 5, scope: !589)
!608 = !DILocation(line: 461, column: 5, scope: !159)
!609 = !DILocation(line: 461, scope: !159)
!610 = !DILocation(line: 462, column: 5, scope: !159)
!611 = !DILocation(line: 462, scope: !159)
!612 = !DILocation(line: 463, column: 5, scope: !159)
!613 = !DILocation(line: 463, scope: !159)
!614 = !DILocation(line: 464, column: 5, scope: !159)
!615 = !DILocation(line: 464, scope: !159)
!616 = distinct !DISubprogram(name: "llvm_int_type_width", linkageName: "llvm_int_type_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!617 = !DILocation(line: 837, column: 27, scope: !616)
!618 = !DILocation(line: 838, column: 27, scope: !616)
!619 = !DILocation(line: 839, column: 27, scope: !616)
!620 = !DILocation(line: 840, column: 26, scope: !616)
!621 = !DILocation(line: 841, column: 26, scope: !616)
!622 = !DILocation(line: 842, column: 5, scope: !616)
