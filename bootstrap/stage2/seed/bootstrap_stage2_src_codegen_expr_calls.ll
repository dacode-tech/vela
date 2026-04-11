; ModuleID = 'bootstrap/stage2/src/codegen/expr_calls.vl'
source_filename = "bootstrap/stage2/src/codegen/expr_calls.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Expr = type { i8, i64 }

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.1 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.2 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.5 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.6 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.7 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.10 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.16 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.ptr\00" }>
@.vstr.20 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"enum.i64\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"tag\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"shl\00" }>
@.vstr.23 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"enum\00" }>
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.27 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.28 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.29 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"unresolved function in call expression\00" }>
@.vstr.30 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.37 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.42 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.43 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.48 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.50 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.51 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.52 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.53 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.54 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.55 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.ptr\00" }>
@.vstr.56 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i32\00" }>
@.vstr.57 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"a.i16\00" }>
@.vstr.58 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i8\00" }>
@.vstr.59 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"a.i1\00" }>
@.vstr.60 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.61 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.62 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.63 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.64 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.65 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"r.i64\00" }>
@.vstr.66 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"$p\00" }>
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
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
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.82 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.83 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.84 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.85 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.86 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.87 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.88 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.89 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"call\00" }>
@.vstr.90 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"push\00" }>
@.vstr.91 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.92 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"pop\00" }>
@.vstr.93 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.94 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"append\00" }>
@.vstr.95 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.96 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"last\00" }>
@.vstr.97 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.98 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"first\00" }>
@.vstr.99 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.100 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"clear\00" }>
@.vstr.101 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.102 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"reverse\00" }>
@.vstr.103 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.104 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"set\00" }>
@.vstr.105 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.106 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.107 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"get\00" }>
@.vstr.108 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.109 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"keys\00" }>
@.vstr.110 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.111 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"values\00" }>
@.vstr.112 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.113 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"remove\00" }>
@.vstr.114 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"Map\00" }>
@.vstr.115 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"byte_at\00" }>
@.vstr.116 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.117 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"starts_with\00" }>
@.vstr.118 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.119 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"ends_with\00" }>
@.vstr.120 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.121 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"contains\00" }>
@.vstr.122 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.123 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"trim\00" }>
@.vstr.124 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.125 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_upper\00" }>
@.vstr.126 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.127 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"to_lower\00" }>
@.vstr.128 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.129 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"replace\00" }>
@.vstr.130 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.131 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"index_of\00" }>
@.vstr.132 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.133 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"len\00" }>
@.vstr.134 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.135 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"slice\00" }>
@.vstr.136 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.137 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"is_empty\00" }>
@.vstr.138 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"List\00" }>
@.vstr.139 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.140 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"string\00" }>
@.vstr.141 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>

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

define i64 @codegen_call(ptr %0, ptr %1) !dbg !2 {
entry:
  %ctx = alloca ptr, align 8
  store ptr %0, ptr %ctx, align 8
  %e = alloca ptr, align 8
  store ptr %1, ptr %e, align 8
  %ctx1 = load i64, ptr %ctx, align 8
  %xm.ptr = inttoptr i64 %ctx1 to ptr
  %fget = call i64 @CodegenCtx.__field_get_test_mode(ptr %xm.ptr)
  %cond = trunc i64 %fget to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !96
  %e3 = load i64, ptr %e, align 8, !dbg !96
  %call = call i64 @try_rewrite_test_assert(i64 %ctx2, i64 %e3), !dbg !96
  %rewritten = alloca i64, align 8, !dbg !96
  store i64 %call, ptr %rewritten, align 8, !dbg !96
    #dbg_declare(ptr %rewritten, !6, !DIExpression(), !97)
  %ne = icmp ne i64 %call, -2, !dbg !96
  %ne.i64 = zext i1 %ne to i64, !dbg !96
  %cond4 = trunc i64 %ne.i64 to i1, !dbg !96
  br i1 %cond4, label %then5, label %else6, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !98
  %e8 = load i64, ptr %e, align 8, !dbg !98
  %xm.ptr9 = inttoptr i64 %e8 to ptr, !dbg !98
  %fget10 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr9), !dbg !98
  %match.res = alloca i64, align 8, !dbg !98
  store i64 0, ptr %match.res, align 8, !dbg !98
  %is.null = icmp eq i64 %fget10, 0, !dbg !98
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !98

then5:                                            ; preds = %then
  ret i64 %call, !dbg !98

else6:                                            ; preds = %then
  br label %merge7, !dbg !98

merge7:                                           ; preds = %else6
  br label %merge, !dbg !98

tag.gep:                                          ; preds = %merge
  %subj.ptr = inttoptr i64 %fget10 to ptr, !dbg !98
  %tag.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr, i32 0, i32 0, !dbg !98
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !98
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !98
  br label %tag.done, !dbg !98

tag.null:                                         ; preds = %merge
  %tag.mask = and i64 %fget10, 255, !dbg !98
  br label %tag.done, !dbg !98

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !98
  %ctor.ptr = call ptr @Expr.Field(), !dbg !98
  %ctag.ptr = getelementptr inbounds nuw %Expr, ptr %ctor.ptr, i32 0, i32 0, !dbg !98
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !98
  %ctag = zext i8 %ctag.i8 to i64, !dbg !98
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !98
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !98

match.end:                                        ; preds = %match.arm700, %match.end24
  %match.val701 = load i64, ptr %match.res, align 8, !dbg !99
  %callee = alloca i64, align 8, !dbg !100
  %ctx702 = load i64, ptr %ctx, align 8, !dbg !100
  %e703 = load i64, ptr %e, align 8, !dbg !100
  %xm.ptr704 = inttoptr i64 %e703 to ptr, !dbg !100
  %fget705 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr704), !dbg !100
  %call706 = call i64 @codegen_expr(i64 %ctx702, i64 %fget705), !dbg !100
  store i64 %call706, ptr %callee, align 8, !dbg !100
    #dbg_declare(ptr %callee, !80, !DIExpression(), !101)
  %callee707 = load i64, ptr %callee, align 8, !dbg !100
  %eq708 = icmp eq i64 %callee707, 0, !dbg !100
  %eq.i64709 = zext i1 %eq708 to i64, !dbg !100
  %cond710 = trunc i64 %eq.i64709 to i1, !dbg !100
  br i1 %cond710, label %then711, label %else712, !dbg !100

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %fget10 to ptr, !dbg !98
  %pay.ptr = getelementptr inbounds nuw %Expr, ptr %subj.ptr2, i32 0, i32 1, !dbg !98
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !98
  %call11 = call i64 @FieldExpr.__field_get_field(i64 %payload), !dbg !102
  %fe_field = alloca i64, align 8, !dbg !102
  store i64 %call11, ptr %fe_field, align 8, !dbg !102
    #dbg_declare(ptr %fe_field, !8, !DIExpression(), !103)
  %call12 = call i64 @FieldExpr.__field_get_x(i64 %payload), !dbg !102
  %match.res13 = alloca i64, align 8, !dbg !102
  store i64 0, ptr %match.res13, align 8, !dbg !102
  %is.null14 = icmp eq i64 %call12, 0, !dbg !102
  br i1 %is.null14, label %tag.null16, label %tag.gep15, !dbg !102

match.next:                                       ; preds = %tag.done
  br label %match.arm700, !dbg !99

tag.gep15:                                        ; preds = %match.arm
  %subj.ptr18 = inttoptr i64 %call12 to ptr, !dbg !102
  %tag.ptr19 = getelementptr inbounds nuw %Expr, ptr %subj.ptr18, i32 0, i32 0, !dbg !102
  %tag.i820 = load i8, ptr %tag.ptr19, align 1, !dbg !102
  %tag.ext21 = zext i8 %tag.i820 to i64, !dbg !102
  br label %tag.done17, !dbg !102

tag.null16:                                       ; preds = %match.arm
  %tag.mask22 = and i64 %call12, 255, !dbg !102
  br label %tag.done17, !dbg !102

tag.done17:                                       ; preds = %tag.null16, %tag.gep15
  %tag23 = phi i64 [ %tag.ext21, %tag.gep15 ], [ %tag.mask22, %tag.null16 ], !dbg !102
  %ctor.ptr26 = call ptr @Expr.Ident(), !dbg !102
  %ctag.ptr27 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr26, i32 0, i32 0, !dbg !102
  %ctag.i828 = load i8, ptr %ctag.ptr27, align 1, !dbg !102
  %ctag29 = zext i8 %ctag.i828 to i64, !dbg !102
  %match.cmp30 = icmp eq i64 %tag23, %ctag29, !dbg !102
  br i1 %match.cmp30, label %match.arm25, label %match.next31, !dbg !102

match.end24:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res13, align 8, !dbg !99
  store i64 %match.val, ptr %match.res, align 8, !dbg !99
  br label %match.end, !dbg !99

match.arm25:                                      ; preds = %tag.done17
  %subj.ptr232 = inttoptr i64 %call12 to ptr, !dbg !102
  %pay.ptr33 = getelementptr inbounds nuw %Expr, ptr %subj.ptr232, i32 0, i32 1, !dbg !102
  %payload34 = load i64, ptr %pay.ptr33, align 8, !dbg !102
  %call35 = call i64 @IdentExpr.__field_get_name(i64 %payload34), !dbg !104
  %id_name = alloca i64, align 8, !dbg !104
  store i64 %call35, ptr %id_name, align 8, !dbg !104
    #dbg_declare(ptr %id_name, !9, !DIExpression(), !105)
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !106
  %call37 = call i64 @CodegenCtx.lookup_enum_tag(i64 %ctx36, i64 %call35, i64 %call11), !dbg !106
  %tag38 = alloca i64, align 8, !dbg !106
  store i64 %call37, ptr %tag38, align 8, !dbg !106
    #dbg_declare(ptr %tag38, !10, !DIExpression(), !107)
  %ne39 = icmp ne i64 %call37, -1, !dbg !106
  %ne.i6440 = zext i1 %ne39 to i64, !dbg !106
  %cond41 = trunc i64 %ne.i6440 to i1, !dbg !106
  br i1 %cond41, label %then42, label %else43, !dbg !106

match.next31:                                     ; preds = %tag.done17
  br label %match.arm575, !dbg !108

then42:                                           ; preds = %match.arm25
  %e45 = load i64, ptr %e, align 8, !dbg !109
  %xm.ptr46 = inttoptr i64 %e45 to ptr, !dbg !109
  %fget47 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr46), !dbg !109
  %args = alloca i64, align 8, !dbg !109
  store i64 %fget47, ptr %args, align 8, !dbg !109
    #dbg_declare(ptr %args, !11, !DIExpression(), !110)
  %call48 = call i64 @List.len(i64 %fget47), !dbg !111
  %arg_count = alloca i64, align 8, !dbg !111
  store i64 %call48, ptr %arg_count, align 8, !dbg !111
    #dbg_declare(ptr %arg_count, !12, !DIExpression(), !112)
  %call49 = call i64 @abi_is_typed(), !dbg !111
  %ne50 = icmp ne i64 %call49, 0, !dbg !111
  %ne.i6451 = zext i1 %ne50 to i64, !dbg !111
  %and.l = trunc i64 %ne.i6451 to i1, !dbg !111
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !111

else43:                                           ; preds = %match.arm25
  br label %merge44, !dbg !113

merge44:                                          ; preds = %else43
  %a.ptr148 = inttoptr i64 %call35 to ptr, !dbg !114
  %a.ptr149 = inttoptr i64 %call11 to ptr, !dbg !114
  %call150 = call ptr @vela_str_concat3(ptr %a.ptr148, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), ptr %a.ptr149), !dbg !114
  %r.i64151 = ptrtoint ptr %call150 to i64, !dbg !114
  %qualified = alloca i64, align 8, !dbg !114
  store i64 %r.i64151, ptr %qualified, align 8, !dbg !114
    #dbg_declare(ptr %qualified, !27, !DIExpression(), !115)
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !116
  %xm.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !116
  %fget154 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr153), !dbg !116
  %a.ptr155 = inttoptr i64 %r.i64151 to ptr, !dbg !116
  %call156 = call i64 @LLVMGetNamedFunction(i64 %fget154, ptr %a.ptr155), !dbg !116
  %qfn = alloca i64, align 8, !dbg !116
  store i64 %call156, ptr %qfn, align 8, !dbg !116
    #dbg_declare(ptr %qfn, !28, !DIExpression(), !117)
  %ne157 = icmp ne i64 %call156, 0, !dbg !116
  %ne.i64158 = zext i1 %ne157 to i64, !dbg !116
  %cond159 = trunc i64 %ne.i64158 to i1, !dbg !116
  br i1 %cond159, label %then160, label %else161, !dbg !116

and.rhs:                                          ; preds = %then42
  %ctx52 = load i64, ptr %ctx, align 8, !dbg !111
  %call53 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx52, i64 %call35), !dbg !111
  %ne54 = icmp ne i64 %call53, 0, !dbg !111
  %ne.i6455 = zext i1 %ne54 to i64, !dbg !111
  %and.r = trunc i64 %ne.i6455 to i1, !dbg !111
  br label %and.merge, !dbg !111

and.merge:                                        ; preds = %and.rhs, %then42
  %and = phi i64 [ 0, %then42 ], [ %ne.i6455, %and.rhs ], !dbg !111
  %cond56 = trunc i64 %and to i1, !dbg !111
  br i1 %cond56, label %then57, label %else58, !dbg !111

then57:                                           ; preds = %and.merge
  %a.ptr = inttoptr i64 %call35 to ptr, !dbg !118
  %a.ptr60 = inttoptr i64 %call11 to ptr, !dbg !118
  %call61 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), ptr %a.ptr60), !dbg !118
  %r.i64 = ptrtoint ptr %call61 to i64, !dbg !118
  %ctor_name = alloca i64, align 8, !dbg !118
  store i64 %r.i64, ptr %ctor_name, align 8, !dbg !118
    #dbg_declare(ptr %ctor_name, !13, !DIExpression(), !119)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !120
  %a.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !120
  %a.ptr64 = inttoptr i64 %r.i64 to ptr, !dbg !120
  %call65 = call i64 @get_or_declare_fn(ptr %a.ptr63, ptr %a.ptr64, i64 %call48), !dbg !120
  %ctor_fn = alloca i64, align 8, !dbg !120
  store i64 %call65, ptr %ctor_fn, align 8, !dbg !120
    #dbg_declare(ptr %ctor_fn, !14, !DIExpression(), !121)
  %eq = icmp eq i64 %call48, 0, !dbg !120
  %eq.i64 = zext i1 %eq to i64, !dbg !120
  %cond66 = trunc i64 %eq.i64 to i1, !dbg !120
  br i1 %cond66, label %then67, label %else68, !dbg !120

else58:                                           ; preds = %and.merge
  br label %merge59, !dbg !122

merge59:                                          ; preds = %else58
  %eq118 = icmp eq i64 %call48, 0, !dbg !122
  %eq.i64119 = zext i1 %eq118 to i64, !dbg !122
  %cond120 = trunc i64 %eq.i64119 to i1, !dbg !122
  br i1 %cond120, label %then121, label %else122, !dbg !122

then67:                                           ; preds = %then57
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !123
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !123
  %fget72 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr71), !dbg !123
  %call73 = call i64 @LLVMFunctionType(i64 %fget72, i64 0, i64 0, i64 0), !dbg !123
  %ctor_ty = alloca i64, align 8, !dbg !123
  store i64 %call73, ptr %ctor_ty, align 8, !dbg !123
    #dbg_declare(ptr %ctor_ty, !15, !DIExpression(), !124)
  %no_args = alloca i64, align 8, !dbg !125
  %call74 = call i64 @List.new(), !dbg !125
  store i64 %call74, ptr %no_args, align 8, !dbg !125
    #dbg_declare(ptr %no_args, !16, !DIExpression(), !126)
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !127
  %xm.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !127
  %fget77 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr76), !dbg !127
  %no_args78 = load i64, ptr %no_args, align 8, !dbg !127
  %call79 = call i64 @vela_build_call(i64 %fget77, i64 %call73, i64 %call65, i64 %no_args78, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !127
  %ep = alloca i64, align 8, !dbg !127
  store i64 %call79, ptr %ep, align 8, !dbg !127
    #dbg_declare(ptr %ep, !17, !DIExpression(), !128)
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !129
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !129
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !129
  %ctx83 = load i64, ptr %ctx, align 8, !dbg !129
  %xm.ptr84 = inttoptr i64 %ctx83 to ptr, !dbg !129
  %fget85 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr84), !dbg !129
  %call86 = call i64 @LLVMBuildPtrToInt(i64 %fget82, i64 %call79, i64 %fget85, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !129
  ret i64 %call86, !dbg !129

else68:                                           ; preds = %then57
  br label %merge69, !dbg !129

merge69:                                          ; preds = %else68
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !130
  %idx = call i64 @List.__index(i64 %fget47, i64 0), !dbg !130
  %call88 = call i64 @codegen_expr(i64 %ctx87, i64 %idx), !dbg !130
  %payload89 = alloca i64, align 8, !dbg !130
  store i64 %call88, ptr %payload89, align 8, !dbg !130
    #dbg_declare(ptr %payload89, !18, !DIExpression(), !131)
  %ctor_args = alloca i64, align 8, !dbg !132
  %call90 = call i64 @List.new(), !dbg !132
  store i64 %call90, ptr %ctor_args, align 8, !dbg !132
    #dbg_declare(ptr %ctor_args, !19, !DIExpression(), !133)
  %ctor_args91 = load i64, ptr %ctor_args, align 8, !dbg !132
  %call92 = call i64 @List.push(i64 %ctor_args91, i64 %call88), !dbg !132
  %param_types = alloca i64, align 8, !dbg !134
  %call93 = call i64 @List.new(), !dbg !134
  store i64 %call93, ptr %param_types, align 8, !dbg !134
    #dbg_declare(ptr %param_types, !20, !DIExpression(), !135)
  %param_types94 = load i64, ptr %param_types, align 8, !dbg !134
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !134
  %xm.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !134
  %fget97 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr96), !dbg !134
  %call98 = call i64 @List.push(i64 %param_types94, i64 %fget97), !dbg !134
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !136
  %xm.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !136
  %fget101 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr100), !dbg !136
  %param_types102 = load i64, ptr %param_types, align 8, !dbg !136
  %call103 = call i64 @vela_make_fn_type_typed(i64 %fget101, i64 %param_types102, i64 0), !dbg !136
  %ctor_ty104 = alloca i64, align 8, !dbg !136
  store i64 %call103, ptr %ctor_ty104, align 8, !dbg !136
    #dbg_declare(ptr %ctor_ty104, !21, !DIExpression(), !137)
  %ctx105 = load i64, ptr %ctx, align 8, !dbg !138
  %xm.ptr106 = inttoptr i64 %ctx105 to ptr, !dbg !138
  %fget107 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr106), !dbg !138
  %ctor_args108 = load i64, ptr %ctor_args, align 8, !dbg !138
  %call109 = call i64 @vela_build_call(i64 %fget107, i64 %call103, i64 %call65, i64 %ctor_args108, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !138
  %ep110 = alloca i64, align 8, !dbg !138
  store i64 %call109, ptr %ep110, align 8, !dbg !138
    #dbg_declare(ptr %ep110, !22, !DIExpression(), !139)
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !122
  %xm.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !122
  %fget113 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr112), !dbg !122
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !122
  %xm.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !122
  %fget116 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr115), !dbg !122
  %call117 = call i64 @LLVMBuildPtrToInt(i64 %fget113, i64 %call109, i64 %fget116, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !122
  ret i64 %call117, !dbg !122

then121:                                          ; preds = %merge59
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !140
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !140
  %fget126 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr125), !dbg !140
  %call127 = call i64 @LLVMConstInt(i64 %fget126, i64 %call37, i64 0), !dbg !140
  ret i64 %call127, !dbg !140

else122:                                          ; preds = %merge59
  br label %merge123, !dbg !140

merge123:                                         ; preds = %else122
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !141
  %idx129 = call i64 @List.__index(i64 %fget47, i64 0), !dbg !141
  %call130 = call i64 @codegen_expr(i64 %ctx128, i64 %idx129), !dbg !141
  %payload131 = alloca i64, align 8, !dbg !141
  store i64 %call130, ptr %payload131, align 8, !dbg !141
    #dbg_declare(ptr %payload131, !23, !DIExpression(), !142)
  %ctx132 = load i64, ptr %ctx, align 8, !dbg !143
  %xm.ptr133 = inttoptr i64 %ctx132 to ptr, !dbg !143
  %fget134 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr133), !dbg !143
  %call135 = call i64 @LLVMConstInt(i64 %fget134, i64 %call37, i64 0), !dbg !143
  %tag_val = alloca i64, align 8, !dbg !143
  store i64 %call135, ptr %tag_val, align 8, !dbg !143
    #dbg_declare(ptr %tag_val, !24, !DIExpression(), !144)
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !145
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !145
  %fget138 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr137), !dbg !145
  %call139 = call i64 @LLVMConstInt(i64 %fget138, i64 8, i64 0), !dbg !145
  %eight = alloca i64, align 8, !dbg !145
  store i64 %call139, ptr %eight, align 8, !dbg !145
    #dbg_declare(ptr %eight, !25, !DIExpression(), !146)
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !147
  %xm.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !147
  %fget142 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr141), !dbg !147
  %call143 = call i64 @LLVMBuildShl(i64 %fget142, i64 %call130, i64 %call139, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !147
  %shifted = alloca i64, align 8, !dbg !147
  store i64 %call143, ptr %shifted, align 8, !dbg !147
    #dbg_declare(ptr %shifted, !26, !DIExpression(), !148)
  %ctx144 = load i64, ptr %ctx, align 8, !dbg !113
  %xm.ptr145 = inttoptr i64 %ctx144 to ptr, !dbg !113
  %fget146 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr145), !dbg !113
  %call147 = call i64 @LLVMBuildOr(i64 %fget146, i64 %call143, i64 %call135, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !113
  ret i64 %call147, !dbg !113

then160:                                          ; preds = %merge44
  %call163 = call i64 @LLVMCountParams(i64 %call156), !dbg !149
  %q_params = alloca i64, align 8, !dbg !149
  store i64 %call163, ptr %q_params, align 8, !dbg !149
    #dbg_declare(ptr %q_params, !29, !DIExpression(), !150)
  %e164 = load i64, ptr %e, align 8, !dbg !151
  %xm.ptr165 = inttoptr i64 %e164 to ptr, !dbg !151
  %fget166 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr165), !dbg !151
  %call167 = call i64 @List.len(i64 %fget166), !dbg !151
  %q_args = alloca i64, align 8, !dbg !151
  store i64 %call167, ptr %q_args, align 8, !dbg !151
    #dbg_declare(ptr %q_args, !30, !DIExpression(), !152)
  %eq168 = icmp eq i64 %call163, 0, !dbg !151
  %eq.i64169 = zext i1 %eq168 to i64, !dbg !151
  %and.l170 = trunc i64 %eq.i64169 to i1, !dbg !151
  br i1 %and.l170, label %and.rhs171, label %and.merge172, !dbg !151

else161:                                          ; preds = %merge44
  br label %merge162, !dbg !153

merge162:                                         ; preds = %else161
  %call306 = call i64 @__expr_str_eq(i64 %call35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !153
  %cond307 = trunc i64 %call306 to i1, !dbg !153
  br i1 %cond307, label %then308, label %else309, !dbg !153

and.rhs171:                                       ; preds = %then160
  %gt = icmp sgt i64 %call167, 0, !dbg !151
  %gt.i64 = zext i1 %gt to i64, !dbg !151
  %and.r173 = trunc i64 %gt.i64 to i1, !dbg !151
  br label %and.merge172, !dbg !151

and.merge172:                                     ; preds = %and.rhs171, %then160
  %and174 = phi i64 [ 0, %then160 ], [ %gt.i64, %and.rhs171 ], !dbg !151
  %cond175 = trunc i64 %and174 to i1, !dbg !151
  br i1 %cond175, label %then176, label %else177, !dbg !151

then176:                                          ; preds = %and.merge172
  %a.ptr179 = inttoptr i64 %call11 to ptr, !dbg !154
  %call180 = call i64 @byte_at(ptr %a.ptr179, i64 0), !dbg !154
  %first_ch = alloca i64, align 8, !dbg !154
  store i64 %call180, ptr %first_ch, align 8, !dbg !154
    #dbg_declare(ptr %first_ch, !31, !DIExpression(), !155)
  %ge = icmp sge i64 %call180, 65, !dbg !154
  %ge.i64 = zext i1 %ge to i64, !dbg !154
  %and.l181 = trunc i64 %ge.i64 to i1, !dbg !154
  br i1 %and.l181, label %and.rhs182, label %and.merge183, !dbg !154

else177:                                          ; preds = %and.merge172
  br label %merge178, !dbg !156

merge178:                                         ; preds = %else177, %merge189
  %ifval224 = phi i64 [ 0, %merge189 ], [ 0, %else177 ], !dbg !156
  %call225 = call i64 @abi_is_typed(), !dbg !156
  %ne226 = icmp ne i64 %call225, 0, !dbg !156
  %ne.i64227 = zext i1 %ne226 to i64, !dbg !156
  %and.l228 = trunc i64 %ne.i64227 to i1, !dbg !156
  br i1 %and.l228, label %and.rhs229, label %and.merge230, !dbg !156

and.rhs182:                                       ; preds = %then176
  %le = icmp sle i64 %call180, 90, !dbg !154
  %le.i64 = zext i1 %le to i64, !dbg !154
  %and.r184 = trunc i64 %le.i64 to i1, !dbg !154
  br label %and.merge183, !dbg !154

and.merge183:                                     ; preds = %and.rhs182, %then176
  %and185 = phi i64 [ 0, %then176 ], [ %le.i64, %and.rhs182 ], !dbg !154
  %cond186 = trunc i64 %and185 to i1, !dbg !154
  br i1 %cond186, label %then187, label %else188, !dbg !154

then187:                                          ; preds = %and.merge183
  %ctx190 = load i64, ptr %ctx, align 8, !dbg !157
  %xm.ptr191 = inttoptr i64 %ctx190 to ptr, !dbg !157
  %fget192 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr191), !dbg !157
  %call193 = call i64 @LLVMFunctionType(i64 %fget192, i64 0, i64 0, i64 0), !dbg !157
  %ctor_ty194 = alloca i64, align 8, !dbg !157
  store i64 %call193, ptr %ctor_ty194, align 8, !dbg !157
    #dbg_declare(ptr %ctor_ty194, !32, !DIExpression(), !158)
  %no_args195 = alloca i64, align 8, !dbg !159
  %call196 = call i64 @List.new(), !dbg !159
  store i64 %call196, ptr %no_args195, align 8, !dbg !159
    #dbg_declare(ptr %no_args195, !33, !DIExpression(), !160)
  %ctx197 = load i64, ptr %ctx, align 8, !dbg !161
  %xm.ptr198 = inttoptr i64 %ctx197 to ptr, !dbg !161
  %fget199 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr198), !dbg !161
  %no_args200 = load i64, ptr %no_args195, align 8, !dbg !161
  %call201 = call i64 @vela_build_call(i64 %fget199, i64 %call193, i64 %call156, i64 %no_args200, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !161
  %tag_val202 = alloca i64, align 8, !dbg !161
  store i64 %call201, ptr %tag_val202, align 8, !dbg !161
    #dbg_declare(ptr %tag_val202, !34, !DIExpression(), !162)
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !163
  %e204 = load i64, ptr %e, align 8, !dbg !163
  %xm.ptr205 = inttoptr i64 %e204 to ptr, !dbg !163
  %fget206 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr205), !dbg !163
  %idx207 = call i64 @List.__index(i64 %fget206, i64 0), !dbg !163
  %call208 = call i64 @codegen_expr(i64 %ctx203, i64 %idx207), !dbg !163
  %payload209 = alloca i64, align 8, !dbg !163
  store i64 %call208, ptr %payload209, align 8, !dbg !163
    #dbg_declare(ptr %payload209, !35, !DIExpression(), !164)
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !165
  %xm.ptr211 = inttoptr i64 %ctx210 to ptr, !dbg !165
  %fget212 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr211), !dbg !165
  %call213 = call i64 @LLVMConstInt(i64 %fget212, i64 8, i64 0), !dbg !165
  %eight214 = alloca i64, align 8, !dbg !165
  store i64 %call213, ptr %eight214, align 8, !dbg !165
    #dbg_declare(ptr %eight214, !36, !DIExpression(), !166)
  %ctx215 = load i64, ptr %ctx, align 8, !dbg !167
  %xm.ptr216 = inttoptr i64 %ctx215 to ptr, !dbg !167
  %fget217 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr216), !dbg !167
  %call218 = call i64 @LLVMBuildShl(i64 %fget217, i64 %call208, i64 %call213, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !167
  %shifted219 = alloca i64, align 8, !dbg !167
  store i64 %call218, ptr %shifted219, align 8, !dbg !167
    #dbg_declare(ptr %shifted219, !37, !DIExpression(), !168)
  %ctx220 = load i64, ptr %ctx, align 8, !dbg !156
  %xm.ptr221 = inttoptr i64 %ctx220 to ptr, !dbg !156
  %fget222 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr221), !dbg !156
  %call223 = call i64 @LLVMBuildOr(i64 %fget222, i64 %call218, i64 %call201, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !156
  ret i64 %call223, !dbg !156

else188:                                          ; preds = %and.merge183
  br label %merge189, !dbg !156

merge189:                                         ; preds = %else188
  br label %merge178, !dbg !156

and.rhs229:                                       ; preds = %merge178
  %eq231 = icmp eq i64 %call163, 1, !dbg !156
  %eq.i64232 = zext i1 %eq231 to i64, !dbg !156
  %and.r233 = trunc i64 %eq.i64232 to i1, !dbg !156
  br label %and.merge230, !dbg !156

and.merge230:                                     ; preds = %and.rhs229, %merge178
  %and234 = phi i64 [ 0, %merge178 ], [ %eq.i64232, %and.rhs229 ], !dbg !156
  %and.l235 = trunc i64 %and234 to i1, !dbg !156
  br i1 %and.l235, label %and.rhs236, label %and.merge237, !dbg !156

and.rhs236:                                       ; preds = %and.merge230
  %gt238 = icmp sgt i64 %call167, 0, !dbg !156
  %gt.i64239 = zext i1 %gt238 to i64, !dbg !156
  %and.r240 = trunc i64 %gt.i64239 to i1, !dbg !156
  br label %and.merge237, !dbg !156

and.merge237:                                     ; preds = %and.rhs236, %and.merge230
  %and241 = phi i64 [ 0, %and.merge230 ], [ %gt.i64239, %and.rhs236 ], !dbg !156
  %cond242 = trunc i64 %and241 to i1, !dbg !156
  br i1 %cond242, label %then243, label %else244, !dbg !156

then243:                                          ; preds = %and.merge237
  %a.ptr246 = inttoptr i64 %call11 to ptr, !dbg !169
  %call247 = call i64 @byte_at(ptr %a.ptr246, i64 0), !dbg !169
  %first_ch248 = alloca i64, align 8, !dbg !169
  store i64 %call247, ptr %first_ch248, align 8, !dbg !169
    #dbg_declare(ptr %first_ch248, !38, !DIExpression(), !170)
  %ge249 = icmp sge i64 %call247, 65, !dbg !169
  %ge.i64250 = zext i1 %ge249 to i64, !dbg !169
  %and.l251 = trunc i64 %ge.i64250 to i1, !dbg !169
  br i1 %and.l251, label %and.rhs252, label %and.merge253, !dbg !169

else244:                                          ; preds = %and.merge237
  br label %merge245, !dbg !171

merge245:                                         ; preds = %else244, %merge261
  %ifval299 = phi i64 [ 0, %merge261 ], [ 0, %else244 ], !dbg !171
  %ctx300 = load i64, ptr %ctx, align 8, !dbg !153
  %e301 = load i64, ptr %e, align 8, !dbg !153
  %a.ptr302 = inttoptr i64 %ctx300 to ptr, !dbg !153
  %a.ptr303 = inttoptr i64 %r.i64151 to ptr, !dbg !153
  %a.ptr304 = inttoptr i64 %e301 to ptr, !dbg !153
  %call305 = call i64 @codegen_call_with_fn(ptr %a.ptr302, i64 %call156, ptr %a.ptr303, ptr %a.ptr304), !dbg !153
  ret i64 %call305, !dbg !153

and.rhs252:                                       ; preds = %then243
  %le254 = icmp sle i64 %call247, 90, !dbg !169
  %le.i64255 = zext i1 %le254 to i64, !dbg !169
  %and.r256 = trunc i64 %le.i64255 to i1, !dbg !169
  br label %and.merge253, !dbg !169

and.merge253:                                     ; preds = %and.rhs252, %then243
  %and257 = phi i64 [ 0, %then243 ], [ %le.i64255, %and.rhs252 ], !dbg !169
  %cond258 = trunc i64 %and257 to i1, !dbg !169
  br i1 %cond258, label %then259, label %else260, !dbg !169

then259:                                          ; preds = %and.merge253
  %ctx262 = load i64, ptr %ctx, align 8, !dbg !172
  %e263 = load i64, ptr %e, align 8, !dbg !172
  %xm.ptr264 = inttoptr i64 %e263 to ptr, !dbg !172
  %fget265 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr264), !dbg !172
  %idx266 = call i64 @List.__index(i64 %fget265, i64 0), !dbg !172
  %call267 = call i64 @codegen_expr(i64 %ctx262, i64 %idx266), !dbg !172
  %payload268 = alloca i64, align 8, !dbg !172
  store i64 %call267, ptr %payload268, align 8, !dbg !172
    #dbg_declare(ptr %payload268, !39, !DIExpression(), !173)
  %ctor_args269 = alloca i64, align 8, !dbg !174
  %call270 = call i64 @List.new(), !dbg !174
  store i64 %call270, ptr %ctor_args269, align 8, !dbg !174
    #dbg_declare(ptr %ctor_args269, !40, !DIExpression(), !175)
  %ctor_args271 = load i64, ptr %ctor_args269, align 8, !dbg !174
  %call272 = call i64 @List.push(i64 %ctor_args271, i64 %call267), !dbg !174
  %param_types273 = alloca i64, align 8, !dbg !176
  %call274 = call i64 @List.new(), !dbg !176
  store i64 %call274, ptr %param_types273, align 8, !dbg !176
    #dbg_declare(ptr %param_types273, !41, !DIExpression(), !177)
  %param_types275 = load i64, ptr %param_types273, align 8, !dbg !176
  %ctx276 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr277 = inttoptr i64 %ctx276 to ptr, !dbg !176
  %fget278 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr277), !dbg !176
  %call279 = call i64 @List.push(i64 %param_types275, i64 %fget278), !dbg !176
  %ctx280 = load i64, ptr %ctx, align 8, !dbg !178
  %xm.ptr281 = inttoptr i64 %ctx280 to ptr, !dbg !178
  %fget282 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr281), !dbg !178
  %param_types283 = load i64, ptr %param_types273, align 8, !dbg !178
  %call284 = call i64 @vela_make_fn_type_typed(i64 %fget282, i64 %param_types283, i64 0), !dbg !178
  %ctor_ty285 = alloca i64, align 8, !dbg !178
  store i64 %call284, ptr %ctor_ty285, align 8, !dbg !178
    #dbg_declare(ptr %ctor_ty285, !42, !DIExpression(), !179)
  %ctx286 = load i64, ptr %ctx, align 8, !dbg !180
  %xm.ptr287 = inttoptr i64 %ctx286 to ptr, !dbg !180
  %fget288 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr287), !dbg !180
  %ctor_args289 = load i64, ptr %ctor_args269, align 8, !dbg !180
  %call290 = call i64 @vela_build_call(i64 %fget288, i64 %call284, i64 %call156, i64 %ctor_args289, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !180
  %ep291 = alloca i64, align 8, !dbg !180
  store i64 %call290, ptr %ep291, align 8, !dbg !180
    #dbg_declare(ptr %ep291, !43, !DIExpression(), !181)
  %ctx292 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr293 = inttoptr i64 %ctx292 to ptr, !dbg !171
  %fget294 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr293), !dbg !171
  %ctx295 = load i64, ptr %ctx, align 8, !dbg !171
  %xm.ptr296 = inttoptr i64 %ctx295 to ptr, !dbg !171
  %fget297 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr296), !dbg !171
  %call298 = call i64 @LLVMBuildPtrToInt(i64 %fget294, i64 %call290, i64 %fget297, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !171
  ret i64 %call298, !dbg !171

else260:                                          ; preds = %and.merge253
  br label %merge261, !dbg !171

merge261:                                         ; preds = %else260
  br label %merge245, !dbg !171

then308:                                          ; preds = %merge162
  %ctx311 = load i64, ptr %ctx, align 8, !dbg !182
  %e312 = load i64, ptr %e, align 8, !dbg !182
  %xm.ptr313 = inttoptr i64 %e312 to ptr, !dbg !182
  %fget314 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr313), !dbg !182
  %call315 = call i64 @List.len(i64 %fget314), !dbg !182
  %a.ptr316 = inttoptr i64 %ctx311 to ptr, !dbg !182
  %a.ptr317 = inttoptr i64 %call11 to ptr, !dbg !182
  %call318 = call i64 @get_or_declare_fn(ptr %a.ptr316, ptr %a.ptr317, i64 %call315), !dbg !182
  %sfn = alloca i64, align 8, !dbg !182
  store i64 %call318, ptr %sfn, align 8, !dbg !182
    #dbg_declare(ptr %sfn, !44, !DIExpression(), !183)
  %ctx319 = load i64, ptr %ctx, align 8, !dbg !184
  %e320 = load i64, ptr %e, align 8, !dbg !184
  %a.ptr321 = inttoptr i64 %ctx319 to ptr, !dbg !184
  %a.ptr322 = inttoptr i64 %call11 to ptr, !dbg !184
  %a.ptr323 = inttoptr i64 %e320 to ptr, !dbg !184
  %call324 = call i64 @codegen_call_with_fn(ptr %a.ptr321, i64 %call318, ptr %a.ptr322, ptr %a.ptr323), !dbg !184
  ret i64 %call324, !dbg !184

else309:                                          ; preds = %merge162
  br label %merge310, !dbg !184

merge310:                                         ; preds = %else309
  %ctx325 = load i64, ptr %ctx, align 8, !dbg !185
  %call326 = call i64 @CodegenCtx.lookup_sym_type(i64 %ctx325, i64 %call35), !dbg !185
  %sym_type = alloca i64, align 8, !dbg !185
  store i64 %call326, ptr %sym_type, align 8, !dbg !185
    #dbg_declare(ptr %sym_type, !45, !DIExpression(), !186)
  %call327 = call i64 @__expr_str_eq(i64 %call326, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !185
  %not.cmp = icmp eq i64 %call327, 0, !dbg !185
  %not = zext i1 %not.cmp to i64, !dbg !185
  %cond328 = trunc i64 %not to i1, !dbg !185
  br i1 %cond328, label %then329, label %else330, !dbg !185

then329:                                          ; preds = %merge310
  %call332 = call i64 @__expr_str_eq(i64 %call326, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !185
  %cond333 = trunc i64 %call332 to i1, !dbg !185
  br i1 %cond333, label %then334, label %else335, !dbg !185

else330:                                          ; preds = %merge310
  br label %merge331, !dbg !187

merge331:                                         ; preds = %else330
  %a.ptr390 = inttoptr i64 %call35 to ptr, !dbg !188
  %call391 = call i64 @byte_at(ptr %a.ptr390, i64 0), !dbg !188
  %id_first = alloca i64, align 8, !dbg !188
  store i64 %call391, ptr %id_first, align 8, !dbg !188
    #dbg_declare(ptr %id_first, !50, !DIExpression(), !189)
  %lt = icmp slt i64 %call391, 65, !dbg !188
  %lt.i64 = zext i1 %lt to i64, !dbg !188
  %or.l = trunc i64 %lt.i64 to i1, !dbg !188
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !188

then334:                                          ; preds = %then329
  %ctx337 = load i64, ptr %ctx, align 8, !dbg !190
  %e338 = load i64, ptr %e, align 8, !dbg !190
  %xm.ptr339 = inttoptr i64 %e338 to ptr, !dbg !190
  %fget340 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr339), !dbg !190
  %call341 = call i64 @List.len(i64 %fget340), !dbg !190
  %add = add i64 %call341, 1, !dbg !190
  %a.ptr342 = inttoptr i64 %ctx337 to ptr, !dbg !190
  %a.ptr343 = inttoptr i64 %call11 to ptr, !dbg !190
  %call344 = call i64 @get_or_declare_fn(ptr %a.ptr342, ptr %a.ptr343, i64 %add), !dbg !190
  %smfn = alloca i64, align 8, !dbg !190
  store i64 %call344, ptr %smfn, align 8, !dbg !190
    #dbg_declare(ptr %smfn, !46, !DIExpression(), !191)
  %ctx345 = load i64, ptr %ctx, align 8, !dbg !192
  %e346 = load i64, ptr %e, align 8, !dbg !192
  %a.ptr347 = inttoptr i64 %ctx345 to ptr, !dbg !192
  %a.ptr348 = inttoptr i64 %call11 to ptr, !dbg !192
  %a.ptr349 = inttoptr i64 %payload34 to ptr, !dbg !192
  %a.ptr350 = inttoptr i64 %e346 to ptr, !dbg !192
  %call351 = call i64 @codegen_method_call(ptr %a.ptr347, i64 %call344, ptr %a.ptr348, ptr %a.ptr349, ptr %a.ptr350), !dbg !192
  ret i64 %call351, !dbg !192

else335:                                          ; preds = %then329
  br label %merge336, !dbg !192

merge336:                                         ; preds = %else335
  %a.ptr352 = inttoptr i64 %call326 to ptr, !dbg !193
  %a.ptr353 = inttoptr i64 %call11 to ptr, !dbg !193
  %call354 = call ptr @vela_str_concat3(ptr %a.ptr352, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), ptr %a.ptr353), !dbg !193
  %r.i64355 = ptrtoint ptr %call354 to i64, !dbg !193
  %method_name = alloca i64, align 8, !dbg !193
  store i64 %r.i64355, ptr %method_name, align 8, !dbg !193
    #dbg_declare(ptr %method_name, !47, !DIExpression(), !194)
  %ctx356 = load i64, ptr %ctx, align 8, !dbg !195
  %xm.ptr357 = inttoptr i64 %ctx356 to ptr, !dbg !195
  %fget358 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr357), !dbg !195
  %a.ptr359 = inttoptr i64 %r.i64355 to ptr, !dbg !195
  %call360 = call i64 @LLVMGetNamedFunction(i64 %fget358, ptr %a.ptr359), !dbg !195
  %mfn = alloca i64, align 8, !dbg !195
  store i64 %call360, ptr %mfn, align 8, !dbg !195
    #dbg_declare(ptr %mfn, !48, !DIExpression(), !196)
  %ne361 = icmp ne i64 %call360, 0, !dbg !195
  %ne.i64362 = zext i1 %ne361 to i64, !dbg !195
  %cond363 = trunc i64 %ne.i64362 to i1, !dbg !195
  br i1 %cond363, label %then364, label %else365, !dbg !195

then364:                                          ; preds = %merge336
  %ctx367 = load i64, ptr %ctx, align 8, !dbg !197
  %e368 = load i64, ptr %e, align 8, !dbg !197
  %a.ptr369 = inttoptr i64 %ctx367 to ptr, !dbg !197
  %a.ptr370 = inttoptr i64 %r.i64355 to ptr, !dbg !197
  %a.ptr371 = inttoptr i64 %payload34 to ptr, !dbg !197
  %a.ptr372 = inttoptr i64 %e368 to ptr, !dbg !197
  %call373 = call i64 @codegen_method_call(ptr %a.ptr369, i64 %call360, ptr %a.ptr370, ptr %a.ptr371, ptr %a.ptr372), !dbg !197
  ret i64 %call373, !dbg !197

else365:                                          ; preds = %merge336
  br label %merge366, !dbg !197

merge366:                                         ; preds = %else365
  %ctx374 = load i64, ptr %ctx, align 8, !dbg !198
  %e375 = load i64, ptr %e, align 8, !dbg !198
  %xm.ptr376 = inttoptr i64 %e375 to ptr, !dbg !198
  %fget377 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr376), !dbg !198
  %call378 = call i64 @List.len(i64 %fget377), !dbg !198
  %add379 = add i64 %call378, 1, !dbg !198
  %a.ptr380 = inttoptr i64 %ctx374 to ptr, !dbg !198
  %a.ptr381 = inttoptr i64 %r.i64355 to ptr, !dbg !198
  %call382 = call i64 @auto_declare_fn(ptr %a.ptr380, ptr %a.ptr381, i64 %add379), !dbg !198
  %amfn = alloca i64, align 8, !dbg !198
  store i64 %call382, ptr %amfn, align 8, !dbg !198
    #dbg_declare(ptr %amfn, !49, !DIExpression(), !199)
  %ctx383 = load i64, ptr %ctx, align 8, !dbg !187
  %e384 = load i64, ptr %e, align 8, !dbg !187
  %a.ptr385 = inttoptr i64 %ctx383 to ptr, !dbg !187
  %a.ptr386 = inttoptr i64 %r.i64355 to ptr, !dbg !187
  %a.ptr387 = inttoptr i64 %payload34 to ptr, !dbg !187
  %a.ptr388 = inttoptr i64 %e384 to ptr, !dbg !187
  %call389 = call i64 @codegen_method_call(ptr %a.ptr385, i64 %call382, ptr %a.ptr386, ptr %a.ptr387, ptr %a.ptr388), !dbg !187
  ret i64 %call389, !dbg !187

or.rhs:                                           ; preds = %merge331
  %gt392 = icmp sgt i64 %call391, 90, !dbg !188
  %gt.i64393 = zext i1 %gt392 to i64, !dbg !188
  br label %or.merge, !dbg !188

or.merge:                                         ; preds = %or.rhs, %merge331
  %or = phi i64 [ 1, %merge331 ], [ %gt.i64393, %or.rhs ], !dbg !188
  %cond394 = trunc i64 %or to i1, !dbg !188
  br i1 %cond394, label %then395, label %else396, !dbg !188

then395:                                          ; preds = %or.merge
  %ctx398 = load i64, ptr %ctx, align 8, !dbg !200
  %e399 = load i64, ptr %e, align 8, !dbg !200
  %xm.ptr400 = inttoptr i64 %e399 to ptr, !dbg !200
  %fget401 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr400), !dbg !200
  %call402 = call i64 @List.len(i64 %fget401), !dbg !200
  %a.ptr403 = inttoptr i64 %ctx398 to ptr, !dbg !200
  %a.ptr404 = inttoptr i64 %call11 to ptr, !dbg !200
  %call405 = call ptr @guess_receiver_type(ptr %a.ptr403, ptr %a.ptr404, i64 %call402), !dbg !200
  %r.i64406 = ptrtoint ptr %call405 to i64, !dbg !200
  %guessed = alloca i64, align 8, !dbg !200
  store i64 %r.i64406, ptr %guessed, align 8, !dbg !200
    #dbg_declare(ptr %guessed, !51, !DIExpression(), !201)
  %call407 = call i64 @__expr_str_eq(i64 %r.i64406, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !200
  %not.cmp408 = icmp eq i64 %call407, 0, !dbg !200
  %not409 = zext i1 %not.cmp408 to i64, !dbg !200
  %cond410 = trunc i64 %not409 to i1, !dbg !200
  br i1 %cond410, label %then411, label %else412, !dbg !200

else396:                                          ; preds = %or.merge
  br label %merge397, !dbg !202

merge397:                                         ; preds = %else396, %merge413
  %ifval435 = phi i64 [ 0, %merge413 ], [ 0, %else396 ], !dbg !202
  %e436 = load i64, ptr %e, align 8, !dbg !203
  %xm.ptr437 = inttoptr i64 %e436 to ptr, !dbg !203
  %fget438 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr437), !dbg !203
  %call439 = call i64 @List.len(i64 %fget438), !dbg !203
  %q_args440 = alloca i64, align 8, !dbg !203
  store i64 %call439, ptr %q_args440, align 8, !dbg !203
    #dbg_declare(ptr %q_args440, !54, !DIExpression(), !204)
  %gt441 = icmp sgt i64 %call439, 0, !dbg !203
  %gt.i64442 = zext i1 %gt441 to i64, !dbg !203
  %cond443 = trunc i64 %gt.i64442 to i1, !dbg !203
  br i1 %cond443, label %then444, label %else445, !dbg !203

then411:                                          ; preds = %then395
  %a.ptr414 = inttoptr i64 %r.i64406 to ptr, !dbg !205
  %a.ptr415 = inttoptr i64 %call11 to ptr, !dbg !205
  %call416 = call ptr @vela_str_concat3(ptr %a.ptr414, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), ptr %a.ptr415), !dbg !205
  %r.i64417 = ptrtoint ptr %call416 to i64, !dbg !205
  %g_method = alloca i64, align 8, !dbg !205
  store i64 %r.i64417, ptr %g_method, align 8, !dbg !205
    #dbg_declare(ptr %g_method, !52, !DIExpression(), !206)
  %ctx418 = load i64, ptr %ctx, align 8, !dbg !207
  %e419 = load i64, ptr %e, align 8, !dbg !207
  %xm.ptr420 = inttoptr i64 %e419 to ptr, !dbg !207
  %fget421 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr420), !dbg !207
  %call422 = call i64 @List.len(i64 %fget421), !dbg !207
  %add423 = add i64 %call422, 1, !dbg !207
  %a.ptr424 = inttoptr i64 %ctx418 to ptr, !dbg !207
  %a.ptr425 = inttoptr i64 %r.i64406 to ptr, !dbg !207
  %a.ptr426 = inttoptr i64 %call11 to ptr, !dbg !207
  %call427 = call i64 @resolve_guessed_method(ptr %a.ptr424, ptr %a.ptr425, ptr %a.ptr426, i64 %add423), !dbg !207
  %gmfn = alloca i64, align 8, !dbg !207
  store i64 %call427, ptr %gmfn, align 8, !dbg !207
    #dbg_declare(ptr %gmfn, !53, !DIExpression(), !208)
  %ctx428 = load i64, ptr %ctx, align 8, !dbg !202
  %e429 = load i64, ptr %e, align 8, !dbg !202
  %a.ptr430 = inttoptr i64 %ctx428 to ptr, !dbg !202
  %a.ptr431 = inttoptr i64 %r.i64417 to ptr, !dbg !202
  %a.ptr432 = inttoptr i64 %payload34 to ptr, !dbg !202
  %a.ptr433 = inttoptr i64 %e429 to ptr, !dbg !202
  %call434 = call i64 @codegen_method_call(ptr %a.ptr430, i64 %call427, ptr %a.ptr431, ptr %a.ptr432, ptr %a.ptr433), !dbg !202
  ret i64 %call434, !dbg !202

else412:                                          ; preds = %then395
  br label %merge413, !dbg !202

merge413:                                         ; preds = %else412
  br label %merge397, !dbg !202

then444:                                          ; preds = %merge397
  %a.ptr447 = inttoptr i64 %call11 to ptr, !dbg !209
  %call448 = call i64 @byte_at(ptr %a.ptr447, i64 0), !dbg !209
  %first_ch449 = alloca i64, align 8, !dbg !209
  store i64 %call448, ptr %first_ch449, align 8, !dbg !209
    #dbg_declare(ptr %first_ch449, !55, !DIExpression(), !210)
  %ge450 = icmp sge i64 %call448, 65, !dbg !209
  %ge.i64451 = zext i1 %ge450 to i64, !dbg !209
  %and.l452 = trunc i64 %ge.i64451 to i1, !dbg !209
  br i1 %and.l452, label %and.rhs453, label %and.merge454, !dbg !209

else445:                                          ; preds = %merge397
  br label %merge446, !dbg !211

merge446:                                         ; preds = %else445, %merge462
  %ifval560 = phi i64 [ 0, %merge462 ], [ 0, %else445 ], !dbg !211
  %ctx561 = load i64, ptr %ctx, align 8, !dbg !212
  %e562 = load i64, ptr %e, align 8, !dbg !212
  %xm.ptr563 = inttoptr i64 %e562 to ptr, !dbg !212
  %fget564 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr563), !dbg !212
  %call565 = call i64 @List.len(i64 %fget564), !dbg !212
  %a.ptr566 = inttoptr i64 %ctx561 to ptr, !dbg !212
  %a.ptr567 = inttoptr i64 %r.i64151 to ptr, !dbg !212
  %call568 = call i64 @auto_declare_fn(ptr %a.ptr566, ptr %a.ptr567, i64 %call565), !dbg !212
  %aqfn = alloca i64, align 8, !dbg !212
  store i64 %call568, ptr %aqfn, align 8, !dbg !212
    #dbg_declare(ptr %aqfn, !69, !DIExpression(), !213)
  %ctx569 = load i64, ptr %ctx, align 8, !dbg !108
  %e570 = load i64, ptr %e, align 8, !dbg !108
  %a.ptr571 = inttoptr i64 %ctx569 to ptr, !dbg !108
  %a.ptr572 = inttoptr i64 %r.i64151 to ptr, !dbg !108
  %a.ptr573 = inttoptr i64 %e570 to ptr, !dbg !108
  %call574 = call i64 @codegen_call_with_fn(ptr %a.ptr571, i64 %call568, ptr %a.ptr572, ptr %a.ptr573), !dbg !108
  ret i64 %call574, !dbg !108

and.rhs453:                                       ; preds = %then444
  %le455 = icmp sle i64 %call448, 90, !dbg !209
  %le.i64456 = zext i1 %le455 to i64, !dbg !209
  %and.r457 = trunc i64 %le.i64456 to i1, !dbg !209
  br label %and.merge454, !dbg !209

and.merge454:                                     ; preds = %and.rhs453, %then444
  %and458 = phi i64 [ 0, %then444 ], [ %le.i64456, %and.rhs453 ], !dbg !209
  %cond459 = trunc i64 %and458 to i1, !dbg !209
  br i1 %cond459, label %then460, label %else461, !dbg !209

then460:                                          ; preds = %and.merge454
  %call463 = call i64 @abi_is_typed(), !dbg !209
  %ne464 = icmp ne i64 %call463, 0, !dbg !209
  %ne.i64465 = zext i1 %ne464 to i64, !dbg !209
  %and.l466 = trunc i64 %ne.i64465 to i1, !dbg !209
  br i1 %and.l466, label %and.rhs467, label %and.merge468, !dbg !209

else461:                                          ; preds = %and.merge454
  br label %merge462, !dbg !211

merge462:                                         ; preds = %else461
  br label %merge446, !dbg !211

and.rhs467:                                       ; preds = %then460
  %ctx469 = load i64, ptr %ctx, align 8, !dbg !209
  %call470 = call i64 @CodegenCtx.lookup_enum_llvm_type(i64 %ctx469, i64 %call35), !dbg !209
  %ne471 = icmp ne i64 %call470, 0, !dbg !209
  %ne.i64472 = zext i1 %ne471 to i64, !dbg !209
  %and.r473 = trunc i64 %ne.i64472 to i1, !dbg !209
  br label %and.merge468, !dbg !209

and.merge468:                                     ; preds = %and.rhs467, %then460
  %and474 = phi i64 [ 0, %then460 ], [ %ne.i64472, %and.rhs467 ], !dbg !209
  %cond475 = trunc i64 %and474 to i1, !dbg !209
  br i1 %cond475, label %then476, label %else477, !dbg !209

then476:                                          ; preds = %and.merge468
  %ctx479 = load i64, ptr %ctx, align 8, !dbg !214
  %a.ptr480 = inttoptr i64 %ctx479 to ptr, !dbg !214
  %a.ptr481 = inttoptr i64 %r.i64151 to ptr, !dbg !214
  %call482 = call i64 @get_or_declare_fn(ptr %a.ptr480, ptr %a.ptr481, i64 %call439), !dbg !214
  %ctor_fn483 = alloca i64, align 8, !dbg !214
  store i64 %call482, ptr %ctor_fn483, align 8, !dbg !214
    #dbg_declare(ptr %ctor_fn483, !56, !DIExpression(), !215)
  %ctx484 = load i64, ptr %ctx, align 8, !dbg !216
  %e485 = load i64, ptr %e, align 8, !dbg !216
  %xm.ptr486 = inttoptr i64 %e485 to ptr, !dbg !216
  %fget487 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr486), !dbg !216
  %idx488 = call i64 @List.__index(i64 %fget487, i64 0), !dbg !216
  %call489 = call i64 @codegen_expr(i64 %ctx484, i64 %idx488), !dbg !216
  %payload490 = alloca i64, align 8, !dbg !216
  store i64 %call489, ptr %payload490, align 8, !dbg !216
    #dbg_declare(ptr %payload490, !57, !DIExpression(), !217)
  %ctor_args491 = alloca i64, align 8, !dbg !218
  %call492 = call i64 @List.new(), !dbg !218
  store i64 %call492, ptr %ctor_args491, align 8, !dbg !218
    #dbg_declare(ptr %ctor_args491, !58, !DIExpression(), !219)
  %ctor_args493 = load i64, ptr %ctor_args491, align 8, !dbg !218
  %call494 = call i64 @List.push(i64 %ctor_args493, i64 %call489), !dbg !218
  %param_types495 = alloca i64, align 8, !dbg !220
  %call496 = call i64 @List.new(), !dbg !220
  store i64 %call496, ptr %param_types495, align 8, !dbg !220
    #dbg_declare(ptr %param_types495, !59, !DIExpression(), !221)
  %param_types497 = load i64, ptr %param_types495, align 8, !dbg !220
  %ctx498 = load i64, ptr %ctx, align 8, !dbg !220
  %xm.ptr499 = inttoptr i64 %ctx498 to ptr, !dbg !220
  %fget500 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr499), !dbg !220
  %call501 = call i64 @List.push(i64 %param_types497, i64 %fget500), !dbg !220
  %ctx502 = load i64, ptr %ctx, align 8, !dbg !222
  %xm.ptr503 = inttoptr i64 %ctx502 to ptr, !dbg !222
  %fget504 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr503), !dbg !222
  %param_types505 = load i64, ptr %param_types495, align 8, !dbg !222
  %call506 = call i64 @vela_make_fn_type_typed(i64 %fget504, i64 %param_types505, i64 0), !dbg !222
  %ctor_ty507 = alloca i64, align 8, !dbg !222
  store i64 %call506, ptr %ctor_ty507, align 8, !dbg !222
    #dbg_declare(ptr %ctor_ty507, !60, !DIExpression(), !223)
  %ctx508 = load i64, ptr %ctx, align 8, !dbg !224
  %xm.ptr509 = inttoptr i64 %ctx508 to ptr, !dbg !224
  %fget510 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr509), !dbg !224
  %ctor_args511 = load i64, ptr %ctor_args491, align 8, !dbg !224
  %call512 = call i64 @vela_build_call(i64 %fget510, i64 %call506, i64 %call482, i64 %ctor_args511, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !224
  %ep513 = alloca i64, align 8, !dbg !224
  store i64 %call512, ptr %ep513, align 8, !dbg !224
    #dbg_declare(ptr %ep513, !61, !DIExpression(), !225)
  %ctx514 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr515 = inttoptr i64 %ctx514 to ptr, !dbg !226
  %fget516 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr515), !dbg !226
  %ctx517 = load i64, ptr %ctx, align 8, !dbg !226
  %xm.ptr518 = inttoptr i64 %ctx517 to ptr, !dbg !226
  %fget519 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr518), !dbg !226
  %call520 = call i64 @LLVMBuildPtrToInt(i64 %fget516, i64 %call512, i64 %fget519, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !226
  ret i64 %call520, !dbg !226

else477:                                          ; preds = %and.merge468
  br label %merge478, !dbg !226

merge478:                                         ; preds = %else477
  %ctx521 = load i64, ptr %ctx, align 8, !dbg !227
  %a.ptr522 = inttoptr i64 %ctx521 to ptr, !dbg !227
  %a.ptr523 = inttoptr i64 %r.i64151 to ptr, !dbg !227
  %call524 = call i64 @auto_declare_fn(ptr %a.ptr522, ptr %a.ptr523, i64 0), !dbg !227
  %ctor_fn525 = alloca i64, align 8, !dbg !227
  store i64 %call524, ptr %ctor_fn525, align 8, !dbg !227
    #dbg_declare(ptr %ctor_fn525, !62, !DIExpression(), !228)
  %ctx526 = load i64, ptr %ctx, align 8, !dbg !229
  %xm.ptr527 = inttoptr i64 %ctx526 to ptr, !dbg !229
  %fget528 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr527), !dbg !229
  %call529 = call i64 @LLVMFunctionType(i64 %fget528, i64 0, i64 0, i64 0), !dbg !229
  %ctor_ty530 = alloca i64, align 8, !dbg !229
  store i64 %call529, ptr %ctor_ty530, align 8, !dbg !229
    #dbg_declare(ptr %ctor_ty530, !63, !DIExpression(), !230)
  %no_args531 = alloca i64, align 8, !dbg !231
  %call532 = call i64 @List.new(), !dbg !231
  store i64 %call532, ptr %no_args531, align 8, !dbg !231
    #dbg_declare(ptr %no_args531, !64, !DIExpression(), !232)
  %ctx533 = load i64, ptr %ctx, align 8, !dbg !233
  %xm.ptr534 = inttoptr i64 %ctx533 to ptr, !dbg !233
  %fget535 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr534), !dbg !233
  %no_args536 = load i64, ptr %no_args531, align 8, !dbg !233
  %call537 = call i64 @vela_build_call(i64 %fget535, i64 %call529, i64 %call524, i64 %no_args536, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !233
  %tag_val538 = alloca i64, align 8, !dbg !233
  store i64 %call537, ptr %tag_val538, align 8, !dbg !233
    #dbg_declare(ptr %tag_val538, !65, !DIExpression(), !234)
  %ctx539 = load i64, ptr %ctx, align 8, !dbg !235
  %e540 = load i64, ptr %e, align 8, !dbg !235
  %xm.ptr541 = inttoptr i64 %e540 to ptr, !dbg !235
  %fget542 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr541), !dbg !235
  %idx543 = call i64 @List.__index(i64 %fget542, i64 0), !dbg !235
  %call544 = call i64 @codegen_expr(i64 %ctx539, i64 %idx543), !dbg !235
  %payload545 = alloca i64, align 8, !dbg !235
  store i64 %call544, ptr %payload545, align 8, !dbg !235
    #dbg_declare(ptr %payload545, !66, !DIExpression(), !236)
  %ctx546 = load i64, ptr %ctx, align 8, !dbg !237
  %xm.ptr547 = inttoptr i64 %ctx546 to ptr, !dbg !237
  %fget548 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr547), !dbg !237
  %call549 = call i64 @LLVMConstInt(i64 %fget548, i64 8, i64 0), !dbg !237
  %eight550 = alloca i64, align 8, !dbg !237
  store i64 %call549, ptr %eight550, align 8, !dbg !237
    #dbg_declare(ptr %eight550, !67, !DIExpression(), !238)
  %ctx551 = load i64, ptr %ctx, align 8, !dbg !239
  %xm.ptr552 = inttoptr i64 %ctx551 to ptr, !dbg !239
  %fget553 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr552), !dbg !239
  %call554 = call i64 @LLVMBuildShl(i64 %fget553, i64 %call544, i64 %call549, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !239
  %shifted555 = alloca i64, align 8, !dbg !239
  store i64 %call554, ptr %shifted555, align 8, !dbg !239
    #dbg_declare(ptr %shifted555, !68, !DIExpression(), !240)
  %ctx556 = load i64, ptr %ctx, align 8, !dbg !211
  %xm.ptr557 = inttoptr i64 %ctx556 to ptr, !dbg !211
  %fget558 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr557), !dbg !211
  %call559 = call i64 @LLVMBuildOr(i64 %fget558, i64 %call554, i64 %call537, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !211
  ret i64 %call559, !dbg !211

match.arm575:                                     ; preds = %match.next31
  %call576 = call i64 @FieldExpr.__field_get_x(i64 %payload), !dbg !241
  %chain_recv = alloca i64, align 8, !dbg !241
  store i64 %call576, ptr %chain_recv, align 8, !dbg !241
    #dbg_declare(ptr %chain_recv, !70, !DIExpression(), !242)
  %ctx577 = load i64, ptr %ctx, align 8, !dbg !241
  %call578 = call i64 @expr_is_string(i64 %ctx577, i64 %call576), !dbg !241
  %cond579 = trunc i64 %call578 to i1, !dbg !241
  br i1 %cond579, label %then580, label %else581, !dbg !241

then580:                                          ; preds = %match.arm575
  %ctx583 = load i64, ptr %ctx, align 8, !dbg !243
  %e584 = load i64, ptr %e, align 8, !dbg !243
  %xm.ptr585 = inttoptr i64 %e584 to ptr, !dbg !243
  %fget586 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr585), !dbg !243
  %call587 = call i64 @List.len(i64 %fget586), !dbg !243
  %add588 = add i64 %call587, 1, !dbg !243
  %a.ptr589 = inttoptr i64 %ctx583 to ptr, !dbg !243
  %a.ptr590 = inttoptr i64 %call11 to ptr, !dbg !243
  %call591 = call i64 @get_or_declare_fn(ptr %a.ptr589, ptr %a.ptr590, i64 %add588), !dbg !243
  %str_fn = alloca i64, align 8, !dbg !243
  store i64 %call591, ptr %str_fn, align 8, !dbg !243
    #dbg_declare(ptr %str_fn, !71, !DIExpression(), !244)
  %ctx592 = load i64, ptr %ctx, align 8, !dbg !245
  %e593 = load i64, ptr %e, align 8, !dbg !245
  %a.ptr594 = inttoptr i64 %ctx592 to ptr, !dbg !245
  %a.ptr595 = inttoptr i64 %call11 to ptr, !dbg !245
  %a.ptr596 = inttoptr i64 %call576 to ptr, !dbg !245
  %a.ptr597 = inttoptr i64 %e593 to ptr, !dbg !245
  %call598 = call i64 @codegen_method_call_expr(ptr %a.ptr594, i64 %call591, ptr %a.ptr595, ptr %a.ptr596, ptr %a.ptr597), !dbg !245
  ret i64 %call598, !dbg !245

else581:                                          ; preds = %match.arm575
  br label %merge582, !dbg !245

merge582:                                         ; preds = %else581
  %ctx599 = load i64, ptr %ctx, align 8, !dbg !246
  %call600 = call i64 @infer_field_expr_type(i64 %ctx599, i64 %call576), !dbg !246
  %chain_type = alloca i64, align 8, !dbg !246
  store i64 %call600, ptr %chain_type, align 8, !dbg !246
    #dbg_declare(ptr %chain_type, !72, !DIExpression(), !247)
  %call601 = call i64 @__expr_str_eq(i64 %call600, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !246
  %not.cmp602 = icmp eq i64 %call601, 0, !dbg !246
  %not603 = zext i1 %not.cmp602 to i64, !dbg !246
  %cond604 = trunc i64 %not603 to i1, !dbg !246
  br i1 %cond604, label %then605, label %else606, !dbg !246

then605:                                          ; preds = %merge582
  %call608 = call i64 @__expr_str_eq(i64 %call600, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !246
  %cond609 = trunc i64 %call608 to i1, !dbg !246
  br i1 %cond609, label %then610, label %else611, !dbg !246

else606:                                          ; preds = %merge582
  br label %merge607, !dbg !248

merge607:                                         ; preds = %else606
  %ctx649 = load i64, ptr %ctx, align 8, !dbg !249
  %e650 = load i64, ptr %e, align 8, !dbg !249
  %xm.ptr651 = inttoptr i64 %e650 to ptr, !dbg !249
  %fget652 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr651), !dbg !249
  %call653 = call i64 @List.len(i64 %fget652), !dbg !249
  %a.ptr654 = inttoptr i64 %ctx649 to ptr, !dbg !249
  %a.ptr655 = inttoptr i64 %call11 to ptr, !dbg !249
  %call656 = call ptr @guess_receiver_type(ptr %a.ptr654, ptr %a.ptr655, i64 %call653), !dbg !249
  %r.i64657 = ptrtoint ptr %call656 to i64, !dbg !249
  %chain_guess = alloca i64, align 8, !dbg !249
  store i64 %r.i64657, ptr %chain_guess, align 8, !dbg !249
    #dbg_declare(ptr %chain_guess, !76, !DIExpression(), !250)
  %call658 = call i64 @__expr_str_eq(i64 %r.i64657, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !249
  %not.cmp659 = icmp eq i64 %call658, 0, !dbg !249
  %not660 = zext i1 %not.cmp659 to i64, !dbg !249
  %cond661 = trunc i64 %not660 to i1, !dbg !249
  br i1 %cond661, label %then662, label %else663, !dbg !249

then610:                                          ; preds = %then605
  %ctx613 = load i64, ptr %ctx, align 8, !dbg !251
  %e614 = load i64, ptr %e, align 8, !dbg !251
  %xm.ptr615 = inttoptr i64 %e614 to ptr, !dbg !251
  %fget616 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr615), !dbg !251
  %call617 = call i64 @List.len(i64 %fget616), !dbg !251
  %add618 = add i64 %call617, 1, !dbg !251
  %a.ptr619 = inttoptr i64 %ctx613 to ptr, !dbg !251
  %a.ptr620 = inttoptr i64 %call11 to ptr, !dbg !251
  %call621 = call i64 @get_or_declare_fn(ptr %a.ptr619, ptr %a.ptr620, i64 %add618), !dbg !251
  %cstr_fn = alloca i64, align 8, !dbg !251
  store i64 %call621, ptr %cstr_fn, align 8, !dbg !251
    #dbg_declare(ptr %cstr_fn, !73, !DIExpression(), !252)
  %ctx622 = load i64, ptr %ctx, align 8, !dbg !253
  %e623 = load i64, ptr %e, align 8, !dbg !253
  %a.ptr624 = inttoptr i64 %ctx622 to ptr, !dbg !253
  %a.ptr625 = inttoptr i64 %call11 to ptr, !dbg !253
  %a.ptr626 = inttoptr i64 %call576 to ptr, !dbg !253
  %a.ptr627 = inttoptr i64 %e623 to ptr, !dbg !253
  %call628 = call i64 @codegen_method_call_expr(ptr %a.ptr624, i64 %call621, ptr %a.ptr625, ptr %a.ptr626, ptr %a.ptr627), !dbg !253
  ret i64 %call628, !dbg !253

else611:                                          ; preds = %then605
  br label %merge612, !dbg !253

merge612:                                         ; preds = %else611
  %a.ptr629 = inttoptr i64 %call600 to ptr, !dbg !254
  %a.ptr630 = inttoptr i64 %call11 to ptr, !dbg !254
  %call631 = call ptr @vela_str_concat3(ptr %a.ptr629, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), ptr %a.ptr630), !dbg !254
  %r.i64632 = ptrtoint ptr %call631 to i64, !dbg !254
  %ct_method = alloca i64, align 8, !dbg !254
  store i64 %r.i64632, ptr %ct_method, align 8, !dbg !254
    #dbg_declare(ptr %ct_method, !74, !DIExpression(), !255)
  %ctx633 = load i64, ptr %ctx, align 8, !dbg !256
  %e634 = load i64, ptr %e, align 8, !dbg !256
  %xm.ptr635 = inttoptr i64 %e634 to ptr, !dbg !256
  %fget636 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr635), !dbg !256
  %call637 = call i64 @List.len(i64 %fget636), !dbg !256
  %add638 = add i64 %call637, 1, !dbg !256
  %a.ptr639 = inttoptr i64 %ctx633 to ptr, !dbg !256
  %a.ptr640 = inttoptr i64 %r.i64632 to ptr, !dbg !256
  %call641 = call i64 @get_or_declare_fn(ptr %a.ptr639, ptr %a.ptr640, i64 %add638), !dbg !256
  %ct_fn = alloca i64, align 8, !dbg !256
  store i64 %call641, ptr %ct_fn, align 8, !dbg !256
    #dbg_declare(ptr %ct_fn, !75, !DIExpression(), !257)
  %ctx642 = load i64, ptr %ctx, align 8, !dbg !248
  %e643 = load i64, ptr %e, align 8, !dbg !248
  %a.ptr644 = inttoptr i64 %ctx642 to ptr, !dbg !248
  %a.ptr645 = inttoptr i64 %r.i64632 to ptr, !dbg !248
  %a.ptr646 = inttoptr i64 %call576 to ptr, !dbg !248
  %a.ptr647 = inttoptr i64 %e643 to ptr, !dbg !248
  %call648 = call i64 @codegen_method_call_expr(ptr %a.ptr644, i64 %call641, ptr %a.ptr645, ptr %a.ptr646, ptr %a.ptr647), !dbg !248
  ret i64 %call648, !dbg !248

then662:                                          ; preds = %merge607
  %a.ptr665 = inttoptr i64 %r.i64657 to ptr, !dbg !258
  %a.ptr666 = inttoptr i64 %call11 to ptr, !dbg !258
  %call667 = call ptr @vela_str_concat3(ptr %a.ptr665, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), ptr %a.ptr666), !dbg !258
  %r.i64668 = ptrtoint ptr %call667 to i64, !dbg !258
  %chain_method = alloca i64, align 8, !dbg !258
  store i64 %r.i64668, ptr %chain_method, align 8, !dbg !258
    #dbg_declare(ptr %chain_method, !77, !DIExpression(), !259)
  %ctx669 = load i64, ptr %ctx, align 8, !dbg !260
  %e670 = load i64, ptr %e, align 8, !dbg !260
  %xm.ptr671 = inttoptr i64 %e670 to ptr, !dbg !260
  %fget672 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr671), !dbg !260
  %call673 = call i64 @List.len(i64 %fget672), !dbg !260
  %add674 = add i64 %call673, 1, !dbg !260
  %a.ptr675 = inttoptr i64 %ctx669 to ptr, !dbg !260
  %a.ptr676 = inttoptr i64 %r.i64657 to ptr, !dbg !260
  %a.ptr677 = inttoptr i64 %call11 to ptr, !dbg !260
  %call678 = call i64 @resolve_guessed_method(ptr %a.ptr675, ptr %a.ptr676, ptr %a.ptr677, i64 %add674), !dbg !260
  %chain_mfn = alloca i64, align 8, !dbg !260
  store i64 %call678, ptr %chain_mfn, align 8, !dbg !260
    #dbg_declare(ptr %chain_mfn, !78, !DIExpression(), !261)
  %ctx679 = load i64, ptr %ctx, align 8, !dbg !262
  %e680 = load i64, ptr %e, align 8, !dbg !262
  %a.ptr681 = inttoptr i64 %ctx679 to ptr, !dbg !262
  %a.ptr682 = inttoptr i64 %r.i64668 to ptr, !dbg !262
  %a.ptr683 = inttoptr i64 %call576 to ptr, !dbg !262
  %a.ptr684 = inttoptr i64 %e680 to ptr, !dbg !262
  %call685 = call i64 @codegen_method_call_expr(ptr %a.ptr681, i64 %call678, ptr %a.ptr682, ptr %a.ptr683, ptr %a.ptr684), !dbg !262
  ret i64 %call685, !dbg !262

else663:                                          ; preds = %merge607
  br label %merge664, !dbg !262

merge664:                                         ; preds = %else663
  %ctx686 = load i64, ptr %ctx, align 8, !dbg !263
  %e687 = load i64, ptr %e, align 8, !dbg !263
  %xm.ptr688 = inttoptr i64 %e687 to ptr, !dbg !263
  %fget689 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr688), !dbg !263
  %call690 = call i64 @List.len(i64 %fget689), !dbg !263
  %a.ptr691 = inttoptr i64 %ctx686 to ptr, !dbg !263
  %a.ptr692 = inttoptr i64 %call11 to ptr, !dbg !263
  %call693 = call i64 @auto_declare_fn(ptr %a.ptr691, ptr %a.ptr692, i64 %call690), !dbg !263
  %chain_fn = alloca i64, align 8, !dbg !263
  store i64 %call693, ptr %chain_fn, align 8, !dbg !263
    #dbg_declare(ptr %chain_fn, !79, !DIExpression(), !264)
  %ctx694 = load i64, ptr %ctx, align 8, !dbg !99
  %e695 = load i64, ptr %e, align 8, !dbg !99
  %a.ptr696 = inttoptr i64 %ctx694 to ptr, !dbg !99
  %a.ptr697 = inttoptr i64 %call11 to ptr, !dbg !99
  %a.ptr698 = inttoptr i64 %e695 to ptr, !dbg !99
  %call699 = call i64 @codegen_call_with_fn(ptr %a.ptr696, i64 %call693, ptr %a.ptr697, ptr %a.ptr698), !dbg !99
  ret i64 %call699, !dbg !99

match.arm700:                                     ; preds = %match.next
  br label %match.end, !dbg !99

then711:                                          ; preds = %match.end
  %e714 = load i64, ptr %e, align 8, !dbg !100
  %xm.ptr715 = inttoptr i64 %e714 to ptr, !dbg !100
  %fget716 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr715), !dbg !100
  %match.res717 = alloca i64, align 8, !dbg !100
  store i64 0, ptr %match.res717, align 8, !dbg !100
  %is.null718 = icmp eq i64 %fget716, 0, !dbg !100
  br i1 %is.null718, label %tag.null720, label %tag.gep719, !dbg !100

else712:                                          ; preds = %match.end
  br label %merge713, !dbg !265

merge713:                                         ; preds = %else712, %match.end728
  %ifval756 = phi i64 [ %match.val755, %match.end728 ], [ 0, %else712 ], !dbg !265
  %e757 = load i64, ptr %e, align 8, !dbg !266
  %xm.ptr758 = inttoptr i64 %e757 to ptr, !dbg !266
  %fget759 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr758), !dbg !266
  %args760 = alloca i64, align 8, !dbg !266
  store i64 %fget759, ptr %args760, align 8, !dbg !266
    #dbg_declare(ptr %args760, !82, !DIExpression(), !267)
  %call761 = call i64 @List.len(i64 %fget759), !dbg !268
  %arg_count762 = alloca i64, align 8, !dbg !268
  store i64 %call761, ptr %arg_count762, align 8, !dbg !268
    #dbg_declare(ptr %arg_count762, !83, !DIExpression(), !269)
  %arg_vals = alloca i64, align 8, !dbg !270
  %call763 = call i64 @List.new(), !dbg !270
  store i64 %call763, ptr %arg_vals, align 8, !dbg !270
    #dbg_declare(ptr %arg_vals, !84, !DIExpression(), !271)
  %ai = alloca i64, align 8, !dbg !272
  store i64 0, ptr %ai, align 8, !dbg !272
  br label %for.cond, !dbg !272

tag.gep719:                                       ; preds = %then711
  %subj.ptr722 = inttoptr i64 %fget716 to ptr, !dbg !100
  %tag.ptr723 = getelementptr inbounds nuw %Expr, ptr %subj.ptr722, i32 0, i32 0, !dbg !100
  %tag.i8724 = load i8, ptr %tag.ptr723, align 1, !dbg !100
  %tag.ext725 = zext i8 %tag.i8724 to i64, !dbg !100
  br label %tag.done721, !dbg !100

tag.null720:                                      ; preds = %then711
  %tag.mask726 = and i64 %fget716, 255, !dbg !100
  br label %tag.done721, !dbg !100

tag.done721:                                      ; preds = %tag.null720, %tag.gep719
  %tag727 = phi i64 [ %tag.ext725, %tag.gep719 ], [ %tag.mask726, %tag.null720 ], !dbg !100
  %ctor.ptr730 = call ptr @Expr.Ident(), !dbg !100
  %ctag.ptr731 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr730, i32 0, i32 0, !dbg !100
  %ctag.i8732 = load i8, ptr %ctag.ptr731, align 1, !dbg !100
  %ctag733 = zext i8 %ctag.i8732 to i64, !dbg !100
  %match.cmp734 = icmp eq i64 %tag727, %ctag733, !dbg !100
  br i1 %match.cmp734, label %match.arm729, label %match.next735, !dbg !100

match.end728:                                     ; preds = %match.arm729
  %match.val755 = load i64, ptr %match.res717, align 8, !dbg !265
  br label %merge713, !dbg !265

match.arm729:                                     ; preds = %tag.done721
  %subj.ptr2736 = inttoptr i64 %fget716 to ptr, !dbg !100
  %pay.ptr737 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2736, i32 0, i32 1, !dbg !100
  %payload738 = load i64, ptr %pay.ptr737, align 8, !dbg !100
  %call739 = call i64 @IdentExpr.__field_get_name(i64 %payload738), !dbg !273
  %fn_name = alloca i64, align 8, !dbg !273
  store i64 %call739, ptr %fn_name, align 8, !dbg !273
    #dbg_declare(ptr %fn_name, !81, !DIExpression(), !274)
  %ctx740 = load i64, ptr %ctx, align 8, !dbg !275
  %e741 = load i64, ptr %e, align 8, !dbg !275
  %xm.ptr742 = inttoptr i64 %e741 to ptr, !dbg !275
  %fget743 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr742), !dbg !275
  %call744 = call i64 @List.len(i64 %fget743), !dbg !275
  %a.ptr745 = inttoptr i64 %ctx740 to ptr, !dbg !275
  %a.ptr746 = inttoptr i64 %call739 to ptr, !dbg !275
  %call747 = call i64 @auto_declare_fn(ptr %a.ptr745, ptr %a.ptr746, i64 %call744), !dbg !275
  store i64 %call747, ptr %callee, align 8, !dbg !275
  store i64 %call747, ptr %match.res717, align 8, !dbg !275
  br label %match.end728, !dbg !275

match.next735:                                    ; preds = %tag.done721
  br label %match.arm748, !dbg !275

match.arm748:                                     ; preds = %match.next735
  %ctx749 = load i64, ptr %ctx, align 8, !dbg !275
  %call750 = call i64 @CodegenCtx.error(i64 %ctx749, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !275
  %ctx751 = load i64, ptr %ctx, align 8, !dbg !265
  %xm.ptr752 = inttoptr i64 %ctx751 to ptr, !dbg !265
  %fget753 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr752), !dbg !265
  %call754 = call i64 @LLVMConstInt(i64 %fget753, i64 0, i64 0), !dbg !265
  ret i64 %call754, !dbg !265

for.cond:                                         ; preds = %for.inc, %merge713
  %i = load i64, ptr %ai, align 8, !dbg !272
  %cmp = icmp slt i64 %i, %call761, !dbg !272
  br i1 %cmp, label %for.body, label %for.end, !dbg !272

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !276
  %ctx764 = load i64, ptr %ctx, align 8, !dbg !276
  %ai765 = load i64, ptr %ai, align 8, !dbg !276
  %idx766 = call i64 @List.__index(i64 %fget759, i64 %ai765), !dbg !276
  %call767 = call i64 @codegen_expr(i64 %ctx764, i64 %idx766), !dbg !276
  store i64 %call767, ptr %arg_val, align 8, !dbg !276
    #dbg_declare(ptr %arg_val, !85, !DIExpression(), !277)
  %arg_val768 = load i64, ptr %arg_val, align 8, !dbg !276
  %eq769 = icmp eq i64 %arg_val768, 0, !dbg !276
  %eq.i64770 = zext i1 %eq769 to i64, !dbg !276
  %cond771 = trunc i64 %eq.i64770 to i1, !dbg !276
  br i1 %cond771, label %then772, label %else773, !dbg !276

for.inc:                                          ; preds = %merge774
  %i.cur = load i64, ptr %ai, align 8, !dbg !278
  %i.next = add i64 %i.cur, 1, !dbg !278
  store i64 %i.next, ptr %ai, align 8, !dbg !278
  br label %for.cond, !dbg !278

for.end:                                          ; preds = %for.cond
  %call783 = call i64 @abi_is_typed(), !dbg !278
  %ne784 = icmp ne i64 %call783, 0, !dbg !278
  %ne.i64785 = zext i1 %ne784 to i64, !dbg !278
  %cond786 = trunc i64 %ne.i64785 to i1, !dbg !278
  br i1 %cond786, label %then787, label %else788, !dbg !278

then772:                                          ; preds = %for.body
  %ctx775 = load i64, ptr %ctx, align 8, !dbg !278
  %xm.ptr776 = inttoptr i64 %ctx775 to ptr, !dbg !278
  %fget777 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr776), !dbg !278
  %call778 = call i64 @LLVMConstInt(i64 %fget777, i64 0, i64 0), !dbg !278
  store i64 %call778, ptr %arg_val, align 8, !dbg !278
  br label %merge774, !dbg !278

else773:                                          ; preds = %for.body
  br label %merge774, !dbg !278

merge774:                                         ; preds = %else773, %then772
  %ifval779 = phi i64 [ %call778, %then772 ], [ 0, %else773 ], !dbg !278
  %arg_vals780 = load i64, ptr %arg_vals, align 8, !dbg !278
  %arg_val781 = load i64, ptr %arg_val, align 8, !dbg !278
  %call782 = call i64 @List.push(i64 %arg_vals780, i64 %arg_val781), !dbg !278
  br label %for.inc, !dbg !278

then787:                                          ; preds = %for.end
  %callee_name = alloca ptr, align 8, !dbg !279
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %callee_name, align 8, !dbg !279
    #dbg_declare(ptr %callee_name, !86, !DIExpression(), !280)
  %e790 = load i64, ptr %e, align 8, !dbg !279
  %xm.ptr791 = inttoptr i64 %e790 to ptr, !dbg !279
  %fget792 = call i64 @CallExpr.__field_get_func(ptr %xm.ptr791), !dbg !279
  %match.res793 = alloca i64, align 8, !dbg !279
  store i64 0, ptr %match.res793, align 8, !dbg !279
  %is.null794 = icmp eq i64 %fget792, 0, !dbg !279
  br i1 %is.null794, label %tag.null796, label %tag.gep795, !dbg !279

else788:                                          ; preds = %for.end
  br label %merge789, !dbg !281

merge789:                                         ; preds = %else788, %merge979
  %ifval995 = phi i64 [ %ifval994, %merge979 ], [ 0, %else788 ], !dbg !281
  %ctx996 = load i64, ptr %ctx, align 8, !dbg !282
  %xm.ptr997 = inttoptr i64 %ctx996 to ptr, !dbg !282
  %fget998 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr997), !dbg !282
  %ctx999 = load i64, ptr %ctx, align 8, !dbg !282
  %xm.ptr1000 = inttoptr i64 %ctx999 to ptr, !dbg !282
  %fget1001 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr1000), !dbg !282
  %call1002 = call i64 @vela_make_fn_type_i64(i64 %fget998, i64 %fget1001, i64 %call761, i64 0), !dbg !282
  %fn_ty = alloca i64, align 8, !dbg !282
  store i64 %call1002, ptr %fn_ty, align 8, !dbg !282
    #dbg_declare(ptr %fn_ty, !95, !DIExpression(), !283)
  %ctx1003 = load i64, ptr %ctx, align 8, !dbg !284
  %xm.ptr1004 = inttoptr i64 %ctx1003 to ptr, !dbg !284
  %fget1005 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr1004), !dbg !284
  %callee1006 = load i64, ptr %callee, align 8, !dbg !284
  %arg_vals1007 = load i64, ptr %arg_vals, align 8, !dbg !284
  %call1008 = call i64 @vela_build_call(i64 %fget1005, i64 %call1002, i64 %callee1006, i64 %arg_vals1007, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !284
  ret i64 %call1008, !dbg !284

tag.gep795:                                       ; preds = %then787
  %subj.ptr798 = inttoptr i64 %fget792 to ptr, !dbg !279
  %tag.ptr799 = getelementptr inbounds nuw %Expr, ptr %subj.ptr798, i32 0, i32 0, !dbg !279
  %tag.i8800 = load i8, ptr %tag.ptr799, align 1, !dbg !279
  %tag.ext801 = zext i8 %tag.i8800 to i64, !dbg !279
  br label %tag.done797, !dbg !279

tag.null796:                                      ; preds = %then787
  %tag.mask802 = and i64 %fget792, 255, !dbg !279
  br label %tag.done797, !dbg !279

tag.done797:                                      ; preds = %tag.null796, %tag.gep795
  %tag803 = phi i64 [ %tag.ext801, %tag.gep795 ], [ %tag.mask802, %tag.null796 ], !dbg !279
  %ctor.ptr806 = call ptr @Expr.Ident(), !dbg !279
  %ctag.ptr807 = getelementptr inbounds nuw %Expr, ptr %ctor.ptr806, i32 0, i32 0, !dbg !279
  %ctag.i8808 = load i8, ptr %ctag.ptr807, align 1, !dbg !279
  %ctag809 = zext i8 %ctag.i8808 to i64, !dbg !279
  %match.cmp810 = icmp eq i64 %tag803, %ctag809, !dbg !279
  br i1 %match.cmp810, label %match.arm805, label %match.next811, !dbg !279

match.end804:                                     ; preds = %match.arm816, %match.arm805
  %match.val817 = load i64, ptr %match.res793, align 8, !dbg !285
  %callee_name818 = load ptr, ptr %callee_name, align 8, !dbg !285
  %v.i64 = ptrtoint ptr %callee_name818 to i64, !dbg !285
  %call819 = call i64 @__expr_str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !285
  %not.cmp820 = icmp eq i64 %call819, 0, !dbg !285
  %not821 = zext i1 %not.cmp820 to i64, !dbg !285
  %cond822 = trunc i64 %not821 to i1, !dbg !285
  br i1 %cond822, label %then823, label %else824, !dbg !285

match.arm805:                                     ; preds = %tag.done797
  %subj.ptr2812 = inttoptr i64 %fget792 to ptr, !dbg !279
  %pay.ptr813 = getelementptr inbounds nuw %Expr, ptr %subj.ptr2812, i32 0, i32 1, !dbg !279
  %payload814 = load i64, ptr %pay.ptr813, align 8, !dbg !279
  %call815 = call i64 @IdentExpr.__field_get_name(i64 %payload814), !dbg !285
  store i64 %call815, ptr %callee_name, align 8, !dbg !285
  store i64 %call815, ptr %match.res793, align 8, !dbg !285
  br label %match.end804, !dbg !285

match.next811:                                    ; preds = %tag.done797
  br label %match.arm816, !dbg !285

match.arm816:                                     ; preds = %match.next811
  br label %match.end804, !dbg !285

then823:                                          ; preds = %match.end804
  %ctx826 = load i64, ptr %ctx, align 8, !dbg !286
  %callee_name827 = load ptr, ptr %callee_name, align 8, !dbg !286
  %v.i64828 = ptrtoint ptr %callee_name827 to i64, !dbg !286
  %call829 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx826, i64 %v.i64828), !dbg !286
  %typed_fn_ty = alloca i64, align 8, !dbg !286
  store i64 %call829, ptr %typed_fn_ty, align 8, !dbg !286
    #dbg_declare(ptr %typed_fn_ty, !87, !DIExpression(), !287)
  %ne830 = icmp ne i64 %call829, 0, !dbg !286
  %ne.i64831 = zext i1 %ne830 to i64, !dbg !286
  %cond832 = trunc i64 %ne.i64831 to i1, !dbg !286
  br i1 %cond832, label %then833, label %else834, !dbg !286

else824:                                          ; preds = %match.end804
  br label %merge825, !dbg !288

merge825:                                         ; preds = %else824, %merge835
  %ifval972 = phi i64 [ 0, %merge835 ], [ 0, %else824 ], !dbg !288
  %callee973 = load i64, ptr %callee, align 8, !dbg !288
  %ne974 = icmp ne i64 %callee973, 0, !dbg !288
  %ne.i64975 = zext i1 %ne974 to i64, !dbg !288
  %cond976 = trunc i64 %ne.i64975 to i1, !dbg !288
  br i1 %cond976, label %then977, label %else978, !dbg !288

then833:                                          ; preds = %then823
  %typed_args = alloca i64, align 8, !dbg !289
  %call836 = call i64 @List.new(), !dbg !289
  store i64 %call836, ptr %typed_args, align 8, !dbg !289
    #dbg_declare(ptr %typed_args, !88, !DIExpression(), !290)
  %ti = alloca i64, align 8, !dbg !291
  store i64 0, ptr %ti, align 8, !dbg !291
  br label %for.cond837, !dbg !291

else834:                                          ; preds = %then823
  br label %merge835, !dbg !288

merge835:                                         ; preds = %else834
  br label %merge825, !dbg !288

for.cond837:                                      ; preds = %for.inc839, %then833
  %i841 = load i64, ptr %ti, align 8, !dbg !291
  %cmp842 = icmp slt i64 %i841, %call761, !dbg !291
  br i1 %cmp842, label %for.body838, label %for.end840, !dbg !291

for.body838:                                      ; preds = %for.cond837
  %ti843 = load i64, ptr %ti, align 8, !dbg !291
  %ge844 = icmp sge i64 %ti843, 10, !dbg !291
  %ge.i64845 = zext i1 %ge844 to i64, !dbg !291
  %cond846 = trunc i64 %ge.i64845 to i1, !dbg !291
  br i1 %cond846, label %then847, label %else848, !dbg !291

for.inc839:                                       ; preds = %merge849
  %i.cur921 = load i64, ptr %ti, align 8, !dbg !292
  %i.next922 = add i64 %i.cur921, 1, !dbg !292
  store i64 %i.next922, ptr %ti, align 8, !dbg !292
  br label %for.cond837, !dbg !292

for.end840:                                       ; preds = %for.cond837
  %ctx923 = load i64, ptr %ctx, align 8, !dbg !293
  %callee_name924 = load ptr, ptr %callee_name, align 8, !dbg !293
  %v.i64925 = ptrtoint ptr %callee_name924 to i64, !dbg !293
  %call926 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx923, i64 %v.i64925), !dbg !293
  %ret_type = alloca i64, align 8, !dbg !293
  store i64 %call926, ptr %ret_type, align 8, !dbg !293
    #dbg_declare(ptr %ret_type, !91, !DIExpression(), !294)
  %call_name = alloca ptr, align 8, !dbg !295
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !295
    #dbg_declare(ptr %call_name, !92, !DIExpression(), !296)
  %streq927 = call i64 @str_eq(i64 %call926, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !295
  %or.l928 = trunc i64 %streq927 to i1, !dbg !295
  br i1 %or.l928, label %or.merge930, label %or.rhs929, !dbg !295

then847:                                          ; preds = %for.body838
  %typed_args850 = load i64, ptr %typed_args, align 8, !dbg !291
  %arg_vals851 = load i64, ptr %arg_vals, align 8, !dbg !291
  %ti852 = load i64, ptr %ti, align 8, !dbg !291
  %idx853 = call i64 @List.__index(i64 %arg_vals851, i64 %ti852), !dbg !291
  %call854 = call i64 @List.push(i64 %typed_args850, i64 %idx853), !dbg !291
  br label %merge849, !dbg !291

else848:                                          ; preds = %for.body838
  %callee_name855 = load ptr, ptr %callee_name, align 8, !dbg !297
  %v.i64856 = ptrtoint ptr %callee_name855 to i64, !dbg !297
  %ti857 = load i64, ptr %ti, align 8, !dbg !297
  %call858 = call ptr @digit_str(i64 %ti857), !dbg !297
  %r.i64859 = ptrtoint ptr %call858 to i64, !dbg !297
  %a.ptr860 = inttoptr i64 %v.i64856 to ptr, !dbg !297
  %a.ptr861 = inttoptr i64 %r.i64859 to ptr, !dbg !297
  %call862 = call ptr @vela_str_concat3(ptr %a.ptr860, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), ptr %a.ptr861), !dbg !297
  %r.i64863 = ptrtoint ptr %call862 to i64, !dbg !297
  %pkey = alloca i64, align 8, !dbg !297
  store i64 %r.i64863, ptr %pkey, align 8, !dbg !297
    #dbg_declare(ptr %pkey, !89, !DIExpression(), !298)
  %ctx864 = load i64, ptr %ctx, align 8, !dbg !292
  %call865 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx864, i64 %r.i64863), !dbg !292
  %ptype = alloca i64, align 8, !dbg !292
  store i64 %call865, ptr %ptype, align 8, !dbg !292
    #dbg_declare(ptr %ptype, !90, !DIExpression(), !299)
  %streq = call i64 @str_eq(i64 %call865, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !292
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !292
  %strne = zext i1 %strne.cmp to i64, !dbg !292
  %and.l866 = trunc i64 %strne to i1, !dbg !292
  br i1 %and.l866, label %and.rhs867, label %and.merge868, !dbg !292

merge849:                                         ; preds = %merge885, %then847
  %ifval920 = phi i64 [ %call854, %then847 ], [ %ifval919, %merge885 ], !dbg !292
  br label %for.inc839, !dbg !292

and.rhs867:                                       ; preds = %else848
  %streq869 = call i64 @str_eq(i64 %call865, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !292
  %strne.cmp870 = icmp eq i64 %streq869, 0, !dbg !292
  %strne871 = zext i1 %strne.cmp870 to i64, !dbg !292
  %and.r872 = trunc i64 %strne871 to i1, !dbg !292
  br label %and.merge868, !dbg !292

and.merge868:                                     ; preds = %and.rhs867, %else848
  %and873 = phi i64 [ 0, %else848 ], [ %strne871, %and.rhs867 ], !dbg !292
  %and.l874 = trunc i64 %and873 to i1, !dbg !292
  br i1 %and.l874, label %and.rhs875, label %and.merge876, !dbg !292

and.rhs875:                                       ; preds = %and.merge868
  %streq877 = call i64 @str_eq(i64 %call865, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !292
  %strne.cmp878 = icmp eq i64 %streq877, 0, !dbg !292
  %strne879 = zext i1 %strne.cmp878 to i64, !dbg !292
  %and.r880 = trunc i64 %strne879 to i1, !dbg !292
  br label %and.merge876, !dbg !292

and.merge876:                                     ; preds = %and.rhs875, %and.merge868
  %and881 = phi i64 [ 0, %and.merge868 ], [ %strne879, %and.rhs875 ], !dbg !292
  %cond882 = trunc i64 %and881 to i1, !dbg !292
  br i1 %cond882, label %then883, label %else884, !dbg !292

then883:                                          ; preds = %and.merge876
  %typed_args886 = load i64, ptr %typed_args, align 8, !dbg !292
  %ctx887 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr888 = inttoptr i64 %ctx887 to ptr, !dbg !292
  %fget889 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr888), !dbg !292
  %arg_vals890 = load i64, ptr %arg_vals, align 8, !dbg !292
  %ti891 = load i64, ptr %ti, align 8, !dbg !292
  %idx892 = call i64 @List.__index(i64 %arg_vals890, i64 %ti891), !dbg !292
  %ctx893 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr894 = inttoptr i64 %ctx893 to ptr, !dbg !292
  %fget895 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr894), !dbg !292
  %ctx896 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr897 = inttoptr i64 %ctx896 to ptr, !dbg !292
  %fget898 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr897), !dbg !292
  %ctx899 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr900 = inttoptr i64 %ctx899 to ptr, !dbg !292
  %fget901 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr900), !dbg !292
  %ctx902 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr903 = inttoptr i64 %ctx902 to ptr, !dbg !292
  %fget904 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr903), !dbg !292
  %ctx905 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr906 = inttoptr i64 %ctx905 to ptr, !dbg !292
  %fget907 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr906), !dbg !292
  %ctx908 = load i64, ptr %ctx, align 8, !dbg !292
  %xm.ptr909 = inttoptr i64 %ctx908 to ptr, !dbg !292
  %fget910 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr909), !dbg !292
  %a.ptr911 = inttoptr i64 %call865 to ptr, !dbg !292
  %call912 = call i64 @i64_to_typed_arg(i64 %fget889, i64 %idx892, ptr %a.ptr911, i64 %fget895, i64 %fget898, i64 %fget901, i64 %fget904, i64 %fget907, i64 %fget910), !dbg !292
  %call913 = call i64 @List.push(i64 %typed_args886, i64 %call912), !dbg !292
  br label %merge885, !dbg !292

else884:                                          ; preds = %and.merge876
  %typed_args914 = load i64, ptr %typed_args, align 8, !dbg !292
  %arg_vals915 = load i64, ptr %arg_vals, align 8, !dbg !292
  %ti916 = load i64, ptr %ti, align 8, !dbg !292
  %idx917 = call i64 @List.__index(i64 %arg_vals915, i64 %ti916), !dbg !292
  %call918 = call i64 @List.push(i64 %typed_args914, i64 %idx917), !dbg !292
  br label %merge885, !dbg !292

merge885:                                         ; preds = %else884, %then883
  %ifval919 = phi i64 [ %call913, %then883 ], [ %call918, %else884 ], !dbg !292
  br label %merge849, !dbg !292

or.rhs929:                                        ; preds = %for.end840
  %streq931 = call i64 @str_eq(i64 %call926, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !295
  br label %or.merge930, !dbg !295

or.merge930:                                      ; preds = %or.rhs929, %for.end840
  %or932 = phi i64 [ 1, %for.end840 ], [ %streq931, %or.rhs929 ], !dbg !295
  %cond933 = trunc i64 %or932 to i1, !dbg !295
  br i1 %cond933, label %then934, label %else935, !dbg !295

then934:                                          ; preds = %or.merge930
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !300
  br label %merge936, !dbg !300

else935:                                          ; preds = %or.merge930
  br label %merge936, !dbg !300

merge936:                                         ; preds = %else935, %then934
  %ifval937 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), %then934 ], [ 0, %else935 ], !dbg !300
  %ctx938 = load i64, ptr %ctx, align 8, !dbg !301
  %xm.ptr939 = inttoptr i64 %ctx938 to ptr, !dbg !301
  %fget940 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr939), !dbg !301
  %callee941 = load i64, ptr %callee, align 8, !dbg !301
  %typed_args942 = load i64, ptr %typed_args, align 8, !dbg !301
  %call_name943 = load ptr, ptr %call_name, align 8, !dbg !301
  %v.i64944 = ptrtoint ptr %call_name943 to i64, !dbg !301
  %a.ptr945 = inttoptr i64 %v.i64944 to ptr, !dbg !301
  %call946 = call i64 @vela_build_call(i64 %fget940, i64 %call829, i64 %callee941, i64 %typed_args942, ptr %a.ptr945), !dbg !301
  %raw = alloca i64, align 8, !dbg !301
  store i64 %call946, ptr %raw, align 8, !dbg !301
    #dbg_declare(ptr %raw, !93, !DIExpression(), !302)
  %streq947 = call i64 @str_eq(i64 %call926, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !301
  %or.l948 = trunc i64 %streq947 to i1, !dbg !301
  br i1 %or.l948, label %or.merge950, label %or.rhs949, !dbg !301

or.rhs949:                                        ; preds = %merge936
  %streq951 = call i64 @str_eq(i64 %call926, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !301
  br label %or.merge950, !dbg !301

or.merge950:                                      ; preds = %or.rhs949, %merge936
  %or952 = phi i64 [ 1, %merge936 ], [ %streq951, %or.rhs949 ], !dbg !301
  %cond953 = trunc i64 %or952 to i1, !dbg !301
  br i1 %cond953, label %then954, label %else955, !dbg !301

then954:                                          ; preds = %or.merge950
  %ctx957 = load i64, ptr %ctx, align 8, !dbg !303
  %xm.ptr958 = inttoptr i64 %ctx957 to ptr, !dbg !303
  %fget959 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr958), !dbg !303
  %call960 = call i64 @LLVMConstInt(i64 %fget959, i64 0, i64 0), !dbg !303
  ret i64 %call960, !dbg !303

else955:                                          ; preds = %or.merge950
  br label %merge956, !dbg !303

merge956:                                         ; preds = %else955
  %ctx961 = load i64, ptr %ctx, align 8, !dbg !288
  %xm.ptr962 = inttoptr i64 %ctx961 to ptr, !dbg !288
  %fget963 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr962), !dbg !288
  %ctx964 = load i64, ptr %ctx, align 8, !dbg !288
  %xm.ptr965 = inttoptr i64 %ctx964 to ptr, !dbg !288
  %fget966 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr965), !dbg !288
  %ctx967 = load i64, ptr %ctx, align 8, !dbg !288
  %xm.ptr968 = inttoptr i64 %ctx967 to ptr, !dbg !288
  %fget969 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr968), !dbg !288
  %a.ptr970 = inttoptr i64 %call926 to ptr, !dbg !288
  %call971 = call i64 @typed_result_to_i64(i64 %fget963, i64 %call946, ptr %a.ptr970, i64 %fget966, i64 %fget969), !dbg !288
  ret i64 %call971, !dbg !288

then977:                                          ; preds = %merge825
  %callee980 = load i64, ptr %callee, align 8, !dbg !304
  %call981 = call i64 @LLVMGlobalGetValueType(i64 %callee980), !dbg !304
  %actual_fn_ty = alloca i64, align 8, !dbg !304
  store i64 %call981, ptr %actual_fn_ty, align 8, !dbg !304
    #dbg_declare(ptr %actual_fn_ty, !94, !DIExpression(), !305)
  %ne982 = icmp ne i64 %call981, 0, !dbg !304
  %ne.i64983 = zext i1 %ne982 to i64, !dbg !304
  %cond984 = trunc i64 %ne.i64983 to i1, !dbg !304
  br i1 %cond984, label %then985, label %else986, !dbg !304

else978:                                          ; preds = %merge825
  br label %merge979, !dbg !281

merge979:                                         ; preds = %else978, %merge987
  %ifval994 = phi i64 [ 0, %merge987 ], [ 0, %else978 ], !dbg !281
  br label %merge789, !dbg !281

then985:                                          ; preds = %then977
  %ctx988 = load i64, ptr %ctx, align 8, !dbg !281
  %callee989 = load i64, ptr %callee, align 8, !dbg !281
  %arg_vals990 = load i64, ptr %arg_vals, align 8, !dbg !281
  %a.ptr991 = inttoptr i64 %ctx988 to ptr, !dbg !281
  %a.ptr992 = inttoptr i64 %arg_vals990 to ptr, !dbg !281
  %call993 = call i64 @call_with_actual_fn_type(ptr %a.ptr991, i64 %callee989, i64 %call981, ptr %a.ptr992, i64 %call761), !dbg !281
  ret i64 %call993, !dbg !281

else986:                                          ; preds = %then977
  br label %merge987, !dbg !281

merge987:                                         ; preds = %else986
  br label %merge979, !dbg !281
}

declare i64 @CodegenCtx.__field_get_test_mode(i64)

declare i64 @try_rewrite_test_assert(i64, i64)

declare i64 @CallExpr.__field_get_func(i64)

declare i64 @Expr.Field()

declare i64 @FieldExpr.__field_get_field(i64)

declare i64 @FieldExpr.__field_get_x(i64)

declare i64 @Expr.Ident()

declare i64 @IdentExpr.__field_get_name(i64)

declare i64 @CodegenCtx.lookup_enum_tag(i64, i64, i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @List.len(i64)

declare i64 @CodegenCtx.lookup_enum_llvm_type(i64, i64)

define i64 @get_or_declare_fn(ptr %0, ptr %1, i64 %2) !dbg !306 {
entry:
  %ctx = alloca ptr, align 8, !dbg !309
  store ptr %0, ptr %ctx, align 8, !dbg !309
  %name = alloca ptr, align 8, !dbg !309
  store ptr %1, ptr %name, align 8, !dbg !309
  %arg_count = alloca i64, align 8, !dbg !309
  store i64 %2, ptr %arg_count, align 8, !dbg !309
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !314
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !314
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !314
  %name2 = load ptr, ptr %name, align 8, !dbg !314
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !314
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !314
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr %a.ptr), !dbg !314
  %existing = alloca i64, align 8, !dbg !314
  store i64 %call, ptr %existing, align 8, !dbg !314
    #dbg_declare(ptr %existing, !308, !DIExpression(), !315)
  %ne = icmp ne i64 %call, 0, !dbg !314
  %ne.i64 = zext i1 %ne to i64, !dbg !314
  %cond = trunc i64 %ne.i64 to i1, !dbg !314
  br i1 %cond, label %then, label %else, !dbg !314

then:                                             ; preds = %entry
  ret i64 %call, !dbg !316

else:                                             ; preds = %entry
  br label %merge, !dbg !316

merge:                                            ; preds = %else
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !317
  %name4 = load ptr, ptr %name, align 8, !dbg !317
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !317
  %arg_count6 = load i64, ptr %arg_count, align 8, !dbg !317
  %a.ptr7 = inttoptr i64 %ctx3 to ptr, !dbg !317
  %a.ptr8 = inttoptr i64 %v.i645 to ptr, !dbg !317
  %call9 = call i64 @auto_declare_fn(ptr %a.ptr7, ptr %a.ptr8, i64 %arg_count6), !dbg !317
  ret i64 %call9, !dbg !317
}

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @List.new()

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @CodegenCtx.__field_get_module(i64)

define i64 @codegen_call_with_fn(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !318 {
entry:
  %ctx = alloca ptr, align 8, !dbg !284
  store ptr %0, ptr %ctx, align 8, !dbg !284
  %fn_val = alloca i64, align 8, !dbg !284
  store i64 %1, ptr %fn_val, align 8, !dbg !284
  %fn_name = alloca ptr, align 8, !dbg !284
  store ptr %2, ptr %fn_name, align 8, !dbg !284
  %e = alloca ptr, align 8, !dbg !284
  store ptr %3, ptr %e, align 8, !dbg !284
  %e1 = load i64, ptr %e, align 8, !dbg !333
  %xm.ptr = inttoptr i64 %e1 to ptr, !dbg !333
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !333
  %args = alloca i64, align 8, !dbg !333
  store i64 %fget, ptr %args, align 8, !dbg !333
    #dbg_declare(ptr %args, !320, !DIExpression(), !334)
  %call = call i64 @List.len(i64 %fget), !dbg !335
  %arg_count = alloca i64, align 8, !dbg !335
  store i64 %call, ptr %arg_count, align 8, !dbg !335
    #dbg_declare(ptr %arg_count, !321, !DIExpression(), !336)
  %arg_vals = alloca i64, align 8, !dbg !337
  %call2 = call i64 @List.new(), !dbg !337
  store i64 %call2, ptr %arg_vals, align 8, !dbg !337
    #dbg_declare(ptr %arg_vals, !322, !DIExpression(), !338)
  %ai = alloca i64, align 8, !dbg !339
  store i64 0, ptr %ai, align 8, !dbg !339
  br label %for.cond, !dbg !339

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ai, align 8, !dbg !339
  %cmp = icmp slt i64 %i, %call, !dbg !339
  br i1 %cmp, label %for.body, label %for.end, !dbg !339

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !340
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !340
  %ai4 = load i64, ptr %ai, align 8, !dbg !340
  %idx = call i64 @List.__index(i64 %fget, i64 %ai4), !dbg !340
  %call5 = call i64 @codegen_expr(i64 %ctx3, i64 %idx), !dbg !340
  store i64 %call5, ptr %arg_val, align 8, !dbg !340
    #dbg_declare(ptr %arg_val, !323, !DIExpression(), !341)
  %arg_val6 = load i64, ptr %arg_val, align 8, !dbg !340
  %eq = icmp eq i64 %arg_val6, 0, !dbg !340
  %eq.i64 = zext i1 %eq to i64, !dbg !340
  %cond = trunc i64 %eq.i64 to i1, !dbg !340
  br i1 %cond, label %then, label %else, !dbg !340

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ai, align 8, !dbg !342
  %i.next = add i64 %i.cur, 1, !dbg !342
  store i64 %i.next, ptr %ai, align 8, !dbg !342
  br label %for.cond, !dbg !342

for.end:                                          ; preds = %for.cond
  %call14 = call i64 @abi_is_typed(), !dbg !342
  %ne = icmp ne i64 %call14, 0, !dbg !342
  %ne.i64 = zext i1 %ne to i64, !dbg !342
  %and.l = trunc i64 %ne.i64 to i1, !dbg !342
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !342

then:                                             ; preds = %for.body
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !342
  %xm.ptr8 = inttoptr i64 %ctx7 to ptr, !dbg !342
  %fget9 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr8), !dbg !342
  %call10 = call i64 @LLVMConstInt(i64 %fget9, i64 0, i64 0), !dbg !342
  store i64 %call10, ptr %arg_val, align 8, !dbg !342
  br label %merge, !dbg !342

else:                                             ; preds = %for.body
  br label %merge, !dbg !342

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call10, %then ], [ 0, %else ], !dbg !342
  %arg_vals11 = load i64, ptr %arg_vals, align 8, !dbg !342
  %arg_val12 = load i64, ptr %arg_val, align 8, !dbg !342
  %call13 = call i64 @List.push(i64 %arg_vals11, i64 %arg_val12), !dbg !342
  br label %for.inc, !dbg !342

and.rhs:                                          ; preds = %for.end
  %fn_name15 = load ptr, ptr %fn_name, align 8, !dbg !342
  %v.i64 = ptrtoint ptr %fn_name15 to i64, !dbg !342
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !342
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !342
  %strne = zext i1 %strne.cmp to i64, !dbg !342
  %and.r = trunc i64 %strne to i1, !dbg !342
  br label %and.merge, !dbg !342

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !342
  %cond16 = trunc i64 %and to i1, !dbg !342
  br i1 %cond16, label %then17, label %else18, !dbg !342

then17:                                           ; preds = %and.merge
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !343
  %fn_name21 = load ptr, ptr %fn_name, align 8, !dbg !343
  %v.i6422 = ptrtoint ptr %fn_name21 to i64, !dbg !343
  %call23 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx20, i64 %v.i6422), !dbg !343
  %typed_fn_ty = alloca i64, align 8, !dbg !343
  store i64 %call23, ptr %typed_fn_ty, align 8, !dbg !343
    #dbg_declare(ptr %typed_fn_ty, !324, !DIExpression(), !344)
  %ne24 = icmp ne i64 %call23, 0, !dbg !343
  %ne.i6425 = zext i1 %ne24 to i64, !dbg !343
  %cond26 = trunc i64 %ne.i6425 to i1, !dbg !343
  br i1 %cond26, label %then27, label %else28, !dbg !343

else18:                                           ; preds = %and.merge
  br label %merge19, !dbg !345

merge19:                                          ; preds = %else18, %merge167
  %ifval183 = phi i64 [ %ifval182, %merge167 ], [ 0, %else18 ], !dbg !345
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !346
  %xm.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !346
  %fget186 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr185), !dbg !346
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !346
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !346
  %fget189 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr188), !dbg !346
  %call190 = call i64 @vela_make_fn_type_i64(i64 %fget186, i64 %fget189, i64 %call, i64 0), !dbg !346
  %fn_ty = alloca i64, align 8, !dbg !346
  store i64 %call190, ptr %fn_ty, align 8, !dbg !346
    #dbg_declare(ptr %fn_ty, !332, !DIExpression(), !347)
  %ctx191 = load i64, ptr %ctx, align 8, !dbg !348
  %xm.ptr192 = inttoptr i64 %ctx191 to ptr, !dbg !348
  %fget193 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr192), !dbg !348
  %fn_val194 = load i64, ptr %fn_val, align 8, !dbg !348
  %arg_vals195 = load i64, ptr %arg_vals, align 8, !dbg !348
  %call196 = call i64 @vela_build_call(i64 %fget193, i64 %call190, i64 %fn_val194, i64 %arg_vals195, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !348
  ret i64 %call196, !dbg !348

then27:                                           ; preds = %then17
  %typed_args = alloca i64, align 8, !dbg !349
  %call30 = call i64 @List.new(), !dbg !349
  store i64 %call30, ptr %typed_args, align 8, !dbg !349
    #dbg_declare(ptr %typed_args, !325, !DIExpression(), !350)
  %ti = alloca i64, align 8, !dbg !351
  store i64 0, ptr %ti, align 8, !dbg !351
  br label %for.cond31, !dbg !351

else28:                                           ; preds = %then17
  br label %merge29, !dbg !352

merge29:                                          ; preds = %else28
  %fn_val161 = load i64, ptr %fn_val, align 8, !dbg !352
  %ne162 = icmp ne i64 %fn_val161, 0, !dbg !352
  %ne.i64163 = zext i1 %ne162 to i64, !dbg !352
  %cond164 = trunc i64 %ne.i64163 to i1, !dbg !352
  br i1 %cond164, label %then165, label %else166, !dbg !352

for.cond31:                                       ; preds = %for.inc33, %then27
  %i35 = load i64, ptr %ti, align 8, !dbg !351
  %cmp36 = icmp slt i64 %i35, %call, !dbg !351
  br i1 %cmp36, label %for.body32, label %for.end34, !dbg !351

for.body32:                                       ; preds = %for.cond31
  %ti37 = load i64, ptr %ti, align 8, !dbg !351
  %ge = icmp sge i64 %ti37, 10, !dbg !351
  %ge.i64 = zext i1 %ge to i64, !dbg !351
  %cond38 = trunc i64 %ge.i64 to i1, !dbg !351
  br i1 %cond38, label %then39, label %else40, !dbg !351

for.inc33:                                        ; preds = %merge41
  %i.cur114 = load i64, ptr %ti, align 8, !dbg !353
  %i.next115 = add i64 %i.cur114, 1, !dbg !353
  store i64 %i.next115, ptr %ti, align 8, !dbg !353
  br label %for.cond31, !dbg !353

for.end34:                                        ; preds = %for.cond31
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !354
  %fn_name117 = load ptr, ptr %fn_name, align 8, !dbg !354
  %v.i64118 = ptrtoint ptr %fn_name117 to i64, !dbg !354
  %call119 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx116, i64 %v.i64118), !dbg !354
  %ret_type = alloca i64, align 8, !dbg !354
  store i64 %call119, ptr %ret_type, align 8, !dbg !354
    #dbg_declare(ptr %ret_type, !328, !DIExpression(), !355)
  %call_name = alloca ptr, align 8, !dbg !356
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !356
    #dbg_declare(ptr %call_name, !329, !DIExpression(), !357)
  %streq120 = call i64 @str_eq(i64 %call119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !356
  %or.l = trunc i64 %streq120 to i1, !dbg !356
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !356

then39:                                           ; preds = %for.body32
  %typed_args42 = load i64, ptr %typed_args, align 8, !dbg !351
  %arg_vals43 = load i64, ptr %arg_vals, align 8, !dbg !351
  %ti44 = load i64, ptr %ti, align 8, !dbg !351
  %idx45 = call i64 @List.__index(i64 %arg_vals43, i64 %ti44), !dbg !351
  %call46 = call i64 @List.push(i64 %typed_args42, i64 %idx45), !dbg !351
  br label %merge41, !dbg !351

else40:                                           ; preds = %for.body32
  %fn_name47 = load ptr, ptr %fn_name, align 8, !dbg !358
  %v.i6448 = ptrtoint ptr %fn_name47 to i64, !dbg !358
  %ti49 = load i64, ptr %ti, align 8, !dbg !358
  %call50 = call ptr @digit_str(i64 %ti49), !dbg !358
  %r.i64 = ptrtoint ptr %call50 to i64, !dbg !358
  %a.ptr = inttoptr i64 %v.i6448 to ptr, !dbg !358
  %a.ptr51 = inttoptr i64 %r.i64 to ptr, !dbg !358
  %call52 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), ptr %a.ptr51), !dbg !358
  %r.i6453 = ptrtoint ptr %call52 to i64, !dbg !358
  %pkey = alloca i64, align 8, !dbg !358
  store i64 %r.i6453, ptr %pkey, align 8, !dbg !358
    #dbg_declare(ptr %pkey, !326, !DIExpression(), !359)
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !353
  %call55 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx54, i64 %r.i6453), !dbg !353
  %ptype = alloca i64, align 8, !dbg !353
  store i64 %call55, ptr %ptype, align 8, !dbg !353
    #dbg_declare(ptr %ptype, !327, !DIExpression(), !360)
  %streq56 = call i64 @str_eq(i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !353
  %strne.cmp57 = icmp eq i64 %streq56, 0, !dbg !353
  %strne58 = zext i1 %strne.cmp57 to i64, !dbg !353
  %and.l59 = trunc i64 %strne58 to i1, !dbg !353
  br i1 %and.l59, label %and.rhs60, label %and.merge61, !dbg !353

merge41:                                          ; preds = %merge78, %then39
  %ifval113 = phi i64 [ %call46, %then39 ], [ %ifval112, %merge78 ], !dbg !353
  br label %for.inc33, !dbg !353

and.rhs60:                                        ; preds = %else40
  %streq62 = call i64 @str_eq(i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !353
  %strne.cmp63 = icmp eq i64 %streq62, 0, !dbg !353
  %strne64 = zext i1 %strne.cmp63 to i64, !dbg !353
  %and.r65 = trunc i64 %strne64 to i1, !dbg !353
  br label %and.merge61, !dbg !353

and.merge61:                                      ; preds = %and.rhs60, %else40
  %and66 = phi i64 [ 0, %else40 ], [ %strne64, %and.rhs60 ], !dbg !353
  %and.l67 = trunc i64 %and66 to i1, !dbg !353
  br i1 %and.l67, label %and.rhs68, label %and.merge69, !dbg !353

and.rhs68:                                        ; preds = %and.merge61
  %streq70 = call i64 @str_eq(i64 %call55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !353
  %strne.cmp71 = icmp eq i64 %streq70, 0, !dbg !353
  %strne72 = zext i1 %strne.cmp71 to i64, !dbg !353
  %and.r73 = trunc i64 %strne72 to i1, !dbg !353
  br label %and.merge69, !dbg !353

and.merge69:                                      ; preds = %and.rhs68, %and.merge61
  %and74 = phi i64 [ 0, %and.merge61 ], [ %strne72, %and.rhs68 ], !dbg !353
  %cond75 = trunc i64 %and74 to i1, !dbg !353
  br i1 %cond75, label %then76, label %else77, !dbg !353

then76:                                           ; preds = %and.merge69
  %typed_args79 = load i64, ptr %typed_args, align 8, !dbg !353
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !353
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !353
  %arg_vals83 = load i64, ptr %arg_vals, align 8, !dbg !353
  %ti84 = load i64, ptr %ti, align 8, !dbg !353
  %idx85 = call i64 @List.__index(i64 %arg_vals83, i64 %ti84), !dbg !353
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !353
  %fget88 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr87), !dbg !353
  %ctx89 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr90 = inttoptr i64 %ctx89 to ptr, !dbg !353
  %fget91 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr90), !dbg !353
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !353
  %fget94 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr93), !dbg !353
  %ctx95 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr96 = inttoptr i64 %ctx95 to ptr, !dbg !353
  %fget97 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr96), !dbg !353
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !353
  %fget100 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr99), !dbg !353
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !353
  %fget103 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr102), !dbg !353
  %a.ptr104 = inttoptr i64 %call55 to ptr, !dbg !353
  %call105 = call i64 @i64_to_typed_arg(i64 %fget82, i64 %idx85, ptr %a.ptr104, i64 %fget88, i64 %fget91, i64 %fget94, i64 %fget97, i64 %fget100, i64 %fget103), !dbg !353
  %call106 = call i64 @List.push(i64 %typed_args79, i64 %call105), !dbg !353
  br label %merge78, !dbg !353

else77:                                           ; preds = %and.merge69
  %typed_args107 = load i64, ptr %typed_args, align 8, !dbg !353
  %arg_vals108 = load i64, ptr %arg_vals, align 8, !dbg !353
  %ti109 = load i64, ptr %ti, align 8, !dbg !353
  %idx110 = call i64 @List.__index(i64 %arg_vals108, i64 %ti109), !dbg !353
  %call111 = call i64 @List.push(i64 %typed_args107, i64 %idx110), !dbg !353
  br label %merge78, !dbg !353

merge78:                                          ; preds = %else77, %then76
  %ifval112 = phi i64 [ %call106, %then76 ], [ %call111, %else77 ], !dbg !353
  br label %merge41, !dbg !353

or.rhs:                                           ; preds = %for.end34
  %streq121 = call i64 @str_eq(i64 %call119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !356
  br label %or.merge, !dbg !356

or.merge:                                         ; preds = %or.rhs, %for.end34
  %or = phi i64 [ 1, %for.end34 ], [ %streq121, %or.rhs ], !dbg !356
  %cond122 = trunc i64 %or to i1, !dbg !356
  br i1 %cond122, label %then123, label %else124, !dbg !356

then123:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !361
  br label %merge125, !dbg !361

else124:                                          ; preds = %or.merge
  br label %merge125, !dbg !361

merge125:                                         ; preds = %else124, %then123
  %ifval126 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), %then123 ], [ 0, %else124 ], !dbg !361
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !362
  %xm.ptr128 = inttoptr i64 %ctx127 to ptr, !dbg !362
  %fget129 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr128), !dbg !362
  %fn_val130 = load i64, ptr %fn_val, align 8, !dbg !362
  %typed_args131 = load i64, ptr %typed_args, align 8, !dbg !362
  %call_name132 = load ptr, ptr %call_name, align 8, !dbg !362
  %v.i64133 = ptrtoint ptr %call_name132 to i64, !dbg !362
  %a.ptr134 = inttoptr i64 %v.i64133 to ptr, !dbg !362
  %call135 = call i64 @vela_build_call(i64 %fget129, i64 %call23, i64 %fn_val130, i64 %typed_args131, ptr %a.ptr134), !dbg !362
  %raw = alloca i64, align 8, !dbg !362
  store i64 %call135, ptr %raw, align 8, !dbg !362
    #dbg_declare(ptr %raw, !330, !DIExpression(), !363)
  %streq136 = call i64 @str_eq(i64 %call119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !362
  %or.l137 = trunc i64 %streq136 to i1, !dbg !362
  br i1 %or.l137, label %or.merge139, label %or.rhs138, !dbg !362

or.rhs138:                                        ; preds = %merge125
  %streq140 = call i64 @str_eq(i64 %call119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !362
  br label %or.merge139, !dbg !362

or.merge139:                                      ; preds = %or.rhs138, %merge125
  %or141 = phi i64 [ 1, %merge125 ], [ %streq140, %or.rhs138 ], !dbg !362
  %cond142 = trunc i64 %or141 to i1, !dbg !362
  br i1 %cond142, label %then143, label %else144, !dbg !362

then143:                                          ; preds = %or.merge139
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !364
  %xm.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !364
  %fget148 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr147), !dbg !364
  %call149 = call i64 @LLVMConstInt(i64 %fget148, i64 0, i64 0), !dbg !364
  ret i64 %call149, !dbg !364

else144:                                          ; preds = %or.merge139
  br label %merge145, !dbg !364

merge145:                                         ; preds = %else144
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !352
  %xm.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !352
  %fget152 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr151), !dbg !352
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !352
  %xm.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !352
  %fget155 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr154), !dbg !352
  %ctx156 = load i64, ptr %ctx, align 8, !dbg !352
  %xm.ptr157 = inttoptr i64 %ctx156 to ptr, !dbg !352
  %fget158 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr157), !dbg !352
  %a.ptr159 = inttoptr i64 %call119 to ptr, !dbg !352
  %call160 = call i64 @typed_result_to_i64(i64 %fget152, i64 %call135, ptr %a.ptr159, i64 %fget155, i64 %fget158), !dbg !352
  ret i64 %call160, !dbg !352

then165:                                          ; preds = %merge29
  %fn_val168 = load i64, ptr %fn_val, align 8, !dbg !365
  %call169 = call i64 @LLVMGlobalGetValueType(i64 %fn_val168), !dbg !365
  %actual_fn_ty = alloca i64, align 8, !dbg !365
  store i64 %call169, ptr %actual_fn_ty, align 8, !dbg !365
    #dbg_declare(ptr %actual_fn_ty, !331, !DIExpression(), !366)
  %ne170 = icmp ne i64 %call169, 0, !dbg !365
  %ne.i64171 = zext i1 %ne170 to i64, !dbg !365
  %cond172 = trunc i64 %ne.i64171 to i1, !dbg !365
  br i1 %cond172, label %then173, label %else174, !dbg !365

else166:                                          ; preds = %merge29
  br label %merge167, !dbg !345

merge167:                                         ; preds = %else166, %merge175
  %ifval182 = phi i64 [ 0, %merge175 ], [ 0, %else166 ], !dbg !345
  br label %merge19, !dbg !345

then173:                                          ; preds = %then165
  %ctx176 = load i64, ptr %ctx, align 8, !dbg !345
  %fn_val177 = load i64, ptr %fn_val, align 8, !dbg !345
  %arg_vals178 = load i64, ptr %arg_vals, align 8, !dbg !345
  %a.ptr179 = inttoptr i64 %ctx176 to ptr, !dbg !345
  %a.ptr180 = inttoptr i64 %arg_vals178 to ptr, !dbg !345
  %call181 = call i64 @call_with_actual_fn_type(ptr %a.ptr179, i64 %fn_val177, i64 %call169, ptr %a.ptr180, i64 %call), !dbg !345
  ret i64 %call181, !dbg !345

else174:                                          ; preds = %then165
  br label %merge175, !dbg !345

merge175:                                         ; preds = %else174
  br label %merge167, !dbg !345
}

declare i64 @__expr_str_eq(i64, i64)

declare i64 @CodegenCtx.lookup_sym_type(i64, i64)

define i64 @codegen_method_call(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !367 {
entry:
  %ctx = alloca ptr, align 8, !dbg !384
  store ptr %0, ptr %ctx, align 8, !dbg !384
  %fn_val = alloca i64, align 8, !dbg !384
  store i64 %1, ptr %fn_val, align 8, !dbg !384
  %fn_name = alloca ptr, align 8, !dbg !384
  store ptr %2, ptr %fn_name, align 8, !dbg !384
  %recv_id = alloca ptr, align 8, !dbg !384
  store ptr %3, ptr %recv_id, align 8, !dbg !384
  %e = alloca ptr, align 8, !dbg !384
  store ptr %4, ptr %e, align 8, !dbg !384
  %arg_vals = alloca i64, align 8, !dbg !392
  %call = call i64 @List.new(), !dbg !392
  store i64 %call, ptr %arg_vals, align 8, !dbg !392
    #dbg_declare(ptr %arg_vals, !369, !DIExpression(), !393)
  %recv_val = alloca i64, align 8, !dbg !394
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !394
  %recv_id2 = load i64, ptr %recv_id, align 8, !dbg !394
  %call3 = call i64 @codegen_ident(i64 %ctx1, i64 %recv_id2), !dbg !394
  store i64 %call3, ptr %recv_val, align 8, !dbg !394
    #dbg_declare(ptr %recv_val, !370, !DIExpression(), !395)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !394
  %eq = icmp eq i64 %recv_val4, 0, !dbg !394
  %eq.i64 = zext i1 %eq to i64, !dbg !394
  %cond = trunc i64 %eq.i64 to i1, !dbg !394
  br i1 %cond, label %then, label %else, !dbg !394

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !396
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !396
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !396
  %call6 = call i64 @LLVMConstInt(i64 %fget, i64 0, i64 0), !dbg !396
  store i64 %call6, ptr %recv_val, align 8, !dbg !396
  br label %merge, !dbg !396

else:                                             ; preds = %entry
  br label %merge, !dbg !396

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !396
  %arg_vals7 = load i64, ptr %arg_vals, align 8, !dbg !396
  %recv_val8 = load i64, ptr %recv_val, align 8, !dbg !396
  %call9 = call i64 @List.push(i64 %arg_vals7, i64 %recv_val8), !dbg !396
  %e10 = load i64, ptr %e, align 8, !dbg !397
  %xm.ptr11 = inttoptr i64 %e10 to ptr, !dbg !397
  %fget12 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr11), !dbg !397
  %args = alloca i64, align 8, !dbg !397
  store i64 %fget12, ptr %args, align 8, !dbg !397
    #dbg_declare(ptr %args, !371, !DIExpression(), !398)
  %call13 = call i64 @List.len(i64 %fget12), !dbg !399
  %arg_count = alloca i64, align 8, !dbg !399
  store i64 %call13, ptr %arg_count, align 8, !dbg !399
    #dbg_declare(ptr %arg_count, !372, !DIExpression(), !400)
  %ai = alloca i64, align 8, !dbg !401
  store i64 0, ptr %ai, align 8, !dbg !401
  br label %for.cond, !dbg !401

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !401
  %cmp = icmp slt i64 %i, %call13, !dbg !401
  br i1 %cmp, label %for.body, label %for.end, !dbg !401

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !402
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !402
  %ai15 = load i64, ptr %ai, align 8, !dbg !402
  %idx = call i64 @List.__index(i64 %fget12, i64 %ai15), !dbg !402
  %call16 = call i64 @codegen_expr(i64 %ctx14, i64 %idx), !dbg !402
  store i64 %call16, ptr %arg_val, align 8, !dbg !402
    #dbg_declare(ptr %arg_val, !373, !DIExpression(), !403)
  %arg_val17 = load i64, ptr %arg_val, align 8, !dbg !402
  %eq18 = icmp eq i64 %arg_val17, 0, !dbg !402
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !402
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !402
  br i1 %cond20, label %then21, label %else22, !dbg !402

for.inc:                                          ; preds = %merge23
  %i.cur = load i64, ptr %ai, align 8, !dbg !404
  %i.next = add i64 %i.cur, 1, !dbg !404
  store i64 %i.next, ptr %ai, align 8, !dbg !404
  br label %for.cond, !dbg !404

for.end:                                          ; preds = %for.cond
  %add = add i64 %call13, 1, !dbg !405
  %total = alloca i64, align 8, !dbg !405
  store i64 %add, ptr %total, align 8, !dbg !405
    #dbg_declare(ptr %total, !374, !DIExpression(), !406)
  %call32 = call i64 @abi_is_typed(), !dbg !405
  %ne = icmp ne i64 %call32, 0, !dbg !405
  %ne.i64 = zext i1 %ne to i64, !dbg !405
  %and.l = trunc i64 %ne.i64 to i1, !dbg !405
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !405

then21:                                           ; preds = %for.body
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !404
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !404
  %fget26 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr25), !dbg !404
  %call27 = call i64 @LLVMConstInt(i64 %fget26, i64 0, i64 0), !dbg !404
  store i64 %call27, ptr %arg_val, align 8, !dbg !404
  br label %merge23, !dbg !404

else22:                                           ; preds = %for.body
  br label %merge23, !dbg !404

merge23:                                          ; preds = %else22, %then21
  %ifval28 = phi i64 [ %call27, %then21 ], [ 0, %else22 ], !dbg !404
  %arg_vals29 = load i64, ptr %arg_vals, align 8, !dbg !404
  %arg_val30 = load i64, ptr %arg_val, align 8, !dbg !404
  %call31 = call i64 @List.push(i64 %arg_vals29, i64 %arg_val30), !dbg !404
  br label %for.inc, !dbg !404

and.rhs:                                          ; preds = %for.end
  %fn_name33 = load ptr, ptr %fn_name, align 8, !dbg !405
  %v.i64 = ptrtoint ptr %fn_name33 to i64, !dbg !405
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !405
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !405
  %strne = zext i1 %strne.cmp to i64, !dbg !405
  %and.r = trunc i64 %strne to i1, !dbg !405
  br label %and.merge, !dbg !405

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !405
  %cond34 = trunc i64 %and to i1, !dbg !405
  br i1 %cond34, label %then35, label %else36, !dbg !405

then35:                                           ; preds = %and.merge
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !407
  %fn_name39 = load ptr, ptr %fn_name, align 8, !dbg !407
  %v.i6440 = ptrtoint ptr %fn_name39 to i64, !dbg !407
  %call41 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx38, i64 %v.i6440), !dbg !407
  %typed_fn_ty = alloca i64, align 8, !dbg !407
  store i64 %call41, ptr %typed_fn_ty, align 8, !dbg !407
    #dbg_declare(ptr %typed_fn_ty, !375, !DIExpression(), !408)
  %ne42 = icmp ne i64 %call41, 0, !dbg !407
  %ne.i6443 = zext i1 %ne42 to i64, !dbg !407
  %cond44 = trunc i64 %ne.i6443 to i1, !dbg !407
  br i1 %cond44, label %then45, label %else46, !dbg !407

else36:                                           ; preds = %and.merge
  br label %merge37, !dbg !409

merge37:                                          ; preds = %else36, %merge185
  %ifval201 = phi i64 [ %ifval200, %merge185 ], [ 0, %else36 ], !dbg !409
  %ctx202 = load i64, ptr %ctx, align 8, !dbg !410
  %xm.ptr203 = inttoptr i64 %ctx202 to ptr, !dbg !410
  %fget204 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr203), !dbg !410
  %ctx205 = load i64, ptr %ctx, align 8, !dbg !410
  %xm.ptr206 = inttoptr i64 %ctx205 to ptr, !dbg !410
  %fget207 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr206), !dbg !410
  %call208 = call i64 @vela_make_fn_type_i64(i64 %fget204, i64 %fget207, i64 %add, i64 0), !dbg !410
  %fn_ty = alloca i64, align 8, !dbg !410
  store i64 %call208, ptr %fn_ty, align 8, !dbg !410
    #dbg_declare(ptr %fn_ty, !383, !DIExpression(), !411)
  %ctx209 = load i64, ptr %ctx, align 8, !dbg !412
  %xm.ptr210 = inttoptr i64 %ctx209 to ptr, !dbg !412
  %fget211 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr210), !dbg !412
  %fn_val212 = load i64, ptr %fn_val, align 8, !dbg !412
  %arg_vals213 = load i64, ptr %arg_vals, align 8, !dbg !412
  %call214 = call i64 @vela_build_call(i64 %fget211, i64 %call208, i64 %fn_val212, i64 %arg_vals213, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !412
  ret i64 %call214, !dbg !412

then45:                                           ; preds = %then35
  %typed_args = alloca i64, align 8, !dbg !413
  %call48 = call i64 @List.new(), !dbg !413
  store i64 %call48, ptr %typed_args, align 8, !dbg !413
    #dbg_declare(ptr %typed_args, !376, !DIExpression(), !414)
  %ti = alloca i64, align 8, !dbg !415
  store i64 0, ptr %ti, align 8, !dbg !415
  br label %for.cond49, !dbg !415

else46:                                           ; preds = %then35
  br label %merge47, !dbg !416

merge47:                                          ; preds = %else46
  %fn_val179 = load i64, ptr %fn_val, align 8, !dbg !416
  %ne180 = icmp ne i64 %fn_val179, 0, !dbg !416
  %ne.i64181 = zext i1 %ne180 to i64, !dbg !416
  %cond182 = trunc i64 %ne.i64181 to i1, !dbg !416
  br i1 %cond182, label %then183, label %else184, !dbg !416

for.cond49:                                       ; preds = %for.inc51, %then45
  %i53 = load i64, ptr %ti, align 8, !dbg !415
  %cmp54 = icmp slt i64 %i53, %add, !dbg !415
  br i1 %cmp54, label %for.body50, label %for.end52, !dbg !415

for.body50:                                       ; preds = %for.cond49
  %ti55 = load i64, ptr %ti, align 8, !dbg !415
  %ge = icmp sge i64 %ti55, 10, !dbg !415
  %ge.i64 = zext i1 %ge to i64, !dbg !415
  %cond56 = trunc i64 %ge.i64 to i1, !dbg !415
  br i1 %cond56, label %then57, label %else58, !dbg !415

for.inc51:                                        ; preds = %merge59
  %i.cur132 = load i64, ptr %ti, align 8, !dbg !417
  %i.next133 = add i64 %i.cur132, 1, !dbg !417
  store i64 %i.next133, ptr %ti, align 8, !dbg !417
  br label %for.cond49, !dbg !417

for.end52:                                        ; preds = %for.cond49
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !418
  %fn_name135 = load ptr, ptr %fn_name, align 8, !dbg !418
  %v.i64136 = ptrtoint ptr %fn_name135 to i64, !dbg !418
  %call137 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx134, i64 %v.i64136), !dbg !418
  %ret_type = alloca i64, align 8, !dbg !418
  store i64 %call137, ptr %ret_type, align 8, !dbg !418
    #dbg_declare(ptr %ret_type, !379, !DIExpression(), !419)
  %call_name = alloca ptr, align 8, !dbg !420
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !420
    #dbg_declare(ptr %call_name, !380, !DIExpression(), !421)
  %streq138 = call i64 @str_eq(i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !420
  %or.l = trunc i64 %streq138 to i1, !dbg !420
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !420

then57:                                           ; preds = %for.body50
  %typed_args60 = load i64, ptr %typed_args, align 8, !dbg !415
  %arg_vals61 = load i64, ptr %arg_vals, align 8, !dbg !415
  %ti62 = load i64, ptr %ti, align 8, !dbg !415
  %idx63 = call i64 @List.__index(i64 %arg_vals61, i64 %ti62), !dbg !415
  %call64 = call i64 @List.push(i64 %typed_args60, i64 %idx63), !dbg !415
  br label %merge59, !dbg !415

else58:                                           ; preds = %for.body50
  %fn_name65 = load ptr, ptr %fn_name, align 8, !dbg !422
  %v.i6466 = ptrtoint ptr %fn_name65 to i64, !dbg !422
  %ti67 = load i64, ptr %ti, align 8, !dbg !422
  %call68 = call ptr @digit_str(i64 %ti67), !dbg !422
  %r.i64 = ptrtoint ptr %call68 to i64, !dbg !422
  %a.ptr = inttoptr i64 %v.i6466 to ptr, !dbg !422
  %a.ptr69 = inttoptr i64 %r.i64 to ptr, !dbg !422
  %call70 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), ptr %a.ptr69), !dbg !422
  %r.i6471 = ptrtoint ptr %call70 to i64, !dbg !422
  %pkey = alloca i64, align 8, !dbg !422
  store i64 %r.i6471, ptr %pkey, align 8, !dbg !422
    #dbg_declare(ptr %pkey, !377, !DIExpression(), !423)
  %ctx72 = load i64, ptr %ctx, align 8, !dbg !417
  %call73 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx72, i64 %r.i6471), !dbg !417
  %ptype = alloca i64, align 8, !dbg !417
  store i64 %call73, ptr %ptype, align 8, !dbg !417
    #dbg_declare(ptr %ptype, !378, !DIExpression(), !424)
  %streq74 = call i64 @str_eq(i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !417
  %strne.cmp75 = icmp eq i64 %streq74, 0, !dbg !417
  %strne76 = zext i1 %strne.cmp75 to i64, !dbg !417
  %and.l77 = trunc i64 %strne76 to i1, !dbg !417
  br i1 %and.l77, label %and.rhs78, label %and.merge79, !dbg !417

merge59:                                          ; preds = %merge96, %then57
  %ifval131 = phi i64 [ %call64, %then57 ], [ %ifval130, %merge96 ], !dbg !417
  br label %for.inc51, !dbg !417

and.rhs78:                                        ; preds = %else58
  %streq80 = call i64 @str_eq(i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !417
  %strne.cmp81 = icmp eq i64 %streq80, 0, !dbg !417
  %strne82 = zext i1 %strne.cmp81 to i64, !dbg !417
  %and.r83 = trunc i64 %strne82 to i1, !dbg !417
  br label %and.merge79, !dbg !417

and.merge79:                                      ; preds = %and.rhs78, %else58
  %and84 = phi i64 [ 0, %else58 ], [ %strne82, %and.rhs78 ], !dbg !417
  %and.l85 = trunc i64 %and84 to i1, !dbg !417
  br i1 %and.l85, label %and.rhs86, label %and.merge87, !dbg !417

and.rhs86:                                        ; preds = %and.merge79
  %streq88 = call i64 @str_eq(i64 %call73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !417
  %strne.cmp89 = icmp eq i64 %streq88, 0, !dbg !417
  %strne90 = zext i1 %strne.cmp89 to i64, !dbg !417
  %and.r91 = trunc i64 %strne90 to i1, !dbg !417
  br label %and.merge87, !dbg !417

and.merge87:                                      ; preds = %and.rhs86, %and.merge79
  %and92 = phi i64 [ 0, %and.merge79 ], [ %strne90, %and.rhs86 ], !dbg !417
  %cond93 = trunc i64 %and92 to i1, !dbg !417
  br i1 %cond93, label %then94, label %else95, !dbg !417

then94:                                           ; preds = %and.merge87
  %typed_args97 = load i64, ptr %typed_args, align 8, !dbg !417
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !417
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !417
  %fget100 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr99), !dbg !417
  %arg_vals101 = load i64, ptr %arg_vals, align 8, !dbg !417
  %ti102 = load i64, ptr %ti, align 8, !dbg !417
  %idx103 = call i64 @List.__index(i64 %arg_vals101, i64 %ti102), !dbg !417
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !417
  %xm.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !417
  %fget106 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr105), !dbg !417
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !417
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !417
  %fget109 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr108), !dbg !417
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !417
  %xm.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !417
  %fget112 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr111), !dbg !417
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !417
  %xm.ptr114 = inttoptr i64 %ctx113 to ptr, !dbg !417
  %fget115 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr114), !dbg !417
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !417
  %xm.ptr117 = inttoptr i64 %ctx116 to ptr, !dbg !417
  %fget118 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr117), !dbg !417
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !417
  %xm.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !417
  %fget121 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr120), !dbg !417
  %a.ptr122 = inttoptr i64 %call73 to ptr, !dbg !417
  %call123 = call i64 @i64_to_typed_arg(i64 %fget100, i64 %idx103, ptr %a.ptr122, i64 %fget106, i64 %fget109, i64 %fget112, i64 %fget115, i64 %fget118, i64 %fget121), !dbg !417
  %call124 = call i64 @List.push(i64 %typed_args97, i64 %call123), !dbg !417
  br label %merge96, !dbg !417

else95:                                           ; preds = %and.merge87
  %typed_args125 = load i64, ptr %typed_args, align 8, !dbg !417
  %arg_vals126 = load i64, ptr %arg_vals, align 8, !dbg !417
  %ti127 = load i64, ptr %ti, align 8, !dbg !417
  %idx128 = call i64 @List.__index(i64 %arg_vals126, i64 %ti127), !dbg !417
  %call129 = call i64 @List.push(i64 %typed_args125, i64 %idx128), !dbg !417
  br label %merge96, !dbg !417

merge96:                                          ; preds = %else95, %then94
  %ifval130 = phi i64 [ %call124, %then94 ], [ %call129, %else95 ], !dbg !417
  br label %merge59, !dbg !417

or.rhs:                                           ; preds = %for.end52
  %streq139 = call i64 @str_eq(i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !420
  br label %or.merge, !dbg !420

or.merge:                                         ; preds = %or.rhs, %for.end52
  %or = phi i64 [ 1, %for.end52 ], [ %streq139, %or.rhs ], !dbg !420
  %cond140 = trunc i64 %or to i1, !dbg !420
  br i1 %cond140, label %then141, label %else142, !dbg !420

then141:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !425
  br label %merge143, !dbg !425

else142:                                          ; preds = %or.merge
  br label %merge143, !dbg !425

merge143:                                         ; preds = %else142, %then141
  %ifval144 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), %then141 ], [ 0, %else142 ], !dbg !425
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !426
  %xm.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !426
  %fget147 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr146), !dbg !426
  %fn_val148 = load i64, ptr %fn_val, align 8, !dbg !426
  %typed_args149 = load i64, ptr %typed_args, align 8, !dbg !426
  %call_name150 = load ptr, ptr %call_name, align 8, !dbg !426
  %v.i64151 = ptrtoint ptr %call_name150 to i64, !dbg !426
  %a.ptr152 = inttoptr i64 %v.i64151 to ptr, !dbg !426
  %call153 = call i64 @vela_build_call(i64 %fget147, i64 %call41, i64 %fn_val148, i64 %typed_args149, ptr %a.ptr152), !dbg !426
  %raw = alloca i64, align 8, !dbg !426
  store i64 %call153, ptr %raw, align 8, !dbg !426
    #dbg_declare(ptr %raw, !381, !DIExpression(), !427)
  %streq154 = call i64 @str_eq(i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !426
  %or.l155 = trunc i64 %streq154 to i1, !dbg !426
  br i1 %or.l155, label %or.merge157, label %or.rhs156, !dbg !426

or.rhs156:                                        ; preds = %merge143
  %streq158 = call i64 @str_eq(i64 %call137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !426
  br label %or.merge157, !dbg !426

or.merge157:                                      ; preds = %or.rhs156, %merge143
  %or159 = phi i64 [ 1, %merge143 ], [ %streq158, %or.rhs156 ], !dbg !426
  %cond160 = trunc i64 %or159 to i1, !dbg !426
  br i1 %cond160, label %then161, label %else162, !dbg !426

then161:                                          ; preds = %or.merge157
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !428
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !428
  %fget166 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr165), !dbg !428
  %call167 = call i64 @LLVMConstInt(i64 %fget166, i64 0, i64 0), !dbg !428
  ret i64 %call167, !dbg !428

else162:                                          ; preds = %or.merge157
  br label %merge163, !dbg !428

merge163:                                         ; preds = %else162
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !416
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !416
  %fget170 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr169), !dbg !416
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !416
  %xm.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !416
  %fget173 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr172), !dbg !416
  %ctx174 = load i64, ptr %ctx, align 8, !dbg !416
  %xm.ptr175 = inttoptr i64 %ctx174 to ptr, !dbg !416
  %fget176 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr175), !dbg !416
  %a.ptr177 = inttoptr i64 %call137 to ptr, !dbg !416
  %call178 = call i64 @typed_result_to_i64(i64 %fget170, i64 %call153, ptr %a.ptr177, i64 %fget173, i64 %fget176), !dbg !416
  ret i64 %call178, !dbg !416

then183:                                          ; preds = %merge47
  %fn_val186 = load i64, ptr %fn_val, align 8, !dbg !429
  %call187 = call i64 @LLVMGlobalGetValueType(i64 %fn_val186), !dbg !429
  %actual_fn_ty = alloca i64, align 8, !dbg !429
  store i64 %call187, ptr %actual_fn_ty, align 8, !dbg !429
    #dbg_declare(ptr %actual_fn_ty, !382, !DIExpression(), !430)
  %ne188 = icmp ne i64 %call187, 0, !dbg !429
  %ne.i64189 = zext i1 %ne188 to i64, !dbg !429
  %cond190 = trunc i64 %ne.i64189 to i1, !dbg !429
  br i1 %cond190, label %then191, label %else192, !dbg !429

else184:                                          ; preds = %merge47
  br label %merge185, !dbg !409

merge185:                                         ; preds = %else184, %merge193
  %ifval200 = phi i64 [ 0, %merge193 ], [ 0, %else184 ], !dbg !409
  br label %merge37, !dbg !409

then191:                                          ; preds = %then183
  %ctx194 = load i64, ptr %ctx, align 8, !dbg !409
  %fn_val195 = load i64, ptr %fn_val, align 8, !dbg !409
  %arg_vals196 = load i64, ptr %arg_vals, align 8, !dbg !409
  %a.ptr197 = inttoptr i64 %ctx194 to ptr, !dbg !409
  %a.ptr198 = inttoptr i64 %arg_vals196 to ptr, !dbg !409
  %call199 = call i64 @call_with_actual_fn_type(ptr %a.ptr197, i64 %fn_val195, i64 %call187, ptr %a.ptr198, i64 %add), !dbg !409
  ret i64 %call199, !dbg !409

else192:                                          ; preds = %then183
  br label %merge193, !dbg !409

merge193:                                         ; preds = %else192
  br label %merge185, !dbg !409
}

define i64 @auto_declare_fn(ptr %0, ptr %1, i64 %2) !dbg !310 {
entry:
  %ctx = alloca ptr, align 8, !dbg !431
  store ptr %0, ptr %ctx, align 8, !dbg !431
  %name = alloca ptr, align 8, !dbg !431
  store ptr %1, ptr %name, align 8, !dbg !431
  %arg_count = alloca i64, align 8, !dbg !431
  store i64 %2, ptr %arg_count, align 8, !dbg !431
  %call = call i64 @abi_is_typed(), !dbg !431
  %ne = icmp ne i64 %call, 0, !dbg !431
  %ne.i64 = zext i1 %ne to i64, !dbg !431
  %cond = trunc i64 %ne.i64 to i1, !dbg !431
  br i1 %cond, label %then, label %else, !dbg !431

then:                                             ; preds = %entry
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !449
  %name2 = load ptr, ptr %name, align 8, !dbg !449
  %v.i64 = ptrtoint ptr %name2 to i64, !dbg !449
  %call3 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx1, i64 %v.i64), !dbg !449
  %typed = alloca i64, align 8, !dbg !449
  store i64 %call3, ptr %typed, align 8, !dbg !449
    #dbg_declare(ptr %typed, !312, !DIExpression(), !450)
  %ne4 = icmp ne i64 %call3, 0, !dbg !449
  %ne.i645 = zext i1 %ne4 to i64, !dbg !449
  %cond6 = trunc i64 %ne.i645 to i1, !dbg !449
  br i1 %cond6, label %then7, label %else8, !dbg !449

else:                                             ; preds = %entry
  br label %merge, !dbg !451

merge:                                            ; preds = %else, %merge9
  %ifval = phi i64 [ 0, %merge9 ], [ 0, %else ], !dbg !451
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !452
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !452
  %fget16 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr15), !dbg !452
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !452
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !452
  %fget19 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr18), !dbg !452
  %arg_count20 = load i64, ptr %arg_count, align 8, !dbg !452
  %call21 = call i64 @vela_make_fn_type_i64(i64 %fget16, i64 %fget19, i64 %arg_count20, i64 0), !dbg !452
  %fn_ty = alloca i64, align 8, !dbg !452
  store i64 %call21, ptr %fn_ty, align 8, !dbg !452
    #dbg_declare(ptr %fn_ty, !313, !DIExpression(), !453)
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !309
  %xm.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !309
  %fget24 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr23), !dbg !309
  %name25 = load ptr, ptr %name, align 8, !dbg !309
  %v.i6426 = ptrtoint ptr %name25 to i64, !dbg !309
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !309
  %call28 = call i64 @LLVMAddFunction(i64 %fget24, ptr %a.ptr27, i64 %call21), !dbg !309
  ret i64 %call28, !dbg !309

then7:                                            ; preds = %then
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !451
  %xm.ptr = inttoptr i64 %ctx10 to ptr, !dbg !451
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !451
  %name11 = load ptr, ptr %name, align 8, !dbg !451
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !451
  %a.ptr = inttoptr i64 %v.i6412 to ptr, !dbg !451
  %call13 = call i64 @LLVMAddFunction(i64 %fget, ptr %a.ptr, i64 %call3), !dbg !451
  ret i64 %call13, !dbg !451

else8:                                            ; preds = %then
  br label %merge9, !dbg !451

merge9:                                           ; preds = %else8
  br label %merge, !dbg !451
}

define ptr @guess_receiver_type(ptr %0, ptr %1, i64 %2) !dbg !454 {
entry:
  %ctx = alloca ptr, align 8, !dbg !317
  store ptr %0, ptr %ctx, align 8, !dbg !317
  %method = alloca ptr, align 8, !dbg !317
  store ptr %1, ptr %method, align 8, !dbg !317
  %arg_count = alloca i64, align 8, !dbg !317
  store i64 %2, ptr %arg_count, align 8, !dbg !317
  %method1 = load ptr, ptr %method, align 8, !dbg !317
  %v.i64 = ptrtoint ptr %method1 to i64, !dbg !317
  %call = call i64 @__expr_str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !317
  %cond = trunc i64 %call to i1, !dbg !317
  br i1 %cond, label %then, label %else, !dbg !317

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), !dbg !455

else:                                             ; preds = %entry
  br label %merge, !dbg !455

merge:                                            ; preds = %else
  %method2 = load ptr, ptr %method, align 8, !dbg !455
  %v.i643 = ptrtoint ptr %method2 to i64, !dbg !455
  %call4 = call i64 @__expr_str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !455
  %cond5 = trunc i64 %call4 to i1, !dbg !455
  br i1 %cond5, label %then6, label %else7, !dbg !455

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), !dbg !456

else7:                                            ; preds = %merge
  br label %merge8, !dbg !456

merge8:                                           ; preds = %else7
  %method9 = load ptr, ptr %method, align 8, !dbg !456
  %v.i6410 = ptrtoint ptr %method9 to i64, !dbg !456
  %call11 = call i64 @__expr_str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !456
  %cond12 = trunc i64 %call11 to i1, !dbg !456
  br i1 %cond12, label %then13, label %else14, !dbg !456

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !457

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !457

merge15:                                          ; preds = %else14
  %method16 = load ptr, ptr %method, align 8, !dbg !457
  %v.i6417 = ptrtoint ptr %method16 to i64, !dbg !457
  %call18 = call i64 @__expr_str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !457
  %cond19 = trunc i64 %call18 to i1, !dbg !457
  br i1 %cond19, label %then20, label %else21, !dbg !457

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), !dbg !458

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !458

merge22:                                          ; preds = %else21
  %method23 = load ptr, ptr %method, align 8, !dbg !458
  %v.i6424 = ptrtoint ptr %method23 to i64, !dbg !458
  %call25 = call i64 @__expr_str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !458
  %cond26 = trunc i64 %call25 to i1, !dbg !458
  br i1 %cond26, label %then27, label %else28, !dbg !458

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), !dbg !459

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !459

merge29:                                          ; preds = %else28
  %method30 = load ptr, ptr %method, align 8, !dbg !459
  %v.i6431 = ptrtoint ptr %method30 to i64, !dbg !459
  %call32 = call i64 @__expr_str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !459
  %cond33 = trunc i64 %call32 to i1, !dbg !459
  br i1 %cond33, label %then34, label %else35, !dbg !459

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), !dbg !460

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !460

merge36:                                          ; preds = %else35
  %method37 = load ptr, ptr %method, align 8, !dbg !460
  %v.i6438 = ptrtoint ptr %method37 to i64, !dbg !460
  %call39 = call i64 @__expr_str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !460
  %cond40 = trunc i64 %call39 to i1, !dbg !460
  br i1 %cond40, label %then41, label %else42, !dbg !460

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), !dbg !461

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !461

merge43:                                          ; preds = %else42
  %method44 = load ptr, ptr %method, align 8, !dbg !461
  %v.i6445 = ptrtoint ptr %method44 to i64, !dbg !461
  %call46 = call i64 @__expr_str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !461
  %cond47 = trunc i64 %call46 to i1, !dbg !461
  br i1 %cond47, label %then48, label %else49, !dbg !461

then48:                                           ; preds = %merge43
  %arg_count51 = load i64, ptr %arg_count, align 8, !dbg !461
  %ge = icmp sge i64 %arg_count51, 2, !dbg !461
  %ge.i64 = zext i1 %ge to i64, !dbg !461
  %cond52 = trunc i64 %ge.i64 to i1, !dbg !461
  br i1 %cond52, label %then53, label %else54, !dbg !461

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !462

merge50:                                          ; preds = %else49
  %method56 = load ptr, ptr %method, align 8, !dbg !462
  %v.i6457 = ptrtoint ptr %method56 to i64, !dbg !462
  %call58 = call i64 @__expr_str_eq(i64 %v.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !462
  %cond59 = trunc i64 %call58 to i1, !dbg !462
  br i1 %cond59, label %then60, label %else61, !dbg !462

then53:                                           ; preds = %then48
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr), !dbg !463

else54:                                           ; preds = %then48
  br label %merge55, !dbg !463

merge55:                                          ; preds = %else54
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr), !dbg !462

then60:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr), !dbg !464

else61:                                           ; preds = %merge50
  br label %merge62, !dbg !464

merge62:                                          ; preds = %else61
  %method63 = load ptr, ptr %method, align 8, !dbg !464
  %v.i6464 = ptrtoint ptr %method63 to i64, !dbg !464
  %call65 = call i64 @__expr_str_eq(i64 %v.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !464
  %cond66 = trunc i64 %call65 to i1, !dbg !464
  br i1 %cond66, label %then67, label %else68, !dbg !464

then67:                                           ; preds = %merge62
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr), !dbg !465

else68:                                           ; preds = %merge62
  br label %merge69, !dbg !465

merge69:                                          ; preds = %else68
  %method70 = load ptr, ptr %method, align 8, !dbg !465
  %v.i6471 = ptrtoint ptr %method70 to i64, !dbg !465
  %call72 = call i64 @__expr_str_eq(i64 %v.i6471, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !465
  %cond73 = trunc i64 %call72 to i1, !dbg !465
  br i1 %cond73, label %then74, label %else75, !dbg !465

then74:                                           ; preds = %merge69
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr), !dbg !466

else75:                                           ; preds = %merge69
  br label %merge76, !dbg !466

merge76:                                          ; preds = %else75
  %method77 = load ptr, ptr %method, align 8, !dbg !466
  %v.i6478 = ptrtoint ptr %method77 to i64, !dbg !466
  %call79 = call i64 @__expr_str_eq(i64 %v.i6478, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !466
  %cond80 = trunc i64 %call79 to i1, !dbg !466
  br i1 %cond80, label %then81, label %else82, !dbg !466

then81:                                           ; preds = %merge76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr), !dbg !467

else82:                                           ; preds = %merge76
  br label %merge83, !dbg !467

merge83:                                          ; preds = %else82
  %method84 = load ptr, ptr %method, align 8, !dbg !467
  %v.i6485 = ptrtoint ptr %method84 to i64, !dbg !467
  %call86 = call i64 @__expr_str_eq(i64 %v.i6485, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !467
  %cond87 = trunc i64 %call86 to i1, !dbg !467
  br i1 %cond87, label %then88, label %else89, !dbg !467

then88:                                           ; preds = %merge83
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr), !dbg !468

else89:                                           ; preds = %merge83
  br label %merge90, !dbg !468

merge90:                                          ; preds = %else89
  %method91 = load ptr, ptr %method, align 8, !dbg !468
  %v.i6492 = ptrtoint ptr %method91 to i64, !dbg !468
  %call93 = call i64 @__expr_str_eq(i64 %v.i6492, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !468
  %cond94 = trunc i64 %call93 to i1, !dbg !468
  br i1 %cond94, label %then95, label %else96, !dbg !468

then95:                                           ; preds = %merge90
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr), !dbg !469

else96:                                           ; preds = %merge90
  br label %merge97, !dbg !469

merge97:                                          ; preds = %else96
  %method98 = load ptr, ptr %method, align 8, !dbg !469
  %v.i6499 = ptrtoint ptr %method98 to i64, !dbg !469
  %call100 = call i64 @__expr_str_eq(i64 %v.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !469
  %cond101 = trunc i64 %call100 to i1, !dbg !469
  br i1 %cond101, label %then102, label %else103, !dbg !469

then102:                                          ; preds = %merge97
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr), !dbg !470

else103:                                          ; preds = %merge97
  br label %merge104, !dbg !470

merge104:                                         ; preds = %else103
  %method105 = load ptr, ptr %method, align 8, !dbg !470
  %v.i64106 = ptrtoint ptr %method105 to i64, !dbg !470
  %call107 = call i64 @__expr_str_eq(i64 %v.i64106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !470
  %cond108 = trunc i64 %call107 to i1, !dbg !470
  br i1 %cond108, label %then109, label %else110, !dbg !470

then109:                                          ; preds = %merge104
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr), !dbg !471

else110:                                          ; preds = %merge104
  br label %merge111, !dbg !471

merge111:                                         ; preds = %else110
  %method112 = load ptr, ptr %method, align 8, !dbg !471
  %v.i64113 = ptrtoint ptr %method112 to i64, !dbg !471
  %call114 = call i64 @__expr_str_eq(i64 %v.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !471
  %cond115 = trunc i64 %call114 to i1, !dbg !471
  br i1 %cond115, label %then116, label %else117, !dbg !471

then116:                                          ; preds = %merge111
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64) to ptr), !dbg !472

else117:                                          ; preds = %merge111
  br label %merge118, !dbg !472

merge118:                                         ; preds = %else117
  %method119 = load ptr, ptr %method, align 8, !dbg !472
  %v.i64120 = ptrtoint ptr %method119 to i64, !dbg !472
  %call121 = call i64 @__expr_str_eq(i64 %v.i64120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !472
  %cond122 = trunc i64 %call121 to i1, !dbg !472
  br i1 %cond122, label %then123, label %else124, !dbg !472

then123:                                          ; preds = %merge118
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr), !dbg !473

else124:                                          ; preds = %merge118
  br label %merge125, !dbg !473

merge125:                                         ; preds = %else124
  %method126 = load ptr, ptr %method, align 8, !dbg !473
  %v.i64127 = ptrtoint ptr %method126 to i64, !dbg !473
  %call128 = call i64 @__expr_str_eq(i64 %v.i64127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !473
  %cond129 = trunc i64 %call128 to i1, !dbg !473
  br i1 %cond129, label %then130, label %else131, !dbg !473

then130:                                          ; preds = %merge125
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64) to ptr), !dbg !474

else131:                                          ; preds = %merge125
  br label %merge132, !dbg !474

merge132:                                         ; preds = %else131
  %method133 = load ptr, ptr %method, align 8, !dbg !474
  %v.i64134 = ptrtoint ptr %method133 to i64, !dbg !474
  %call135 = call i64 @__expr_str_eq(i64 %v.i64134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !474
  %cond136 = trunc i64 %call135 to i1, !dbg !474
  br i1 %cond136, label %then137, label %else138, !dbg !474

then137:                                          ; preds = %merge132
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64) to ptr), !dbg !475

else138:                                          ; preds = %merge132
  br label %merge139, !dbg !475

merge139:                                         ; preds = %else138
  %method140 = load ptr, ptr %method, align 8, !dbg !475
  %v.i64141 = ptrtoint ptr %method140 to i64, !dbg !475
  %call142 = call i64 @__expr_str_eq(i64 %v.i64141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !475
  %cond143 = trunc i64 %call142 to i1, !dbg !475
  br i1 %cond143, label %then144, label %else145, !dbg !475

then144:                                          ; preds = %merge139
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64) to ptr), !dbg !476

else145:                                          ; preds = %merge139
  br label %merge146, !dbg !476

merge146:                                         ; preds = %else145
  %method147 = load ptr, ptr %method, align 8, !dbg !476
  %v.i64148 = ptrtoint ptr %method147 to i64, !dbg !476
  %call149 = call i64 @__expr_str_eq(i64 %v.i64148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !476
  %cond150 = trunc i64 %call149 to i1, !dbg !476
  br i1 %cond150, label %then151, label %else152, !dbg !476

then151:                                          ; preds = %merge146
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64) to ptr), !dbg !477

else152:                                          ; preds = %merge146
  br label %merge153, !dbg !477

merge153:                                         ; preds = %else152
  %method154 = load ptr, ptr %method, align 8, !dbg !477
  %v.i64155 = ptrtoint ptr %method154 to i64, !dbg !477
  %call156 = call i64 @__expr_str_eq(i64 %v.i64155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !477
  %cond157 = trunc i64 %call156 to i1, !dbg !477
  br i1 %cond157, label %then158, label %else159, !dbg !477

then158:                                          ; preds = %merge153
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64) to ptr), !dbg !478

else159:                                          ; preds = %merge153
  br label %merge160, !dbg !478

merge160:                                         ; preds = %else159
  %method161 = load ptr, ptr %method, align 8, !dbg !478
  %v.i64162 = ptrtoint ptr %method161 to i64, !dbg !478
  %call163 = call i64 @__expr_str_eq(i64 %v.i64162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !478
  %cond164 = trunc i64 %call163 to i1, !dbg !478
  br i1 %cond164, label %then165, label %else166, !dbg !478

then165:                                          ; preds = %merge160
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64) to ptr), !dbg !479

else166:                                          ; preds = %merge160
  br label %merge167, !dbg !479

merge167:                                         ; preds = %else166
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64) to ptr), !dbg !480
}

define i64 @resolve_guessed_method(ptr %0, ptr %1, ptr %2, i64 %3) !dbg !481 {
entry:
  %ctx = alloca ptr, align 8, !dbg !480
  store ptr %0, ptr %ctx, align 8, !dbg !480
  %guessed = alloca ptr, align 8, !dbg !480
  store ptr %1, ptr %guessed, align 8, !dbg !480
  %method = alloca ptr, align 8, !dbg !480
  store ptr %2, ptr %method, align 8, !dbg !480
  %total_args = alloca i64, align 8, !dbg !480
  store i64 %3, ptr %total_args, align 8, !dbg !480
  %guessed1 = load ptr, ptr %guessed, align 8, !dbg !480
  %v.i64 = ptrtoint ptr %guessed1 to i64, !dbg !480
  %call = call i64 @__expr_str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !480
  %cond = trunc i64 %call to i1, !dbg !480
  br i1 %cond, label %then, label %else, !dbg !480

then:                                             ; preds = %entry
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !484
  %method3 = load ptr, ptr %method, align 8, !dbg !484
  %v.i644 = ptrtoint ptr %method3 to i64, !dbg !484
  %total_args5 = load i64, ptr %total_args, align 8, !dbg !484
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !484
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !484
  %call7 = call i64 @get_or_declare_fn(ptr %a.ptr, ptr %a.ptr6, i64 %total_args5), !dbg !484
  ret i64 %call7, !dbg !484

else:                                             ; preds = %entry
  br label %merge, !dbg !484

merge:                                            ; preds = %else
  %guessed8 = load ptr, ptr %guessed, align 8, !dbg !485
  %v.i649 = ptrtoint ptr %guessed8 to i64, !dbg !485
  %method10 = load ptr, ptr %method, align 8, !dbg !485
  %v.i6411 = ptrtoint ptr %method10 to i64, !dbg !485
  %a.ptr12 = inttoptr i64 %v.i649 to ptr, !dbg !485
  %a.ptr13 = inttoptr i64 %v.i6411 to ptr, !dbg !485
  %call14 = call ptr @vela_str_concat3(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64) to ptr), ptr %a.ptr13), !dbg !485
  %r.i64 = ptrtoint ptr %call14 to i64, !dbg !485
  %qualified = alloca i64, align 8, !dbg !485
  store i64 %r.i64, ptr %qualified, align 8, !dbg !485
    #dbg_declare(ptr %qualified, !483, !DIExpression(), !486)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !487
  %total_args16 = load i64, ptr %total_args, align 8, !dbg !487
  %a.ptr17 = inttoptr i64 %ctx15 to ptr, !dbg !487
  %a.ptr18 = inttoptr i64 %r.i64 to ptr, !dbg !487
  %call19 = call i64 @get_or_declare_fn(ptr %a.ptr17, ptr %a.ptr18, i64 %total_args16), !dbg !487
  ret i64 %call19, !dbg !487
}

declare i64 @expr_is_string(i64, i64)

define i64 @codegen_method_call_expr(ptr %0, i64 %1, ptr %2, ptr %3, ptr %4) !dbg !432 {
entry:
  %ctx = alloca ptr, align 8, !dbg !412
  store ptr %0, ptr %ctx, align 8, !dbg !412
  %fn_val = alloca i64, align 8, !dbg !412
  store i64 %1, ptr %fn_val, align 8, !dbg !412
  %fn_name = alloca ptr, align 8, !dbg !412
  store ptr %2, ptr %fn_name, align 8, !dbg !412
  %recv_expr = alloca ptr, align 8, !dbg !412
  store ptr %3, ptr %recv_expr, align 8, !dbg !412
  %e = alloca ptr, align 8, !dbg !412
  store ptr %4, ptr %e, align 8, !dbg !412
  %arg_vals = alloca i64, align 8, !dbg !488
  %call = call i64 @List.new(), !dbg !488
  store i64 %call, ptr %arg_vals, align 8, !dbg !488
    #dbg_declare(ptr %arg_vals, !434, !DIExpression(), !489)
  %recv_val = alloca i64, align 8, !dbg !490
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !490
  %recv_expr2 = load ptr, ptr %recv_expr, align 8, !dbg !490
  %v.i64 = ptrtoint ptr %recv_expr2 to i64, !dbg !490
  %call3 = call i64 @codegen_expr(i64 %ctx1, i64 %v.i64), !dbg !490
  store i64 %call3, ptr %recv_val, align 8, !dbg !490
    #dbg_declare(ptr %recv_val, !435, !DIExpression(), !491)
  %recv_val4 = load i64, ptr %recv_val, align 8, !dbg !490
  %eq = icmp eq i64 %recv_val4, 0, !dbg !490
  %eq.i64 = zext i1 %eq to i64, !dbg !490
  %cond = trunc i64 %eq.i64 to i1, !dbg !490
  br i1 %cond, label %then, label %else, !dbg !490

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !492
  %xm.ptr = inttoptr i64 %ctx5 to ptr, !dbg !492
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !492
  %call6 = call i64 @LLVMConstInt(i64 %fget, i64 0, i64 0), !dbg !492
  store i64 %call6, ptr %recv_val, align 8, !dbg !492
  br label %merge, !dbg !492

else:                                             ; preds = %entry
  br label %merge, !dbg !492

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call6, %then ], [ 0, %else ], !dbg !492
  %arg_vals7 = load i64, ptr %arg_vals, align 8, !dbg !492
  %recv_val8 = load i64, ptr %recv_val, align 8, !dbg !492
  %call9 = call i64 @List.push(i64 %arg_vals7, i64 %recv_val8), !dbg !492
  %e10 = load i64, ptr %e, align 8, !dbg !493
  %xm.ptr11 = inttoptr i64 %e10 to ptr, !dbg !493
  %fget12 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr11), !dbg !493
  %args = alloca i64, align 8, !dbg !493
  store i64 %fget12, ptr %args, align 8, !dbg !493
    #dbg_declare(ptr %args, !436, !DIExpression(), !494)
  %call13 = call i64 @List.len(i64 %fget12), !dbg !495
  %arg_count = alloca i64, align 8, !dbg !495
  store i64 %call13, ptr %arg_count, align 8, !dbg !495
    #dbg_declare(ptr %arg_count, !437, !DIExpression(), !496)
  %ai = alloca i64, align 8, !dbg !497
  store i64 0, ptr %ai, align 8, !dbg !497
  br label %for.cond, !dbg !497

for.cond:                                         ; preds = %for.inc, %merge
  %i = load i64, ptr %ai, align 8, !dbg !497
  %cmp = icmp slt i64 %i, %call13, !dbg !497
  br i1 %cmp, label %for.body, label %for.end, !dbg !497

for.body:                                         ; preds = %for.cond
  %arg_val = alloca i64, align 8, !dbg !498
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !498
  %ai15 = load i64, ptr %ai, align 8, !dbg !498
  %idx = call i64 @List.__index(i64 %fget12, i64 %ai15), !dbg !498
  %call16 = call i64 @codegen_expr(i64 %ctx14, i64 %idx), !dbg !498
  store i64 %call16, ptr %arg_val, align 8, !dbg !498
    #dbg_declare(ptr %arg_val, !438, !DIExpression(), !499)
  %arg_val17 = load i64, ptr %arg_val, align 8, !dbg !498
  %eq18 = icmp eq i64 %arg_val17, 0, !dbg !498
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !498
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !498
  br i1 %cond20, label %then21, label %else22, !dbg !498

for.inc:                                          ; preds = %merge23
  %i.cur = load i64, ptr %ai, align 8, !dbg !500
  %i.next = add i64 %i.cur, 1, !dbg !500
  store i64 %i.next, ptr %ai, align 8, !dbg !500
  br label %for.cond, !dbg !500

for.end:                                          ; preds = %for.cond
  %add = add i64 %call13, 1, !dbg !501
  %total = alloca i64, align 8, !dbg !501
  store i64 %add, ptr %total, align 8, !dbg !501
    #dbg_declare(ptr %total, !439, !DIExpression(), !502)
  %call32 = call i64 @abi_is_typed(), !dbg !501
  %ne = icmp ne i64 %call32, 0, !dbg !501
  %ne.i64 = zext i1 %ne to i64, !dbg !501
  %and.l = trunc i64 %ne.i64 to i1, !dbg !501
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !501

then21:                                           ; preds = %for.body
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !500
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !500
  %fget26 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr25), !dbg !500
  %call27 = call i64 @LLVMConstInt(i64 %fget26, i64 0, i64 0), !dbg !500
  store i64 %call27, ptr %arg_val, align 8, !dbg !500
  br label %merge23, !dbg !500

else22:                                           ; preds = %for.body
  br label %merge23, !dbg !500

merge23:                                          ; preds = %else22, %then21
  %ifval28 = phi i64 [ %call27, %then21 ], [ 0, %else22 ], !dbg !500
  %arg_vals29 = load i64, ptr %arg_vals, align 8, !dbg !500
  %arg_val30 = load i64, ptr %arg_val, align 8, !dbg !500
  %call31 = call i64 @List.push(i64 %arg_vals29, i64 %arg_val30), !dbg !500
  br label %for.inc, !dbg !500

and.rhs:                                          ; preds = %for.end
  %fn_name33 = load ptr, ptr %fn_name, align 8, !dbg !501
  %v.i6434 = ptrtoint ptr %fn_name33 to i64, !dbg !501
  %streq = call i64 @str_eq(i64 %v.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !501
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !501
  %strne = zext i1 %strne.cmp to i64, !dbg !501
  %and.r = trunc i64 %strne to i1, !dbg !501
  br label %and.merge, !dbg !501

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %strne, %and.rhs ], !dbg !501
  %cond35 = trunc i64 %and to i1, !dbg !501
  br i1 %cond35, label %then36, label %else37, !dbg !501

then36:                                           ; preds = %and.merge
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !503
  %fn_name40 = load ptr, ptr %fn_name, align 8, !dbg !503
  %v.i6441 = ptrtoint ptr %fn_name40 to i64, !dbg !503
  %call42 = call i64 @CodegenCtx.lookup_fn_type(i64 %ctx39, i64 %v.i6441), !dbg !503
  %typed_fn_ty = alloca i64, align 8, !dbg !503
  store i64 %call42, ptr %typed_fn_ty, align 8, !dbg !503
    #dbg_declare(ptr %typed_fn_ty, !440, !DIExpression(), !504)
  %ne43 = icmp ne i64 %call42, 0, !dbg !503
  %ne.i6444 = zext i1 %ne43 to i64, !dbg !503
  %cond45 = trunc i64 %ne.i6444 to i1, !dbg !503
  br i1 %cond45, label %then46, label %else47, !dbg !503

else37:                                           ; preds = %and.merge
  br label %merge38, !dbg !505

merge38:                                          ; preds = %else37, %merge186
  %ifval202 = phi i64 [ %ifval201, %merge186 ], [ 0, %else37 ], !dbg !505
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !506
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !506
  %fget205 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr204), !dbg !506
  %ctx206 = load i64, ptr %ctx, align 8, !dbg !506
  %xm.ptr207 = inttoptr i64 %ctx206 to ptr, !dbg !506
  %fget208 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr207), !dbg !506
  %call209 = call i64 @vela_make_fn_type_i64(i64 %fget205, i64 %fget208, i64 %add, i64 0), !dbg !506
  %fn_ty = alloca i64, align 8, !dbg !506
  store i64 %call209, ptr %fn_ty, align 8, !dbg !506
    #dbg_declare(ptr %fn_ty, !448, !DIExpression(), !507)
  %ctx210 = load i64, ptr %ctx, align 8, !dbg !431
  %xm.ptr211 = inttoptr i64 %ctx210 to ptr, !dbg !431
  %fget212 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr211), !dbg !431
  %fn_val213 = load i64, ptr %fn_val, align 8, !dbg !431
  %arg_vals214 = load i64, ptr %arg_vals, align 8, !dbg !431
  %call215 = call i64 @vela_build_call(i64 %fget212, i64 %call209, i64 %fn_val213, i64 %arg_vals214, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !431
  ret i64 %call215, !dbg !431

then46:                                           ; preds = %then36
  %typed_args = alloca i64, align 8, !dbg !508
  %call49 = call i64 @List.new(), !dbg !508
  store i64 %call49, ptr %typed_args, align 8, !dbg !508
    #dbg_declare(ptr %typed_args, !441, !DIExpression(), !509)
  %ti = alloca i64, align 8, !dbg !510
  store i64 0, ptr %ti, align 8, !dbg !510
  br label %for.cond50, !dbg !510

else47:                                           ; preds = %then36
  br label %merge48, !dbg !511

merge48:                                          ; preds = %else47
  %fn_val180 = load i64, ptr %fn_val, align 8, !dbg !511
  %ne181 = icmp ne i64 %fn_val180, 0, !dbg !511
  %ne.i64182 = zext i1 %ne181 to i64, !dbg !511
  %cond183 = trunc i64 %ne.i64182 to i1, !dbg !511
  br i1 %cond183, label %then184, label %else185, !dbg !511

for.cond50:                                       ; preds = %for.inc52, %then46
  %i54 = load i64, ptr %ti, align 8, !dbg !510
  %cmp55 = icmp slt i64 %i54, %add, !dbg !510
  br i1 %cmp55, label %for.body51, label %for.end53, !dbg !510

for.body51:                                       ; preds = %for.cond50
  %ti56 = load i64, ptr %ti, align 8, !dbg !510
  %ge = icmp sge i64 %ti56, 10, !dbg !510
  %ge.i64 = zext i1 %ge to i64, !dbg !510
  %cond57 = trunc i64 %ge.i64 to i1, !dbg !510
  br i1 %cond57, label %then58, label %else59, !dbg !510

for.inc52:                                        ; preds = %merge60
  %i.cur133 = load i64, ptr %ti, align 8, !dbg !512
  %i.next134 = add i64 %i.cur133, 1, !dbg !512
  store i64 %i.next134, ptr %ti, align 8, !dbg !512
  br label %for.cond50, !dbg !512

for.end53:                                        ; preds = %for.cond50
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !513
  %fn_name136 = load ptr, ptr %fn_name, align 8, !dbg !513
  %v.i64137 = ptrtoint ptr %fn_name136 to i64, !dbg !513
  %call138 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx135, i64 %v.i64137), !dbg !513
  %ret_type = alloca i64, align 8, !dbg !513
  store i64 %call138, ptr %ret_type, align 8, !dbg !513
    #dbg_declare(ptr %ret_type, !444, !DIExpression(), !514)
  %call_name = alloca ptr, align 8, !dbg !515
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !515
    #dbg_declare(ptr %call_name, !445, !DIExpression(), !516)
  %streq139 = call i64 @str_eq(i64 %call138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !515
  %or.l = trunc i64 %streq139 to i1, !dbg !515
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !515

then58:                                           ; preds = %for.body51
  %typed_args61 = load i64, ptr %typed_args, align 8, !dbg !510
  %arg_vals62 = load i64, ptr %arg_vals, align 8, !dbg !510
  %ti63 = load i64, ptr %ti, align 8, !dbg !510
  %idx64 = call i64 @List.__index(i64 %arg_vals62, i64 %ti63), !dbg !510
  %call65 = call i64 @List.push(i64 %typed_args61, i64 %idx64), !dbg !510
  br label %merge60, !dbg !510

else59:                                           ; preds = %for.body51
  %fn_name66 = load ptr, ptr %fn_name, align 8, !dbg !517
  %v.i6467 = ptrtoint ptr %fn_name66 to i64, !dbg !517
  %ti68 = load i64, ptr %ti, align 8, !dbg !517
  %call69 = call ptr @digit_str(i64 %ti68), !dbg !517
  %r.i64 = ptrtoint ptr %call69 to i64, !dbg !517
  %a.ptr = inttoptr i64 %v.i6467 to ptr, !dbg !517
  %a.ptr70 = inttoptr i64 %r.i64 to ptr, !dbg !517
  %call71 = call ptr @vela_str_concat3(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), ptr %a.ptr70), !dbg !517
  %r.i6472 = ptrtoint ptr %call71 to i64, !dbg !517
  %pkey = alloca i64, align 8, !dbg !517
  store i64 %r.i6472, ptr %pkey, align 8, !dbg !517
    #dbg_declare(ptr %pkey, !442, !DIExpression(), !518)
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !512
  %call74 = call i64 @CodegenCtx.lookup_fn_ret_type(i64 %ctx73, i64 %r.i6472), !dbg !512
  %ptype = alloca i64, align 8, !dbg !512
  store i64 %call74, ptr %ptype, align 8, !dbg !512
    #dbg_declare(ptr %ptype, !443, !DIExpression(), !519)
  %streq75 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !512
  %strne.cmp76 = icmp eq i64 %streq75, 0, !dbg !512
  %strne77 = zext i1 %strne.cmp76 to i64, !dbg !512
  %and.l78 = trunc i64 %strne77 to i1, !dbg !512
  br i1 %and.l78, label %and.rhs79, label %and.merge80, !dbg !512

merge60:                                          ; preds = %merge97, %then58
  %ifval132 = phi i64 [ %call65, %then58 ], [ %ifval131, %merge97 ], !dbg !512
  br label %for.inc52, !dbg !512

and.rhs79:                                        ; preds = %else59
  %streq81 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !512
  %strne.cmp82 = icmp eq i64 %streq81, 0, !dbg !512
  %strne83 = zext i1 %strne.cmp82 to i64, !dbg !512
  %and.r84 = trunc i64 %strne83 to i1, !dbg !512
  br label %and.merge80, !dbg !512

and.merge80:                                      ; preds = %and.rhs79, %else59
  %and85 = phi i64 [ 0, %else59 ], [ %strne83, %and.rhs79 ], !dbg !512
  %and.l86 = trunc i64 %and85 to i1, !dbg !512
  br i1 %and.l86, label %and.rhs87, label %and.merge88, !dbg !512

and.rhs87:                                        ; preds = %and.merge80
  %streq89 = call i64 @str_eq(i64 %call74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !512
  %strne.cmp90 = icmp eq i64 %streq89, 0, !dbg !512
  %strne91 = zext i1 %strne.cmp90 to i64, !dbg !512
  %and.r92 = trunc i64 %strne91 to i1, !dbg !512
  br label %and.merge88, !dbg !512

and.merge88:                                      ; preds = %and.rhs87, %and.merge80
  %and93 = phi i64 [ 0, %and.merge80 ], [ %strne91, %and.rhs87 ], !dbg !512
  %cond94 = trunc i64 %and93 to i1, !dbg !512
  br i1 %cond94, label %then95, label %else96, !dbg !512

then95:                                           ; preds = %and.merge88
  %typed_args98 = load i64, ptr %typed_args, align 8, !dbg !512
  %ctx99 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr100 = inttoptr i64 %ctx99 to ptr, !dbg !512
  %fget101 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr100), !dbg !512
  %arg_vals102 = load i64, ptr %arg_vals, align 8, !dbg !512
  %ti103 = load i64, ptr %ti, align 8, !dbg !512
  %idx104 = call i64 @List.__index(i64 %arg_vals102, i64 %ti103), !dbg !512
  %ctx105 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr106 = inttoptr i64 %ctx105 to ptr, !dbg !512
  %fget107 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr106), !dbg !512
  %ctx108 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr109 = inttoptr i64 %ctx108 to ptr, !dbg !512
  %fget110 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr109), !dbg !512
  %ctx111 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr112 = inttoptr i64 %ctx111 to ptr, !dbg !512
  %fget113 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr112), !dbg !512
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !512
  %fget116 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr115), !dbg !512
  %ctx117 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr118 = inttoptr i64 %ctx117 to ptr, !dbg !512
  %fget119 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr118), !dbg !512
  %ctx120 = load i64, ptr %ctx, align 8, !dbg !512
  %xm.ptr121 = inttoptr i64 %ctx120 to ptr, !dbg !512
  %fget122 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr121), !dbg !512
  %a.ptr123 = inttoptr i64 %call74 to ptr, !dbg !512
  %call124 = call i64 @i64_to_typed_arg(i64 %fget101, i64 %idx104, ptr %a.ptr123, i64 %fget107, i64 %fget110, i64 %fget113, i64 %fget116, i64 %fget119, i64 %fget122), !dbg !512
  %call125 = call i64 @List.push(i64 %typed_args98, i64 %call124), !dbg !512
  br label %merge97, !dbg !512

else96:                                           ; preds = %and.merge88
  %typed_args126 = load i64, ptr %typed_args, align 8, !dbg !512
  %arg_vals127 = load i64, ptr %arg_vals, align 8, !dbg !512
  %ti128 = load i64, ptr %ti, align 8, !dbg !512
  %idx129 = call i64 @List.__index(i64 %arg_vals127, i64 %ti128), !dbg !512
  %call130 = call i64 @List.push(i64 %typed_args126, i64 %idx129), !dbg !512
  br label %merge97, !dbg !512

merge97:                                          ; preds = %else96, %then95
  %ifval131 = phi i64 [ %call125, %then95 ], [ %call130, %else96 ], !dbg !512
  br label %merge60, !dbg !512

or.rhs:                                           ; preds = %for.end53
  %streq140 = call i64 @str_eq(i64 %call138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !515
  br label %or.merge, !dbg !515

or.merge:                                         ; preds = %or.rhs, %for.end53
  %or = phi i64 [ 1, %for.end53 ], [ %streq140, %or.rhs ], !dbg !515
  %cond141 = trunc i64 %or to i1, !dbg !515
  br i1 %cond141, label %then142, label %else143, !dbg !515

then142:                                          ; preds = %or.merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !520
  br label %merge144, !dbg !520

else143:                                          ; preds = %or.merge
  br label %merge144, !dbg !520

merge144:                                         ; preds = %else143, %then142
  %ifval145 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), %then142 ], [ 0, %else143 ], !dbg !520
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !521
  %xm.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !521
  %fget148 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr147), !dbg !521
  %fn_val149 = load i64, ptr %fn_val, align 8, !dbg !521
  %typed_args150 = load i64, ptr %typed_args, align 8, !dbg !521
  %call_name151 = load ptr, ptr %call_name, align 8, !dbg !521
  %v.i64152 = ptrtoint ptr %call_name151 to i64, !dbg !521
  %a.ptr153 = inttoptr i64 %v.i64152 to ptr, !dbg !521
  %call154 = call i64 @vela_build_call(i64 %fget148, i64 %call42, i64 %fn_val149, i64 %typed_args150, ptr %a.ptr153), !dbg !521
  %raw = alloca i64, align 8, !dbg !521
  store i64 %call154, ptr %raw, align 8, !dbg !521
    #dbg_declare(ptr %raw, !446, !DIExpression(), !522)
  %streq155 = call i64 @str_eq(i64 %call138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !521
  %or.l156 = trunc i64 %streq155 to i1, !dbg !521
  br i1 %or.l156, label %or.merge158, label %or.rhs157, !dbg !521

or.rhs157:                                        ; preds = %merge144
  %streq159 = call i64 @str_eq(i64 %call138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !521
  br label %or.merge158, !dbg !521

or.merge158:                                      ; preds = %or.rhs157, %merge144
  %or160 = phi i64 [ 1, %merge144 ], [ %streq159, %or.rhs157 ], !dbg !521
  %cond161 = trunc i64 %or160 to i1, !dbg !521
  br i1 %cond161, label %then162, label %else163, !dbg !521

then162:                                          ; preds = %or.merge158
  %ctx165 = load i64, ptr %ctx, align 8, !dbg !523
  %xm.ptr166 = inttoptr i64 %ctx165 to ptr, !dbg !523
  %fget167 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr166), !dbg !523
  %call168 = call i64 @LLVMConstInt(i64 %fget167, i64 0, i64 0), !dbg !523
  ret i64 %call168, !dbg !523

else163:                                          ; preds = %or.merge158
  br label %merge164, !dbg !523

merge164:                                         ; preds = %else163
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !511
  %xm.ptr170 = inttoptr i64 %ctx169 to ptr, !dbg !511
  %fget171 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr170), !dbg !511
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !511
  %xm.ptr173 = inttoptr i64 %ctx172 to ptr, !dbg !511
  %fget174 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr173), !dbg !511
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !511
  %xm.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !511
  %fget177 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr176), !dbg !511
  %a.ptr178 = inttoptr i64 %call138 to ptr, !dbg !511
  %call179 = call i64 @typed_result_to_i64(i64 %fget171, i64 %call154, ptr %a.ptr178, i64 %fget174, i64 %fget177), !dbg !511
  ret i64 %call179, !dbg !511

then184:                                          ; preds = %merge48
  %fn_val187 = load i64, ptr %fn_val, align 8, !dbg !524
  %call188 = call i64 @LLVMGlobalGetValueType(i64 %fn_val187), !dbg !524
  %actual_fn_ty = alloca i64, align 8, !dbg !524
  store i64 %call188, ptr %actual_fn_ty, align 8, !dbg !524
    #dbg_declare(ptr %actual_fn_ty, !447, !DIExpression(), !525)
  %ne189 = icmp ne i64 %call188, 0, !dbg !524
  %ne.i64190 = zext i1 %ne189 to i64, !dbg !524
  %cond191 = trunc i64 %ne.i64190 to i1, !dbg !524
  br i1 %cond191, label %then192, label %else193, !dbg !524

else185:                                          ; preds = %merge48
  br label %merge186, !dbg !505

merge186:                                         ; preds = %else185, %merge194
  %ifval201 = phi i64 [ 0, %merge194 ], [ 0, %else185 ], !dbg !505
  br label %merge38, !dbg !505

then192:                                          ; preds = %then184
  %ctx195 = load i64, ptr %ctx, align 8, !dbg !505
  %fn_val196 = load i64, ptr %fn_val, align 8, !dbg !505
  %arg_vals197 = load i64, ptr %arg_vals, align 8, !dbg !505
  %a.ptr198 = inttoptr i64 %ctx195 to ptr, !dbg !505
  %a.ptr199 = inttoptr i64 %arg_vals197 to ptr, !dbg !505
  %call200 = call i64 @call_with_actual_fn_type(ptr %a.ptr198, i64 %fn_val196, i64 %call188, ptr %a.ptr199, i64 %add), !dbg !505
  ret i64 %call200, !dbg !505

else193:                                          ; preds = %then184
  br label %merge194, !dbg !505

merge194:                                         ; preds = %else193
  br label %merge186, !dbg !505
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

declare i64 @CodegenCtx.__field_get_ty_f64(i64)

define i64 @call_with_actual_fn_type(ptr %0, i64 %1, i64 %2, ptr %3, i64 %4) !dbg !385 {
entry:
  %ctx = alloca ptr, align 8, !dbg !348
  store ptr %0, ptr %ctx, align 8, !dbg !348
  %fn_val = alloca i64, align 8, !dbg !348
  store i64 %1, ptr %fn_val, align 8, !dbg !348
  %actual_fn_ty = alloca i64, align 8, !dbg !348
  store i64 %2, ptr %actual_fn_ty, align 8, !dbg !348
  %arg_vals = alloca ptr, align 8, !dbg !348
  store ptr %3, ptr %arg_vals, align 8, !dbg !348
  %total = alloca i64, align 8, !dbg !348
  store i64 %4, ptr %total, align 8, !dbg !348
  %typed_args = alloca i64, align 8, !dbg !526
  %call = call i64 @List.new(), !dbg !526
  store i64 %call, ptr %typed_args, align 8, !dbg !526
    #dbg_declare(ptr %typed_args, !387, !DIExpression(), !527)
  %total1 = load i64, ptr %total, align 8, !dbg !528
  %ti = alloca i64, align 8, !dbg !528
  store i64 0, ptr %ti, align 8, !dbg !528
  br label %for.cond, !dbg !528

for.cond:                                         ; preds = %for.inc, %entry
  %i = load i64, ptr %ti, align 8, !dbg !528
  %cmp = icmp slt i64 %i, %total1, !dbg !528
  br i1 %cmp, label %for.body, label %for.end, !dbg !528

for.body:                                         ; preds = %for.cond
  %actual_fn_ty2 = load i64, ptr %actual_fn_ty, align 8, !dbg !529
  %ti3 = load i64, ptr %ti, align 8, !dbg !529
  %call4 = call i64 @vela_fn_type_get_param_type(i64 %actual_fn_ty2, i64 %ti3), !dbg !529
  %param_ty = alloca i64, align 8, !dbg !529
  store i64 %call4, ptr %param_ty, align 8, !dbg !529
    #dbg_declare(ptr %param_ty, !388, !DIExpression(), !530)
  %eq = icmp eq i64 %call4, 0, !dbg !529
  %eq.i64 = zext i1 %eq to i64, !dbg !529
  %cond = trunc i64 %eq.i64 to i1, !dbg !529
  br i1 %cond, label %then, label %else, !dbg !529

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %ti, align 8, !dbg !529
  %i.next = add i64 %i.cur, 1, !dbg !529
  store i64 %i.next, ptr %ti, align 8, !dbg !529
  br label %for.cond, !dbg !529

for.end:                                          ; preds = %for.cond
  %actual_fn_ty122 = load i64, ptr %actual_fn_ty, align 8, !dbg !531
  %call123 = call i64 @LLVMGetReturnType(i64 %actual_fn_ty122), !dbg !531
  %actual_ret_ty = alloca i64, align 8, !dbg !531
  store i64 %call123, ptr %actual_ret_ty, align 8, !dbg !531
    #dbg_declare(ptr %actual_ret_ty, !389, !DIExpression(), !532)
  %call_name = alloca ptr, align 8, !dbg !533
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !533
    #dbg_declare(ptr %call_name, !390, !DIExpression(), !534)
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !533
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !533
  %fget126 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr125), !dbg !533
  %eq127 = icmp eq i64 %call123, %fget126, !dbg !533
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !533
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !533
  br i1 %cond129, label %then130, label %else131, !dbg !533

then:                                             ; preds = %for.body
  %typed_args5 = load i64, ptr %typed_args, align 8, !dbg !529
  %arg_vals6 = load i64, ptr %arg_vals, align 8, !dbg !529
  %ti7 = load i64, ptr %ti, align 8, !dbg !529
  %idx = call i64 @List.__index(i64 %arg_vals6, i64 %ti7), !dbg !529
  %call8 = call i64 @List.push(i64 %typed_args5, i64 %idx), !dbg !529
  br label %merge, !dbg !529

else:                                             ; preds = %for.body
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr = inttoptr i64 %ctx9 to ptr, !dbg !529
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !529
  %eq10 = icmp eq i64 %call4, %fget, !dbg !529
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !529
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !529
  br i1 %cond12, label %then13, label %else14, !dbg !529

merge:                                            ; preds = %merge15, %then
  %ifval121 = phi i64 [ %call8, %then ], [ %ifval120, %merge15 ], !dbg !529
  br label %for.inc, !dbg !529

then13:                                           ; preds = %else
  %typed_args16 = load i64, ptr %typed_args, align 8, !dbg !529
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !529
  %fget19 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr18), !dbg !529
  %arg_vals20 = load i64, ptr %arg_vals, align 8, !dbg !529
  %ti21 = load i64, ptr %ti, align 8, !dbg !529
  %idx22 = call i64 @List.__index(i64 %arg_vals20, i64 %ti21), !dbg !529
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !529
  %fget25 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr24), !dbg !529
  %call26 = call i64 @LLVMBuildIntToPtr(i64 %fget19, i64 %idx22, i64 %fget25, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %call27 = call i64 @List.push(i64 %typed_args16, i64 %call26), !dbg !529
  br label %merge15, !dbg !529

else14:                                           ; preds = %else
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !529
  %fget30 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr29), !dbg !529
  %eq31 = icmp eq i64 %call4, %fget30, !dbg !529
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !529
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !529
  br i1 %cond33, label %then34, label %else35, !dbg !529

merge15:                                          ; preds = %merge36, %then13
  %ifval120 = phi i64 [ %call27, %then13 ], [ %ifval119, %merge36 ], !dbg !529
  br label %merge, !dbg !529

then34:                                           ; preds = %else14
  %typed_args37 = load i64, ptr %typed_args, align 8, !dbg !529
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !529
  %fget40 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr39), !dbg !529
  %arg_vals41 = load i64, ptr %arg_vals, align 8, !dbg !529
  %ti42 = load i64, ptr %ti, align 8, !dbg !529
  %idx43 = call i64 @List.__index(i64 %arg_vals41, i64 %ti42), !dbg !529
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !529
  %fget46 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr45), !dbg !529
  %call47 = call i64 @LLVMBuildTrunc(i64 %fget40, i64 %idx43, i64 %fget46, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %call48 = call i64 @List.push(i64 %typed_args37, i64 %call47), !dbg !529
  br label %merge36, !dbg !529

else35:                                           ; preds = %else14
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !529
  %fget51 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr50), !dbg !529
  %eq52 = icmp eq i64 %call4, %fget51, !dbg !529
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !529
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !529
  br i1 %cond54, label %then55, label %else56, !dbg !529

merge36:                                          ; preds = %merge57, %then34
  %ifval119 = phi i64 [ %call48, %then34 ], [ %ifval118, %merge57 ], !dbg !529
  br label %merge15, !dbg !529

then55:                                           ; preds = %else35
  %typed_args58 = load i64, ptr %typed_args, align 8, !dbg !529
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !529
  %fget61 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr60), !dbg !529
  %arg_vals62 = load i64, ptr %arg_vals, align 8, !dbg !529
  %ti63 = load i64, ptr %ti, align 8, !dbg !529
  %idx64 = call i64 @List.__index(i64 %arg_vals62, i64 %ti63), !dbg !529
  %ctx65 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr66 = inttoptr i64 %ctx65 to ptr, !dbg !529
  %fget67 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr66), !dbg !529
  %call68 = call i64 @LLVMBuildTrunc(i64 %fget61, i64 %idx64, i64 %fget67, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %call69 = call i64 @List.push(i64 %typed_args58, i64 %call68), !dbg !529
  br label %merge57, !dbg !529

else56:                                           ; preds = %else35
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !529
  %fget72 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr71), !dbg !529
  %eq73 = icmp eq i64 %call4, %fget72, !dbg !529
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !529
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !529
  br i1 %cond75, label %then76, label %else77, !dbg !529

merge57:                                          ; preds = %merge78, %then55
  %ifval118 = phi i64 [ %call69, %then55 ], [ %ifval117, %merge78 ], !dbg !529
  br label %merge36, !dbg !529

then76:                                           ; preds = %else56
  %typed_args79 = load i64, ptr %typed_args, align 8, !dbg !529
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !529
  %fget82 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr81), !dbg !529
  %arg_vals83 = load i64, ptr %arg_vals, align 8, !dbg !529
  %ti84 = load i64, ptr %ti, align 8, !dbg !529
  %idx85 = call i64 @List.__index(i64 %arg_vals83, i64 %ti84), !dbg !529
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !529
  %fget88 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr87), !dbg !529
  %call89 = call i64 @LLVMBuildTrunc(i64 %fget82, i64 %idx85, i64 %fget88, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %call90 = call i64 @List.push(i64 %typed_args79, i64 %call89), !dbg !529
  br label %merge78, !dbg !529

else77:                                           ; preds = %else56
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !529
  %fget93 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr92), !dbg !529
  %eq94 = icmp eq i64 %call4, %fget93, !dbg !529
  %eq.i6495 = zext i1 %eq94 to i64, !dbg !529
  %cond96 = trunc i64 %eq.i6495 to i1, !dbg !529
  br i1 %cond96, label %then97, label %else98, !dbg !529

merge78:                                          ; preds = %merge99, %then76
  %ifval117 = phi i64 [ %call90, %then76 ], [ %ifval, %merge99 ], !dbg !529
  br label %merge57, !dbg !529

then97:                                           ; preds = %else77
  %typed_args100 = load i64, ptr %typed_args, align 8, !dbg !529
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !529
  %fget103 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr102), !dbg !529
  %arg_vals104 = load i64, ptr %arg_vals, align 8, !dbg !529
  %ti105 = load i64, ptr %ti, align 8, !dbg !529
  %idx106 = call i64 @List.__index(i64 %arg_vals104, i64 %ti105), !dbg !529
  %ctx107 = load i64, ptr %ctx, align 8, !dbg !529
  %xm.ptr108 = inttoptr i64 %ctx107 to ptr, !dbg !529
  %fget109 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr108), !dbg !529
  %call110 = call i64 @LLVMBuildTrunc(i64 %fget103, i64 %idx106, i64 %fget109, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %call111 = call i64 @List.push(i64 %typed_args100, i64 %call110), !dbg !529
  br label %merge99, !dbg !529

else98:                                           ; preds = %else77
  %typed_args112 = load i64, ptr %typed_args, align 8, !dbg !529
  %arg_vals113 = load i64, ptr %arg_vals, align 8, !dbg !529
  %ti114 = load i64, ptr %ti, align 8, !dbg !529
  %idx115 = call i64 @List.__index(i64 %arg_vals113, i64 %ti114), !dbg !529
  %call116 = call i64 @List.push(i64 %typed_args112, i64 %idx115), !dbg !529
  br label %merge99, !dbg !529

merge99:                                          ; preds = %else98, %then97
  %ifval = phi i64 [ %call111, %then97 ], [ %call116, %else98 ], !dbg !529
  br label %merge78, !dbg !529

then130:                                          ; preds = %for.end
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), ptr %call_name, align 8, !dbg !535
  br label %merge132, !dbg !535

else131:                                          ; preds = %for.end
  br label %merge132, !dbg !535

merge132:                                         ; preds = %else131, %then130
  %ifval133 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), %then130 ], [ 0, %else131 ], !dbg !535
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !536
  %xm.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !536
  %fget136 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr135), !dbg !536
  %actual_fn_ty137 = load i64, ptr %actual_fn_ty, align 8, !dbg !536
  %fn_val138 = load i64, ptr %fn_val, align 8, !dbg !536
  %typed_args139 = load i64, ptr %typed_args, align 8, !dbg !536
  %call_name140 = load ptr, ptr %call_name, align 8, !dbg !536
  %v.i64 = ptrtoint ptr %call_name140 to i64, !dbg !536
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !536
  %call141 = call i64 @vela_build_call(i64 %fget136, i64 %actual_fn_ty137, i64 %fn_val138, i64 %typed_args139, ptr %a.ptr), !dbg !536
  %raw = alloca i64, align 8, !dbg !536
  store i64 %call141, ptr %raw, align 8, !dbg !536
    #dbg_declare(ptr %raw, !391, !DIExpression(), !537)
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !536
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !536
  %fget144 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr143), !dbg !536
  %eq145 = icmp eq i64 %call123, %fget144, !dbg !536
  %eq.i64146 = zext i1 %eq145 to i64, !dbg !536
  %cond147 = trunc i64 %eq.i64146 to i1, !dbg !536
  br i1 %cond147, label %then148, label %else149, !dbg !536

then148:                                          ; preds = %merge132
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !538
  %xm.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !538
  %fget153 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr152), !dbg !538
  %call154 = call i64 @LLVMConstInt(i64 %fget153, i64 0, i64 0), !dbg !538
  ret i64 %call154, !dbg !538

else149:                                          ; preds = %merge132
  br label %merge150, !dbg !538

merge150:                                         ; preds = %else149
  %ctx155 = load i64, ptr %ctx, align 8, !dbg !538
  %xm.ptr156 = inttoptr i64 %ctx155 to ptr, !dbg !538
  %fget157 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr156), !dbg !538
  %eq158 = icmp eq i64 %call123, %fget157, !dbg !538
  %eq.i64159 = zext i1 %eq158 to i64, !dbg !538
  %cond160 = trunc i64 %eq.i64159 to i1, !dbg !538
  br i1 %cond160, label %then161, label %else162, !dbg !538

then161:                                          ; preds = %merge150
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !539
  %xm.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !539
  %fget166 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr165), !dbg !539
  %ctx167 = load i64, ptr %ctx, align 8, !dbg !539
  %xm.ptr168 = inttoptr i64 %ctx167 to ptr, !dbg !539
  %fget169 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr168), !dbg !539
  %call170 = call i64 @LLVMBuildPtrToInt(i64 %fget166, i64 %call141, i64 %fget169, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !539
  ret i64 %call170, !dbg !539

else162:                                          ; preds = %merge150
  br label %merge163, !dbg !539

merge163:                                         ; preds = %else162
  %ctx171 = load i64, ptr %ctx, align 8, !dbg !539
  %xm.ptr172 = inttoptr i64 %ctx171 to ptr, !dbg !539
  %fget173 = call i64 @CodegenCtx.__field_get_ty_i1(ptr %xm.ptr172), !dbg !539
  %eq174 = icmp eq i64 %call123, %fget173, !dbg !539
  %eq.i64175 = zext i1 %eq174 to i64, !dbg !539
  %cond176 = trunc i64 %eq.i64175 to i1, !dbg !539
  br i1 %cond176, label %then177, label %else178, !dbg !539

then177:                                          ; preds = %merge163
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !540
  %xm.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !540
  %fget182 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr181), !dbg !540
  %ctx183 = load i64, ptr %ctx, align 8, !dbg !540
  %xm.ptr184 = inttoptr i64 %ctx183 to ptr, !dbg !540
  %fget185 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr184), !dbg !540
  %call186 = call i64 @LLVMBuildZExt(i64 %fget182, i64 %call141, i64 %fget185, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr)), !dbg !540
  ret i64 %call186, !dbg !540

else178:                                          ; preds = %merge163
  br label %merge179, !dbg !540

merge179:                                         ; preds = %else178
  %ctx187 = load i64, ptr %ctx, align 8, !dbg !540
  %xm.ptr188 = inttoptr i64 %ctx187 to ptr, !dbg !540
  %fget189 = call i64 @CodegenCtx.__field_get_ty_f64(ptr %xm.ptr188), !dbg !540
  %eq190 = icmp eq i64 %call123, %fget189, !dbg !540
  %eq.i64191 = zext i1 %eq190 to i64, !dbg !540
  %cond192 = trunc i64 %eq.i64191 to i1, !dbg !540
  br i1 %cond192, label %then193, label %else194, !dbg !540

then193:                                          ; preds = %merge179
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !541
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !541
  %fget198 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr197), !dbg !541
  %ctx199 = load i64, ptr %ctx, align 8, !dbg !541
  %xm.ptr200 = inttoptr i64 %ctx199 to ptr, !dbg !541
  %fget201 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr200), !dbg !541
  %call202 = call i64 @LLVMBuildBitCast(i64 %fget198, i64 %call141, i64 %fget201, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !541
  ret i64 %call202, !dbg !541

else194:                                          ; preds = %merge179
  br label %merge195, !dbg !541

merge195:                                         ; preds = %else194
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !541
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !541
  %fget205 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr204), !dbg !541
  %eq206 = icmp eq i64 %call123, %fget205, !dbg !541
  %eq.i64207 = zext i1 %eq206 to i64, !dbg !541
  %or.l = trunc i64 %eq.i64207 to i1, !dbg !541
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !541

or.rhs:                                           ; preds = %merge195
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !541
  %xm.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !541
  %fget210 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr209), !dbg !541
  %eq211 = icmp eq i64 %call123, %fget210, !dbg !541
  %eq.i64212 = zext i1 %eq211 to i64, !dbg !541
  br label %or.merge, !dbg !541

or.merge:                                         ; preds = %or.rhs, %merge195
  %or = phi i64 [ 1, %merge195 ], [ %eq.i64212, %or.rhs ], !dbg !541
  %or.l213 = trunc i64 %or to i1, !dbg !541
  br i1 %or.l213, label %or.merge215, label %or.rhs214, !dbg !541

or.rhs214:                                        ; preds = %or.merge
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !541
  %xm.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !541
  %fget218 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr217), !dbg !541
  %eq219 = icmp eq i64 %call123, %fget218, !dbg !541
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !541
  br label %or.merge215, !dbg !541

or.merge215:                                      ; preds = %or.rhs214, %or.merge
  %or221 = phi i64 [ 1, %or.merge ], [ %eq.i64220, %or.rhs214 ], !dbg !541
  %cond222 = trunc i64 %or221 to i1, !dbg !541
  br i1 %cond222, label %then223, label %else224, !dbg !541

then223:                                          ; preds = %or.merge215
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !542
  %xm.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !542
  %fget228 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr227), !dbg !542
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !542
  %xm.ptr230 = inttoptr i64 %ctx229 to ptr, !dbg !542
  %fget231 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr230), !dbg !542
  %call232 = call i64 @LLVMBuildZExt(i64 %fget228, i64 %call141, i64 %fget231, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr)), !dbg !542
  ret i64 %call232, !dbg !542

else224:                                          ; preds = %or.merge215
  br label %merge225, !dbg !542

merge225:                                         ; preds = %else224
  ret i64 %call141, !dbg !384
}

declare i64 @CodegenCtx.__field_get_ty_void(i64)

declare i64 @codegen_ident(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/expr_calls.vl", directory: ".")
!2 = distinct !DISubprogram(name: "codegen_call", linkageName: "codegen_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95}
!6 = !DILocalVariable(name: "rewritten", scope: !2, file: !1, line: 109, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "fe_field", scope: !2, file: !1, line: 116, type: !7)
!9 = !DILocalVariable(name: "id_name", scope: !2, file: !1, line: 119, type: !7)
!10 = !DILocalVariable(name: "tag", scope: !2, file: !1, line: 120, type: !7)
!11 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 123, type: !7)
!12 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 124, type: !7)
!13 = !DILocalVariable(name: "ctor_name", scope: !2, file: !1, line: 128, type: !7)
!14 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 129, type: !7)
!15 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 131, type: !7)
!16 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 132, type: !7)
!17 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 133, type: !7)
!18 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 136, type: !7)
!19 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 137, type: !7)
!20 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 139, type: !7)
!21 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 141, type: !7)
!22 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 142, type: !7)
!23 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 150, type: !7)
!24 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 151, type: !7)
!25 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 152, type: !7)
!26 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 153, type: !7)
!27 = !DILocalVariable(name: "qualified", scope: !2, file: !1, line: 158, type: !7)
!28 = !DILocalVariable(name: "qfn", scope: !2, file: !1, line: 159, type: !7)
!29 = !DILocalVariable(name: "q_params", scope: !2, file: !1, line: 166, type: !7)
!30 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 167, type: !7)
!31 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 169, type: !7)
!32 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 172, type: !7)
!33 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 173, type: !7)
!34 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 174, type: !7)
!35 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 175, type: !7)
!36 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 176, type: !7)
!37 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 177, type: !7)
!38 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 183, type: !7)
!39 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 185, type: !7)
!40 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 186, type: !7)
!41 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 188, type: !7)
!42 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 190, type: !7)
!43 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 191, type: !7)
!44 = !DILocalVariable(name: "sfn", scope: !2, file: !1, line: 200, type: !7)
!45 = !DILocalVariable(name: "sym_type", scope: !2, file: !1, line: 205, type: !7)
!46 = !DILocalVariable(name: "smfn", scope: !2, file: !1, line: 209, type: !7)
!47 = !DILocalVariable(name: "method_name", scope: !2, file: !1, line: 212, type: !7)
!48 = !DILocalVariable(name: "mfn", scope: !2, file: !1, line: 213, type: !7)
!49 = !DILocalVariable(name: "amfn", scope: !2, file: !1, line: 218, type: !7)
!50 = !DILocalVariable(name: "id_first", scope: !2, file: !1, line: 225, type: !7)
!51 = !DILocalVariable(name: "guessed", scope: !2, file: !1, line: 227, type: !7)
!52 = !DILocalVariable(name: "g_method", scope: !2, file: !1, line: 229, type: !7)
!53 = !DILocalVariable(name: "gmfn", scope: !2, file: !1, line: 230, type: !7)
!54 = !DILocalVariable(name: "q_args", scope: !2, file: !1, line: 238, type: !7)
!55 = !DILocalVariable(name: "first_ch", scope: !2, file: !1, line: 240, type: !7)
!56 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 244, type: !7)
!57 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 245, type: !7)
!58 = !DILocalVariable(name: "ctor_args", scope: !2, file: !1, line: 246, type: !7)
!59 = !DILocalVariable(name: "param_types", scope: !2, file: !1, line: 248, type: !7)
!60 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 250, type: !7)
!61 = !DILocalVariable(name: "ep", scope: !2, file: !1, line: 251, type: !7)
!62 = !DILocalVariable(name: "ctor_fn", scope: !2, file: !1, line: 254, type: !7)
!63 = !DILocalVariable(name: "ctor_ty", scope: !2, file: !1, line: 255, type: !7)
!64 = !DILocalVariable(name: "no_args", scope: !2, file: !1, line: 256, type: !7)
!65 = !DILocalVariable(name: "tag_val", scope: !2, file: !1, line: 257, type: !7)
!66 = !DILocalVariable(name: "payload", scope: !2, file: !1, line: 258, type: !7)
!67 = !DILocalVariable(name: "eight", scope: !2, file: !1, line: 259, type: !7)
!68 = !DILocalVariable(name: "shifted", scope: !2, file: !1, line: 260, type: !7)
!69 = !DILocalVariable(name: "aqfn", scope: !2, file: !1, line: 266, type: !7)
!70 = !DILocalVariable(name: "chain_recv", scope: !2, file: !1, line: 272, type: !7)
!71 = !DILocalVariable(name: "str_fn", scope: !2, file: !1, line: 275, type: !7)
!72 = !DILocalVariable(name: "chain_type", scope: !2, file: !1, line: 279, type: !7)
!73 = !DILocalVariable(name: "cstr_fn", scope: !2, file: !1, line: 282, type: !7)
!74 = !DILocalVariable(name: "ct_method", scope: !2, file: !1, line: 285, type: !7)
!75 = !DILocalVariable(name: "ct_fn", scope: !2, file: !1, line: 286, type: !7)
!76 = !DILocalVariable(name: "chain_guess", scope: !2, file: !1, line: 290, type: !7)
!77 = !DILocalVariable(name: "chain_method", scope: !2, file: !1, line: 292, type: !7)
!78 = !DILocalVariable(name: "chain_mfn", scope: !2, file: !1, line: 293, type: !7)
!79 = !DILocalVariable(name: "chain_fn", scope: !2, file: !1, line: 297, type: !7)
!80 = !DILocalVariable(name: "callee", scope: !2, file: !1, line: 306, type: !7)
!81 = !DILocalVariable(name: "fn_name", scope: !2, file: !1, line: 311, type: !7)
!82 = !DILocalVariable(name: "args", scope: !2, file: !1, line: 322, type: !7)
!83 = !DILocalVariable(name: "arg_count", scope: !2, file: !1, line: 323, type: !7)
!84 = !DILocalVariable(name: "arg_vals", scope: !2, file: !1, line: 324, type: !7)
!85 = !DILocalVariable(name: "arg_val", scope: !2, file: !1, line: 326, type: !7)
!86 = !DILocalVariable(name: "callee_name", scope: !2, file: !1, line: 333, type: !7)
!87 = !DILocalVariable(name: "typed_fn_ty", scope: !2, file: !1, line: 341, type: !7)
!88 = !DILocalVariable(name: "typed_args", scope: !2, file: !1, line: 344, type: !7)
!89 = !DILocalVariable(name: "pkey", scope: !2, file: !1, line: 350, type: !7)
!90 = !DILocalVariable(name: "ptype", scope: !2, file: !1, line: 351, type: !7)
!91 = !DILocalVariable(name: "ret_type", scope: !2, file: !1, line: 359, type: !7)
!92 = !DILocalVariable(name: "call_name", scope: !2, file: !1, line: 360, type: !7)
!93 = !DILocalVariable(name: "raw", scope: !2, file: !1, line: 364, type: !7)
!94 = !DILocalVariable(name: "actual_fn_ty", scope: !2, file: !1, line: 373, type: !7)
!95 = !DILocalVariable(name: "fn_ty", scope: !2, file: !1, line: 381, type: !7)
!96 = !DILocation(line: 109, column: 9, scope: !2)
!97 = !DILocation(line: 109, scope: !2)
!98 = !DILocation(line: 110, column: 35, scope: !2)
!99 = !DILocation(line: 298, column: 21, scope: !2)
!100 = !DILocation(line: 306, column: 5, scope: !2)
!101 = !DILocation(line: 306, scope: !2)
!102 = !DILocation(line: 116, column: 13, scope: !2)
!103 = !DILocation(line: 116, scope: !2)
!104 = !DILocation(line: 119, column: 21, scope: !2)
!105 = !DILocation(line: 119, scope: !2)
!106 = !DILocation(line: 120, column: 21, scope: !2)
!107 = !DILocation(line: 120, scope: !2)
!108 = !DILocation(line: 267, column: 21, scope: !2)
!109 = !DILocation(line: 123, column: 25, scope: !2)
!110 = !DILocation(line: 123, scope: !2)
!111 = !DILocation(line: 124, column: 25, scope: !2)
!112 = !DILocation(line: 124, scope: !2)
!113 = !DILocation(line: 154, column: 25, scope: !2)
!114 = !DILocation(line: 158, column: 21, scope: !2)
!115 = !DILocation(line: 158, scope: !2)
!116 = !DILocation(line: 159, column: 21, scope: !2)
!117 = !DILocation(line: 159, scope: !2)
!118 = !DILocation(line: 128, column: 29, scope: !2)
!119 = !DILocation(line: 128, scope: !2)
!120 = !DILocation(line: 129, column: 29, scope: !2)
!121 = !DILocation(line: 129, scope: !2)
!122 = !DILocation(line: 143, column: 29, scope: !2)
!123 = !DILocation(line: 131, column: 33, scope: !2)
!124 = !DILocation(line: 131, scope: !2)
!125 = !DILocation(line: 132, column: 33, scope: !2)
!126 = !DILocation(line: 132, scope: !2)
!127 = !DILocation(line: 133, column: 33, scope: !2)
!128 = !DILocation(line: 133, scope: !2)
!129 = !DILocation(line: 134, column: 33, scope: !2)
!130 = !DILocation(line: 136, column: 29, scope: !2)
!131 = !DILocation(line: 136, scope: !2)
!132 = !DILocation(line: 137, column: 29, scope: !2)
!133 = !DILocation(line: 137, scope: !2)
!134 = !DILocation(line: 139, column: 29, scope: !2)
!135 = !DILocation(line: 139, scope: !2)
!136 = !DILocation(line: 141, column: 29, scope: !2)
!137 = !DILocation(line: 141, scope: !2)
!138 = !DILocation(line: 142, column: 29, scope: !2)
!139 = !DILocation(line: 142, scope: !2)
!140 = !DILocation(line: 147, column: 29, scope: !2)
!141 = !DILocation(line: 150, column: 25, scope: !2)
!142 = !DILocation(line: 150, scope: !2)
!143 = !DILocation(line: 151, column: 25, scope: !2)
!144 = !DILocation(line: 151, scope: !2)
!145 = !DILocation(line: 152, column: 25, scope: !2)
!146 = !DILocation(line: 152, scope: !2)
!147 = !DILocation(line: 153, column: 25, scope: !2)
!148 = !DILocation(line: 153, scope: !2)
!149 = !DILocation(line: 166, column: 25, scope: !2)
!150 = !DILocation(line: 166, scope: !2)
!151 = !DILocation(line: 167, column: 25, scope: !2)
!152 = !DILocation(line: 167, scope: !2)
!153 = !DILocation(line: 195, column: 25, scope: !2)
!154 = !DILocation(line: 169, column: 29, scope: !2)
!155 = !DILocation(line: 169, scope: !2)
!156 = !DILocation(line: 178, column: 33, scope: !2)
!157 = !DILocation(line: 172, column: 33, scope: !2)
!158 = !DILocation(line: 172, scope: !2)
!159 = !DILocation(line: 173, column: 33, scope: !2)
!160 = !DILocation(line: 173, scope: !2)
!161 = !DILocation(line: 174, column: 33, scope: !2)
!162 = !DILocation(line: 174, scope: !2)
!163 = !DILocation(line: 175, column: 33, scope: !2)
!164 = !DILocation(line: 175, scope: !2)
!165 = !DILocation(line: 176, column: 33, scope: !2)
!166 = !DILocation(line: 176, scope: !2)
!167 = !DILocation(line: 177, column: 33, scope: !2)
!168 = !DILocation(line: 177, scope: !2)
!169 = !DILocation(line: 183, column: 29, scope: !2)
!170 = !DILocation(line: 183, scope: !2)
!171 = !DILocation(line: 192, column: 33, scope: !2)
!172 = !DILocation(line: 185, column: 33, scope: !2)
!173 = !DILocation(line: 185, scope: !2)
!174 = !DILocation(line: 186, column: 33, scope: !2)
!175 = !DILocation(line: 186, scope: !2)
!176 = !DILocation(line: 188, column: 33, scope: !2)
!177 = !DILocation(line: 188, scope: !2)
!178 = !DILocation(line: 190, column: 33, scope: !2)
!179 = !DILocation(line: 190, scope: !2)
!180 = !DILocation(line: 191, column: 33, scope: !2)
!181 = !DILocation(line: 191, scope: !2)
!182 = !DILocation(line: 200, column: 25, scope: !2)
!183 = !DILocation(line: 200, scope: !2)
!184 = !DILocation(line: 201, column: 25, scope: !2)
!185 = !DILocation(line: 205, column: 21, scope: !2)
!186 = !DILocation(line: 205, scope: !2)
!187 = !DILocation(line: 219, column: 25, scope: !2)
!188 = !DILocation(line: 225, column: 21, scope: !2)
!189 = !DILocation(line: 225, scope: !2)
!190 = !DILocation(line: 209, column: 29, scope: !2)
!191 = !DILocation(line: 209, scope: !2)
!192 = !DILocation(line: 210, column: 29, scope: !2)
!193 = !DILocation(line: 212, column: 25, scope: !2)
!194 = !DILocation(line: 212, scope: !2)
!195 = !DILocation(line: 213, column: 25, scope: !2)
!196 = !DILocation(line: 213, scope: !2)
!197 = !DILocation(line: 215, column: 29, scope: !2)
!198 = !DILocation(line: 218, column: 25, scope: !2)
!199 = !DILocation(line: 218, scope: !2)
!200 = !DILocation(line: 227, column: 25, scope: !2)
!201 = !DILocation(line: 227, scope: !2)
!202 = !DILocation(line: 231, column: 29, scope: !2)
!203 = !DILocation(line: 238, column: 21, scope: !2)
!204 = !DILocation(line: 238, scope: !2)
!205 = !DILocation(line: 229, column: 29, scope: !2)
!206 = !DILocation(line: 229, scope: !2)
!207 = !DILocation(line: 230, column: 29, scope: !2)
!208 = !DILocation(line: 230, scope: !2)
!209 = !DILocation(line: 240, column: 25, scope: !2)
!210 = !DILocation(line: 240, scope: !2)
!211 = !DILocation(line: 261, column: 29, scope: !2)
!212 = !DILocation(line: 266, column: 21, scope: !2)
!213 = !DILocation(line: 266, scope: !2)
!214 = !DILocation(line: 244, column: 33, scope: !2)
!215 = !DILocation(line: 244, scope: !2)
!216 = !DILocation(line: 245, column: 33, scope: !2)
!217 = !DILocation(line: 245, scope: !2)
!218 = !DILocation(line: 246, column: 33, scope: !2)
!219 = !DILocation(line: 246, scope: !2)
!220 = !DILocation(line: 248, column: 33, scope: !2)
!221 = !DILocation(line: 248, scope: !2)
!222 = !DILocation(line: 250, column: 33, scope: !2)
!223 = !DILocation(line: 250, scope: !2)
!224 = !DILocation(line: 251, column: 33, scope: !2)
!225 = !DILocation(line: 251, scope: !2)
!226 = !DILocation(line: 252, column: 33, scope: !2)
!227 = !DILocation(line: 254, column: 29, scope: !2)
!228 = !DILocation(line: 254, scope: !2)
!229 = !DILocation(line: 255, column: 29, scope: !2)
!230 = !DILocation(line: 255, scope: !2)
!231 = !DILocation(line: 256, column: 29, scope: !2)
!232 = !DILocation(line: 256, scope: !2)
!233 = !DILocation(line: 257, column: 29, scope: !2)
!234 = !DILocation(line: 257, scope: !2)
!235 = !DILocation(line: 258, column: 29, scope: !2)
!236 = !DILocation(line: 258, scope: !2)
!237 = !DILocation(line: 259, column: 29, scope: !2)
!238 = !DILocation(line: 259, scope: !2)
!239 = !DILocation(line: 260, column: 29, scope: !2)
!240 = !DILocation(line: 260, scope: !2)
!241 = !DILocation(line: 272, column: 21, scope: !2)
!242 = !DILocation(line: 272, scope: !2)
!243 = !DILocation(line: 275, column: 25, scope: !2)
!244 = !DILocation(line: 275, scope: !2)
!245 = !DILocation(line: 276, column: 25, scope: !2)
!246 = !DILocation(line: 279, column: 21, scope: !2)
!247 = !DILocation(line: 279, scope: !2)
!248 = !DILocation(line: 287, column: 25, scope: !2)
!249 = !DILocation(line: 290, column: 21, scope: !2)
!250 = !DILocation(line: 290, scope: !2)
!251 = !DILocation(line: 282, column: 29, scope: !2)
!252 = !DILocation(line: 282, scope: !2)
!253 = !DILocation(line: 283, column: 29, scope: !2)
!254 = !DILocation(line: 285, column: 25, scope: !2)
!255 = !DILocation(line: 285, scope: !2)
!256 = !DILocation(line: 286, column: 25, scope: !2)
!257 = !DILocation(line: 286, scope: !2)
!258 = !DILocation(line: 292, column: 25, scope: !2)
!259 = !DILocation(line: 292, scope: !2)
!260 = !DILocation(line: 293, column: 25, scope: !2)
!261 = !DILocation(line: 293, scope: !2)
!262 = !DILocation(line: 294, column: 25, scope: !2)
!263 = !DILocation(line: 297, column: 21, scope: !2)
!264 = !DILocation(line: 297, scope: !2)
!265 = !DILocation(line: 316, column: 17, scope: !2)
!266 = !DILocation(line: 322, column: 5, scope: !2)
!267 = !DILocation(line: 322, scope: !2)
!268 = !DILocation(line: 323, column: 5, scope: !2)
!269 = !DILocation(line: 323, scope: !2)
!270 = !DILocation(line: 324, column: 5, scope: !2)
!271 = !DILocation(line: 324, scope: !2)
!272 = !DILocation(line: 325, column: 5, scope: !2)
!273 = !DILocation(line: 311, column: 17, scope: !2)
!274 = !DILocation(line: 311, scope: !2)
!275 = !DILocation(line: 312, column: 24, scope: !2)
!276 = !DILocation(line: 326, column: 9, scope: !2)
!277 = !DILocation(line: 326, scope: !2)
!278 = !DILocation(line: 327, column: 35, scope: !2)
!279 = !DILocation(line: 333, column: 9, scope: !2)
!280 = !DILocation(line: 333, scope: !2)
!281 = !DILocation(line: 375, column: 17, scope: !2)
!282 = !DILocation(line: 381, column: 5, scope: !2)
!283 = !DILocation(line: 381, scope: !2)
!284 = !DILocation(line: 384, column: 5, scope: !2)
!285 = !DILocation(line: 336, column: 29, scope: !2)
!286 = !DILocation(line: 341, column: 13, scope: !2)
!287 = !DILocation(line: 341, scope: !2)
!288 = !DILocation(line: 368, column: 17, scope: !2)
!289 = !DILocation(line: 344, column: 17, scope: !2)
!290 = !DILocation(line: 344, scope: !2)
!291 = !DILocation(line: 345, column: 17, scope: !2)
!292 = !DILocation(line: 351, column: 25, scope: !2)
!293 = !DILocation(line: 359, column: 17, scope: !2)
!294 = !DILocation(line: 359, scope: !2)
!295 = !DILocation(line: 360, column: 17, scope: !2)
!296 = !DILocation(line: 360, scope: !2)
!297 = !DILocation(line: 350, column: 25, scope: !2)
!298 = !DILocation(line: 350, scope: !2)
!299 = !DILocation(line: 351, scope: !2)
!300 = !DILocation(line: 362, column: 31, scope: !2)
!301 = !DILocation(line: 364, column: 17, scope: !2)
!302 = !DILocation(line: 364, scope: !2)
!303 = !DILocation(line: 366, column: 21, scope: !2)
!304 = !DILocation(line: 373, column: 13, scope: !2)
!305 = !DILocation(line: 373, scope: !2)
!306 = distinct !DISubprogram(name: "get_or_declare_fn", linkageName: "get_or_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !307)
!307 = !{!308}
!308 = !DILocalVariable(name: "existing", scope: !306, file: !1, line: 611, type: !7)
!309 = !DILocation(line: 606, column: 5, scope: !310)
!310 = distinct !DISubprogram(name: "auto_declare_fn", linkageName: "auto_declare_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !311)
!311 = !{!312, !313}
!312 = !DILocalVariable(name: "typed", scope: !310, file: !1, line: 600, type: !7)
!313 = !DILocalVariable(name: "fn_ty", scope: !310, file: !1, line: 605, type: !7)
!314 = !DILocation(line: 611, column: 5, scope: !306)
!315 = !DILocation(line: 611, scope: !306)
!316 = !DILocation(line: 612, column: 24, scope: !306)
!317 = !DILocation(line: 613, column: 5, scope: !306)
!318 = distinct !DISubprogram(name: "codegen_call_with_fn", linkageName: "codegen_call_with_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !319)
!319 = !{!320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332}
!320 = !DILocalVariable(name: "args", scope: !318, file: !1, line: 389, type: !7)
!321 = !DILocalVariable(name: "arg_count", scope: !318, file: !1, line: 390, type: !7)
!322 = !DILocalVariable(name: "arg_vals", scope: !318, file: !1, line: 391, type: !7)
!323 = !DILocalVariable(name: "arg_val", scope: !318, file: !1, line: 393, type: !7)
!324 = !DILocalVariable(name: "typed_fn_ty", scope: !318, file: !1, line: 399, type: !7)
!325 = !DILocalVariable(name: "typed_args", scope: !318, file: !1, line: 401, type: !7)
!326 = !DILocalVariable(name: "pkey", scope: !318, file: !1, line: 407, type: !7)
!327 = !DILocalVariable(name: "ptype", scope: !318, file: !1, line: 408, type: !7)
!328 = !DILocalVariable(name: "ret_type", scope: !318, file: !1, line: 416, type: !7)
!329 = !DILocalVariable(name: "call_name", scope: !318, file: !1, line: 417, type: !7)
!330 = !DILocalVariable(name: "raw", scope: !318, file: !1, line: 421, type: !7)
!331 = !DILocalVariable(name: "actual_fn_ty", scope: !318, file: !1, line: 429, type: !7)
!332 = !DILocalVariable(name: "fn_ty", scope: !318, file: !1, line: 435, type: !7)
!333 = !DILocation(line: 389, column: 5, scope: !318)
!334 = !DILocation(line: 389, scope: !318)
!335 = !DILocation(line: 390, column: 5, scope: !318)
!336 = !DILocation(line: 390, scope: !318)
!337 = !DILocation(line: 391, column: 5, scope: !318)
!338 = !DILocation(line: 391, scope: !318)
!339 = !DILocation(line: 392, column: 5, scope: !318)
!340 = !DILocation(line: 393, column: 9, scope: !318)
!341 = !DILocation(line: 393, scope: !318)
!342 = !DILocation(line: 394, column: 35, scope: !318)
!343 = !DILocation(line: 399, column: 9, scope: !318)
!344 = !DILocation(line: 399, scope: !318)
!345 = !DILocation(line: 431, column: 17, scope: !318)
!346 = !DILocation(line: 435, column: 5, scope: !318)
!347 = !DILocation(line: 435, scope: !318)
!348 = !DILocation(line: 436, column: 5, scope: !318)
!349 = !DILocation(line: 401, column: 13, scope: !318)
!350 = !DILocation(line: 401, scope: !318)
!351 = !DILocation(line: 402, column: 13, scope: !318)
!352 = !DILocation(line: 425, column: 13, scope: !318)
!353 = !DILocation(line: 408, column: 21, scope: !318)
!354 = !DILocation(line: 416, column: 13, scope: !318)
!355 = !DILocation(line: 416, scope: !318)
!356 = !DILocation(line: 417, column: 13, scope: !318)
!357 = !DILocation(line: 417, scope: !318)
!358 = !DILocation(line: 407, column: 21, scope: !318)
!359 = !DILocation(line: 407, scope: !318)
!360 = !DILocation(line: 408, scope: !318)
!361 = !DILocation(line: 419, column: 27, scope: !318)
!362 = !DILocation(line: 421, column: 13, scope: !318)
!363 = !DILocation(line: 421, scope: !318)
!364 = !DILocation(line: 423, column: 17, scope: !318)
!365 = !DILocation(line: 429, column: 13, scope: !318)
!366 = !DILocation(line: 429, scope: !318)
!367 = distinct !DISubprogram(name: "codegen_method_call", linkageName: "codegen_method_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !368)
!368 = !{!369, !370, !371, !372, !373, !374, !375, !376, !377, !378, !379, !380, !381, !382, !383}
!369 = !DILocalVariable(name: "arg_vals", scope: !367, file: !1, line: 488, type: !7)
!370 = !DILocalVariable(name: "recv_val", scope: !367, file: !1, line: 490, type: !7)
!371 = !DILocalVariable(name: "args", scope: !367, file: !1, line: 494, type: !7)
!372 = !DILocalVariable(name: "arg_count", scope: !367, file: !1, line: 495, type: !7)
!373 = !DILocalVariable(name: "arg_val", scope: !367, file: !1, line: 497, type: !7)
!374 = !DILocalVariable(name: "total", scope: !367, file: !1, line: 501, type: !7)
!375 = !DILocalVariable(name: "typed_fn_ty", scope: !367, file: !1, line: 504, type: !7)
!376 = !DILocalVariable(name: "typed_args", scope: !367, file: !1, line: 506, type: !7)
!377 = !DILocalVariable(name: "pkey", scope: !367, file: !1, line: 511, type: !7)
!378 = !DILocalVariable(name: "ptype", scope: !367, file: !1, line: 512, type: !7)
!379 = !DILocalVariable(name: "ret_type", scope: !367, file: !1, line: 520, type: !7)
!380 = !DILocalVariable(name: "call_name", scope: !367, file: !1, line: 521, type: !7)
!381 = !DILocalVariable(name: "raw", scope: !367, file: !1, line: 525, type: !7)
!382 = !DILocalVariable(name: "actual_fn_ty", scope: !367, file: !1, line: 533, type: !7)
!383 = !DILocalVariable(name: "fn_ty", scope: !367, file: !1, line: 539, type: !7)
!384 = !DILocation(line: 483, column: 5, scope: !385)
!385 = distinct !DISubprogram(name: "call_with_actual_fn_type", linkageName: "call_with_actual_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !386)
!386 = !{!387, !388, !389, !390, !391}
!387 = !DILocalVariable(name: "typed_args", scope: !385, file: !1, line: 441, type: !7)
!388 = !DILocalVariable(name: "param_ty", scope: !385, file: !1, line: 443, type: !7)
!389 = !DILocalVariable(name: "actual_ret_ty", scope: !385, file: !1, line: 461, type: !7)
!390 = !DILocalVariable(name: "call_name", scope: !385, file: !1, line: 462, type: !7)
!391 = !DILocalVariable(name: "raw", scope: !385, file: !1, line: 466, type: !7)
!392 = !DILocation(line: 488, column: 5, scope: !367)
!393 = !DILocation(line: 488, scope: !367)
!394 = !DILocation(line: 490, column: 5, scope: !367)
!395 = !DILocation(line: 490, scope: !367)
!396 = !DILocation(line: 491, column: 33, scope: !367)
!397 = !DILocation(line: 494, column: 5, scope: !367)
!398 = !DILocation(line: 494, scope: !367)
!399 = !DILocation(line: 495, column: 5, scope: !367)
!400 = !DILocation(line: 495, scope: !367)
!401 = !DILocation(line: 496, column: 5, scope: !367)
!402 = !DILocation(line: 497, column: 9, scope: !367)
!403 = !DILocation(line: 497, scope: !367)
!404 = !DILocation(line: 498, column: 35, scope: !367)
!405 = !DILocation(line: 501, column: 5, scope: !367)
!406 = !DILocation(line: 501, scope: !367)
!407 = !DILocation(line: 504, column: 9, scope: !367)
!408 = !DILocation(line: 504, scope: !367)
!409 = !DILocation(line: 535, column: 17, scope: !367)
!410 = !DILocation(line: 539, column: 5, scope: !367)
!411 = !DILocation(line: 539, scope: !367)
!412 = !DILocation(line: 540, column: 5, scope: !367)
!413 = !DILocation(line: 506, column: 13, scope: !367)
!414 = !DILocation(line: 506, scope: !367)
!415 = !DILocation(line: 507, column: 13, scope: !367)
!416 = !DILocation(line: 529, column: 13, scope: !367)
!417 = !DILocation(line: 512, column: 21, scope: !367)
!418 = !DILocation(line: 520, column: 13, scope: !367)
!419 = !DILocation(line: 520, scope: !367)
!420 = !DILocation(line: 521, column: 13, scope: !367)
!421 = !DILocation(line: 521, scope: !367)
!422 = !DILocation(line: 511, column: 21, scope: !367)
!423 = !DILocation(line: 511, scope: !367)
!424 = !DILocation(line: 512, scope: !367)
!425 = !DILocation(line: 523, column: 27, scope: !367)
!426 = !DILocation(line: 525, column: 13, scope: !367)
!427 = !DILocation(line: 525, scope: !367)
!428 = !DILocation(line: 527, column: 17, scope: !367)
!429 = !DILocation(line: 533, column: 13, scope: !367)
!430 = !DILocation(line: 533, scope: !367)
!431 = !DILocation(line: 595, column: 5, scope: !432)
!432 = distinct !DISubprogram(name: "codegen_method_call_expr", linkageName: "codegen_method_call_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !433)
!433 = !{!434, !435, !436, !437, !438, !439, !440, !441, !442, !443, !444, !445, !446, !447, !448}
!434 = !DILocalVariable(name: "arg_vals", scope: !432, file: !1, line: 545, type: !7)
!435 = !DILocalVariable(name: "recv_val", scope: !432, file: !1, line: 546, type: !7)
!436 = !DILocalVariable(name: "args", scope: !432, file: !1, line: 549, type: !7)
!437 = !DILocalVariable(name: "arg_count", scope: !432, file: !1, line: 550, type: !7)
!438 = !DILocalVariable(name: "arg_val", scope: !432, file: !1, line: 552, type: !7)
!439 = !DILocalVariable(name: "total", scope: !432, file: !1, line: 556, type: !7)
!440 = !DILocalVariable(name: "typed_fn_ty", scope: !432, file: !1, line: 559, type: !7)
!441 = !DILocalVariable(name: "typed_args", scope: !432, file: !1, line: 561, type: !7)
!442 = !DILocalVariable(name: "pkey", scope: !432, file: !1, line: 566, type: !7)
!443 = !DILocalVariable(name: "ptype", scope: !432, file: !1, line: 567, type: !7)
!444 = !DILocalVariable(name: "ret_type", scope: !432, file: !1, line: 575, type: !7)
!445 = !DILocalVariable(name: "call_name", scope: !432, file: !1, line: 576, type: !7)
!446 = !DILocalVariable(name: "raw", scope: !432, file: !1, line: 580, type: !7)
!447 = !DILocalVariable(name: "actual_fn_ty", scope: !432, file: !1, line: 588, type: !7)
!448 = !DILocalVariable(name: "fn_ty", scope: !432, file: !1, line: 594, type: !7)
!449 = !DILocation(line: 600, column: 9, scope: !310)
!450 = !DILocation(line: 600, scope: !310)
!451 = !DILocation(line: 602, column: 13, scope: !310)
!452 = !DILocation(line: 605, column: 5, scope: !310)
!453 = !DILocation(line: 605, scope: !310)
!454 = distinct !DISubprogram(name: "guess_receiver_type", linkageName: "guess_receiver_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!455 = !DILocation(line: 619, column: 40, scope: !454)
!456 = !DILocation(line: 620, column: 39, scope: !454)
!457 = !DILocation(line: 621, column: 42, scope: !454)
!458 = !DILocation(line: 622, column: 40, scope: !454)
!459 = !DILocation(line: 623, column: 41, scope: !454)
!460 = !DILocation(line: 624, column: 41, scope: !454)
!461 = !DILocation(line: 625, column: 43, scope: !454)
!462 = !DILocation(line: 629, column: 9, scope: !454)
!463 = !DILocation(line: 628, column: 29, scope: !454)
!464 = !DILocation(line: 632, column: 39, scope: !454)
!465 = !DILocation(line: 633, column: 40, scope: !454)
!466 = !DILocation(line: 634, column: 42, scope: !454)
!467 = !DILocation(line: 635, column: 42, scope: !454)
!468 = !DILocation(line: 637, column: 43, scope: !454)
!469 = !DILocation(line: 638, column: 47, scope: !454)
!470 = !DILocation(line: 639, column: 45, scope: !454)
!471 = !DILocation(line: 640, column: 44, scope: !454)
!472 = !DILocation(line: 641, column: 40, scope: !454)
!473 = !DILocation(line: 642, column: 44, scope: !454)
!474 = !DILocation(line: 643, column: 44, scope: !454)
!475 = !DILocation(line: 644, column: 43, scope: !454)
!476 = !DILocation(line: 645, column: 44, scope: !454)
!477 = !DILocation(line: 647, column: 39, scope: !454)
!478 = !DILocation(line: 648, column: 41, scope: !454)
!479 = !DILocation(line: 649, column: 44, scope: !454)
!480 = !DILocation(line: 650, column: 5, scope: !454)
!481 = distinct !DISubprogram(name: "resolve_guessed_method", linkageName: "resolve_guessed_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !482)
!482 = !{!483}
!483 = !DILocalVariable(name: "qualified", scope: !481, file: !1, line: 659, type: !7)
!484 = !DILocation(line: 657, column: 9, scope: !481)
!485 = !DILocation(line: 659, column: 5, scope: !481)
!486 = !DILocation(line: 659, scope: !481)
!487 = !DILocation(line: 660, column: 5, scope: !481)
!488 = !DILocation(line: 545, column: 5, scope: !432)
!489 = !DILocation(line: 545, scope: !432)
!490 = !DILocation(line: 546, column: 5, scope: !432)
!491 = !DILocation(line: 546, scope: !432)
!492 = !DILocation(line: 547, column: 33, scope: !432)
!493 = !DILocation(line: 549, column: 5, scope: !432)
!494 = !DILocation(line: 549, scope: !432)
!495 = !DILocation(line: 550, column: 5, scope: !432)
!496 = !DILocation(line: 550, scope: !432)
!497 = !DILocation(line: 551, column: 5, scope: !432)
!498 = !DILocation(line: 552, column: 9, scope: !432)
!499 = !DILocation(line: 552, scope: !432)
!500 = !DILocation(line: 553, column: 35, scope: !432)
!501 = !DILocation(line: 556, column: 5, scope: !432)
!502 = !DILocation(line: 556, scope: !432)
!503 = !DILocation(line: 559, column: 9, scope: !432)
!504 = !DILocation(line: 559, scope: !432)
!505 = !DILocation(line: 590, column: 17, scope: !432)
!506 = !DILocation(line: 594, column: 5, scope: !432)
!507 = !DILocation(line: 594, scope: !432)
!508 = !DILocation(line: 561, column: 13, scope: !432)
!509 = !DILocation(line: 561, scope: !432)
!510 = !DILocation(line: 562, column: 13, scope: !432)
!511 = !DILocation(line: 584, column: 13, scope: !432)
!512 = !DILocation(line: 567, column: 21, scope: !432)
!513 = !DILocation(line: 575, column: 13, scope: !432)
!514 = !DILocation(line: 575, scope: !432)
!515 = !DILocation(line: 576, column: 13, scope: !432)
!516 = !DILocation(line: 576, scope: !432)
!517 = !DILocation(line: 566, column: 21, scope: !432)
!518 = !DILocation(line: 566, scope: !432)
!519 = !DILocation(line: 567, scope: !432)
!520 = !DILocation(line: 578, column: 27, scope: !432)
!521 = !DILocation(line: 580, column: 13, scope: !432)
!522 = !DILocation(line: 580, scope: !432)
!523 = !DILocation(line: 582, column: 17, scope: !432)
!524 = !DILocation(line: 588, column: 13, scope: !432)
!525 = !DILocation(line: 588, scope: !432)
!526 = !DILocation(line: 441, column: 5, scope: !385)
!527 = !DILocation(line: 441, scope: !385)
!528 = !DILocation(line: 442, column: 5, scope: !385)
!529 = !DILocation(line: 443, column: 9, scope: !385)
!530 = !DILocation(line: 443, scope: !385)
!531 = !DILocation(line: 461, column: 5, scope: !385)
!532 = !DILocation(line: 461, scope: !385)
!533 = !DILocation(line: 462, column: 5, scope: !385)
!534 = !DILocation(line: 462, scope: !385)
!535 = !DILocation(line: 464, column: 19, scope: !385)
!536 = !DILocation(line: 466, column: 5, scope: !385)
!537 = !DILocation(line: 466, scope: !385)
!538 = !DILocation(line: 468, column: 9, scope: !385)
!539 = !DILocation(line: 471, column: 9, scope: !385)
!540 = !DILocation(line: 474, column: 9, scope: !385)
!541 = !DILocation(line: 477, column: 9, scope: !385)
!542 = !DILocation(line: 481, column: 9, scope: !385)
